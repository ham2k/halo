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
class TranslationsNl extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsNl({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.nl,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <nl>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsNl _root = this; // ignore: unused_field

	@override 
	TranslationsNl $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsNl(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$nl common = _Translations$common$nl._(_root);
	@override late final _Translations$onboarding$nl onboarding = _Translations$onboarding$nl._(_root);
	@override late final _Translations$startScreen$nl startScreen = _Translations$startScreen$nl._(_root);
	@override late final _Translations$testerOverlay$nl testerOverlay = _Translations$testerOverlay$nl._(_root);
	@override late final _Translations$extensionsPanel$nl extensionsPanel = _Translations$extensionsPanel$nl._(_root);
	@override late final _Translations$home$nl home = _Translations$home$nl._(_root);
	@override late final _Translations$chase$nl chase = _Translations$chase$nl._(_root);
	@override late final _Translations$dialogs$nl dialogs = _Translations$dialogs$nl._(_root);
	@override late final _Translations$operation$nl operation = _Translations$operation$nl._(_root);
	@override late final _Translations$map$nl map = _Translations$map$nl._(_root);
	@override late final _Translations$mapsView$nl mapsView = _Translations$mapsView$nl._(_root);
	@override late final _Translations$activitiesView$nl activitiesView = _Translations$activitiesView$nl._(_root);
	@override late final _Translations$loggingControls$nl loggingControls = _Translations$loggingControls$nl._(_root);
	@override late final _Translations$formChrome$nl formChrome = _Translations$formChrome$nl._(_root);
	@override late final _Translations$qsoEditForm$nl qsoEditForm = _Translations$qsoEditForm$nl._(_root);
	@override late final _Translations$qsoList$nl qsoList = _Translations$qsoList$nl._(_root);
	@override late final _Translations$loggingPanel$nl loggingPanel = _Translations$loggingPanel$nl._(_root);
	@override late final _Translations$fyi$nl fyi = _Translations$fyi$nl._(_root);
	@override late final _Translations$callInfo$nl callInfo = _Translations$callInfo$nl._(_root);
	@override late final _Translations$settings$nl settings = _Translations$settings$nl._(_root);
	@override late final _Translations$commands$nl commands = _Translations$commands$nl._(_root);
	@override late final _Translations$commandDialog$nl commandDialog = _Translations$commandDialog$nl._(_root);
	@override late final _Translations$sets$nl sets = _Translations$sets$nl._(_root);
	@override late final _Translations$themes$nl themes = _Translations$themes$nl._(_root);
	@override late final _Translations$keyboardShortcuts$nl keyboardShortcuts = _Translations$keyboardShortcuts$nl._(_root);
	@override late final _Translations$expiredBuild$nl expiredBuild = _Translations$expiredBuild$nl._(_root);
	@override late final _Translations$staleness$nl staleness = _Translations$staleness$nl._(_root);
	@override late final _Translations$spotting$nl spotting = _Translations$spotting$nl._(_root);
	@override late final _Translations$dataFiles$nl dataFiles = _Translations$dataFiles$nl._(_root);
	@override late final _Translations$updates$nl updates = _Translations$updates$nl._(_root);
	@override late final _Translations$extensionService$nl extensionService = _Translations$extensionService$nl._(_root);
	@override late final _Translations$gpsFollower$nl gpsFollower = _Translations$gpsFollower$nl._(_root);
	@override late final _Translations$operationLocationScreen$nl operationLocationScreen = _Translations$operationLocationScreen$nl._(_root);
	@override late final _Translations$versionLabel$nl versionLabel = _Translations$versionLabel$nl._(_root);
	@override late final _Translations$notices$nl notices = _Translations$notices$nl._(_root);
	@override late final _Translations$syncAccount$nl syncAccount = _Translations$syncAccount$nl._(_root);
	@override late final _Translations$deepLink$nl deepLink = _Translations$deepLink$nl._(_root);
	@override late final _Translations$confirmDevice$nl confirmDevice = _Translations$confirmDevice$nl._(_root);
	@override late final _Translations$switchAccounts$nl switchAccounts = _Translations$switchAccounts$nl._(_root);
	@override late final _Translations$qsonImport$nl qsonImport = _Translations$qsonImport$nl._(_root);
	@override late final _Translations$adifImport$nl adifImport = _Translations$adifImport$nl._(_root);
	@override late final _Translations$offline$nl offline = _Translations$offline$nl._(_root);
	@override late final _Translations$exportSettings$nl exportSettings = _Translations$exportSettings$nl._(_root);
	@override late final _Translations$templateEditor$nl templateEditor = _Translations$templateEditor$nl._(_root);
	@override late final _Translations$fileOpen$nl fileOpen = _Translations$fileOpen$nl._(_root);
	@override late final _Translations$sharedOperations$nl sharedOperations = _Translations$sharedOperations$nl._(_root);
	@override late final _Translations$diagInfo$nl diagInfo = _Translations$diagInfo$nl._(_root);
	@override late final _Translations$wrapped$nl wrapped = _Translations$wrapped$nl._(_root);
}

// Path: common
class _Translations$common$nl extends Translations$common$en {
	_Translations$common$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get save => 'Opslaan';
	@override String get ok => 'OK';
	@override String get cancel => 'Annuleren';
	@override String get delete => 'Verwijderen';
	@override String get create => 'Aanmaken';
	@override String get error => 'Fout';
	@override String get close => 'Sluiten';
	@override String get done => 'Klaar';
	@override String get revert => 'Herstellen';
	@override String get callsign => 'Roepnaam';
	@override String get clear => 'Wissen';
	@override String get dismiss => 'Negeren';
	@override String get copyDetails => 'Kopieer details';
	@override String get expand => 'Uitklappen';
	@override String get collapse => 'Inklappen';
	@override late final _Translations$common$list$nl list = _Translations$common$list$nl._(_root);
}

// Path: onboarding
class _Translations$onboarding$nl extends Translations$onboarding$en {
	_Translations$onboarding$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get welcomeHeading => 'Welkom bij Ham2K Power Logger!';
	@override String get welcomeBody => 'We hebben een paar vragen om beter op je wensen in te spelen.';
	@override String get skip => 'Overslaan';
	@override String get kContinue => 'Doorgaan';
	@override String get back => 'Terug';
	@override String get next => 'Volgende';
	@override String get done => 'Klaar';
	@override String get callsignTitle => 'Wat is je roepnaam?';
	@override String get callsignBody => 'Zonder zendmachtiging als radioamateur heb je niet veel aan deze app';
	@override String get callsignLabel => 'Roepnaam van de operator';
	@override String get alreadyHaveAccount => 'Heb je al een account?';
	@override String get foundSiblingTitle => 'Een bestaand account koppelen?';
	@override String foundSiblingBody({required Object app}) => 'We hebben ${app} op dit apparaat gevonden. Koppel deze app aan hetzelfde account en je roepnaam en logboeken komen mee.';
	@override String get foundPoloBody => 'We hebben een oudere versie van Ham2K Portable Logger op dit apparaat gevonden. Koppel deze app aan hetzelfde account en je roepnaam en logboeken komen mee.';
	@override String get foundSiblingsBody => 'We hebben andere Ham2K-apps op dit apparaat gevonden. Koppel deze app aan een van hun accounts en je roepnaam en logboeken komen mee.';
	@override String linkWithApp({required Object app}) => 'Koppelen met ${app}';
	@override String get linkWithPolo => 'Koppelen met account in oudere versie';
	@override String get setUpFresh => 'Nieuw beginnen';
	@override String get activitiesTitle => 'Favoriete activiteiten';
	@override String get activitiesBody => 'Ben je geïnteresseerd in een van deze populaire activatieprogramma\'s?';
	@override String get activitiesFooter => '(Meer opties vind je in de Instellingen)';
	@override String get activityPota => 'Parks On The Air';
	@override String get activitySota => 'Summits On The Air';
	@override String get activityWwff => 'World Wide Flora & Fauna';
	@override String get syncTitle => 'Cloudsynchronisatie';
	@override String get syncBody => 'Ham2K Log Filer bewaart een back-up van je logboeken in de cloud en synchroniseert ze tussen alle apparaten waarop je Ham2K-apps gebruikt.';
	@override String get syncPricing => 'Het is gratis! Maar met een betaald abonnement gaat het sneller.';
	@override String get syncLabel => 'Schakel cloudsynchronisatie in';
	@override String get syncOffWarning => 'WAARSCHUWING: hierdoor is de kans groter dat je activatiegegevens kwijtraakt, bijvoorbeeld als je apparaat crasht of zoekraakt.';
	@override String get notNow => 'Niet nu';
	@override String get consentTitle => 'Gegevens & privacy';
	@override String get consentUsageBody => 'Om de app te verbeteren willen we prestatie-, crash- en gebruiksgegevens verzamelen.';
	@override String get consentUsageLabel => 'Deel appgebruiksgegevens';
	@override String get consentOperationBody => 'Sommige functies kunnen je activatiegegevens met andere gebruikers delen. Je kunt dit op elk moment weer uitzetten.';
	@override String get consentOperationLabel => 'Deel activatiegegevens';
	@override String get finishingSetupTitle => 'Instellen afronden…';
	@override String get finishingSetup => 'Referentiegegevens downloaden…';
}

// Path: startScreen
class _Translations$startScreen$nl extends Translations$startScreen$en {
	_Translations$startScreen$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get credits => 'by KI2D and friends';
}

// Path: testerOverlay
class _Translations$testerOverlay$nl extends Translations$testerOverlay$en {
	_Translations$testerOverlay$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get tape => 'LET OP: IN AANBOUW';
	@override String get warningTitle => 'Aan deze app wordt nog gewerkt';
	@override String get warningBody => 'De meeste functies hebben nog een oneffen ondergrond en overal is struikelgevaar. Kijk regelmatig of er updates zijn.';
	@override String whatsNew({required Object build}) => 'Nieuw in build ${build}';
	@override String get thanks => 'Bedankt dat je je logboek op het spel zet om ons te helpen deze app beter te maken!';
}

// Path: extensionsPanel
class _Translations$extensionsPanel$nl extends Translations$extensionsPanel$en {
	_Translations$extensionsPanel$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get categoryActivity => 'Activiteiten';
	@override String get categoryAward => 'Awards';
	@override String get categoryContest => 'Contesten';
	@override String get categoryLookup => 'Roepnaam opzoeken';
	@override String get categorySpots => 'Spotbronnen';
	@override String get categoryDashboard => 'Dashboardpanelen';
	@override String get categoryIntegration => 'Integraties';
	@override String get categoryOther => 'Andere extensies';
	@override String get searchHint => 'Zoek extensies';
	@override String get applying => 'Extensiewijzigingen activeren, dit kan even duren…';
	@override String get noMatches => 'Geen extensies gevonden';
	@override String get installFromFile => 'Installeer uit bestand…';
	@override String installVersion({required Object version}) => 'Versie ${version}';
	@override String screenshotLabel({required Object n, required Object count}) => 'Schermafbeelding ${n} van ${count}';
	@override String get aboutSection => 'Over deze extensie';
	@override String moreScreenshots({required Object count}) => '+${count}';
	@override String get previousScreenshot => 'Vorige schermafbeelding';
	@override String get nextScreenshot => 'Volgende schermafbeelding';
	@override String get screenshotUnavailable => 'Schermafbeelding niet beschikbaar';
	@override String get canReach => 'Deze extensie kan contact maken met';
	@override String canHoldConnection({required Object host}) => '${host}, via een live verbinding';
	@override String get canHoldLocalConnection => 'Apparaten op je lokale netwerk, via een live verbinding';
	@override String canHearProgram({required Object program}) => '${program} op je lokale netwerk, om te luisteren naar wat het verzendt';
	@override String canSendProgram({required Object program}) => '${program} op je lokale netwerk, om er berichten naar te verzenden';
	@override String canHearAndSendProgram({required Object program}) => '${program} op je lokale netwerk, om te luisteren naar wat het verzendt en er berichten naar te verzenden';
	@override String get canUseLocation => 'Je locatie';
	@override String get canReadRadio => 'Je radio, antenneschakelaars en rotors, om hun instellingen uit te lezen';
	@override String get canControlRadio => 'Je radio, antenneschakelaars en rotors, om ze te besturen en om te zenden — afstemming, vermogen, CW, spraakgeheugens, PTT, antennes en richtingen';
	@override String get canCommandRadioRaw => 'Je radio, om er elk commando in zijn eigen protocol naar te verzenden — ook commando\'s die hem laten zenden of zijn instellingen wijzigen';
	@override String get canReadCluster => 'Het DX-cluster, ingelogd als jij, om te lezen wat het verzendt';
	@override String get canSpotCluster => 'Het DX-cluster, ingelogd als jij, om spots op jouw naam te plaatsen';
	@override String get canCommandCluster => 'Het DX-cluster, ingelogd als jij, om er elk commando op jouw naam naar te verzenden';
	@override String get canSetUserAgent => 'Zich bij servers onder eigen naam identificeren';
	@override String get canChangeSettings => 'Je instellingen, om ze stuk voor stuk te wijzigen, via zijn commando\'s of uit zichzelf; via zijn commando\'s ook de ontwikkelaarsmodus en experimenten';
	@override String get canControlLayouts => 'Je indelingen, om ertussen te wisselen, een paneel naar voren te halen en eigen indelingen toe te voegen';
	@override String get canControlTheme => 'De kleuren van de app, om ze in plaats van de jouwe te wijzigen in een weergave, een indeling of een paneel, zolang de extensie actief is';
	@override String get canDownloadAnyUrl => 'Gegevensbestanden van elk webadres, zoals een adres dat je zelf opgeeft';
	@override String get canChangeDraft => 'Het QSO dat je aan het loggen bent, om elk veld ervan te wijzigen, ook de roepnaam, terwijl je typt';
	@override String get canCapture => 'Je overgenomen QSO\'s, om QSO\'s uit andere programma\'s toe te voegen aan de activatie die ze ontvangt, en ze te wijzigen of te verwijderen zoals die programma\'s dat doen';
	@override String get noCapabilities => 'Deze extensie vraagt nergens om buiten de app.';
	@override String get sandboxNote => 'Extensies draaien in een sandbox: geen toegang tot je bestanden en geen netwerk buiten wat hier staat.';
	@override String get installAction => 'Installeren';
	@override String get updateAction => 'Bijwerken';
	@override String get installFailed => 'Die extensie kon niet worden geïnstalleerd';
	@override String get uninstallAction => 'Verwijderen';
	@override String uninstallTitle({required Object name}) => '${name} verwijderen?';
	@override String get uninstallBody => 'Deze extensie en de bijbehorende instellingen worden verwijderd. Je logboeken blijven ongemoeid.';
	@override String installedMessage({required Object name}) => '${name} geïnstalleerd';
	@override String get installDownloading => 'Downloaden…';
	@override String get installWaiting => 'Wachten op installatie…';
	@override String get installInstalling => 'Installeren…';
	@override String get installAwaitingApproval => 'Wachten op je goedkeuring…';
	@override String installAlreadyRunning({required Object name}) => '${name} wordt al geïnstalleerd.';
	@override String updatedTo({required Object version}) => 'Bijgewerkt naar ${version}';
	@override String installIncomplete({required Object name}) => 'Het installeren van ${name} is niet afgerond. Mogelijk moet je de extensie opnieuw installeren.';
	@override String uninstallFailed({required Object name}) => 'Kon ${name} niet verwijderen';
	@override String installedFrom({required Object source}) => 'Gedownload van ${source}';
	@override String secretsTitle({required Object name}) => 'Opgeslagen inloggegevens voor ${name}';
	@override String secretsQuestion({required Object name, required Object source, required Object installedSource}) => 'Je installeert ${name} uit ${source}, maar de versie die je hebt komt uit ${installedSource}. Wil je deze toegang geven tot de inloggegevens en wachtwoorden die je voor die versie hebt opgeslagen?';
	@override String get secretsAllow => 'Toestaan';
	@override String get secretsRemove => 'Verwijder ze';
	@override String get sourceHam2k => 'de Ham2K-catalogus';
	@override String get sourceFile => 'een bestand';
	@override String secretsNotRemoved({required Object name}) => 'De opgeslagen inloggegevens voor ${name} konden niet allemaal worden verwijderd, dus is de extensie niet geïnstalleerd. De versie die je hebt is ongewijzigd.';
	@override String secretsNotCarried({required Object name}) => 'De opgeslagen inloggegevens konden niet allemaal naar ${name} worden gekopieerd, dus is de extensie niet geïnstalleerd. De extensie die ze vervangt is ongewijzigd.';
	@override String installSourceUnknown({required Object name}) => 'Kon niet bepalen waar de geïnstalleerde ${name} vandaan kwam, dus is deze niet bijgewerkt.';
	@override String downloadFailed({required Object source, required Object status}) => '${source} gaf ${status} terug voor die extensie.';
	@override String get downloadTooLarge => 'Die download is veel te groot voor een extensie.';
	@override String get downloadNotSecure => 'Die download werd doorgestuurd naar een onveilige locatie.';
	@override String get catalogLoading => 'Catalogus laden…';
	@override String get catalogUnreachable => 'Catalogus onbereikbaar';
	@override String get builtIn => 'Ingebouwd';
	@override String get updateAvailableBadge => 'Update beschikbaar';
	@override String get updatesAvailableTitle => 'Extensie-updates';
	@override String updateAvailableFor({required Object name}) => 'Er is een update beschikbaar voor ${name}.';
	@override String updatesAvailable({required Object names, required Object count}) => '${names} en nog ${count} andere moeten worden bijgewerkt.';
	@override String updatesAvailableFor({required Object names}) => '${names} moeten worden bijgewerkt.';
	@override String get pendingUpdatesSection => 'Updates in afwachting';
	@override String get updateAllAction => 'Werk alles bij';
	@override String get updatesUnderWay => 'Die updates lopen al.';
	@override String get updatesNothingLeft => 'Je extensies zijn up-to-date.';
	@override String get updatesNoticeAction => 'Meer info';
	@override String updateAllTitle({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} extensie bijwerken?',
		other: '${count} extensies bijwerken?',
	);
	@override String get upgradeDoneTitle => 'Je extensies zijn klaar';
	@override String get upgradeDoneBody => 'Ze komen nu uit de Ham2K-extensiecatalogus en kunnen dus worden bijgewerkt zonder op een nieuwe versie van de app te wachten.';
	@override String upgradeDoneUnserved({required Object names}) => 'Niet bijgewerkt: ${names}.';
	@override String upgradeDoneRefused({required Object names}) => 'Wilden niet starten: ${names}.';
	@override String get upgradeDoneRefusedHint => 'Ze zijn nog geïnstalleerd en gemarkeerd in Instellingen › Extensies — als je ze daar bijwerkt, komen ze terug.';
	@override String get upgradeDoneUnservedHint => 'De catalogus heeft hiervoor geen directe vervanging; zoek daar naar extensies die dekken wat je gebruikte.';
	@override String get retiredQp => 'QSO Parties';
	@override String get retiredStateparks => 'Evenementen in staatsparken';
	@override String upgradeDoneMissing({required Object count}) => '${count} van je extensies zijn nog niet binnen. Ze worden gedownload zodra de extensiecatalogus weer bereikbaar is.';
	@override String get runtimeDeadBody => 'Je extensies wilden niet starten. Als je de app opnieuw start, zouden ze terug moeten komen.';
	@override String get refusedTitle => 'Sommige extensies wilden niet starten';
	@override String get upgradeBusyTitle => 'Nog bezig met instellen';
	@override String get upgradeRuntimeDeadTitle => 'Je extensies zijn niet actief';
	@override String get restoreTitle => 'Sommige van je extensies ontbreken';
	@override String get restoreBody => 'Deze extensies die je hebt geïnstalleerd staan niet op dit apparaat. We kunnen ze opnieuw downloaden uit de Ham2K-extensiecatalogus:';
	@override String get restoreFromFile => 'Geïnstalleerd uit een bestand. Installeer deze opnieuw uit hun bestanden, of vergeet ze:';
	@override String get restoreOtherCatalog => 'Geïnstalleerd uit een andere extensiecatalogus, dus hier niet beschikbaar:';
	@override String get restoreForget => 'Vergeten';
	@override String get restoreInstall => 'Installeren';
	@override String get restoreLater => 'Later';
	@override String get restoreInstalling => 'Je extensies installeren…';
	@override String get restoreDoneTitle => 'Je extensies zijn terug';
	@override String restoreDoneBody({required Object names}) => 'Opnieuw geïnstalleerd: ${names}.';
	@override String get restorePartialTitle => 'Sommige extensies konden niet worden geïnstalleerd';
	@override String restoreFailed({required Object names}) => 'Kon niet installeren: ${names}. We bieden ze opnieuw aan als je de app weer opent.';
	@override String get restoreBusyBody => 'De app is nog bezig je extensies in te stellen. We bieden deze opnieuw aan als je de app weer opent.';
	@override String get restoreRuntimeDeadBody => 'We hebben ze opnieuw geïnstalleerd, maar je extensies wilden niet starten. Als je de app opnieuw start, zouden ze terug moeten komen.';
	@override String revokedTitle({required Object name}) => '${name} is ingetrokken';
	@override String get revokedBody => 'De catalogus heeft deze versie ingetrokken, dus is deze uitgeschakeld.';
	@override String forceDisabledTitle({required Object name}) => '${name} is uitgeschakeld';
	@override String get forceDisabledBody => 'Ham2K heeft deze extensie voorlopig uitgeschakeld.';
	@override String replacedTitle({required Object name}) => '${name} is vervangen';
	@override String replacedBody({required Object replacement}) => '${replacement} neemt de plaats ervan in. Je kunt overstappen via Extensies.';
	@override String replacedBy({required Object name}) => 'Vervangen door ${name}';
	@override String replacedByInstalled({required Object name}) => 'Vervangen door ${name}, die je al hebt';
	@override String get replaceAction => 'Vervangen';
	@override String replaceInstalledBody({required Object replacement}) => 'De instellingen gaan over naar ${replacement}, die je al hebt. Je logboeken blijven ongemoeid.';
	@override String get downloadHashMismatch => 'Die download is niet de extensie die de catalogus beschreef.';
	@override String catalogVersionUnknown({required Object version, required Object key}) => 'De catalogus heeft geen versie ${version} van ${key}.';
	@override String get catalogLinkUnknown => 'Die cataloguslink verwijst niet naar een extensieversie.';
	@override String catalogNoRelease({required Object key}) => 'De catalogus heeft geen release van ${key} op dat kanaal.';
	@override String get installFromLink => 'Installeer via link';
	@override String get unstableReleaseWarning => 'Dit is een onstabiele release, die de uitgever nog niet als af beschouwt. Ze kan zich vreemd gedragen en blijft onstabiele updates ontvangen.';
	@override String get assistantWarning => 'Dit is een assistent: die houdt alles in de gaten wat je tijdens een activatie doet en handelt daarnaar zonder dat je erom vraagt. Assistenten krijgen rechtstreeks toegang tot de instellingen van de app, kunnen je indelingen besturen en kunnen je tijdens een activatie onderbreken. Installeer er alleen een uit een bron die je echt vertrouwt.';
	@override String get bleedingReleaseWarning => 'Dit is een bleeding-edge-release: werk in uitvoering dat kan breken of zijn instellingen kwijt kan raken. Ze blijft bleeding-edge-updates ontvangen.';
	@override String get channelUnstable => 'Onstabiel';
	@override String get channelBleeding => 'Bleeding';
	@override String get followsUnstable => 'Ontvangt onstabiele en stabiele releases';
	@override String get followsBleeding => 'Ontvangt bleeding-edge, onstabiele en stabiele releases';
	@override String get followStableAction => 'Volg alleen stabiele releases';
	@override String get revokedBadge => 'Ingetrokken';
	@override String get forceDisabledBadge => 'Uitgeschakeld door Ham2K';
	@override String get refusedBadge => 'Niet geladen';
	@override String get downloadNotHttps => 'Die download gaat niet via een beveiligde verbinding.';
	@override String downloadUnreachable({required Object source}) => '${source} was niet bereikbaar voor die extensie.';
	@override String get detailsAction => 'Details';
	@override String get installedFromFile => 'Geïnstalleerd uit een bestand';
	@override String get detailsWhatItDoes => 'Biedt ondersteuning voor';
	@override String get installedPreloaded => 'Voorgeïnstalleerd';
	@override String get hookAccount => 'Inloggen bij account';
	@override String get hookCallNotes => 'Roepnaamnotities';
	@override String get hookDataFile => 'Offline gegevens';
	@override String get hookExport => 'Exporteren';
	@override String get hookLookup => 'Roepnaam opzoeken';
	@override String get hookScoring => 'Puntentelling';
	@override String get hookSpots => 'Spots';
	@override String hookHunting({required Object program}) => 'Jagen op ${program}';
	@override String hookActivating({required Object program}) => '${program} activeren';
	@override String get suggestedSection => 'Aanbevolen';
	@override String moreAvailableSection({required Object count}) => 'Meer beschikbaar (${count})';
}

// Path: home
class _Translations$home$nl extends Translations$home$en {
	_Translations$home$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get newOperation => 'Nieuwe activatie';
	@override String get stationCallsign => 'Stationsroepnaam';
	@override String get titleOptional => 'Titel (optioneel)';
	@override String get emptyList => 'Nog geen activaties. Maak er een aan om te beginnen met loggen.';
	@override String get quickLookup => 'Snel opzoeken';
	@override late final _Translations$home$nav$nl nav = _Translations$home$nav$nl._(_root);
	@override late final _Translations$home$panels$nl panels = _Translations$home$panels$nl._(_root);
	@override String get toggleNav => 'Toon of verberg de navigatielabels';
	@override late final _Translations$home$logs$nl logs = _Translations$home$logs$nl._(_root);
}

// Path: chase
class _Translations$chase$nl extends Translations$chase$en {
	_Translations$chase$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get operatorPrefix => 'op';
	@override String get chasing => 'jaagt op';
	@override String goalsTwo({required Object first, required Object second}) => '${first} & ${second}';
	@override String goalsMore({required Object first, required Object second}) => '${first}, ${second} & meer';
	@override late final _Translations$chase$station$nl station = _Translations$chase$station$nl._(_root);
	@override late final _Translations$chase$periodInline$nl periodInline = _Translations$chase$periodInline$nl._(_root);
	@override late final _Translations$chase$periodStats$nl periodStats = _Translations$chase$periodStats$nl._(_root);
	@override late final _Translations$chase$period$nl period = _Translations$chase$period$nl._(_root);
	@override late final _Translations$chase$goals$nl goals = _Translations$chase$goals$nl._(_root);
	@override late final _Translations$chase$panels$nl panels = _Translations$chase$panels$nl._(_root);
	@override late final _Translations$chase$claims$nl claims = _Translations$chase$claims$nl._(_root);
	@override late final _Translations$chase$notice$nl notice = _Translations$chase$notice$nl._(_root);
	@override late final _Translations$chase$alerts$nl alerts = _Translations$chase$alerts$nl._(_root);
	@override String get checklists => 'Voortgang jagen';
	@override late final _Translations$chase$imports$nl imports = _Translations$chase$imports$nl._(_root);
}

// Path: dialogs
class _Translations$dialogs$nl extends Translations$dialogs$en {
	_Translations$dialogs$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get operationDetails => 'Activatiegegevens';
	@override String get activities => 'Activiteiten';
	@override String get stationCallsign => 'Stationsroepnaam';
	@override String get advanced => 'Geavanceerd';
	@override String get operatingPosition => 'Operatorpositie (multi-station)';
	@override String get stationOwnerCall => 'Roepnaam van de stationseigenaar';
	@override String get assistance => 'Assistentie';
	@override String get assistanceDescription => 'Gebruik spotdiensten en andere informatiebronnen';
	@override String get selfSpotting => 'Zelfspotting';
	@override String get selfSpottingDescription => 'Sta functies toe die je eigen frequentiegegevens doorgeven';
	@override String disabledByRules({required Object rules}) => 'Uitgeschakeld om aan de regels van ${rules} te voldoen';
	@override late final _Translations$dialogs$lookupDespiteAssistance$nl lookupDespiteAssistance = _Translations$dialogs$lookupDespiteAssistance$nl._(_root);
	@override String get notes => 'Notities';
	@override String get deleteOperationTitle => 'Activatie verwijderen';
	@override String get purgeTestsTitle => 'Testactivaties opruimen';
	@override String get purgeTestsBody => 'Dit verwijdert deze testactivaties en hun QSO\'s definitief. Dit kan niet ongedaan worden gemaakt.';
	@override String purgeTestsLooseQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'Plus ${count} test-QSO dat bij geen enkele activatie hoort.',
		other: 'Plus ${count} test-QSO\'s die bij geen enkele activatie horen.',
	);
	@override String get purgeTestsAction => 'Opruimen';
	@override String get syncAllTitle => 'Logboek van dit apparaat vervangen?';
	@override String syncAllBody({required Object qsos}) => 'SYNCALL maakt een back-up van ${qsos} op dit apparaat en wist ze, en downloadt daarna het logboek van het account opnieuw van de server. De back-up blijft in de database van dit apparaat.';
	@override String syncAllUnsynced({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} QSO is nog niet gesynchroniseerd — de server heeft het nooit ontvangen en het komt NIET terug.',
		other: '${n} QSO\'s zijn nog niet gesynchroniseerd — de server heeft ze nooit ontvangen en ze komen NIET terug.',
	);
	@override String get syncAllAction => 'Wissen en opnieuw synchroniseren';
	@override String get receivedPurgesTitle => 'Testactivaties elders verwijderd';
	@override String get receivedPurgesBody => 'Deze zijn op een ander apparaat als testactivaties verwijderd. Ook hier verwijderen? Dit verwijdert ze en hun QSO\'s definitief en kan niet ongedaan worden gemaakt.';
	@override String get receivedPurgesAction => 'Verwijderen';
	@override late final _Translations$dialogs$callChange$nl callChange = _Translations$dialogs$callChange$nl._(_root);
}

// Path: operation
class _Translations$operation$nl extends Translations$operation$en {
	_Translations$operation$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get deletedReadOnly => 'Deze activatie is verwijderd. Herstel de activatie om te loggen of iets te wijzigen.';
	@override late final _Translations$operation$tabs$nl tabs = _Translations$operation$tabs$nl._(_root);
	@override late final _Translations$operation$positions$nl positions = _Translations$operation$positions$nl._(_root);
	@override String get deleteOperation => 'Activatie verwijderen';
	@override String get loggingControlsStale => 'Activiteitsvelden zijn mogelijk verouderd — open de activatie opnieuw om ze te verversen';
	@override String get scoringQsos => 'QSO\'s scoren';
	@override String get vfoKeysNoFrequency => 'Geen startfrequentie om af te stemmen — typ er een of verbind een radio';
	@override String get spotKeysNoneUp => 'Geen spots meer hoger in de band';
	@override String get spotKeysNoneDown => 'Geen spots meer lager in de band';
	@override String get spotKeysNoMultUp => 'Geen nieuwe multipliers meer hoger in de band';
	@override String get spotKeysNoMultDown => 'Geen nieuwe multipliers meer lager in de band';
	@override String get spotKeysWrappedUp => 'Rondgelopen naar de onderkant van de band';
	@override String get spotKeysWrappedDown => 'Rondgelopen naar de bovenkant van de band';
	@override String get generalOperation => 'Algemene activatie';
	@override late final _Translations$operation$lifecycle$nl lifecycle = _Translations$operation$lifecycle$nl._(_root);
	@override String titleFor({required Object value}) => 'voor ${value}';
	@override String titleAt({required Object value}) => 'bij ${value}';
	@override String segmentNow({required Object description}) => 'Nu ${description}';
	@override String get testOperationSuffix => 'Test';
	@override late final _Translations$operation$menu$nl menu = _Translations$operation$menu$nl._(_root);
	@override late final _Translations$operation$layout$nl layout = _Translations$operation$layout$nl._(_root);
	@override late final _Translations$operation$export$nl export = _Translations$operation$export$nl._(_root);
	@override late final _Translations$operation$spots$nl spots = _Translations$operation$spots$nl._(_root);
	@override late final _Translations$operation$import$nl import = _Translations$operation$import$nl._(_root);
}

// Path: map
class _Translations$map$nl extends Translations$map$en {
	_Translations$map$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override late final _Translations$map$outlineIssue$nl outlineIssue = _Translations$map$outlineIssue$nl._(_root);
	@override String get outlinesDisclaimer => 'Omtrekken zijn alleen ter indicatie. Doe je eigen onderzoek!';
	@override String outlinesCredit({required Object sources}) => 'Omtrekken: ${sources}';
	@override String boundariesCredit({required Object sources}) => 'Grenzen: ${sources}';
	@override String facilitiesCredit({required Object sources}) => 'Voorzieningen: ${sources}';
	@override String get fullCredits => 'Volledige bronvermelding';
	@override String get fewerCredits => 'Beknopte bronvermelding';
	@override String get emptyState => 'Nog geen QSO-locaties.\nQSO\'s met een grid, staat of land verschijnen hier.';
	@override String get unavailable => 'De kaart is nu niet beschikbaar.';
	@override String qthPopupTitle({required Object grid}) => 'QTH: ${grid}';
	@override String distanceKm({required Object distance}) => '${distance} km';
	@override String distanceMiles({required Object distance}) => '${distance} mi';
	@override String get flat => 'Plat';
	@override String get globe => 'Globe';
	@override String get zoomIn => 'Inzoomen';
	@override String get zoomOut => 'Uitzoomen';
	@override String get resetNorth => 'Noorden weer boven';
	@override late final _Translations$map$postcard$nl postcard = _Translations$map$postcard$nl._(_root);
}

// Path: mapsView
class _Translations$mapsView$nl extends Translations$mapsView$en {
	_Translations$mapsView$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kaarten';
	@override String get searchHint => 'Zoek parken, toppen en meer';
	@override String get activities => 'Activiteiten';
	@override String get layers => 'Lagen';
	@override String get baseMap => 'Basiskaart';
	@override String get satellite => 'Satelliet (Esri)';
	@override String get facilities => 'Parkvoorzieningen';
	@override String get boundaries => 'Grenzen';
	@override String get currentLocation => 'Huidige locatie';
	@override String noMatches({required Object text}) => 'Niets gevonden voor “${text}”';
	@override String picksAt({required num count, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} referentie bij ${where}',
		other: '${count} referenties bij ${where}',
	);
	@override String get startOperation => 'Start een activatie met deze referenties';
}

// Path: activitiesView
class _Translations$activitiesView$nl extends Translations$activitiesView$en {
	_Translations$activitiesView$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Activiteiten';
	@override String get activitiesCountZero => 'Geen activiteiten geselecteerd';
	@override String get activitiesCountOne => '1 activiteit';
	@override String activitiesCountOther({required Object count}) => '${count} activiteiten';
	@override String get empty => 'Nog geen activiteiten — gebruik Suggesties & zoeken hieronder om er een toe te voegen';
	@override String get removeActivity => 'Verwijderen';
	@override String openReferenceLink({required Object name}) => 'Open ${name}';
	@override String get editActivity => 'Bewerk activiteit';
	@override String get chooseLocation => 'Kies op welke van de locaties je bent';
	@override String changeLocation({required Object location}) => 'In ${location}. Wijzig locatie';
	@override String pickedLocation({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${location} (van ${count} locatie)',
		other: '${location} (van ${count} locaties)',
	);
	@override String get manageExtensions => 'Beheer extensies';
	@override String get manage => 'Beheren';
	@override String activitiesTitle1({required Object first}) => 'Activiteitstypen: ${first}';
	@override String activitiesTitle2({required Object first, required Object second}) => 'Activiteitstypen: ${first} en ${second}';
	@override String activitiesTitleMore({required Object first, required Object second, required Object more}) => 'Activiteitstypen: ${first}, ${second} en ${more} meer';
	@override String get reference => 'Referentie';
	@override String get invalidReference => 'Ongeldig';
	@override String get duplicateReference => 'Al toegevoegd';
	@override late final _Translations$activitiesView$gpsOrReference$nl gpsOrReference = _Translations$activitiesView$gpsOrReference$nl._(_root);
	@override String get searchHint => 'Zoek op naam, referentie of iets anders…';
	@override String get noSuggestions => 'Geen resultaten';
	@override String get noSuggestionsHint => 'Zoek hierboven op naam of nummer van de referentie';
	@override String get noSuggestionsExample => '(bijvoorbeeld \'trail\' of \'4556\')';
	@override String get allOptions => 'Activiteitstypen';
	@override String get determiningLocation => 'Huidige locatie bepalen…\nWachten op GPS-fix om referenties in de buurt te vinden';
	@override String get locationUnavailableTitle => 'Locatiegegevens niet beschikbaar';
	@override String get locationDeniedTitle => 'Locatietoestemming geweigerd';
	@override String get locationBlockedTitle => 'Locatietoestemming geblokkeerd';
	@override String get noNearbyReason => 'Kan referenties in de buurt niet bepalen';
	@override String locationManualHint({required Object icon}) => 'Tik op ${icon} om je locatie handmatig in te voeren,\nof zoek referenties gewoon op naam';
	@override String get locationGrantAction => 'Sta locatietoegang toe';
	@override String get locationSettingsAction => 'Open Instellingen';
	@override String get locationSettingsUnavailable => 'Sta locatietoegang toe in je systeeminstellingen';
	@override String get locationGrantRefused => 'Nog steeds geen locatie — het systeem weigerde opnieuw';
	@override String get searchUnavailableTitle => 'Zoeken naar activiteiten niet beschikbaar';
	@override String get searchUnavailableReason => 'Een activiteitsextensie kon de zoekopdracht niet beantwoorden. Probeer het zo opnieuw.';
	@override String get emptySheet => 'Gebruik suggesties & zoeken hieronder om er een toe te voegen';
	@override String get exports => 'Exports';
	@override String get exportLogs => 'Exporteer logboeken';
	@override String get tools => 'Hulpmiddelen';
	@override String get toolsTitle => 'Activatiehulpmiddelen';
	@override String get operationDetails => 'Activatiegegevens';
	@override String get share => 'Delen';
	@override String get shareOperation => 'Deel activatie…';
	@override String get sharingOperation => 'Delen…';
	@override String get sharedOperation => 'Gedeelde activatie';
	@override String get operatorTitle => 'Operator';
	@override String get joinCode => 'Deelnamecode';
	@override String get joinCodeHint => 'Anderen kunnen met deze code aan deze activatie deelnemen';
	@override String get joinCodeNotSynced => 'Nog niet gesynchroniseerd';
	@override String get joinCodeWaiting => 'De code verschijnt zodra dit apparaat synchroniseert.';
	@override String get newJoinCode => 'Nieuwe code';
	@override String get copyJoinCode => 'Kopieer code';
	@override String get copiedJoinCode => 'Deelnamecode gekopieerd';
	@override String get sharingAutoAdmit => 'Accepteer alle nieuwe verzoeken als “kijker”';
	@override String get sharingAutoAdmitOn => 'Iedereen met de deelnamecode wordt zonder te vragen toegevoegd als “kijker”';
	@override String get sharingAutoAdmitOff => 'Elk lid moet handmatig worden goedgekeurd';
	@override String get shareFailed => 'Kon deze activatie niet delen';
	@override String get sharingRequests => 'Verzoeken';
	@override String get sharingMembers => 'Leden';
	@override String get sharingRemoved => 'Verwijderd';
	@override String sharingDevice({required Object id}) => 'Apparaat #${id}';
	@override String sharingDeviceNamed({required Object id, required Object name}) => 'Apparaat #${id} - ${name}';
	@override String get sharingViewer => 'Kijker';
	@override String get sharingLogger => 'Logger';
	@override String get sharingEditor => 'Bewerker';
	@override String get sharingManager => 'Beheerder';
	@override String get sharingDecline => 'Weigeren';
	@override String get sharingRemove => 'Verwijderen';
	@override String get sharingLetBackIn => 'Weer toelaten';
	@override String get sharingRefusedTitle => 'Lid niet gewijzigd';
	@override String get sharingRefusedText => 'Er is al eerder een andere beslissing over dit lid genomen.';
	@override String get archive => 'Archiveren';
	@override String get deleteOperation => 'Activatie verwijderen';
	@override String get undeleteOperation => 'Activatie herstellen';
	@override String get alreadySelected => 'Al geselecteerd';
	@override String get selected => 'Geselecteerd';
	@override String pickPosition({required Object index, required Object count}) => '${index} van ${count}';
	@override String get previousPick => 'Vorig resultaat';
	@override String get nextPick => 'Volgend resultaat';
	@override String get retiredReference => 'Vervallen';
	@override String enableExtension({required Object name}) => 'Schakel ${name} in';
	@override String get enableExtensionHint => 'Deze extensie past bij je zoekopdracht, maar is momenteel niet ingeschakeld';
	@override String get enableExtensionForRefHint => 'Deze extensie is voor een van de referenties van deze activatie, maar is momenteel niet ingeschakeld';
	@override String extensionNotRunning({required Object name}) => '${name} is niet actief';
	@override String get extensionNotRunningHint => 'Deze extensie is uitgeschakeld, open Extensie-instellingen voor meer info';
	@override String installExtension({required Object name}) => 'Installeer ${name}';
	@override String get installExtensionHint => 'Deze extensie past bij je zoekopdracht, maar is niet geïnstalleerd';
	@override String get onlyCatalogMatches => 'Geen resultaten\nSommige extensies in de catalogus hebben mogelijk resultaten.\nInstalleer ze hieronder bij Activiteitstypen.';
	@override String get setupUnavailable => 'Kon de instellingen van deze activiteit niet laden — probeer het opnieuw via Beheren';
	@override String get controlsUnavailableTitle => 'Bedieningselementen van activiteit niet beschikbaar';
	@override String get controlsUnavailableReason => 'Je referenties zijn veilig, maar bewerken is nu niet mogelijk.';
	@override String get controlsUnavailableRetry => 'Opnieuw proberen';
	@override String get onlyDisabledMatches => 'Geen resultaten\nSommige beschikbare extensies hebben mogelijk resultaten.\nSchakel ze hieronder in bij Activiteitstypen.';
	@override String get onlyNotRunningMatches => 'Geen resultaten\nSommige extensies die mogelijk resultaten hebben, zijn niet actief.\nZie Activiteitstypen hieronder.';
	@override String get mapToggle => 'Kaart';
	@override String get searchToggle => 'Zoeken';
	@override String get addToOperation => 'Voeg toe aan activatie';
	@override String get addToOperationShort => 'Voeg toe';
	@override String get mapEmptyState => 'Geen resultaten om op de kaart te tonen';
	@override String get mapEmptyStateHint => 'Ga terug naar de lijst, of zoek iets anders';
	@override String get integrations => 'Integraties';
}

// Path: loggingControls
class _Translations$loggingControls$nl extends Translations$loggingControls$en {
	_Translations$loggingControls$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get timeUtc => 'Tijd (UTC)';
	@override String get timeInvalid => 'Geen geldige tijd: typ bijv. 0802 of 08:02';
	@override String get dateInvalid => 'Geen geldige datum: typ bijv. 2026-12-12 of 20261212';
	@override String get date => 'Datum';
	@override String get now => 'Nu';
	@override String get manualTimeSettings => 'Handmatige tijd';
	@override String get manualTimeIncrement => 'Stap per QSO';
	@override String get manualTimeIncrementNone => 'Geen';
	@override String manualTimeIncrementMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} minuut',
		other: '${count} minuten',
	);
	@override String get frequency => 'Frequentie';
	@override String get mode => 'Mode';
	@override String get theirCall => 'Hun roepnaam';
	@override String get noteField => 'Notitie';
	@override String get todoField => 'To-do';
	@override String get sent => 'Verzonden';
	@override String get rcvd => 'Ontvangen';
	@override String get more => 'Meer';
	@override String get revert => 'Herstellen';
	@override String get undoDelete => 'Verwijderen ongedaan maken';
	@override String get restore => 'Terugzetten';
	@override String get wipe => 'Wissen';
	@override String get undo => 'Ongedaan maken';
	@override String get pendingDeleteTapWarning => 'Tik nog een keer op de prullenbak om dit QSO te verwijderen';
	@override String get pendingDeleteClickWarning => 'Klik nog een keer op de prullenbak om dit QSO te verwijderen';
	@override String get deletedQsoWarning => 'Verwijderd QSO';
	@override String pendingDeleteEventTapWarning({required Object kind}) => 'Tik nog een keer op de prullenbak om deze ${kind} te verwijderen';
	@override String pendingDeleteEventClickWarning({required Object kind}) => 'Klik nog een keer op de prullenbak om deze ${kind} te verwijderen';
	@override String deletedEventWarning({required Object kind}) => '${kind} verwijderd';
	@override String get timeControl => 'Tijd';
	@override String get radioControl => 'Radio';
	@override String get powerControl => 'Vermogen';
	@override String get notesControl => 'Notities';
	@override String get operatorControl => 'Operator';
	@override String get operatorField => 'Operator';
	@override String stationCallsOnAir({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} roepnaam',
		other: '${count} roepnamen',
	);
	@override String get editStationCalls => 'Bewerk lijst';
	@override String get stationCallsTitle => 'Stationsroepnamen';
	@override String get stationCallsHint => 'Roepnamen die je hier toevoegt, tellen vanaf het volgende QSO. Een roepnaam die je hier verwijdert, behoudt de QSO\'s die er al onder zijn gelogd.';
	@override String get stationCallsAdd => 'Voeg een roepnaam toe';
	@override String get stationCallsAddButton => 'Toevoegen';
	@override String stationCallsRemove({required Object call}) => 'Verwijder ${call}';
	@override String stationSaveFailed({required Object error}) => 'Kon de operator- of stationsroepnamen niet wijzigen: ${error}';
	@override String get power => 'Vermogen';
	@override String get powerUnit => 'W';
	@override String get controlSettings => 'Logbediening';
	@override String get spottingControl => 'Spotting';
	@override String get spottingSelfControl => 'Zelfspotting';
	@override String spotSelfAt({required Object freq}) => 'Zelfspotten op ${freq}';
	@override String spotOtherAt({required Object call, required Object freq}) => 'Spot ${call} op ${freq}';
	@override String spotTooLate({required Object call}) => 'Te laat om ${call} te spotten';
	@override String get spotNoFreq => 'Stel eerst een frequentie in om te spotten';
	@override String get selfSpotDisabled => 'Zelfspotten uitgeschakeld';
	@override String get spotComment => 'Opmerking';
	@override String get spottingAutoControl => 'Automatisch opnieuw spotten';
	@override String spotAutoEvery({required Object minutes}) => 'Herhaal elke ${minutes} min';
	@override String spotAutoNext({required Object time}) => 'Auto over ${time}. Stoppen?';
	@override String spotAutoInMinutes({required Object minutes}) => 'Auto over ${minutes}m';
	@override String spotAutoInSeconds({required Object seconds}) => 'Auto over ${seconds}s';
	@override String spotAutoInCount({required Object seconds}) => 'Auto over ${seconds}';
	@override String get spotAutoNotStarted => 'Automatisch opnieuw spotten niet gestart: de spot is niet doorgekomen';
	@override String get spotAutoMoved => 'Automatisch opnieuw spotten niet gestart: de frequentie veranderde tijdens het spotten';
	@override String get spotAutoStopped => 'Automatisch opnieuw spotten gestopt';
	@override String get spotAutoLeftFreq => 'Automatisch opnieuw spotten gestopt: de frequentie is veranderd';
	@override String get spotAutoNoFreq => 'Automatisch opnieuw spotten gestopt: de radio meldt geen frequentie';
	@override String get spotBusy => 'Er wordt nog een andere spot verzonden';
	@override String get bandOrFreqRequired => 'Stel een frequentie of band in voordat je logt';
	@override String get modeRequired => 'Kies een mode voordat je logt';
	@override String get localSpotNeedsFrequency => 'Een lokale spot heeft een frequentie nodig';
	@override String get localSpotNeedsLiveTime => 'Lokale spots worden alleen bij de actuele tijd gemaakt';
	@override String get localSpotsOff => 'Lokale spots staan uit in Instellingen › Spotting';
	@override String incompleteExchange({required Object fields}) => 'Vul ${fields} in, of zet een ? waar je het niet goed hebt ontvangen';
	@override String incompleteExchangeShift({required Object fields}) => 'Vul ${fields} in, of zet een ? waar je het niet goed hebt ontvangen. Shift+Enter logt het zoals het is';
	@override String get missingBand => 'Geen band';
	@override String get missingMode => 'Geen mode';
	@override String saveFailed({required Object error}) => 'Kon niet opslaan: ${error}';
	@override String deleteFailed({required Object error}) => 'Kon niet verwijderen: ${error}';
	@override String slideNotLogged({required Object call, required Object reason}) => '${call} niet gelogd. ${reason}';
	@override String slideNotLoggedPlain({required Object call}) => '${call} niet gelogd';
	@override String get slideNoCall => 'Spot niet gelogd: er is geen roepnaam';
	@override String get slideEditOpen => 'Er staat een QSO open om te bewerken';
	@override String get slideEntryInProgress => 'In het logpaneel is een invoer bezig';
	@override late final _Translations$loggingControls$info$nl info = _Translations$loggingControls$info$nl._(_root);
}

// Path: formChrome
class _Translations$formChrome$nl extends Translations$formChrome$en {
	_Translations$formChrome$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get untitled => '(zonder titel)';
	@override String get showMore => 'Toon meer';
	@override String get showAll => 'Toon alles';
	@override String get showFewer => 'Toon minder';
	@override String get defaults => 'Standaardwaarden';
	@override String get search => 'Zoeken';
	@override String get clear => 'Wissen';
	@override String get openPage => 'Open pagina';
	@override String get connected => 'Verbonden';
	@override String get notConnected => 'Niet verbonden';
	@override String get manage => 'Beheren';
	@override String get connect => 'Verbinden';
	@override String get formTitle => 'Formulier';
	@override String addItem({required Object label}) => 'Voeg ${label} toe';
	@override String editItem({required Object label}) => 'Bewerk ${label}';
	@override String multiselectStatus({required Object shown, required Object total, required Object selected}) => 'Toont ${shown} van ${total} (${selected} geselecteerd)';
	@override String validationError({required Object error}) => 'Validatiefout: ${error}';
	@override String transformationError({required Object error}) => 'Transformatiefout: ${error}';
	@override String get notANumber => 'Geen getal';
	@override String actionError({required Object error}) => 'Fout: ${error}';
	@override String get removeItem => 'Verwijderen';
	@override String deleteItemTitle({required Object name}) => '${name} verwijderen?';
	@override String get storageUnavailable => 'Inloggegevens niet beschikbaar';
	@override String get notSaved => 'Niet opgeslagen: deze wijziging kon niet worden bewaard';
}

// Path: qsoEditForm
class _Translations$qsoEditForm$nl extends Translations$qsoEditForm$en {
	_Translations$qsoEditForm$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'QSO bewerken';
	@override String get operatorCall => 'Operator';
	@override String get position => 'Positie';
	@override String get ourGrid => 'Ons grid';
	@override String get theirName => 'Naam';
	@override String get theirGrid => 'Grid';
	@override String get theirState => 'Staat';
	@override String get band => 'Band';
	@override String get notes => 'Notities';
	@override String get sectionQso => 'QSO';
	@override String get sectionTheir => 'Hun info';
	@override String get sectionOur => 'Onze info';
	@override String get sectionNotes => 'Notities';
	@override String get theirCity => 'Stad';
	@override String get theirCounty => 'County';
	@override String get theirEntity => 'Entiteit';
	@override String get theirCqZone => 'CQ Zone';
	@override String get theirItuZone => 'ITU Zone';
	@override String get theirArrlSection => 'ARRL-sectie';
	@override String get theirLat => 'Breedtegraad';
	@override String get theirLon => 'Lengtegraad';
	@override String get theirPower => 'Hun vermogen';
}

// Path: qsoList
class _Translations$qsoList$nl extends Translations$qsoList$en {
	_Translations$qsoList$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get empty => 'Nog geen QSO\'s — werk iemand!';
	@override String get bandOrModeWarning => 'Controleer of je band en mode kloppen';
	@override String get today => 'Vandaag';
	@override String get yesterday => 'Gisteren';
	@override String get tomorrow => 'Morgen';
	@override late final _Translations$qsoList$find$nl find = _Translations$qsoList$find$nl._(_root);
}

// Path: loggingPanel
class _Translations$loggingPanel$nl extends Translations$loggingPanel$en {
	_Translations$loggingPanel$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get stats => 'Activatiestatistieken';
	@override String get scoring => 'Puntentelling';
	@override String get duplicates => 'Dupes';
}

// Path: fyi
class _Translations$fyi$nl extends Translations$fyi$en {
	_Translations$fyi$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String swrAlert({required Object swr}) => 'Hoge SWR ${swr}';
	@override String swrWarning({required Object swr}) => 'SWR ${swr}';
	@override String respotIn({required Object seconds}) => 'Opnieuw spotten over ${seconds} s';
	@override String spottedBy({required Object spotter}) => 'Gespot door ${spotter}';
	@override String spottedByOn({required Object spotter, required Object freq}) => 'Gespot door ${spotter} op ${freq}';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
}

// Path: callInfo
class _Translations$callInfo$nl extends Translations$callInfo$en {
	_Translations$callInfo$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get qrz => 'QRZ';
	@override String get showImage => 'Afbeelding tonen';
	@override String loadPhotoFrom({required Object host}) => 'Laad foto van ${host}';
	@override String get imageUnavailable => 'Foto niet beschikbaar';
	@override String get photo => 'Foto';
	@override String get notes => 'Notities';
	@override String distanceTo({required Object distance}) => '${distance} naar';
	@override String distanceBearingTo({required Object distance, required Object bearing}) => '${distance} (${bearing}°) naar';
	@override String distanceBearingsTo({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) naar';
	@override String distanceAway({required Object distance}) => '${distance} verwijderd';
	@override String distanceBearingAway({required Object distance, required Object bearing}) => '${distance} (${bearing}°) verwijderd';
	@override String distanceBearingsAway({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) verwijderd';
	@override String get awayPortable => 'Portabel';
	@override String get awayMobile => 'Mobiel';
	@override String get awayMaritimeMobile => 'Maritiem mobiel';
	@override String get awayAeronauticalMobile => 'Aeronautisch mobiel';
	@override String get awayParachuteMobile => 'Mobiel aan een parachute';
	@override String withAway({required Object place, required Object away}) => '${place} (${away})';
	@override String get thisOpCountOne => '1 QSO in deze activatie';
	@override String thisOpCountOther({required Object count}) => '${count} QSO\'s in deze activatie';
	@override String get otherOpsCountOne => '1 QSO in andere activaties';
	@override String otherOpsCountOther({required Object count}) => '${count} QSO\'s in andere activaties';
	@override String andMore({required Object count}) => '… en ${count} meer';
	@override String withCall({required Object call}) => 'met ${call}';
	@override String fromOperation({required Object where}) => 'uit ${where}';
	@override late final _Translations$callInfo$history$nl history = _Translations$callInfo$history$nl._(_root);
}

// Path: settings
class _Translations$settings$nl extends Translations$settings$en {
	_Translations$settings$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Instellingen';
	@override String get language => 'Taal';
	@override String languageSystem({required Object language}) => 'Volg systeeminstellingen (${language})';
	@override late final _Translations$settings$theme$nl theme = _Translations$settings$theme$nl._(_root);
	@override late final _Translations$settings$themeDescription$nl themeDescription = _Translations$settings$themeDescription$nl._(_root);
	@override String get fontScale => 'Lettergrootte';
	@override late final _Translations$settings$fontScaleOpts$nl fontScaleOpts = _Translations$settings$fontScaleOpts$nl._(_root);
	@override late final _Translations$settings$keepDeviceAwake$nl keepDeviceAwake = _Translations$settings$keepDeviceAwake$nl._(_root);
	@override String get layoutDensity => 'Indelingsdichtheid';
	@override late final _Translations$settings$layoutDensityOpts$nl layoutDensityOpts = _Translations$settings$layoutDensityOpts$nl._(_root);
	@override String layoutDensityClamped({required Object effective}) => 'het venster is te laag, ${effective} wordt gebruikt';
	@override String get layoutDensityAtLimit => 'maximaal';
	@override String get distanceUnits => 'Afstandseenheden';
	@override late final _Translations$settings$distanceUnitsOpts$nl distanceUnitsOpts = _Translations$settings$distanceUnitsOpts$nl._(_root);
	@override String get userInterface => 'Gebruikersinterface';
	@override late final _Translations$settings$logging$nl logging = _Translations$settings$logging$nl._(_root);
	@override late final _Translations$settings$catServer$nl catServer = _Translations$settings$catServer$nl._(_root);
	@override late final _Translations$settings$cluster$nl cluster = _Translations$settings$cluster$nl._(_root);
	@override late final _Translations$settings$spotting$nl spotting = _Translations$settings$spotting$nl._(_root);
	@override late final _Translations$settings$radio$nl radio = _Translations$settings$radio$nl._(_root);
	@override late final _Translations$settings$help$nl help = _Translations$settings$help$nl._(_root);
	@override late final _Translations$settings$exports$nl exports = _Translations$settings$exports$nl._(_root);
	@override late final _Translations$settings$assistants$nl assistants = _Translations$settings$assistants$nl._(_root);
	@override late final _Translations$settings$agentLink$nl agentLink = _Translations$settings$agentLink$nl._(_root);
	@override late final _Translations$settings$extensionSections$nl extensionSections = _Translations$settings$extensionSections$nl._(_root);
	@override late final _Translations$settings$map$nl map = _Translations$settings$map$nl._(_root);
	@override late final _Translations$settings$integrations$nl integrations = _Translations$settings$integrations$nl._(_root);
	@override late final _Translations$settings$linkSenders$nl linkSenders = _Translations$settings$linkSenders$nl._(_root);
	@override late final _Translations$settings$privacy$nl privacy = _Translations$settings$privacy$nl._(_root);
	@override String get operatorCall => 'Operatorroepnaam';
	@override late final _Translations$settings$sync$nl sync = _Translations$settings$sync$nl._(_root);
	@override late final _Translations$settings$peers$nl peers = _Translations$settings$peers$nl._(_root);
	@override String get developerMode => 'Ontwikkelaarsmodus';
	@override late final _Translations$settings$supporter$nl supporter = _Translations$settings$supporter$nl._(_root);
	@override late final _Translations$settings$syncPanel$nl syncPanel = _Translations$settings$syncPanel$nl._(_root);
	@override late final _Translations$settings$accounts$nl accounts = _Translations$settings$accounts$nl._(_root);
	@override late final _Translations$settings$station$nl station = _Translations$settings$station$nl._(_root);
	@override late final _Translations$settings$offlineData$nl offlineData = _Translations$settings$offlineData$nl._(_root);
	@override late final _Translations$settings$profiles$nl profiles = _Translations$settings$profiles$nl._(_root);
	@override late final _Translations$settings$search$nl search = _Translations$settings$search$nl._(_root);
	@override late final _Translations$settings$developer$nl developer = _Translations$settings$developer$nl._(_root);
	@override late final _Translations$settings$about$nl about = _Translations$settings$about$nl._(_root);
	@override late final _Translations$settings$credits$nl credits = _Translations$settings$credits$nl._(_root);
	@override late final _Translations$settings$panels$nl panels = _Translations$settings$panels$nl._(_root);
	@override String get showMoreSettings => 'Toon meer instellingen';
	@override String get gridPrecision => 'Gridprecisie';
	@override late final _Translations$settings$gridPrecisionOpts$nl gridPrecisionOpts = _Translations$settings$gridPrecisionOpts$nl._(_root);
	@override late final _Translations$settings$gridPrecisionDescription$nl gridPrecisionDescription = _Translations$settings$gridPrecisionDescription$nl._(_root);
	@override late final _Translations$settings$systemLists$nl systemLists = _Translations$settings$systemLists$nl._(_root);
}

// Path: commands
class _Translations$commands$nl extends Translations$commands$en {
	_Translations$commands$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get enableSyncFirst => 'Schakel eerst synchronisatie in bij Instellingen.';
	@override String get fullResyncStarted => 'Volledige hersynchronisatie gestart — lokale gegevens zijn eerst geback-upt.';
	@override String noDataFilesMatched({required Object target}) => 'Geen gegevensbestanden gevonden voor "${target}".';
	@override String reloadFailed({required Object error}) => 'Herladen mislukt: ${error}';
	@override String get reloadingAll => 'Alle gegevensbestanden herladen…';
	@override String reloadingTarget({required Object target}) => 'Gegevensbestanden van ${target} herladen…';
	@override String get updatingAllDataFiles => 'Alle gegevensbestanden controleren op updates…';
	@override String updatingDataFiles({required Object names}) => '${names} controleren op updates…';
	@override String updateDataFilesFailed({required Object error}) => 'Bijwerken mislukt: ${error}';
	@override String get appUpdatesNotChecked => 'Deze build controleert niet op updates';
	@override String get appUpToDate => 'De app is up-to-date';
	@override String get appUpdateCheckFailed => 'Kon niet controleren op app-updates';
	@override String get appUpdateNotOpened => 'Er is een update beschikbaar, maar de pagina in de store ging niet open';
	@override String get noCatalogExtensions => 'Geen extensies uit de catalogus geïnstalleerd';
	@override String get extensionCheckFailed => 'Kon de extensiecatalogus niet bereiken';
	@override String get extensionCheckUnderWay => 'De extensiecatalogus wordt al gecontroleerd — probeer het zo opnieuw';
	@override String get extensionsUpToDate => 'Extensies zijn up-to-date';
	@override String extensionsReplaced({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'Een geïnstalleerde extensie is vervangen — zie de kennisgeving',
		other: '${count} geïnstalleerde extensies zijn vervangen — zie de kennisgevingen',
	);
	@override String extensionUpdatesFound({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} extensie-update gevonden',
		other: '${count} extensie-updates gevonden',
	);
	@override String unknownExperiment({required Object token}) => 'Onbekend experiment "${token}"';
	@override String experimentEnabled({required Object name}) => '${name} ingeschakeld';
	@override String experimentDisabled({required Object name}) => '${name} uitgeschakeld';
	@override String get sentryTestSent => 'Testfoutrapport naar Sentry verzonden';
	@override String get idleMetricsEnabled => 'Idle-statistieken ingeschakeld in de statusbalk';
	@override String get idleMetricsDisabled => 'Idle-statistieken uitgeschakeld';
	@override String get sentryTestLocalOnly => 'Sentry is uitgeschakeld in deze build — testfout alleen lokaal gelogd';
	@override String get noOperationOpen => 'Dat commando vereist een geopende activatie';
	@override String get notInChasing => 'Jagen logt buiten elke activatie, dus die opdracht heeft niets te wijzigen';
	@override String get operatorNotInChasing => 'Jagen logt buiten elke activatie: stel de operator in bij Jagend station';
	@override String unknownSegmentKind({required Object kind}) => 'Weet niet hoe ik een \'${kind}\' moet markeren';
	@override String goUnavailable({required Object place}) => '${place} staat niet aan in deze app';
	@override String goUnknown({required Object to}) => 'Weet niet hoe ik naar \'${to}\' moet gaan';
	@override String get goBlocked => 'Sluit eerst het geopende venster';
	@override String get operationAlreadyStarted => 'Deze activatie heeft al een startmarkering';
	@override String get couldNotOpenLocation => 'Pauze toegevoegd, maar kon het locatiescherm niet openen';
	@override String get noTestOperations => 'Geen testactivaties om op te ruimen';
	@override String get purgeTestsUnavailable => 'PURGETESTS moet een bevestigingsvenster tonen, en dat is hier niet beschikbaar';
	@override String get syncAllUnavailable => 'SYNCALL moet een bevestigingsvenster tonen, en dat is hier niet beschikbaar';
	@override String testOperationsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} testactivatie opgeruimd',
		other: '${count} testactivaties opgeruimd',
	);
	@override String purgeTestsSomeFailed({required Object purged, required Object total}) => '${purged} van ${total} testactivaties opgeruimd — de rest mislukte; probeer PURGETESTS opnieuw';
	@override String testContactsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} test-QSO zonder activatie opgeruimd',
		other: '${count} test-QSO\'s zonder activatie opgeruimd',
	);
	@override String get purgeTestsContactsFailed => 'De testactivaties zijn opgeruimd, maar de test-QSO\'s zonder activatie mislukten; probeer PURGETESTS opnieuw';
	@override String get purgeTestsNothingToDo => 'Er is niets opgeruimd';
	@override String receivedPurgesSomeFailed({required Object removed, required Object total}) => '${removed} van ${total} testactivaties verwijderd — de rest mislukte; probeer Bekijken opnieuw';
	@override String get receivedPurgesFailed => 'Kon die testactivaties niet verwijderen — probeer Bekijken opnieuw';
	@override String receivedPurgesPending({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} testactivatie is op een ander apparaat verwijderd',
		other: '${count} testactivaties zijn op een ander apparaat verwijderd',
	);
	@override String get receivedPurgesReview => 'Bekijken';
	@override String get settingOn => 'Aan';
	@override String get settingOff => 'Uit';
	@override String get settingEmpty => '(leeg)';
	@override String get settingSecretSet => '(ingesteld)';
	@override String get settingSecretUnset => '(niet ingesteld)';
	@override String settingSelectedCount({required Object count}) => '${count} geselecteerd';
	@override String get settingExpectsOnOff => 'on of off';
	@override String settingExpectsOneOf({required Object choices}) => 'een van: ${choices}';
	@override String get settingExpectsNumber => 'een getal';
	@override String settingVanished({required Object label}) => '“${label}” is niet meer beschikbaar';
	@override String get noCwKeyer => 'Geen verbonden radio kan CW sleutelen';
	@override String get noKeyer => 'Geen verbonden radio kan CW sleutelen of spraakgeheugens afspelen';
	@override String get keyerNeedsOperation => 'Open een activatie om de CW-keyer te gebruiken';
	@override String get esmExperimentOff => 'Enter verzendt berichten staat uit — zet het aan met EXP ESM';
	@override String cwSending({required Object text}) => 'CW verzenden: ${text}';
	@override String cwMessageError({required Object n, required Object error}) => 'CW-bericht F${n}: ${error}';
	@override String cwMessageNotRendered({required Object n}) => 'CW-bericht F${n} is niet verzonden: de extensies zijn nog niet klaar';
	@override String voiceMessageError({required Object n, required Object error}) => 'Spraakbericht M${n}: ${error}';
	@override String get voiceMessageNotRendered => 'de extensies zijn nog niet klaar';
	@override String so2rRadioCannotKey({required Object radio}) => 'Niets verzonden: Radio ${radio} kan dat niet sleutelen';
	@override String opStyleUnknown({required Object opStyle}) => 'Geen werkwijze: ${opStyle}';
	@override String get opStyleTrackingOff => 'Het bijhouden van Run/S&P staat uit — zet het aan in Instellingen › Loggen';
	@override String get opStyleNeedsOperation => 'Open een activatie om Run of S&P in te stellen';
	@override String get so2rNoRadioB => 'Niets verzonden: kies een Radio B in Stationsconfiguratie om vanuit deze set te sleutelen';
	@override String get swapExperimentOff => 'SO2R staat uit — zet het aan met EXP SO2R';
	@override String get swapNeedsOperation => 'Open een activatie om radio\'s te wisselen';
	@override String get swapNoRadioB => 'Niets gewisseld: kies een Radio B in Stationsconfiguratie';
	@override String get swapEditing => 'Niets gewisseld: rond eerst het bewerken van het QSO af';
	@override String swapOnAir({required Object radio}) => 'Niets gewisseld: Radio ${radio} is aan het zenden';
	@override String swapKeyerBusy({required Object radio}) => 'Niets gewisseld: Radio ${radio} heeft berichten die lopen of wachten';
	@override String get swapLocked => 'Niets gewisseld: deze activatie kan nu geen wijzigingen aannemen';
	@override String get swapDone => 'Radio A en B gewisseld';
	@override String swapNotConnected({required Object radio}) => 'Gewisseld, maar Radio ${radio} is niet verbonden en is niet verzet';
	@override String get swapNoneConnected => 'Gewisseld, maar geen van beide radio\'s is verbonden, dus geen van beide is verzet';
	@override String get swapSplitDone => 'A en B gewisseld';
	@override String get swapSplitOnAir => 'Niets gewisseld: de radio is aan het zenden';
	@override String get swapNothing => 'Niets te wisselen: split staat uit';
	@override String settingNotStored({required Object label}) => '“${label}” accepteerde die waarde niet';
}

// Path: commandDialog
class _Translations$commandDialog$nl extends Translations$commandDialog$en {
	_Translations$commandDialog$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Zoek roepnamen of typ een commando';
	@override String noResults({required Object text}) => 'Niets gevonden voor “${text}”';
	@override String get sectionCommands => 'Commando\'s';
	@override String get sectionGoTo => 'Ga naar';
	@override String get sectionOperations => 'Activaties';
	@override String get goHome => 'Start';
	@override String get goSettings => 'Instellingen';
	@override String get goNewOperation => 'Nieuwe activatie';
	@override String get sectionSuggestions => 'Probeer';
	@override String get lookingUp => 'Roepnaam opzoeken…';
	@override String get blockedByPane => 'Kan geen commando\'s gebruiken zolang een paneel of venster open is';
}

// Path: sets
class _Translations$sets$nl extends Translations$sets$en {
	_Translations$sets$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get newFolder => 'Nieuwe map';
	@override String get deleteFolder => 'Map verwijderen';
	@override String deleteFolderConfirm({required Object name}) => 'De map ${name} verwijderen? Wat erin zit, gaat een niveau omhoog.';
	@override String get rename => 'Naam wijzigen';
	@override String get duplicate => 'Dupliceren';
	@override String duplicateName({required Object name}) => 'Kopie van ${name}';
	@override String duplicateFailed({required Object name, required Object error}) => 'Kon ${name} niet dupliceren: ${error}';
	@override String get moveTo => 'Verplaatsen naar…';
	@override String moveTitle({required Object name}) => '${name} verplaatsen naar';
	@override String get topLevel => 'Hoogste niveau';
	@override String get export => 'Exporteren…';
	@override String get import => 'Importeren…';
	@override String get delete => 'Verwijderen…';
	@override String get deleteSet => 'Set verwijderen';
	@override String deleteConfirm({required Object name}) => '${name} verwijderen? Dit kan niet ongedaan worden gemaakt.';
	@override String deleteFailed({required Object name, required Object error}) => 'Kon ${name} niet verwijderen: ${error}';
	@override String get inUse => 'In gebruik';
	@override String actions({required Object name}) => 'Acties voor ${name}';
	@override String get empty => 'Lege map';
	@override String exported({required Object location}) => 'Opgeslagen in ${location}';
	@override String exportedNamed({required Object names}) => '${names} opgeslagen';
	@override String exportFailed({required Object error}) => 'Kon niet exporteren: ${error}';
	@override String importPickerFailed({required Object error}) => 'Kon het bestand niet openen: ${error}';
	@override String importFailed({required Object filename, required Object error}) => 'Kon ${filename} niet importeren: ${error}';
	@override String imported({required Object name}) => '${name} geïmporteerd';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename} is geen set die deze app kan lezen: ${problem}';
	@override String get problemUnreadable => 'het is geen setbestand';
	@override String get problemWrongKind => 'het bevat een ander soort set';
	@override String get problemNewerVersion => 'het is geschreven door een nieuwere versie van de app';
	@override String get problemMalformed => 'delen ervan zijn beschadigd';
	@override String get extensionsFolder => 'Extensies';
	@override String offeredLocked({required Object name, required Object extension, required Object manage}) => '${name} komt uit de extensie ${extension}.\nDupliceer het in ${manage} en gebruik de kopie om wijzigingen aan te brengen.';
	@override String importedWithProblems({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${name} geïmporteerd, met ${n} probleem',
		other: '${name} geïmporteerd, met ${n} problemen',
	);
	@override String get problems => 'Problemen…';
	@override String problemsTitle({required Object name}) => 'Problemen in ${name}';
	@override String problemCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} probleem',
		other: '${n} problemen',
	);
}

// Path: themes
class _Translations$themes$nl extends Translations$themes$en {
	_Translations$themes$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get label => 'Kleurenthema';
	@override String get title => 'Thema\'s';
	@override String get manage => 'Thema\'s beheren…';
	@override String get builtIn => 'Ham2K';
	@override String get starterName => 'Mijn thema';
	@override String get fileLabel => 'Ham2K-thema';
	@override String get fileStem => 'Thema';
	@override String get missing => 'Dit thema staat niet op dit apparaat';
	@override late final _Translations$themes$modeFixed$nl modeFixed = _Translations$themes$modeFixed$nl._(_root);
	@override String get replaceTitle => 'Thema vervangen';
	@override String replaceText({required Object name}) => 'Je hebt ${name} al. Vervangen door dit bestand, of beide houden?';
	@override String get replace => 'Vervangen';
	@override String get keepBoth => 'Beide houden';
	@override String get allLayouts => 'Kleurenthema voor alle indelingen';
	@override String get overrideOption => 'Aanpassen…';
	@override String get overrideEdit => 'Aanpassing bewerken…';
	@override String overrideTitle({required Object name}) => 'Thema-aanpassing voor ${name}';
	@override String get overrideColors => 'Kleuren';
	@override String get overrideColorsHelp => 'Stel kleuren in en pas ze aan zoals een themabestand dat doet, bovenop het thema en de modus die hierboven zijn gekozen.';
	@override String get overrideUnreadable => 'Uit deze tekst kan geen aanpassing worden gelezen.';
}

// Path: keyboardShortcuts
class _Translations$keyboardShortcuts$nl extends Translations$keyboardShortcuts$en {
	_Translations$keyboardShortcuts$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sneltoetsen';
	@override String get description => 'Toetscombinaties aanpassen';
	@override String get search => 'Zoek commando\'s en toetsen';
	@override late final _Translations$keyboardShortcuts$sets$nl sets = _Translations$keyboardShortcuts$sets$nl._(_root);
	@override String get resetAll => 'Alles resetten';
	@override String get resetAllTitle => 'Alle sneltoetsen resetten?';
	@override String get resetAllBody => 'Elk commando krijgt zijn standaardtoetsen terug, en de toetsen die aan getypte commando\'s zijn gekoppeld worden verwijderd.';
	@override String get resetAllKeepsMidi => 'Commando\'s behouden de MIDI-bedieningselementen die eraan gekoppeld zijn.';
	@override String get reset => 'Resetten';
	@override String get noKey => 'Geen toets';
	@override String get changed => 'Gewijzigd';
	@override String conflict({required Object keys, required Object commands}) => '${keys} is ook gekoppeld aan ${commands}';
	@override String get groupApp => 'App';
	@override String get groupKeying => 'Sleutelen';
	@override String get groupStation => 'Station';
	@override String get groupLogging => 'Loggen';
	@override String get groupCommands => 'Commando\'s';
	@override String get groupFixed => 'Vaste toetsen';
	@override String get contextApp => 'Overal';
	@override String get contextLogView => 'Weergaven Activatie, Jagen en Logboeken';
	@override String get contextOperation => 'Activatieweergave, bij het sleutelen van een CAT-radio';
	@override String get contextLogging => 'In het logpaneel';
	@override String get contextStation => 'Weergaven Activatie en Jagen';
	@override String get addCommand => 'Commando toevoegen…';
	@override String unknownCommand({required Object command}) => 'Onbekend commando: ${command}';
	@override late final _Translations$keyboardShortcuts$command$nl command = _Translations$keyboardShortcuts$command$nl._(_root);
	@override late final _Translations$keyboardShortcuts$fixed$nl fixed = _Translations$keyboardShortcuts$fixed$nl._(_root);
	@override late final _Translations$keyboardShortcuts$editor$nl editor = _Translations$keyboardShortcuts$editor$nl._(_root);
	@override late final _Translations$keyboardShortcuts$file$nl file = _Translations$keyboardShortcuts$file$nl._(_root);
	@override late final _Translations$keyboardShortcuts$modifier$nl modifier = _Translations$keyboardShortcuts$modifier$nl._(_root);
	@override late final _Translations$keyboardShortcuts$platform$nl platform = _Translations$keyboardShortcuts$platform$nl._(_root);
}

// Path: expiredBuild
class _Translations$expiredBuild$nl extends Translations$expiredBuild$en {
	_Translations$expiredBuild$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Deze build is verlopen';
	@override String get body => 'Ga naar ham2k.com voor een nieuwere versie.';
	@override String get visit => 'Naar ham2k.com';
	@override String get dismiss => 'Toch doorgaan';
}

// Path: staleness
class _Translations$staleness$nl extends Translations$staleness$en {
	_Translations$staleness$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get codePushFloorTitle => 'Er wacht een belangrijke update';
	@override String get codePushFloorBody => 'Deze versie bevat een oplossing die je nog niet hebt.';
	@override String get restartToApply => 'Start de app opnieuw om de update toe te passen.';
	@override String get quitAndReopen => 'Sluit de app af en open hem opnieuw om de update toe te passen.';
	@override String get reopenToApply => 'Sluit de app en open hem opnieuw om de update toe te passen.';
	@override String get ignoreForNow => 'Voorlopig negeren';
}

// Path: spotting
class _Translations$spotting$nl extends Translations$spotting$en {
	_Translations$spotting$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get noQsoYet => 'Nog geen QSO gelogd om te spotten.';
	@override String get setFrequencyFirst => 'Stel eerst een frequentie in.';
	@override String get nothingToSpot => 'Niets te spotten — geen extensie biedt hier spotten aan.';
	@override String noSuchSource({required Object source, required Object sources}) => 'Geen spotbron komt overeen met "${source}" — geïnstalleerd: ${sources}.';
	@override String sourceNotOffered({required Object source, required Object sources}) => '"${source}" spot hier niet — beschikbaar: ${sources}.';
	@override String selfSpotTo({required Object sources}) => 'Zelfspotten naar ${sources}?';
	@override String selfSpotToWithComment({required Object sources, required Object comment}) => 'Zelfspotten naar ${sources} met "${comment}"?';
	@override String selfSpottingTo({required Object sources}) => 'Zelfspotten naar ${sources}…';
	@override String selfSpottingToComment({required Object sources, required Object comment}) => 'Zelfspotten naar ${sources}: ${comment}';
	@override String spotLastTo({required Object sources}) => 'Laatst gelogde QSO spotten naar ${sources}?';
	@override String spotLastToWithComment({required Object sources, required Object comment}) => 'Laatst gelogde QSO spotten naar ${sources} met "${comment}"?';
	@override String spottingLastTo({required Object sources}) => 'Spotten van laatste QSO naar ${sources}…';
	@override String spottingLastToComment({required Object sources, required Object comment}) => 'Spotten van laatste QSO naar ${sources}: ${comment}';
	@override String spotCallTo({required Object call, required Object sources}) => '${call} spotten naar ${sources}?';
	@override String spotCallToWithComment({required Object call, required Object sources, required Object comment}) => '${call} spotten naar ${sources} met "${comment}"?';
	@override String spottingCallTo({required Object call, required Object sources}) => 'Spotten van ${call} naar ${sources}…';
	@override String spottingCallToComment({required Object call, required Object sources, required Object comment}) => 'Spotten van ${call} naar ${sources}: ${comment}';
	@override String get incompleteCall => 'Kan een onvolledige roepnaam niet spotten — maak de roepnaam eerst af.';
	@override String notACall({required Object call}) => 'Kan ${call} niet spotten — het is geen roepnaam.';
	@override String get needsLiveTime => 'Spots worden alleen bij de actuele tijd geplaatst.';
	@override String spotFailed({required Object source, required Object message}) => '${source} mislukt: ${message}';
	@override String get unknownError => 'onbekende fout';
	@override String get notSent => 'Spot niet verzonden.';
	@override String get allSkipped => 'Spot niet verzonden: elke spotbron heeft hem overgeslagen.';
	@override String get notRefreshedOffline => 'Geen verbinding — spots zijn niet ververst';
	@override String get noDestination => 'Spot niet verzonden: geen bestemming neemt hem aan — zie Bestemmingen in de Spotting-instellingen.';
	@override String get noAutoDestination => 'Geen bestemming neemt automatisch opnieuw spotten aan — zie Bestemmingen in de Spotting-instellingen.';
}

// Path: dataFiles
class _Translations$dataFiles$nl extends Translations$dataFiles$en {
	_Translations$dataFiles$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get downloading => 'Downloaden…';
	@override String get upToDate => 'Al up-to-date';
	@override String downloadFailedTitle({required Object name}) => 'Kon ${name} niet downloaden';
	@override String get downloadFailedWebHint => 'Dit kan een netwerkprobleem zijn, of de host van deze link ondersteunt geen directe downloads vanuit een webbrowser. Probeer de desktop- of mobiele app, of een andere hostinglocatie.';
	@override String get downloadTimedOut => 'De server deed er te lang over om te reageren. Probeer het later opnieuw.';
	@override String downloadServerError({required Object host, required Object status}) => '${host} reageerde met een fout (HTTP ${status}). Probeer het later opnieuw.';
	@override String downloadNotAvailable({required Object host, required Object status}) => '${host} kon dit bestand niet leveren (HTTP ${status}). Controleer of het adres nog klopt.';
	@override String downloadRefused({required Object host}) => '${host} is geen adres waarvan deze extensie mag downloaden.';
	@override String downloadNotADatabase({required Object host}) => '${host} antwoordde met iets anders dan het bestand — vaak de inlogpagina van een wifinetwerk. Probeer het opnieuw zodra je online bent.';
	@override String n1mmHistoryNoMatch({required Object stem}) => 'N1MM heeft geen Call History-bestand voor ${stem}.';
	@override String n1mmHistoryUnavailable({required Object stem}) => 'De Call History-download van N1MM voor ${stem} is mislukt. Probeer het later opnieuw.';
	@override String processingFailedTitle({required Object name}) => 'Kon ${name} niet verwerken';
	@override String importTooSmall({required Object imported, required Object existing}) => 'De download had maar ${imported} van de ${existing} records op dit apparaat, dus de weggelaten records zijn behouden. Ververs hem in Instellingen › Offline gegevens om hem toch te accepteren.';
	@override String importedRecords({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} record geïmporteerd voor ${label}.',
		other: '${count} records geïmporteerd voor ${label}.',
	);
	@override String importedData({required Object label}) => 'Gegevens geïmporteerd voor ${label}.';
	@override String get cleanedUpTitle => 'Extensiegegevens opgeruimd';
	@override String removedData({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'Gegevens van ${count} gegevensbestand verwijderd van extensies die niet meer geïnstalleerd zijn.',
		other: 'Gegevens van ${count} gegevensbestanden verwijderd van extensies die niet meer geïnstalleerd zijn.',
	);
	@override String recordsProgress({required Object end, required Object total}) => '${end} / ${total} records';
	@override String recordsSoFar({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} record',
		other: '${count} records',
	);
	@override String get definitionUnavailable => 'De bron van het bestand leverde geen definitie — de extensie is mogelijk aan het herstarten of verkeerd geconfigureerd. Probeer het zo opnieuw.';
}

// Path: updates
class _Translations$updates$nl extends Translations$updates$en {
	_Translations$updates$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get updateAvailable => 'Update beschikbaar';
	@override String newVersionAvailable({required Object version}) => 'Er is een nieuwe versie (${version}) beschikbaar.';
	@override String get getIt => 'Ophalen';
	@override String get ok => 'OK';
	@override String get updateReady => 'Update klaar';
	@override String get restartToApply => 'Er is een update gedownload. Herstart om hem toe te passen.';
	@override String get appliesNextLaunch => 'Er is een update gedownload. Die wordt toegepast als je de app de volgende keer opent.';
	@override String get restartNow => 'Nu herstarten';
	@override String get reloadToUpdate => 'Er is een nieuwere versie van deze pagina beschikbaar. Herlaad om hem te krijgen.';
	@override String get reloadNow => 'Nu herladen';
	@override String get checkForUpdates => 'Controleer op updates';
	@override String get checkingForUpdates => 'Controleren op updates…';
	@override String get upToDate => 'Up-to-date';
	@override String get checkFailed => 'Kon niet op updates controleren';
	@override String get automaticChecks => 'Automatisch controleren';
	@override String get automaticChecksDescription => 'Zoekt op de achtergrond naar nieuwe versies, vanaf de volgende keer dat je de app start';
}

// Path: extensionService
class _Translations$extensionService$nl extends Translations$extensionService$en {
	_Translations$extensionService$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get runtimeNotReady => 'Extensieomgeving niet klaar.';
	@override String testFailed({required Object error}) => 'Test mislukt: ${error}';
	@override String connectedAs({required Object identity}) => 'Verbonden als ${identity}';
	@override String get invalidFieldConfiguration => 'Ongeldige veldconfiguratie';
	@override String get invalidValue => 'Ongeldige waarde';
	@override String validationError({required Object error}) => 'Validatiefout: ${error}';
	@override String actionFailed({required Object error}) => 'Actie mislukt: ${error}';
	@override String get commandFailed => 'Het commando kon niet worden uitgevoerd';
	@override String commandMayNotChangeSettings({required Object name}) => '${name} kan geen instellingen wijzigen: daar heeft het bij de installatie niet om gevraagd';
	@override String commandMayNotControlRadio({required Object name}) => '${name} kan de radio niet besturen: daar heeft het bij de installatie niet om gevraagd';
	@override String commandDeveloperOnly({required Object name}) => '${name} kan dat niet uitvoeren: het is een van de eigen ontwikkelaarscommando\'s van de app';
	@override String changedSetting({required Object name, required Object setting, required Object value}) => '${name} heeft ${setting} ingesteld op ${value}';
	@override String switchedLayout({required Object name, required Object layout}) => '${name} is overgeschakeld naar de indeling ${layout}';
	@override String addedLayout({required Object name, required Object layout}) => '${name} heeft de indeling ${layout} toegevoegd';
	@override String changedLayout({required Object name, required Object layout}) => '${name} heeft de indeling ${layout} gewijzigd';
	@override String removedLayout({required Object name, required Object layout}) => '${name} heeft de indeling ${layout} verwijderd';
	@override String changedTheme({required Object name}) => '${name} heeft de kleuren gewijzigd';
	@override String restoredTheme({required Object name}) => '${name} heeft je kleuren teruggezet';
	@override String settingChangeFailed({required Object name}) => '${name} kon een instelling niet wijzigen';
	@override String layoutChangeFailed({required Object name}) => '${name} kon de indelingen niet wijzigen';
	@override String themeChangeFailed({required Object name}) => '${name} kon de kleuren niet wijzigen';
	@override String commandDescribeBy({required Object describe, required Object extension}) => '${describe} · ${extension}';
	@override String get reportUnavailable => 'Meldingen kunnen nu niet worden verzonden';
	@override String get stashUnavailable => 'Ham2K File Stash is nu niet bereikbaar';
	@override String activitySearchSourcesFailed({required Object names}) => 'Geen antwoord van ${names} op het zoeken naar activiteiten, dus er kunnen resultaten ontbreken.';
	@override String get activitySearchSomeSourcesFailed => 'Sommige activiteitsextensies beantwoordden de zoekopdracht niet, dus er kunnen resultaten ontbreken.';
	@override String timersSuspendedBudget({required Object name}) => '${name} besteedde te veel tijd aan zijn timers. Ze zijn gestopt tot de extensies herstarten.';
	@override String timersSuspendedFailures({required Object name}) => 'De timers van ${name} bleven mislukken. Ze zijn gestopt tot de extensies herstarten.';
	@override String timersSuspendedInterrupted({required Object name}) => '${name} bleef hangen in een timer. De timers zijn gestopt tot de extensies herstarten.';
}

// Path: gpsFollower
class _Translations$gpsFollower$nl extends Translations$gpsFollower$en {
	_Translations$gpsFollower$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get noPermissionTitle => 'Live GPS-locatie is gepauzeerd';
	@override String get noPermission => 'De locatie van dit apparaat kan niet worden bepaald. Sta locatietoegang toe om de locatie van de activatie live te houden.';
}

// Path: operationLocationScreen
class _Translations$operationLocationScreen$nl extends Translations$operationLocationScreen$en {
	_Translations$operationLocationScreen$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Activatielocatie';
	@override String get selectedLocation => 'Geselecteerde locatie';
	@override String get gridSquare => 'Grid square';
	@override String get gridInvalid => 'Vereist 4, 6, 8 of 10 tekens, zoals FN31pr';
	@override String get suggestedLocations => 'Voorgestelde locaties';
	@override String get deviceGps => 'GPS van apparaat';
	@override String peerGps({required Object device}) => 'GPS van ${device}';
	@override String receiverGps({required Object receiver}) => 'GPS van ${receiver}';
	@override String get liveGps => 'Live GPS-locatie';
	@override String liveGpsNow({required Object grid}) => '${grid} nu — elke 5 minuten bijgewerkt';
	@override String get locating => 'Locatie bepalen…';
	@override String get gpsUnavailable => 'Locatie niet beschikbaar';
	@override String get permissionDenied => 'Locatietoestemming geweigerd';
	@override String get permissionBlocked => 'Locatietoestemming geblokkeerd';
	@override String get moreDetails => 'Meer details';
	@override String get stateOrProvince => 'Staat of provincie (optioneel)';
	@override String get controlsUnavailableTitle => 'Bedieningselementen van activiteit niet beschikbaar';
	@override String get controlsUnavailableReason => 'Deze referenties zijn nog bruikbaar; alleen hun activiteiten waren niet bereikbaar.';
	@override String get controlsUnavailableRetry => 'Opnieuw proberen';
	@override String get county => 'County (optioneel)';
}

// Path: versionLabel
class _Translations$versionLabel$nl extends Translations$versionLabel$en {
	_Translations$versionLabel$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String version({required Object version}) => 'Versie ${version}';
	@override String patch({required Object patch}) => 'Patch ${patch}';
	@override String build({required Object build}) => 'build ${build}';
}

// Path: notices
class _Translations$notices$nl extends Translations$notices$en {
	_Translations$notices$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get emptyHistory => 'Nog geen kennisgevingen';
	@override String get webStorageInMemory => 'Deze browser kon geen permanente opslag bieden — het logboek staat alleen in het geheugen en gaat VERLOREN als dit tabblad sluit. Gebruik een recente Chrome, Firefox, Safari of Edge.';
	@override String get webStorageUnreliable => 'Deze browser gebruikt reserve-opslag die niet veilig is met meerdere tabbladen — houd één tabblad open, en laat synchronisatie aan.';
	@override String get logFromNewerBuildTitle => 'Dit logboek vereist een nieuwere versie';
	@override String logFromNewerBuild({required Object storage, required Object understood, required Object location}) => 'Je logboek is geschreven door een nieuwere versie van deze app (opslagversie ${storage}; deze versie begrijpt ${understood}), dus het kan niet worden geopend en nieuwe QSO\'s worden niet opgeslagen. Installeer de nieuwere versie opnieuw — of, als je deze build bewust gebruikt, laat hem dan een andere gegevensmap gebruiken. Het logboek staat in ${location}';
	@override String logFromNewerBuildNoLocation({required Object storage, required Object understood}) => 'Je logboek is geschreven door een nieuwere versie van deze app (opslagversie ${storage}; deze versie begrijpt ${understood}), dus het kan niet worden geopend en nieuwe QSO\'s worden niet opgeslagen. Open dit logboek in plaats daarvan met die nieuwere versie.';
	@override String get uncleanQuit => 'Deze app werd de vorige keer afgesloten voordat alles was opgeslagen, dus je meest recente wijzigingen kunnen ontbreken.';
	@override String get unfinishedImportTitle => 'Een import is niet voltooid';
	@override String unfinishedImport({required Object filename, required Object total}) => 'Deze app werd afgesloten voordat het importeren van ${filename} klaar was, dus een deel van de ${total} QSO\'s kan ontbreken. Importeer het bestand opnieuw om de rest toe te voegen: QSO\'s die al in het logboek staan, worden herkend en niet dubbel toegevoegd.';
	@override String get quitDuringImportTitle => 'Er loopt nog een import';
	@override String quitDuringImport({required Object filename, required Object written, required Object total}) => '${filename} wordt nog geïmporteerd (${written} van ${total} QSO\'s). Als je nu afsluit, stopt de import op dat punt.';
	@override String get quitDuringImportKeep => 'Doorgaan met importeren';
	@override String get quitDuringImportQuit => 'Toch afsluiten';
	@override String get preferencesRestoredTitle => 'Instellingen hersteld uit een back-up';
	@override String get preferencesRestored => 'Het instellingenbestand kon niet worden gelezen, dus de app heeft de laatste goede kopie ervan hersteld. Wat je in je vorige sessie hebt gewijzigd, moet je mogelijk opnieuw instellen. Het onleesbare bestand staat ernaast, met de naam shared_preferences.corrupt-….json.';
	@override String get preferencesResetTitle => 'Instellingen teruggezet';
	@override String get preferencesReset => 'Het instellingenbestand kon niet worden gelezen en er was geen back-up om op terug te vallen, dus de app is gestart met de standaardwaarden. Het onleesbare bestand staat in de gegevensmap van de app, met de naam shared_preferences.corrupt-….json.';
	@override String autoConnectHeldTitle({required Object name}) => '${name} is niet automatisch verbonden';
	@override String autoConnectHeld({required Object name}) => 'Deze app reageerde niet meer de vorige keer dat hij verbinding begon te maken met ${name}, dus deze keer is dat overgeslagen om het niet opnieuw te riskeren. Controleer of de radio aan staat en de kabel is aangesloten, en druk dan in Instellingen bij die radio op Verbinden.';
	@override String get keychainMoveTitle => 'Sommige wachtwoorden konden niet worden verplaatst';
	@override String get keychainMove => 'Ham2K Power Logger bewaart zijn wachtwoorden en inloggegevens nu onder zijn eigen naam in de sleutelhanger, maar een deel van de jouwe kon daar nog niet naartoe worden verplaatst. Tot je een keuze maakt, blijft de app ze gebruiken waar ze nu staan. Kies Opnieuw proberen om het nog eens te proberen — macOS vraagt mogelijk om het wachtwoord van je inlogsleutelhanger — of ga verder zonder en voer ze waar nodig opnieuw in.';
	@override String get keychainMoveRetry => 'Opnieuw proberen';
	@override String get keychainMoveContinue => 'Doorgaan zonder';
	@override String get syncAccountReplacedTitle => 'Deze Mac synchroniseert met een nieuw account';
	@override String so2rSplit({required Object radio}) => 'Radio ${radio} werkt split onder SO2R.';
	@override String get so2rSplitEnd => 'Split beëindigen';
	@override String syncAccountReplaced({required Object account, required Object previous}) => 'De app kon de synchronisatie-identiteit van deze Mac niet meenemen toen hij zijn wachtwoorden in de sleutelhanger verplaatste, dus de synchronisatieserver heeft hem op een nieuw account (#${account}) gezet en je logboek synchroniseert nu daar. Wil je in plaats daarvan met je vorige account (#${previous}) synchroniseren, koppel deze Mac er dan opnieuw aan in de synchronisatie-instellingen.';
}

// Path: syncAccount
class _Translations$syncAccount$nl extends Translations$syncAccount$en {
	_Translations$syncAccount$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String anonymous({required Object id}) => 'Anoniem account (#${id})';
	@override String pendingConfirmation({required Object email}) => '${email} (bevestiging in afwachting)';
	@override String pendingConfirmationWithId({required Object email, required Object id}) => '${email} (bevestiging in afwachting - #${id})';
}

// Path: deepLink
class _Translations$deepLink$nl extends Translations$deepLink$en {
	_Translations$deepLink$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get needsAnOperation => 'Start eerst een activatie en verzend dat QSO dan opnieuw';
	@override String get waitingInOperation => 'Dat QSO wacht in de activatie achter dit scherm';
	@override String get waitingInChasing => 'Dat QSO wacht in Jagen, achter dit scherm';
	@override String unknownActivities({required Object refs}) => 'Dit apparaat heeft geen activiteit voor ${refs}, dus die referenties zijn weggelaten';
	@override String activitiesUnavailable({required Object refs}) => 'Kon je activiteiten niet bereiken, dus ${refs} is weggelaten — probeer die link opnieuw';
	@override String askTitle({required Object sender}) => 'Link van ${sender}';
	@override String get askTitleUnknown => 'Link van een andere app';
	@override String askTune({required Object where}) => 'Radio afstemmen op ${where}?';
	@override String askQso({required Object calls}) => 'Een QSO invullen met ${calls}?';
	@override String askQsoTuned({required Object calls, required Object where}) => 'Een QSO invullen met ${calls} en de radio afstemmen op ${where}?';
	@override String askOperation({required Object refs}) => 'De activatie voor ${refs} openen, en er zo nodig een starten?';
	@override String get askJoin => 'Vragen om deel te nemen aan de gedeelde activatie van deze link?';
	@override String askRemember({required Object sender}) => 'Niet meer vragen bij links van ${sender}';
	@override String get askRememberUnknown => 'Niet meer vragen bij links van andere apps';
	@override String get allow => 'Toestaan';
	@override String get deny => 'Weigeren';
}

// Path: confirmDevice
class _Translations$confirmDevice$nl extends Translations$confirmDevice$en {
	_Translations$confirmDevice$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Apparaat bevestigen';
	@override String get codePrompt => 'Voer de code in die wordt getoond op het apparaat dat aan dit account wil deelnemen.';
	@override String get code => 'Code';
	@override String get lookUp => 'Opzoeken';
	@override String get codeNotFound => 'Geen verzoek gevonden bij die code. Codes verlopen na 10 minuten — vraag het andere apparaat om een nieuwe.';
	@override String get linkExpired => 'Die link is verlopen. Laat het andere apparaat een nieuwe QR-code tonen.';
	@override String areYouSure({required Object device}) => '${device} aan dit account koppelen?';
	@override String get unnamedDevice => 'een naamloos apparaat';
	@override String get grantWarning => 'Het kan dan elke activatie en elk QSO in dit account lezen en wijzigen.';
	@override String get needsSyncTitle => 'Dit apparaat synchroniseert nog niet';
	@override String get needsSyncText => 'Zet synchronisatie met Ham2K Log Filer aan en koppel dit apparaat aan een account voordat het een ander apparaat kan toelaten.';
	@override String get malformedRequest => 'De synchronisatieserver stuurde een verzoek dat deze app niet kon lezen. Vraag het andere apparaat het opnieuw te proberen.';
	@override String get linkIt => 'Apparaat koppelen';
}

// Path: switchAccounts
class _Translations$switchAccounts$nl extends Translations$switchAccounts$en {
	_Translations$switchAccounts$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get noAccountDetails => 'Nog geen accountgegevens';
	@override String get currentAccount => 'Huidig account';
	@override String get otherAccounts => 'Andere accounts';
	@override String get linkToAnother => 'Koppelen aan een ander account';
	@override String get linkWithSibling => 'Koppelen met andere Ham2K-app';
	@override String get linkWithPolo => 'Koppelen met account in oudere versie';
	@override String get linkWithSiblingDescription => 'Je hebt een andere Ham2K-app geïnstalleerd. Koppel met het account dat daar in gebruik is.';
	@override String siblingPrompt({required Object app}) => 'Keur het verzoek goed in ${app} en kom dan hier terug.';
	@override String openSiblingAgain({required Object app}) => '${app} opnieuw openen';
	@override String get siblingNoGrant => 'Werkte het niet? Open het opnieuw, of ga terug en koppel op een andere manier.';
	@override String siblingOpenFailed({required Object app}) => 'Kon ${app} niet openen.';
	@override String siblingLinkRenewed({required Object app}) => 'De link was verlopen en er staat een nieuwe klaar — open ${app} opnieuw.';
	@override String get tryAgain => 'Opnieuw proberen';
	@override String get linkWithQr => 'Koppelen met een QR-code';
	@override String get linkWithQrDescription => 'Scan hem vanaf een apparaat dat het account al gebruikt';
	@override String get linkWithEmail => 'Koppelen met een e-mailadres';
	@override String get linkWithEmailDescription => 'Bevestigen met een code of een e-maillink';
	@override String get enterEmailPrompt => 'Voer het e-mailadres in van het account dat dit apparaat moet gebruiken.';
	@override String get emailAddress => 'E-mailadres';
	@override String get linkAccount => 'Account koppelen';
	@override String get copiedCode => 'Code naar klembord gekopieerd';
	@override String get copyCode => 'Kopieer code';
	@override String codePrompt({required Object email}) => 'Open de Ham2K-app op een apparaat dat al gekoppeld is met ${email} en voer deze code in om het verzoek goed te keuren:';
	@override String get waitingForConfirmation => 'Wachten op bevestiging…';
	@override String get sendEmailInstead => 'In plaats daarvan een bevestigingsmail verzenden';
	@override String emailSent({required Object email}) => 'Er is een e-mail verzonden naar ${email}. Open hem en bevestig het verzoek om dit apparaat te koppelen.';
	@override String get resendEmail => 'E-mail opnieuw verzenden';
	@override String get qrPrompt => 'Scan deze QR-code vanaf een apparaat dat al gekoppeld is aan het gewenste account — bijvoorbeeld met een Ham2K-app op je telefoon.';
	@override String get serverUnreachable => 'Kon de synchronisatieserver niet bereiken. Probeer het later opnieuw.';
	@override String get emailRequired => 'Voer een e-mailadres in om te koppelen.';
	@override String noAccountForEmail({required Object email}) => 'Geen account gevonden voor ${email}.';
	@override String serverRejected({required Object error}) => 'De synchronisatieserver weigerde het verzoek: ${error}';
	@override String get noLinkCode => 'De synchronisatieserver gaf geen koppelcode terug. Probeer het later opnieuw.';
	@override String get noConfirmationCode => 'De synchronisatieserver stuurde geen bevestigingscode. Probeer het later opnieuw.';
	@override String get switchNotAccepted => 'Dat account accepteerde de overstap niet. Probeer het in plaats daarvan te koppelen met een e-mailadres.';
	@override String get requestFailed => 'Er ging iets mis in de communicatie met de synchronisatieserver. Probeer het later opnieuw.';
	@override String qsoCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} QSO',
		other: '${count} QSO\'s',
	);
	@override String operationCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} activatie',
		other: '${count} activaties',
	);
}

// Path: qsonImport
class _Translations$qsonImport$nl extends Translations$qsonImport$en {
	_Translations$qsonImport$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'QSON-activatie importeren';
	@override String get description => 'Maak een nieuwe activatie van een QSON-bestand, zoals de Ontwikkelaarsmodus dat hier of in PoLo exporteert.';
	@override String importing({required Object filename}) => 'Importeren van ${filename}…';
	@override String failed({required Object filename, required Object error}) => 'Kon ${filename} niet importeren: ${error}';
	@override String pickerFailed({required Object error}) => 'Kon geen bestand openen om te importeren: ${error}';
	@override String notUtf8({required Object filename}) => '${filename} is geen UTF-8-tekst, dus geen QSON-bestand';
	@override String notJson({required Object filename}) => '${filename} is geen JSON-bestand, dus geen QSON-bestand';
	@override String notOperation({required Object filename}) => '${filename} bevat geen QSON-activatie';
	@override String get busy => 'Er loopt al een import. Wacht tot die klaar is voordat je een nieuwe start.';
}

// Path: adifImport
class _Translations$adifImport$nl extends Translations$adifImport$en {
	_Translations$adifImport$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Importeer QSO\'s uit ADIF';
	@override String reading({required Object filename}) => 'Lezen van ${filename}…';
	@override String comparing({required Object filename}) => 'Vergelijken van ${filename} met eerdere imports…';
	@override String totalInFile({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} record',
		other: '${formatted} records',
	);
	@override String totalInFileUnique({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${total} records, ${unique} uniek QSO',
		other: '${total} records, ${unique} unieke QSO\'s',
	);
	@override String alreadyLogged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} staat al in je logboek',
		other: '${formatted} staan al in je logboek',
	);
	@override String importedBefore({required Object date}) => 'Dit bestand is al geïmporteerd op ${date}';
	@override String get downloadCopy => 'Downloaden';
	@override String copyUnavailable({required Object filename}) => 'De kopie van ${filename} kon niet worden gedownload.';
	@override String noCopyKept({required Object filename}) => 'Er is geen kopie van ${filename} bewaard.';
	@override String copySaved({required Object location}) => 'Opgeslagen in ${location}';
	@override String copySavedNamed({required Object names}) => '${names} opgeslagen';
	@override String deletedSkipped({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} verwijderd uit je logboek, dus niet opnieuw geïmporteerd',
		other: '${formatted} verwijderd uit je logboek, dus niet opnieuw geïmporteerd',
	);
	@override String stationCallTitle({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} QSO vermeldt niet met welke roepnaam het is gemaakt',
		other: '${formatted} QSO\'s vermelden niet met welke roepnaam ze zijn gemaakt',
	);
	@override String get stationCallLabel => 'Importeren als';
	@override String get stationCallConfirm => 'Doorgaan';
	@override String willImport({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} wordt geïmporteerd',
		other: '${formatted} worden geïmporteerd',
	);
	@override String newContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} nieuw QSO',
		other: '${formatted} nieuwe QSO\'s',
	);
	@override String merging({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} wordt samengevoegd met een bestaand QSO',
		other: '${formatted} worden samengevoegd met bestaande QSO\'s',
	);
	@override String get showChanges => 'Wijzigingen tonen';
	@override String get hideChanges => 'Wijzigingen verbergen';
	@override String replacedValue({required Object field, required Object was, required Object now}) => '${field}: ${was} → ${now}';
	@override String get emptyValue => '(leeg)';
	@override String filledFields({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} leeg veld ingevuld',
		other: '${formatted} lege velden ingevuld',
	);
	@override String moreContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'en nog ${count} QSO',
		other: 'en nog ${formatted} QSO\'s',
	);
	@override String get noReplacements => 'Er wordt niets in je logboek vervangen';
	@override String unusable({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} kan niet worden geïmporteerd (geen roepnaam)',
		other: '${formatted} kunnen niet worden geïmporteerd (geen roepnaam)',
	);
	@override String flagged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} verdient een nadere blik',
		other: '${formatted} verdienen een nadere blik',
	);
	@override String missingRefs({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'Referenties en bevestigingen konden niet worden gelezen voor ${count} QSO',
		other: 'Referenties en bevestigingen konden niet worden gelezen voor ${formatted} QSO\'s',
	);
	@override String partialRefs({required num count, required Object programs, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'Referenties of bevestigingen van ${programs} zijn mogelijk onvolledig voor ${count} QSO',
		other: 'Referenties of bevestigingen van ${programs} zijn mogelijk onvolledig voor ${formatted} QSO\'s',
	);
	@override String get stackingTypesUnknown => 'Samengevoegde QSO\'s kunnen een referentie verliezen — de activiteiten konden niet zeggen welke typen stapelen. Annuleer en probeer opnieuw om dit te voorkomen.';
	@override String get nothingToImport => 'Niets in dit bestand kan worden geïmporteerd';
	@override String get confirm => 'Importeren';
	@override String importing({required Object filename}) => 'Importeren van ${filename}…';
	@override String imported({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} QSO geïmporteerd uit ${filename}',
		other: '${formatted} QSO\'s geïmporteerd uit ${filename}',
	);
	@override String failed({required Object filename, required Object error}) => 'Kon ${filename} niet importeren: ${error}';
	@override String notAdif({required Object filename}) => '${filename} lijkt geen ADIF-bestand';
	@override String get needsManage => 'Alleen de eigenaar of een beheerder van deze gedeelde activatie kan er bestanden in importeren';
	@override String get needsAccountManage => 'Alleen de eigenaar of een beheerder van dit account kan er bestanden in importeren';
	@override String stationWarning({required Object calls, required Object station}) => 'Waarschuwing: deze ADIF bevat QSO\'s van ${calls}, maar ze worden geïmporteerd als ${station} als je doorgaat.';
	@override String get stationCallJoin => ' en ';
	@override String noDate({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} heeft geen datum en kan niet worden geïmporteerd',
		other: '${formatted} hebben geen datum en kunnen niet worden geïmporteerd',
	);
	@override String activationFound({required Object refs}) => 'Dit bestand bevat een activatie van ${refs}.';
	@override String get addActivation => 'Toevoegen aan deze activatie';
	@override String recordFailed({required Object filename}) => 'De registratie van het importeren van ${filename} kon niet worden opgeslagen, dus bij opnieuw importeren wordt niet gemeld dat het al eerder is geïmporteerd.';
	@override String shortfall({required Object written, required Object planned}) => 'Slechts ${written} van ${planned} konden worden toegepast — het logboek veranderde terwijl je besliste.';
	@override String get busy => 'Er loopt al een import. Wacht tot die klaar is voordat je een nieuwe start.';
	@override String tooMany({required Object filename, required Object limit}) => '${filename} heeft meer dan ${limit} QSO\'s, het maximum dat een activatie in één keer kan importeren.';
	@override String tooManyDeveloper({required Object filename, required Object limit}) => '${filename} heeft meer dan ${limit} QSO\'s. Een ADIF in een activatie importeren is bedoeld om een paar QSO\'s toe te voegen, niet om een groot logboek binnen te halen — gebruik daarvoor de weergave Logboeken. In ontwikkelaarsmodus kun je het toch importeren, als je het zeker weet.';
	@override String get importAnyway => 'Toch importeren';
}

// Path: offline
class _Translations$offline$nl extends Translations$offline$en {
	_Translations$offline$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get statusOffline => 'Internet: OFFLINE';
	@override String get statusOnline => 'Internet: verbonden';
	@override String get noRoute => 'Helemaal geen netwerkverbinding.';
	@override String get unreachable => 'Het netwerk werkt, maar geen enkele server reageert — vaak een teken van een inlogpagina die in een browser wacht.';
	@override String get reachable => 'Alle diensten reageren zoals verwacht.';
	@override String get whatStops => 'Opzoeken, spots en gegevensbestanden zijn gepauzeerd. Loggen en synchronisatie met apparaten in de buurt niet.';
	@override String get servicesTitle => 'Diensten';
	@override String get noServices => 'Nog geen dienst heeft zich gemeld.';
	@override String lastSuccess({required Object when}) => 'Reageerde ${when} geleden voor het laatst';
	@override String get neverSucceeded => 'Heeft nog niet gereageerd';
	@override String nextAttempt({required Object when}) => 'Volgende poging over ${when}';
	@override String get nextAttemptNow => 'Volgende poging is nu aan de beurt';
	@override String get retry => 'Nu opnieuw proberen';
	@override String get retrying => 'Proberen…';
	@override String get retryReached => 'Weer online.';
	@override String get retryUnreachable => 'Nog steeds geen reactie.';
	@override String get retryNotAttempted => 'Nu niets te verzenden.';
	@override String get retryThrottled => 'Net geprobeerd — even geduld.';
	@override String get retryDisabled => 'Synchronisatie staat uit, dus er is niets om mee te testen.';
	@override String get syncService => 'Ham2K LoFi-synchronisatie';
	@override String get retryInFlight => 'Al bezig — even geduld.';
}

// Path: exportSettings
class _Translations$exportSettings$nl extends Translations$exportSettings$en {
	_Translations$exportSettings$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get defaultsDescription => 'Basisinstellingen voor alle exports, met aparte sjablonen voor bestandsnaam en titel voor referentieactiviteiten en andere activiteiten. Elk exporttype kan eigen standaardwaarden of aangepaste instellingen hebben.';
	@override String get referenceActivities => 'Referentieactiviteiten';
	@override String get otherActivities => 'Andere activiteiten';
	@override String get adifFields => 'ADIF-velden';
	@override String get loadFailed => 'Exportinstellingen konden niet worden geladen.';
	@override String get retry => 'Opnieuw proberen';
	@override String get compactFileNamesDescriptionOn => 'Compacte bestandsnamen, zoals N0CALL@US-1234-20260715.adi.';
	@override String get compactFileNamesDescriptionOff => 'Beschrijvende bestandsnamen, zoals 2026-07-15 N0CALL at US-1234.adi.';
	@override String get includePrivateDataDescriptionOn => 'Namen, adressen, e-mails, notities en precieze locaties worden in ADIF-bestanden opgenomen.';
	@override String get includePrivateDataDescriptionOff => 'Namen, adressen, e-mails en notities worden weggelaten; locaties worden beperkt tot grids van zes tekens.';
	@override String get includeLookupDataDescriptionOn => 'Informatie van opzoekdiensten voor roepnamen wordt opgenomen.';
	@override String get includeLookupDataDescriptionOff => 'Informatie van opzoekdiensten voor roepnamen wordt weggelaten; handmatig ingevoerde waarden blijven behouden.';
	@override String get customTemplatesDescriptionOn => 'Je aangepaste sjablonen zijn actief en kunnen hieronder worden bewerkt.';
	@override String get customTemplatesDescriptionOff => 'Standaardsjablonen zijn actief. Je aangepaste sjablonen worden bewaard voor later.';
	@override String get type => 'Exporttype';
	@override String get defaults => 'Standaardwaarden';
	@override String get includeLookupData => 'Opzoekgegevens opnemen';
	@override String get customTemplates => 'Aangepaste sjablonen';
	@override String get filenameTemplate => 'Bestandsnaamsjabloon';
	@override String get compactFilenameTemplate => 'Sjabloon voor compacte bestandsnaam';
	@override String get titleTemplate => 'Titelsjabloon';
	@override String get adifNotesTemplate => 'ADIF-QSO-notities';
	@override String get adifCommentTemplate => 'ADIF-QSO-opmerkingen';
	@override String get adifQslMessageTemplate => 'ADIF-QSL-bericht';
	@override String get shared => 'Instellingen gelden voor elke extensie die dit exporttype gebruikt.';
}

// Path: templateEditor
class _Translations$templateEditor$nl extends Translations$templateEditor$en {
	_Translations$templateEditor$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get previewLabel => 'Voorbeeld:';
	@override String get reset => 'Resetten';
	@override String get docs => 'Sjabloondocumentatie';
	@override String get preview => 'Voorbeeldweergave';
	@override String get reference => 'Sjabloonreferentie';
	@override String get attributes => 'Beschikbare attributen';
	@override String get filters => 'Filters';
	@override String get flowControl => 'Programmaverloop';
	@override String get unavailable => 'Voorbeeld is niet beschikbaar tot de extensies klaar zijn.';
	@override String get empty => '(lege uitvoer)';
}

// Path: fileOpen
class _Translations$fileOpen$nl extends Translations$fileOpen$en {
	_Translations$fileOpen$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get dropHint => 'Sleep je bestand hierheen';
	@override String chooseTitle({required Object filename}) => '${filename} openen';
	@override String cannotOpen({required Object filename}) => 'Kan ${filename} niet openen';
	@override String get cannotOpenDetail => 'We herkennen de inhoud van dit bestand niet';
	@override String get installExtension => 'Installeer de extensie';
	@override String get importKeyboardShortcuts => 'Importeer als sneltoetsenset';
	@override String get importCwMessages => 'Importeer als CW-berichtenset';
	@override String get importVoiceMessages => 'Importeer als spraakberichtenset';
	@override String get importTheme => 'Importeer als thema';
	@override String get importIntoLogs => 'Importeer in Logboeken';
	@override String importInto({required Object name}) => 'Importeer in ${name}';
	@override String get importAsOperation => 'Importeer als nieuwe activatie';
	@override String importLayoutInto({required Object view}) => 'Importeer als indeling voor ${view}';
	@override String get importChaseClaims => 'Importeer in Jagen';
}

// Path: sharedOperations
class _Translations$sharedOperations$nl extends Translations$sharedOperations$en {
	_Translations$sharedOperations$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get joined => 'Je neemt nu deel aan een gedeelde activatie';
	@override String joinedFor({required Object owner}) => 'Je neemt nu deel aan een gedeelde activatie van ${owner}';
	@override String get asked => 'Je hebt gevraagd om deel te nemen. De eigenaar of een beheerder beslist';
	@override String askedTo({required Object title, required Object owner}) => 'Je hebt gevraagd om deel te nemen aan ${title}. ${owner} of een beheerder beslist';
	@override String get unknownCode => 'Er is geen gedeelde activatie met die deelnamecode';
	@override String get removed => 'Dit apparaat is uit die activatie verwijderd';
	@override String get rateLimited => 'Te veel pogingen. Probeer het later opnieuw';
	@override String rateLimitedFor({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'Te veel pogingen. Probeer het over ${count} minuut opnieuw',
		other: 'Te veel pogingen. Probeer het over ${count} minuten opnieuw',
	);
	@override String get ownOperation => 'Dat is een van je eigen activaties';
	@override String get unexpected => 'Kon niet deelnemen: het antwoord werd niet begrepen';
	@override String get noAccount => 'Zet synchronisatie aan in Instellingen om deel te nemen aan een gedeelde activatie';
	@override String failed({required Object error}) => 'Kon niet deelnemen: ${error}';
	@override String get unavailable => 'Kon de synchronisatieserver niet bereiken om deel te nemen';
	@override String get noNearby => 'Geen apparaat in de buurt heeft die deelnamecode, en de synchronisatieserver is niet bereikbaar';
	@override String request({required Object call}) => '${call} vraagt om deel te nemen';
	@override String requestTo({required Object call, required Object title}) => '${call} vraagt om deel te nemen aan ${title}';
	@override String get requestOpen => 'Openen';
	@override String joinedTo({required Object title}) => 'Je neemt nu deel aan ${title}';
	@override String declinedFor({required Object owner}) => 'Je verzoek om deel te nemen aan de gedeelde activatie van ${owner} is afgewezen';
	@override String get declined => 'Je verzoek om deel te nemen aan een gedeelde activatie is afgewezen';
	@override String recoverFrom({required Object title, required Object device}) => '${title} herstellen vanaf ${device}?';
	@override String recoverAnyFrom({required Object device}) => 'Je gedeelde activatie herstellen vanaf ${device}?';
	@override String get recover => 'Herstellen';
	@override String get recoverLater => 'Niet nu';
	@override late final _Translations$sharedOperations$proposed$nl proposed = _Translations$sharedOperations$proposed$nl._(_root);
	@override late final _Translations$sharedOperations$ended$nl ended = _Translations$sharedOperations$ended$nl._(_root);
	@override String get noAnswer => 'Het apparaat in de buurt met die deelnamecode reageerde niet. Probeer het opnieuw';
	@override late final _Translations$sharedOperations$refused$nl refused = _Translations$sharedOperations$refused$nl._(_root);
}

// Path: diagInfo
class _Translations$diagInfo$nl extends Translations$diagInfo$en {
	_Translations$diagInfo$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Diagnostische informatie';
	@override String get gathering => 'Diagnostische informatie verzamelen…';
	@override String get copy => 'Kopiëren';
	@override String get copied => 'Diagnostische informatie gekopieerd naar het klembord';
	@override String get send => 'Verzend naar server';
	@override String get sent => 'Verzonden. Bedankt!';
	@override String get notSent => 'Deze build kan geen meldingen verzenden. Kopieer de tekst en stuur die zelf naar ons';
	@override String get sendFailed => 'Kon het niet verzenden. Kopieer de tekst en stuur die zelf naar ons';
	@override String get offline => 'Je bent offline. Kopieer de tekst en stuur die zelf naar ons';
	@override String get copyFailed => 'Kon niet kopiëren. Selecteer de tekst en kopieer die zelf';
}

// Path: wrapped
class _Translations$wrapped$nl extends Translations$wrapped$en {
	_Translations$wrapped$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => '${year} Wrapped';
	@override String get close => 'Wrapped sluiten';
	@override String get previous => 'Vorige dia';
	@override String get next => 'Volgende dia';
	@override String shareMessage({required Object year}) => 'Mijn ${year} in de ether, met Ham2K Power Logger #Ham2KWrapped';
	@override String fileName({required Object year, required Object slide}) => 'wrapped-${year}-${slide}';
	@override String get shareFailed => 'Kon de dia niet delen. Probeer het opnieuw.';
	@override String saveFailed({required Object error}) => 'Kon de dia niet opslaan: ${error}';
	@override String get copyFailed => 'Het klembord nam de afbeelding niet aan. Probeer het opnieuw.';
	@override late final _Translations$wrapped$footer$nl footer = _Translations$wrapped$footer$nl._(_root);
	@override late final _Translations$wrapped$intro$nl intro = _Translations$wrapped$intro$nl._(_root);
	@override late final _Translations$wrapped$totals$nl totals = _Translations$wrapped$totals$nl._(_root);
	@override late final _Translations$wrapped$bandsModes$nl bandsModes = _Translations$wrapped$bandsModes$nl._(_root);
	@override late final _Translations$wrapped$activations$nl activations = _Translations$wrapped$activations$nl._(_root);
	@override late final _Translations$wrapped$hunting$nl hunting = _Translations$wrapped$hunting$nl._(_root);
	@override String programRefs({required Object program, required Object unit}) => '${program}-${unit}';
	@override late final _Translations$wrapped$programs$nl programs = _Translations$wrapped$programs$nl._(_root);
	@override late final _Translations$wrapped$people$nl people = _Translations$wrapped$people$nl._(_root);
	@override late final _Translations$wrapped$dxcc$nl dxcc = _Translations$wrapped$dxcc$nl._(_root);
	@override late final _Translations$wrapped$map$nl map = _Translations$wrapped$map$nl._(_root);
	@override late final _Translations$wrapped$distance$nl distance = _Translations$wrapped$distance$nl._(_root);
	@override late final _Translations$wrapped$time$nl time = _Translations$wrapped$time$nl._(_root);
	@override late final _Translations$wrapped$endings$nl endings = _Translations$wrapped$endings$nl._(_root);
	@override late final _Translations$wrapped$support$nl support = _Translations$wrapped$support$nl._(_root);
	@override late final _Translations$wrapped$notice$nl notice = _Translations$wrapped$notice$nl._(_root);
	@override late final _Translations$wrapped$settingsRow$nl settingsRow = _Translations$wrapped$settingsRow$nl._(_root);
}

// Path: common.list
class _Translations$common$list$nl extends Translations$common$list$en {
	_Translations$common$list$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String pair({required Object first, required Object second}) => '${first} & ${second}';
	@override String more({required Object first, required Object rest}) => '${first}, ${rest}';
}

// Path: home.nav
class _Translations$home$nav$nl extends Translations$home$nav$en {
	_Translations$home$nav$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get operations => 'Activaties';
	@override String get chase => 'Jagen';
	@override String get logs => 'Logboeken';
	@override String get maps => 'Kaarten';
	@override String get settings => 'Instellingen';
}

// Path: home.panels
class _Translations$home$panels$nl extends Translations$home$panels$en {
	_Translations$home$panels$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get operations => 'Activatielijst';
	@override String get operationsDescription => 'Je activaties, meest recente eerst.';
	@override String get version => 'Huidige versie';
	@override String get versionDescription => 'Het Ham2K-logo, de naam van deze app en welke build je gebruikt.';
}

// Path: home.logs
class _Translations$home$logs$nl extends Translations$home$logs$en {
	_Translations$home$logs$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Logboeken';
	@override String get titleFor => 'Logboeken voor';
	@override String get emptyCallsigns => 'Nog geen QSO\'s gelogd';
	@override String emptyQsos({required Object call}) => 'Geen QSO\'s voor ${call}';
	@override String get mapNoSelection => 'Selecteer een QSO om het op de kaart te zien';
	@override String get searchHint => 'Zoek roepnaam of naam';
	@override String get noSearchMatches => 'Geen QSO\'s gevonden';
	@override String get readFailed => 'Dit logboek kon niet worden gelezen';
	@override String get refreshFailed => 'Dit logboek kon niet worden ververst en wordt getoond zoals het het laatst is gelezen';
	@override String get exportStale => 'Dit logboek kon niet worden ververst, en een export zou missen wat er sindsdien is gewijzigd';
	@override late final _Translations$home$logs$unreadable$nl unreadable = _Translations$home$logs$unreadable$nl._(_root);
	@override String get titleAll => 'Alle logboeken';
	@override String get allCallsigns => 'Alle roepnamen';
	@override String get noOperation => 'Hoort niet bij een activatie';
	@override String get unsavedTitle => 'Niet-opgeslagen wijzigingen';
	@override String get unsavedBody => 'Dit QSO heeft wijzigingen die je niet hebt opgeslagen.';
	@override String get pendingDeleteBody => 'Dit QSO is gemarkeerd voor verwijdering.';
	@override String get editGone => 'Niet opgeslagen: dat QSO staat niet meer in dit logboek.';
	@override String get discard => 'Weggooien';
	@override late final _Translations$home$logs$sheet$nl sheet = _Translations$home$logs$sheet$nl._(_root);
	@override late final _Translations$home$logs$groupBy$nl groupBy = _Translations$home$logs$groupBy$nl._(_root);
	@override late final _Translations$home$logs$period$nl period = _Translations$home$logs$period$nl._(_root);
	@override late final _Translations$home$logs$periodTitle$nl periodTitle = _Translations$home$logs$periodTitle$nl._(_root);
	@override late final _Translations$home$logs$columns$nl columns = _Translations$home$logs$columns$nl._(_root);
	@override late final _Translations$home$logs$imports$nl imports = _Translations$home$logs$imports$nl._(_root);
	@override late final _Translations$home$logs$qsl$nl qsl = _Translations$home$logs$qsl$nl._(_root);
	@override late final _Translations$home$logs$panels$nl panels = _Translations$home$logs$panels$nl._(_root);
	@override late final _Translations$home$logs$import$nl import = _Translations$home$logs$import$nl._(_root);
	@override late final _Translations$home$logs$review$nl review = _Translations$home$logs$review$nl._(_root);
}

// Path: chase.station
class _Translations$chase$station$nl extends Translations$chase$station$en {
	_Translations$chase$station$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Jagend station';
	@override String get stationLabel => 'Station: ';
	@override String get operatorLabel => 'Op: ';
	@override String get noLocation => 'Geen locatie';
}

// Path: chase.periodInline
class _Translations$chase$periodInline$nl extends Translations$chase$periodInline$en {
	_Translations$chase$periodInline$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get today => 'vandaag';
	@override String get thisWeek => 'deze week';
	@override String get last14Days => 'in de laatste 14 dagen';
	@override String get thisMonth => 'deze maand';
}

// Path: chase.periodStats
class _Translations$chase$periodStats$nl extends Translations$chase$periodStats$en {
	_Translations$chase$periodStats$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get today => 'Statistieken van vandaag';
	@override String get thisWeek => 'Statistieken van deze week';
	@override String get last14Days => 'Statistieken van de laatste 14 dagen';
	@override String get thisMonth => 'Statistieken van deze maand';
}

// Path: chase.period
class _Translations$chase$period$nl extends Translations$chase$period$en {
	_Translations$chase$period$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get today => 'Vandaag';
	@override String get thisWeek => 'Deze week';
	@override String get last14Days => 'Laatste 14 dagen';
	@override String get thisMonth => 'Deze maand';
}

// Path: chase.goals
class _Translations$chase$goals$nl extends Translations$chase$goals$en {
	_Translations$chase$goals$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Jaagdoelen';
	@override String remove({required Object name}) => 'Stop met jagen op ${name}';
	@override String get extensionsTitle => 'Meer jaagprogramma\'s';
	@override String setSetting({required Object label}) => 'Stel ${label} in';
	@override String settingTitle({required Object program, required Object label}) => '${program} ${label}';
	@override String invalidGrid({required Object grid}) => '${grid} is geen geldig grid';
}

// Path: chase.panels
class _Translations$chase$panels$nl extends Translations$chase$panels$en {
	_Translations$chase$panels$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get logging => 'QSO\'s';
	@override String get loggingDescription => 'Bedieningselementen voor het loggen, boven de QSO\'s die in de periode zijn gejaagd.';
	@override String get info => 'Info';
	@override String get infoDescription => 'De roepnaam die wordt gelogd, of de statistieken van de periode.';
	@override String get spots => 'Spots';
	@override String get spotsDescription => 'Stations die in de ether zijn gespot, klaar om op te jagen.';
	@override String get map => 'Kaart';
	@override String get mapDescription => 'De QSO\'s van de periode en het station dat wordt gelogd.';
}

// Path: chase.claims
class _Translations$chase$claims$nl extends Translations$chase$claims$en {
	_Translations$chase$claims$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get checking => 'QSO\'s controleren voor het jagen';
	@override String rebuilding({required Object program}) => 'Logboek controleren voor ${program}';
	@override String progress({required Object done, required Object total}) => '${done} van ${total} QSO\'s';
}

// Path: chase.notice
class _Translations$chase$notice$nl extends Translations$chase$notice$en {
	_Translations$chase$notice$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String newRef({required Object program}) => 'Nieuwe ${program}';
	@override String newRefGuess({required Object program}) => 'Waarschijnlijk nieuwe ${program}';
	@override String newBand({required Object program}) => 'Nieuwe ${program}-band';
	@override String newBandGuess({required Object program}) => 'Waarschijnlijk nieuwe ${program}-band';
	@override String newMode({required Object program}) => 'Nieuwe ${program}-mode';
	@override String newModeGuess({required Object program}) => 'Waarschijnlijk nieuwe ${program}-mode';
	@override String unconfirmed({required Object program}) => '${program} onbevestigd';
	@override String programGuess({required Object notice}) => 'Waarschijnlijk ${notice}';
}

// Path: chase.alerts
class _Translations$chase$alerts$nl extends Translations$chase$alerts$en {
	_Translations$chase$alerts$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Meldingen';
	@override String get newRef => 'Nieuwe referentie';
	@override String get newBand => 'Nieuwe band';
	@override String get newMode => 'Nieuwe mode';
	@override String get unconfirmed => 'Onbevestigd';
}

// Path: chase.imports
class _Translations$chase$imports$nl extends Translations$chase$imports$en {
	_Translations$chase$imports$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String importFrom({required Object label}) => 'Importeer ${label}';
	@override String pickTitle({required Object file}) => '${file} importeren als';
	@override String done({required Object count, required Object program, required Object file}) => '${count} ${program}-records geïmporteerd uit ${file}';
	@override String doneSkipped({required Object count, required Object program, required Object file, required Object skipped}) => '${count} ${program}-records geïmporteerd uit ${file}, ${skipped} onleesbare overgeslagen';
	@override String nothing({required Object file, required Object program}) => '${file} bevat niets dat ${program} kan importeren';
	@override String failed({required Object program, required Object file}) => '${program} kon ${file} niet lezen';
	@override String unreadable({required Object program, required Object skipped, required Object file}) => '${program} kon geen van de ${skipped} records in ${file} lezen';
	@override String noProgram({required Object file}) => 'Geen enkel jaagprogramma importeert ${file}';
}

// Path: dialogs.lookupDespiteAssistance
class _Translations$dialogs$lookupDespiteAssistance$nl extends Translations$dialogs$lookupDespiteAssistance$en {
	_Translations$dialogs$lookupDespiteAssistance$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Online opzoeken?';
	@override String get body => 'Assistentie is uitgeschakeld voor deze activatie. Alle QSO\'s opzoeken gebruikt voor deze ene keer online diensten zoals QRZ.';
	@override String bodyRules({required Object rules}) => 'Assistentie is voor deze activatie uitgeschakeld om aan de regels van ${rules} te voldoen. Alle QSO\'s opzoeken gebruikt voor deze ene keer online diensten zoals QRZ.';
	@override String get action => 'Zoek online op';
}

// Path: dialogs.callChange
class _Translations$dialogs$callChange$nl extends Translations$dialogs$callChange$en {
	_Translations$dialogs$callChange$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String invalidCallsign({required Object call}) => 'Ongeldige roepnaam: ${call}';
	@override String invalidCallsigns({required Object calls}) => 'Ongeldige roepnamen: ${calls}';
	@override String operatorSoFar({required Object previous, required Object typed}) => 'Tot nu toe was ${previous} operator. ${typed} wordt vastgelegd voor nieuwe QSO\'s.';
	@override String operatorNoneSoFar({required Object typed}) => 'Tot nu toe geen operator vastgelegd. ${typed} wordt vastgelegd voor nieuwe QSO\'s.';
	@override String operatorSeveral({required Object calls, required Object typed}) => 'Deze activatie heeft al QSO\'s door ${calls}. ${typed} wordt alleen vastgelegd voor nieuwe QSO\'s.';
	@override String operatorRestamp({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'Leg ${typed} ook vast als operator van het reeds gelogde QSO',
		other: 'Leg ${typed} ook vast als operator van alle ${count} reeds gelogde QSO\'s',
	);
	@override String get operatorSeveralStations => 'Bij gebruik van meerdere stationsroepnamen in de ether worden aparte operators niet ondersteund';
	@override String get contactsUnreadable => 'De QSO\'s van deze activatie konden niet worden gelezen, dus bij een roepnaamwijziging hier wordt niet aangeboden ze bij te werken';
	@override String restampFailed({required Object error}) => 'De reeds gelogde QSO\'s konden niet worden bijgewerkt, dus er is niets gewijzigd: ${error}';
	@override String restampShortfall({required Object written, required Object planned}) => '${written} van ${planned} QSO\'s zijn bijgewerkt — de rest hoort niet meer bij deze activatie';
}

// Path: operation.tabs
class _Translations$operation$tabs$nl extends Translations$operation$tabs$en {
	_Translations$operation$tabs$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String qsos({required Object count}) => '${count} QSO\'s';
	@override String get info => 'INFO';
	@override String get spots => 'SPOTS';
	@override String get map => 'KAART';
	@override String get qsosPlain => 'QSO\'s';
	@override String get clock => 'Klok';
	@override String get weather => 'Weer';
	@override String get website => 'Website';
	@override String get remoteScreen => 'Scherm op afstand';
	@override String get solar => 'Zon';
	@override String get radio => 'Radio';
	@override String get summaries => 'Activatieoverzichten';
}

// Path: operation.positions
class _Translations$operation$positions$nl extends Translations$operation$positions$en {
	_Translations$operation$positions$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get nobodyYet => 'Nog geen andere operatorposities delen deze activatie.';
	@override String positionLabel({required Object number}) => 'Pos: ${number}';
	@override String operatorLabel({required Object call}) => 'Op: ${call}';
	@override String get unnamedPosition => 'Een andere positie';
	@override String get thisDevice => 'Onze operatorpositie';
	@override String get nameIn => ' in ';
	@override String get panelTitle => 'Posities';
	@override String get panelDescription => 'Wat elke operatorpositie die deze activatie deelt op dit moment logt.';
}

// Path: operation.lifecycle
class _Translations$operation$lifecycle$nl extends Translations$operation$lifecycle$en {
	_Translations$operation$lifecycle$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get paused => 'Gepauzeerd';
	@override String pausedFor({required Object time}) => '${time} gepauzeerd';
	@override String get completed => 'Activatie voltooid';
	@override String get start => 'Start markeren';
	@override String get pause => 'Pauzeren';
	@override String get continueOperation => 'Doorgaan';
	@override String get restart => 'Opnieuw starten';
	@override String get exports => 'Exports';
	@override String get end => 'Activatie afronden';
	@override String get moveFailed => 'Kon de status van de activatie niet wijzigen';
	@override String get started => 'Gestart';
	@override String get restarted => 'Opnieuw gestart';
	@override String restartedAfter({required Object name, required Object time}) => '${name} na ${time}';
	@override String get finished => 'Afgerond';
	@override String finishedWith({required Object name, required Object qsos, required Object time}) => '${name}, met ${qsos} in ${time}';
	@override String lastExportAgo({required Object time}) => 'Laatste export\n${time}';
	@override String lastExportOn({required Object date}) => 'Laatste export op\n${date}';
	@override String get justNow => 'zojuist';
	@override String minutesAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} minuut geleden',
		other: '${count} minuten geleden',
	);
	@override String hoursAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} uur geleden',
		other: '${count} uur geleden',
	);
}

// Path: operation.menu
class _Translations$operation$menu$nl extends Translations$operation$menu$en {
	_Translations$operation$menu$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get showRstFields => 'RST-velden tonen';
	@override String get showStateField => 'Staatveld tonen';
	@override String get showGridField => 'Gridveld tonen';
	@override String get showOptionalFields => 'Optionele logvelden tonen';
	@override String get includeOurExchange => 'Onze uitwisseling in de logvelden opnemen';
	@override String get showDeletedQsos => 'Verwijderde QSO\'s tonen';
	@override String get showDeletedOps => 'Verwijderde activaties tonen';
	@override String get showQsoNumbers => 'QSO-nummers tonen';
	@override String get lookupAllQsos => 'Zoek alle QSO\'s op';
	@override String get loggingSettingsTitle => 'Loginstellingen';
	@override String get actionsSection => 'Acties';
}

// Path: operation.layout
class _Translations$operation$layout$nl extends Translations$operation$layout$en {
	_Translations$operation$layout$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Paneel toevoegen';
	@override String get availableSection => 'Beschikbare panelen';
	@override String panelSettings({required Object panel}) => 'Instellingen ${panel}';
	@override String get panelSettingsAction => 'Paneelinstellingen';
	@override String get panelImportFile => 'Importeren uit bestand…';
	@override String get panelExportFile => 'Exporteren naar bestand…';
	@override String panelFileSaved({required Object location}) => 'Opgeslagen in ${location}';
	@override String panelFileFailed({required Object error}) => 'Kon het bestand niet opslaan: ${error}';
	@override String panelFileUnreadable({required Object error}) => 'Kon dat bestand niet lezen: ${error}';
	@override String panelImportFailed({required Object panel}) => '${panel} kon dat bestand niet verwerken';
	@override String panelMenuFailed({required Object panel, required Object entry}) => '${panel} kon ${entry} niet uitvoeren';
	@override String panelSettingsFailed({required Object panel}) => '${panel} kon de instellingen niet bewaren';
	@override String get viewName => 'Activatieweergave';
	@override String get viewOptions => 'Opties voor weergave-indeling';
	@override String get viewTitleBuiltIn => 'Deze weergave is ingebouwd in de app, net als de naam';
	@override String get resetOptions => 'Standaardwaarden herstellen';
	@override String get removePane => 'Verwijderen';
	@override String resetPaneConfirm({required Object panel}) => '${panel} terugzetten naar de standaardwaarden?';
	@override String get resetPaneConfirmBody => 'De titel, kop en grootte gaan terug naar de standaardwaarden. De rest van de indeling blijft zoals die is.';
	@override String get resetViewConfirm => 'Deze weergave terugzetten naar de standaardindeling?';
	@override String get resetViewConfirmBody => 'De panelen gaan terug naar hun standaardopstelling, en de opties van de weergave en van elk paneel gaan terug naar de standaardwaarden.';
	@override String paneOptionsTitle({required Object panel}) => 'Indelingsinstellingen ${panel}';
	@override String get paneTitle => 'Titel';
	@override String get paneShowHeader => 'Kop tonen';
	@override String get paneShowHeaderTabset => 'Altijd zichtbaar zolang dit paneel een groep deelt — via de kop bereik je de andere';
	@override String get paneInherit => 'Zelfde als de app';
	@override String get searchHint => 'Panelen zoeken';
	@override String get noPanelsMatch => 'Geen paneel gevonden.';
	@override String get nothingToAdd => 'Deze weergave heeft al alle mogelijke panelen';
	@override String addPanel({required Object panel}) => '${panel} toevoegen';
	@override String showPreview({required Object panel}) => 'Voorbeeld ${panel}';
	@override String missingExtension({required Object name}) => 'Extensie "${name}" ontbreekt';
	@override String get missingExtensionEnable => 'Inschakelen';
	@override String get missingExtensionInstall => 'Installeren…';
	@override String get missingExtensionWontRun => 'Deze versie start niet. Werk de extensie bij via Instellingen › Extensies.';
	@override String get missingExtensionUnavailable => 'Niet beschikbaar in deze app';
	@override String get missingExtensionNotInCatalog => 'Niet in de catalogus';
	@override String get missingExtensionCatalogUnreachable => 'Kon de catalogus niet bereiken. Probeer het opnieuw';
	@override String get missingExtensionFailed => 'Dat is niet gelukt. Probeer het opnieuw';
	@override String get previewUnavailable => 'De voorbeeldafbeelding van dit paneel kon niet worden getoond.';
	@override String get nestedPaneTitle => 'Meer';
	@override late final _Translations$operation$layout$layouts$nl layouts = _Translations$operation$layout$layouts$nl._(_root);
	@override String get editLayout => 'Indeling bewerken';
	@override String get editingLayout => 'Indeling wordt bewerkt';
	@override String get editingLayoutShort => 'Bewerken';
	@override String get revertLayout => 'Indelingswijzigingen weggooien';
	@override String get done => 'Klaar';
	@override String get layoutUnreadableTitle => 'Indeling kon niet worden gelezen';
	@override String get layoutUnreadableBody => 'Je opgeslagen indeling kon niet worden gelezen, dus de standaardopstelling wordt getoond. Je origineel wordt pas overschreven als je ervoor kiest deze te houden.';
	@override String get layoutUnreadableAction => 'Deze indeling gebruiken';
	@override String panelRenderFailed({required Object panel}) => '${panel} kon niet worden weergegeven';
	@override String panelOverCharacters({required Object panel, required Object max}) => '${panel} kon niet worden weergegeven: het stuurde meer dan ${max} tekens';
	@override String panelOverElements({required Object panel, required Object max}) => '${panel} kon niet worden weergegeven: de afbeelding heeft meer dan ${max} elementen';
	@override String panelOverDepth({required Object panel, required Object max}) => '${panel} kon niet worden weergegeven: de afbeelding is meer dan ${max} niveaus diep genest';
	@override String panelNotArtwork({required Object panel}) => '${panel} kon niet worden weergegeven: de afbeelding staat niet op zichzelf';
	@override String panelOverLayers({required Object panel, required Object max}) => '${panel} kon niet worden weergegeven: de scène heeft meer dan ${max} lagen';
	@override String panelOverControls({required Object panel, required Object max}) => '${panel} kon niet worden weergegeven: de scène heeft meer dan ${max} bedieningselementen';
	@override String panelOverItems({required Object panel, required Object max}) => '${panel} kon niet worden weergegeven: een deel van de scène heeft meer dan ${max} items';
	@override String panelOverStringLength({required Object panel, required Object max}) => '${panel} kon niet worden weergegeven: een tekst in de scène is langer dan ${max} tekens';
	@override String panelOverLayoutDepth({required Object panel, required Object max}) => '${panel} kon niet worden weergegeven: de indeling is meer dan ${max} niveaus diep genest';
	@override String get panelRenderRetry => 'Opnieuw proberen';
	@override String get panelActionFailed => 'Die paneelactie is mislukt. Probeer het opnieuw.';
	@override late final _Translations$operation$layout$panels$nl panels = _Translations$operation$layout$panels$nl._(_root);
	@override String get htmlPanelUnsupported => 'Dit paneel heeft een webweergave nodig, die dit platform niet biedt';
	@override String get htmlPanelUnsupportedOnWeb => 'Dit paneel heeft een sandbox nodig die de webversie niet kan bieden';
}

// Path: operation.export
class _Translations$operation$export$nl extends Translations$operation$export$en {
	_Translations$operation$export$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Activatie-exports';
	@override String titleWithCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'Activatie-exports: ${n} QSO',
		other: 'Activatie-exports: ${n} QSO\'s',
	);
	@override String get logTitle => 'Logboekexports';
	@override String get chaseTitle => 'Jaagexports';
	@override String get filesTitle => 'Bestandsexports';
	@override String get cloudSync => 'Ham2K-cloudsynchronisatie';
	@override String get syncNow => 'Nu synchroniseren';
	@override String get syncOff => 'Synchronisatie staat uit';
	@override String syncFailed({required Object error}) => 'Synchronisatie mislukt: ${error}';
	@override String get syncNotRun => 'Synchronisatie is niet uitgevoerd. Controleer Cloudsynchronisatie in Instellingen.';
	@override String get syncedOperation => 'Activatie is gesynchroniseerd';
	@override String get unsyncedOperation => 'Activatie heeft niet-gesynchroniseerde wijzigingen';
	@override String qsosInOperation({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} QSO in deze activatie',
		other: '${n} QSO\'s in deze activatie',
	);
	@override String qsosToExport({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} QSO te exporteren',
		other: '${n} QSO\'s te exporteren',
	);
	@override String get progressTitle => 'Exporteren';
	@override String progressCount({required num count, required Object done, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${done} van ${n} QSO',
		other: '${done} van ${n} QSO\'s',
	);
	@override String qsosSynced({required Object total}) => 'Alle ${total} QSO\'s zijn gesynchroniseerd';
	@override String qsosPending({required Object pending, required Object total}) => '${pending} van ${total} QSO\'s wachten op synchronisatie';
	@override String eventsSynced({required Object total}) => '${total} gebeurtenismarkeringen gesynchroniseerd';
	@override String eventsPending({required Object pending, required Object total}) => '${pending} van ${total} gebeurtenismarkeringen in afwachting';
	@override String get loading => 'Exportopties laden…';
	@override String get noOptions => 'Geen exportformaten beschikbaar (extensies nog aan het starten?)';
	@override String get nothingLogged => 'Nog niets te exporteren — deze activatie heeft geen QSO\'s.';
	@override String get share => 'Delen';
	@override String saveFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} bestand opslaan',
		other: '${n} bestanden opslaan',
	);
	@override String shareFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} bestand delen',
		other: '${n} bestanden delen',
	);
	@override String exportFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} bestand exporteren',
		other: '${n} bestanden exporteren',
	);
	@override String downloadFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} bestand downloaden',
		other: '${n} bestanden downloaden',
	);
	@override String saveCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} gecombineerd bestand opslaan',
		other: '${n} gecombineerde bestanden opslaan',
	);
	@override String saveAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} bestand opslaan',
		other: 'Alle ${n} bestanden opslaan',
	);
	@override String shareCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} gecombineerd bestand delen',
		other: '${n} gecombineerde bestanden delen',
	);
	@override String shareAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} bestand delen',
		other: 'Alle ${n} bestanden delen',
	);
	@override String exportCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} gecombineerd bestand exporteren',
		other: '${n} gecombineerde bestanden exporteren',
	);
	@override String exportAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} bestand exporteren',
		other: 'Alle ${n} bestanden exporteren',
	);
	@override String downloadCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} gecombineerd bestand downloaden',
		other: '${n} gecombineerde bestanden downloaden',
	);
	@override String downloadAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} bestand downloaden',
		other: 'Alle ${n} bestanden downloaden',
	);
	@override String saveOne({required Object name}) => '${name} opslaan';
	@override String shareOne({required Object name}) => '${name} delen';
	@override String exportOne({required Object name}) => '${name} exporteren';
	@override String downloadOne({required Object name}) => '${name} downloaden';
	@override String stashFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} bestand opslaan in Stash',
		other: '${n} bestanden opslaan in Stash',
	);
	@override String stashCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} gecombineerd bestand opslaan in Stash',
		other: '${n} gecombineerde bestanden opslaan in Stash',
	);
	@override String stashAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} bestand opslaan in Stash',
		other: 'Alle ${n} bestanden opslaan in Stash',
	);
	@override String get settingsButton => 'Exportinstellingen';
	@override String get settingsTitle => 'Exportinstellingen';
	@override late final _Translations$operation$export$compactFileNames$nl compactFileNames = _Translations$operation$export$compactFileNames$nl._(_root);
	@override late final _Translations$operation$export$includePrivateData$nl includePrivateData = _Translations$operation$export$includePrivateData$nl._(_root);
	@override String get resultTitle => 'Export voltooid';
	@override String get resultFailedTitle => 'Export mislukt';
	@override String get resultPartialTitle => 'Export onvolledig';
	@override String get replaceTitle => 'Bestaande bestanden vervangen?';
	@override String replace({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${names} staat al in deze map. Vervangen?',
		other: '${count} van deze bestanden staan al in deze map: ${names}. Vervangen?',
	);
	@override String get replaceConfirm => 'Vervangen';
	@override String notGenerated({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'Dit bestand kon niet worden gemaakt:',
		other: 'Deze bestanden konden niet worden gemaakt:',
	);
	@override String saveSuccess({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} bestand geëxporteerd naar ${path}',
		other: '${n} bestanden geëxporteerd naar ${path}',
	);
	@override String saveSuccessNamed({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} bestand geëxporteerd: ${path}',
		other: '${n} bestanden geëxporteerd: ${path}',
	);
	@override String shareSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} bestand gedeeld',
		other: '${n} bestanden gedeeld',
	);
	@override String downloadSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} bestand gedownload',
		other: '${n} bestanden gedownload',
	);
	@override String exportFailed({required Object error}) => 'Export mislukt: ${error}';
	@override late final _Translations$operation$export$stash$nl stash = _Translations$operation$export$stash$nl._(_root);
	@override late final _Translations$operation$export$push$nl push = _Translations$operation$export$push$nl._(_root);
}

// Path: operation.spots
class _Translations$operation$spots$nl extends Translations$operation$spots$en {
	_Translations$operation$spots$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get empty => 'Geen spots die aan je filters voldoen';
	@override String get disabledNoLocal => 'Spots uitgeschakeld voor deze activatie, geen handmatige invoer';
	@override String get disabledLocalOff => 'Spots uitgeschakeld voor deze activatie, schakel Lokale spots in via Instellingen › Spotting';
	@override String error({required Object error}) => 'Spots laden mislukt: ${error}';
	@override String get unknownBand => 'Andere';
	@override String get auto => 'Automatisch';
	@override String autoValue({required Object value}) => 'Automatisch (momenteel ${value})';
	@override String valueAuto({required Object value}) => '${value} (auto)';
	@override String get any => 'Alle';
	@override String get allBands => 'Alle banden';
	@override String get allModes => 'Alle modes';
	@override String get phoneAndCw => 'SSB & CW';
	@override String spotsCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} spot',
		other: '${count} spots',
	);
	@override String spotsCountFiltered({required Object count, required Object total}) => 'Toont ${count} van ${total} spots';
	@override String pendingUpdates({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'Ververs om ${count} update te zien',
		other: 'Ververs om ${count} updates te zien',
	);
	@override String ageMinutes({required Object minutes}) => '${minutes} minuten';
	@override String get callsOfNote => 'Opmerkelijke roepnamen';
	@override String get yourSpots => 'Jouw spots';
	@override String get picks => 'Tips van assistenten';
	@override String hiddenByAssistants({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} spot verborgen door ${names}',
		other: '${count} spots verborgen door ${names}',
	);
	@override String get showHidden => 'Tonen';
	@override String get hideHidden => 'Verbergen';
	@override String get allSpots => 'Alle spots';
	@override late final _Translations$operation$spots$continents$nl continents = _Translations$operation$spots$continents$nl._(_root);
	@override late final _Translations$operation$spots$filters$nl filters = _Translations$operation$spots$filters$nl._(_root);
	@override String get unavailableTitle => 'Spots niet beschikbaar';
	@override String unavailableText({required Object sources}) => '${sources} reageerde niet.';
	@override String get failedTitle => 'Fout bij spotbron';
	@override String failedText({required Object sources}) => '${sources} gaf een fout terug.';
	@override String get slideLogIt => 'Loggen';
	@override String get slideIgnore => 'Negeren';
	@override String get slideRestore => 'Herstellen';
	@override late final _Translations$operation$spots$logConflict$nl logConflict = _Translations$operation$spots$logConflict$nl._(_root);
}

// Path: operation.import
class _Translations$operation$import$nl extends Translations$operation$import$en {
	_Translations$operation$import$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get integrationsTitle => 'Integraties';
	@override String integrationSettingsButton({required Object title}) => 'Instellingen voor ${title}';
	@override String get manageIntegrationExtensions => 'Beheer je integratie-extensies…';
	@override String get importAdifAction => 'Importeer QSO\'s uit ADIF';
	@override String get protocolStatusReceiving => 'Gegevens worden ontvangen';
	@override String get protocolStatusNoData => 'Onlangs geen gegevens ontvangen';
	@override String protocolBindError({required Object error}) => 'Kon niet beginnen met luisteren: ${error}';
	@override String get protocolPortShared => 'Poort in gebruik door een andere app';
	@override String captureFailed({required Object error}) => 'Binnenkomende QSO\'s konden niet worden opgeslagen en worden opnieuw geprobeerd: ${error}';
	@override String listenFor({required Object program}) => 'Luister naar ${program}';
	@override String listenerOffer({required Object program}) => 'Installeer de extensie om de QSO\'s te ontvangen die ${program} logt';
	@override String get heardSectionTitle => 'Luisteren naar QSO\'s';
	@override String get senderThisComputer => 'Deze computer';
	@override String get senderNetwork => 'Het netwerk';
	@override String get senderNothingHeard => 'Nog niets';
	@override String senderComputer({required Object name, required Object address}) => '${name} (${address})';
	@override String get thisDeviceNoAddress => '(deze computer is met geen enkel netwerk verbonden)';
	@override String senderApps({required Object apps, required Object address}) => '${apps} op ${address}';
	@override String senderAppsThisComputer({required Object apps}) => '${apps} op deze computer';
	@override String senderAppsNetwork({required Object apps}) => '${apps} op het netwerk';
	@override String senderAdded({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} QSO toegevoegd',
		other: '${count} QSO\'s toegevoegd',
	);
	@override String senderWaiting({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} QSO wacht',
		other: '${count} QSO\'s wachten',
	);
	@override String get senderAddToOperation => 'Voeg toe aan activatie';
	@override String get senderAddToChasing => 'Voeg toe aan Jagen';
	@override String get senderStopAdding => 'Stop met toevoegen';
	@override String stationMismatch({required Object call}) => 'Gelogd als ${call}, niet het station van deze activatie';
	@override String stationMismatchChasing({required Object call}) => 'Gelogd als ${call}, niet het station waarmee je jaagt';
	@override String get discardAction => 'Weggooien';
	@override String waitingStatus({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} nieuw QSO van ${programs}',
		other: '${count} nieuwe QSO\'s van ${programs}',
	);
	@override String get gapDialogTitle => 'Eerdere ontvangsten meenemen?';
	@override String gapDialogBody({required Object count}) => 'Er zijn eerder nog ${count} QSO\'s ontvangen, vóór een onderbreking in de gegevens. Die ook meenemen?';
	@override String get gapDialogRecentOnly => 'Alleen de recente';
	@override String gapDialogIncludeAll({required Object count}) => 'Alle ${count} meenemen';
}

// Path: map.outlineIssue
class _Translations$map$outlineIssue$nl extends Translations$map$outlineIssue$en {
	_Translations$map$outlineIssue$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get link => 'Problemen?';
	@override String get title => 'Meld een probleem met een omtrek';
	@override String get reference => 'Welke omtrek';
	@override String get severity => 'Hoe erg is het?';
	@override String get minor => 'Klein detail';
	@override String get major => 'Groot probleem';
	@override String get explanation => 'Wat is er mis mee?';
	@override String get explanationHint => 'Wat er niet klopt aan de omtrek, en waar';
	@override String get send => 'Verzenden';
	@override String get sending => 'Je melding wordt verzonden — bedankt';
	@override String get copy => 'Kopieer melding';
	@override String get notSent => 'Kon de melding niet verzenden';
	@override String get copied => 'Melding gekopieerd';
	@override String get notCopied => 'Kon de melding niet kopiëren';
}

// Path: map.postcard
class _Translations$map$postcard$nl extends Translations$map$postcard$en {
	_Translations$map$postcard$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get button => 'Activatie-ansichtkaart';
	@override String title({required Object title}) => 'Ansichtkaart voor ${title}';
	@override String get portrait => 'Staand';
	@override String get landscape => 'Liggend';
	@override String get square => 'Vierkant';
	@override String get save => 'Opslaan…';
	@override String get download => 'Downloaden';
	@override String get share => 'Delen';
	@override String get copy => 'Kopiëren';
	@override String get copied => 'Gekopieerd naar het klembord';
	@override String saved({required Object path}) => 'Opgeslagen in ${path}';
	@override String downloaded({required Object name}) => '${name} gedownload';
	@override String savedMany({required Object count, required Object path}) => '${count} afbeeldingen opgeslagen in ${path}';
	@override String savedFiles({required Object names}) => '${names} opgeslagen';
	@override String savePartial({required Object error, required Object names}) => '${error} — al opgeslagen: ${names}';
	@override String savePartialFirst({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${error} — de eerste pagina was al opgeslagen',
		other: '${error} — de eerste ${count} pagina\'s waren al opgeslagen',
	);
	@override String get saveToPhotos => 'Opslaan in Foto\'s';
	@override String get saveToGallery => 'Opslaan in galerij';
	@override String get saveToFiles => 'Opslaan in Bestanden…';
	@override String get savedToPhotos => 'Opgeslagen in Foto\'s';
	@override String savedManyToPhotos({required Object count}) => '${count} afbeeldingen opgeslagen in Foto\'s';
	@override String get savedToGallery => 'Opgeslagen in de galerij';
	@override String savedManyToGallery({required Object count}) => '${count} afbeeldingen opgeslagen in de galerij';
	@override String get photosDenied => 'Toegang tot Foto\'s staat uit voor deze app — sta Alleen foto\'s toevoegen toe in Instellingen';
	@override String get photosRestricted => 'Toevoegen aan Foto\'s is beperkt op dit apparaat, door Schermtijd of een apparaatprofiel';
	@override String downloadedMany({required Object count}) => '${count} afbeeldingen downloaden — sta ze toe als de browser erom vraagt';
	@override String get mapLeftOut => 'De kaart is niet geladen en is daarom weggelaten';
	@override String withMapLeftOut({required Object outcome}) => '${outcome} — de kaart is niet geladen en is daarom weggelaten';
	@override String continued({required Object title}) => '${title} (vervolg)';
	@override String get previousPage => 'Vorige pagina';
	@override String get nextPage => 'Volgende pagina';
	@override String pageOf({required Object page, required Object count}) => 'Pagina ${page} van ${count}';
	@override String bandQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} QSO',
		other: '${count} QSO',
	);
	@override String get options => 'Ansichtkaartopties';
	@override String get bandLegend => 'Toon bandlegenda';
	@override String get grayline => 'Toon grayline';
	@override String get sectionsAndOrder => 'Secties en volgorde van de samenvatting';
	@override String get sectionDays => 'Per dag';
	@override String get reset => 'Resetten';
	@override String failed({required Object error}) => 'Kon de ansichtkaart niet maken: ${error}';
	@override String get mapNotReady => 'De kaart is niet volledig geladen. Controleer de verbinding en probeer het opnieuw.';
	@override String saveFailed({required Object error}) => 'Kon de ansichtkaart niet opslaan: ${error}';
	@override String get copyFailed => 'Het klembord nam de afbeelding niet aan. Probeer het opnieuw.';
	@override String get shareFailed => 'Kon de ansichtkaart niet delen. Probeer het opnieuw.';
	@override String get fileName => 'ansichtkaart';
}

// Path: activitiesView.gpsOrReference
class _Translations$activitiesView$gpsOrReference$nl extends Translations$activitiesView$gpsOrReference$en {
	_Translations$activitiesView$gpsOrReference$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Welke locatie moeten we gebruiken?';
	@override String body({required Object distance, required Object ref}) => 'Je GPS-locatie ligt ${distance} van ${ref}';
	@override String refBody({required Object ref, required Object distance, required Object other}) => '${ref} ligt ${distance} van ${other}';
	@override String get gps => 'GPS-locatie';
	@override String get currentGps => 'Huidige GPS-locatie';
	@override String get liveGps => 'Live GPS-locatie';
	@override String liveGpsNow({required Object grid}) => '${grid} nu — elke 5 minuten bijgewerkt';
	@override String get liveGpsFailed => 'Live GPS-locatie kon niet worden gewijzigd';
}

// Path: loggingControls.info
class _Translations$loggingControls$info$nl extends Translations$loggingControls$info$en {
	_Translations$loggingControls$info$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get noQsos => 'Nog geen QSO\'s… Laten we starten!';
	@override String get qsoCountOne => '1 QSO';
	@override String qsoCountOther({required Object count}) => '${count} QSO\'s';
	@override String qsosInTime({required Object count, required Object time}) => '${count} in ${time}';
	@override String ratePerHour({required Object rate}) => '${rate} QSO/u';
	@override String rateWithSplit({required Object rate, required Object paused, required Object active}) => '${rate} (${paused} gepauzeerd, ${active} actief)';
	@override String ratePerDay({required Object rate}) => '${rate} QSO/dag';
	@override String sinceLast({required Object time}) => '${time} sinds de laatste';
	@override String ratePer10({required Object rate}) => '${rate} Q/h voor de laatste 10';
	@override String ratePer100({required Object rate}) => '${rate} Q/h voor de laatste 100';
	@override String distanceTo({required Object distance}) => '${distance} naar';
	@override String distanceBearingTo({required Object distance, required Object bearing}) => '${distance} (${bearing}°) naar';
	@override String distanceBearingsTo({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) naar';
	@override String distanceAway({required Object distance}) => '${distance} verwijderd';
	@override String distanceBearingAway({required Object distance, required Object bearing}) => '${distance} (${bearing}°) verwijderd';
	@override String distanceBearingsAway({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) verwijderd';
	@override String noticeFromScorer({required Object scorer, required Object notice}) => '${scorer}: ${notice}';
	@override String get noticeDupe => 'Dupe!';
	@override String get noticeNewBand => 'Nieuwe band';
	@override String get noticeNewMode => 'Nieuwe mode';
	@override String get noticeNewDXCC => 'Nieuwe DXCC';
	@override String get noticeNewState => 'Nieuwe staat';
	@override String get noticeNewProvince => 'Nieuwe provincie';
	@override String get noticeNewDay => 'Nieuwe dag';
	@override String get noticeNewRef => 'Nieuwe ref';
	@override String get noticeNewMult => 'Nieuwe multiplier';
	@override String get noticeNewZone => 'Nieuwe zone';
	@override String get noticeInvalidMode => 'Verkeerde mode';
	@override String get noticeInvalidBand => 'Verkeerde band';
	@override String get noticeInvalidCategory => 'Niet werkbaar';
	@override String get noticeOverTime => 'Tijd verstreken';
	@override String get noticeWorkedBefore => 'Eerder gewerkt';
	@override String get noticeNewPark => 'Nieuw park';
	@override String get noticeNewSection => 'Nieuwe sectie';
	@override String get noticeBonusStation => 'Bonusstation!';
	@override String get noticeMissingExchange => 'Geen uitwisseling';
	@override String get noticeInvalidExchange => 'Foute uitwisseling';
	@override String get noticeUnknownEvent => 'Onbekend evenement';
	@override String get noticeIncompleteCall => 'Onvolledige roepnaam — telt niet';
	@override String get noticeOurGrid => 'Stel ons grid in';
	@override String get noticeRareCounty => 'Zeldzame county!';
	@override String get noticeOurLocation => 'Stel onze county in';
	@override String get noticeShortGrid => 'Grid te kort';
}

// Path: qsoList.find
class _Translations$qsoList$find$nl extends Translations$qsoList$find$en {
	_Translations$qsoList$find$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String menuItem({required Object shortcut}) => 'Zoek in logboek (${shortcut})';
	@override String get menuItemNoShortcut => 'Zoek in logboek';
	@override String get hint => 'QSO-nummer of roepnaam';
	@override String get noMatches => 'Geen resultaat';
	@override String get noOperationQsos => 'Geen QSO\'s in deze activatie';
	@override String get noPeriodQsos => 'Geen QSO\'s in deze periode';
	@override String get outsideQsosOne => '1 QSO buiten deze activatie';
	@override String outsideQsosOther({required Object count}) => '${count} QSO\'s buiten deze activatie';
	@override String get pastQsosOne => '1 eerder QSO';
	@override String pastQsosOther({required Object count}) => '${count} eerdere QSO\'s';
}

// Path: callInfo.history
class _Translations$callInfo$history$nl extends Translations$callInfo$history$en {
	_Translations$callInfo$history$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String last7days({required Object n}) => '${n} in de laatste 7 dagen';
	@override String today({required Object n}) => '${n} vandaag';
	@override String qsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} QSO',
		other: '${n} QSO\'s',
	);
}

// Path: settings.theme
class _Translations$settings$theme$nl extends Translations$settings$theme$en {
	_Translations$settings$theme$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Thema';
	@override String get system => 'Volg systeeminstellingen';
	@override String get light => 'Licht';
	@override String get dark => 'Donker';
}

// Path: settings.themeDescription
class _Translations$settings$themeDescription$nl extends Translations$settings$themeDescription$en {
	_Translations$settings$themeDescription$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get system => 'Volgt de systeeminstellingen';
	@override String get light => 'Altijd in lichte modus';
	@override String get dark => 'Altijd in donkere modus';
}

// Path: settings.fontScaleOpts
class _Translations$settings$fontScaleOpts$nl extends Translations$settings$fontScaleOpts$en {
	_Translations$settings$fontScaleOpts$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get smallestMinusMinus => 'Kleinste--';
	@override String get smallestMinus => 'Kleinste-';
	@override String get smallest => 'Kleinste';
	@override String get smaller => 'Kleiner';
	@override String get normal => 'Normaal';
	@override String get larger => 'Groter';
	@override String get largest => 'Grootste';
	@override String get largestPlus => 'Grootste+';
	@override String get largestPlusPlus => 'Grootste++';
}

// Path: settings.keepDeviceAwake
class _Translations$settings$keepDeviceAwake$nl extends Translations$settings$keepDeviceAwake$en {
	_Translations$settings$keepDeviceAwake$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Houd apparaat actief';
	@override String get descriptionOn => 'Blijft wakker zolang je in de logweergave bent of er een synchronisatie loopt';
	@override String get descriptionOff => 'Slaapt zoals gewoonlijk';
}

// Path: settings.layoutDensityOpts
class _Translations$settings$layoutDensityOpts$nl extends Translations$settings$layoutDensityOpts$en {
	_Translations$settings$layoutDensityOpts$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get auto => 'Automatisch';
	@override String get densest => 'Dichtst';
	@override String get dense => 'Dicht';
	@override String get normal => 'Normaal';
	@override String get sparse => 'Ruim';
	@override String get sparsest => 'Ruimst';
}

// Path: settings.distanceUnitsOpts
class _Translations$settings$distanceUnitsOpts$nl extends Translations$settings$distanceUnitsOpts$en {
	_Translations$settings$distanceUnitsOpts$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get kilometers => 'Kilometers';
	@override String get miles => 'Mijlen';
}

// Path: settings.logging
class _Translations$settings$logging$nl extends Translations$settings$logging$en {
	_Translations$settings$logging$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Loggen';
	@override late final _Translations$settings$logging$leftieMode$nl leftieMode = _Translations$settings$logging$leftieMode$nl._(_root);
	@override late final _Translations$settings$logging$countryFlags$nl countryFlags = _Translations$settings$logging$countryFlags$nl._(_root);
	@override late final _Translations$settings$logging$countryFlagsDescription$nl countryFlagsDescription = _Translations$settings$logging$countryFlagsDescription$nl._(_root);
	@override late final _Translations$settings$logging$suggestDefaultOperator$nl suggestDefaultOperator = _Translations$settings$logging$suggestDefaultOperator$nl._(_root);
	@override late final _Translations$settings$logging$showBearing$nl showBearing = _Translations$settings$logging$showBearing$nl._(_root);
	@override late final _Translations$settings$logging$showReverseBearing$nl showReverseBearing = _Translations$settings$logging$showReverseBearing$nl._(_root);
	@override late final _Translations$settings$logging$swapLoggingFields$nl swapLoggingFields = _Translations$settings$logging$swapLoggingFields$nl._(_root);
	@override late final _Translations$settings$logging$swapLoggingFieldsDescription$nl swapLoggingFieldsDescription = _Translations$settings$logging$swapLoggingFieldsDescription$nl._(_root);
	@override late final _Translations$settings$logging$trackOpStyle$nl trackOpStyle = _Translations$settings$logging$trackOpStyle$nl._(_root);
	@override late final _Translations$settings$logging$trackOpStyleDescription$nl trackOpStyleDescription = _Translations$settings$logging$trackOpStyleDescription$nl._(_root);
	@override late final _Translations$settings$logging$alwaysShowStyle$nl alwaysShowStyle = _Translations$settings$logging$alwaysShowStyle$nl._(_root);
	@override late final _Translations$settings$logging$autoAdvanceFields$nl autoAdvanceFields = _Translations$settings$logging$autoAdvanceFields$nl._(_root);
	@override late final _Translations$settings$logging$defaultReport$nl defaultReport = _Translations$settings$logging$defaultReport$nl._(_root);
	@override late final _Translations$settings$logging$defaultReportCW$nl defaultReportCW = _Translations$settings$logging$defaultReportCW$nl._(_root);
	@override String invalidReport({required Object example}) => 'Geen volledig rapport: geef het in cijfers, zoals ${example}';
	@override late final _Translations$settings$logging$defaultReportFT8$nl defaultReportFT8 = _Translations$settings$logging$defaultReportFT8$nl._(_root);
	@override late final _Translations$settings$logging$numbersRow$nl numbersRow = _Translations$settings$logging$numbersRow$nl._(_root);
	@override late final _Translations$settings$logging$numbersRowExtra$nl numbersRowExtra = _Translations$settings$logging$numbersRowExtra$nl._(_root);
	@override late final _Translations$settings$logging$numbersRowVibrate$nl numbersRowVibrate = _Translations$settings$logging$numbersRowVibrate$nl._(_root);
	@override String get bands => 'Voorkeursbanden';
	@override String get modes => 'Voorkeursmodes';
}

// Path: settings.catServer
class _Translations$settings$catServer$nl extends Translations$settings$catServer$en {
	_Translations$settings$catServer$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'CAT-server';
	@override String get description => 'Laat andere apps (WSJT-X, logprogramma\'s, enz.) de radio besturen via Ham2K Power Logger.';
	@override String get protocol => 'Protocol';
	@override late final _Translations$settings$catServer$protocolOpts$nl protocolOpts = _Translations$settings$catServer$protocolOpts$nl._(_root);
	@override String get port => 'Poort';
	@override String get openAccess => 'Open toegang';
	@override String get openAccessOn => 'Elke computer op het lokale netwerk kan verbinding maken.';
	@override String get openAccessOff => 'Alleen apps op deze computer kunnen verbinding maken.';
	@override String get allowTransmit => 'Laat apps zenden';
	@override String allowTransmitOn({required Object minutes}) => 'Apps kunnen de PTT van de radio schakelen, telkens maximaal ${minutes} minuten.';
	@override String allowTransmitOnNetwork({required Object minutes}) => 'Apps op elke computer op het lokale netwerk kunnen de PTT van de radio schakelen, telkens maximaal ${minutes} minuten.';
	@override String get allowTransmitOff => 'Apps kunnen de radio niet op zenden zetten. Gebruik VOX of hun eigen PTT-instelling.';
	@override String get allowTransmitUnsupported => 'De hoofd-VFO-radio kan niet vanuit Ham2K Power Logger op zenden worden gezet, dus apps kunnen er niet mee zenden.';
	@override String get off => 'Uit.';
	@override String starting({required Object protocol}) => '${protocol}, starten…';
	@override String listening({required Object protocol, required Object port, required Object clients}) => '${protocol} op poort ${port}. Verbonden clients: ${clients}.';
	@override String listeningNoRadio({required Object protocol, required Object port}) => '${protocol} op poort ${port}, maar er is geen hoofd-VFO-radio verbonden.';
	@override String failed({required Object protocol, required Object port, required Object error}) => '${protocol} kan niet luisteren op poort ${port}: ${error}';
	@override String portInUse({required Object protocol, required Object port}) => '${protocol} kan niet luisteren op poort ${port}: een ander programma gebruikt die, vaak ${protocol} zelf. Sluit dat programma of kies een andere poort.';
	@override String portDenied({required Object protocol, required Object port}) => '${protocol} kan niet luisteren op poort ${port}: deze computer staat dat niet toe. Kies een poort boven 1024.';
	@override String stopped({required Object protocol, required Object port}) => '${protocol} luistert niet meer op poort ${port}. Nieuwe poging…';
}

// Path: settings.cluster
class _Translations$settings$cluster$nl extends Translations$settings$cluster$en {
	_Translations$settings$cluster$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'DX-cluster';
	@override String get description => 'De server waar extensies spots naartoe sturen en vandaan halen, ingelogd als de operator.';
	@override String get connect => 'Verbind met cluster';
	@override String get connectOn => 'Extensies verbinden met het cluster wanneer ze het nodig hebben';
	@override String get connectOff => 'Niets verbindt met het cluster';
	@override String get nodeFilters => 'Stel filters in op het cluster';
	@override String get nodeFiltersOn => 'Extensies beperken wat het cluster je stuurt, ook voor je andere clusterprogramma\'s';
	@override String get nodeFiltersOff => 'Het cluster stuurt alles wat de filters voor je roepnaam doorlaten';
	@override String get console => 'Toon console';
	@override String get consoleDescription => 'Wat het cluster stuurt, en een plek om commando\'s te typen';
	@override String get consoleTitle => 'Clusterconsole';
	@override String get consoleConnect => 'Verbinden';
	@override String get consoleDisconnect => 'Verbinding verbreken';
	@override String get consoleCommand => 'Commando';
	@override String get consoleEmpty => 'Nog niets. Maak verbinding, of wacht tot een extensie het cluster gebruikt.';
	@override String consoleRetry({required Object command}) => 'Opnieuw verzenden: ${command}';
	@override String consoleGaveUp({required Object command, required Object reason}) => 'Niet verzonden: ${command} (${reason})';
	@override String get server => 'Clusterserver';
	@override String get selectServer => 'Kies server';
	@override String get serverOther => 'Andere';
	@override String serverOtherIncomplete({required Object node}) => 'Nog geen host ingevoerd, dus spots gaan naar ${node}';
	@override String get customHost => 'Server';
	@override String get customPort => 'Poort';
	@override String get password => 'Wachtwoord';
	@override String get passwordDescription => 'Alleen indien nodig';
	@override String passwordStored({required Object node}) => 'Wachtwoord opgeslagen voor ${node}';
	@override String get scrollback => 'Bewaarde regels';
	@override String scrollbackOpt({required Object count}) => '${count} regels';
	@override String get connection => 'Verbinding';
	@override String get statusIdle => 'Niet verbonden. Verbindt wanneer een extensie het nodig heeft. Tik om te testen.';
	@override String statusConnecting({required Object node}) => 'Verbinden met ${node}…';
	@override String statusConnected({required Object node, required Object call}) => 'Verbonden met ${node} als ${call}.';
	@override String statusFailed({required Object node, required Object reason}) => 'Kon niet verbinden met ${node}: ${reason}';
	@override String get statusUnsupported => 'Niet beschikbaar in de webversie.';
	@override String get statusOff => 'Uit. Zet Verbind met cluster aan om het te gebruiken.';
	@override late final _Translations$settings$cluster$errors$nl errors = _Translations$settings$cluster$errors$nl._(_root);
}

// Path: settings.spotting
class _Translations$settings$spotting$nl extends Translations$settings$spotting$en {
	_Translations$settings$spotting$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Spotting';
	@override String get respotInterval => 'Automatisch opnieuw spotten elke';
	@override String minutes({required Object minutes}) => '${minutes} min';
	@override String get autoRespotByDefault => 'Standaard automatisch opnieuw spotten';
	@override String get autoRespotByDefaultOn => 'Automatisch opnieuw spotten wordt ingeschakeld na elke geplaatste spot';
	@override String get autoRespotByDefaultOff => 'Automatisch opnieuw spotten schakel je zelf in';
	@override String get pulseBeforeRespot => 'Pulseer vóór elke automatische nieuwe spot';
	@override String pulseBeforeRespotOn({required Object seconds}) => 'De Spotting-chip pulseert blauw in de ${seconds} seconden vóór elke nieuwe spot';
	@override String get pulseBeforeRespotOff => 'Er wordt niet gepulseerd vóór een automatische nieuwe spot';
	@override String get localSpots => 'Schakel lokale spots in';
	@override String get localSpotsDescription => 'Sla roepnamen die je hoort op in de spotlijst';
	@override String get destinations => 'Bestemmingen';
	@override String get destinationAll => 'Alle spots';
	@override String get destinationQrvQrt => 'Alleen QRV en QRT';
	@override String get destinationExceptAuto => 'Alles behalve automatisch opnieuw spotten';
	@override String get destinationNone => 'Geen spots verzenden';
}

// Path: settings.radio
class _Translations$settings$radio$nl extends Translations$settings$radio$en {
	_Translations$settings$radio$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'CAT-besturing';
	@override String get loggingAndCat => 'Loggen & CAT';
	@override String get tuningSection => 'Afstemming';
	@override String get keyerSection => 'Keyer';
	@override String get servicesSection => 'Diensten';
	@override String get stationConfigurationSection => 'Stationsconfiguratie';
	@override String get moreSettings => 'Meer instellingen voor stationsconfiguratie';
	@override late final _Translations$settings$radio$units$nl units = _Translations$settings$radio$units$nl._(_root);
	@override late final _Translations$settings$radio$pttKey$nl pttKey = _Translations$settings$radio$pttKey$nl._(_root);
	@override late final _Translations$settings$radio$smartVfoSnap$nl smartVfoSnap = _Translations$settings$radio$smartVfoSnap$nl._(_root);
	@override late final _Translations$settings$radio$snapDebounce$nl snapDebounce = _Translations$settings$radio$snapDebounce$nl._(_root);
	@override late final _Translations$settings$radio$snapLongMove$nl snapLongMove = _Translations$settings$radio$snapLongMove$nl._(_root);
	@override late final _Translations$settings$radio$snapMinMove$nl snapMinMove = _Translations$settings$radio$snapMinMove$nl._(_root);
	@override late final _Translations$settings$radio$snapMinSpeed$nl snapMinSpeed = _Translations$settings$radio$snapMinSpeed$nl._(_root);
	@override late final _Translations$settings$radio$enterSends$nl enterSends = _Translations$settings$radio$enterSends$nl._(_root);
	@override late final _Translations$settings$radio$keyerSpeed$nl keyerSpeed = _Translations$settings$radio$keyerSpeed$nl._(_root);
	@override late final _Translations$settings$radio$cwMessages$nl cwMessages = _Translations$settings$radio$cwMessages$nl._(_root);
	@override late final _Translations$settings$radio$keyerControl$nl keyerControl = _Translations$settings$radio$keyerControl$nl._(_root);
	@override late final _Translations$settings$radio$voiceMessages$nl voiceMessages = _Translations$settings$radio$voiceMessages$nl._(_root);
	@override late final _Translations$settings$radio$voiceWords$nl voiceWords = _Translations$settings$radio$voiceWords$nl._(_root);
	@override late final _Translations$settings$radio$avoidZeroBeat$nl avoidZeroBeat = _Translations$settings$radio$avoidZeroBeat$nl._(_root);
	@override late final _Translations$settings$radio$zeroBeatRange$nl zeroBeatRange = _Translations$settings$radio$zeroBeatRange$nl._(_root);
}

// Path: settings.help
class _Translations$settings$help$nl extends Translations$settings$help$en {
	_Translations$settings$help$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Hulp & bronnen';
	@override String get description => 'Community en ondersteuning';
	@override String get forums => 'Ham2K Forums';
	@override String get forumsDescription => 'Vind hulp, geef feedback, bespreek ideeën…';
	@override String get chat => 'Ham2K Chat';
	@override String get chatDescription => 'De Discord-server voor onze online community';
	@override String get youtube => 'Ham2K YouTube';
	@override String get youtubeDescription => 'Video\'s en livestreams';
	@override String get instagram => 'Ham2K Instagram';
	@override String get instagramDescription => 'Omdat je nooit genoeg foto\'s kunt hebben…';
	@override String get bluesky => 'Ham2K BlueSky';
	@override String get blueskyDescription => 'Volg ons voor nieuws en updates';
	@override String get contact => 'Contacteer ons';
	@override String get contactDescription => 'help@ham2k.com — maar probeer eerst de Forums of Chat!';
}

// Path: settings.exports
class _Translations$settings$exports$nl extends Translations$settings$exports$en {
	_Translations$settings$exports$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Exporteren & importeren';
	@override String get fileOptions => 'Exportopties voor bestanden';
	@override String get services => 'Diensten';
	@override String serviceAccount({required Object account, required Object identity}) => '${account}: ${identity}';
}

// Path: settings.assistants
class _Translations$settings$assistants$nl extends Translations$settings$assistants$en {
	_Translations$settings$assistants$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Assistenten';
	@override String get on => 'Kijkt mee zolang een activatie open is';
	@override String get off => 'Uit';
	@override String get connectedApps => 'Verbonden apps';
	@override String get connectedAppsHint => 'Agent-apps op deze computer, zoals Claude of Gemini, kunnen met jouw toestemming verbinding maken met Ham2K Power Logger via het commando halo-mcp.';
	@override String get setupCommand => 'Het commando halo-mcp';
	@override String get setupClaudeCode => 'Voeg toe aan Claude Code';
	@override String get setupOtherApps => 'Voeg toe aan een andere agent-app';
	@override String get setupOtherAppsDescription => 'Kopieert de mcpServers-vermelding die Claude Desktop, Cursor, Gemini CLI en andere lezen';
	@override String get setupCopied => 'Gekopieerd naar het klembord';
	@override String get setupNoCommand => 'Deze build van Ham2K Power Logger bevat het commando halo-mcp niet.';
	@override String get setupMoveApp => 'Ham2K Power Logger draait vanaf een tijdelijke locatie. Verplaats de app naar je map Apps en open hem daar om een agent-app in te stellen.';
	@override String connectedAppsPortInUse({required Object port}) => 'Een ander programma gebruikt poort ${port}, of het systeem reserveert die, dus agent-apps kunnen geen verbinding maken.';
	@override String connectedAppsCannotListen({required Object port}) => 'Ham2K Power Logger kon niet luisteren op poort ${port}, dus agent-apps kunnen geen verbinding maken. De app blijft het proberen.';
	@override String get appWatch => 'Alleen meekijken';
	@override String get appChange => 'Meekijken en wijzigingen aanbrengen';
	@override String get appRemove => 'Verwijderen';
	@override String appConnected({required Object access}) => '${access} · nu verbonden';
	@override String appLauncher({required Object name, required Object launcher}) => '${name}, gestart door ${launcher}';
}

// Path: settings.agentLink
class _Translations$settings$agentLink$nl extends Translations$settings$agentLink$en {
	_Translations$settings$agentLink$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String title({required Object name}) => '${name} toestaan?';
	@override String body({required Object name}) => '${name} vraagt om Ham2K Power Logger te gebruiken.';
	@override String bodyLauncher({required Object name, required Object launcher}) => '${name}, gestart door ${launcher}, vraagt om Ham2K Power Logger te gebruiken.';
	@override String get watch => 'Meekijken';
	@override String get watchDetail => 'Je activaties en hun QSO\'s, spots, de radio en je apparatuur lezen, zien wat je doet tijdens het loggen, en berichten tonen.';
	@override String get change => 'Wijzigingen aanbrengen';
	@override String get changeDetail => 'Het QSO invullen, spots markeren, de radio en apparatuur besturen, en instellingen en indelingen wijzigen.';
	@override String stoppedWaiting({required Object name}) => '${name} wacht niet meer. Als je het toestaat, komt het binnen zodra het opnieuw verbinding maakt.';
	@override String get warning => 'Sta alleen een app toe die je zelf hebt gestart. De naam geeft de app zelf op, en je kunt wijzigen of verwijderen wat hij mag doen in Instellingen, onder Verbonden apps.';
	@override String get deny => 'Niet toestaan';
	@override String get allow => 'Toestaan';
}

// Path: settings.extensionSections
class _Translations$settings$extensionSections$nl extends Translations$settings$extensionSections$en {
	_Translations$settings$extensionSections$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get activities => 'Activiteiten';
	@override String get hunting => 'Jagen';
	@override String get contests => 'Contesten';
	@override String get lookups => 'Opzoeken';
	@override String get dashboard => 'Dashboard';
}

// Path: settings.map
class _Translations$settings$map$nl extends Translations$settings$map$en {
	_Translations$settings$map$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kaarten';
	@override late final _Translations$settings$map$style$nl style = _Translations$settings$map$style$nl._(_root);
	@override late final _Translations$settings$map$showCallsigns$nl showCallsigns = _Translations$settings$map$showCallsigns$nl._(_root);
	@override late final _Translations$settings$map$showGrayline$nl showGrayline = _Translations$settings$map$showGrayline$nl._(_root);
	@override late final _Translations$settings$map$movement$nl movement = _Translations$settings$map$movement$nl._(_root);
	@override late final _Translations$settings$map$framing$nl framing = _Translations$settings$map$framing$nl._(_root);
	@override late final _Translations$settings$map$styleOpts$nl styleOpts = _Translations$settings$map$styleOpts$nl._(_root);
}

// Path: settings.integrations
class _Translations$settings$integrations$nl extends Translations$settings$integrations$en {
	_Translations$settings$integrations$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Integraties';
}

// Path: settings.linkSenders
class _Translations$settings$linkSenders$nl extends Translations$settings$linkSenders$en {
	_Translations$settings$linkSenders$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Links uit andere apps';
	@override String get unknownSender => 'Alle andere apps';
	@override String get allowed => 'Toegestaan';
	@override String get denied => 'Geweigerd';
	@override String get remove => 'Verwijderen';
}

// Path: settings.privacy
class _Translations$settings$privacy$nl extends Translations$settings$privacy$en {
	_Translations$settings$privacy$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Privacy';
	@override late final _Translations$settings$privacy$shareAppData$nl shareAppData = _Translations$settings$privacy$shareAppData$nl._(_root);
	@override late final _Translations$settings$privacy$shareOpData$nl shareOpData = _Translations$settings$privacy$shareOpData$nl._(_root);
	@override String get privacyPolicy => 'Privacybeleid';
	@override String get termsOfService => 'Algemene Voorwaarden';
}

// Path: settings.sync
class _Translations$settings$sync$nl extends Translations$settings$sync$en {
	_Translations$settings$sync$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cloudsynchronisatie';
	@override String get moreSettings => 'Meer synchronisatie-instellingen';
	@override String get enable => 'Schakel synchronisatie in';
	@override String get deviceKey => 'Apparaatsleutel';
}

// Path: settings.peers
class _Translations$settings$peers$nl extends Translations$settings$peers$en {
	_Translations$settings$peers$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Andere apparaten';
	@override String get enable => 'Verbind met andere apparaten';
	@override String get enableDescription => 'Deel activaties, loggen, CAT en GPS met andere apparaten via het lokale netwerk';
	@override String get bleEnable => 'Verbind via Bluetooth';
	@override String get bleDescription => 'Gebruik Bluetooth LE om te verbinden, ook zonder lokaal netwerk';
	@override String get thisDevice => 'Dit apparaat';
	@override String get deviceName => 'Naam';
	@override String get deviceNameHint => 'Hoe andere apparaten dit apparaat zien';
	@override String get pairedDevices => 'Gekoppelde apparaten';
	@override String get noPairedDevices => 'Nog geen apparaten gekoppeld. Zet dit aan op een ander apparaat op dit netwerk om ze te koppelen.';
	@override String deviceListProblem({required Object error}) => 'Kan je gekoppelde apparaten niet lezen: ${error}';
	@override String get nearby => 'In de buurt';
	@override String get connected => 'Verbonden';
	@override String get viaBluetooth => 'via Bluetooth';
	@override String get connecting => 'Verbinden…';
	@override String get syncing => 'Synchroniseren…';
	@override String get waitingForThem => 'Wachten op het andere apparaat';
	@override String get notConnected => 'Niet verbonden';
	@override String get wantsToPair => 'wil deze activatie delen';
	@override String get allow => 'Toestaan';
	@override String get link => 'Koppelen';
	@override String get reject => 'Weigeren';
	@override String get forget => 'Vergeten';
	@override String forgetTitle({required Object name}) => '${name} vergeten?';
	@override String get forgetBody => 'Het synchroniseren met dit apparaat stopt. Je kunt het later opnieuw toestaan, en QSO\'s die al gelogd zijn blijven bewaard.';
	@override String pairTitle({required Object name}) => 'Koppelen met ${name}';
	@override String get pairBody => 'Dit apparaat staat op je lokale netwerk en wil verbinden.';
	@override String get pairBodyBle => 'Dit apparaat is in de buurt en wil verbinden via Bluetooth LE.';
	@override String get pairIdLabel => 'Apparaat-ID';
	@override String get pairWarning => 'Koppel alleen met apparaten die je herkent. Elk apparaat op dit netwerk kan een verzoek verzenden.';
	@override String get pairWarningBle => 'Koppel alleen met apparaten die je herkent. Elk apparaat in de buurt kan een verzoek verzenden.';
	@override String problem({required Object error}) => 'Kan het lokale netwerk niet bereiken: ${error}';
	@override String bleProblem({required Object error}) => 'Bluetooth: ${error}';
	@override String statusConnected({required Object device}) => 'Verbonden met ${device}';
	@override String statusLost({required Object device}) => 'Verbinding met ${device} verbroken';
	@override String statusLeft({required Object device}) => '${device} is vertrokken';
	@override String contactsSkipped({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '1 QSO van ${device} kon hier niet worden opgeslagen. Het is overgeslagen zodat de rest van het logboek kon synchroniseren.',
		other: '${formatted} QSO\'s van ${device} konden hier niet worden opgeslagen. Ze zijn overgeslagen zodat de rest van het logboek kon synchroniseren.',
	);
	@override String statusPerma({required Object connected, required Object linked}) => 'Andere apparaten: ${connected} van ${linked} verbonden';
	@override String get screenEnable => 'Deel schermen en vensters';
	@override String get screenDescription => 'Sta andere apparaten toe schermen of vensters van deze computer te tonen';
	@override String get screenSources => 'Schermen en vensters';
	@override String get screenRefresh => 'Ververs de lijst';
	@override String get screenUnsupportedPlatform => 'Dit apparaat kan zijn scherm niet delen. macOS kan dat wel; elk apparaat kan een scherm tonen dat door een ander wordt gedeeld.';
	@override String get screenUnsupportedVersion => 'Een scherm delen vereist macOS 12.3 of later. Dit apparaat kan nog steeds een scherm tonen dat door een ander wordt gedeeld.';
	@override String get screenNeedsPermission => 'macOS heeft je toestemming nodig om het scherm op te nemen voordat deze app er een kan delen.';
	@override String get screenGrantPermission => 'Vraag om toestemming';
	@override String get screenRelaunchAfterGranting => 'Sta het toe in Systeeminstellingen onder Privacy en beveiliging → Schermopname, en sluit en heropen daarna deze app — macOS meldt de wijziging pas bij de volgende start van een app.';
	@override String screenProblem({required Object error}) => 'Scherm delen: ${error}';
	@override String get screenChooseTitle => 'Kies wat je deelt';
	@override String get screenChooseButton => 'Kies wat je deelt…';
	@override String get screenTabScreens => 'Schermen';
	@override String get screenTabApps => 'Apps';
	@override String get screenTabWindows => 'Vensters';
	@override String get screenTabEmpty => 'Niets van dit type gevonden.';
	@override String get screenSharedSummaryNone => 'Nog niets gekozen.';
	@override String get screenThisDevice => 'Dit apparaat';
	@override String screenSharedTo({required Object devices}) => 'Getoond op ${devices}';
	@override String get screenSharedToNobody => 'Wordt niet getoond';
	@override String screenStopSharing({required Object name}) => 'Stop met delen van ${name}';
}

// Path: settings.supporter
class _Translations$settings$supporter$nl extends Translations$settings$supporter$en {
	_Translations$settings$supporter$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String isSupporter({required Object call}) => '${call} is een sponsor van Ham2K';
	@override String couldBeSupporter({required Object call}) => '${call} zou een sponsor van Ham2K kunnen zijn';
	@override String get contribute => 'Bijdragen';
	@override String badge({required Object year}) => 'Sponsorbadge ${year}';
}

// Path: settings.syncPanel
class _Translations$settings$syncPanel$nl extends Translations$settings$syncPanel$en {
	_Translations$settings$syncPanel$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get subscription => 'Abonnement';
	@override String get subscribe => 'Abonneren';
	@override String get subscribeDescription => 'De gratis versie synchroniseert je laatste 7 dagen tussen twee apparaten met beperkte snelheid. Met een abonnement worden al je activaties op al je apparaten op volle snelheid gesynchroniseerd.';
	@override String get subscribed => 'Geabonneerd';
	@override String get subscribedDescription => 'Bedankt voor je abonnement! Alles wordt op volle snelheid tussen al je apparaten gesynchroniseerd. Tik om te beheren.';
	@override String get purchasePending => 'Rond de aankoop af in je browser. Zodra dat klaar is, verschijnt het abonnement hier.';
	@override String subscriptionRefused({required Object error}) => 'De synchronisatieserver heeft het abonnement niet geaccepteerd: ${error}';
	@override String get purchaseUnavailable => 'Aankopen gaan naar je synchronisatieaccount, en dat was niet bereikbaar. Probeer het opnieuw zodra je online bent.';
	@override String get manageUnavailable => 'De beheerpagina van je abonnement kan nu niet worden geopend. Een abonnement dat op een telefoon is gekocht, beheer je in de appstore van die telefoon.';
	@override String get configuration => 'Synchronisatieconfiguratie';
	@override String get enableTitle => 'Synchroniseren met Ham2K Log Filer';
	@override String get enabledDescription => 'Je logboek wordt geback-upt en tussen apparaten gesynchroniseerd';
	@override String get disabledDescription => 'Uit — blijft alleen op dit apparaat';
	@override String get syncing => 'Synchroniseren';
	@override String get account => 'Account';
	@override String get refresh => 'Verversen';
	@override String get switchAccounts => 'Wissel van account';
	@override String get switchAccountsDescription => 'Koppel dit apparaat aan een ander account via een QR-code of e-mail';
	@override String get connectionRequests => 'Verbindingsverzoeken';
	@override String connectionRequestsDescription({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'Een apparaat wacht om deel te nemen aan dit account',
		other: '${n} apparaten wachten om deel te nemen aan dit account',
	);
	@override String get accountEmailTitle => 'E-mailadres van account';
	@override String accountEmailSent({required Object email}) => 'Bevestiging verzonden naar ${email}. Open de link daarin om de wijziging af te ronden.';
	@override String get resendConfirmation => 'Verzend bevestigingsmail opnieuw';
	@override String resendConfirmationDescription({required Object email}) => 'Wachten op ${email}';
	@override String accountEmailResent({required Object email}) => 'Opnieuw verzonden naar ${email}.';
	@override String get deviceLinked => 'Dat apparaat is nu aan dit account gekoppeld.';
	@override String get checking => 'Controleren…';
	@override String get notLinked => 'Nog niet gekoppeld';
	@override String linkedAccount({required Object account, required Object id}) => '${account} (#${id})';
	@override String get replaceDialogTitle => 'Lokale gegevens vervangen?';
	@override String countOperations({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} activatie',
		other: '${n} activaties',
	);
	@override String countQsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} QSO',
		other: '${n} QSO\'s',
	);
	@override String get counts => 'Gesynchroniseerde gegevens';
	@override String countsLocal({required Object qsos, required Object operations}) => 'Dit apparaat: ${qsos} · ${operations}';
	@override String countsPending({required Object items}) => 'Nog te uploaden: ${items}';
	@override String countsServer({required Object qsos, required Object operations}) => 'Server: ${qsos} · ${operations}';
	@override String get countsLocalChecking => 'Dit apparaat: controleren…';
	@override String get countsServerChecking => 'Server: controleren…';
	@override String get countsServerUnavailable => 'Server: niet beschikbaar';
	@override String replaceDialogBody({required Object operations, required Object qsos}) => 'Hiermee wordt een back-up gemaakt van ${operations} en ${qsos} op dit apparaat, worden die daarna gewist en worden in plaats daarvan de gegevens van het account gedownload. De back-up blijft in de database van dit apparaat.';
	@override String get replace => 'Vervangen';
	@override String get pendingBannerTitle => 'Nieuw Ham2K Log Filer-account gedetecteerd';
	@override String get pendingBannerBody => 'Behoud de bestaande activaties en QSO\'s van dit apparaat en voeg ze toe aan het account, of vervang ze door de gegevens van het account (in beide gevallen blijft er een back-up op dit apparaat).';
	@override String get combine => 'Samenvoegen';
	@override String get authIssueTitle => 'Synchronisatie kan geen verbinding maken';
	@override String get authIssueText => 'Ham2K Log Filer blijft dit apparaat weigeren. Controleer je roepnaam in de synchronisatie-instellingen.';
	@override String stuckTitle({required Object time}) => 'Geen back-up van logboek sinds ${time}';
	@override String get stuckText => 'Synchronisatie blijft mislukken. Wat je logt, blijft op dit apparaat tot het erdoor komt.';
	@override String get openSettings => 'Open synchronisatie-instellingen';
}

// Path: settings.accounts
class _Translations$settings$accounts$nl extends Translations$settings$accounts$en {
	_Translations$settings$accounts$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Accounts, diensten & gegevensbronnen';
	@override String get none => 'Geen actieve extensies met accounts';
	@override String get notConfigured => 'Niet geconfigureerd';
	@override String get connected => 'Verbonden';
	@override String get cancelLogin => 'Inloggen annuleren';
	@override String get openInBrowser => 'Openen in browser';
	@override String loggedInAs({required Object identity}) => 'Ingelogd als ${identity}';
	@override String get pressSaveToKeep => 'Druk op Opslaan om dit account verbonden te houden.';
	@override String connectedTo({required Object label}) => 'Verbonden met ${label}';
	@override String get connect => 'Verbinden';
	@override String signsInAt({required Object host, required Object extension}) => 'Logt in bij ${host}, voor ${extension}';
	@override String oauthClientRegisteredTo({required Object owner, required Object extension}) => 'Deze inlogmethode is geregistreerd op naam van ${owner}, dus ${extension} kan hem niet gebruiken';
	@override String oauthAnsweredByAnother({required Object extension}) => 'Een andere dienst beantwoordde de inlogpoging van ${extension}, dus die is gestopt';
	@override String get disconnect => 'Verbinding verbreken';
	@override String get connectedAs => 'Verbonden als';
	@override String get test => 'Testen';
	@override String get chooseFile => 'Kies bestand…';
	@override String get removeFile => 'Verwijderen';
	@override String get noFileChosen => 'Geen bestand gekozen';
	@override String get fileChosen => 'Bestand gekozen';
	@override String fileTooLarge({required Object name, required Object size}) => '${name} is te groot: dit account accepteert een bestand van maximaal ${size} KB';
	@override String fileTooLargeBytes({required Object name, required Object size}) => '${name} is te groot: dit account accepteert een bestand van maximaal ${size} bytes';
	@override String fileUnreadable({required Object error}) => 'Kon dat bestand niet lezen: ${error}';
	@override String fileEmpty({required Object name}) => '${name} is leeg';
	@override String get certificatePassword => 'Wachtwoord voor dit certificaatbestand';
	@override String certificateWrongPassword({required Object name}) => 'Het wachtwoord opent ${name} niet';
	@override String certificateNoKey({required Object name}) => '${name} bevat geen privésleutel en kan dus niet ondertekenen. Sla het certificaat opnieuw op, met de sleutel erbij';
	@override String certificateNotPkcs12({required Object name}) => '${name} is geen certificaatbestand (.p12)';
	@override String certificateUnsupported({required Object name}) => '${name} bevat een certificaat waarmee deze app niet kan ondertekenen';
	@override String certificateNotOnDevice({required Object name}) => 'Dit apparaat heeft geen sleutel voor ${name}. Kies het bestand opnieuw om vanaf hier te ondertekenen';
	@override String saveFailed({required Object error}) => 'Opslaan mislukt: ${error}';
	@override String loginFailed({required Object error}) => 'Inloggen mislukt: ${error}';
	@override String get lookupFailed => 'Accounts zijn nu niet beschikbaar — probeer het zo opnieuw';
	@override String get browserLoginTitle => 'Rond het inloggen af in je webbrowser';
	@override String get relayLoginWaiting => 'Wachten tot je het inloggen afrondt — daarna gaat dit automatisch verder.';
	@override String get loginNoResponse => 'Het inloggen heeft nog niet op dit apparaat gereageerd. Als je al klaar bent in je browser, annuleer dan en probeer opnieuw te verbinden.';
	@override String get relayLoginNotOpened => 'Ham2K Power Logger kon je browser niet automatisch openen. Gebruik de knop hieronder om de inlogpagina zelf te openen.';
	@override String get relayLoginUnavailable => 'Kon de synchronisatieserver die nodig is om dit inloggen af te ronden niet bereiken. Controleer je verbinding en probeer het opnieuw.';
	@override String get loginIncompleteResponse => 'Die inlogpoging is niet goed afgerond. Probeer opnieuw te verbinden.';
	@override String tokenExchangeFailed({required Object status}) => 'de inlogdienst wilde de code niet inwisselen (HTTP ${status})';
	@override String tokenExchangeFailedCode({required Object status, required Object code}) => 'de inlogdienst wilde de code niet inwisselen (HTTP ${status}: ${code})';
	@override String get tokenReplyUnreadable => 'de inlogdienst antwoordde zonder de tokens';
	@override String get noKeyringTitle => 'Inloggegevens van accounts kunnen niet worden opgeslagen';
	@override String get noKeyringText => 'Ham2K Power Logger kan geen keyring-dienst op deze computer bereiken, dus inloggegevens van accounts kunnen niet worden opgeslagen of gelezen — een account verbinden mislukt totdat dit is opgelost. Installeer en start **gnome-keyring**, **KWallet** of **KeePassXC**, of ontgrendel de keyring die je al hebt, en herstart daarna. Loggen, exports en gegevensbestanden werken gewoon; logsynchronisatie blijft zolang uit.';
	@override String get noKeyringInline => 'Inloggegevens kunnen niet worden opgeslagen: de keyring van deze computer is onbereikbaar. Installeer en start gnome-keyring, KWallet of KeePassXC, of ontgrendel de keyring die je hebt.';
	@override String get noSecureStorageInline => 'Inloggegevens kunnen niet worden opgeslagen: de beveiligde opslag van deze computer is onbereikbaar.';
}

// Path: settings.station
class _Translations$settings$station$nl extends Translations$settings$station$en {
	_Translations$settings$station$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Stationsconfiguratie & CAT-besturing';
	@override String get none => 'Geen apparatuur geconfigureerd';
	@override String get add => 'Toevoegen';
	@override String get addTitle => 'Apparatuur toevoegen';
	@override String get searchHint => 'Apparatuur zoeken';
	@override String get noMatches => 'Geen overeenkomstige apparatuur';
	@override String get detectedEquipment => 'Gedetecteerde apparatuur';
	@override String discoveryUnavailable({required Object error}) => 'Kan niet naar radio\'s luisteren: ${error}';
	@override String get edit => 'Apparatuur bewerken';
	@override String get name => 'Naam';
	@override String get nameDescription => 'Hoe je het noemt — "Linker radio". Optioneel.';
	@override String get transport => 'Verbinding';
	@override String get transportOther => 'Andere…';
	@override String get speExpertNotes => '- **Sluit eerst het Term-programma van SPE.** De poort van de eindtrap accepteert één programma tegelijk, en de USB- en RS-232-poorten kunnen niet tegelijk worden gebruikt.\n- **Aanzetten houdt de eindtrap aan.** Het zet de DTR-lijn van de poort hoog en houdt die hoog, zoals het eigen programma van SPE doet, en deze eindtrap onthoudt dat, dus bij elke verbinding wordt die lijn opnieuw hoog gezet. Zolang ze hoog is, kan de eigen aan/uit-schakelaar van de eindtrap hem niet uitzetten. Uitzetten zet de lijn laag en schakelt de eindtrap uit. Ook het afsluiten van de app of het loskoppelen van de kabel kan hem uitschakelen.\n- **De eindtrap kiest zelf zijn band** op basis van de CAT- of bandgegevens van de radio, zoals hij ook zonder de app doet. Band omlaag en Band omhoog zetten hem alleen met de hand een band verder.';
	@override String get serialTcpNotes => 'Een seriële netwerkbrug (ser2net, een seriële device server, socat) zet de seriële poort van de apparatuur door naar een TCP-socket, en de app praat via de brug met de apparatuur zoals via een kabel. Voer het adres en de poort van de brug in, niet die van de apparatuur.\n\n- **Alleen raw-modus.** Een brug in telnet- of RFC 2217-modus voegt eigen bytes toe aan de datastroom, en die leest de apparatuur als onzin. Maak in ser2net de accepter van de verbinding gewoon `tcp`, zonder `telnet`.\n- **De brug bepaalt de snelheid**, en die moet overeenkomen met de eigen snelheid van de apparatuur, net als bij een kabel. Zet Snelheid onder Geavanceerde instellingen op dezelfde waarde, zodat de app zijn tempo op die lijn afstemt. Een lijn die de apparatuur hoog nodig heeft, zoals RTS bij een Kenwood of DTR bij een SPE-eindtrap, moet ook de brug hoog houden: de app kan die niet bedienen.\n- **Eén client tegelijk.** De meeste bruggen accepteren één verbinding per poort en verbreken elke andere meteen. De verbinding mislukt dan met de reden die de brug geeft, of, als die er geen geeft, met de melding dat iets anders de poort mogelijk gebruikt, zoals een logprogramma, WSJT-X of rigctld op het station.\n- **De app wacht na het verbinden een halve seconde** voordat hij iets verzendt, terwijl de brug de seriële poort opent: een brug gooit weg wat eerder binnenkomt.';
	@override String get serialTcpBaudRateDescription => 'De snelheid waarmee de brug de seriële poort van de radio aanstuurt: de CAT-snelheid van de radio. Die stel je in de brug zelf in; dit vertelt de app hoe snel die lijn is.';
	@override String get moreBand => 'Meer';
	@override String get host => 'Adres';
	@override String get hostDescription => 'De hostnaam of het IP-adres van de radio op je netwerk.';
	@override String get port => 'Poort';
	@override String get hostRequired => 'Een adres is verplicht';
	@override String get portInvalid => 'Poort moet tussen 1 en 65535 liggen';
	@override String get listenPort => 'Luisteren op poort';
	@override String get listenPortDescription => 'De poort waarnaar de app die de GPS deelt, is ingesteld om te verzenden.';
	@override String listeningOn({required Object port}) => 'Luistert op poort ${port}';
	@override String get connect => 'Verbinden';
	@override String get disconnect => 'Verbinding verbreken';
	@override String get stopConnecting => 'Stoppen met verbinden';
	@override String get remove => 'Verwijderen';
	@override String removeTitle({required Object name}) => '${name} verwijderen?';
	@override String get removeMessage => 'Dit verwijdert het alleen uit de app. De instellingen van de apparatuur blijven zoals ze zijn.';
	@override String unknownType({required Object typeKey}) => 'Onbekend apparatuurtype "${typeKey}"';
	@override String get report => 'Melden';
	@override String get reportTitle => 'Deze radio melden';
	@override String get reportIntro => 'Vertel ons welke radio dit echt is en hoe het ging. Je melding wordt een kaart die het Ham2K-team leest, en wat je schrijft over hoe je het werkend kreeg, kan de volgende operator met dezelfde radio helpen.';
	@override String get reportManufacturer => 'Fabrikant';
	@override String get reportManufacturerDescription => 'Wie hem maakt — Icom, Yaesu, Kenwood, Elecraft…';
	@override String get reportManufacturerRequired => 'Een fabrikant is verplicht';
	@override String get reportModel => 'Model';
	@override String get reportModelDescription => 'Het model, zoals de radio zelf het noemt — "IC-7300", "FT-991A".';
	@override String get reportModelRequired => 'Een model is verplicht';
	@override String get reportOutcome => 'Hoe ging het?';
	@override String get reportOutcomeWorks => 'Werkte goed';
	@override String get reportOutcomeIssues => 'Werkte, met problemen';
	@override String get reportOutcomeFails => 'Werkte helemaal niet';
	@override String get reportOutcomeRequired => 'Vertel ons hoe het ging';
	@override String get reportComments => 'Opmerkingen';
	@override String get reportCommentsPlaceholder => 'Wat werkte, wat niet, alles wat je verraste.';
	@override String get reportHints => 'Tips voor probleemoplossing';
	@override String get reportHintsPlaceholder => 'Wil je tips voor probleemoplossing voorstellen aan andere gebruikers?';
	@override String get reportSend => 'Verzend melding';
	@override String get reportSending => 'Je melding verzenden…';
	@override String reportSent({required Object ref}) => 'Bedankt — je melding is geregistreerd als ${ref}.';
	@override String get reportSentNoRef => 'Bedankt — je melding is verzonden.';
	@override String reportFailed({required Object error}) => 'De melding is niet verzonden: ${error}';
	@override String get troubleshootingNotes => 'Notities voor probleemoplossing';
	@override String get mainVfo => 'Hoofd-VFO';
	@override String get serialPort => 'Seriële poort';
	@override String get serialPortDescription => 'De poort waarop de CAT-interface van de radio verschijnt.';
	@override String get serialPortRequired => 'Kies een seriële poort';
	@override String serialPortOrdinal({required Object n, required Object total}) => 'poort ${n} van ${total}';
	@override String get serialPortSuggested => 'voorgesteld';
	@override String get serialPortJustNow => 'Recent verbonden';
	@override String get serialPortNoDriver => 'geen driver';
	@override String get serialDeviceRequest => 'USB-apparaat toevoegen…';
	@override String get bleDevice => 'Bluetooth LE-apparaat';
	@override String get bleDeviceDescription => 'De seriële brug waarmee je radio is verbonden, zoals een LiNK500MP in Mode 4 of een seriële BLE-adapter.';
	@override String get bleScan => 'Zoek naar Bluetooth LE-apparaten…';
	@override String get bleScanNoneFound => 'Geen Bluetooth LE-apparaten gevonden. Controleer of de brug aan staat, in de buurt is en in de Bluetooth LE-modus staat (Mode 4 op een LiNK500MP).';
	@override String bleScanFailed({required Object reason}) => 'De Bluetooth LE-scan kon niet worden uitgevoerd: ${reason}';
	@override String get bleOff => 'Bluetooth staat uit.';
	@override String get bleDenied => 'Bluetooth-toestemming is niet verleend. Sta het toe in de systeeminstellingen en probeer het opnieuw.';
	@override String get bleUnsupported => 'Dit apparaat heeft geen Bluetooth LE.';
	@override String get bleStarting => 'Bluetooth is nog aan het opstarten. Probeer het zo opnieuw.';
	@override String get bleConnectFailed => 'Kan het Bluetooth LE-apparaat niet bereiken. Controleer of het aan staat, in de buurt is en niet met een andere app verbonden is.';
	@override String bleNoSerialService({required Object services}) => 'Dit Bluetooth LE-apparaat heeft geen seriële dienst die de app herkent. Meld het, met de diensten die het heeft: ${services}';
	@override String get baudRate => 'Snelheid (baud)';
	@override String get baudRateDescription => 'Moet overeenkomen met het CAT-menu van de radio. Bij een verschil stuurt de radio onzin terug, zonder foutmelding.';
	@override String get serialRtsHigh => 'RTS hoog houden';
	@override String get serialRtsHighDescription => 'Alleen voor een radio die op RTS wacht voordat hij reageert, zoals een Yaesu met CAT RTS aan. Op een Digirig, SignaLink en de meeste zelfgemaakte kabels is RTS de PTT, en als je die hoog houdt, gaat de radio zenden.';
	@override String get serialDtrHigh => 'DTR hoog houden';
	@override String get serialDtrHighDescription => 'Alleen voor een CAT-interface die zijn voeding uit DTR haalt, zoals sommige RS-232-kabels voor de FT-817. Op veel kabels sleutelt DTR de CW of schakelt het de PTT, en als je die hoog houdt, gaat de radio zenden.';
	@override String get serialUsbDriver => 'USB-chipdriver';
	@override String get serialUsbDriverDescription => 'Automatisch herkent de meeste adapters. Kies de chip alleen voor een adapter waarvoor de poortlijst geen driver vermeldt — de verpakking of een lijst van USB-apparaten noemt hem.';
	@override String get serialUsbDriverAuto => 'Automatisch';
	@override String get civAddress => 'CI-V-adres van de radio';
	@override String get civAddressDescription => 'Hexadecimaal, zoals getoond in het CI-V-menu van de radio. De IC-705 wordt geleverd met A4.';
	@override String get civAddressInvalid => 'Een CI-V-adres bestaat uit twee hexcijfers, 01 tot FF';
	@override String flexSliceLabel({required Object letter}) => 'Slice ${letter}';
	@override String flexSliceOnThisApp({required Object letter}) => 'Slice ${letter} in deze app';
	@override String flexSliceOnApp({required Object letter, required Object app}) => 'Slice ${letter} in ${app}';
	@override String flexSliceOnAppAt({required Object letter, required Object app, required Object station}) => 'Slice ${letter} in ${app} bij ${station}';
	@override String flexSliceAt({required Object letter, required Object station}) => 'Slice ${letter} bij ${station}';
	@override String get flexNewSlice => 'Nieuwe slice';
	@override String get flexNewSliceRefused => 'De radio heeft geen nieuwe slice geopend';
	@override String get flexCloseSliceRefused => 'De radio heeft de slice niet gesloten';
	@override String get flexStationRefused => 'De radio weigerde deze app als station';
	@override String flexSliceOtherStation({required Object station}) => 'Niet gesleuteld: nog bezig ${station} te bereiken, dat de slice bestuurt';
	@override String audioProblemOutput({required Object name}) => 'Kan hier niet luisteren: de uitgang ${name} is niet verbonden';
	@override String get audioProblemOutputOpen => 'Kan hier niet luisteren: de audio-uitgang wilde niet openen';
	@override String get audioProblemRoute => 'Kan hier niet luisteren: deze app kon zijn audio niet routeren';
	@override String audioProblemReceiveCard({required Object name}) => 'Kan hier niet luisteren: de geluidskaart ${name} is niet verbonden';
	@override String get audioProblemReceiveCardOpen => 'Kan hier niet luisteren: de geluidskaart wilde niet openen';
	@override String get audioProblemDaxChannels => 'Kan hier niet luisteren: elk DAX-kanaal op de radio is bezet';
	@override String get audioProblemStream => 'Kan hier niet luisteren: de radio weigerde zijn audiostream';
	@override String get audioProblemStreamUnanswered => 'Kan hier niet luisteren: de radio antwoordde niet toen om zijn audio werd gevraagd';
	@override String audioProblemMicrophone({required Object name}) => 'Kan hier niet praten: de microfoon ${name} is niet verbonden';
	@override String get audioProblemMicrophoneOpen => 'Kan hier niet praten: de microfoon wilde niet openen';
	@override String get audioProblemTalkStream => 'Kan hier niet praten: de radio weigerde de microfoonstream';
	@override String audioProblemTalkCard({required Object name}) => 'Kan hier niet praten: de geluidskaart ${name} is niet verbonden';
	@override String get audioProblemTalkCardOpen => 'Kan hier niet praten: de geluidskaart wilde niet openen';
	@override String get audioProblemTalkCardRefused => 'Kan niet zenden: de radio accepteerde de audio van de computer niet';
	@override String get audioProblemTalkNotReady => 'Kan hier nog niet praten: de radio heeft de microfoonstream nog niet aangenomen';
	@override String get audioProblemIpv4 => 'Audio kan niet via deze computer: bereik de radio via een IPv4-adres';
	@override String get audioProblemEngine => 'Audio kan niet via deze computer: de audio-engine van deze app wilde niet starten';
	@override String get flexStationNameComputer => 'SmartSDR-naam voor deze computer';
	@override String get flexStationNameDevice => 'SmartSDR-naam voor dit apparaat';
	@override String get flexStationNameDescription => 'De naam waaronder SmartSDR en de andere stations van de radio de eigen slices van deze app tonen. Leeg gelaten is het de naam waaronder dit systeem bekend is.';
	@override String get flexCloseSlice => 'Sluit slice';
	@override String get flexSliceInvalid => 'Kies een van de slices van de radio, A tot en met H';
	@override String flexSliceMissing({required Object letter}) => 'Slice ${letter} is niet in gebruik op deze radio — kies een andere slice, of maak hem aan in SmartSDR';
	@override String get listenToAudio => 'Luister naar audio';
	@override String get fullDuplex => 'Full duplex';
	@override String get fullDuplexOn => 'De andere slices van de radio blijven ontvangen terwijl hij zendt';
	@override String get fullDuplexOff => 'De andere slices van de radio zijn gedempt terwijl hij zendt';
	@override String get fullDuplexRefused => 'De radio wilde Full duplex niet wijzigen';
	@override String get audioMixing => 'Audiomix';
	@override String get audioVolume => 'Volume';
	@override String get audioOutput => 'Uitgang';
	@override String get audioOutputDefault => 'De standaarduitgang van het systeem';
	@override String audioDevicesUnlisted({required Object name}) => '${name} (apparaten konden niet worden opgehaald)';
	@override String get audioOnThisComputer => 'Op deze computer';
	@override String get audioOnThisDevice => 'Op dit apparaat';
	@override String get audioOnTheRadio => 'Op de radio';
	@override String audioThroughCard({required Object name}) => 'Via ${name}';
	@override String audioMixRadioInSet({required Object set, required Object name}) => '${set}: ${name}';
	@override String audioMixRadioChannel({required Object name, required Object channel}) => '${name} ${channel}';
	@override String get audioBalanceLeftShort => 'L';
	@override String get audioBalanceRightShort => 'R';
	@override String audioBalanceOf({required Object name}) => 'Balans van ${name}';
	@override String get audioBalanceCentered => 'In het midden';
	@override String audioBalanceLeft({required Object percent}) => '${percent}% links';
	@override String audioBalanceRight({required Object percent}) => '${percent}% rechts';
	@override String audioMute({required Object name}) => '${name} dempen';
	@override String audioUnmute({required Object name}) => 'Demping van ${name} opheffen';
	@override String get audioMixAllMuted => 'Gedempt';
	@override String audioMixMuted({required Object names}) => 'Gedempt: ${names}';
	@override String receiveAudioOutputMissing({required Object name}) => '${name} (niet verbonden)';
	@override String get receiveAudioDelay => 'Maximale buffer voor ontvangstaudio';
	@override String get receiveAudioDelayDescription => 'Hoe ver de audio achter de radio mag raken om een druk netwerk op te vangen. Korter is directer, maar valt vaker weg, vooral via wifi.';
	@override String get receiveAudioDelay40 => 'Kort, tot 40 ms (bekabeld netwerk)';
	@override String get receiveAudioDelay100 => 'Middel, tot 100 ms';
	@override String get receiveAudioDelay250 => 'Lang, tot 250 ms (wifi)';
	@override String get receiveAudioDelay500 => 'Langst, tot 500 ms';
	@override String get microphone => 'Microfoon';
	@override String get microphoneDefault => 'De standaardingang van het systeem';
	@override String get channelNotInUse => 'niet in gebruik';
	@override String get channelHeldByUnknown => 'in gebruik door een ander programma';
	@override String get flexNoSlices => 'Deze radio heeft geen slices gemeld — controleer of SmartSDR draait en of deze client zich mag abonneren';
	@override String get spectrumUnsupported => 'Deze radio stuurt geen spectrum via CAT';
	@override String get spectrumRequiresBaud => 'Vereist CAT op 115200 bps';
	@override String get spectrumNoRadio => 'Geen radio verbonden';
	@override String get spectrumWaiting => 'Wachten op het spectrum van de radio…';
	@override String get spectrumUnavailable => 'Spectrumweergave is niet beschikbaar';
	@override String get spectrumScopeUnavailable => 'Deze SDR is niet beschikbaar';
	@override String spectrumScopeFollows({required Object radio}) => 'Deze SDR volgt ${radio}';
	@override String get spectrumFlexNoSlice => 'De Flex heeft geen vrije slice om de band van deze radio te tonen';
	@override String get spectrumFlexNotConnected => 'De Flex is niet verbonden';
	@override String get spectrumFlexRefused => 'De Flex wilde geen slice openen om de band van deze radio te tonen';
	@override String get spectrumFlexSliceDisconnected => 'Een van de slices op de Flex is niet verbonden';
	@override String get spectrumFlexOwnSlice => 'Deze radio is een van de eigen slices van de Flex, met een eigen scope';
	@override String get spectrumNoDaxChannel => 'Elk DAX IQ-kanaal op deze radio is in gebruik';
	@override String get spectrumNoPanadapter => 'Deze slice heeft geen panadapter op de radio';
	@override String spectrumStreamRefused({required Object code}) => 'De radio weigerde een DAX IQ-stream (fout ${code})';
	@override String get spectrumNoUdp => 'De spectrumgegevens van de radio kunnen dit apparaat niet bereiken';
	@override String get spectrumTciNoIq => 'Er komt geen IQ van de TCI-server. Thetis verzendt het vanaf versie 2.10.3.13.';
	@override String get spectrumK4Unavailable => 'Kan het LAN-spectrum van de K4 niet ontvangen. Nieuwe poging…';
	@override String get spectrumK4RemoteUnavailable => 'Kan het remote spectrum van de K4 niet ontvangen';
	@override String get spectrumScopeRefused => 'De radio weigerde zijn scope-commando\'s';
	@override String get spectrumOutOfRange => 'De scope van de radio staat buiten het bereik dat hij kan tonen';
	@override String get spectrumBandUnsupported => 'De scope van de radio kan op deze band niet worden getoond';
	@override String spectrumCropped({required Object why}) => 'Uitgesneden uit een bredere sweep. ${why}';
	@override String spectrumCroppedCap({required Object max}) => 'Er lopen al ${max} smallere sweeps van deze radio';
	@override String get spectrumNoSweepToSpare => 'De radio heeft geen andere sweep over';
	@override String get spectrumSweepFailed => 'Deze smallere sweep werkt niet meer';
	@override String get civScopeAdjust => 'Pas bandscope automatisch aan';
	@override String get civScopeAdjustApp => 'Laat deze app de bandscope aanpassen';
	@override String get civScopeAdjustRadio => 'Gebruik de bandscope-instellingen van de radio zoals ze zijn';
	@override String get spectrumSdrNoRadio => 'Wachten op de frequentie van de gekoppelde radio…';
	@override String get spectrumSdrNotConnected => 'De SDR is niet verbonden';
	@override String get spectrumSdrNoIf => 'Stel de IF-frequentie van de radio in bij de instellingen van deze SDR';
	@override String get spectrumSdrUnreachable => 'De SDR kan niet afstemmen op waar de radio staat, of een ander programma heeft hem elders afgestemd';
	@override String get spectrumSdrServerClosed => 'De verbinding met de SDR-server is verbroken. Mogelijk is hij bezet, is er geen ontvanger aangesloten of is hij buiten bereik';
	@override String get sdrTuning => 'Antenne-ingang';
	@override String get sdrTuningDescription => 'Waar het signaal van de ontvanger vandaan komt. Op een eigen antenne stemt hij zichzelf af om de radio te volgen; op de IF-uitgang van de radio blijft hij op de IF staan.';
	@override String get sdrTuningIndependent => 'Eigen antenne';
	@override String get sdrTuningIfTap => 'De IF-uitgang van de radio';
	@override String get sdrIfHz => 'IF-frequentie (Hz)';
	@override String get sdrIfHzDescription => 'Alleen voor een IF-uitgang: de frequentie waarop de afstemming van de radio op zijn IF ligt, zoals 68330000 op een FT-817.';
	@override String get sdrIfInverted => 'IF is geïnverteerd';
	@override String get sdrGainDb => 'Versterking (dB)';
	@override String get sdrGainDbDescription => 'Laat leeg voor de automatische versterking van de ontvanger.';
	@override String get sdrOffsetHz => 'Frequentieverschuiving (Hz)';
	@override String get sdrOffsetHzDescription => 'Wordt opgeteld bij elke frequentie die naar de ontvanger gaat, voor een upconverter: 125000000 voor een Ham It Up.';
	@override String get sdrPpm => 'Frequentiecorrectie (ppm)';
	@override String get rtlDirectSampling => 'Direct sampling';
	@override String get rtlDirectSamplingDescription => 'Voor HF op een RTL-SDR V3 zonder upconverter. Een RTL-SDR V4 haalt HF ook zonder.';
	@override String get rtlDirectSamplingOff => 'Uit';
	@override String get rtlDirectSamplingI => 'I-tak';
	@override String get rtlDirectSamplingQ => 'Q-tak';
	@override String get rtlTcpNotAServer => 'Dit is geen rtl_tcp-server';
	@override String get rtlTcpNotes => 'Dit verbindt met een **rtl_tcp-server die je zelf draait** op de computer waar de dongle in zit.\n\n- **Start hem** met `rtl_tcp -a 0.0.0.0` zodat andere computers hem kunnen bereiken; op dezelfde computer volstaat `rtl_tcp` alleen.\n- **Poort** is 1234, tenzij je hem met `-p` hebt gestart.\n- **Eén programma tegelijk:** rtl_tcp bedient één client. De app verbindt alleen zolang er een spectrumweergave in beeld is, en verbreekt de verbinding een paar seconden nadat die is gesloten.\n- **Op Android** draait de app *SDR driver* dezelfde server op de telefoon.';
	@override String get rspTcpNotes => 'Dit verbindt met een **rsp_tcp-server die je zelf draait** op de computer waar de RSP in zit, met daarop de API van SDRplay geïnstalleerd.\n\n- **Start hem** met `rsp_tcp -a 0.0.0.0`.\n- **Poort** is 1234, tenzij je hem met `-p` hebt gestart.\n- **Eén programma tegelijk:** de server bedient één client. De app verbindt alleen zolang er een spectrumweergave in beeld is.';
	@override String get spyServerNoDevice => 'Er is geen ontvanger aangesloten op de SpyServer';
	@override String get spyServerNotAServer => 'Dit is geen SpyServer, of geen versie waarmee deze app kan communiceren';
	@override String get spyServerGarbled => 'De stream van de SpyServer kon niet worden gelezen';
	@override String get spyServerNoSpectrum => 'De SpyServer verzendt geen spectrum';
	@override String get spyServerGain => 'Versterkingsstap';
	@override String get spyServerGainDescription => 'Van 0 tot de hoogste stap van de ontvanger. Laat leeg om de eigen versterking van de server te behouden. Alleen het eerste programma dat met de server verbonden is, kan die wijzigen.';
	@override String get sdrUsbSerial => 'Serienummer';
	@override String get sdrUsbSerialDescription => 'Welke ontvanger, als er meer dan één is aangesloten. Laat leeg om de eerst gevonden ontvanger te gebruiken.';
	@override String get sdrUsbGain => 'Versterkingsstap';
	@override String get sdrUsbGainDescription => 'Van 0 tot 21. Laat leeg voor de automatische versterking van de ontvanger.';
	@override String sdrUsbOpenFailed({required Object why}) => 'De ontvanger kon niet worden geopend: ${why}';
	@override String get sdrUsbUnavailable => 'Deze build van de app kan geen ontvangers via USB gebruiken';
	@override String get sdrUsbSdrplayMissing => 'De API van SDRplay is niet geïnstalleerd. Installeer de software van SDRplay voor deze computer en probeer het opnieuw';
	@override String get sdrUsbSdrplayOnMac => 'Op een Mac verbindt een SDRplay-ontvanger via rsp_tcp: voeg hem toe als SDRplay op het netwerk';
	@override String get sdrUsbLost => 'De ontvanger is gestopt. Is hij nog aangesloten?';
	@override String get sdrUsbNotes => 'Dit opent de ontvanger via de USB van deze computer, zonder dat er andere software hoeft te draaien.\n\n- **Er kan maar één programma tegelijk gebruik van maken.** Sluit eerst SDR#, SDR++ of SpyServer.\n- **Op Windows** heeft de ontvanger, als hij niet wordt gevonden, de WinUSB-driver nodig: installeer die met Zadig, of met het driverinstallatieprogramma dat bij SDR# zit.\n- **Op Linux** heeft de ontvanger een udev-regel nodig om zonder root te kunnen worden geopend, bijvoorbeeld in `/etc/udev/rules.d/52-airspy.rules`:\n  `SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"` voor een Airspy R2 of Mini, en `ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"` voor een Airspy HF+. Koppel hem daarna los en sluit hem opnieuw aan.';
	@override String get sdrUsbSdrplayNotes => 'Dit opent een SDRplay-ontvanger via **de API van SDRplay**, die bij de eigen software van SDRplay voor Windows en Linux zit: installeer die eerst.\n\n- **Er kan maar één programma tegelijk gebruik van maken.** Sluit eerst SDRuno, SDRconnect of SDR++.\n- **Op een Mac** verbind je de ontvanger in plaats daarvan via `rsp_tcp`, en voeg je hem toe als SDRplay op het netwerk.\n- Een RSPduo wordt gebruikt als één ontvanger, op zijn eerste tuner.';
	@override String get spyServerNotes => 'Dit verbindt met **SpyServer van Airspy**, dat draait op de computer waar de ontvanger op is aangesloten, of met een openbare server.\n\n- **Poort** is 5555, tenzij de `spyserver.config` van de server iets anders zegt.\n- **De server berekent het spectrum** en verzendt een paar tientallen kilobytes per seconde, dus het werkt ook via internet.\n- **Alleen het eerste verbonden programma kan de ontvanger anders afstemmen.** Zolang er een ander verbonden is, toont de weergave alleen waar de ontvanger al op is afgestemd.\n- **Als hij verbindt en meteen wegvalt,** is de server vol of is er geen ontvanger aangesloten.';
	@override String get n3fjpNoRig => 'N3FJP heeft geen radio-interface ingesteld, dus dit volgt wat er in N3FJP wordt ingetypt, niet een radio';
	@override String get winkeyerKeyPort => 'Sleuteluitgang';
	@override String get winkeyerKeyPortDescription => 'Op welke van de twee uitgangen van de keyer je radio is aangesloten.';
	@override String winkeyerKeyPortLabel({required Object n}) => 'Poort ${n}';
	@override String get winkeyerPtt => 'Gebruik de PTT van de keyer';
	@override String get winkeyerPttDescription => 'Schakel de PTT-lijn op dezelfde aansluiting, voor een eindtrap of een radio die dat nodig heeft. Laat dit uit voor een radio die via zijn sleutelingang wordt geschakeld.';
	@override String get winkeyerNoAnswer => 'Er reageerde geen WinKeyer op deze poort';
	@override String get winkeyerStoppedAnswering => 'De WinKeyer reageerde niet meer tijdens het verzenden; het bericht is afgebroken';
	@override String get icomControlPort => 'Besturingspoort (UDP)';
	@override String get icomControlPortDescription => 'De Control Port (UDP) van de radio — 50001, tenzij gewijzigd in de netwerkinstellingen van de radio of doorgestuurd naar een andere poort.';
	@override String get icomSerialPort => 'Seriële poort (UDP)';
	@override String get icomSerialPortDescription => 'De Serial Port (UDP) van de radio — 50002, tenzij gewijzigd in de netwerkinstellingen van de radio of doorgestuurd naar een andere poort.';
	@override String get icomPortsDiffer => 'De besturingspoort en de seriële poort moeten verschillen';
	@override String get radioUser => 'Gebruikersnaam radio';
	@override String get radioPass => 'Wachtwoord radio';
	@override String get radioLoginDescription => 'De login onder Network → Remote van de radio, niet je wifi-wachtwoord.';
	@override String get radioUserRequired => 'De gebruikersnaam voor bediening op afstand van de radio is verplicht';
	@override String get connectFailedBridgeClosed => 'De bridge verbrak meteen de verbinding. Mogelijk houdt een ander programma bij het station de poort van de radio bezet: een logprogramma, WSJT-X of rigctld.';
	@override String connectFailedBridgeSaid({required Object said}) => 'De bridge verbrak meteen de verbinding, met de melding “${said}”.';
	@override String get connectFailedBusy => 'Apparaat is in gebruik';
	@override String get connectFailedDenied => 'Toegang geweigerd';
	@override String get connectFailedDevice => 'Apparaat niet gevonden';
	@override String get connectFailedUnsupported => 'Geen driver herkent de chip van deze USB-adapter. Als je weet welke chip het is, kies die dan onder USB-chipdriver in Geavanceerde instellingen.';
	@override String get connectFailedLines => 'RTS/DTR konden niet worden vastgehouden zoals ingesteld, dus is de poort gesloten. Mogelijk heeft een ander programma hardware-handshaking aan laten staan — koppel de kabel los en sluit hem weer aan.';
	@override String get connectFailedNetwork => 'Kan de radio niet vinden op het netwerk. Controleer het adres en of hij aan staat en bereikbaar is.';
	@override String connectFailedListenPort({required Object port}) => 'Poort ${port} op dit apparaat is al in gebruik. Sluit wat er verder op luistert, of wijzig de poort.';
	@override String connectFailedListen({required Object port}) => 'Kon niet luisteren op poort ${port}. Kies een poort van 1024 tot 65535.';
	@override String connectFailedListenDetail({required Object port, required Object detail}) => 'Kon niet luisteren op poort ${port}: ${detail}';
	@override String get gpsdNoDevice => 'gpsd heeft geen GPS-ontvanger';
	@override String gpsdSaid({required Object message}) => 'gpsd weigerde: ${message}';
	@override String get gpsWaiting => 'Wachten op NMEA-gegevens';
	@override String connectFailedReplyPort({required Object port}) => 'Poort ${port} op dit apparaat is al in gebruik, en daar komen de antwoorden aan. Sluit wat er verder op luistert — ook een andere PstRotator-node — of wijzig de poort.';
	@override String get connectFailedTimeout => 'De radio reageerde niet op tijd. Controleer of hij aan staat en bereikbaar is.';
	@override late final _Translations$settings$station$models$nl models = _Translations$settings$station$models$nl._(_root);
	@override late final _Translations$settings$station$transports$nl transports = _Translations$settings$station$transports$nl._(_root);
	@override String get troubleshootingTitle => 'Als de radio verbindt maar geen frequentie toont';
	@override String get ft891Troubleshooting => 'De radio ontvangt commando\'s maar reageert niet. Bijna altijd een van de volgende:\n\n- **CAT RTS uit op de radio, of RTS hoog houden aan.** Met **CAT RTS** aan (FT-891-menu **05-08**) blijft de radio stil zolang RTS laag is — hij antwoordt misschien één keer als de poort opengaat, en daarna niets meer. Kies je de eigen USB-poort van de radio, dan gaat **RTS hoog houden** onder Geavanceerde instellingen aan. Op een Digirig, SignaLink of de meeste zelfgebouwde kabels is RTS de PTT, en als je hem hoog houdt, gaat je zender zenden: zet dan liever CAT RTS uit op de radio.\n- **Snelheid moet overeenkomen** met de CAT RATE van de radio (menu **05-06**). Bij een verschil stuurt de radio rommel of niets terug, en nooit een foutmelding.\n- **Een andere app houdt mogelijk de poort bezet**: WSJT-X, fldigi en rigctld houden hem allemaal open.';
	@override String get yaesuBinaryTroubleshootingTitle => 'Als de radio verbindt maar geen frequentie toont';
	@override String get yaesuBinaryTroubleshooting => 'Deze radio spreekt het oudere CAT-protocol van Yaesu met vijf bytes, en reageert helemaal niet als er iets niet klopt. Bijna altijd een van de volgende:\n\n- **De kabel moet niveaus omzetten.** De CAT-aansluiting achterop is geen RS-232 en geen USB; er is een CT-62 of gelijkwaardige adapter nodig. Een gewone audio- of datakabel werkt niet voor CAT.\n- **Snelheid moet overeenkomen** met het CAT RATE-menu van de radio (**#14** op een FT-817, **#19** op een FT-857 of FT-897). Bij een verschil stuurt de radio niets terug, en nooit een foutmelding.\n- **Laat nooit iets RTS of DTR hoog zetten op deze poort.** Op de meeste kabels voor deze radio\'s schakelen die lijnen de PTT en de seinsleutel. Een oudere interface die uit DTR wordt gevoed is de uitzondering: zet daarvoor **DTR hoog houden** aan onder Geavanceerde instellingen.\n- **Een andere app houdt mogelijk de poort bezet**: WSJT-X, fldigi en rigctld houden hem allemaal open.\n\nDeze driver is geschreven op basis van de gepubliceerde CAT-tabel van Yaesu en is nog niet met een van deze radio\'s getest. Als hij half werkt, is dat het melden waard.';
	@override String get tenTecTroubleshootingTitle => 'Als de radio verbindt maar geen frequentie toont';
	@override String get tenTecEagleTroubleshooting => '- **De USB-B-poort achterop is de CAT-verbinding.** De radio verschijnt als een USB-seriële poort; op Windows is de USB-naar-UART-driver van Ten-Tec nodig, die in Apparaatbeheer verschijnt als "USB to UART (COMx)".\n- **Een andere app houdt mogelijk de poort bezet**: WSJT-X, fldigi en rigctld houden hem allemaal open, en de firmware-updater van Ten-Tec ook.\n- **Stel je de filterbreedte vanuit de app in, dan werkt de BW-knop daar niet meer voor** totdat de radio uit en weer aan is gezet. Zo werkt de radio nu eenmaal.\n\nDeze driver is geschreven op basis van de programmeursreferentie van Ten-Tec. Als hij half werkt, is dat het melden waard, met de firmwareversie uit het menu van de radio.';
	@override String get tenTecOrionTroubleshooting => '- **Gebruik een rechte DB-9-seriële kabel** naar de SERIAL DATA-poort, geen null-modemkabel.\n- **Deze optie houdt RTS hoog**, omdat de Orion RTS en CTS als handshake gebruikt. Op een interface die de PTT via RTS schakelt, zoals een Digirig, zet je RTS hoog houden onder Geavanceerde instellingen uit, anders gaat de radio zenden zodra de app verbindt.\n- **CW vanuit de app vereist dat de interne keyer van de radio aan staat.** Staat die uit, dan negeert de radio wat de app stuurt.\n- **Een andere app houdt mogelijk de poort bezet**: WSJT-X, fldigi en rigctld houden hem allemaal open.\n\nDeze driver is geschreven op basis van de programmeursreferentie van Ten-Tec en is nog niet met een Orion getest. Als hij half werkt, is dat het melden waard, met de firmwareversie uit het menu van de radio.';
	@override String get tenTecNoCw => 'De firmware van deze radio accepteert geen CW vanuit de app. Ten-Tec heeft dat toegevoegd in Orion-firmware 1.366.';
	@override String get tenTecKeyerOff => 'De interne keyer van de radio staat uit, dus hij negeert CW vanuit de app. Zet de keyer aan in het menu van de radio.';
	@override String get guohetecTroubleshootingTitle => 'Als de radio verbindt maar geen frequentie toont';
	@override String get guohetecTroubleshooting => 'De Q900 heeft twee CAT-protocollen, en deze optie gebruikt het eigen protocol in plaats van de FT-817-imitatie. Kies hier **Guohetec Q900**, geen FT-817 — de imitatie ondersteunt minder commando\'s, en de radio meldt niet welke hij gebruikt.\n\n- **De USB-C-kabel is de CAT-verbinding**, en verbindt ook de geluidskaart. Snelheid maakt daarbij niet uit; de poort negeert wat er is ingesteld.\n- **Laat nooit iets RTS of DTR hoog zetten op deze poort.** Op een seriële kabel schakelen die lijnen de PTT en de seinsleutel.\n- **Een andere app houdt mogelijk de poort bezet**: WSJT-X, fldigi en rigctld houden hem allemaal open.\n- **Een radio van de tweede generatie gedraagt zich anders** dan een van de eerste. Houd Menu lang ingedrukt en kies dan About: HW 2.0 is de tweede generatie.\n\nDeze driver is geschreven op basis van het gepubliceerde protocol van de fabrikant en is nog niet met een van deze radio\'s getest. Als hij half werkt, is dat het melden waard.';
	@override String get thetisTroubleshootingTitle => 'Als de radio geen verbinding maakt, of wel verbindt maar niet volgt';
	@override String get thetisTroubleshooting => 'Dit verbindt met **Thetis**, het programma dat de radio aanstuurt, niet met de radio zelf: een ANAN heeft geen eigen CAT.\n\n- **De CAT-server van Thetis moet draaien.** Vink in Thetis onder Setup → Serial/Network/Midi CAT → Network **Server Running** aan. Dat is niet de TCI-server; dat is iets anders.\n- **Poort** is 13013, tenzij je die daar hebt gewijzigd.\n- **Vanaf een andere computer** moet de server van Thetis op zijn netwerkadres luisteren in plaats van op 127.0.0.1, en moet de firewall de poort doorlaten.\n- **Nominaal vermogen** is wat de radio bij volle uitsturing afgeeft: 100 W op de meeste ANAN\'s, 200 W op de 8000DLE, 10 W op de 10E. De app stelt het vermogen in als percentage daarvan.\n- **CW-berichten gaan via de CWX-keyer van Thetis.** Als er een niet uitgaat, open dan het CWX-venster in Thetis en probeer het opnieuw.\n\nDeze optie is geschreven op basis van de gepubliceerde CAT-referentie van Thetis en is nog niet met een radio getest. Als het half werkt, is dat het melden waard.';
	@override String get tciTroubleshootingTitle => 'Als de radio geen verbinding maakt, of wel verbindt maar niet volgt';
	@override String get thetisTciTroubleshooting => 'Dit verbindt via **TCI** met **Thetis**, het programma dat de radio aanstuurt, niet met de radio zelf: een ANAN heeft geen eigen CAT. De **TCI-server** van Thetis moet draaien; die stel je in onder Setup in Thetis, los van de TCP/IP CAT-server. De bandscope heeft Thetis 2.10.3.13 of nieuwer nodig.';
	@override String get expertSdrTciTroubleshooting => 'Dit verbindt via **TCI** met **ExpertSDR3**, het programma dat de radio aanstuurt. De **TCI-server** van ExpertSDR3 moet in de instellingen zijn ingeschakeld.';
	@override String get tciTroubleshooting => '- **Poort** is 50001, tenzij je die daar hebt gewijzigd. ExpertSDR2 gebruikte 40001.\n- **Vanaf een andere computer** moet de server op zijn netwerkadres luisteren in plaats van op 127.0.0.1, en moet de firewall de poort doorlaten.\n- **Nominaal vermogen** is wat de radio bij volle uitsturing afgeeft. De app stelt het vermogen in als percentage daarvan.\n\nDeze optie is geschreven op basis van de TCI-specificatie en is nog niet met een radio getest. Als het half werkt, is dat het melden waard.';
	@override String get yaesuTroubleshootingTitle => 'Als de radio verbindt maar geen frequentie toont';
	@override String get yaesuTroubleshooting => 'De radio ontvangt commando\'s maar reageert niet. Bijna altijd een van de volgende:\n\n- **CAT RTS moet op OFF staan op de radio.** Staat het aan, dan wacht de radio op een handshakelijn die de app laag houdt. Op een Digirig, SignaLink of de meeste zelfgebouwde kabels is diezelfde lijn de PTT, dus die hoog zetten zou je zender laten zenden. Op de eigen USB-poort van de radio is **RTS hoog houden** onder Geavanceerde instellingen het alternatief. Waar die instelling zit, verschilt per model (menu **05-08** op een FT-891).\n- **Snelheid moet overeenkomen** met het CAT RATE-menu van de radio. Bij een verschil stuurt de radio onzin of niets terug, en nooit een foutmelding.\n- **Een andere app houdt mogelijk de poort bezet**: WSJT-X, fldigi en rigctld houden hem allemaal open.\n- **Modes volgen de tabel van de FT-891.** De meeste Yaesu-modellen komen daarmee overeen, maar een radio die zijn modes anders nummert, toont en zet voor die modes de verkeerde. De frequentie blijft correct.';
	@override String get ftdx3000Troubleshooting => '**Menu 037 CAT SELECT moet op USB staan** voor CAT via de USB-poort van de radio; op RS232C zit CAT op de aansluiting achterop.\n\nDeze optie is geschreven op basis van gepubliceerde CAT-documentatie en is nog niet met een FTDX3000 getest. Als hij half werkt, is dat het melden waard.';
	@override String get yaesuRs232Troubleshooting => 'De radio ontvangt commando\'s maar reageert niet. Bijna altijd een van de volgende:\n\n- **De CAT-aansluiting is RS-232.** Je hebt een USB-naar-serieel-adapter en een rechte DB-9-kabel nodig — een null-modemkabel verwisselt de lijnen, en dan ontvangt de radio helemaal niets.\n- **CAT RTS moet op OFF staan op de radio.** Staat het aan, dan wacht de radio op een handshakelijn die de app laag houdt, tenzij **RTS hoog houden** aan staat onder Geavanceerde instellingen.\n- **Snelheid moet overeenkomen** met het CAT RATE-menu van de radio. Bij een verschil stuurt de radio onzin of niets terug, en nooit een foutmelding.\n- **Een andere app houdt mogelijk de poort bezet**: WSJT-X, fldigi en rigctld houden hem allemaal open.\n\nDeze optie is geschreven op basis van gepubliceerde CAT-documentatie en is nog niet met een van deze radio\'s getest. Als hij half werkt, is dat het melden waard.';
	@override String get yaesuUsbTroubleshooting => 'De radio ontvangt commando\'s maar reageert niet. Bijna altijd een van de volgende:\n\n- **Gebruik de eerste van de twee USB-poorten van de radio.** CAT zit normaal op de eerste (de **Enhanced** COM-poort op Windows); de tweede (**Standard**) is voor PTT en sleutelen. De keuzelijst wijst de eerste aan als hij de twee kan onderscheiden.\n- **CAT RTS uit op de radio, of RTS hoog houden aan.** Staat het **CAT RTS**-menu van de radio aan, dan blijft hij stil zolang RTS laag is — hij antwoordt misschien één keer als de poort opengaat, en daarna niets meer. Kies je de eigen USB-poort van de radio, dan gaat **RTS hoog houden** onder Geavanceerde instellingen aan. Op een Digirig, SignaLink of de meeste zelfgebouwde kabels is RTS de PTT, en RTS hoog houden laat je zender zenden: zet dan liever CAT RTS uit op de radio.\n- **Snelheid moet overeenkomen** met het CAT RATE-menu van de radio. Bij een verschil stuurt de radio onzin of niets terug, en nooit een foutmelding.\n- **Een andere app houdt mogelijk de poort bezet**: WSJT-X, fldigi en rigctld houden hem allemaal open.';
	@override String get k4SerialNotes => 'Sluit de USB-B-aansluiting (PC) achterop de K4 aan. USB-PC1 en USB-PC2 werken allebei voor CAT; kies een ongebruikte poort en stel de bijbehorende instelling Serial USB-PCn: Baud Rate op de radio gelijk in. Deze app vult 38400 vooraf in; wijzig dat zo nodig. Een ander programma moet de andere poort of Ethernet gebruiken.\n\nDeze verbinding bestuurt de radio en zijn keyers; ze stuurt geen audio naar deze app.';
	@override String get k4TcpNotes => 'Sluit de Ethernet-aansluiting van de K4 aan op je lokale netwerk. Voer de hostnaam of het IP-adres in en CAT-poort 9200. Deze app gebruikt dezelfde host op de vaste poort 9201 wanneer een panadapter of waterval zichtbaar is; de CAT-poort wijzigen verandert de spectrumpoort niet.\n\nHet spectrum toont de hoofdontvanger. De zoom, de referentie-instelling en de snelheid ervan beïnvloeden alleen de weergave in deze app. Audiostreaming wordt niet ondersteund.';
	@override String get k4PowerTimeout => 'Het K4-vermogen is niet gewijzigd omdat de radio zijn uitgangsbereik niet bevestigde. Probeer het opnieuw.';
	@override String get k4RemoteNotes => 'Schakel toegang op afstand in op je K4 en voer het netwerkwachtwoord in. Main en Sub delen één versleutelde verbinding voor radiobesturing en spectrum. De standaardpoort is 9204; voer je doorgestuurde poort in als je op afstand verbindt.\n\nAudio afspelen en microfoonstreaming worden niet ondersteund.';
	@override String get k4ReceiverMain => 'Main';
	@override String get k4ReceiverSub => 'Sub';
	@override String get k4SubReceiverOff => 'De subontvanger van de K4 staat uit';
	@override String get k4RemotePasswordRequired => 'Voer het netwerkwachtwoord van de K4 in om beveiligd te verbinden.';
	@override String get k4RemoteHandshakeFailed => 'De K4 kon geen beveiligde verbinding opzetten. Controleer het netwerkwachtwoord en de instellingen voor toegang op afstand.';
	@override String get k4RemoteUnreachable => 'De beveiligde verbinding van de K4 was niet bereikbaar. Controleer het adres, de poort en de instellingen voor toegang op afstand.';
	@override String get k4PowerRange => 'Het K4-vermogen moet 0,1–110 W zijn, of 0,0001–0,01 W als de milliwatt-uitgang voor transverters actief is.';
	@override String get k3CwVoxOff => 'VOX staat uit voor CW, dus de radio geeft alleen de mithoortoon. Druk op VOX op de radio om uit te zenden.';
	@override String get elecraftTroubleshootingTitle => 'Als de radio verbindt maar geen frequentie toont';
	@override String get elecraftTroubleshooting => 'Elecraft-rigs spreken Kenwood-CAT, en zowel een KX2 als een KX3 is zo gebruikt — VFO in beide richtingen, modewissel en CW-zero-beat werken allemaal.\n\nAls de radio niet reageert, is het bijna altijd een van de volgende:\n\n- **Snelheid moet overeenkomen** met de snelheid onder **RS232** in het menu van de radio. Ze worden geleverd met 38400. Bij een verschil stuurt de radio onzin of niets terug, en nooit een foutmelding.\n- **Een andere app houdt mogelijk de poort bezet**: WSJT-X, fldigi en rigctld houden hem allemaal open.\n\n**Als de frequentie klopt maar de mode niet**, laat het ons weten. De KX2- en KX3-opties lezen de mode uit een positie in het statusantwoord van de radio die we hebben vastgesteld aan de hand van de rigs die we kennen, en firmware die hem ergens anders zet, merken we alleen via een melding.\n\nVan de K3 is nog niets gemeld, goed of fout, dus laat weten wat er gebeurt als je er een gebruikt. Een K4 heeft een eigen optie.';
	@override String get lab599TroubleshootingTitle => 'Als de radio verbindt maar geen frequentie toont';
	@override String get lab599Troubleshooting => 'De TX-500-reeks spreekt Kenwood-CAT. Frequentie en mode zijn getest via een LiNK500MP; vermogen en meters zijn geschreven op basis van de CAT-referentie van Lab599, dus meld wat er gebeurt, of het nu werkt of niet.\n\n- **Snelheid moet overeenkomen** met de CAT-instelling van de radio, 9600 tenzij je die hebt gewijzigd. Bij een verschil stuurt de radio onzin of niets terug, en nooit een foutmelding.\n- **Kies het CAT-protocol op de radio.** TS-2000 dekt frequentie, mode en vermogen. Met LAB599 kan de app de radio ook naar DIG schakelen, zien dat hij in DIG zendt, en de voedingsspanning uitlezen.\n- **Via een LiNK500MP** houd je de VFO-knop ongeveer drie seconden ingedrukt om de CAT-besturing aan de interface over te dragen.\n- **Zet de LiNK500MP in de juiste modus voor de verbinding**: Mode 3 voor Bluetooth, Mode 4 voor Bluetooth LE. In elke andere modus vindt een Bluetooth LE-scan hem niet.\n- **Via Bluetooth** koppelt de LiNK500MP als twee seriële poorten, waarvan er maar één CAT draagt. Blijft de radio stil, kies dan de andere.';
	@override String get lab599TroubleshootingIos => 'De TX-500-reeks spreekt Kenwood-CAT. Frequentie en mode zijn getest via een LiNK500MP; vermogen en meters zijn geschreven op basis van de CAT-referentie van Lab599, dus meld wat er gebeurt, of het nu werkt of niet.\n\n- **Zet de LiNK500MP in Mode 4**, zijn Bluetooth LE-modus, voordat je ernaar scant. In elke andere modus kan een iPhone of iPad hem niet vinden.\n- **Draag de CAT-besturing over aan de LiNK500MP**: houd de VFO-knop van de radio ongeveer drie seconden ingedrukt.\n- **Kies het CAT-protocol op de radio.** TS-2000 dekt frequentie, mode en vermogen. Met LAB599 kan de app de radio ook naar DIG schakelen, zien dat hij in DIG zendt, en de voedingsspanning uitlezen.';
	@override String get rgoTroubleshootingTitle => 'Als de radio verbindt maar geen frequentie toont';
	@override String get rgoTroubleshooting => 'De RGO ONE spreekt Kenwood-CAT via zijn USB-poort, vanaf firmware 1.11 (menu 37 toont de jouwe). Frequentie, mode, zenden, vermogen, de S-meter en CW-sleutelen zijn allemaal op de radio getest.\n\n- **Gebruik de USB-poort.** Die verschijnt als seriële poort en antwoordt op elke snelheid: menu 22 stelt alleen de snelheid van de TTL-CAT-poort achterop in.\n- **Laat RTS hoog houden en DTR hoog houden uit** (onder Geavanceerde instellingen). Met menu 32 en 33 aan sleutelt de radio CW via DTR en zendt hij op RTS.\n- **Een andere app houdt mogelijk de poort bezet**: WSJT-X, fldigi en rigctld houden hem allemaal open.';
	@override String get kenwoodTroubleshootingTitle => 'Als de radio verbindt maar geen frequentie toont';
	@override String get kenwoodTroubleshooting => 'Deze driver is getest met de TS-590SG en TS-480 van Kenwood, de QMX en QCX-mini van QRP Labs, en de KX2 en KX3 van Elecraft. De rest van de reeks is geschreven op basis van gepubliceerde CAT-referenties, dus meld wat er gebeurt, of het nu werkt of niet.\n\nAls de radio niet reageert, is het bijna altijd een van de volgende:\n\n- **Snelheid moet overeenkomen** met het CAT-menu van de radio. Bij een verschil stuurt de radio onzin of niets terug, en nooit een foutmelding.\n- **Een andere app houdt mogelijk de poort bezet**: WSJT-X, fldigi en rigctld houden hem allemaal open.\n- **Sommige rigs moeten CAT in het menu ingeschakeld hebben** voordat ze überhaupt reageren.\n- **Kenwood-radio\'s wachten op RTS**: hun CAT-poort gebruikt het als handshake, dus RTS hoog houden (onder Geavanceerde instellingen) moet aan staan. Een verbinding die is ingesteld voordat dit standaard aan stond, kan het uit hebben staan. Op een Digirig of een andere kabel die de PTT via RTS schakelt, zet je het uit, anders gaat de radio zenden.\n\n**Diverse SDR-front-ends spreken hetzelfde protocol**, dus het is de moeite waard deze optie ook daarvoor te proberen; Elecraft-rigs staan apart, onder Elecraft. Als de frequentie klopt maar de mode fout is of ontbreekt: dat is het enige deel dat binnen de reeks verschilt — de app leidt het af uit de radio en vraagt het anders direct op, dus de mode kan gewoon wat achterlopen.';
	@override String get statusConnected => 'Verbonden';
	@override String get statusLost => 'Verbinding verbroken';
	@override String get notConfigured => 'Niet geconfigureerd';
	@override String get currentConfiguration => 'Huidige configuratie';
	@override String so2rRadioName({required Object radio, required Object name}) => '${radio}: ${name}';
	@override String get so2rQueueMessages => 'Berichten in de wachtrij in plaats van onderbreken';
	@override String get so2rQueueMessagesDescription => 'Met twee radio\'s wacht een bericht voor de ene radio terwijl de andere aan het zenden is, in plaats van die te onderbreken.';
	@override String get so2rSwitch => 'SO2R-schakelaar';
	@override String so2rSwitchBuiltIn({required Object radio}) => 'Ingebouwd in ${radio}';
	@override String get so2rSwitchComputer => 'Deze computer';
	@override String get so2rSwitchSettings => 'Instellingen SO2R-schakelaar';
	@override String get so2rStereo => 'Stereo: Radio A links, Radio B rechts';
	@override String get so2rListenWhileTransmitting => 'Luister naar de andere radio tijdens het zenden';
	@override String get noRadioBSelected => 'Geen Radio B geselecteerd';
	@override String get radioMode => 'Radiomode';
	@override String get keyerNotSupported => 'Niet ondersteund door de huidige radio';
	@override String get catControlPreferences => 'Voorkeuren CAT-besturing';
	@override String get chooseTransceiver => 'Kies transceiver';
	@override String get configurationSection => 'Meer details';
	@override String get noTransceiverSelected => 'Geen transceiver geselecteerd';
	@override String makeMainVfo({required Object name}) => 'Gebruik ${name} voor de hoofd-VFO';
	@override String sectionTransceivers({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		zero: 'Geen transceivers',
		one: '${count} transceiver',
		other: '${count} transceivers',
	);
	@override String sectionAntennas({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} antenne',
		other: '${count} antennes',
	);
	@override String sectionOtherEquipment({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} ander apparaat',
		other: '${count} andere apparaten',
	);
	@override String get equipmentInventory => 'Apparatuuroverzicht';
	@override String get equipmentInUse => 'Radiobediening';
	@override String get noTransceiver => 'Geen';
	@override String get peerRadioNotAvailable => 'Niet beschikbaar';
	@override String peerRadioOnDevice({required Object device}) => 'Op ${device}';
	@override String peerRadioElsewhereTitle({required Object radio}) => '${radio} zit op een ander apparaat';
	@override String peerRadioElsewhereMessage({required Object device}) => 'Deze radio is verbonden met ${device}. De verbinding en instellingen worden op dat apparaat geconfigureerd.';
	@override String get antennaInUse => 'Antenne in gebruik';
	@override String get loggedKey => 'Seinsleutel in gebruik';
	@override String get chooseLocationSource => 'Kies waar de locatie vandaan komt';
	@override String locationFromThis({required Object name}) => 'Neem de locatie over van ${name}';
	@override late final _Translations$settings$station$systemLocation$nl systemLocation = _Translations$settings$station$systemLocation$nl._(_root);
	@override String get scopeInUse => 'Spectrum van';
	@override String get scopeRadiosOwn => 'De eigen scope van de radio';
	@override String get split => 'Split';
	@override String get splitSwap => 'Wissel A/B';
	@override String get splitCopy => 'Kopieer A naar B';
	@override String get splitMode => 'Modus';
	@override String get splitNormal => 'Normaal';
	@override String get splitNormalDetail => 'Normaal (RX op A, TX en afstemmen op B)';
	@override String get splitRunning => 'Run';
	@override String get splitRunningDetail => 'Run (RX en afstemmen op A, TX op B)';
	@override String get secondReceiver => 'Tweede ontvanger';
	@override String get secondReceiverFollows => 'Tweede ontvanger volgt';
	@override String get secondReceiverFollowsNothing => 'Niets, eigen afstemming';
	@override String get secondReceiverFollowsReceive => 'De ontvangstfrequentie';
	@override String get secondReceiverFollowsTransmit => 'De zendfrequentie';
	@override String get keyInUse => 'CW-sleutelen';
	@override String get phoneKeying => 'Spraakkeyer';
	@override String get phoneKeyingNone => 'Geen';
	@override String phoneKeyingRadio({required Object radio}) => 'Geheugens in ${radio}';
	@override String get phoneKeyingComputer => 'Audio op deze computer';
	@override String get phoneKeyingComputerWords => 'Audio en woorden op deze computer';
	@override String get phoneKeyingOff => 'Spraakkeyer staat uit';
	@override String get computerVoiceSettings => 'Computeraudio';
	@override String get cwKeyingOptions => 'Opties CW-sleutelen';
	@override String get noneSelected => 'Geen';
	@override String get moreSettings => 'Meer instellingen';
	@override String get icomCivTroubleshootingTitle => 'Als er twee seriële poorten voor dezelfde radio verschijnen';
	@override String get icomCivTroubleshooting => 'Diverse Icom-radio\'s, waaronder de IC-705, tonen **twee** USB-seriële poorten tegelijk (Icom noemt ze Port A en Port B), allebei standaard ingesteld op CI-V. Verder kunnen deze app en je besturingssysteem ze niet onderscheiden: dezelfde USB-vendor/product-ID verschijnt gewoon twee keer, hier soms gemarkeerd met een achtervoegsel `#2`. **Port A is meestal de juiste** — normaal de eerste die je besturingssysteem of browser toont, en als deze app de twee poorten kan onderscheiden, markeert ze die als voorgesteld. Als er commando\'s uitgaan en de radio nooit reageert, probeer dan de andere poort.';
	@override String get civAddressTroubleshootingTitle => 'Als de radio nooit reageert';
	@override String get civAddressTroubleshooting => '- **Het CI-V-adres moet overeenkomen** met het menu van de radio. Deze optie vult het adres in waarmee het model wordt geleverd, maar juist bij een rig op een gedeelde CI-V-bus wordt dat gewijzigd. Een frame naar het verkeerde adres wordt stil genegeerd, en dat ziet er precies zo uit als een defecte kabel.\n- **Snelheid moet overeenkomen** met de CI-V BAUD RATE van de radio (via USB: CI-V USB Baud Rate). Stel de radio in op hetzelfde getal als hier, **niet Auto**. Op Auto verbinden sommige radio\'s, waaronder de IC-7300, en reageren ze na een minuut of zo niet meer.\n- **Een andere app houdt mogelijk de poort bezet**: WSJT-X, fldigi en rigctld houden hem allemaal open.';
	@override String civAddressFixedSpeedTroubleshooting({required Object speed}) => '- **Het CI-V-adres moet overeenkomen** met het menu van de radio. Deze optie vult het adres in waarmee het model wordt geleverd, maar juist bij een rig op een gedeelde CI-V-bus wordt dat gewijzigd. Een frame naar het verkeerde adres wordt stil genegeerd, en dat ziet er precies zo uit als een defecte kabel.\n${speed}\n- **Een andere app houdt mogelijk de poort bezet**: WSJT-X, fldigi en rigctld houden hem allemaal open.';
	@override String get icomUsbSpeedFollows => '- **Er is geen snelheid in te stellen.** Via USB praat deze radio op de snelheid die de computer gebruikt, en deze optie gebruikt altijd 115200, de snelheid die de scope nodig heeft.';
	@override String get ic7610UsbSpeed => '- **Zet CI-V USB Baud Rate op 115200**, de snelheid die deze optie altijd gebruikt omdat de scope die nodig heeft — **niet Auto**. Een radio op een andere snelheid antwoordt met stilte.';
	@override String get civTransceiveTitle => 'Als de app de radio traag volgt';
	@override String get civTransceive => 'Als de app er enkele seconden over doet om een frequentie- of modewissel op de radio te tonen, zet dan de instelling **CI-V Transceive** van de radio aan (op de meeste huidige modellen onder SET > Connectors > CI-V). Staat die aan, dan meldt de radio elke wijziging op het moment zelf. Staat die uit, dan ziet de app een wijziging pas de volgende keer dat hij ernaar vraagt, om de paar seconden.';
	@override String get ic7300Mk2Note => '\n- De **IC-7300 MK2** wordt geleverd met adres `B6`, niet het hier ingevulde `94` — kies in plaats daarvan de optie IC-7300 MK2.';
	@override String get ic705PortNote => '\n- De **IC-705** toont twee USB-seriële poorten, allebei vernoemd naar de radio. CI-V zit op de **eerste**, die de keuzelijst aanwijst als hij de twee kan onderscheiden.';
	@override String get ic7760PortNote => '\n- De **IC-7760** spreekt CI-V op **Port A** van de twee USB-seriële poorten die hij toont.';
	@override String get x6100PortNote => '\n- De **X6100** spreekt CI-V op zijn **DEV**-poort — de tweede van de twee seriële poorten die hij toont, en de poort die de keuzelijst aanwijst.';
	@override String get rigctldTroubleshootingTitle => 'Als de app geen verbinding kan maken';
	@override String get rigctldTroubleshooting => 'Dit verbindt met een **rigctld-daemon die je zelf draait**, niet direct met de radio — de backend van Hamlib praat met de radio en ondersteunt honderden modellen.\n\n- **De daemon moet al draaien**, bijv. `rigctld -m 1035 -r /dev/ttyUSB0`. Zoek het modelnummer van je radio op met `rigctl -l`.\n- **Vanaf een andere machine** start je hem met `-T 0.0.0.0`: standaard accepteert rigctld alleen verbindingen van de machine waarop hij draait.\n- **Poort** is 4532, tenzij je de daemon met `-t` hebt gestart.\n- Eenmaal verbonden betekent een ontbrekende frequentie meestal dat de daemon zelf de radio niet bereikt. Test dat met `rigctl -m 2 f` op de machine van de daemon.';
	@override String get flrigTroubleshootingTitle => 'Als de app geen verbinding kan maken';
	@override String get flrigTroubleshooting => 'Dit verbindt met een **flrig-programma dat je zelf draait**, niet direct met de radio — flrig praat met de radio en ondersteunt de meeste merken en modellen.\n\n- **flrig moet al draaien**, met de transceiver geconfigureerd en verbonden.\n- **Poort** is 12345, tenzij je dat in de configuratie van flrig hebt gewijzigd (Config → Setup → Server).\n- **Vanaf een andere machine**: zorg dat de server van flrig bereikbaar is. Hij luistert op alle interfaces, maar je firewall is het daar misschien niet mee eens.\n- Eenmaal verbonden betekent een ontbrekende frequentie meestal dat flrig zelf de radio niet bereikt. Controleer of het display van flrig de afstemknop volgt.';
	@override String get hrdTroubleshootingTitle => 'Als de app geen verbinding kan maken';
	@override String get hrdTroubleshooting => 'Dit verbindt met **Rig Control van Ham Radio Deluxe, draaiend op je computer**, niet direct met de radio — HRD praat met de radio.\n\n- **Rig Control moet al draaien** en met de radio verbonden zijn.\n- **De IP-server ervan moet ingeschakeld zijn.** Rig Control praat alleen via die server met andere programma\'s.\n- **Poort** is 7809, tenzij je die in de instellingen van de IP-server hebt gewijzigd.\n- **Vanaf een andere machine**: zorg dat je firewall de verbinding doorlaat.\n\nDeze optie is geschreven op basis van gepubliceerde beschrijvingen van het HRD-protocol en is nog niet met HRD getest. Als hij half werkt, is dat het melden waard.';
	@override String get n3fjpTroubleshootingTitle => 'Als de app geen verbinding kan maken';
	@override String get n3fjpTroubleshooting => 'Dit verbindt met **een N3FJP-logprogramma dat op je computer draait**, niet direct met de radio — N3FJP praat met de radio.\n\n- **De API van het programma moet aan staan**: Settings → Application Program Interface, vink **TCP API Enabled** aan.\n- **Poort** is 1100, tenzij je die daar hebt gewijzigd.\n- **N3FJP moet een radio-interface ingesteld hebben** om de radio te volgen of af te stemmen. Zonder interface meldt het alleen wat in het invoervenster wordt getypt.\n- N3FJP meldt alleen band, mode en frequentie: geen vermogen, geen zendstatus.\n\nDeze optie is geschreven op basis van de gepubliceerde API van N3FJP en is nog niet met N3FJP getest. Als hij half werkt, is dat het melden waard.';
	@override String get commanderTroubleshootingTitle => 'Als de app geen verbinding kan maken';
	@override String get commanderTroubleshooting => 'Dit verbindt met **DXLab Commander, draaiend op je computer**, niet direct met de radio — Commander praat met de radio.\n\n- **Commander moet al draaien** en met de radio verbonden zijn.\n- **De netwerkdienst moet aan staan**: de knop **Net Serv** in het Radio-paneel van het Configuration-venster van Commander.\n- **Poort** is 52002, de derde poort van het blok dat begint bij de **Base Port** van Net Serv (52000, tenzij je die hebt gewijzigd).\n- **Vanaf een andere machine**: zorg dat je firewall de verbinding doorlaat.\n\nDeze optie is geschreven op basis van de gepubliceerde TCP-berichten van Commander en is nog niet met Commander getest. Als hij half werkt, is dat het melden waard.';
	@override String get ic705TroubleshootingTitle => 'Als de radio nooit reageert';
	@override String get ic705Troubleshooting => 'De radio heeft **één enkele** sessie voor bediening op afstand. Als de login wordt genegeerd, gebruikt bijna altijd iets anders die sessie.\n\n- **Sluit elke andere client.** wfview of RS-BA1 verbonden met dezelfde radio houdt die ene sessie bezet, en de login hier wordt zolang gewoon genegeerd.\n- **Controleer de netwerkinstellingen van de radio.** WLAN moet aan staan, de radio moet op hetzelfde netwerk zitten, en de functie voor bediening op afstand (Network) moet ingeschakeld zijn.\n- **De poorten moeten overeenkomen** met de Control Port en Serial Port (UDP) van de radio, of met de poorten die ernaar zijn doorgestuurd. Een verkeerde poort wordt met stilte beantwoord, net als een radio die uit staat.\n- **Zet de WLAN van de radio uit en weer aan** als het vast blijft hangen. Dat ruimt een vastgelopen sessie op de radio betrouwbaar op.\n\nEen **verkeerd wachtwoord wordt expliciet geweigerd**, niet met stilte beantwoord. Als je hier terechtkwam in plaats van bij een melding "geweigerd", is het wachtwoord niet het probleem.';
	@override String get icomLanTroubleshooting => 'De radio heeft **één enkele** sessie voor bediening op afstand. Als de login wordt genegeerd, gebruikt bijna altijd iets anders die sessie.\n\n- **Sluit elke andere client.** wfview, RS-BA1 of de Remote Utility van Icom verbonden met dezelfde radio houdt die ene sessie bezet, en de login hier wordt zolang gewoon genegeerd.\n- **Controleer de netwerkinstellingen van de radio.** De LAN-poort moet op hetzelfde netwerk zijn aangesloten als dit apparaat, **Network Control** moet aan staan, en de gebruikersnaam en het wachtwoord moeten als netwerkgebruiker op de radio zijn ingesteld.\n- **De poorten moeten overeenkomen** met de Control Port en Serial Port (UDP) van de radio, of met de poorten die ernaar zijn doorgestuurd. Een verkeerde poort wordt met stilte beantwoord, net als een radio die uit staat.\n- **Als hij verbindt maar nooit antwoordt**, moet het CI-V-adres hier overeenkomen met het CI-V ADDRESS-menu van de radio. Deze optie vult het adres in waarmee het model wordt geleverd.\n- **Zet de radio uit en weer aan** als het vast blijft hangen.';
	@override String get statusStale => 'Reageert niet';
	@override String get statusDisconnected => 'Niet verbonden';
	@override String get statusConnecting => 'Verbinden…';
	@override String get statusDisconnecting => 'Verbinding verbreken…';
	@override String get statusError => 'Verbinding mislukt';
	@override String get currentRadioSettings => 'Huidige radio-instellingen';
	@override String get antennaBands => 'Banden';
	@override String get antennaType => 'Antennetype';
	@override String get antennaTypeRequired => 'Kies een antennetype';
	@override late final _Translations$settings$station$antennaTypes$nl antennaTypes = _Translations$settings$station$antennaTypes$nl._(_root);
	@override String get keyType => 'Type seinsleutel';
	@override String get keyTypeRequired => 'Kies een type seinsleutel';
	@override late final _Translations$settings$station$keyTypes$nl keyTypes = _Translations$settings$station$keyTypes$nl._(_root);
	@override String get softwareIntermediaries => 'Tussenliggende software';
	@override String get otherBrands => 'Andere merken';
	@override String get otherEquipment => 'Andere apparatuur (antennes, seinsleutels, enz.)';
	@override String get developmentTools => 'Ontwikkelaarstools';
	@override String get newAntenna => 'Nieuwe antenne';
	@override String get newKey => 'Nieuwe seinsleutel';
	@override String get newKeyer => 'WinKeyer (K1EL of compatibel)';
	@override String get newMidiController => 'MIDI-controller';
	@override String get newGpsReceiver => 'GPS-ontvanger (USB, serieel of netwerk)';
	@override String get newGpsd => 'gpsd (GPS-daemon)';
	@override late final _Translations$settings$station$midi$nl midi = _Translations$settings$station$midi$nl._(_root);
	@override String keyViaRadio({required Object radio}) => 'CAT-keyer in ${radio}';
	@override String keyOnDevice({required Object device}) => 'Seinsleutel op ${device}';
	@override String get trackStationInfo => 'Stationsinfo per QSO bijhouden';
	@override String get includeStationInfoInAdif => 'Opnemen in ADIF-exports';
	@override String get whatToTrack => 'Wat bijhouden?';
	@override String get trackFieldRig => 'Transceiver';
	@override String get trackFieldPower => 'Vermogen';
	@override String get watts => 'Watt';
	@override String get trackFieldAntenna => 'Antenne';
	@override String get trackFieldKey => 'CW-seinsleutel';
	@override String get placeholderConnectDelay => 'Verbindingsvertraging (ms)';
	@override String get placeholderConnectDelayDescription => 'Hoe lang de gesimuleerde handshake duurt. Leeg of 0 verbindt meteen.';
	@override String get placeholderDropAfter => 'Verbreken na (seconden)';
	@override String get placeholderDropAfterDescription => 'Verbreekt de verbinding vanzelf, om het opnieuw verbinden te testen. Leeg of 0 verbreekt nooit.';
	@override String get placeholderFailConnect => 'Verbinden altijd laten mislukken';
	@override String get placeholderConnectFailure => 'Deze apparatuur is ingesteld om de verbinding te weigeren';
	@override String get placeholderFreq => 'Frequentie (kHz)';
	@override String get placeholderFreqDescription => 'De frequentie waarop deze radio begint. Daarna meldt hij steeds de frequentie waarop de app hem afstemt.';
	@override String get placeholderMode => 'Mode';
	@override String get placeholderModeDescription => 'De mode waarmee deze radio begint, bijv. USB, CW, FT8.';
	@override String get placeholderPower => 'Vermogen (watt)';
	@override String get placeholderPurpose => 'Gebruik deze radio om in je logboek bij te houden welke rig je gebruikt';
	@override String get placeholderReplyDelay => 'Antwoordvertraging (ms)';
	@override String get placeholderReplyDelayDescription => 'Hoe lang deze radio erover doet om een wijziging terug te melden. Leeg of 0 meldt meteen.';
	@override String get cwKeyerField => 'CAT CW-keyer';
	@override String get cwKeyerFieldDescription => 'Of deze radio via CAT tekst als CW sleutelt. Uit voor een rig die de app niet kent.';
	@override String get voiceMemories => 'Spraakgeheugens';
	@override String get voiceMemoriesDescription => 'Hoeveel spraakgeheugens de radio via CAT afspeelt. 0 voor geen.';
	@override String get voiceMemoriesInvalid => 'Een geheel getal, 0 of meer';
	@override String get provides => 'Biedt';
	@override String get providesScope => 'Bandscope';
	@override String get providesKeyer => 'CW-keyer';
	@override String get providesVoice => 'Spraakkeyer';
	@override String get providesSwitch => 'Antenneschakelaar';
	@override String get providesRotator => 'Rotor';
	@override String get providesAudioMixer => 'Audiomixer';
	@override String get providesSo2rController => 'SO2R-controller';
	@override String get providesAntenna => 'Antenne';
	@override String get providesKey => 'CW-seinsleutel';
	@override String get yaesuMeterCapture => 'Meteruitlezingen vastleggen';
	@override String get yaesuBinaryMeterCaptureDescription => 'Leest tijdens het zenden de vermogensmeter en de hoge-SWR-vlag van de radio uit en schrijft de ruwe waarden naar het log. Bedoeld om de schaal op te bouwen die Yaesu niet publiceert — de waarden worden niet als meters getoond.';
	@override String get kenwoodMeterCaptureDescription => 'Leest tijdens het ontvangen de S-meter van de radio uit en tijdens het zenden de vermogens-, SWR-, COMP- en ALC-meters, en schrijft de ruwe waarden naar het log. Bedoeld om de schalen op te bouwen die Kenwood niet publiceert.';
	@override String get yaesuMeterCaptureDescription => 'Leest tijdens het zenden de PO-, SWR- en ALC-meters van de radio uit en schrijft de ruwe waarden naar het log. Bedoeld om de schaal op te bouwen die Yaesu niet publiceert — de waarden worden niet als meters getoond.';
	@override String get telemetryInterval => 'Interval meteruitlezing (ms)';
	@override String get telemetryIntervalDescription => 'Hoe vaak de meters van de radio tijdens het zenden worden uitgelezen. Laat leeg voor het snelste wat deze verbinding aankan, tot 200 ms.';
	@override String telemetryIntervalInvalid({required Object min, required Object max}) => 'Een geheel aantal milliseconden, ${min} tot ${max}';
	@override String get pollInterval => 'Pollinginterval in rust (ms)';
	@override String pollIntervalDescription({required Object fallback}) => 'Hoe vaak de radio om frequentie en mode wordt gevraagd zolang geen van beide verandert. Laat leeg voor ${fallback} ms.';
	@override String pollIntervalInvalid({required Object min, required Object max}) => 'Een geheel aantal milliseconden, ${min} tot ${max}';
	@override String get ratedPower => 'Nominaal vermogen (W)';
	@override String get ratedPowerDescription => 'Wat deze radio bij volle uitsturing afgeeft. Het SDR-programma stelt het vermogen in als deel daarvan. Laat leeg voor 100 W.';
	@override String ratedPowerInvalid({required Object max}) => 'Een geheel aantal watt, 1 tot ${max}';
	@override String get advancedSettings => 'Geavanceerde instellingen';
	@override String get placeholderSwr => 'SWR-waarde';
	@override String get placeholderSwrDescription => 'Wat deze radio tijdens het zenden op zijn SWR-meter meldt. Boven 1,8 waarschuwt het paneel.';
	@override String get placeholderSwrInvalid => 'Een getal, 1 of meer';
	@override String get keyerNone => 'Geen';
	@override String get cwDialect => 'CW-sleuteldialect';
	@override String get cwDialectDescription => 'Welke vorm van het KY-commando deze radio gebruikt. Geen betekent geen CW-sleutelen via CAT.';
	@override String get cwDialectKenwood => 'Kenwood (KY, aangevuld tot 24)';
	@override String get cwDialectElecraft => 'Elecraft (KY-tekst)';
	@override String get voiceDialect => 'Spraakkeyerdialect';
	@override String get voiceDialectDescription => 'Hoe deze radio zijn spraakgeheugens via CAT afspeelt. Geen betekent geen spraakgeheugens via CAT. Met een dialect en zonder aantal geldt het standaardaantal van het dialect.';
	@override String get voiceDialectPb => 'Kenwood (PB, TS-590-stijl)';
	@override String get voiceDialectK4 => 'Elecraft K4 (PB en DA)';
	@override String get voiceDialectKx => 'Elecraft KX2/KX3 (gesimuleerde knopdrukken)';
	@override String get voiceDialectK3 => 'Elecraft K3/K3S met KDVR3 (gesimuleerde knopdrukken)';
	@override String get placeholderDiagnostic => 'Gesimuleerd';
	@override String get placeholderWholeNumberInvalid => 'Moet een geheel getal zijn, 0 of meer';
	@override String get placeholderFreqInvalid => 'Moet een frequentie in kHz zijn, groter dan nul';
	@override String get placeholderModeInvalid => 'Moet een modenaam zijn, bijv. USB, CW, FT8';
	@override String get simulatedSwitchAntennas => 'Antennes';
	@override String get simulatedSwitchRadios => 'Radiopoorten';
	@override String simulatedSwitchCountInvalid({required Object min, required Object max}) => 'Een geheel getal, ${min} tot ${max}';
	@override String get switchLayout => 'Indeling';
	@override String get switchLayoutDescription => 'Op welke kant van de schakelaar je radio\'s zijn aangesloten.';
	@override String get switchLayoutRequired => 'Kies hoe de schakelaar is bedraad';
	@override String switchCommandRefused({required Object command, required Object code}) => 'De schakelaar weigerde "${command}" (fout ${code})';
	@override String get switchBusyTransmitting => 'Die poort is aan het zenden — antenne niet gewijzigd';
	@override String get switchNoAntenna => 'Geen';
	@override String switchLayoutSides({required Object antennas, required Object radios}) => '${antennas} antennes, ${radios} radio\'s';
	@override String switchLayoutSidesOneRadio({required Object antennas}) => '${antennas} antennes, 1 radio';
	@override String switchLayoutSidesOneAntenna({required Object radios}) => '1 antenne, ${radios} radio\'s';
	@override String get switchCommonPort => 'Gemeenschappelijk';
	@override String get dcnAddress => 'Apparaatadres';
	@override String get dcnAddressDescription => 'Het adres dat met de DIP-schakelaars van de module is ingesteld. Een coaxrelaismodule staat af fabriek op 2.';
	@override String get dcnAddressRequired => 'Moet een apparaatadres van 1 tot 99 zijn';
	@override String switchPortLabel({required Object port}) => 'Poort ${port}';
	@override String get switchPortAutoHint => 'volgt bandgegevens';
	@override String get switchPortTransmittingHint => 'zendt — nu niet te wijzigen';
	@override String get switchCurrentStateHeader => 'Huidige status';
	@override String get switchCurrentStateDescription => 'Op welke antenne elke radiopoort nu staat. Wijzigingen gaan meteen in.';
	@override String get switchWiringHeader => 'Bedrading';
	@override String get switchWiringDescription => 'Geef elke antennepoort de naam die jij ervoor gebruikt, en kies welke van je antennes erop zit.';
	@override String get switchPortNamePlaceholder => 'Jouw naam ervoor';
	@override String get switchPortAntenna => 'Antenne';
	@override String get switchPortInhibitedHint => 'zenden geblokkeerd';
	@override String get rotatorAxes => 'Assen';
	@override String get rotatorAxesDescription => 'Of de rotor alleen in azimut draait, of ook in elevatie (een G-5500 of vergelijkbaar).';
	@override String get rotatorAxesAzimuth => 'Alleen azimut';
	@override String get rotatorAxesAzimuthElevation => 'Azimut en elevatie';
	@override String get rotatorAzimuthOffset => 'Azimutverschuiving';
	@override String get rotatorAzimuthOffsetDescription => 'Graden die worden opgeteld bij wat de controller uitleest, als zijn nulpunt niet het ware noorden is. Draaiopdrachten worden overeenkomstig gecorrigeerd.';
	@override String get rotatorElevationOffset => 'Elevatieverschuiving';
	@override String get rotatorAzimuthMin => 'Laagste azimut';
	@override String get rotatorAzimuthMax => 'Hoogste azimut';
	@override String get rotatorAzimuthMaxDescription => 'In de eigen graden van de controller. Boven 360 voor een rotor met overlap, die dan de kortste draai neemt.';
	@override String get rotatorElevationMin => 'Laagste elevatie';
	@override String get rotatorElevationMax => 'Hoogste elevatie';
	@override String get rotatorElevationMaxDescription => 'In de eigen graden van de controller. Boven 90 voor een rotor die over de kop kan.';
	@override String rotatorDegreesInvalid({required Object min, required Object max}) => 'Hele graden, ${min} tot ${max}';
	@override String get rotatorLimitsInvalid => 'De laagste grens moet onder de hoogste liggen';
	@override String get rotatorPollInterval => 'Pollinginterval (ms)';
	@override String rotatorPollIntervalDescription({required Object fallback}) => 'Hoe vaak de rotor wordt gevraagd waar hij heen wijst. Laat leeg voor ${fallback} ms.';
	@override String get rotatorAxesRequired => 'Kies in welke assen de rotor draait';
	@override String get rotatorRefused => 'De controller weigerde een commando. Controleer of hij in GS-232-modus staat.';
	@override String get buddihexStuck => 'De mast is gestopt met draaien voordat hij de laatst gestuurde richting bereikte. Controleer of er iets in de weg zit en draai hem daarna meer dan 5° van zijn huidige stand om dit op te heffen.';
	@override String get buddihexCompassMissing => 'De controller van de rotor kan zijn kompas niet vinden. Controleer de bedrading van het kompas naar de controllerprint.';
	@override String get buddihexCompassNotReady => 'Het kompas van de rotor is nog niet gereed. Zet de controller uit en weer aan als dit niet verdwijnt.';
	@override String get buddihexCompassCalibration => 'Het kompas van de rotor heeft bij het opstarten van de controller de kalibratiecontrole niet doorstaan. Zet de controller uit en weer aan om het opnieuw te controleren.';
	@override String get buddihexFault => 'De controller van de rotor meldt een fout met zijn kompas.';
	@override String get buddihexTroubleshooting => 'De controller van de BuddiHex-rotor antwoordt via wifi, op UDP-poort 4210:\n\n- **Op zijn eigen wifinetwerk**, het netwerk dat hij aanmaakt totdat hij is ingesteld (met als naam ESP- en zes letters en cijfers), is zijn adres 192.168.4.1. Verbind dit apparaat eerst met dat netwerk.\n- **Op je eigen wifi**, zodra je dat op de webpagina van de controller hebt ingevoerd, gebruik je het adres dat je router hem gaf: in de apparatenlijst van de router heet de controller ESP- met dezelfde zes letters en cijfers.\n- **Kalibreer de richting na elke keer opstarten**: richt de antenne op het ware noorden en druk dan op Calibrate North op de webpagina van de controller. Hij vergeet de kalibratie zodra hij wordt uitgezet, en meldt tot die tijd de magnetische richting van het kompas.\n- **Op een Mac, iPhone of iPad** heeft Ham2K Power Logger toegang tot het lokale netwerk nodig (Instellingen → Privacy en beveiliging → Lokaal netwerk).';
	@override String rotctldRefused({required Object code}) => 'rotctld weigerde het commando (Hamlib-fout ${code}).';
	@override String rotctldReadFailed({required Object code}) => 'rotctld kon niet uitlezen waar de rotor heen wijst (Hamlib-fout ${code}).';
	@override String rotctldPastLimits({required Object code}) => 'rotctld weigerde die richting omdat die buiten de grenzen van de rotor ligt (Hamlib-fout ${code}). Controleer met welke grenzen rotctld is gestart.';
	@override String rotctldTimedOut({required Object code}) => 'rotctld kreeg geen antwoord van de rotor (Hamlib-fout ${code}). Controleer de verbinding van de rotor met de computer waarop rotctld draait.';
	@override String get rotctldUnreadable => 'Er antwoordt iets op deze poort, maar niet zoals rotctld dat doet. Controleer host en poort.';
	@override String get rotctldTroubleshooting => 'Dit verbindt met een **rotctld-daemon die je zelf draait**, niet direct met de rotor — de backend van Hamlib praat met de controller en ondersteunt de meeste controllers.\n\n- **De daemon moet al draaien**, bijv. `rotctld -m 601 -r /dev/ttyUSB0` voor een GS-232A. Zoek het modelnummer van je controller op met `rotctl -l`.\n- **Vanaf een andere machine**: laat poort 4533 door de firewall van die machine. rotctld luistert op elk adres, tenzij hij met `-T` is gestart.\n- **Poort** is 4533, tenzij je de daemon met `-t` hebt gestart.\n- **PstRotator** antwoordt ook, met **Gpredict** gekozen als tracker en Tracking aan.\n- Draaiopdrachten gaan alleen zo ver als de grenzen die rotctld afdwingt, en die meldt hij zelf — stel ze bij het starten in met `-C min_az=…,max_az=…`. De verschuivingen hier zijn voor een controller waarvan het nulpunt niet het ware noorden is.';
	@override String connectionRouted({required Object port, required Object antenna}) => '${port}: ${antenna}';
	@override String connectionDevices({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} apparaat',
		other: '${count} apparaten',
	);
	@override String gpsFix({required Object grid, required Object satellites}) => '${grid} · ${satellites}';
	@override String get gpsSearching => 'Zoeken naar satellieten';
	@override String gpsSearchingWith({required Object satellites}) => 'Zoeken · ${satellites}';
	@override String gpsSatellites({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} satelliet',
		other: '${count} satellieten',
	);
	@override String get everywareUser => 'Gebruiker';
	@override String get everywareUserDescription => 'Alleen als de server om een login vraagt. Laat het anders leeg.';
	@override String get everywarePassword => 'Wachtwoord';
	@override String get everywareNeedsLogin => 'Deze server vraagt om een gebruiker en wachtwoord.';
	@override String get everywareLoginRefused => 'De server weigerde deze gebruiker en dit wachtwoord.';
	@override String get everywareServerOffline => 'Verbind eerst de bijbehorende Everyware-server.';
	@override String get everywareRotorUnreachable => 'De server kan de controller van deze rotor niet bereiken.';
	@override String get everywareDeviceGone => 'De server heeft dit apparaat niet meer.';
	@override String get everywareNoDirectionOpen => 'Elke richting is geblokkeerd door een andere schakelaar.';
	@override String everywarePositionLocked({required Object position}) => '${position} is geblokkeerd door een andere schakelaar.';
	@override String get everywareDevicesHeader => 'Apparaten';
	@override String get everywareDevicesDescription => 'Elk ingeschakeld apparaat wordt een eigen stuk apparatuur, in deze lijst en in elk paneel. Uitschakelen verwijdert het weer.';
	@override String get everywareDevicesDisconnected => 'Verbind om de rotors en schakelaars van deze server te zien.';
	@override String get everywareDevicesLastSeen => 'Niet verbonden: dit is wat de server had bij de laatste verbinding.';
	@override String get everywareKindRotor => 'Rotor';
	@override String get everywareKindSwitch => 'Schakelaar';
	@override String get everywareKindMap => 'Richtingschakelaar';
	@override String get everywareKindBand => 'Bandschakelaar';
	@override String get everywareKindBank => 'Aan/uit-schakelaarbank, nog niet ondersteund';
	@override String get everywareKindStack => 'Stack, nog niet ondersteund';
	@override String get everywareFollowHeader => 'Automatisch schakelen';
	@override String get everywareFollowRadio => 'Volgt';
	@override String get everywareFollowRadioA => 'Radio A';
	@override String get everywareFollowRadioB => 'Radio B (SO2R)';
	@override String get everywareFollowBand => 'Volg de band van de radio';
	@override String get everywareFollowBandDescription => 'Kiest de positie die de frequentie van de hoofdradio dekt, telkens als die verandert. Anderen die het station delen, zien hem ook omschakelen.';
	@override String get everywareFollowBearing => 'Richt op het station dat je werkt';
	@override String get everywareFollowBearingDescription => 'Kiest de richting die het dichtst bij het station in het roepnaamveld ligt, telkens als dat verandert. Anderen die het station delen, zien hem ook omschakelen.';
	@override String get everywareTroubleshooting => 'Dit verbindt met een **GH Everyware-server**, het programma dat de Green Heron-rotors en -schakelaars van een station via het netwerk deelt.\n\n- **Poort** is 17220, tenzij de server op een andere is ingesteld. Van buiten het netwerk van het station moet de router die poort doorsturen naar de computer van de server.\n- **Gebruiker en wachtwoord** alleen als de server gebruikersauthenticatie aan heeft staan. Laat ze anders allebei leeg.\n- **De server neemt een beperkt aantal clients aan**, vier tenzij anders ingesteld. Is hij vol, sluit dan een andere client en verbind opnieuw.\n- Vink na het verbinden onder **Apparaten** de rotors en schakelaars aan die je wilt. Elk wordt een eigen stuk apparatuur, in deze lijst en in elk paneel.\n- **Andere operators kunnen het station delen.** Draai je hier een rotor of schakel je een antenne om, dan verandert dat voor iedereen.';
	@override String get pstRotatorTroubleshooting => 'PstRotator antwoordt pas als het daarvoor is ingesteld, en zegt anders helemaal niets:\n\n- **Zet UDP Control aan** in het Setup-menu van PstRotator.\n- **Zorg dat de poort overeenkomt**: Communication → UDP Control Port, 12000 tenzij gewijzigd. PstRotator antwoordt op de volgende poort (12001), die op dit apparaat vrij moet zijn.\n- **Verbind PstRotator met zijn controller.** Tot dan antwoordt het niets via UDP.\n- **Laat het door de firewall** op de pc waarop PstRotator draait, en op dit apparaat, dat naar de antwoorden luistert.\n- **Op een Mac, iPhone of iPad** heeft Ham2K Power Logger toegang tot het lokale netwerk nodig (Instellingen → Privacy en beveiliging → Lokaal netwerk).';
	@override String rotatorCurrentStateHeader({required Object position}) => 'Huidige status: ${position}';
	@override String get rotatorDisconnected => 'niet verbonden';
	@override String rotatorAzimuthReading({required Object degrees}) => '${degrees}° azimut';
	@override String rotatorAzimuthReadingShort({required Object degrees}) => '${degrees}° az';
	@override String rotatorElevationReading({required Object degrees}) => '${degrees}° elevatie';
	@override String rotatorElevationReadingShort({required Object degrees}) => '${degrees}° el';
	@override String get rotatorNoReading => 'Wachten tot de controller zijn positie meldt…';
	@override String get rotatorNotResponding => 'reageert niet';
	@override String rotatorHeldAtLimit({required Object heading}) => 'Draait naar ${heading}, zover de grenzen van deze rotor het toelaten';
	@override String get rotatorTargetAzimuth => 'Draai naar azimut';
	@override String get rotatorTargetAzimuthShort => 'Draai naar az';
	@override String get rotatorTargetElevation => 'Draai naar elevatie';
	@override String get rotatorTargetElevationShort => 'Draai naar el';
	@override String get rotatorAzimuthInvalid => 'Moet tussen 0 en 360 liggen';
	@override String get rotatorElevationInvalid => 'Moet tussen 0 en 180 liggen';
	@override String get rotatorTurn => 'Draaien';
	@override String get rotatorStop => 'Stoppen';
	@override String get amplifierDisconnected => 'Niet verbonden';
	@override String get amplifierOperate => 'Operate';
	@override String get amplifierStandby => 'Standby';
	@override String amplifierAntenna({required Object port}) => 'Ant ${port}';
	@override String get amplifierLevelLow => 'Laag';
	@override String get amplifierLevelMid => 'Midden';
	@override String get amplifierLevelHigh => 'Hoog';
	@override String amplifierOnAir({required Object watts, required Object swr}) => '${watts} W, SWR ${swr}';
	@override String amplifierTemperature({required Object degrees}) => '${degrees}°';
	@override String get amplifierNoBand => 'geen band';
	@override String amplifierAlarmLine({required Object alarm}) => 'Alarm: ${alarm}';
	@override String amplifierModelLine({required Object model, required Object reading}) => '${model}: ${reading}';
	@override String get amplifierOff => 'Uit, of reageert niet';
	@override String get amplifierWaiting => 'Wachten tot de eindtrap zich meldt…';
	@override String get amplifierHeldOn => 'Deze computer houdt hem aan. Zolang dat duurt, kan zijn eigen aan/uit-schakelaar hem niet uitzetten: gebruik Uitzetten.';
	@override String get amplifierKeyOperate => 'Operate';
	@override String get amplifierKeyStandby => 'Standby';
	@override String get amplifierKeyTune => 'Afstemmen';
	@override String get amplifierKeyAntenna => 'Antenne';
	@override String get amplifierKeyInput => 'Ingang';
	@override String get amplifierKeyLevel => 'Vermogensniveau';
	@override String get amplifierKeyBandDown => 'Band omlaag';
	@override String get amplifierKeyBandUp => 'Band omhoog';
	@override String get amplifierPowerOn => 'Aanzetten';
	@override String get amplifierPowerOff => 'Uitzetten';
	@override String get amplifierPowerUnsupported => 'Deze verbinding kan de eindtrap niet aanzetten. Daarvoor is de DTR-lijn van de eigen poort van de eindtrap nodig, op een computer.';
	@override String get amplifierPowerFailed => 'De poort wilde zijn DTR-lijn niet wijzigen.';
	@override String get amplifierPowerDisconnected => 'Niet verbonden, dus er is niets naar de eindtrap verzonden.';
	@override late final _Translations$settings$station$amplifierWarnings$nl amplifierWarnings = _Translations$settings$station$amplifierWarnings$nl._(_root);
	@override late final _Translations$settings$station$amplifierAlarms$nl amplifierAlarms = _Translations$settings$station$amplifierAlarms$nl._(_root);
	@override String get configUnreadable => 'De opgeslagen instellingen van deze radio konden niet worden gelezen. Open de instellingen en voer ze opnieuw in, of verwijder de radio en voeg hem opnieuw toe.';
	@override String get serialUnavailableHere => 'Seriële poorten zijn niet beschikbaar op iPhone of iPad. Verbind deze radio via Bluetooth of het netwerk.';
	@override String get transportUnavailableHere => 'De verbinding van deze radio is niet beschikbaar op dit apparaat.';
	@override String get autoConnectHeld => 'Deze app reageerde niet meer toen hij de vorige keer met deze radio verbond, dus hij heeft deze keer niet vanzelf verbonden. Druk op Verbinden om het opnieuw te proberen.';
}

// Path: settings.offlineData
class _Translations$settings$offlineData$nl extends Translations$settings$offlineData$en {
	_Translations$settings$offlineData$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Offline gegevens';
	@override String get noFiles => 'Geen gegevensbestanden';
	@override String get noFilesDescription => 'Schakel activiteits- of opzoekextensies in om hier hun offline gegevens te downloaden.';
	@override String get refresh => 'Verversen';
	@override String get refreshing => 'Verversen…';
	@override String get updateAll => 'Alles bijwerken';
	@override String get updatingAll => 'Alle gegevensbestanden bijwerken…';
	@override String get neverDownloaded => 'Nooit gedownload';
	@override String get updatedJustNow => 'Zojuist bijgewerkt';
	@override String updatedDaysAgo({required Object days}) => '${days}d geleden bijgewerkt';
	@override String updatedDaysHoursAgo({required Object days, required Object hours}) => '${days}d ${hours}u geleden bijgewerkt';
	@override String updatedHoursAgo({required Object hours}) => '${hours}u geleden bijgewerkt';
	@override String updatedHoursMinutesAgo({required Object hours, required Object minutes}) => '${hours}u ${minutes}m geleden bijgewerkt';
	@override String updatedMinutesAgo({required Object minutes}) => '${minutes}m geleden bijgewerkt';
	@override String lastDownloadRefused({required Object imported, required Object existing}) => 'De laatste download had maar ${imported} van ${existing} records en is niet gebruikt. Ververs om hem toch te accepteren.';
	@override String get extensionsSection => 'Extensies';
}

// Path: settings.profiles
class _Translations$settings$profiles$nl extends Translations$settings$profiles$en {
	_Translations$settings$profiles$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get notSet => 'Niet ingesteld';
	@override String get personalInfo => 'Persoonlijke gegevens';
	@override String get personalInfoNote => 'Dit kan worden opgenomen in gegenereerde logboeken als het relevant is voor inzendingen';
	@override String get name => 'Naam';
	@override String get email => 'E-mail';
	@override String get club => 'Club';
	@override String get arrlSection => 'ARRL-sectie';
	@override String get racSection => 'RAC-sectie';
	@override String get section => 'Sectie';
}

// Path: settings.search
class _Translations$settings$search$nl extends Translations$settings$search$en {
	_Translations$settings$search$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get clear => 'Wissen';
	@override String get hint => 'Voorkeuren zoeken';
}

// Path: settings.developer
class _Translations$settings$developer$nl extends Translations$settings$developer$en {
	_Translations$settings$developer$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get developerModeDescription => 'Ontwikkelaarswaarschuwingen, debuglogs en hulpmiddelen inschakelen.';
	@override String get experiments => 'Experimenten';
	@override String get showIdleMetrics => 'Idle-statistieken tonen';
	@override String get showIdleMetricsDescription => 'Toon in de statusbalk hoe idle de extensie-engine de afgelopen seconde was. Tik erop voor de gemiddelden over 10 en 60 seconden.';
	@override String idleMetricsReadout({required Object percent}) => '${percent}% idle';
	@override String get idleMetricsAverages => 'Gem. idle:';
	@override String idleMetricsWindow({required Object seconds, required Object percent}) => '${seconds}s ${percent}%';
	@override String experimentsEnabled({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} ingeschakeld',
		other: '${count} ingeschakeld',
	);
	@override String get patchTrack => 'Code-push-kanaal';
	@override String get patchTrackDescription => 'Welk over-the-air code-push-kanaal dit apparaat volgt. Avontuurlijkere kanalen krijgen fixes eerder, maar minder getest. Code-pushes worden bij de volgende herstart toegepast.';
	@override String get trackStable => 'Stabiel';
	@override String get trackUnstable => 'Onstabiel';
	@override String get trackBleeding => 'Bleeding';
	@override String checkingTrack({required Object track}) => '"${track}" controleren op een code-push…';
	@override String get patchDownloaded => 'Code-push gedownload — herstart de app om hem toe te passen.';
	@override String noNewPatch({required Object track}) => 'Geen nieuwe code-push op "${track}".';
	@override String get noPatchInstalled => 'Geen code-push geïnstalleerd — de release-binary draait.';
	@override String runningPatch({required Object patch}) => 'Code-push #${patch} draait.';
	@override String get deepLinks => 'Deep links';
	@override String get registerUrlSchemes => 'URL-schema\'s registreren';
	@override String get registerUrlSchemesDescription => 'com.ham2k://-links deze kopie van de app laten openen';
	@override String get registerUrlSchemesDone => 'Deze kopie opent nu com.ham2k://-links';
	@override String registerUrlSchemesFailed({required Object error}) => 'Kon niet registreren: ${error}';
	@override String get diagnostics => 'Diagnose';
	@override String get importExport => 'Import / export';
	@override String get systemInformation => 'Systeeminformatie';
	@override String get appVersion => 'App-versie';
	@override String get dataFolder => 'Gegevensmap';
	@override String get worktree => 'Worktree';
	@override String get launchedAt => 'Gestart';
	@override String get loading => '(laden…)';
	@override String get panelLoadFailed => 'Kon dit instellingenpaneel niet laden.';
	@override String get extDevServer => 'Extensie-devserver';
	@override String get extensionSettings => 'Extensie-instellingen';
	@override String get extDevServerDescription => 'Laad extensies van een devserver op je netwerk en herlaad ze als je opslaat.';
	@override String get extDevServerAddress => 'Serveradres';
	@override String get extDevServerHint => '192.168.1.20:8787';
	@override String get extDevServerConnect => 'Verbinden';
	@override String get extDevServerDisconnect => 'Verbinding verbreken';
	@override String get extDevServerConnecting => 'Verbinden…';
	@override String extDevServerConnected({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'Levert ${count} extensie: ${keys}',
		other: 'Levert ${count} extensies: ${keys}',
	);
	@override String get extDevServerDisconnected => 'Niet verbonden';
	@override String extDevServerLastReload({required Object key, required Object time}) => 'Laatst herladen: ${key} om ${time}';
	@override String extDevServerBuildErrors({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} extensie bouwt niet',
		other: '${count} extensies bouwen niet',
	);
	@override String extDevServerRefused({required Object reasons}) => 'Niet van de server geladen: ${reasons}';
	@override String get extDevLink => 'Dev-tools op deze computer';
	@override String extDevLinkListening({required Object port}) => 'h2kext-dev, uitgevoerd in de map van een extensie, vraagt hier om die te laden (poort ${port}).';
	@override String get extDevLinkStarting => 'Klaarmaken om naar dev-tools te luisteren…';
	@override String extDevLinkUnavailable({required Object ports}) => 'Dev-tools kunnen deze app niet bereiken: poorten ${ports} zijn allemaal bezet.';
	@override String extDevLinkPortTaken({required Object port}) => 'Dev-tools kunnen deze app niet bereiken: poort ${port} is bezet.';
	@override String extDevLinkFailed({required Object error}) => 'Dev-tools kunnen deze app niet bereiken: ${error}';
	@override String extDevLinkConnection({required Object tool, required Object keys}) => '${tool}: ${keys}';
	@override String extDevLinkTitle({required Object tool}) => 'Een extensie uitvoeren vanuit ${tool}?';
	@override String extDevLinkBody({required Object tool, required Object keys, required Object dir}) => '${tool} vraagt om ${keys} te laden uit ${dir}, en die te herladen als je opslaat.';
	@override String get extDevLinkWarning => 'De extensie draait tot de app afsluit, met alles wat een geïnstalleerde extensie mag doen. Sta dit alleen toe als je het zelf hebt gestart.';
	@override String get extDevLinkAllow => 'Toestaan';
	@override String get extDevLinkDeny => 'Niet toestaan';
	@override String get catalog => 'Extensiecatalogus';
	@override String get catalogSearchTracks => 'Zoekkanalen catalogus';
	@override String get catalogSearchStable => 'Alleen stabiel';
	@override String get catalogSearchUnstable => 'Onstabiel of beter';
	@override String get catalogSearchBleeding => 'Bleeding of beter';
}

// Path: settings.about
class _Translations$settings$about$nl extends Translations$settings$about$en {
	_Translations$settings$about$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get notices => 'Kennisgevingen & berichten';
	@override String get noticesDescription => 'Aankondigingen en statusberichten';
	@override String get releaseNotes => 'Release notes';
	@override String get copiedVersion => 'Versiegegevens naar klembord gekopieerd';
	@override String get credits => 'Credits';
	@override String get creditsDescription => 'De mensen die deze app maken';
}

// Path: settings.credits
class _Translations$settings$credits$nl extends Translations$settings$credits$en {
	_Translations$settings$credits$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Credits';
	@override String createdBy({required Object callsign}) => 'Gecreëerd door ${callsign}';
	@override String openSource({required Object app}) => '${app} is Open Source';
	@override String get checkOutCode => 'Bekijk de code en draag bij op GitHub!';
	@override String get teamPoLo => 'Team PoLo';
	@override String get creator => 'Maker & Hoofdontwikkelaar';
	@override String get developer => 'Ontwikkelaar';
	@override String get leadSupport => 'Hoofd ondersteuning & Documentatie';
	@override String get moreContributors => 'Meer bijdragers';
	@override String codeContributor({required Object contributions}) => 'Code Bijdrager: ${contributions}';
	@override String get documentation => 'Documentatie';
}

// Path: settings.panels
class _Translations$settings$panels$nl extends Translations$settings$panels$en {
	_Translations$settings$panels$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get settings => 'Applicatievoorkeuren';
	@override String get settingsDescription => 'Laat de app werken zoals jij wilt';
	@override String get commonSettings => 'Algemene voorkeuren';
	@override String get syncDescription => 'Back-up en synchronisatie van je logboeken tussen apparaten';
	@override String get accountsDescription => 'Inloggegevens van diensten, offline gegevens en meer';
	@override String get extensions => 'Extensies & functies';
	@override String get extensionsDescription => 'Activiteiten, contesten, dashboardpanelen en meer functies';
	@override String get profilesDescription => 'Roepnaam van de operator en stationsprofiel';
	@override String get stationProfiles => 'Stationsprofielen';
	@override String get developerSettings => 'Ontwikkelaarsinstellingen';
	@override String get developerSettingsDescription => 'Hulpmiddelen voor debuggen en ontwikkeling';
	@override String get about => 'Over';
	@override String get aboutDescription => 'Versie, credits en juridische informatie';
	@override String get unavailableTitle => 'Sommige instellingen zijn niet beschikbaar';
	@override String get unavailableText => 'De extensieomgeving kon niet starten, dus instellingen van extensies ontbreken.';
	@override String get station => 'Stationsconfiguratie';
	@override String get stationDescription => 'CAT-besturing en meer opties';
	@override String get peers => 'Andere apparaten';
	@override String get peersDescription => 'Verbinden met andere apparaten in de buurt';
}

// Path: settings.gridPrecisionOpts
class _Translations$settings$gridPrecisionOpts$nl extends Translations$settings$gridPrecisionOpts$en {
	_Translations$settings$gridPrecisionOpts$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get six => '6 tekens (FN31pr)';
	@override String get eight => '8 tekens (FN31pr55)';
}

// Path: settings.gridPrecisionDescription
class _Translations$settings$gridPrecisionDescription$nl extends Translations$settings$gridPrecisionDescription$en {
	_Translations$settings$gridPrecisionDescription$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get six => '6 tekens';
	@override String get eight => '8 tekens';
}

// Path: settings.systemLists
class _Translations$settings$systemLists$nl extends Translations$settings$systemLists$en {
	_Translations$settings$systemLists$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get currentRadio => 'Huidige radio';
	@override String radioForPosition({required Object position}) => 'Radio voor positie ${position}';
	@override String get currentRadioPhrase => 'de geconfigureerde hoofdradio';
	@override String radioForPositionPhrase({required Object position}) => 'de radio die voor positie ${position} is gekozen';
}

// Path: themes.modeFixed
class _Translations$themes$modeFixed$nl extends Translations$themes$modeFixed$en {
	_Translations$themes$modeFixed$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get light => 'Dit thema staat altijd in lichte modus';
	@override String get dark => 'Dit thema staat altijd in donkere modus';
}

// Path: keyboardShortcuts.sets
class _Translations$keyboardShortcuts$sets$nl extends Translations$keyboardShortcuts$sets$en {
	_Translations$keyboardShortcuts$sets$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get label => 'Sneltoetsenset';
	@override String get title => 'Sneltoetsensets';
	@override String get manage => 'Sneltoetsensets beheren…';
	@override String get appDefaults => 'App-standaard';
	@override String get carriedName => 'Mijn sneltoetsen';
	@override String get appDefaultsLocked => 'App-standaard bevat de eigen toetsen van de app. Dupliceer App-standaard in Sneltoetsensets beheren… en gebruik de kopie om ze te wijzigen.';
	@override String get fileLabel => 'Ham2K-sneltoetsen';
	@override String get fileStem => 'Sneltoetsen';
}

// Path: keyboardShortcuts.command
class _Translations$keyboardShortcuts$command$nl extends Translations$keyboardShortcuts$command$en {
	_Translations$keyboardShortcuts$command$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get commandDialog => 'Het commandovenster openen';
	@override String get toggleTheme => 'Wisselen tussen licht en donker';
	@override String get toggleLanguage => 'Wisselen tussen Engels en Spaans';
	@override String get fontScaleUp => 'Grotere tekst';
	@override String get fontScaleDown => 'Kleinere tekst';
	@override String get fontScaleReset => 'Normale tekstgrootte';
	@override String get densityLooser => 'Ruimere indeling';
	@override String get densityDenser => 'Compactere indeling';
	@override String get densityAuto => 'Automatische indelingsdichtheid';
	@override String get find => 'Zoeken in het logboek';
	@override String keyerMessage({required Object n}) => 'Bericht ${n} verzenden';
	@override String get keyboardMode => 'Toetsenbordmodus aan of uit';
	@override String get stopKeying => 'Stoppen met zenden';
	@override String get toggleStyle => 'Wisselen tussen Run en S&P';
	@override String get ptt => 'Push-to-talk';
	@override String get so2rStereo => 'SO2R: naar beide radio\'s luisteren, of alleen naar de radio met focus';
	@override String get wipe => 'Het QSO dat je aan het loggen bent wissen';
	@override String get nextSuggestion => 'Volgende voorgestelde roepnaam';
	@override String get previousSuggestion => 'Vorige voorgestelde roepnaam';
	@override String get vfoFineUp => 'VFO één fijne stap omhoog';
	@override String get vfoFineDown => 'VFO één fijne stap omlaag';
	@override String get vfoCoarseUp => 'VFO één grove stap omhoog';
	@override String get vfoCoarseDown => 'VFO één grove stap omlaag';
	@override String get spotsNext => 'Volgende spot hoger in de band';
	@override String get spotsPrevious => 'Volgende spot lager in de band';
	@override String get spotsNextMult => 'Volgende nieuwe multiplier hoger in de band';
	@override String get spotsPreviousMult => 'Volgende nieuwe multiplier lager in de band';
}

// Path: keyboardShortcuts.fixed
class _Translations$keyboardShortcuts$fixed$nl extends Translations$keyboardShortcuts$fixed$en {
	_Translations$keyboardShortcuts$fixed$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get callsign => 'Roepnamen typen';
	@override String get escape => 'Stoppen met zenden, één stap terug, of sluiten';
	@override String get enter => 'Het QSO loggen';
	@override String get space => 'Volgend veld';
	@override String get tab => 'Volgend of vorig veld';
	@override String get arrows => 'Tussen velden, bedieningselementen en het logboek bewegen';
	@override String get walk => 'Door het logboek bladeren, of naar het begin of einde gaan';
	@override String get undo => 'Een wissen of verwijderen ongedaan maken';
}

// Path: keyboardShortcuts.editor
class _Translations$keyboardShortcuts$editor$nl extends Translations$keyboardShortcuts$editor$en {
	_Translations$keyboardShortcuts$editor$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get addShortcut => 'Sneltoets toevoegen';
	@override String get listening => 'Druk de toetsen voor de sneltoets in…';
	@override String get listeningHint => 'Esc stopt het luisteren';
	@override String get addMidi => 'MIDI-bedieningselement toevoegen';
	@override String get listeningMidi => 'Druk op een knop van je MIDI-controller…';
	@override String get midiNoController => 'Er is geen MIDI-controller verbonden. Voeg er een toe in Stationsconfiguratie.';
	@override String midiMappedInController({required Object controller}) => 'Dat bedieningselement is gekoppeld in de eigen instellingen van ${controller}, en die gaan voor op een sneltoets.';
	@override String get midiAlready => 'Dat bedieningselement staat hier al.';
	@override String midiMoves({required Object command}) => 'Het bediende ${command}; opslaan verplaatst het naar hier.';
	@override String midiCap({required Object control}) => 'MIDI ${control}';
	@override String get add => 'Toevoegen';
	@override String refusedFixed({required Object keys}) => '${keys} hoort bij de logvelden of een venster en kan niet worden gewijzigd.';
	@override String refusedCallsign({required Object keys}) => 'Met ${keys} worden roepnamen getypt. Houd er Cmd, Ctrl of Alt bij ingedrukt.';
	@override String reserved({required Object keys}) => 'Het systeem kan ${keys} onderscheppen voordat de app het ziet.';
	@override String callField({required Object keys}) => '${keys} wordt ook getypt in het roepnaamveld, voor de tijdcommando\'s en bandtags. Is het als sneltoets gekoppeld, dan wint de sneltoets daar.';
	@override String already({required Object keys}) => '${keys} is al een van de toetsen van dit commando.';
	@override String takeIt({required Object keys, required Object command}) => '${keys} overnemen van “${command}”';
	@override String get resetDefault => 'Resetten naar standaard';
	@override String get remove => 'Verwijderen';
	@override String get commandLabel => 'Commando';
	@override String get commandHint => 'Voer een geldig commando in, of meerdere commando\'s gescheiden door ";"';
	@override String get removeCommand => 'Commando verwijderen';
	@override String commandUnknown({required Object text}) => 'Geen enkel commando heet “${text}”';
	@override String get noShortcuts => 'Nog geen toets';
}

// Path: keyboardShortcuts.file
class _Translations$keyboardShortcuts$file$nl extends Translations$keyboardShortcuts$file$en {
	_Translations$keyboardShortcuts$file$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get importTitle => 'Sneltoetsen importeren';
	@override String writtenOn({required Object platform}) => 'Geschreven op ${platform}.';
	@override String get writtenOnUnknown => 'Het bestand vermeldt niet op welk toetsenbord het is gemaakt.';
	@override String get translate => 'Wat moet elk van deze toetsen op dit toetsenbord worden?';
	@override String get leaveOut => 'Die sneltoetsen weglaten';
	@override String unknown({required Object commands}) => 'Onbekend in deze versie, dus weggelaten: ${commands}';
	@override String unreadableChords({required Object chords}) => 'Geen sneltoetsen, dus weggelaten: ${chords}';
	@override String refusedChords({required Object chords}) => 'Toetsen die de app voor zichzelf reserveert, dus weggelaten: ${chords}';
	@override String conflicts({required Object keys}) => 'Na de import aan meer dan één commando gekoppeld: ${keys}';
	@override String get importAction => 'Importeren';
}

// Path: keyboardShortcuts.modifier
class _Translations$keyboardShortcuts$modifier$nl extends Translations$keyboardShortcuts$modifier$en {
	_Translations$keyboardShortcuts$modifier$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get cmd => '⌘ Command';
	@override String get ctrl => 'Ctrl';
	@override String get meta => 'Windows / Super';
}

// Path: keyboardShortcuts.platform
class _Translations$keyboardShortcuts$platform$nl extends Translations$keyboardShortcuts$platform$en {
	_Translations$keyboardShortcuts$platform$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get macos => 'macOS';
	@override String get ios => 'iPadOS';
	@override String get windows => 'Windows';
	@override String get linux => 'Linux';
	@override String get android => 'Android';
}

// Path: sharedOperations.proposed
class _Translations$sharedOperations$proposed$nl extends Translations$sharedOperations$proposed$en {
	_Translations$sharedOperations$proposed$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String kept({required Object title}) => 'Leden hebben ${title} bewaard terwijl je apparaten weg waren';
	@override String get keptAny => 'Leden hebben een van je gedeelde activaties bewaard terwijl je apparaten weg waren';
	@override String get review => 'Bekijken';
	@override String get title => 'Wat leden hebben bewaard';
	@override String get body => 'Terwijl je apparaten weg waren, hebben de apparaten van leden deze gedeelde activatie bewaard. Accepteer om die met alles wat zij bewaard hebben aan je logboeken toe te voegen.';
	@override String station({required Object call}) => 'Station: ${call}';
	@override String qsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} QSO',
		other: '${count} QSO\'s',
	);
	@override String members({required Object calls}) => 'Bewaard door ${calls}';
	@override String get accept => 'Accepteren';
	@override String get unreadable => 'Kon niet lezen wat leden hebben bewaard. Probeer het later opnieuw';
	@override String get gone => 'Voor deze activatie staat niets meer klaar';
	@override String get notTaken => 'Kon deze activatie niet aan je logboeken toevoegen';
	@override String get noRecord => 'Leden hebben QSO\'s bewaard, maar niet de activatie zelf. Probeer het opnieuw zodra zij hebben gesynchroniseerd';
}

// Path: sharedOperations.ended
class _Translations$sharedOperations$ended$nl extends Translations$sharedOperations$ended$en {
	_Translations$sharedOperations$ended$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String offer({required Object title}) => '${title} is beëindigd. Een kopie in je logboeken bewaren?';
	@override String get offerAny => 'Een gedeelde activatie is beëindigd. Een kopie in je logboeken bewaren?';
	@override String get keep => 'Kopie bewaren';
	@override String get noThanks => 'Nee, bedankt';
	@override String notKept({required Object title}) => 'Kon geen kopie van ${title} bewaren. Opnieuw proberen?';
	@override String get untitled => 'een gedeelde activatie';
	@override String purgedEnded({required Object title}) => '${title} van dit apparaat verwijderd: het delen is beëindigd';
	@override String purgedRemoved({required Object title}) => '${title} van dit apparaat verwijderd: je bent eruit verwijderd';
	@override String purgedLeft({required Object title}) => '${title} van dit apparaat verwijderd: je hebt die verlaten';
}

// Path: sharedOperations.refused
class _Translations$sharedOperations$refused$nl extends Translations$sharedOperations$refused$en {
	_Translations$sharedOperations$refused$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Wijziging niet opgeslagen';
	@override String get sharingEnded => 'Deze gedeelde activatie is beëindigd. Je kunt die nog inzien, maar niet wijzigen';
	@override String get notAdmitted => 'Dit apparaat neemt nu niet deel aan deze gedeelde activatie en kan die dus niet wijzigen';
	@override String get noMaker => 'Synchronisatie moet aan staan en verbonden zijn met je account om in deze gedeelde activatie te loggen';
	@override String get viewOnly => 'Je kunt deze gedeelde activatie bekijken, maar er niet in loggen';
	@override String get notOwnContact => 'In deze gedeelde activatie kun je alleen de QSO\'s wijzigen die dit apparaat heeft gelogd';
	@override String get needsManage => 'Alleen de eigenaar of een beheerder van deze gedeelde activatie kan dat wijzigen';
	@override String get needsOwner => 'Alleen de eigenaar van deze gedeelde activatie kan dat wijzigen';
}

// Path: wrapped.footer
class _Translations$wrapped$footer$nl extends Translations$wrapped$footer$en {
	_Translations$wrapped$footer$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String whose({required Object call}) => '${call}\'s';
}

// Path: wrapped.intro
class _Translations$wrapped$intro$nl extends Translations$wrapped$intro$en {
	_Translations$wrapped$intro$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Jouw';
	@override String get onTheAir => 'in de ether';
	@override String counting({required Object percent}) => 'Afstemmen… ${percent}%';
	@override String get error => 'Je logboek kon niet worden gelezen';
	@override String notEnough({required Object count, required Object year}) => 'Wrapped heeft ${count} QSO\'s in ${year} nodig';
	@override String get swipe => 'Veeg omhoog om je jaar uit te pakken!';
	@override String get swipeDesktop => 'Scroll omlaag om je jaar uit te pakken!';
}

// Path: wrapped.totals
class _Translations$wrapped$totals$nl extends Translations$wrapped$totals$en {
	_Translations$wrapped$totals$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Dit jaar logde je';
	@override String get qsos => 'QSO\'s';
	@override String operations({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'in ${fmtCount} activatie',
		other: 'in ${fmtCount} activaties',
	);
	@override String days({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'op ${fmtCount} dag',
		other: 'op ${fmtCount} verschillende dagen',
	);
	@override String hours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'in totaal een uur in de ether',
		other: 'in totaal ${fmtCount} uur in de ether',
	);
	@override String minutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'in totaal een minuut in de ether',
		other: 'in totaal ${fmtCount} minuten in de ether',
	);
	@override String everyMinutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${fmtCount} minuut',
		other: '${fmtCount} minuten',
	);
	@override String everyHours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${fmtCount} uur',
		other: '${fmtCount} uur',
	);
	@override String every({required Object every}) => 'Dat is één QSO per ${every},';
	@override String get allYear => 'het hele jaar door.';
}

// Path: wrapped.bandsModes
class _Translations$wrapped$bandsModes$nl extends Translations$wrapped$bandsModes$en {
	_Translations$wrapped$bandsModes$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Je vaste stek op de schaal was';
	@override String busiest({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${freq} · ${fmtCount} QSO',
		other: '${freq} · ${fmtCount} QSO\'s',
	);
	@override String cwLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${fmtCount} CW-QSO maakt je',
		other: '${fmtCount} CW-QSO\'s maken je',
	);
	@override String phoneLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${fmtCount} fonie-QSO maakt je',
		other: '${fmtCount} fonie-QSO\'s maken je',
	);
	@override String dataLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${fmtCount} digitaal QSO maakt je',
		other: '${fmtCount} digitale QSO\'s maken je',
	);
	@override String get cwPersona => 'een CW-kenner';
	@override String get phonePersona => 'een stem in de ether';
	@override String get dataPersona => 'een digitale fluisteraar';
}

// Path: wrapped.activations
class _Translations$wrapped$activations$nl extends Translations$wrapped$activations$en {
	_Translations$wrapped$activations$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Je trok erop uit en activeerde';
	@override String countLine({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'in ${fmtCount} volledige ${program}-activatie',
		other: 'in ${fmtCount} volledige ${program}-activaties',
	);
	@override String get favorite => 'Je favoriete plek';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${fmtCount} activatie',
		other: '${fmtCount} activaties',
	);
}

// Path: wrapped.hunting
class _Translations$wrapped$hunting$nl extends Translations$wrapped$hunting$en {
	_Translations$wrapped$hunting$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Vanaf de andere kant jaagde je op';
	@override String countLine({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'in ${fmtCount} ${program}-QSO',
		other: 'in ${fmtCount} ${program}-QSO\'s',
	);
	@override String get favorite => 'Waar je steeds naar terugkwam';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${fmtCount} QSO',
		other: '${fmtCount} QSO\'s',
	);
}

// Path: wrapped.programs
class _Translations$wrapped$programs$nl extends Translations$wrapped$programs$en {
	_Translations$wrapped$programs$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String pota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'park',
		other: 'parken',
	);
	@override String sota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'top',
		other: 'toppen',
	);
	@override String wwff({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'natuurgebied',
		other: 'natuurgebieden',
	);
	@override String gma({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'top',
		other: 'toppen',
	);
	@override String wwbota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'bunker',
		other: 'bunkers',
	);
	@override String blha({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'vuurtoren',
		other: 'vuurtorens',
	);
	@override String ela({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'vuurtoren',
		other: 'vuurtorens',
	);
	@override String bca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'kasteel',
		other: 'kastelen',
	);
	@override String eca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'kasteel',
		other: 'kastelen',
	);
	@override String wca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'kasteel',
		other: 'kastelen',
	);
	@override String llota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'meer',
		other: 'meren',
	);
	@override String siota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'silo',
		other: 'silo\'s',
	);
	@override String tota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'toren',
		other: 'torens',
	);
	@override String mota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'molen',
		other: 'molens',
	);
	@override String zlota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'plaats',
		other: 'plaatsen',
	);
	@override String pga({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'gmina',
		other: 'gmina\'s',
	);
	@override String generic({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'referentie',
		other: 'referenties',
	);
}

// Path: wrapped.people
class _Translations$wrapped$people$nl extends Translations$wrapped$people$en {
	_Translations$wrapped$people$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Je werkte';
	@override String stations({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'verschillend station',
		other: 'verschillende stations',
	);
	@override String once({required Object fmtCount}) => '${fmtCount} daarvan maar één keer';
	@override String get bestie => 'Je beste maatje in de ether';
	@override String together({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${fmtCount} QSO samen',
		other: '${fmtCount} QSO\'s samen',
	);
	@override String get regulars => 'Ook vaste klanten in je logboek';
	@override String qsos({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${fmtCount} QSO',
		other: '${fmtCount} QSO\'s',
	);
}

// Path: wrapped.dxcc
class _Translations$wrapped$dxcc$nl extends Translations$wrapped$dxcc$en {
	_Translations$wrapped$dxcc$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Je signalen bereikten';
	@override String entities({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'DXCC-entiteit',
		other: 'DXCC-entiteiten',
	);
	@override String continents({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'op ${fmtCount} continent',
		other: 'op ${fmtCount} continenten',
	);
	@override String newToLog({required Object fmtCount}) => '${fmtCount} nieuw in je logboek';
	@override String andMore({required Object fmtCount}) => 'en nog ${fmtCount}';
	@override String get mostWorked => 'Meest gewerkt';
}

// Path: wrapped.map
class _Translations$wrapped$map$nl extends Translations$wrapped$map$en {
	_Translations$wrapped$map$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Waar je QSO\'s landden';
	@override String gridSquares({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'grid',
		other: 'grids',
	);
	@override String fields({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'in ${fmtCount} Maidenhead-veld',
		other: 'in ${fmtCount} Maidenhead-velden',
	);
	@override String ours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'en je werkte vanuit ${fmtCount} grid',
		other: 'en je werkte vanuit ${fmtCount} grids',
	);
}

// Path: wrapped.distance
class _Translations$wrapped$distance$nl extends Translations$wrapped$distance$en {
	_Translations$wrapped$distance$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Je signalen reisden';
	@override String get km => 'kilometer';
	@override String get miles => 'mijl';
	@override String moon({required Object fmtCount}) => 'Dat is ${fmtCount} keer naar de maan';
	@override String laps({required Object fmtCount}) => 'Dat is ${fmtCount} keer rond de aarde';
	@override String partLap({required Object percent}) => 'Dat is ${percent}% van een rondje om de aarde';
	@override String get longest => 'Je langste QSO reikte tot';
}

// Path: wrapped.time
class _Translations$wrapped$time$nl extends Translations$wrapped$time$en {
	_Translations$wrapped$time$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Je uren achter de radio zeggen';
	@override String get nightOwl => 'Nachtuil';
	@override String get nightOwlLine => 'De banden zijn beter in het donker';
	@override String get earlyBird => 'Ochtendpatrouille';
	@override String get earlyBirdLine => 'In de ether vóór het ontbijt';
	@override String get lunchBreak => 'Lunchpauze-operator';
	@override String get lunchBreakLine => 'Boterham in de ene hand, microfoon in de andere';
	@override String get weekendWarrior => 'Weekendstrijder';
	@override String get weekendWarriorLine => 'Zaterdag en zondag zijn voor de radio';
	@override String get anytime => 'Dag-en-nachtoperator';
	@override String get anytimeLine => 'Elk uur is een goed uur voor radio';
	@override String bestHour({required num count, required Object fmtCount, required Object date, required Object time}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'Beste uur: ${fmtCount} QSO, ${date} om ${time}',
		other: 'Beste uur: ${fmtCount} QSO\'s, ${date} om ${time}',
	);
	@override String busiestDay({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'Drukste dag: ${date}, ${fmtCount} QSO',
		other: 'Drukste dag: ${date}, ${fmtCount} QSO\'s',
	);
}

// Path: wrapped.endings
class _Translations$wrapped$endings$nl extends Translations$wrapped$endings$en {
	_Translations$wrapped$endings$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Je werkte roepnamen eindigend op';
	@override String get kickerAll => 'Roepnamen eindigend op elke letter,';
	@override String get aToZ => 'A tot Z';
	@override String ofLetters({required Object total}) => 'van ${total} letters';
	@override String get all => 'Stuk voor stuk.';
	@override String missing({required Object letters}) => 'Nog niet gewerkt: ${letters}';
	@override String missingCount({required Object fmtCount}) => 'Nog ${fmtCount} letters te vinden';
	@override String get nextYear => 'Iets om volgend jaar op te jagen';
}

// Path: wrapped.support
class _Translations$wrapped$support$nl extends Translations$wrapped$support$en {
	_Translations$wrapped$support$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get weWantTo => 'We willen je';
	@override String get thankYou => 'Bedanken';
	@override String get trusting => 'dat je Ham2K al die QSO\'s toevertrouwt!';
	@override String isSupporter({required Object year}) => 'en bedankt dat je in ${year} sponsor bent!';
	@override String get moreHelp => 'Maar we kunnen altijd meer hulp gebruiken om dit project draaiende te houden.';
	@override String get isSubscriber => 'en bedankt dat je abonnee bent!';
	@override String badgeToo({required Object year}) => 'Wil je ook de badge van ${year}?';
	@override String lastChance({required Object year}) => 'Dit is je laatste kans op de badge van ${year}';
	@override String get openSource => 'Deze app is gratis en open source.';
	@override String get relyOnYou => 'We zijn afhankelijk van de steun van gebruikers zoals jij om dit project draaiende te houden!';
	@override String get sharingHelps => 'Vandaag niet? Je Wrapped delen helpt ook.';
	@override String become({required Object year}) => 'Word sponsor voor ${year}';
	@override String get contributeMore => 'Meer bijdragen';
}

// Path: wrapped.notice
class _Translations$wrapped$notice$nl extends Translations$wrapped$notice$en {
	_Translations$wrapped$notice$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tijd om terug te blikken';
	@override String text({required Object year}) => 'op je ${year}';
	@override String get go => 'Daar gaan we!';
}

// Path: wrapped.settingsRow
class _Translations$wrapped$settingsRow$nl extends Translations$wrapped$settingsRow$en {
	_Translations$wrapped$settingsRow$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => '${year} Wrapped';
	@override String get description => 'Je jaar in de amateurradio!';
}

// Path: home.logs.unreadable
class _Translations$home$logs$unreadable$nl extends Translations$home$logs$unreadable$en {
	_Translations$home$logs$unreadable$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String banner({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} QSO in dit logboek kon niet worden gelezen',
		other: '${n} QSO\'s in dit logboek konden niet worden gelezen',
	);
	@override String exportRefused({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} QSO in dit logboek kon niet worden gelezen, en een export zou het weglaten',
		other: '${n} QSO\'s in dit logboek konden niet worden gelezen, en een export zou ze weglaten',
	);
	@override String get details => 'Details…';
	@override String get title => 'QSO\'s die niet konden worden gelezen';
	@override String get intro => 'Deze QSO\'s staan op dit apparaat, maar hun gegevens zijn beschadigd, dus laat het logboek ze weg. Kopieer de details om ze mee te sturen met een supportverzoek.';
	@override String notJson({required Object detail}) => 'Geen geldige JSON: ${detail}';
	@override String notAnObject({required Object detail}) => 'Geen QSO-record: de gegevens zijn JSON ${detail}';
	@override String operation({required Object title}) => 'Activatie: ${title}';
	@override String get unknownOperation => 'Activatie niet gevonden op dit apparaat';
	@override String get operationLookupFailed => 'Activatie kon niet worden opgezocht';
	@override String storedData({required Object count}) => 'Opgeslagen gegevens (${count} tekens)';
	@override String get copied => 'Details gekopieerd naar het klembord';
	@override String get notCopied => 'Kon de details niet kopiëren';
}

// Path: home.logs.sheet
class _Translations$home$logs$sheet$nl extends Translations$home$logs$sheet$en {
	_Translations$home$logs$sheet$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get callsigns => 'Stationsroepnamen';
	@override String get groupBy => 'Groeperen op';
	@override String get period => 'Periode';
}

// Path: home.logs.groupBy
class _Translations$home$logs$groupBy$nl extends Translations$home$logs$groupBy$en {
	_Translations$home$logs$groupBy$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get none => 'Niet gegroepeerd';
	@override String get date => 'Datum';
	@override String get dx => 'DX';
	@override String get unknownContinent => 'Onbekend continent';
	@override String get unknownEntity => 'Onbekende entiteit';
	@override String get unknownDate => 'Geen datum';
}

// Path: home.logs.period
class _Translations$home$logs$period$nl extends Translations$home$logs$period$en {
	_Translations$home$logs$period$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get thisMonth => 'Deze maand';
	@override String get last3Months => 'Laatste 3 maanden';
	@override String get thisYear => 'Dit jaar';
	@override String get lastYear => 'Vorig jaar';
	@override String get allTime => 'Alle tijden';
	@override String get custom => 'Aangepast bereik';
}

// Path: home.logs.periodTitle
class _Translations$home$logs$periodTitle$nl extends Translations$home$logs$periodTitle$en {
	_Translations$home$logs$periodTitle$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String inSpan({required Object span}) => 'in ${span}';
	@override String get custom => 'Aangepast bereik';
}

// Path: home.logs.columns
class _Translations$home$logs$columns$nl extends Translations$home$logs$columns$en {
	_Translations$home$logs$columns$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get date => 'Datum';
	@override String get time => 'Tijd';
	@override String get freq => 'Frequentie';
	@override String get mode => 'Mode';
	@override String get call => 'Roepnaam';
	@override String get name => 'Naam';
	@override String get station => 'Station';
	@override String get band => 'Band';
	@override String get sent => 'Verzonden';
	@override String get rcvd => 'Ontvangen';
	@override String get grid => 'Grid';
	@override String get state => 'Staat';
	@override String get country => 'Land';
	@override String get refs => 'Refs';
	@override String get qsl => 'QSL';
}

// Path: home.logs.imports
class _Translations$home$logs$imports$nl extends Translations$home$logs$imports$en {
	_Translations$home$logs$imports$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Imports';
	@override String get adif => 'Importeer ADIF…';
	@override String get adifDescription => 'Voeg de QSO\'s uit een ADIF-bestand toe aan je logboeken';
	@override String get pullSection => 'Ophalen bij diensten';
	@override String pullFrom({required Object service, required Object destination}) => '${service} · ${destination}';
	@override String lastPulled({required Object date}) => 'Laatst opgehaald ${date}';
	@override String get neverPulled => 'Nooit opgehaald: de eerste keer wordt alles opgehaald';
	@override String get pullEverything => 'Haal alles op';
	@override String pulling({required Object service}) => 'Ophalen bij ${service}…';
	@override String pullFailed({required Object service, required Object error}) => 'Kon niet ophalen bij ${service}: ${error}';
	@override String get pullsUnavailable => 'Diensten zijn op dit moment niet beschikbaar';
}

// Path: home.logs.qsl
class _Translations$home$logs$qsl$nl extends Translations$home$logs$qsl$en {
	_Translations$home$logs$qsl$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get lotw => 'LoTW';
	@override String get card => 'QSL-kaart';
	@override String get qrz => 'QRZ.com';
	@override String get eqsl => 'eQSL';
	@override String get clublog => 'Club Log';
}

// Path: home.logs.panels
class _Translations$home$logs$panels$nl extends Translations$home$logs$panels$en {
	_Translations$home$logs$panels$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get qsos => 'QSO-logboek';
	@override String get qsosDescription => 'De QSO\'s van de geselecteerde roepnaam, over alle activaties heen.';
	@override String get info => 'Info';
	@override String get infoDescription => 'Totaal aantal QSO\'s, of de opzoekgegevens van de roepnaam in het geselecteerde QSO.';
	@override String get map => 'Kaart';
	@override String get mapDescription => 'De locatie van het geselecteerde QSO.';
}

// Path: home.logs.import
class _Translations$home$logs$import$nl extends Translations$home$logs$import$en {
	_Translations$home$logs$import$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String fileCallsigns({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'Roepnaam: ${calls}',
		other: 'Roepnamen: ${calls}',
	);
	@override String get noStationCall => 'Geen stationsroepnaam';
	@override String date({required Object date}) => 'Datum: ${date}';
	@override String dateRange({required Object range}) => 'Periode: ${range}';
	@override String get skippedOne => '1 record kon niet worden gelezen';
	@override String skippedOther({required Object count}) => '${count} records konden niet worden gelezen';
	@override String get readingTitle => 'ADIF-bestand lezen…';
	@override String get parsingTitle => 'Records verwerken…';
	@override String get comparingTitle => 'Vergelijken met eerdere imports…';
	@override String get checkingTitle => 'Controleren op duplicaten…';
	@override String get importingTitle => 'QSO\'s importeren…';
	@override String readingDetail({required Object kb}) => '${kb} Kb';
	@override String checkingDetail({required Object done, required Object total}) => '${done} van ${total} gecontroleerd';
	@override String parsingDetail({required Object done, required Object total}) => '${done} van ${total} Kb';
	@override String comparingDetail({required Object done, required Object total}) => '${done} van ${total} vergeleken';
	@override String importingDetail({required Object imported, required Object total}) => '${imported} van ${total} geïmporteerd';
}

// Path: home.logs.review
class _Translations$home$logs$review$nl extends Translations$home$logs$review$en {
	_Translations$home$logs$review$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get sheet => 'Controlesets';
	@override String get title => 'Controleren';
	@override String get column => 'Probleem';
	@override String count({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} QSO te controleren',
		other: '${n} QSO\'s te controleren',
	);
	@override String get pin => 'Bewaar voor later';
	@override String get unpin => 'Niet meer bewaren';
	@override String get dismissAll => 'Negeer alles';
	@override String get close => 'Terug naar het logboek';
	@override String get dismiss => 'Negeren';
	@override String get restore => 'Herstellen';
	@override String get edited => 'Sindsdien bewerkt';
	@override String get empty => 'Hier valt niets meer te controleren';
	@override String get gone => 'Die controleset bestaat niet meer';
}

// Path: operation.layout.layouts
class _Translations$operation$layout$layouts$nl extends Translations$operation$layout$layouts$en {
	_Translations$operation$layout$layouts$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get defaultName => 'Standaard';
	@override String untitledName({required Object number}) => 'Indeling ${number}';
	@override String switcherLabel({required Object name}) => 'Indeling: ${name}';
	@override String get menuNew => 'Nieuw…';
	@override String get menuExport => 'Exporteren…';
	@override String get menuImport => 'Importeren…';
	@override String get menuTitle => 'Indelingen';
	@override String get newTitle => 'Nieuwe indeling';
	@override String get editTitle => 'Indeling bewerken';
	@override String get edit => 'Bewerken';
	@override String get duplicateCurrent => 'Huidige indeling dupliceren';
	@override String get startFromDefault => 'Beginnen met de standaardindeling';
	@override String get nameLabel => 'Naam';
	@override String get descriptionLabel => 'Beschrijving';
	@override String get create => 'Aanmaken';
	@override String leaveEditTitle({required Object name}) => 'Wijzigingen in "${name}" opslaan?';
	@override String get leaveEditBody => 'Deze indeling heeft wijzigingen die je niet hebt opgeslagen.';
	@override String get discard => 'Weggooien';
	@override String get deleteTitle => 'Deze indeling verwijderen?';
	@override String deleteBody({required Object name}) => 'Weet je zeker dat je de indeling "${name}" wilt verwijderen?';
	@override String get exportTitle => 'Indeling exporteren';
	@override String get exportPick => 'Panelen om te exporteren';
	@override String get tabSet => 'Tabgroep';
	@override String get exportAction => 'Exporteren';
	@override String exported({required Object location}) => 'Indeling opgeslagen in ${location}';
	@override String exportFailed({required Object error}) => 'Kon de indeling niet exporteren: ${error}';
	@override String get importTitle => 'Indeling importeren';
	@override String importFromOtherView({required Object view}) => 'Gemaakt voor de weergave ${view}: panelen die alleen die weergave heeft, worden weggelaten.';
	@override String get viewHome => 'Start';
	@override String get viewOperation => 'Activatie';
	@override String get viewLogs => 'Logboeken';
	@override String get viewChase => 'Jagen';
	@override String get importAsNew => 'Als nieuwe indeling';
	@override String get importReplace => 'In plaats van deze indeling';
	@override String get importAdd => 'Toegevoegd aan deze indeling';
	@override String get importAddHint => 'De panelen komen in een nieuwe kolom rechts.';
	@override String get importPick => 'Panelen om te importeren';
	@override String get importReplaceSettings => 'Instellingen vervangen van panelen die hier al zijn ingesteld';
	@override String get importAction => 'Importeren';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename} is geen indeling die deze app kan lezen: ${problem}';
	@override String problemNotYaml({required Object line}) => 'de tekst is geen geldige YAML (regel ${line})';
	@override String get problemNotLayoutFile => 'het is geen Ham2K-indelingsbestand';
	@override String get problemNewerVersion => 'het is geschreven door een nieuwere versie van de app';
	@override String get problemNoArrangement => 'het bevat geen opstelling';
	@override String get problemMalformed => 'een deel ervan volgt het indelingsformaat niet';
	@override String get problemTooLarge => 'het is te groot';
	@override String importPickerFailed({required Object error}) => 'Kon het bestand niet openen: ${error}';
	@override String importFailed({required Object error}) => 'Kon de indeling niet importeren: ${error}';
	@override String duplicateFailed({required Object error}) => 'Kon de indeling niet kopiëren: ${error}';
	@override String get importNothing => 'Geen paneel gekozen, dus er is niets geïmporteerd.';
	@override String importSkipped({required Object panels}) => 'Weggelaten: ${panels}';
	@override String importKeptPinned({required Object panels}) => '${panels} behouden: de opstelling voor kleine schermen kan niet zonder.';
	@override String get notOffered => 'Niet beschikbaar in deze weergave';
	@override String get alreadyPlaced => 'Staat al in deze indeling';
	@override String needsExtension({required Object name}) => 'Vereist ${name}';
	@override String get listRecoveredTitle => 'Namen van indelingen konden niet worden gelezen';
	@override String get listRecoveredBody => 'De lijst met indelingen van deze weergave kon niet worden gelezen. Alle indelingen zijn er nog, genummerd in plaats van met hun naam.';
}

// Path: operation.layout.panels
class _Translations$operation$layout$panels$nl extends Translations$operation$layout$panels$en {
	_Translations$operation$layout$panels$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get loggingDescription => 'Het logboek en de invoervelden';
	@override String get infoDescription => 'Wat we weten over het gewerkte station';
	@override String get infoTheme => 'Thema';
	@override String get infoThemeApp => 'Automatisch';
	@override String get infoThemeGray => 'Grijs';
	@override String get infoThemeMuted => 'Gedempt';
	@override String get infoThemeContrast => 'Contrast';
	@override String get infoThemeTeal => 'Blauwgroen';
	@override String get infoChecklistStyle => 'Checkliststijl';
	@override String get infoHighlightPending => 'Openstaande markeren';
	@override String get infoHighlightWorked => 'Gewerkte markeren';
	@override String get spotsDescription => 'Spots van de clusters en activiteitenprogramma\'s';
	@override String get mapDescription => 'Waar de QSO\'s zijn';
	@override String get summariesDescription => 'De statistieken en scores van de activatie, in de secties en volgorde die jij kiest';
	@override String get summariesSections => 'Secties en volgorde';
	@override String get summariesDays => 'Per dag';
	@override String get summariesReset => 'Lijst herstellen';
	@override String get summariesAllHidden => 'Alle secties zijn verborgen. Kies in de instellingen van dit paneel welke je wilt tonen.';
	@override String get clockDescription => 'Een klok, in elke tijdzone';
	@override String get clockFace => 'Wijzerplaat';
	@override String get clockFaceLcd => 'LCD';
	@override String get clockFaceAnalog => 'Analoog';
	@override String get clockZone => 'Tijdzone';
	@override String get clockZoneUtc => 'UTC';
	@override String get clockZoneDevice => 'Dit apparaat';
	@override String get clockShowSeconds => 'Seconden tonen';
	@override String get weatherDescription => 'Het weer nu en de komende acht uur, waar je actief bent';
	@override String get weatherUseOperationLocation => 'Locatie van de activatie gebruiken';
	@override String get weatherLocation => 'Locatie';
	@override String get weatherLocationDescription => 'Een grid (FN31pr) of lat,lon. Genegeerd zolang \'Locatie van de activatie gebruiken\' is aangevinkt.';
	@override String get weatherNoLocation => 'Geen locatie ingesteld. Geef dit paneel een locatie in de instellingen, of plaats het in een activatie die er een heeft.';
	@override String weatherBadLocation({required Object location}) => 'Kon de locatie ${location} niet lezen. Gebruik een grid zoals FN31pr, of 42.36,-71.06.';
	@override String get weatherUnreachable => 'Kon Open-Meteo niet bereiken — geen netwerk? We proberen het zo opnieuw.';
	@override String get weatherUnreadable => 'Open-Meteo antwoordde, maar met niets leesbaars. We proberen het zo opnieuw.';
	@override String weatherGusts({required Object speed}) => 'windstoten ${speed}';
	@override String get panelAgeNow => 'zojuist';
	@override String panelAgeMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} min geleden',
		other: '${count} min geleden',
	);
	@override String panelAgeHours({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${count} uur geleden',
		other: '${count} uur geleden',
	);
	@override late final _Translations$operation$layout$panels$weatherConditions$nl weatherConditions = _Translations$operation$layout$panels$weatherConditions$nl._(_root);
	@override String get websiteDescription => 'Een webpagina naar keuze, in een paneel';
	@override String get websiteUrl => 'Adres';
	@override String get websiteRefresh => 'Verversen';
	@override String get websiteRefreshNever => 'Nooit';
	@override String get websiteRefresh1 => 'Elke minuut';
	@override String get websiteRefresh5 => 'Elke 5 minuten';
	@override String get websiteRefresh15 => 'Elke 15 minuten';
	@override String get websiteTitle => 'Paneelnaam';
	@override String get websiteRefreshNow => 'Nu verversen';
	@override String get websiteNoUrl => 'Nog geen adres. Open de instellingen van dit paneel om een pagina te kiezen.';
	@override String get websiteBadUrl => 'Dat lijkt geen webadres. Het moet beginnen met https://';
	@override String get websiteNotHttps => 'Hier kunnen alleen adressen met https:// worden getoond.';
	@override String get websiteUnsupported => 'Webpagina\'s kunnen op dit systeem niet in een paneel worden getoond.';
	@override String get websiteOpenExternally => 'Openen in browser';
	@override String websiteLoadFailed({required Object reason}) => 'Kon de pagina niet laden: ${reason}';
	@override String websiteBack({required Object site}) => 'Terug naar ${site}';
	@override String get remoteScreenDescription => 'Een scherm, app of venster dat een van je andere apparaten deelt.';
	@override String get remoteScreenTarget => 'Scherm';
	@override String get remoteScreenChoose => 'Kies een scherm…';
	@override String get remoteScreenPickerTitle => 'Gedeelde schermen';
	@override String get remoteScreenPickerEmpty => 'Geen van je apparaten deelt een scherm. Zet Schermen en vensters delen aan onder Instellingen → Andere apparaten, op het apparaat dat je wilt zien.';
	@override String get remoteScreenUnset => 'Geen scherm gekozen. Open de instellingen van dit paneel om er een te kiezen dat je andere apparaten delen.';
	@override String get remoteScreenConnecting => 'Verbinden…';
	@override String get remoteScreenPeerAway => 'Dat apparaat is nu niet verbonden.';
	@override String get remoteScreenNotOffered => 'Dat apparaat deelt dit scherm niet meer.';
	@override String get remoteScreenNoListener => 'Dat apparaat kan geen verbindingen aannemen — controleer de firewall.';
	@override String get remoteScreenNoLan => 'Schermen worden alleen via het lokale netwerk gedeeld, niet via Bluetooth.';
	@override String get remoteScreenRefused => 'Dat apparaat wilde dit scherm niet delen.';
	@override String get remoteScreenAdjust => 'Weergave aanpassen';
	@override String get remoteScreenDetail => 'Detail';
	@override String get remoteScreenDetailStandard => 'Standaard';
	@override String get remoteScreenDetailHigh => 'Hoog';
	@override String get remoteScreenDetailMaximum => 'Maximaal';
	@override String get remoteScreenAdjustDone => 'OK';
	@override String get remoteScreenZoomIn => 'Inzoomen';
	@override String get remoteScreenZoomOut => 'Uitzoomen';
	@override String get remoteScreenStopped => 'Dat scherm of venster wordt niet meer getoond.';
	@override String get remoteScreenCaptureFailed => 'Dat apparaat kon dat scherm niet vastleggen — mogelijk is toestemming voor schermopname nodig.';
	@override String get remoteScreenNoAnswer => 'Dat apparaat reageerde niet. Mogelijk staat schermdelen niet aan.';
	@override String get remoteScreenNoMedia => 'Kon geen verbinding openen voor het beeld. Controleer de firewall op dit apparaat.';
	@override String get remoteScreenWrongAddress => 'Dat apparaat weigerde de verbinding voor het beeld, omdat die van een ander netwerkadres kwam. Zit dit apparaat op meer dan één netwerk, gebruik er dan maar één.';
	@override String get solarDescription => 'Zonne- en geomagnetische omstandigheden, met propagatie per band';
	@override String get solarUnreachable => 'Kon hamqsl.com niet bereiken — geen netwerk? We proberen het zo opnieuw.';
	@override String get solarUnreadable => 'hamqsl.com antwoordde, maar niet met bruikbare gegevens. We proberen het zo opnieuw.';
	@override String get solarAIndex => 'A';
	@override String get solarKIndex => 'Kp';
	@override String get solarBandDay => 'Dag';
	@override String get solarBandNight => 'Nacht';
	@override String get solarBandGood => 'Goed';
	@override String get solarBandFair => 'Redelijk';
	@override String get solarBandPoor => 'Slecht';
	@override String solarSources({required Object primary, required Object secondary}) => 'Bronnen: ${primary}, ${secondary}';
	@override String get remoteScreenDegraded => 'De verbinding heeft het moeilijk — frames worden overgeslagen.';
	@override String get remoteScreenStalled => 'Er komen geen frames meer door — deze verbinding is mogelijk te traag.';
	@override String get radioDescription => 'Het frontpaneel van een radio — frequentie, mode en vermogen, via CAT-besturing';
	@override String get radioStyle => 'Stijl';
	@override String get radioStyleLcd => 'LCD';
	@override String get radioStyleModern => 'Modern';
	@override String get radioRadio => 'Radio';
	@override String radioAutoNamed({required Object name}) => 'VFO A — ${name}';
	@override String get radioAutoNone => 'VFO A — geen radio aangewezen';
	@override String get radioNoRadio => 'Geen radio om te tonen. Kies er een in de instellingen van dit paneel, of voeg er een toe onder Stationsconfiguratie.';
	@override String get radioNotConfigured => 'Deze radio is nog niet geconfigureerd. Kies de poort of het adres onder Stationsconfiguratie.';
	@override String get radioNoFrequency => '—';
	@override String get radioOff => 'Radio niet verbonden';
	@override String get radioWatts => 'W';
	@override String get radioConnect => 'Deze radio verbinden';
	@override String get radioDisconnect => 'Verbinding met deze radio verbreken';
	@override String get radioStopConnecting => 'Stoppen met verbinden van deze radio';
	@override String get radioStale => 'GEEN GEGEVENS';
	@override String get radioTransmitting => 'TX';
	@override String get radioSwr => 'SWR';
	@override String get radioAlc => 'ALC';
	@override String get radioComp => 'COMP';
	@override String get radioVolts => 'V';
	@override String get radioSwrHigh => 'hoge SWR';
	@override String get rotatorNoRotator => 'Geen rotor om te tonen. Kies er een in de instellingen van dit paneel, of voeg er een toe onder Stationsconfiguratie.';
	@override String get rotatorNoLocation => 'Geen locatie om een kaart op te centreren. Stel er een in via de instellingen van dit paneel.';
	@override String get rotatorDisconnected => 'niet verbonden';
	@override String get rotatorNoReading => '—';
	@override String get rotatorNotResponding => 'reageert niet';
	@override String get rotatorResetView => 'Toon de hele kaart weer';
	@override String get mapResetView => 'Terug naar de eigen weergave van het paneel';
	@override String rotatorElevation({required Object degrees}) => '${degrees}° el';
	@override String get rotatorNorth => 'N';
	@override String get rotatorEast => 'O';
	@override String get rotatorSouth => 'Z';
	@override String get rotatorWest => 'W';
}

// Path: operation.export.compactFileNames
class _Translations$operation$export$compactFileNames$nl extends Translations$operation$export$compactFileNames$en {
	_Translations$operation$export$compactFileNames$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gebruik compacte bestandsnamen';
	@override String get descriptionOn => 'Korte namen voor uploaders, zoals N0CALL@US-1234-20260727.adi';
	@override String get descriptionOff => 'Leesbare namen, zoals 2026-07-27 N0CALL at US-1234.adi';
}

// Path: operation.export.includePrivateData
class _Translations$operation$export$includePrivateData$nl extends Translations$operation$export$includePrivateData$en {
	_Translations$operation$export$includePrivateData$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Privégegevens opnemen';
	@override String get descriptionOn => 'Namen, adressen, e-mails, grids en notities worden opgenomen';
	@override String get descriptionOff => 'Namen, adressen, e-mails, grids en notities worden weggelaten';
	@override String get note => 'De volledige ADIF-export bevat altijd alles';
}

// Path: operation.export.stash
class _Translations$operation$export$stash$nl extends Translations$operation$export$stash$en {
	_Translations$operation$export$stash$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get needsEmailTitle => 'Voeg eerst een e-mailadres toe';
	@override String get needsEmailBody => 'Ham2K File Stash stuurt je bestanden naar het e-mailadres van je LoFi-account, en daarmee log je in op stash.ham2k.net. Je account heeft nog geen bevestigd adres — voeg het toe in Instellingen › Cloudsynchronisatie.';
	@override String get openSyncSettings => 'Cloudsynchronisatie openen';
	@override String get replaceTitle => 'Recente stash wordt vervangen';
	@override String replaceBody({required Object name}) => 'Je hebt “${name}” minder dan 6 uur geleden verstuurd en het is nog niet gedownload. Gratis accounts bewaren één stash tegelijk, dus als je nu verstuurt, wordt die vervangen.';
	@override String get replaceConfirm => 'Toch versturen';
	@override String get failedTitle => 'Kon niet versturen naar Ham2K File Stash';
	@override String get sentTitle => 'Verstuurd naar Ham2K File Stash';
	@override String retrieve({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'Je kunt dit bestand ophalen door **[stash.ham2k.net](https://stash.ham2k.net)** in een willekeurige browser te bezoeken.',
		other: 'Je kunt deze bestanden ophalen door **[stash.ham2k.net](https://stash.ham2k.net)** in een willekeurige browser te bezoeken.',
	);
	@override String get mayHaveArrived => 'Geen reactie van de stash — het bestand is mogelijk toch aangekomen. Kijk op stash.ham2k.net voordat je opnieuw verstuurt';
	@override String get notSent => 'niet verstuurd';
	@override String notArrived({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: 'Dit bestand is niet aangekomen:',
		other: 'Deze ${n} bestanden zijn niet aangekomen:',
	);
	@override String get emailOffer => 'Of, voor je gemak, kunnen we je een e-mail met een directe link sturen.';
	@override String get emailMe => 'Stuur mij een link per e-mail';
	@override String get emailSent => 'We hebben je een downloadlink per e-mail gestuurd.';
	@override String emailFailed({required Object error}) => 'Kon de e-mail niet versturen: ${error}';
	@override String get freeTier => 'Gratis accounts kunnen maar één stash tegelijk bewaren. Abonnees kunnen er zoveel bewaren als ze willen.';
	@override String sentStatus({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} bestand verstuurd naar Ham2K File Stash (stash.ham2k.net)',
		other: '${n} bestanden verstuurd naar Ham2K File Stash (stash.ham2k.net)',
	);
}

// Path: operation.export.push
class _Translations$operation$export$push$nl extends Translations$operation$export$push$en {
	_Translations$operation$export$push$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Synchroniseren & doorsturen naar diensten';
	@override String get pushOnlyTitle => 'Doorsturen naar diensten';
	@override String toSend({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} QSO te verzenden',
		other: '${n} QSO\'s te verzenden',
	);
	@override String toDelete({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} te verwijderen',
		other: '${n} te verwijderen',
	);
	@override String toSendTo({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} QSO te verzenden naar ${destination}',
		other: '${n} QSO\'s te verzenden naar ${destination}',
	);
	@override String allSent({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} QSO verzonden',
		other: 'Alle ${n} QSO\'s verzonden',
	);
	@override String allSentTo({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} QSO verzonden naar ${destination}',
		other: 'Alle ${n} QSO\'s verzonden naar ${destination}',
	);
	@override String sentSoFar({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} QSO verzonden',
		other: '${n} QSO\'s verzonden',
	);
	@override String get nothingToSend => 'Niets te verzenden';
	@override String get done => 'Klaar';
	@override String pending({required Object count}) => '${count} in afwachting';
	@override String completed({required Object count}) => '${count} voltooid';
	@override String get button => 'Doorsturen';
	@override String buttonFor({required Object name}) => 'Doorsturen: ${name}';
	@override String progress({required Object done, required Object total}) => '${done} van ${total} doorsturen…';
	@override String failed({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count,
		one: '${n} mislukt: ${error}',
		other: '${n} mislukt, de eerste: ${error}',
	);
	@override String pushFailed({required Object error}) => 'Doorsturen mislukt: ${error}';
	@override String get timedOut => 'De dienst deed er te lang over om te antwoorden, dus het doorsturen is gestopt. Stuur opnieuw door om het af te ronden.';
	@override String loadFailed({required Object error}) => 'Kon de diensten niet controleren: ${error}';
	@override String get checkFailed => 'Kon niet controleren';
	@override String get review => 'Bekijken';
	@override String reviewFor({required Object name}) => 'Bekijk de QSO\'s die ${name} niet heeft aangenomen';
	@override String get reviewNotKept => 'Door een onverwachte oorzaak kon de lijst met fouten en andere problemen niet worden opgesteld. Stuur opnieuw door om het nog eens te proberen.';
}

// Path: operation.spots.continents
class _Translations$operation$spots$continents$nl extends Translations$operation$spots$continents$en {
	_Translations$operation$spots$continents$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get af => 'Afrika';
	@override String get as => 'Azië';
	@override String get eu => 'Europa';
	@override String get na => 'Noord-Amerika';
	@override String get oc => 'Oceanië';
	@override String get sa => 'Zuid-Amerika';
	@override String get an => 'Antarctica';
}

// Path: operation.spots.filters
class _Translations$operation$spots$filters$nl extends Translations$operation$spots$filters$en {
	_Translations$operation$spots$filters$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Spots filteren';
	@override String get band => 'Band';
	@override String get mode => 'Mode';
	@override String get age => 'Ouderdom';
	@override String get sources => 'Bronnen';
	@override String get continent => 'Continent';
	@override String get sorting => 'Sortering';
	@override String get sortByTime => 'Op spottijd';
	@override String get sortByFrequency => 'Op frequentie';
	@override String get sortByWanted => 'Meest gezocht';
	@override String get groupByBand => 'Groeperen per band';
	@override String get groupCallsWithNotes => 'Roepnamen met notities groeperen';
	@override String get alertingOnly => 'Alleen spots met meldingen';
	@override String get sourceNoReply => 'Geen reactie';
	@override String get sourceError => 'Fout';
	@override String get sourceLocal => 'Hier ingevoerd';
}

// Path: operation.spots.logConflict
class _Translations$operation$spots$logConflict$nl extends Translations$operation$spots$logConflict$en {
	_Translations$operation$spots$logConflict$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Logpaneel is in gebruik';
	@override String get editingBody => 'Je bewerkt een gelogd QSO. Deze spot in plaats daarvan loggen, of teruggaan en de bewerking afmaken?';
	@override String get composingBody => 'Je bent begonnen met het invoeren van een QSO. Deze spot in plaats daarvan loggen, of teruggaan en afmaken wat je aan het typen was?';
	@override String get goBack => 'Teruggaan';
	@override String get clearAndLog => 'Wissen en spot loggen';
}

// Path: settings.logging.leftieMode
class _Translations$settings$logging$leftieMode$nl extends Translations$settings$logging$leftieMode$en {
	_Translations$settings$logging$leftieMode$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Linkshandige modus';
	@override String get descriptionOn => 'Gebruikt de indeling voor linkshandigen';
	@override String get descriptionOff => 'Gebruikt de indeling voor rechtshandigen';
}

// Path: settings.logging.countryFlags
class _Translations$settings$logging$countryFlags$nl extends Translations$settings$logging$countryFlags$en {
	_Translations$settings$logging$countryFlags$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vlaggen van landen';
	@override String get dx => 'Toon alleen voor DX-QSO\'s';
	@override String get all => 'Toon vlaggen voor alle QSO\'s';
	@override String get none => 'Toon geen vlaggen';
}

// Path: settings.logging.countryFlagsDescription
class _Translations$settings$logging$countryFlagsDescription$nl extends Translations$settings$logging$countryFlagsDescription$en {
	_Translations$settings$logging$countryFlagsDescription$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get dx => 'Vlaggen worden alleen getoond voor DX-QSO\'s';
	@override String get all => 'Vlaggen worden getoond voor alle QSO\'s';
	@override String get none => 'Er worden geen vlaggen getoond';
}

// Path: settings.logging.suggestDefaultOperator
class _Translations$settings$logging$suggestDefaultOperator$nl extends Translations$settings$logging$suggestDefaultOperator$en {
	_Translations$settings$logging$suggestDefaultOperator$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Stel operator voor';
	@override String get descriptionOn => 'Stelt je roepnaam voor als operator wanneer een activatie onder een andere stationsroepnaam loopt';
	@override String get descriptionOff => 'Laat de operator leeg tenzij je die zelf invult';
}

// Path: settings.logging.showBearing
class _Translations$settings$logging$showBearing$nl extends Translations$settings$logging$showBearing$en {
	_Translations$settings$logging$showBearing$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Toon peiling';
	@override String get descriptionOn => 'Toont de geschatte peiling naar het station';
	@override String get descriptionOff => 'Toont geen peilingsinformatie';
}

// Path: settings.logging.showReverseBearing
class _Translations$settings$logging$showReverseBearing$nl extends Translations$settings$logging$showReverseBearing$en {
	_Translations$settings$logging$showReverseBearing$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ook tegenpeiling tonen';
	@override String get descriptionOn => 'Toont ook de peiling vanaf het station, als "45° / 225°"';
	@override String get descriptionOff => 'Toont alleen de peiling naar het station';
}

// Path: settings.logging.swapLoggingFields
class _Translations$settings$logging$swapLoggingFields$nl extends Translations$settings$logging$swapLoggingFields$en {
	_Translations$settings$logging$swapLoggingFields$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Wissel logvelden om';
	@override String get oursFirst => 'Onze eerst';
	@override String get theirsFirst => 'Hun eerst';
	@override String get byStyle => 'Volgens Run / S&P';
}

// Path: settings.logging.swapLoggingFieldsDescription
class _Translations$settings$logging$swapLoggingFieldsDescription$nl extends Translations$settings$logging$swapLoggingFieldsDescription$en {
	_Translations$settings$logging$swapLoggingFieldsDescription$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get oursFirst => 'Toont altijd eerst onze velden';
	@override String get theirsFirst => 'Toont altijd eerst hun velden';
	@override String get byStyle => 'Toont hun velden eerst tijdens S&P';
}

// Path: settings.logging.trackOpStyle
class _Translations$settings$logging$trackOpStyle$nl extends Translations$settings$logging$trackOpStyle$en {
	_Translations$settings$logging$trackOpStyle$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Houd Run / S&P-werkwijze bij';
	@override String get never => 'Nooit';
	@override String get keyer => 'Bij gebruik van een keyer';
	@override String get always => 'Altijd';
}

// Path: settings.logging.trackOpStyleDescription
class _Translations$settings$logging$trackOpStyleDescription$nl extends Translations$settings$logging$trackOpStyleDescription$en {
	_Translations$settings$logging$trackOpStyleDescription$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get never => 'Houdt niet bij of je Run of S&P werkt';
	@override String get keyer => 'Houdt het bij zodra je in een activatie een bericht seint, of zelf Run of S&P kiest';
	@override String get always => 'Houdt bij of je Run of S&P werkt, en legt het bij elk QSO vast';
}

// Path: settings.logging.alwaysShowStyle
class _Translations$settings$logging$alwaysShowStyle$nl extends Translations$settings$logging$alwaysShowStyle$en {
	_Translations$settings$logging$alwaysShowStyle$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Toon Run/S&P-indicator altijd';
	@override String get descriptionOn => 'Toont het bij Run en bij S&P';
	@override String get descriptionOff => 'Toont het alleen bij Run';
}

// Path: settings.logging.autoAdvanceFields
class _Translations$settings$logging$autoAdvanceFields$nl extends Translations$settings$logging$autoAdvanceFields$en {
	_Translations$settings$logging$autoAdvanceFields$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Velden automatisch doorschuiven';
	@override String get description => 'Gaat automatisch naar het volgende veld als de waarde volledig is, alleen bij sommige velden (gemarkeerd met *)';
}

// Path: settings.logging.defaultReport
class _Translations$settings$logging$defaultReport$nl extends Translations$settings$logging$defaultReport$en {
	_Translations$settings$logging$defaultReport$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Standaardrapport — fonie';
	@override String get description => 'Gebruikt als Verzonden of Ontvangen leeg blijft bij SSB, FM of AM';
}

// Path: settings.logging.defaultReportCW
class _Translations$settings$logging$defaultReportCW$nl extends Translations$settings$logging$defaultReportCW$en {
	_Translations$settings$logging$defaultReportCW$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Standaardrapport — CW en digitaal';
	@override String get description => 'Gebruikt als Verzonden of Ontvangen leeg blijft bij CW, RTTY en andere digitale modes';
}

// Path: settings.logging.defaultReportFT8
class _Translations$settings$logging$defaultReportFT8$nl extends Translations$settings$logging$defaultReportFT8$en {
	_Translations$settings$logging$defaultReportFT8$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Standaardrapport — FT8 en weak-signal-modes';
	@override String get description => 'Gebruikt als Verzonden of Ontvangen leeg blijft bij FT8, FT4, JS8, Q65 en de JT-modes';
}

// Path: settings.logging.numbersRow
class _Translations$settings$logging$numbersRow$nl extends Translations$settings$logging$numbersRow$en {
	_Translations$settings$logging$numbersRow$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cijferrij';
	@override String get description => 'Toont een rij cijfertoetsen boven het toetsenbord tijdens het loggen';
}

// Path: settings.logging.numbersRowExtra
class _Translations$settings$logging$numbersRowExtra$nl extends Translations$settings$logging$numbersRowExtra$en {
	_Translations$settings$logging$numbersRowExtra$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Toets voor schuine streep en punt';
	@override String get description => 'Voegt een toets toe die past bij het veld: “/” voor roepnamen, “.” voor getallen';
}

// Path: settings.logging.numbersRowVibrate
class _Translations$settings$logging$numbersRowVibrate$nl extends Translations$settings$logging$numbersRowVibrate$en {
	_Translations$settings$logging$numbersRowVibrate$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Trillen bij toetsaanslag';
	@override String get description => 'Haptische feedback als je op een cijfertoets tikt';
}

// Path: settings.catServer.protocolOpts
class _Translations$settings$catServer$protocolOpts$nl extends Translations$settings$catServer$protocolOpts$en {
	_Translations$settings$catServer$protocolOpts$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get off => 'Uitgeschakeld';
	@override String get rigctld => 'Hamlib rigctld';
	@override String get flrig => 'flrig';
	@override String get hrd => 'Ham Radio Deluxe®';
	@override String get n3fjp => 'N3FJP';
}

// Path: settings.cluster.errors
class _Translations$settings$cluster$errors$nl extends Translations$settings$cluster$errors$en {
	_Translations$settings$cluster$errors$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get noCall => 'geen roepnaam van de operator om mee in te loggen';
	@override String get connectFailed => 'de node was niet bereikbaar';
	@override String get needsPassword => 'de node vraagt een wachtwoord en er is er geen opgeslagen';
	@override String get loginFailed => 'de node accepteerde de login niet';
	@override String get disconnected => 'de node heeft de verbinding gesloten';
	@override String get timeout => 'de node antwoordde niet';
	@override String get off => 'Verbinden met cluster staat uit';
}

// Path: settings.radio.units
class _Translations$settings$radio$units$nl extends Translations$settings$radio$units$en {
	_Translations$settings$radio$units$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get ms => 'ms';
	@override String get kHz => 'kHz';
	@override String get kHzPerSecond => 'kHz/s';
	@override String get hz => 'Hz';
}

// Path: settings.radio.pttKey
class _Translations$settings$radio$pttKey$nl extends Translations$settings$radio$pttKey$en {
	_Translations$settings$radio$pttKey$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Schakel PTT met toetsenbord';
	@override late final _Translations$settings$radio$pttKey$modes$nl modes = _Translations$settings$radio$pttKey$modes$nl._(_root);
	@override late final _Translations$settings$radio$pttKey$descriptions$nl descriptions = _Translations$settings$radio$pttKey$descriptions$nl._(_root);
	@override String get key => 'PTT-toets';
	@override String get pill => 'TX';
	@override String get transmitting => 'Zenden';
}

// Path: settings.radio.smartVfoSnap
class _Translations$settings$radio$smartVfoSnap$nl extends Translations$settings$radio$smartVfoSnap$en {
	_Translations$settings$radio$smartVfoSnap$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Slimme VFO-afronding';
	@override String get descriptionOn => 'Rondt de frequentie af op een logische stap nadat je stopt met draaien. Alleen spraakmodes.';
	@override String get descriptionOff => 'Blijft precies waar je hebt afgestemd.';
}

// Path: settings.radio.snapDebounce
class _Translations$settings$radio$snapDebounce$nl extends Translations$settings$radio$snapDebounce$en {
	_Translations$settings$radio$snapDebounce$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Slimme afronding: wachttijd';
	@override String get description => 'Hoe lang de afstemknop stil moet staan voordat de frequentie wordt afgerond. Korter voelt direct; langer laat ruimte voor een trage beweging.';
}

// Path: settings.radio.snapLongMove
class _Translations$settings$radio$snapLongMove$nl extends Translations$settings$radio$snapLongMove$en {
	_Translations$settings$radio$snapLongMove$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Slimme afronding: lange beweging';
	@override String get description => 'Draai minstens zo ver en de frequentie wordt afgerond op een hele kHz, hoe langzaam je ook eindigde.';
}

// Path: settings.radio.snapMinMove
class _Translations$settings$radio$snapMinMove$nl extends Translations$settings$radio$snapMinMove$en {
	_Translations$settings$radio$snapMinMove$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Slimme afronding: kleinste beweging';
	@override String get description => 'Draai minder dan dit en de frequentie wordt niet afgerond, zodat fijnafstemming ongemoeid blijft.';
}

// Path: settings.radio.snapMinSpeed
class _Translations$settings$radio$snapMinSpeed$nl extends Translations$settings$radio$snapMinSpeed$en {
	_Translations$settings$radio$snapMinSpeed$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Slimme afronding: traagste beweging';
	@override String get description => 'Draai langzamer dan dit en de frequentie wordt niet afgerond, tenzij het een lange beweging was.';
}

// Path: settings.radio.enterSends
class _Translations$settings$radio$enterSends$nl extends Translations$settings$radio$enterSends$en {
	_Translations$settings$radio$enterSends$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get pillOff => 'ESM uit';
	@override String get pillRun => 'ESM Run';
	@override String get pillSp => 'ESM S&P';
	@override String get field => 'Enter verzendt berichten';
	@override String get off => 'Uit';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
	@override String semantics({required Object state}) => 'Enter verzendt berichten: ${state}. Tik om te wijzigen.';
}

// Path: settings.radio.keyerSpeed
class _Translations$settings$radio$keyerSpeed$nl extends Translations$settings$radio$keyerSpeed$en {
	_Translations$settings$radio$keyerSpeed$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Keyersnelheid';
	@override String get unit => 'WPM';
	@override String pill({required Object wpm}) => '${wpm} wpm';
}

// Path: settings.radio.cwMessages
class _Translations$settings$radio$cwMessages$nl extends Translations$settings$radio$cwMessages$en {
	_Translations$settings$radio$cwMessages$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'CW-keyerberichten';
	@override String get notSupported => 'De huidige radio ondersteunt geen CW-sleutelen';
	@override String key({required Object n}) => 'M${n}';
	@override String messageTitle({required Object n}) => 'Bericht ${n}';
	@override String get labelField => 'Label';
	@override String labelKey({required Object n}) => 'Label F${n}';
	@override String get details => 'Details';
	@override String get empty => '(leeg)';
	@override String get sets => 'Berichtenset';
	@override String get setDefault => 'Standaard';
	@override String get setPota => 'POTA';
	@override String get setEsm => 'ESM-berichten';
	@override String get setSaved => 'Mijn berichten';
	@override String get setsTitle => 'CW-berichtensets';
	@override String get manageSets => 'Beheer CW-sets…';
	@override String get fileLabel => 'Ham2K CW-berichtenset';
	@override String get fileStem => 'CW-berichten';
	@override String get repeat => 'Herhaal bericht 1';
	@override String get repeatShort => 'Herhaal M1';
	@override String get cooldown => 'Pauze vóór herhaling';
	@override String cooldownSeconds({required Object n}) => '${n} seconden';
	@override String get repeatWait => 'Herhalen';
	@override String get keyboard => 'Typ om te verzenden';
	@override String get keyboardField => 'Typ om te verzenden';
	@override String get help => 'Help';
	@override String get helpTitle => 'CW-berichten schrijven';
	@override String get helpIntro => 'Berichten kunnen sjablonen met de volgende waarden gebruiken:';
	@override String get helpOpCall => 'Je roepnaam';
	@override String get helpQsoCall => 'Hun roepnaam — in een //-stapel de roepnaam die gelogd wordt';
	@override String get helpQsoFullCall => 'Hun roepnaam, als er een geldige roepnaam is; leeg bij een gedeeltelijke';
	@override String get helpQsoPartial => 'Een gedeeltelijke roepnaam; leeg als er een volledige geldige roepnaam is';
	@override String get helpQsoNextCall => 'In een //-stapel de roepnaam die hierna voor het loggen wordt geselecteerd, als er een geldige volledige roepnaam is';
	@override String get helpQsoNextPartial => 'In een //-stapel de volgende gedeeltelijke roepnaam na het loggen van het huidige QSO';
	@override String get helpQsoName => 'Hun voornaam, zoals getypt of anders uit de opzoeking';
	@override String get helpQsoState => 'Hun staat, zoals getypt of anders uit de opzoeking';
	@override String get helpKeyerMsg => 'Bericht 1 zoals het verzonden zou worden, binnen een ander bericht. Geldig voor berichten 1 tot en met 8';
	@override String get helpQsoRst => 'Het rapport dat je verzendt';
	@override String get helpQsoSerial => 'Je volgnummer, in een contest waarin dat wordt verzonden';
	@override String get helpPad => 'Vult aan met nullen tot zoveel cijfers: 7 wordt verzonden als 007';
	@override String get helpCut => 'Afgekorte cijfers, T voor 0 en N voor 9: 599 wordt verzonden als 5NN';
	@override String get helpCutDigits => 'Kiest de af te korten cijfers, tussen aanhalingstekens — 0 is T, 1 is A, 5 is E, 9 is N';
	@override String get helpFullExample => 'Volledig voorbeeld:';
	@override String get helpExample => 'Verzendt W1AW 5NN TT7';
	@override String get helpEsmIntro => 'Met Enter verzendt berichten aan, seint Enter berichten via hun functietoets, zoals N1MM doet. De set ESM-berichten begint met deze:';
	@override String get helpEsmCq => 'Bij Run roept Enter met een leeg roepnaamveld CQ';
	@override String get helpEsmExchange => 'Je uitwisseling: na hun roepnaam bij Run, nadat ze antwoorden bij S&P';
	@override String get helpEsmThanks => 'Bedankt, zodra het QSO gelogd is: qso is het QSO zoals gelogd, next het volgende';
	@override String get helpEsmMyCall => 'Bij S&P je roepnaam aan het station dat je beantwoordt';
	@override String get helpEsmHisCall => 'Bij Run hun roepnaam vóór je uitwisseling';
	@override String get helpEsmAgain => 'Vraagt opnieuw als er niets van hun uitwisseling is opgenomen';
	@override String get helpEsmStackThanks => 'Voorgestelde F3 voor //-stapels: bedankt, roept dan het volgende gestapelde station en verzendt je uitwisseling, of vraagt een gedeeltelijke roepnaam terug (TU KR?); als er niets over is, alleen TU';
}

// Path: settings.radio.keyerControl
class _Translations$settings$radio$keyerControl$nl extends Translations$settings$radio$keyerControl$en {
	_Translations$settings$radio$keyerControl$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get label => 'Keyer';
	@override String get cw => 'WPM';
	@override String cwSpeed({required Object wpm}) => '${wpm} WPM';
	@override String get voice => 'Spraak';
}

// Path: settings.radio.voiceMessages
class _Translations$settings$radio$voiceMessages$nl extends Translations$settings$radio$voiceMessages$en {
	_Translations$settings$radio$voiceMessages$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Spraakkeyerberichten';
	@override String get notSupported => 'De huidige radio ondersteunt geen spraakberichten';
	@override String key({required Object n}) => 'M${n}';
	@override String message({required Object n}) => 'Bericht ${n}';
	@override String messageTitle({required Object n}) => 'Spraakgeheugen ${n}';
	@override String get labelField => 'Label';
	@override String labelKey({required Object n}) => 'Label spraakgeheugen ${n}';
	@override String durationSeconds({required Object n}) => '${n} s';
	@override String get emptyOnRadio => 'Leeg';
	@override String get notMeasured => 'Onbekende lengte';
	@override String get recordButton => 'Opnemen';
	@override String get stopButton => 'Stoppen';
	@override String get repeat => 'Herhaal bericht 1';
	@override String recordHelpTitle({required Object model}) => 'Notities bij ${model}:';
	@override String namedOnDevice({required Object device}) => 'Deze geheugens staan in de radio van ${device}. Hun namen en lengtes horen bij dat apparaat.';
	@override String get namedOnRadio => 'Opgeslagen in de radio, waar de andere clients het ook zien.';
	@override String get recordHelpYaesuDvs => 'Wacht op de [REC]-indicator op de radio, houd dan de PTT-knop ingedrukt en neem je bericht op. Beëindig de opname door hier in de app op STOP te drukken voordat je de PTT loslaat, om ongewenste klikken te voorkomen.';
	@override String get recordHelpFt891 => 'Wacht tot de [REC]-indicator minstens vier keer knippert, houd dan de PTT-knop ingedrukt en neem je bericht op. Beëindig de opname door hier in de app op STOP te drukken voordat je de PTT loslaat, om ongewenste klikken te voorkomen.';
	@override String get recordHelpK3 => 'Stel de MIC-gain zo in dat spraakpieken 5 ALC-streepjes geven. Druk op REC (nooit PTT), dan M1–M4, spreek, en druk op REC om te stoppen. Houd REC ingedrukt om te wisselen tussen de twee banken van de radio.';
	@override String get pill => 'Spraak';
	@override String play({required Object n}) => 'Speel geheugen ${n} af';
	@override String get stop => 'Stoppen';
	@override String record({required Object n}) => 'Neem geheugen ${n} op';
	@override String get stopRecording => 'Stop de opname';
	@override String get playing => 'Afspelen…';
	@override String get recording => 'Opnemen…';
	@override String recordingMemory({required Object label}) => 'Opnemen ${label}';
	@override String get doubtful => 'Heeft de radio het afgespeeld? Hij meldde meteen dat hij inactief was.';
	@override String get recordOnRadio => 'Je moet de geheugens op de radio zelf opnemen.';
	@override String get sets => 'Berichtenset';
	@override String get soundFilesSet => 'Geluidsbestanden op deze computer';
	@override String get openFileButton => 'Open bestand';
	@override String deleteSetConfirm({required Object name}) => '${name} en de bijbehorende opnames verwijderen? Dit kan niet ongedaan worden gemaakt.';
	@override String get setsTitle => 'Spraakberichtensets';
	@override String get manageSets => 'Beheer spraaksets…';
	@override String get fileLabel => 'Ham2K spraakberichtenset';
	@override String get fileStem => 'Spraakberichten';
	@override String get output => 'Audio verzenden naar';
	@override String outputFor({required Object radio}) => 'Audio voor radio ${radio} verzenden naar';
	@override String get input => 'Opnemen van';
	@override String get outputRadio => 'Via het netwerk naar de radio verzenden';
	@override String get inputDefault => 'Systeemstandaard';
	@override String get pickDevice => 'Kies een geluidsapparaat';
	@override String deviceMissing({required Object name}) => '${name} (niet verbonden)';
	@override String get lead => 'Vertraging na PTT in';
	@override String get tail => 'Vertraging vóór PTT uit';
	@override String millis({required Object n}) => '${n} ms';
	@override String get listenButton => 'Luisteren';
	@override String get notRecorded => 'Niet opgenomen';
	@override String get unplayable => 'Kan dit bestand niet afspelen';
	@override String get problemNoOutput => 'Kies het geluidsapparaat dat audio naar de radio stuurt voordat je een bericht afspeelt.';
	@override String get problemOutputMissing => 'Het geluidsapparaat dat audio naar de radio stuurt is niet verbonden.';
	@override String get problemInputMissing => 'Het opnameapparaat is niet verbonden.';
	@override String get problemDeviceFailed => 'Het geluidsapparaat kon niet worden geopend.';
	@override String get problemNotRecorded => 'Dat bericht heeft nog geen opname.';
	@override String get problemRecordingSilent => 'Het opnameapparaat heeft geen geluid opgevangen, dus het bericht is ongewijzigd gelaten. Controleer de ingang, en of de app de microfoon mag gebruiken.';
	@override String get problemRadioAudioUnavailable => 'De radio neemt op dit moment geen audio van de app aan. Daarvoor is een netwerkverbinding met de radio nodig.';
	@override String get problemSourceRefused => 'De radio wilde zijn zendaudio niet naar de app omschakelen, dus het bericht is gestopt. Stel de radio in om de audio van de app uit te zenden.';
	@override String get problemCannotKey => 'Deze radio kan niet via CAT op zenden worden gezet, dus de computer kan er geen berichten op afspelen.';
	@override String get problemUnplayable => 'Het bestand van dat bericht is geen geluidsbestand dat de app kan afspelen. Gebruik een WAV-, FLAC- of MP3-bestand, of neem het opnieuw op.';
	@override String get problemRecordingFailed => 'De opname is afgebroken, dus het bericht is ongewijzigd gelaten. Controleer of het opnameapparaat nog verbonden is en of er ruimte op de schijf is.';
	@override String get problemFileFailed => 'De opname kon niet op de plek van het bericht worden opgeslagen, dus het bericht is ongewijzigd gelaten.';
	@override String problemWordsMissing({required Object words}) => 'Dat bericht heeft woorden nodig die je nog niet hebt opgenomen: ${words}.';
	@override String problemTemplateFailed({required Object error}) => 'Het sjabloon van dat bericht heeft een probleem: ${error}';
	@override String get problemNoOperation => 'Berichten met je eigen woorden worden afgespeeld in een activatie of in Jagen, waar een QSO is om ze voor uit te spreken.';
	@override String get problemNothingSaid => 'Dat bericht zegt niets voor dit QSO.';
	@override String get templateField => 'Uitspreken met mijn woorden';
	@override String get templateHelp => 'Laat leeg om de opname af te spelen. Anders wordt het bericht uitgesproken met de woorden die je hebt opgenomen, per QSO ingevuld, met deze waarden:';
	@override String get help => 'Help';
	@override String get helpTitle => 'Berichten uitspreken met je eigen woorden';
	@override String get helpFullExample => 'Een volledig bericht:';
	@override String get helpExample => 'Hun roepnaam, hun rapport, en jouw opname van “QSL?”';
	@override String get playOnRadio => 'Speel af op radio';
	@override String get templateHelpCall => 'Hun roepnaam';
	@override String get templateHelpReport => 'Het rapport dat je hun geeft';
	@override String get templateHelpMessage => 'De opname van bericht 2, afgespeeld zoals opgenomen';
	@override String get voiced => 'Uitgesproken met je woorden';
	@override String willSay({required Object words}) => 'Zegt: ${words}';
	@override String willSayMissing({required Object words}) => 'Nog niet opgenomen: ${words}';
	@override String get previewNoOperation => 'Open een activatie om te zien wat het gaat zeggen.';
	@override String get wordsDescription => 'Gebruik je eigen stem voor roepnamen, cijfers en meer.';
}

// Path: settings.radio.voiceWords
class _Translations$settings$radio$voiceWords$nl extends Translations$settings$radio$voiceWords$en {
	_Translations$settings$radio$voiceWords$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Woordopnames';
	@override String get callField => 'Woorden voor operator';
	@override String get intro => 'Neem elk woord of cijfer drie keer op, snel achter elkaar, zoals je het in een roepnaam uitspreekt. Langere zinnen neem je maar één keer op. Neem extra opnames op, tot vijf, dan wisselen berichten ze af, zodat ze nooit twee keer hetzelfde klinken.';
	@override String get recordAnother => 'Neem er nog een op';
	@override String reading({required Object n}) => 'Opname ${n}';
	@override String takeOpening({required Object n}) => 'Eerste versie ${n}';
	@override String takeMiddle({required Object n}) => 'Middelste versie ${n}';
	@override String takeClosing({required Object n}) => 'Laatste versie ${n}';
	@override String get deleteReading => 'Verwijder opname';
	@override String deleteReadingTitle({required Object word}) => 'Deze opname van “${word}” verwijderen?';
	@override String get recordAll => 'Neem alles op';
	@override String get deleteAll => 'Verwijder alles';
	@override String deleteAllTitle({required Object call}) => 'Alle opnames voor ${call} verwijderen?';
	@override String get recordAllIntro => 'Lees elk woord voor zoals je dat in de ether zou doen en stop dan. Elk woord dat je zei wordt apart afgespeeld: accepteer het en ga door naar het volgende, of neem het opnieuw op.';
	@override String recordAllSet({required Object n, required Object missing, required Object total}) => 'Set ${n}: nog ${missing} van ${total} op te nemen';
	@override String get recordAllDone => 'Elk woord heeft alle vijf opnames van elke versie.';
	@override String get reRecord => 'Opnieuw opnemen (Backspace)';
	@override String get acceptNext => 'Volgende (Spatie)';
	@override String get recordSpace => 'Opnemen (Spatie)';
	@override String get stopSpace => 'Stoppen (Spatie)';
	@override String get skip => 'Overslaan';
	@override String get splitWordCount => 'Kon niet elk woord erin vinden. Lees het opnieuw, iets duidelijker.';
	@override String recordingOne({required Object word}) => 'Zeg “${word} ${word} ${word}” en druk dan op Stoppen.';
	@override String recordingOnce({required Object words}) => 'Zeg “${words}” en druk dan op Stoppen.';
	@override String get notRecorded => 'Niet opgenomen';
	@override String get addPhrase => 'Voeg zin toe';
	@override String get phraseField => 'Zin, zoals je die in een bericht schrijft';
	@override String get deletePhrase => 'Verwijder zin';
	@override String get tryField => 'Probeer te zeggen';
	@override String get pauseLetters => 'Pauze tussen letters';
	@override String get pauseWords => 'Pauze tussen woorden';
	@override String pauseValue({required Object ms}) => '${ms} ms';
	@override String get speed => 'Snelheid';
	@override String speedValue({required Object speed}) => '${speed}×';
	@override String get advancedSettings => 'Geavanceerde instellingen';
	@override String get splitSilent => 'De opname bevat geen geluid.';
	@override String get splitNotThreeTakes => 'Kon geen drie versies vinden. Zeg het woord drie keer snel achter elkaar en probeer het opnieuw.';
	@override String get splitLineCount => 'Kon niet elk woord in de opname terugvinden. Lees elk woord drie keer, met een adempauze tussen de woorden.';
	@override String get splitLinesTooClose => 'Kon de woorden niet uit elkaar houden. Laat een langere adempauze tussen de woorden.';
}

// Path: settings.radio.avoidZeroBeat
class _Translations$settings$radio$avoidZeroBeat$nl extends Translations$settings$radio$avoidZeroBeat$en {
	_Translations$settings$radio$avoidZeroBeat$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vermijd zero-beat op spots';
	@override String get descriptionOn => 'Met een verbonden radio wordt een paar Hz naast een CW-spot afgestemd, zodat niet iedereen die reageert op dezelfde toon roept.';
	@override String get descriptionOff => 'Stemt precies af op de gespotte frequentie.';
}

// Path: settings.radio.zeroBeatRange
class _Translations$settings$radio$zeroBeatRange$nl extends Translations$settings$radio$zeroBeatRange$en {
	_Translations$settings$radio$zeroBeatRange$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zero-beat: vermijdingsbereik';
	@override String get description => 'Hoe ver naast de gespotte frequentie je uitkomt, aan beide kanten. De afwijking is nooit bijna nul — dan zou het weer zero-beat zijn.';
}

// Path: settings.map.style
class _Translations$settings$map$style$nl extends Translations$settings$map$style$en {
	_Translations$settings$map$style$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kaartstijl';
}

// Path: settings.map.showCallsigns
class _Translations$settings$map$showCallsigns$nl extends Translations$settings$map$showCallsigns$en {
	_Translations$settings$map$showCallsigns$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Toon roepnamen';
	@override String get description => 'Elk QSO is een label met de roepnaam, in de kleur van de band';
}

// Path: settings.map.showGrayline
class _Translations$settings$map$showGrayline$nl extends Translations$settings$map$showGrayline$en {
	_Translations$settings$map$showGrayline$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Toon grayline';
	@override String get description => 'Kleurt de nachtzijde van de aarde donker, met de schemering als verloop';
}

// Path: settings.map.movement
class _Translations$settings$map$movement$nl extends Translations$settings$map$movement$en {
	_Translations$settings$map$movement$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kaartbewegingen';
	@override String get zoomLine => 'Zoom in op de lijn van het huidige QSO';
	@override String get zoomLocation => 'Zoom in op de locatie van het huidige QSO';
	@override String get centerLine => 'Centreer op de lijn van het huidige QSO';
	@override String get centerLocation => 'Centreer op de locatie van het huidige QSO';
	@override String get none => 'Kaartweergave niet wijzigen';
}

// Path: settings.map.framing
class _Translations$settings$map$framing$nl extends Translations$settings$map$framing$en {
	_Translations$settings$map$framing$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kaartuitsnede';
	@override String get allQsos => 'Toon alle QSO\'s in beeld';
	@override String get country => 'Pas ons land in beeld';
	@override String get continent => 'Pas ons continent in beeld';
	@override String get world => 'Toon de hele wereld';
	@override String get none => 'Kaartweergave niet wijzigen';
}

// Path: settings.map.styleOpts
class _Translations$settings$map$styleOpts$nl extends Translations$settings$map$styleOpts$en {
	_Translations$settings$map$styleOpts$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get automatic => 'Automatisch';
	@override String get liberty => 'Liberty';
	@override String get bright => 'Bright';
	@override String get positron => 'Positron';
	@override String get voyager => 'Voyager';
	@override String get darkMatter => 'Dark Matter';
}

// Path: settings.privacy.shareAppData
class _Translations$settings$privacy$shareAppData$nl extends Translations$settings$privacy$shareAppData$en {
	_Translations$settings$privacy$shareAppData$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Deel appgebruiksgegevens';
	@override String get descriptionOn => 'Helpt ons de app te verbeteren door gebruiks-, configuratie-, crash- en prestatiegegevens te delen';
	@override String get descriptionOff => 'Appgebruiksgegevens blijven privé.\nHet Ham2K-team kan crashes of andere problemen niet detecteren.';
}

// Path: settings.privacy.shareOpData
class _Translations$settings$privacy$shareOpData$nl extends Translations$settings$privacy$shareOpData$en {
	_Translations$settings$privacy$shareOpData$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get title => 'Deel activatiegegevens';
	@override String get descriptionOn => 'Deelt bepaalde activatiegegevens openbaar en met andere gebruikers';
	@override String get descriptionOff => 'Activatiegegevens blijven privé';
}

// Path: settings.station.models
class _Translations$settings$station$models$nl extends Translations$settings$station$models$en {
	_Translations$settings$station$models$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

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
	@override String get yaesuGeneric => 'Yaesu - Algemeen';
	@override String get icomGeneric => 'Icom - Algemeen';
	@override String get kenwoodGeneric => 'Kenwood - Algemeen';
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
	@override String get elecraftGeneric => 'Elecraft - Algemeen';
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
	@override String get rigctld => 'Radio bestuurd via rigctld';
	@override String get rigctldNodeName => 'Mijn radio (via rigctld)';
	@override String get flrig => 'Radio bestuurd via flrig';
	@override String get flrigNodeName => 'Mijn radio (via flrig)';
	@override String get hrd => 'Radio bestuurd via Ham Radio Deluxe®';
	@override String get hrdNodeName => 'Mijn radio (via HRD)';
	@override String get n3fjp => 'Radio bestuurd via N3FJP';
	@override String get n3fjpNodeName => 'Mijn radio (via N3FJP)';
	@override String get commander => 'Radio bestuurd via DXLab Commander';
	@override String get commanderNodeName => 'Mijn radio (via Commander)';
	@override String get antenna => 'Antenne';
	@override String get key => 'CW-seinsleutel';
	@override String get midiController => 'MIDI-controller';
	@override String get winkeyer => 'WinKeyer';
	@override String get nmeaGps => 'GPS-ontvanger';
	@override String get gpsd => 'gpsd';
	@override String get placeholderRadio => 'Gesimuleerde radio';
	@override String get placeholderRadioNodeName => 'Gesimuleerde radio';
	@override String get simulatedRotator => 'Gesimuleerde rotor';
	@override String get simulatedSwitch => 'Gesimuleerde antenneschakelaar';
	@override String get antennaGenius => '4O3A Antenna Genius';
	@override String get sierraCoax => 'Sierra Radio CX-1 Coax Switch';
	@override String get gs232a => 'Yaesu GS-232A-rotorinterface';
	@override String get pstRotator => 'PstRotator (UDP-besturing)';
	@override String get buddihex => 'BuddiHex-mastrotor (MastWerks)';
	@override String get rotctld => 'Hamlib rotctld';
	@override String get everywareServer => 'Green Heron Everyware-server';
	@override String get everywareRotor => 'Green Heron Everyware-rotor';
	@override String get everywareSwitch => 'Green Heron Everyware-schakelaar';
	@override String get everywareDirectional => 'Green Heron Everyware-richtingschakelaar';
	@override String get otrsp => 'SO2R-schakelaar (OTRSP)';
	@override String get rigSelectPro => 'DX Engineering RigSelect Pro';
	@override String get ycccSo2r => 'YCCC SO2R Box';
	@override String get so2rduino => 'SO2Rduino';
	@override String get rtlSdr => 'RTL-SDR';
	@override String get nesdr => 'Nooelec NESDR';
	@override String get sdrplay => 'SDRplay RSP';
	@override String get airspy => 'Airspy R2 / Mini';
	@override String get airspyHf => 'Airspy HF+';
	@override String get spyServer => 'SpyServer (elke ontvanger)';
	@override String get speExpert => 'SPE Expert 1.3K-FA, 1.5K-FA, 2K-FA';
	@override String get speExpertNode => 'SPE Expert';
}

// Path: settings.station.transports
class _Translations$settings$station$transports$nl extends Translations$settings$station$transports$en {
	_Translations$settings$station$transports$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get network => 'Netwerk/wifi';
	@override String get networkListen => 'Netwerk/wifi (inkomend)';
	@override String get tci => 'TCI';
	@override String get secureNetwork => 'Beveiligd netwerk/wifi';
	@override String get usbSerial => 'USB-serieel';
	@override String get wifi => 'Netwerk/wifi';
	@override String get bluetoothSerial => 'Bluetooth-serieel';
	@override String get bleSerial => 'Bluetooth LE';
	@override String get serialTcp => 'Serieel via TCP';
	@override String get placeholder => 'Plaatshouder';
	@override String get usb => 'USB';
	@override String get everywareServer => 'Via zijn Everyware-server';
}

// Path: settings.station.systemLocation
class _Translations$settings$station$systemLocation$nl extends Translations$settings$station$systemLocation$en {
	_Translations$settings$station$systemLocation$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get windows => 'Windows-locatieservices';
	@override String get macos => 'macOS-locatievoorzieningen';
	@override String get linux => 'Linux-locatiediensten';
	@override String get browser => 'Browserlocatie';
	@override String get device => 'Apparaatlocatie';
}

// Path: settings.station.antennaTypes
class _Translations$settings$station$antennaTypes$nl extends Translations$settings$station$antennaTypes$en {
	_Translations$settings$station$antennaTypes$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get dipole => 'Dipool';
	@override String get vertical => 'Verticaal';
	@override String get yagiBeam => 'Yagi / Beam';
	@override String get loop => 'Loop';
	@override String get longWire => 'Langdraad / EFHW';
	@override String get otherType => 'Andere';
}

// Path: settings.station.keyTypes
class _Translations$settings$station$keyTypes$nl extends Translations$settings$station$keyTypes$en {
	_Translations$settings$station$keyTypes$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get straight => 'Rechte seinsleutel';
	@override String get sideswiper => 'Sideswiper';
	@override String get bug => 'Bug (mechanisch halfautomatisch)';
	@override String get fullyAutomatic => 'Volautomatische keyer';
	@override String get singlePaddle => 'Enkele paddle';
	@override String get dualPaddle => 'Dubbele paddle';
	@override String get computerDriven => 'Computergestuurd';
	@override String get otherType => 'Andere';
}

// Path: settings.station.midi
class _Translations$settings$station$midi$nl extends Translations$settings$station$midi$en {
	_Translations$settings$station$midi$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get name => 'Naam';
	@override String get device => 'Apparaat';
	@override String get deviceNone => 'Kies een apparaat';
	@override String deviceMissing({required Object name}) => '${name} (niet verbonden)';
	@override String get statusConnected => 'Verbonden';
	@override String get statusWaiting => 'Niet verbonden — sluit hem aan of zet hem aan';
	@override String get statusNoDevice => 'Kies welk apparaat deze controller is';
	@override String get statusUnavailable => 'MIDI is niet beschikbaar op dit apparaat';
	@override String statusFailed({required Object message}) => 'Kon het niet openen: ${message}';
	@override String get lastMessage => 'Laatste bericht';
	@override String get lastNone => 'Beweeg een bedieningselement om te zien wat het verzendt';
	@override String get notMapped => 'niet toegewezen';
	@override String shortcut({required Object command}) => 'sneltoets ${command}';
	@override String get sectionRadioA => 'Radio A';
	@override String get sectionRadioB => 'Radio B';
	@override String get radioBNeedsSo2r => 'De bedieningselementen van radio B werken alleen als SO2R aan staat.';
	@override String get sectionKeying => 'Berichten';
	@override String get learn => 'Leren';
	@override String get learning => 'Beweeg een bedieningselement…';
	@override String get clear => 'Wissen';
	@override String get unmapped => '—';
	@override String get needsButton => 'Vereist een knop of pad — probeer een andere';
	@override String get needsEncoder => 'Vereist een draaiknop die CC verzendt — probeer een andere';
	@override String get needsFader => 'Vereist een draaiknop of schuifregelaar — probeer een andere';
	@override String get coding => 'Codering';
	@override late final _Translations$settings$station$midi$codings$nl codings = _Translations$settings$station$midi$codings$nl._(_root);
	@override String get step => 'Stap';
	@override String get stepCw => 'CW-stap';
	@override String get pttHold => 'Ingedrukt houden';
	@override String get pttToggle => 'Wisselen';
	@override String get pttMode => 'PTT-modus';
	@override String settingsFor({required Object target}) => 'Instellingen ${target}';
	@override late final _Translations$settings$station$midi$control$nl control = _Translations$settings$station$midi$control$nl._(_root);
	@override late final _Translations$settings$station$midi$targets$nl targets = _Translations$settings$station$midi$targets$nl._(_root);
	@override late final _Translations$settings$station$midi$ignored$nl ignored = _Translations$settings$station$midi$ignored$nl._(_root);
}

// Path: settings.station.amplifierWarnings
class _Translations$settings$station$amplifierWarnings$nl extends Translations$settings$station$amplifierWarnings$en {
	_Translations$settings$station$amplifierWarnings$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get amplifierAlarm => 'Eindtrapalarm';
	@override String get noAntenna => 'Geen antenne gekozen';
	@override String get antennaSwr => 'Hoge antenne-SWR';
	@override String get noBand => 'Geen geldige band';
	@override String get powerLimit => 'Vermogenslimiet overschreden';
	@override String get overheating => 'Oververhitting';
	@override String get tunerUnavailable => 'Tuner niet beschikbaar';
	@override String get tuningWithoutPower => 'Afstemmen zonder vermogen';
	@override String get tunerBypassed => 'Tuner overbrugd';
	@override String get heldByRemote => 'Op afstand aan gehouden';
	@override String get combinerOverheating => 'Combiner oververhit';
	@override String get combinerFault => 'Combinerstoring';
	@override String get generic => 'Waarschuwing';
}

// Path: settings.station.amplifierAlarms
class _Translations$settings$station$amplifierAlarms$nl extends Translations$settings$station$amplifierAlarms$en {
	_Translations$settings$station$amplifierAlarms$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get swr => 'SWR boven de limiet';
	@override String get protection => 'Beveiliging aangesproken';
	@override String get overdrive => 'Ingang overstuurd';
	@override String get overheating => 'Oververhitting';
	@override String get combinerFault => 'Combinerstoring';
	@override String get generic => 'Aangesproken';
}

// Path: operation.layout.panels.weatherConditions
class _Translations$operation$layout$panels$weatherConditions$nl extends Translations$operation$layout$panels$weatherConditions$en {
	_Translations$operation$layout$panels$weatherConditions$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get unknown => 'Onbekend';
	@override String get sunny => 'Zonnig';
	@override String get clear => 'Helder';
	@override String get mainlySunny => 'Overwegend zonnig';
	@override String get mainlyClear => 'Overwegend helder';
	@override String get partlyCloudy => 'Half bewolkt';
	@override String get cloudy => 'Bewolkt';
	@override String get foggy => 'Mistig';
	@override String get rimeFog => 'Aanvriezende mist';
	@override String get lightDrizzle => 'Lichte motregen';
	@override String get drizzle => 'Motregen';
	@override String get heavyDrizzle => 'Zware motregen';
	@override String get lightFreezingDrizzle => 'Lichte aanvriezende motregen';
	@override String get freezingDrizzle => 'Aanvriezende motregen';
	@override String get lightRain => 'Lichte regen';
	@override String get rain => 'Regen';
	@override String get heavyRain => 'Zware regen';
	@override String get lightFreezingRain => 'Lichte ijzel';
	@override String get freezingRain => 'IJzel';
	@override String get lightSnow => 'Lichte sneeuw';
	@override String get snow => 'Sneeuw';
	@override String get heavySnow => 'Zware sneeuw';
	@override String get snowGrains => 'Motsneeuw';
	@override String get lightShowers => 'Lichte buien';
	@override String get showers => 'Buien';
	@override String get heavyShowers => 'Zware buien';
	@override String get lightSnowShowers => 'Lichte sneeuwbuien';
	@override String get snowShowers => 'Sneeuwbuien';
	@override String get thunderstorm => 'Onweer';
	@override String get lightThunderstormsWithHail => 'Licht onweer met hagel';
	@override String get thunderstormWithHail => 'Onweer met hagel';
}

// Path: settings.radio.pttKey.modes
class _Translations$settings$radio$pttKey$modes$nl extends Translations$settings$radio$pttKey$modes$en {
	_Translations$settings$radio$pttKey$modes$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get off => 'Nee';
	@override String get toggle => 'Wisselen';
	@override String get hold => 'Ingedrukt houden';
}

// Path: settings.radio.pttKey.descriptions
class _Translations$settings$radio$pttKey$descriptions$nl extends Translations$settings$radio$pttKey$descriptions$en {
	_Translations$settings$radio$pttKey$descriptions$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get off => 'Het toetsenbord zet de radio niet op zenden.';
	@override String get toggle => 'In foniemodes zet de PTT-toets de radio op zenden en zet nog een keer indrukken hem terug op ontvangen. Na een minuut gaat hij vanzelf terug op ontvangen.';
	@override String get hold => 'In foniemodes zendt de radio zolang de PTT-toets ingedrukt wordt gehouden, maximaal een minuut.';
}

// Path: settings.station.midi.codings
class _Translations$settings$station$midi$codings$nl extends Translations$settings$station$midi$codings$en {
	_Translations$settings$station$midi$codings$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get relative => 'Relatief (auto)';
	@override String get twos => 'Relatief (tweecomplement)';
	@override String get offset64 => 'Relatief (offset 64)';
	@override String get sign => 'Relatief (tekenbit)';
	@override String get absolute => 'Absolute draaiknop';
}

// Path: settings.station.midi.control
class _Translations$settings$station$midi$control$nl extends Translations$settings$station$midi$control$en {
	_Translations$settings$station$midi$control$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String cc({required Object number, required Object channel}) => 'CC ${number} · kan. ${channel}';
	@override String note({required Object number, required Object channel}) => 'Noot ${number} · kan. ${channel}';
	@override String pb({required Object channel}) => 'Pitch bend · kan. ${channel}';
}

// Path: settings.station.midi.targets
class _Translations$settings$station$midi$targets$nl extends Translations$settings$station$midi$targets$en {
	_Translations$settings$station$midi$targets$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get vfoCoarse => 'VFO grof';
	@override String get vfoFine => 'VFO fijn';
	@override String get ptt => 'PTT';
	@override String get power => 'Vermogen';
	@override String get wpm => 'Keyersnelheid';
	@override String get bandUp => 'Band omhoog';
	@override String get bandDown => 'Band omlaag';
	@override String get modeNext => 'Volgende mode';
	@override String get passbandLow => 'Onderrand doorlaatband';
	@override String get passbandHigh => 'Bovenrand doorlaatband';
	@override String get afGain => 'AF-gain';
	@override String get rfGain => 'RF-gain';
	@override String get mute => 'Dempen';
	@override String message({required Object n}) => 'Bericht ${n}';
	@override String get stop => 'Stop met zenden';
}

// Path: settings.station.midi.ignored
class _Translations$settings$station$midi$ignored$nl extends Translations$settings$station$midi$ignored$en {
	_Translations$settings$station$midi$ignored$nl._(TranslationsNl root) : this._root = root, super.internal(root);

	final TranslationsNl _root; // ignore: unused_field

	// Translations
	@override String get noRadio => 'geen radio';
	@override String get so2rOff => 'SO2R staat uit';
	@override String get dataMode => 'niet afgestemd in een digitale mode';
	@override String get noPtt => 'deze radio heeft geen PTT die de app kan schakelen';
	@override String get notPhone => 'PTT schakelt alleen in foniemodes';
	@override String get keyedElsewhere => 'al elders geschakeld — met rust gelaten';
	@override String get unsupported => 'de radio meldt het niet';
	@override String get noMovement => 'geen beweging';
	@override String get muteNeedsAf => 'deze radio dempt via zijn AF-gain — beweeg eerst één keer het AF-gain-bedieningselement';
}

/// The flat map containing all translations for locale <nl>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsNl {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.save' => 'Opslaan',
			'common.ok' => 'OK',
			'common.cancel' => 'Annuleren',
			'common.delete' => 'Verwijderen',
			'common.create' => 'Aanmaken',
			'common.error' => 'Fout',
			'common.close' => 'Sluiten',
			'common.done' => 'Klaar',
			'common.revert' => 'Herstellen',
			'common.callsign' => 'Roepnaam',
			'common.clear' => 'Wissen',
			'common.dismiss' => 'Negeren',
			'common.copyDetails' => 'Kopieer details',
			'common.expand' => 'Uitklappen',
			'common.collapse' => 'Inklappen',
			'common.list.pair' => ({required Object first, required Object second}) => '${first} & ${second}',
			'common.list.more' => ({required Object first, required Object rest}) => '${first}, ${rest}',
			'onboarding.welcomeHeading' => 'Welkom bij Ham2K Power Logger!',
			'onboarding.welcomeBody' => 'We hebben een paar vragen om beter op je wensen in te spelen.',
			'onboarding.skip' => 'Overslaan',
			'onboarding.kContinue' => 'Doorgaan',
			'onboarding.back' => 'Terug',
			'onboarding.next' => 'Volgende',
			'onboarding.done' => 'Klaar',
			'onboarding.callsignTitle' => 'Wat is je roepnaam?',
			'onboarding.callsignBody' => 'Zonder zendmachtiging als radioamateur heb je niet veel aan deze app',
			'onboarding.callsignLabel' => 'Roepnaam van de operator',
			'onboarding.alreadyHaveAccount' => 'Heb je al een account?',
			'onboarding.foundSiblingTitle' => 'Een bestaand account koppelen?',
			'onboarding.foundSiblingBody' => ({required Object app}) => 'We hebben ${app} op dit apparaat gevonden. Koppel deze app aan hetzelfde account en je roepnaam en logboeken komen mee.',
			'onboarding.foundPoloBody' => 'We hebben een oudere versie van Ham2K Portable Logger op dit apparaat gevonden. Koppel deze app aan hetzelfde account en je roepnaam en logboeken komen mee.',
			'onboarding.foundSiblingsBody' => 'We hebben andere Ham2K-apps op dit apparaat gevonden. Koppel deze app aan een van hun accounts en je roepnaam en logboeken komen mee.',
			'onboarding.linkWithApp' => ({required Object app}) => 'Koppelen met ${app}',
			'onboarding.linkWithPolo' => 'Koppelen met account in oudere versie',
			'onboarding.setUpFresh' => 'Nieuw beginnen',
			'onboarding.activitiesTitle' => 'Favoriete activiteiten',
			'onboarding.activitiesBody' => 'Ben je geïnteresseerd in een van deze populaire activatieprogramma\'s?',
			'onboarding.activitiesFooter' => '(Meer opties vind je in de Instellingen)',
			'onboarding.activityPota' => 'Parks On The Air',
			'onboarding.activitySota' => 'Summits On The Air',
			'onboarding.activityWwff' => 'World Wide Flora & Fauna',
			'onboarding.syncTitle' => 'Cloudsynchronisatie',
			'onboarding.syncBody' => 'Ham2K Log Filer bewaart een back-up van je logboeken in de cloud en synchroniseert ze tussen alle apparaten waarop je Ham2K-apps gebruikt.',
			'onboarding.syncPricing' => 'Het is gratis! Maar met een betaald abonnement gaat het sneller.',
			'onboarding.syncLabel' => 'Schakel cloudsynchronisatie in',
			'onboarding.syncOffWarning' => 'WAARSCHUWING: hierdoor is de kans groter dat je activatiegegevens kwijtraakt, bijvoorbeeld als je apparaat crasht of zoekraakt.',
			'onboarding.notNow' => 'Niet nu',
			'onboarding.consentTitle' => 'Gegevens & privacy',
			'onboarding.consentUsageBody' => 'Om de app te verbeteren willen we prestatie-, crash- en gebruiksgegevens verzamelen.',
			'onboarding.consentUsageLabel' => 'Deel appgebruiksgegevens',
			'onboarding.consentOperationBody' => 'Sommige functies kunnen je activatiegegevens met andere gebruikers delen. Je kunt dit op elk moment weer uitzetten.',
			'onboarding.consentOperationLabel' => 'Deel activatiegegevens',
			'onboarding.finishingSetupTitle' => 'Instellen afronden…',
			'onboarding.finishingSetup' => 'Referentiegegevens downloaden…',
			'startScreen.credits' => 'by KI2D and friends',
			'testerOverlay.tape' => 'LET OP: IN AANBOUW',
			'testerOverlay.warningTitle' => 'Aan deze app wordt nog gewerkt',
			'testerOverlay.warningBody' => 'De meeste functies hebben nog een oneffen ondergrond en overal is struikelgevaar. Kijk regelmatig of er updates zijn.',
			'testerOverlay.whatsNew' => ({required Object build}) => 'Nieuw in build ${build}',
			'testerOverlay.thanks' => 'Bedankt dat je je logboek op het spel zet om ons te helpen deze app beter te maken!',
			'extensionsPanel.categoryActivity' => 'Activiteiten',
			'extensionsPanel.categoryAward' => 'Awards',
			'extensionsPanel.categoryContest' => 'Contesten',
			'extensionsPanel.categoryLookup' => 'Roepnaam opzoeken',
			'extensionsPanel.categorySpots' => 'Spotbronnen',
			'extensionsPanel.categoryDashboard' => 'Dashboardpanelen',
			'extensionsPanel.categoryIntegration' => 'Integraties',
			'extensionsPanel.categoryOther' => 'Andere extensies',
			'extensionsPanel.searchHint' => 'Zoek extensies',
			'extensionsPanel.applying' => 'Extensiewijzigingen activeren, dit kan even duren…',
			'extensionsPanel.noMatches' => 'Geen extensies gevonden',
			'extensionsPanel.installFromFile' => 'Installeer uit bestand…',
			'extensionsPanel.installVersion' => ({required Object version}) => 'Versie ${version}',
			'extensionsPanel.screenshotLabel' => ({required Object n, required Object count}) => 'Schermafbeelding ${n} van ${count}',
			'extensionsPanel.aboutSection' => 'Over deze extensie',
			'extensionsPanel.moreScreenshots' => ({required Object count}) => '+${count}',
			'extensionsPanel.previousScreenshot' => 'Vorige schermafbeelding',
			'extensionsPanel.nextScreenshot' => 'Volgende schermafbeelding',
			'extensionsPanel.screenshotUnavailable' => 'Schermafbeelding niet beschikbaar',
			'extensionsPanel.canReach' => 'Deze extensie kan contact maken met',
			'extensionsPanel.canHoldConnection' => ({required Object host}) => '${host}, via een live verbinding',
			'extensionsPanel.canHoldLocalConnection' => 'Apparaten op je lokale netwerk, via een live verbinding',
			'extensionsPanel.canHearProgram' => ({required Object program}) => '${program} op je lokale netwerk, om te luisteren naar wat het verzendt',
			'extensionsPanel.canSendProgram' => ({required Object program}) => '${program} op je lokale netwerk, om er berichten naar te verzenden',
			'extensionsPanel.canHearAndSendProgram' => ({required Object program}) => '${program} op je lokale netwerk, om te luisteren naar wat het verzendt en er berichten naar te verzenden',
			'extensionsPanel.canUseLocation' => 'Je locatie',
			'extensionsPanel.canReadRadio' => 'Je radio, antenneschakelaars en rotors, om hun instellingen uit te lezen',
			'extensionsPanel.canControlRadio' => 'Je radio, antenneschakelaars en rotors, om ze te besturen en om te zenden — afstemming, vermogen, CW, spraakgeheugens, PTT, antennes en richtingen',
			'extensionsPanel.canCommandRadioRaw' => 'Je radio, om er elk commando in zijn eigen protocol naar te verzenden — ook commando\'s die hem laten zenden of zijn instellingen wijzigen',
			'extensionsPanel.canReadCluster' => 'Het DX-cluster, ingelogd als jij, om te lezen wat het verzendt',
			'extensionsPanel.canSpotCluster' => 'Het DX-cluster, ingelogd als jij, om spots op jouw naam te plaatsen',
			'extensionsPanel.canCommandCluster' => 'Het DX-cluster, ingelogd als jij, om er elk commando op jouw naam naar te verzenden',
			'extensionsPanel.canSetUserAgent' => 'Zich bij servers onder eigen naam identificeren',
			'extensionsPanel.canChangeSettings' => 'Je instellingen, om ze stuk voor stuk te wijzigen, via zijn commando\'s of uit zichzelf; via zijn commando\'s ook de ontwikkelaarsmodus en experimenten',
			'extensionsPanel.canControlLayouts' => 'Je indelingen, om ertussen te wisselen, een paneel naar voren te halen en eigen indelingen toe te voegen',
			'extensionsPanel.canControlTheme' => 'De kleuren van de app, om ze in plaats van de jouwe te wijzigen in een weergave, een indeling of een paneel, zolang de extensie actief is',
			'extensionsPanel.canDownloadAnyUrl' => 'Gegevensbestanden van elk webadres, zoals een adres dat je zelf opgeeft',
			'extensionsPanel.canChangeDraft' => 'Het QSO dat je aan het loggen bent, om elk veld ervan te wijzigen, ook de roepnaam, terwijl je typt',
			'extensionsPanel.canCapture' => 'Je overgenomen QSO\'s, om QSO\'s uit andere programma\'s toe te voegen aan de activatie die ze ontvangt, en ze te wijzigen of te verwijderen zoals die programma\'s dat doen',
			'extensionsPanel.noCapabilities' => 'Deze extensie vraagt nergens om buiten de app.',
			'extensionsPanel.sandboxNote' => 'Extensies draaien in een sandbox: geen toegang tot je bestanden en geen netwerk buiten wat hier staat.',
			'extensionsPanel.installAction' => 'Installeren',
			'extensionsPanel.updateAction' => 'Bijwerken',
			'extensionsPanel.installFailed' => 'Die extensie kon niet worden geïnstalleerd',
			'extensionsPanel.uninstallAction' => 'Verwijderen',
			'extensionsPanel.uninstallTitle' => ({required Object name}) => '${name} verwijderen?',
			'extensionsPanel.uninstallBody' => 'Deze extensie en de bijbehorende instellingen worden verwijderd. Je logboeken blijven ongemoeid.',
			'extensionsPanel.installedMessage' => ({required Object name}) => '${name} geïnstalleerd',
			'extensionsPanel.installDownloading' => 'Downloaden…',
			'extensionsPanel.installWaiting' => 'Wachten op installatie…',
			'extensionsPanel.installInstalling' => 'Installeren…',
			'extensionsPanel.installAwaitingApproval' => 'Wachten op je goedkeuring…',
			'extensionsPanel.installAlreadyRunning' => ({required Object name}) => '${name} wordt al geïnstalleerd.',
			'extensionsPanel.updatedTo' => ({required Object version}) => 'Bijgewerkt naar ${version}',
			'extensionsPanel.installIncomplete' => ({required Object name}) => 'Het installeren van ${name} is niet afgerond. Mogelijk moet je de extensie opnieuw installeren.',
			'extensionsPanel.uninstallFailed' => ({required Object name}) => 'Kon ${name} niet verwijderen',
			'extensionsPanel.installedFrom' => ({required Object source}) => 'Gedownload van ${source}',
			'extensionsPanel.secretsTitle' => ({required Object name}) => 'Opgeslagen inloggegevens voor ${name}',
			'extensionsPanel.secretsQuestion' => ({required Object name, required Object source, required Object installedSource}) => 'Je installeert ${name} uit ${source}, maar de versie die je hebt komt uit ${installedSource}. Wil je deze toegang geven tot de inloggegevens en wachtwoorden die je voor die versie hebt opgeslagen?',
			'extensionsPanel.secretsAllow' => 'Toestaan',
			'extensionsPanel.secretsRemove' => 'Verwijder ze',
			'extensionsPanel.sourceHam2k' => 'de Ham2K-catalogus',
			'extensionsPanel.sourceFile' => 'een bestand',
			'extensionsPanel.secretsNotRemoved' => ({required Object name}) => 'De opgeslagen inloggegevens voor ${name} konden niet allemaal worden verwijderd, dus is de extensie niet geïnstalleerd. De versie die je hebt is ongewijzigd.',
			'extensionsPanel.secretsNotCarried' => ({required Object name}) => 'De opgeslagen inloggegevens konden niet allemaal naar ${name} worden gekopieerd, dus is de extensie niet geïnstalleerd. De extensie die ze vervangt is ongewijzigd.',
			'extensionsPanel.installSourceUnknown' => ({required Object name}) => 'Kon niet bepalen waar de geïnstalleerde ${name} vandaan kwam, dus is deze niet bijgewerkt.',
			'extensionsPanel.downloadFailed' => ({required Object source, required Object status}) => '${source} gaf ${status} terug voor die extensie.',
			'extensionsPanel.downloadTooLarge' => 'Die download is veel te groot voor een extensie.',
			'extensionsPanel.downloadNotSecure' => 'Die download werd doorgestuurd naar een onveilige locatie.',
			'extensionsPanel.catalogLoading' => 'Catalogus laden…',
			'extensionsPanel.catalogUnreachable' => 'Catalogus onbereikbaar',
			'extensionsPanel.builtIn' => 'Ingebouwd',
			'extensionsPanel.updateAvailableBadge' => 'Update beschikbaar',
			'extensionsPanel.updatesAvailableTitle' => 'Extensie-updates',
			'extensionsPanel.updateAvailableFor' => ({required Object name}) => 'Er is een update beschikbaar voor ${name}.',
			'extensionsPanel.updatesAvailable' => ({required Object names, required Object count}) => '${names} en nog ${count} andere moeten worden bijgewerkt.',
			'extensionsPanel.updatesAvailableFor' => ({required Object names}) => '${names} moeten worden bijgewerkt.',
			'extensionsPanel.pendingUpdatesSection' => 'Updates in afwachting',
			'extensionsPanel.updateAllAction' => 'Werk alles bij',
			'extensionsPanel.updatesUnderWay' => 'Die updates lopen al.',
			'extensionsPanel.updatesNothingLeft' => 'Je extensies zijn up-to-date.',
			'extensionsPanel.updatesNoticeAction' => 'Meer info',
			'extensionsPanel.updateAllTitle' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} extensie bijwerken?', other: '${count} extensies bijwerken?', ), 
			'extensionsPanel.upgradeDoneTitle' => 'Je extensies zijn klaar',
			'extensionsPanel.upgradeDoneBody' => 'Ze komen nu uit de Ham2K-extensiecatalogus en kunnen dus worden bijgewerkt zonder op een nieuwe versie van de app te wachten.',
			'extensionsPanel.upgradeDoneUnserved' => ({required Object names}) => 'Niet bijgewerkt: ${names}.',
			'extensionsPanel.upgradeDoneRefused' => ({required Object names}) => 'Wilden niet starten: ${names}.',
			'extensionsPanel.upgradeDoneRefusedHint' => 'Ze zijn nog geïnstalleerd en gemarkeerd in Instellingen › Extensies — als je ze daar bijwerkt, komen ze terug.',
			'extensionsPanel.upgradeDoneUnservedHint' => 'De catalogus heeft hiervoor geen directe vervanging; zoek daar naar extensies die dekken wat je gebruikte.',
			'extensionsPanel.retiredQp' => 'QSO Parties',
			'extensionsPanel.retiredStateparks' => 'Evenementen in staatsparken',
			'extensionsPanel.upgradeDoneMissing' => ({required Object count}) => '${count} van je extensies zijn nog niet binnen. Ze worden gedownload zodra de extensiecatalogus weer bereikbaar is.',
			'extensionsPanel.runtimeDeadBody' => 'Je extensies wilden niet starten. Als je de app opnieuw start, zouden ze terug moeten komen.',
			'extensionsPanel.refusedTitle' => 'Sommige extensies wilden niet starten',
			'extensionsPanel.upgradeBusyTitle' => 'Nog bezig met instellen',
			'extensionsPanel.upgradeRuntimeDeadTitle' => 'Je extensies zijn niet actief',
			'extensionsPanel.restoreTitle' => 'Sommige van je extensies ontbreken',
			'extensionsPanel.restoreBody' => 'Deze extensies die je hebt geïnstalleerd staan niet op dit apparaat. We kunnen ze opnieuw downloaden uit de Ham2K-extensiecatalogus:',
			'extensionsPanel.restoreFromFile' => 'Geïnstalleerd uit een bestand. Installeer deze opnieuw uit hun bestanden, of vergeet ze:',
			'extensionsPanel.restoreOtherCatalog' => 'Geïnstalleerd uit een andere extensiecatalogus, dus hier niet beschikbaar:',
			'extensionsPanel.restoreForget' => 'Vergeten',
			'extensionsPanel.restoreInstall' => 'Installeren',
			'extensionsPanel.restoreLater' => 'Later',
			'extensionsPanel.restoreInstalling' => 'Je extensies installeren…',
			'extensionsPanel.restoreDoneTitle' => 'Je extensies zijn terug',
			'extensionsPanel.restoreDoneBody' => ({required Object names}) => 'Opnieuw geïnstalleerd: ${names}.',
			'extensionsPanel.restorePartialTitle' => 'Sommige extensies konden niet worden geïnstalleerd',
			'extensionsPanel.restoreFailed' => ({required Object names}) => 'Kon niet installeren: ${names}. We bieden ze opnieuw aan als je de app weer opent.',
			'extensionsPanel.restoreBusyBody' => 'De app is nog bezig je extensies in te stellen. We bieden deze opnieuw aan als je de app weer opent.',
			'extensionsPanel.restoreRuntimeDeadBody' => 'We hebben ze opnieuw geïnstalleerd, maar je extensies wilden niet starten. Als je de app opnieuw start, zouden ze terug moeten komen.',
			'extensionsPanel.revokedTitle' => ({required Object name}) => '${name} is ingetrokken',
			'extensionsPanel.revokedBody' => 'De catalogus heeft deze versie ingetrokken, dus is deze uitgeschakeld.',
			'extensionsPanel.forceDisabledTitle' => ({required Object name}) => '${name} is uitgeschakeld',
			'extensionsPanel.forceDisabledBody' => 'Ham2K heeft deze extensie voorlopig uitgeschakeld.',
			'extensionsPanel.replacedTitle' => ({required Object name}) => '${name} is vervangen',
			'extensionsPanel.replacedBody' => ({required Object replacement}) => '${replacement} neemt de plaats ervan in. Je kunt overstappen via Extensies.',
			'extensionsPanel.replacedBy' => ({required Object name}) => 'Vervangen door ${name}',
			'extensionsPanel.replacedByInstalled' => ({required Object name}) => 'Vervangen door ${name}, die je al hebt',
			'extensionsPanel.replaceAction' => 'Vervangen',
			'extensionsPanel.replaceInstalledBody' => ({required Object replacement}) => 'De instellingen gaan over naar ${replacement}, die je al hebt. Je logboeken blijven ongemoeid.',
			'extensionsPanel.downloadHashMismatch' => 'Die download is niet de extensie die de catalogus beschreef.',
			'extensionsPanel.catalogVersionUnknown' => ({required Object version, required Object key}) => 'De catalogus heeft geen versie ${version} van ${key}.',
			'extensionsPanel.catalogLinkUnknown' => 'Die cataloguslink verwijst niet naar een extensieversie.',
			'extensionsPanel.catalogNoRelease' => ({required Object key}) => 'De catalogus heeft geen release van ${key} op dat kanaal.',
			'extensionsPanel.installFromLink' => 'Installeer via link',
			'extensionsPanel.unstableReleaseWarning' => 'Dit is een onstabiele release, die de uitgever nog niet als af beschouwt. Ze kan zich vreemd gedragen en blijft onstabiele updates ontvangen.',
			'extensionsPanel.assistantWarning' => 'Dit is een assistent: die houdt alles in de gaten wat je tijdens een activatie doet en handelt daarnaar zonder dat je erom vraagt. Assistenten krijgen rechtstreeks toegang tot de instellingen van de app, kunnen je indelingen besturen en kunnen je tijdens een activatie onderbreken. Installeer er alleen een uit een bron die je echt vertrouwt.',
			'extensionsPanel.bleedingReleaseWarning' => 'Dit is een bleeding-edge-release: werk in uitvoering dat kan breken of zijn instellingen kwijt kan raken. Ze blijft bleeding-edge-updates ontvangen.',
			'extensionsPanel.channelUnstable' => 'Onstabiel',
			'extensionsPanel.channelBleeding' => 'Bleeding',
			'extensionsPanel.followsUnstable' => 'Ontvangt onstabiele en stabiele releases',
			'extensionsPanel.followsBleeding' => 'Ontvangt bleeding-edge, onstabiele en stabiele releases',
			'extensionsPanel.followStableAction' => 'Volg alleen stabiele releases',
			'extensionsPanel.revokedBadge' => 'Ingetrokken',
			'extensionsPanel.forceDisabledBadge' => 'Uitgeschakeld door Ham2K',
			'extensionsPanel.refusedBadge' => 'Niet geladen',
			'extensionsPanel.downloadNotHttps' => 'Die download gaat niet via een beveiligde verbinding.',
			'extensionsPanel.downloadUnreachable' => ({required Object source}) => '${source} was niet bereikbaar voor die extensie.',
			'extensionsPanel.detailsAction' => 'Details',
			'extensionsPanel.installedFromFile' => 'Geïnstalleerd uit een bestand',
			'extensionsPanel.detailsWhatItDoes' => 'Biedt ondersteuning voor',
			'extensionsPanel.installedPreloaded' => 'Voorgeïnstalleerd',
			'extensionsPanel.hookAccount' => 'Inloggen bij account',
			'extensionsPanel.hookCallNotes' => 'Roepnaamnotities',
			'extensionsPanel.hookDataFile' => 'Offline gegevens',
			'extensionsPanel.hookExport' => 'Exporteren',
			'extensionsPanel.hookLookup' => 'Roepnaam opzoeken',
			'extensionsPanel.hookScoring' => 'Puntentelling',
			'extensionsPanel.hookSpots' => 'Spots',
			'extensionsPanel.hookHunting' => ({required Object program}) => 'Jagen op ${program}',
			'extensionsPanel.hookActivating' => ({required Object program}) => '${program} activeren',
			'extensionsPanel.suggestedSection' => 'Aanbevolen',
			'extensionsPanel.moreAvailableSection' => ({required Object count}) => 'Meer beschikbaar (${count})',
			'home.newOperation' => 'Nieuwe activatie',
			'home.stationCallsign' => 'Stationsroepnaam',
			'home.titleOptional' => 'Titel (optioneel)',
			'home.emptyList' => 'Nog geen activaties. Maak er een aan om te beginnen met loggen.',
			'home.quickLookup' => 'Snel opzoeken',
			'home.nav.operations' => 'Activaties',
			'home.nav.chase' => 'Jagen',
			'home.nav.logs' => 'Logboeken',
			'home.nav.maps' => 'Kaarten',
			'home.nav.settings' => 'Instellingen',
			'home.panels.operations' => 'Activatielijst',
			'home.panels.operationsDescription' => 'Je activaties, meest recente eerst.',
			'home.panels.version' => 'Huidige versie',
			'home.panels.versionDescription' => 'Het Ham2K-logo, de naam van deze app en welke build je gebruikt.',
			'home.toggleNav' => 'Toon of verberg de navigatielabels',
			'home.logs.title' => 'Logboeken',
			'home.logs.titleFor' => 'Logboeken voor',
			'home.logs.emptyCallsigns' => 'Nog geen QSO\'s gelogd',
			'home.logs.emptyQsos' => ({required Object call}) => 'Geen QSO\'s voor ${call}',
			'home.logs.mapNoSelection' => 'Selecteer een QSO om het op de kaart te zien',
			'home.logs.searchHint' => 'Zoek roepnaam of naam',
			'home.logs.noSearchMatches' => 'Geen QSO\'s gevonden',
			'home.logs.readFailed' => 'Dit logboek kon niet worden gelezen',
			'home.logs.refreshFailed' => 'Dit logboek kon niet worden ververst en wordt getoond zoals het het laatst is gelezen',
			'home.logs.exportStale' => 'Dit logboek kon niet worden ververst, en een export zou missen wat er sindsdien is gewijzigd',
			'home.logs.unreadable.banner' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} QSO in dit logboek kon niet worden gelezen', other: '${n} QSO\'s in dit logboek konden niet worden gelezen', ), 
			'home.logs.unreadable.exportRefused' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} QSO in dit logboek kon niet worden gelezen, en een export zou het weglaten', other: '${n} QSO\'s in dit logboek konden niet worden gelezen, en een export zou ze weglaten', ), 
			'home.logs.unreadable.details' => 'Details…',
			'home.logs.unreadable.title' => 'QSO\'s die niet konden worden gelezen',
			'home.logs.unreadable.intro' => 'Deze QSO\'s staan op dit apparaat, maar hun gegevens zijn beschadigd, dus laat het logboek ze weg. Kopieer de details om ze mee te sturen met een supportverzoek.',
			'home.logs.unreadable.notJson' => ({required Object detail}) => 'Geen geldige JSON: ${detail}',
			'home.logs.unreadable.notAnObject' => ({required Object detail}) => 'Geen QSO-record: de gegevens zijn JSON ${detail}',
			'home.logs.unreadable.operation' => ({required Object title}) => 'Activatie: ${title}',
			'home.logs.unreadable.unknownOperation' => 'Activatie niet gevonden op dit apparaat',
			'home.logs.unreadable.operationLookupFailed' => 'Activatie kon niet worden opgezocht',
			'home.logs.unreadable.storedData' => ({required Object count}) => 'Opgeslagen gegevens (${count} tekens)',
			'home.logs.unreadable.copied' => 'Details gekopieerd naar het klembord',
			'home.logs.unreadable.notCopied' => 'Kon de details niet kopiëren',
			'home.logs.titleAll' => 'Alle logboeken',
			'home.logs.allCallsigns' => 'Alle roepnamen',
			'home.logs.noOperation' => 'Hoort niet bij een activatie',
			'home.logs.unsavedTitle' => 'Niet-opgeslagen wijzigingen',
			'home.logs.unsavedBody' => 'Dit QSO heeft wijzigingen die je niet hebt opgeslagen.',
			'home.logs.pendingDeleteBody' => 'Dit QSO is gemarkeerd voor verwijdering.',
			'home.logs.editGone' => 'Niet opgeslagen: dat QSO staat niet meer in dit logboek.',
			'home.logs.discard' => 'Weggooien',
			'home.logs.sheet.callsigns' => 'Stationsroepnamen',
			'home.logs.sheet.groupBy' => 'Groeperen op',
			'home.logs.sheet.period' => 'Periode',
			'home.logs.groupBy.none' => 'Niet gegroepeerd',
			'home.logs.groupBy.date' => 'Datum',
			'home.logs.groupBy.dx' => 'DX',
			'home.logs.groupBy.unknownContinent' => 'Onbekend continent',
			'home.logs.groupBy.unknownEntity' => 'Onbekende entiteit',
			'home.logs.groupBy.unknownDate' => 'Geen datum',
			'home.logs.period.thisMonth' => 'Deze maand',
			'home.logs.period.last3Months' => 'Laatste 3 maanden',
			'home.logs.period.thisYear' => 'Dit jaar',
			'home.logs.period.lastYear' => 'Vorig jaar',
			'home.logs.period.allTime' => 'Alle tijden',
			'home.logs.period.custom' => 'Aangepast bereik',
			'home.logs.periodTitle.inSpan' => ({required Object span}) => 'in ${span}',
			'home.logs.periodTitle.custom' => 'Aangepast bereik',
			'home.logs.columns.date' => 'Datum',
			'home.logs.columns.time' => 'Tijd',
			'home.logs.columns.freq' => 'Frequentie',
			'home.logs.columns.mode' => 'Mode',
			'home.logs.columns.call' => 'Roepnaam',
			'home.logs.columns.name' => 'Naam',
			'home.logs.columns.station' => 'Station',
			'home.logs.columns.band' => 'Band',
			'home.logs.columns.sent' => 'Verzonden',
			'home.logs.columns.rcvd' => 'Ontvangen',
			'home.logs.columns.grid' => 'Grid',
			'home.logs.columns.state' => 'Staat',
			'home.logs.columns.country' => 'Land',
			'home.logs.columns.refs' => 'Refs',
			'home.logs.columns.qsl' => 'QSL',
			'home.logs.imports.title' => 'Imports',
			'home.logs.imports.adif' => 'Importeer ADIF…',
			'home.logs.imports.adifDescription' => 'Voeg de QSO\'s uit een ADIF-bestand toe aan je logboeken',
			'home.logs.imports.pullSection' => 'Ophalen bij diensten',
			'home.logs.imports.pullFrom' => ({required Object service, required Object destination}) => '${service} · ${destination}',
			'home.logs.imports.lastPulled' => ({required Object date}) => 'Laatst opgehaald ${date}',
			'home.logs.imports.neverPulled' => 'Nooit opgehaald: de eerste keer wordt alles opgehaald',
			'home.logs.imports.pullEverything' => 'Haal alles op',
			'home.logs.imports.pulling' => ({required Object service}) => 'Ophalen bij ${service}…',
			'home.logs.imports.pullFailed' => ({required Object service, required Object error}) => 'Kon niet ophalen bij ${service}: ${error}',
			'home.logs.imports.pullsUnavailable' => 'Diensten zijn op dit moment niet beschikbaar',
			'home.logs.qsl.lotw' => 'LoTW',
			'home.logs.qsl.card' => 'QSL-kaart',
			'home.logs.qsl.qrz' => 'QRZ.com',
			'home.logs.qsl.eqsl' => 'eQSL',
			'home.logs.qsl.clublog' => 'Club Log',
			'home.logs.panels.qsos' => 'QSO-logboek',
			'home.logs.panels.qsosDescription' => 'De QSO\'s van de geselecteerde roepnaam, over alle activaties heen.',
			'home.logs.panels.info' => 'Info',
			'home.logs.panels.infoDescription' => 'Totaal aantal QSO\'s, of de opzoekgegevens van de roepnaam in het geselecteerde QSO.',
			'home.logs.panels.map' => 'Kaart',
			'home.logs.panels.mapDescription' => 'De locatie van het geselecteerde QSO.',
			'home.logs.import.fileCallsigns' => ({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'Roepnaam: ${calls}', other: 'Roepnamen: ${calls}', ), 
			'home.logs.import.noStationCall' => 'Geen stationsroepnaam',
			'home.logs.import.date' => ({required Object date}) => 'Datum: ${date}',
			'home.logs.import.dateRange' => ({required Object range}) => 'Periode: ${range}',
			'home.logs.import.skippedOne' => '1 record kon niet worden gelezen',
			'home.logs.import.skippedOther' => ({required Object count}) => '${count} records konden niet worden gelezen',
			'home.logs.import.readingTitle' => 'ADIF-bestand lezen…',
			'home.logs.import.parsingTitle' => 'Records verwerken…',
			'home.logs.import.comparingTitle' => 'Vergelijken met eerdere imports…',
			'home.logs.import.checkingTitle' => 'Controleren op duplicaten…',
			'home.logs.import.importingTitle' => 'QSO\'s importeren…',
			'home.logs.import.readingDetail' => ({required Object kb}) => '${kb} Kb',
			'home.logs.import.checkingDetail' => ({required Object done, required Object total}) => '${done} van ${total} gecontroleerd',
			'home.logs.import.parsingDetail' => ({required Object done, required Object total}) => '${done} van ${total} Kb',
			'home.logs.import.comparingDetail' => ({required Object done, required Object total}) => '${done} van ${total} vergeleken',
			'home.logs.import.importingDetail' => ({required Object imported, required Object total}) => '${imported} van ${total} geïmporteerd',
			'home.logs.review.sheet' => 'Controlesets',
			'home.logs.review.title' => 'Controleren',
			'home.logs.review.column' => 'Probleem',
			'home.logs.review.count' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} QSO te controleren', other: '${n} QSO\'s te controleren', ), 
			'home.logs.review.pin' => 'Bewaar voor later',
			'home.logs.review.unpin' => 'Niet meer bewaren',
			'home.logs.review.dismissAll' => 'Negeer alles',
			'home.logs.review.close' => 'Terug naar het logboek',
			'home.logs.review.dismiss' => 'Negeren',
			'home.logs.review.restore' => 'Herstellen',
			'home.logs.review.edited' => 'Sindsdien bewerkt',
			'home.logs.review.empty' => 'Hier valt niets meer te controleren',
			'home.logs.review.gone' => 'Die controleset bestaat niet meer',
			'chase.operatorPrefix' => 'op',
			'chase.chasing' => 'jaagt op',
			'chase.goalsTwo' => ({required Object first, required Object second}) => '${first} & ${second}',
			'chase.goalsMore' => ({required Object first, required Object second}) => '${first}, ${second} & meer',
			'chase.station.title' => 'Jagend station',
			'chase.station.stationLabel' => 'Station: ',
			'chase.station.operatorLabel' => 'Op: ',
			'chase.station.noLocation' => 'Geen locatie',
			'chase.periodInline.today' => 'vandaag',
			'chase.periodInline.thisWeek' => 'deze week',
			'chase.periodInline.last14Days' => 'in de laatste 14 dagen',
			'chase.periodInline.thisMonth' => 'deze maand',
			'chase.periodStats.today' => 'Statistieken van vandaag',
			'chase.periodStats.thisWeek' => 'Statistieken van deze week',
			'chase.periodStats.last14Days' => 'Statistieken van de laatste 14 dagen',
			'chase.periodStats.thisMonth' => 'Statistieken van deze maand',
			'chase.period.today' => 'Vandaag',
			'chase.period.thisWeek' => 'Deze week',
			'chase.period.last14Days' => 'Laatste 14 dagen',
			'chase.period.thisMonth' => 'Deze maand',
			'chase.goals.title' => 'Jaagdoelen',
			'chase.goals.remove' => ({required Object name}) => 'Stop met jagen op ${name}',
			'chase.goals.extensionsTitle' => 'Meer jaagprogramma\'s',
			'chase.goals.setSetting' => ({required Object label}) => 'Stel ${label} in',
			'chase.goals.settingTitle' => ({required Object program, required Object label}) => '${program} ${label}',
			'chase.goals.invalidGrid' => ({required Object grid}) => '${grid} is geen geldig grid',
			'chase.panels.logging' => 'QSO\'s',
			'chase.panels.loggingDescription' => 'Bedieningselementen voor het loggen, boven de QSO\'s die in de periode zijn gejaagd.',
			'chase.panels.info' => 'Info',
			'chase.panels.infoDescription' => 'De roepnaam die wordt gelogd, of de statistieken van de periode.',
			'chase.panels.spots' => 'Spots',
			'chase.panels.spotsDescription' => 'Stations die in de ether zijn gespot, klaar om op te jagen.',
			'chase.panels.map' => 'Kaart',
			'chase.panels.mapDescription' => 'De QSO\'s van de periode en het station dat wordt gelogd.',
			'chase.claims.checking' => 'QSO\'s controleren voor het jagen',
			'chase.claims.rebuilding' => ({required Object program}) => 'Logboek controleren voor ${program}',
			'chase.claims.progress' => ({required Object done, required Object total}) => '${done} van ${total} QSO\'s',
			'chase.notice.newRef' => ({required Object program}) => 'Nieuwe ${program}',
			'chase.notice.newRefGuess' => ({required Object program}) => 'Waarschijnlijk nieuwe ${program}',
			'chase.notice.newBand' => ({required Object program}) => 'Nieuwe ${program}-band',
			'chase.notice.newBandGuess' => ({required Object program}) => 'Waarschijnlijk nieuwe ${program}-band',
			'chase.notice.newMode' => ({required Object program}) => 'Nieuwe ${program}-mode',
			'chase.notice.newModeGuess' => ({required Object program}) => 'Waarschijnlijk nieuwe ${program}-mode',
			'chase.notice.unconfirmed' => ({required Object program}) => '${program} onbevestigd',
			'chase.notice.programGuess' => ({required Object notice}) => 'Waarschijnlijk ${notice}',
			'chase.alerts.title' => 'Meldingen',
			'chase.alerts.newRef' => 'Nieuwe referentie',
			'chase.alerts.newBand' => 'Nieuwe band',
			'chase.alerts.newMode' => 'Nieuwe mode',
			'chase.alerts.unconfirmed' => 'Onbevestigd',
			'chase.checklists' => 'Voortgang jagen',
			'chase.imports.importFrom' => ({required Object label}) => 'Importeer ${label}',
			'chase.imports.pickTitle' => ({required Object file}) => '${file} importeren als',
			'chase.imports.done' => ({required Object count, required Object program, required Object file}) => '${count} ${program}-records geïmporteerd uit ${file}',
			'chase.imports.doneSkipped' => ({required Object count, required Object program, required Object file, required Object skipped}) => '${count} ${program}-records geïmporteerd uit ${file}, ${skipped} onleesbare overgeslagen',
			'chase.imports.nothing' => ({required Object file, required Object program}) => '${file} bevat niets dat ${program} kan importeren',
			'chase.imports.failed' => ({required Object program, required Object file}) => '${program} kon ${file} niet lezen',
			'chase.imports.unreadable' => ({required Object program, required Object skipped, required Object file}) => '${program} kon geen van de ${skipped} records in ${file} lezen',
			'chase.imports.noProgram' => ({required Object file}) => 'Geen enkel jaagprogramma importeert ${file}',
			'dialogs.operationDetails' => 'Activatiegegevens',
			'dialogs.activities' => 'Activiteiten',
			'dialogs.stationCallsign' => 'Stationsroepnaam',
			'dialogs.advanced' => 'Geavanceerd',
			'dialogs.operatingPosition' => 'Operatorpositie (multi-station)',
			'dialogs.stationOwnerCall' => 'Roepnaam van de stationseigenaar',
			'dialogs.assistance' => 'Assistentie',
			'dialogs.assistanceDescription' => 'Gebruik spotdiensten en andere informatiebronnen',
			'dialogs.selfSpotting' => 'Zelfspotting',
			'dialogs.selfSpottingDescription' => 'Sta functies toe die je eigen frequentiegegevens doorgeven',
			'dialogs.disabledByRules' => ({required Object rules}) => 'Uitgeschakeld om aan de regels van ${rules} te voldoen',
			'dialogs.lookupDespiteAssistance.title' => 'Online opzoeken?',
			'dialogs.lookupDespiteAssistance.body' => 'Assistentie is uitgeschakeld voor deze activatie. Alle QSO\'s opzoeken gebruikt voor deze ene keer online diensten zoals QRZ.',
			'dialogs.lookupDespiteAssistance.bodyRules' => ({required Object rules}) => 'Assistentie is voor deze activatie uitgeschakeld om aan de regels van ${rules} te voldoen. Alle QSO\'s opzoeken gebruikt voor deze ene keer online diensten zoals QRZ.',
			'dialogs.lookupDespiteAssistance.action' => 'Zoek online op',
			'dialogs.notes' => 'Notities',
			'dialogs.deleteOperationTitle' => 'Activatie verwijderen',
			'dialogs.purgeTestsTitle' => 'Testactivaties opruimen',
			'dialogs.purgeTestsBody' => 'Dit verwijdert deze testactivaties en hun QSO\'s definitief. Dit kan niet ongedaan worden gemaakt.',
			'dialogs.purgeTestsLooseQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'Plus ${count} test-QSO dat bij geen enkele activatie hoort.', other: 'Plus ${count} test-QSO\'s die bij geen enkele activatie horen.', ), 
			'dialogs.purgeTestsAction' => 'Opruimen',
			'dialogs.syncAllTitle' => 'Logboek van dit apparaat vervangen?',
			'dialogs.syncAllBody' => ({required Object qsos}) => 'SYNCALL maakt een back-up van ${qsos} op dit apparaat en wist ze, en downloadt daarna het logboek van het account opnieuw van de server. De back-up blijft in de database van dit apparaat.',
			'dialogs.syncAllUnsynced' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} QSO is nog niet gesynchroniseerd — de server heeft het nooit ontvangen en het komt NIET terug.', other: '${n} QSO\'s zijn nog niet gesynchroniseerd — de server heeft ze nooit ontvangen en ze komen NIET terug.', ), 
			'dialogs.syncAllAction' => 'Wissen en opnieuw synchroniseren',
			'dialogs.receivedPurgesTitle' => 'Testactivaties elders verwijderd',
			'dialogs.receivedPurgesBody' => 'Deze zijn op een ander apparaat als testactivaties verwijderd. Ook hier verwijderen? Dit verwijdert ze en hun QSO\'s definitief en kan niet ongedaan worden gemaakt.',
			'dialogs.receivedPurgesAction' => 'Verwijderen',
			'dialogs.callChange.invalidCallsign' => ({required Object call}) => 'Ongeldige roepnaam: ${call}',
			'dialogs.callChange.invalidCallsigns' => ({required Object calls}) => 'Ongeldige roepnamen: ${calls}',
			'dialogs.callChange.operatorSoFar' => ({required Object previous, required Object typed}) => 'Tot nu toe was ${previous} operator. ${typed} wordt vastgelegd voor nieuwe QSO\'s.',
			'dialogs.callChange.operatorNoneSoFar' => ({required Object typed}) => 'Tot nu toe geen operator vastgelegd. ${typed} wordt vastgelegd voor nieuwe QSO\'s.',
			'dialogs.callChange.operatorSeveral' => ({required Object calls, required Object typed}) => 'Deze activatie heeft al QSO\'s door ${calls}. ${typed} wordt alleen vastgelegd voor nieuwe QSO\'s.',
			'dialogs.callChange.operatorRestamp' => ({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'Leg ${typed} ook vast als operator van het reeds gelogde QSO', other: 'Leg ${typed} ook vast als operator van alle ${count} reeds gelogde QSO\'s', ), 
			'dialogs.callChange.operatorSeveralStations' => 'Bij gebruik van meerdere stationsroepnamen in de ether worden aparte operators niet ondersteund',
			'dialogs.callChange.contactsUnreadable' => 'De QSO\'s van deze activatie konden niet worden gelezen, dus bij een roepnaamwijziging hier wordt niet aangeboden ze bij te werken',
			'dialogs.callChange.restampFailed' => ({required Object error}) => 'De reeds gelogde QSO\'s konden niet worden bijgewerkt, dus er is niets gewijzigd: ${error}',
			'dialogs.callChange.restampShortfall' => ({required Object written, required Object planned}) => '${written} van ${planned} QSO\'s zijn bijgewerkt — de rest hoort niet meer bij deze activatie',
			'operation.deletedReadOnly' => 'Deze activatie is verwijderd. Herstel de activatie om te loggen of iets te wijzigen.',
			'operation.tabs.qsos' => ({required Object count}) => '${count} QSO\'s',
			'operation.tabs.info' => 'INFO',
			'operation.tabs.spots' => 'SPOTS',
			'operation.tabs.map' => 'KAART',
			'operation.tabs.qsosPlain' => 'QSO\'s',
			'operation.tabs.clock' => 'Klok',
			'operation.tabs.weather' => 'Weer',
			'operation.tabs.website' => 'Website',
			'operation.tabs.remoteScreen' => 'Scherm op afstand',
			'operation.tabs.solar' => 'Zon',
			'operation.tabs.radio' => 'Radio',
			'operation.tabs.summaries' => 'Activatieoverzichten',
			'operation.positions.nobodyYet' => 'Nog geen andere operatorposities delen deze activatie.',
			'operation.positions.positionLabel' => ({required Object number}) => 'Pos: ${number}',
			'operation.positions.operatorLabel' => ({required Object call}) => 'Op: ${call}',
			'operation.positions.unnamedPosition' => 'Een andere positie',
			'operation.positions.thisDevice' => 'Onze operatorpositie',
			'operation.positions.nameIn' => ' in ',
			'operation.positions.panelTitle' => 'Posities',
			'operation.positions.panelDescription' => 'Wat elke operatorpositie die deze activatie deelt op dit moment logt.',
			'operation.deleteOperation' => 'Activatie verwijderen',
			'operation.loggingControlsStale' => 'Activiteitsvelden zijn mogelijk verouderd — open de activatie opnieuw om ze te verversen',
			'operation.scoringQsos' => 'QSO\'s scoren',
			'operation.vfoKeysNoFrequency' => 'Geen startfrequentie om af te stemmen — typ er een of verbind een radio',
			'operation.spotKeysNoneUp' => 'Geen spots meer hoger in de band',
			'operation.spotKeysNoneDown' => 'Geen spots meer lager in de band',
			'operation.spotKeysNoMultUp' => 'Geen nieuwe multipliers meer hoger in de band',
			'operation.spotKeysNoMultDown' => 'Geen nieuwe multipliers meer lager in de band',
			'operation.spotKeysWrappedUp' => 'Rondgelopen naar de onderkant van de band',
			'operation.spotKeysWrappedDown' => 'Rondgelopen naar de bovenkant van de band',
			'operation.generalOperation' => 'Algemene activatie',
			'operation.lifecycle.paused' => 'Gepauzeerd',
			'operation.lifecycle.pausedFor' => ({required Object time}) => '${time} gepauzeerd',
			'operation.lifecycle.completed' => 'Activatie voltooid',
			'operation.lifecycle.start' => 'Start markeren',
			'operation.lifecycle.pause' => 'Pauzeren',
			'operation.lifecycle.continueOperation' => 'Doorgaan',
			'operation.lifecycle.restart' => 'Opnieuw starten',
			'operation.lifecycle.exports' => 'Exports',
			'operation.lifecycle.end' => 'Activatie afronden',
			'operation.lifecycle.moveFailed' => 'Kon de status van de activatie niet wijzigen',
			'operation.lifecycle.started' => 'Gestart',
			'operation.lifecycle.restarted' => 'Opnieuw gestart',
			'operation.lifecycle.restartedAfter' => ({required Object name, required Object time}) => '${name} na ${time}',
			'operation.lifecycle.finished' => 'Afgerond',
			'operation.lifecycle.finishedWith' => ({required Object name, required Object qsos, required Object time}) => '${name}, met ${qsos} in ${time}',
			'operation.lifecycle.lastExportAgo' => ({required Object time}) => 'Laatste export\n${time}',
			'operation.lifecycle.lastExportOn' => ({required Object date}) => 'Laatste export op\n${date}',
			'operation.lifecycle.justNow' => 'zojuist',
			'operation.lifecycle.minutesAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} minuut geleden', other: '${count} minuten geleden', ), 
			'operation.lifecycle.hoursAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} uur geleden', other: '${count} uur geleden', ), 
			'operation.titleFor' => ({required Object value}) => 'voor ${value}',
			'operation.titleAt' => ({required Object value}) => 'bij ${value}',
			'operation.segmentNow' => ({required Object description}) => 'Nu ${description}',
			'operation.testOperationSuffix' => 'Test',
			'operation.menu.showRstFields' => 'RST-velden tonen',
			'operation.menu.showStateField' => 'Staatveld tonen',
			'operation.menu.showGridField' => 'Gridveld tonen',
			'operation.menu.showOptionalFields' => 'Optionele logvelden tonen',
			'operation.menu.includeOurExchange' => 'Onze uitwisseling in de logvelden opnemen',
			'operation.menu.showDeletedQsos' => 'Verwijderde QSO\'s tonen',
			'operation.menu.showDeletedOps' => 'Verwijderde activaties tonen',
			'operation.menu.showQsoNumbers' => 'QSO-nummers tonen',
			'operation.menu.lookupAllQsos' => 'Zoek alle QSO\'s op',
			'operation.menu.loggingSettingsTitle' => 'Loginstellingen',
			'operation.menu.actionsSection' => 'Acties',
			'operation.layout.title' => 'Paneel toevoegen',
			'operation.layout.availableSection' => 'Beschikbare panelen',
			'operation.layout.panelSettings' => ({required Object panel}) => 'Instellingen ${panel}',
			'operation.layout.panelSettingsAction' => 'Paneelinstellingen',
			'operation.layout.panelImportFile' => 'Importeren uit bestand…',
			'operation.layout.panelExportFile' => 'Exporteren naar bestand…',
			_ => null,
		} ?? switch (path) {
			'operation.layout.panelFileSaved' => ({required Object location}) => 'Opgeslagen in ${location}',
			'operation.layout.panelFileFailed' => ({required Object error}) => 'Kon het bestand niet opslaan: ${error}',
			'operation.layout.panelFileUnreadable' => ({required Object error}) => 'Kon dat bestand niet lezen: ${error}',
			'operation.layout.panelImportFailed' => ({required Object panel}) => '${panel} kon dat bestand niet verwerken',
			'operation.layout.panelMenuFailed' => ({required Object panel, required Object entry}) => '${panel} kon ${entry} niet uitvoeren',
			'operation.layout.panelSettingsFailed' => ({required Object panel}) => '${panel} kon de instellingen niet bewaren',
			'operation.layout.viewName' => 'Activatieweergave',
			'operation.layout.viewOptions' => 'Opties voor weergave-indeling',
			'operation.layout.viewTitleBuiltIn' => 'Deze weergave is ingebouwd in de app, net als de naam',
			'operation.layout.resetOptions' => 'Standaardwaarden herstellen',
			'operation.layout.removePane' => 'Verwijderen',
			'operation.layout.resetPaneConfirm' => ({required Object panel}) => '${panel} terugzetten naar de standaardwaarden?',
			'operation.layout.resetPaneConfirmBody' => 'De titel, kop en grootte gaan terug naar de standaardwaarden. De rest van de indeling blijft zoals die is.',
			'operation.layout.resetViewConfirm' => 'Deze weergave terugzetten naar de standaardindeling?',
			'operation.layout.resetViewConfirmBody' => 'De panelen gaan terug naar hun standaardopstelling, en de opties van de weergave en van elk paneel gaan terug naar de standaardwaarden.',
			'operation.layout.paneOptionsTitle' => ({required Object panel}) => 'Indelingsinstellingen ${panel}',
			'operation.layout.paneTitle' => 'Titel',
			'operation.layout.paneShowHeader' => 'Kop tonen',
			'operation.layout.paneShowHeaderTabset' => 'Altijd zichtbaar zolang dit paneel een groep deelt — via de kop bereik je de andere',
			'operation.layout.paneInherit' => 'Zelfde als de app',
			'operation.layout.searchHint' => 'Panelen zoeken',
			'operation.layout.noPanelsMatch' => 'Geen paneel gevonden.',
			'operation.layout.nothingToAdd' => 'Deze weergave heeft al alle mogelijke panelen',
			'operation.layout.addPanel' => ({required Object panel}) => '${panel} toevoegen',
			'operation.layout.showPreview' => ({required Object panel}) => 'Voorbeeld ${panel}',
			'operation.layout.missingExtension' => ({required Object name}) => 'Extensie "${name}" ontbreekt',
			'operation.layout.missingExtensionEnable' => 'Inschakelen',
			'operation.layout.missingExtensionInstall' => 'Installeren…',
			'operation.layout.missingExtensionWontRun' => 'Deze versie start niet. Werk de extensie bij via Instellingen › Extensies.',
			'operation.layout.missingExtensionUnavailable' => 'Niet beschikbaar in deze app',
			'operation.layout.missingExtensionNotInCatalog' => 'Niet in de catalogus',
			'operation.layout.missingExtensionCatalogUnreachable' => 'Kon de catalogus niet bereiken. Probeer het opnieuw',
			'operation.layout.missingExtensionFailed' => 'Dat is niet gelukt. Probeer het opnieuw',
			'operation.layout.previewUnavailable' => 'De voorbeeldafbeelding van dit paneel kon niet worden getoond.',
			'operation.layout.nestedPaneTitle' => 'Meer',
			'operation.layout.layouts.defaultName' => 'Standaard',
			'operation.layout.layouts.untitledName' => ({required Object number}) => 'Indeling ${number}',
			'operation.layout.layouts.switcherLabel' => ({required Object name}) => 'Indeling: ${name}',
			'operation.layout.layouts.menuNew' => 'Nieuw…',
			'operation.layout.layouts.menuExport' => 'Exporteren…',
			'operation.layout.layouts.menuImport' => 'Importeren…',
			'operation.layout.layouts.menuTitle' => 'Indelingen',
			'operation.layout.layouts.newTitle' => 'Nieuwe indeling',
			'operation.layout.layouts.editTitle' => 'Indeling bewerken',
			'operation.layout.layouts.edit' => 'Bewerken',
			'operation.layout.layouts.duplicateCurrent' => 'Huidige indeling dupliceren',
			'operation.layout.layouts.startFromDefault' => 'Beginnen met de standaardindeling',
			'operation.layout.layouts.nameLabel' => 'Naam',
			'operation.layout.layouts.descriptionLabel' => 'Beschrijving',
			'operation.layout.layouts.create' => 'Aanmaken',
			'operation.layout.layouts.leaveEditTitle' => ({required Object name}) => 'Wijzigingen in "${name}" opslaan?',
			'operation.layout.layouts.leaveEditBody' => 'Deze indeling heeft wijzigingen die je niet hebt opgeslagen.',
			'operation.layout.layouts.discard' => 'Weggooien',
			'operation.layout.layouts.deleteTitle' => 'Deze indeling verwijderen?',
			'operation.layout.layouts.deleteBody' => ({required Object name}) => 'Weet je zeker dat je de indeling "${name}" wilt verwijderen?',
			'operation.layout.layouts.exportTitle' => 'Indeling exporteren',
			'operation.layout.layouts.exportPick' => 'Panelen om te exporteren',
			'operation.layout.layouts.tabSet' => 'Tabgroep',
			'operation.layout.layouts.exportAction' => 'Exporteren',
			'operation.layout.layouts.exported' => ({required Object location}) => 'Indeling opgeslagen in ${location}',
			'operation.layout.layouts.exportFailed' => ({required Object error}) => 'Kon de indeling niet exporteren: ${error}',
			'operation.layout.layouts.importTitle' => 'Indeling importeren',
			'operation.layout.layouts.importFromOtherView' => ({required Object view}) => 'Gemaakt voor de weergave ${view}: panelen die alleen die weergave heeft, worden weggelaten.',
			'operation.layout.layouts.viewHome' => 'Start',
			'operation.layout.layouts.viewOperation' => 'Activatie',
			'operation.layout.layouts.viewLogs' => 'Logboeken',
			'operation.layout.layouts.viewChase' => 'Jagen',
			'operation.layout.layouts.importAsNew' => 'Als nieuwe indeling',
			'operation.layout.layouts.importReplace' => 'In plaats van deze indeling',
			'operation.layout.layouts.importAdd' => 'Toegevoegd aan deze indeling',
			'operation.layout.layouts.importAddHint' => 'De panelen komen in een nieuwe kolom rechts.',
			'operation.layout.layouts.importPick' => 'Panelen om te importeren',
			'operation.layout.layouts.importReplaceSettings' => 'Instellingen vervangen van panelen die hier al zijn ingesteld',
			'operation.layout.layouts.importAction' => 'Importeren',
			'operation.layout.layouts.importUnreadable' => ({required Object filename, required Object problem}) => '${filename} is geen indeling die deze app kan lezen: ${problem}',
			'operation.layout.layouts.problemNotYaml' => ({required Object line}) => 'de tekst is geen geldige YAML (regel ${line})',
			'operation.layout.layouts.problemNotLayoutFile' => 'het is geen Ham2K-indelingsbestand',
			'operation.layout.layouts.problemNewerVersion' => 'het is geschreven door een nieuwere versie van de app',
			'operation.layout.layouts.problemNoArrangement' => 'het bevat geen opstelling',
			'operation.layout.layouts.problemMalformed' => 'een deel ervan volgt het indelingsformaat niet',
			'operation.layout.layouts.problemTooLarge' => 'het is te groot',
			'operation.layout.layouts.importPickerFailed' => ({required Object error}) => 'Kon het bestand niet openen: ${error}',
			'operation.layout.layouts.importFailed' => ({required Object error}) => 'Kon de indeling niet importeren: ${error}',
			'operation.layout.layouts.duplicateFailed' => ({required Object error}) => 'Kon de indeling niet kopiëren: ${error}',
			'operation.layout.layouts.importNothing' => 'Geen paneel gekozen, dus er is niets geïmporteerd.',
			'operation.layout.layouts.importSkipped' => ({required Object panels}) => 'Weggelaten: ${panels}',
			'operation.layout.layouts.importKeptPinned' => ({required Object panels}) => '${panels} behouden: de opstelling voor kleine schermen kan niet zonder.',
			'operation.layout.layouts.notOffered' => 'Niet beschikbaar in deze weergave',
			'operation.layout.layouts.alreadyPlaced' => 'Staat al in deze indeling',
			'operation.layout.layouts.needsExtension' => ({required Object name}) => 'Vereist ${name}',
			'operation.layout.layouts.listRecoveredTitle' => 'Namen van indelingen konden niet worden gelezen',
			'operation.layout.layouts.listRecoveredBody' => 'De lijst met indelingen van deze weergave kon niet worden gelezen. Alle indelingen zijn er nog, genummerd in plaats van met hun naam.',
			'operation.layout.editLayout' => 'Indeling bewerken',
			'operation.layout.editingLayout' => 'Indeling wordt bewerkt',
			'operation.layout.editingLayoutShort' => 'Bewerken',
			'operation.layout.revertLayout' => 'Indelingswijzigingen weggooien',
			'operation.layout.done' => 'Klaar',
			'operation.layout.layoutUnreadableTitle' => 'Indeling kon niet worden gelezen',
			'operation.layout.layoutUnreadableBody' => 'Je opgeslagen indeling kon niet worden gelezen, dus de standaardopstelling wordt getoond. Je origineel wordt pas overschreven als je ervoor kiest deze te houden.',
			'operation.layout.layoutUnreadableAction' => 'Deze indeling gebruiken',
			'operation.layout.panelRenderFailed' => ({required Object panel}) => '${panel} kon niet worden weergegeven',
			'operation.layout.panelOverCharacters' => ({required Object panel, required Object max}) => '${panel} kon niet worden weergegeven: het stuurde meer dan ${max} tekens',
			'operation.layout.panelOverElements' => ({required Object panel, required Object max}) => '${panel} kon niet worden weergegeven: de afbeelding heeft meer dan ${max} elementen',
			'operation.layout.panelOverDepth' => ({required Object panel, required Object max}) => '${panel} kon niet worden weergegeven: de afbeelding is meer dan ${max} niveaus diep genest',
			'operation.layout.panelNotArtwork' => ({required Object panel}) => '${panel} kon niet worden weergegeven: de afbeelding staat niet op zichzelf',
			'operation.layout.panelOverLayers' => ({required Object panel, required Object max}) => '${panel} kon niet worden weergegeven: de scène heeft meer dan ${max} lagen',
			'operation.layout.panelOverControls' => ({required Object panel, required Object max}) => '${panel} kon niet worden weergegeven: de scène heeft meer dan ${max} bedieningselementen',
			'operation.layout.panelOverItems' => ({required Object panel, required Object max}) => '${panel} kon niet worden weergegeven: een deel van de scène heeft meer dan ${max} items',
			'operation.layout.panelOverStringLength' => ({required Object panel, required Object max}) => '${panel} kon niet worden weergegeven: een tekst in de scène is langer dan ${max} tekens',
			'operation.layout.panelOverLayoutDepth' => ({required Object panel, required Object max}) => '${panel} kon niet worden weergegeven: de indeling is meer dan ${max} niveaus diep genest',
			'operation.layout.panelRenderRetry' => 'Opnieuw proberen',
			'operation.layout.panelActionFailed' => 'Die paneelactie is mislukt. Probeer het opnieuw.',
			'operation.layout.panels.loggingDescription' => 'Het logboek en de invoervelden',
			'operation.layout.panels.infoDescription' => 'Wat we weten over het gewerkte station',
			'operation.layout.panels.infoTheme' => 'Thema',
			'operation.layout.panels.infoThemeApp' => 'Automatisch',
			'operation.layout.panels.infoThemeGray' => 'Grijs',
			'operation.layout.panels.infoThemeMuted' => 'Gedempt',
			'operation.layout.panels.infoThemeContrast' => 'Contrast',
			'operation.layout.panels.infoThemeTeal' => 'Blauwgroen',
			'operation.layout.panels.infoChecklistStyle' => 'Checkliststijl',
			'operation.layout.panels.infoHighlightPending' => 'Openstaande markeren',
			'operation.layout.panels.infoHighlightWorked' => 'Gewerkte markeren',
			'operation.layout.panels.spotsDescription' => 'Spots van de clusters en activiteitenprogramma\'s',
			'operation.layout.panels.mapDescription' => 'Waar de QSO\'s zijn',
			'operation.layout.panels.summariesDescription' => 'De statistieken en scores van de activatie, in de secties en volgorde die jij kiest',
			'operation.layout.panels.summariesSections' => 'Secties en volgorde',
			'operation.layout.panels.summariesDays' => 'Per dag',
			'operation.layout.panels.summariesReset' => 'Lijst herstellen',
			'operation.layout.panels.summariesAllHidden' => 'Alle secties zijn verborgen. Kies in de instellingen van dit paneel welke je wilt tonen.',
			'operation.layout.panels.clockDescription' => 'Een klok, in elke tijdzone',
			'operation.layout.panels.clockFace' => 'Wijzerplaat',
			'operation.layout.panels.clockFaceLcd' => 'LCD',
			'operation.layout.panels.clockFaceAnalog' => 'Analoog',
			'operation.layout.panels.clockZone' => 'Tijdzone',
			'operation.layout.panels.clockZoneUtc' => 'UTC',
			'operation.layout.panels.clockZoneDevice' => 'Dit apparaat',
			'operation.layout.panels.clockShowSeconds' => 'Seconden tonen',
			'operation.layout.panels.weatherDescription' => 'Het weer nu en de komende acht uur, waar je actief bent',
			'operation.layout.panels.weatherUseOperationLocation' => 'Locatie van de activatie gebruiken',
			'operation.layout.panels.weatherLocation' => 'Locatie',
			'operation.layout.panels.weatherLocationDescription' => 'Een grid (FN31pr) of lat,lon. Genegeerd zolang \'Locatie van de activatie gebruiken\' is aangevinkt.',
			'operation.layout.panels.weatherNoLocation' => 'Geen locatie ingesteld. Geef dit paneel een locatie in de instellingen, of plaats het in een activatie die er een heeft.',
			'operation.layout.panels.weatherBadLocation' => ({required Object location}) => 'Kon de locatie ${location} niet lezen. Gebruik een grid zoals FN31pr, of 42.36,-71.06.',
			'operation.layout.panels.weatherUnreachable' => 'Kon Open-Meteo niet bereiken — geen netwerk? We proberen het zo opnieuw.',
			'operation.layout.panels.weatherUnreadable' => 'Open-Meteo antwoordde, maar met niets leesbaars. We proberen het zo opnieuw.',
			'operation.layout.panels.weatherGusts' => ({required Object speed}) => 'windstoten ${speed}',
			'operation.layout.panels.panelAgeNow' => 'zojuist',
			'operation.layout.panels.panelAgeMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} min geleden', other: '${count} min geleden', ), 
			'operation.layout.panels.panelAgeHours' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} uur geleden', other: '${count} uur geleden', ), 
			'operation.layout.panels.weatherConditions.unknown' => 'Onbekend',
			'operation.layout.panels.weatherConditions.sunny' => 'Zonnig',
			'operation.layout.panels.weatherConditions.clear' => 'Helder',
			'operation.layout.panels.weatherConditions.mainlySunny' => 'Overwegend zonnig',
			'operation.layout.panels.weatherConditions.mainlyClear' => 'Overwegend helder',
			'operation.layout.panels.weatherConditions.partlyCloudy' => 'Half bewolkt',
			'operation.layout.panels.weatherConditions.cloudy' => 'Bewolkt',
			'operation.layout.panels.weatherConditions.foggy' => 'Mistig',
			'operation.layout.panels.weatherConditions.rimeFog' => 'Aanvriezende mist',
			'operation.layout.panels.weatherConditions.lightDrizzle' => 'Lichte motregen',
			'operation.layout.panels.weatherConditions.drizzle' => 'Motregen',
			'operation.layout.panels.weatherConditions.heavyDrizzle' => 'Zware motregen',
			'operation.layout.panels.weatherConditions.lightFreezingDrizzle' => 'Lichte aanvriezende motregen',
			'operation.layout.panels.weatherConditions.freezingDrizzle' => 'Aanvriezende motregen',
			'operation.layout.panels.weatherConditions.lightRain' => 'Lichte regen',
			'operation.layout.panels.weatherConditions.rain' => 'Regen',
			'operation.layout.panels.weatherConditions.heavyRain' => 'Zware regen',
			'operation.layout.panels.weatherConditions.lightFreezingRain' => 'Lichte ijzel',
			'operation.layout.panels.weatherConditions.freezingRain' => 'IJzel',
			'operation.layout.panels.weatherConditions.lightSnow' => 'Lichte sneeuw',
			'operation.layout.panels.weatherConditions.snow' => 'Sneeuw',
			'operation.layout.panels.weatherConditions.heavySnow' => 'Zware sneeuw',
			'operation.layout.panels.weatherConditions.snowGrains' => 'Motsneeuw',
			'operation.layout.panels.weatherConditions.lightShowers' => 'Lichte buien',
			'operation.layout.panels.weatherConditions.showers' => 'Buien',
			'operation.layout.panels.weatherConditions.heavyShowers' => 'Zware buien',
			'operation.layout.panels.weatherConditions.lightSnowShowers' => 'Lichte sneeuwbuien',
			'operation.layout.panels.weatherConditions.snowShowers' => 'Sneeuwbuien',
			'operation.layout.panels.weatherConditions.thunderstorm' => 'Onweer',
			'operation.layout.panels.weatherConditions.lightThunderstormsWithHail' => 'Licht onweer met hagel',
			'operation.layout.panels.weatherConditions.thunderstormWithHail' => 'Onweer met hagel',
			'operation.layout.panels.websiteDescription' => 'Een webpagina naar keuze, in een paneel',
			'operation.layout.panels.websiteUrl' => 'Adres',
			'operation.layout.panels.websiteRefresh' => 'Verversen',
			'operation.layout.panels.websiteRefreshNever' => 'Nooit',
			'operation.layout.panels.websiteRefresh1' => 'Elke minuut',
			'operation.layout.panels.websiteRefresh5' => 'Elke 5 minuten',
			'operation.layout.panels.websiteRefresh15' => 'Elke 15 minuten',
			'operation.layout.panels.websiteTitle' => 'Paneelnaam',
			'operation.layout.panels.websiteRefreshNow' => 'Nu verversen',
			'operation.layout.panels.websiteNoUrl' => 'Nog geen adres. Open de instellingen van dit paneel om een pagina te kiezen.',
			'operation.layout.panels.websiteBadUrl' => 'Dat lijkt geen webadres. Het moet beginnen met https://',
			'operation.layout.panels.websiteNotHttps' => 'Hier kunnen alleen adressen met https:// worden getoond.',
			'operation.layout.panels.websiteUnsupported' => 'Webpagina\'s kunnen op dit systeem niet in een paneel worden getoond.',
			'operation.layout.panels.websiteOpenExternally' => 'Openen in browser',
			'operation.layout.panels.websiteLoadFailed' => ({required Object reason}) => 'Kon de pagina niet laden: ${reason}',
			'operation.layout.panels.websiteBack' => ({required Object site}) => 'Terug naar ${site}',
			'operation.layout.panels.remoteScreenDescription' => 'Een scherm, app of venster dat een van je andere apparaten deelt.',
			'operation.layout.panels.remoteScreenTarget' => 'Scherm',
			'operation.layout.panels.remoteScreenChoose' => 'Kies een scherm…',
			'operation.layout.panels.remoteScreenPickerTitle' => 'Gedeelde schermen',
			'operation.layout.panels.remoteScreenPickerEmpty' => 'Geen van je apparaten deelt een scherm. Zet Schermen en vensters delen aan onder Instellingen → Andere apparaten, op het apparaat dat je wilt zien.',
			'operation.layout.panels.remoteScreenUnset' => 'Geen scherm gekozen. Open de instellingen van dit paneel om er een te kiezen dat je andere apparaten delen.',
			'operation.layout.panels.remoteScreenConnecting' => 'Verbinden…',
			'operation.layout.panels.remoteScreenPeerAway' => 'Dat apparaat is nu niet verbonden.',
			'operation.layout.panels.remoteScreenNotOffered' => 'Dat apparaat deelt dit scherm niet meer.',
			'operation.layout.panels.remoteScreenNoListener' => 'Dat apparaat kan geen verbindingen aannemen — controleer de firewall.',
			'operation.layout.panels.remoteScreenNoLan' => 'Schermen worden alleen via het lokale netwerk gedeeld, niet via Bluetooth.',
			'operation.layout.panels.remoteScreenRefused' => 'Dat apparaat wilde dit scherm niet delen.',
			'operation.layout.panels.remoteScreenAdjust' => 'Weergave aanpassen',
			'operation.layout.panels.remoteScreenDetail' => 'Detail',
			'operation.layout.panels.remoteScreenDetailStandard' => 'Standaard',
			'operation.layout.panels.remoteScreenDetailHigh' => 'Hoog',
			'operation.layout.panels.remoteScreenDetailMaximum' => 'Maximaal',
			'operation.layout.panels.remoteScreenAdjustDone' => 'OK',
			'operation.layout.panels.remoteScreenZoomIn' => 'Inzoomen',
			'operation.layout.panels.remoteScreenZoomOut' => 'Uitzoomen',
			'operation.layout.panels.remoteScreenStopped' => 'Dat scherm of venster wordt niet meer getoond.',
			'operation.layout.panels.remoteScreenCaptureFailed' => 'Dat apparaat kon dat scherm niet vastleggen — mogelijk is toestemming voor schermopname nodig.',
			'operation.layout.panels.remoteScreenNoAnswer' => 'Dat apparaat reageerde niet. Mogelijk staat schermdelen niet aan.',
			'operation.layout.panels.remoteScreenNoMedia' => 'Kon geen verbinding openen voor het beeld. Controleer de firewall op dit apparaat.',
			'operation.layout.panels.remoteScreenWrongAddress' => 'Dat apparaat weigerde de verbinding voor het beeld, omdat die van een ander netwerkadres kwam. Zit dit apparaat op meer dan één netwerk, gebruik er dan maar één.',
			'operation.layout.panels.solarDescription' => 'Zonne- en geomagnetische omstandigheden, met propagatie per band',
			'operation.layout.panels.solarUnreachable' => 'Kon hamqsl.com niet bereiken — geen netwerk? We proberen het zo opnieuw.',
			'operation.layout.panels.solarUnreadable' => 'hamqsl.com antwoordde, maar niet met bruikbare gegevens. We proberen het zo opnieuw.',
			'operation.layout.panels.solarAIndex' => 'A',
			'operation.layout.panels.solarKIndex' => 'Kp',
			'operation.layout.panels.solarBandDay' => 'Dag',
			'operation.layout.panels.solarBandNight' => 'Nacht',
			'operation.layout.panels.solarBandGood' => 'Goed',
			'operation.layout.panels.solarBandFair' => 'Redelijk',
			'operation.layout.panels.solarBandPoor' => 'Slecht',
			'operation.layout.panels.solarSources' => ({required Object primary, required Object secondary}) => 'Bronnen: ${primary}, ${secondary}',
			'operation.layout.panels.remoteScreenDegraded' => 'De verbinding heeft het moeilijk — frames worden overgeslagen.',
			'operation.layout.panels.remoteScreenStalled' => 'Er komen geen frames meer door — deze verbinding is mogelijk te traag.',
			'operation.layout.panels.radioDescription' => 'Het frontpaneel van een radio — frequentie, mode en vermogen, via CAT-besturing',
			'operation.layout.panels.radioStyle' => 'Stijl',
			'operation.layout.panels.radioStyleLcd' => 'LCD',
			'operation.layout.panels.radioStyleModern' => 'Modern',
			'operation.layout.panels.radioRadio' => 'Radio',
			'operation.layout.panels.radioAutoNamed' => ({required Object name}) => 'VFO A — ${name}',
			'operation.layout.panels.radioAutoNone' => 'VFO A — geen radio aangewezen',
			'operation.layout.panels.radioNoRadio' => 'Geen radio om te tonen. Kies er een in de instellingen van dit paneel, of voeg er een toe onder Stationsconfiguratie.',
			'operation.layout.panels.radioNotConfigured' => 'Deze radio is nog niet geconfigureerd. Kies de poort of het adres onder Stationsconfiguratie.',
			'operation.layout.panels.radioNoFrequency' => '—',
			'operation.layout.panels.radioOff' => 'Radio niet verbonden',
			'operation.layout.panels.radioWatts' => 'W',
			'operation.layout.panels.radioConnect' => 'Deze radio verbinden',
			'operation.layout.panels.radioDisconnect' => 'Verbinding met deze radio verbreken',
			'operation.layout.panels.radioStopConnecting' => 'Stoppen met verbinden van deze radio',
			'operation.layout.panels.radioStale' => 'GEEN GEGEVENS',
			'operation.layout.panels.radioTransmitting' => 'TX',
			'operation.layout.panels.radioSwr' => 'SWR',
			'operation.layout.panels.radioAlc' => 'ALC',
			'operation.layout.panels.radioComp' => 'COMP',
			'operation.layout.panels.radioVolts' => 'V',
			'operation.layout.panels.radioSwrHigh' => 'hoge SWR',
			'operation.layout.panels.rotatorNoRotator' => 'Geen rotor om te tonen. Kies er een in de instellingen van dit paneel, of voeg er een toe onder Stationsconfiguratie.',
			'operation.layout.panels.rotatorNoLocation' => 'Geen locatie om een kaart op te centreren. Stel er een in via de instellingen van dit paneel.',
			'operation.layout.panels.rotatorDisconnected' => 'niet verbonden',
			'operation.layout.panels.rotatorNoReading' => '—',
			'operation.layout.panels.rotatorNotResponding' => 'reageert niet',
			'operation.layout.panels.rotatorResetView' => 'Toon de hele kaart weer',
			'operation.layout.panels.mapResetView' => 'Terug naar de eigen weergave van het paneel',
			'operation.layout.panels.rotatorElevation' => ({required Object degrees}) => '${degrees}° el',
			'operation.layout.panels.rotatorNorth' => 'N',
			'operation.layout.panels.rotatorEast' => 'O',
			'operation.layout.panels.rotatorSouth' => 'Z',
			'operation.layout.panels.rotatorWest' => 'W',
			'operation.layout.htmlPanelUnsupported' => 'Dit paneel heeft een webweergave nodig, die dit platform niet biedt',
			'operation.layout.htmlPanelUnsupportedOnWeb' => 'Dit paneel heeft een sandbox nodig die de webversie niet kan bieden',
			'operation.export.title' => 'Activatie-exports',
			'operation.export.titleWithCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'Activatie-exports: ${n} QSO', other: 'Activatie-exports: ${n} QSO\'s', ), 
			'operation.export.logTitle' => 'Logboekexports',
			'operation.export.chaseTitle' => 'Jaagexports',
			'operation.export.filesTitle' => 'Bestandsexports',
			'operation.export.cloudSync' => 'Ham2K-cloudsynchronisatie',
			'operation.export.syncNow' => 'Nu synchroniseren',
			'operation.export.syncOff' => 'Synchronisatie staat uit',
			'operation.export.syncFailed' => ({required Object error}) => 'Synchronisatie mislukt: ${error}',
			'operation.export.syncNotRun' => 'Synchronisatie is niet uitgevoerd. Controleer Cloudsynchronisatie in Instellingen.',
			'operation.export.syncedOperation' => 'Activatie is gesynchroniseerd',
			'operation.export.unsyncedOperation' => 'Activatie heeft niet-gesynchroniseerde wijzigingen',
			'operation.export.qsosInOperation' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} QSO in deze activatie', other: '${n} QSO\'s in deze activatie', ), 
			'operation.export.qsosToExport' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} QSO te exporteren', other: '${n} QSO\'s te exporteren', ), 
			'operation.export.progressTitle' => 'Exporteren',
			'operation.export.progressCount' => ({required num count, required Object done, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${done} van ${n} QSO', other: '${done} van ${n} QSO\'s', ), 
			'operation.export.qsosSynced' => ({required Object total}) => 'Alle ${total} QSO\'s zijn gesynchroniseerd',
			'operation.export.qsosPending' => ({required Object pending, required Object total}) => '${pending} van ${total} QSO\'s wachten op synchronisatie',
			'operation.export.eventsSynced' => ({required Object total}) => '${total} gebeurtenismarkeringen gesynchroniseerd',
			'operation.export.eventsPending' => ({required Object pending, required Object total}) => '${pending} van ${total} gebeurtenismarkeringen in afwachting',
			'operation.export.loading' => 'Exportopties laden…',
			'operation.export.noOptions' => 'Geen exportformaten beschikbaar (extensies nog aan het starten?)',
			'operation.export.nothingLogged' => 'Nog niets te exporteren — deze activatie heeft geen QSO\'s.',
			'operation.export.share' => 'Delen',
			'operation.export.saveFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} bestand opslaan', other: '${n} bestanden opslaan', ), 
			'operation.export.shareFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} bestand delen', other: '${n} bestanden delen', ), 
			'operation.export.exportFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} bestand exporteren', other: '${n} bestanden exporteren', ), 
			'operation.export.downloadFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} bestand downloaden', other: '${n} bestanden downloaden', ), 
			'operation.export.saveCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} gecombineerd bestand opslaan', other: '${n} gecombineerde bestanden opslaan', ), 
			'operation.export.saveAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} bestand opslaan', other: 'Alle ${n} bestanden opslaan', ), 
			'operation.export.shareCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} gecombineerd bestand delen', other: '${n} gecombineerde bestanden delen', ), 
			'operation.export.shareAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} bestand delen', other: 'Alle ${n} bestanden delen', ), 
			'operation.export.exportCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} gecombineerd bestand exporteren', other: '${n} gecombineerde bestanden exporteren', ), 
			'operation.export.exportAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} bestand exporteren', other: 'Alle ${n} bestanden exporteren', ), 
			'operation.export.downloadCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} gecombineerd bestand downloaden', other: '${n} gecombineerde bestanden downloaden', ), 
			'operation.export.downloadAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} bestand downloaden', other: 'Alle ${n} bestanden downloaden', ), 
			'operation.export.saveOne' => ({required Object name}) => '${name} opslaan',
			'operation.export.shareOne' => ({required Object name}) => '${name} delen',
			'operation.export.exportOne' => ({required Object name}) => '${name} exporteren',
			'operation.export.downloadOne' => ({required Object name}) => '${name} downloaden',
			'operation.export.stashFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} bestand opslaan in Stash', other: '${n} bestanden opslaan in Stash', ), 
			'operation.export.stashCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} gecombineerd bestand opslaan in Stash', other: '${n} gecombineerde bestanden opslaan in Stash', ), 
			'operation.export.stashAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} bestand opslaan in Stash', other: 'Alle ${n} bestanden opslaan in Stash', ), 
			'operation.export.settingsButton' => 'Exportinstellingen',
			'operation.export.settingsTitle' => 'Exportinstellingen',
			'operation.export.compactFileNames.title' => 'Gebruik compacte bestandsnamen',
			'operation.export.compactFileNames.descriptionOn' => 'Korte namen voor uploaders, zoals N0CALL@US-1234-20260727.adi',
			'operation.export.compactFileNames.descriptionOff' => 'Leesbare namen, zoals 2026-07-27 N0CALL at US-1234.adi',
			'operation.export.includePrivateData.title' => 'Privégegevens opnemen',
			'operation.export.includePrivateData.descriptionOn' => 'Namen, adressen, e-mails, grids en notities worden opgenomen',
			'operation.export.includePrivateData.descriptionOff' => 'Namen, adressen, e-mails, grids en notities worden weggelaten',
			'operation.export.includePrivateData.note' => 'De volledige ADIF-export bevat altijd alles',
			'operation.export.resultTitle' => 'Export voltooid',
			'operation.export.resultFailedTitle' => 'Export mislukt',
			'operation.export.resultPartialTitle' => 'Export onvolledig',
			'operation.export.replaceTitle' => 'Bestaande bestanden vervangen?',
			'operation.export.replace' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${names} staat al in deze map. Vervangen?', other: '${count} van deze bestanden staan al in deze map: ${names}. Vervangen?', ), 
			'operation.export.replaceConfirm' => 'Vervangen',
			'operation.export.notGenerated' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'Dit bestand kon niet worden gemaakt:', other: 'Deze bestanden konden niet worden gemaakt:', ), 
			'operation.export.saveSuccess' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} bestand geëxporteerd naar ${path}', other: '${n} bestanden geëxporteerd naar ${path}', ), 
			'operation.export.saveSuccessNamed' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} bestand geëxporteerd: ${path}', other: '${n} bestanden geëxporteerd: ${path}', ), 
			'operation.export.shareSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} bestand gedeeld', other: '${n} bestanden gedeeld', ), 
			'operation.export.downloadSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} bestand gedownload', other: '${n} bestanden gedownload', ), 
			'operation.export.exportFailed' => ({required Object error}) => 'Export mislukt: ${error}',
			'operation.export.stash.needsEmailTitle' => 'Voeg eerst een e-mailadres toe',
			'operation.export.stash.needsEmailBody' => 'Ham2K File Stash stuurt je bestanden naar het e-mailadres van je LoFi-account, en daarmee log je in op stash.ham2k.net. Je account heeft nog geen bevestigd adres — voeg het toe in Instellingen › Cloudsynchronisatie.',
			'operation.export.stash.openSyncSettings' => 'Cloudsynchronisatie openen',
			'operation.export.stash.replaceTitle' => 'Recente stash wordt vervangen',
			'operation.export.stash.replaceBody' => ({required Object name}) => 'Je hebt “${name}” minder dan 6 uur geleden verstuurd en het is nog niet gedownload. Gratis accounts bewaren één stash tegelijk, dus als je nu verstuurt, wordt die vervangen.',
			'operation.export.stash.replaceConfirm' => 'Toch versturen',
			'operation.export.stash.failedTitle' => 'Kon niet versturen naar Ham2K File Stash',
			'operation.export.stash.sentTitle' => 'Verstuurd naar Ham2K File Stash',
			'operation.export.stash.retrieve' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'Je kunt dit bestand ophalen door **[stash.ham2k.net](https://stash.ham2k.net)** in een willekeurige browser te bezoeken.', other: 'Je kunt deze bestanden ophalen door **[stash.ham2k.net](https://stash.ham2k.net)** in een willekeurige browser te bezoeken.', ), 
			'operation.export.stash.mayHaveArrived' => 'Geen reactie van de stash — het bestand is mogelijk toch aangekomen. Kijk op stash.ham2k.net voordat je opnieuw verstuurt',
			'operation.export.stash.notSent' => 'niet verstuurd',
			'operation.export.stash.notArrived' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'Dit bestand is niet aangekomen:', other: 'Deze ${n} bestanden zijn niet aangekomen:', ), 
			'operation.export.stash.emailOffer' => 'Of, voor je gemak, kunnen we je een e-mail met een directe link sturen.',
			'operation.export.stash.emailMe' => 'Stuur mij een link per e-mail',
			'operation.export.stash.emailSent' => 'We hebben je een downloadlink per e-mail gestuurd.',
			'operation.export.stash.emailFailed' => ({required Object error}) => 'Kon de e-mail niet versturen: ${error}',
			'operation.export.stash.freeTier' => 'Gratis accounts kunnen maar één stash tegelijk bewaren. Abonnees kunnen er zoveel bewaren als ze willen.',
			'operation.export.stash.sentStatus' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} bestand verstuurd naar Ham2K File Stash (stash.ham2k.net)', other: '${n} bestanden verstuurd naar Ham2K File Stash (stash.ham2k.net)', ), 
			'operation.export.push.title' => 'Synchroniseren & doorsturen naar diensten',
			'operation.export.push.pushOnlyTitle' => 'Doorsturen naar diensten',
			'operation.export.push.toSend' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} QSO te verzenden', other: '${n} QSO\'s te verzenden', ), 
			'operation.export.push.toDelete' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} te verwijderen', other: '${n} te verwijderen', ), 
			'operation.export.push.toSendTo' => ({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} QSO te verzenden naar ${destination}', other: '${n} QSO\'s te verzenden naar ${destination}', ), 
			'operation.export.push.allSent' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} QSO verzonden', other: 'Alle ${n} QSO\'s verzonden', ), 
			'operation.export.push.allSentTo' => ({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} QSO verzonden naar ${destination}', other: 'Alle ${n} QSO\'s verzonden naar ${destination}', ), 
			'operation.export.push.sentSoFar' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} QSO verzonden', other: '${n} QSO\'s verzonden', ), 
			'operation.export.push.nothingToSend' => 'Niets te verzenden',
			'operation.export.push.done' => 'Klaar',
			'operation.export.push.pending' => ({required Object count}) => '${count} in afwachting',
			'operation.export.push.completed' => ({required Object count}) => '${count} voltooid',
			'operation.export.push.button' => 'Doorsturen',
			'operation.export.push.buttonFor' => ({required Object name}) => 'Doorsturen: ${name}',
			'operation.export.push.progress' => ({required Object done, required Object total}) => '${done} van ${total} doorsturen…',
			'operation.export.push.failed' => ({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} mislukt: ${error}', other: '${n} mislukt, de eerste: ${error}', ), 
			'operation.export.push.pushFailed' => ({required Object error}) => 'Doorsturen mislukt: ${error}',
			'operation.export.push.timedOut' => 'De dienst deed er te lang over om te antwoorden, dus het doorsturen is gestopt. Stuur opnieuw door om het af te ronden.',
			'operation.export.push.loadFailed' => ({required Object error}) => 'Kon de diensten niet controleren: ${error}',
			'operation.export.push.checkFailed' => 'Kon niet controleren',
			'operation.export.push.review' => 'Bekijken',
			'operation.export.push.reviewFor' => ({required Object name}) => 'Bekijk de QSO\'s die ${name} niet heeft aangenomen',
			'operation.export.push.reviewNotKept' => 'Door een onverwachte oorzaak kon de lijst met fouten en andere problemen niet worden opgesteld. Stuur opnieuw door om het nog eens te proberen.',
			'operation.spots.empty' => 'Geen spots die aan je filters voldoen',
			'operation.spots.disabledNoLocal' => 'Spots uitgeschakeld voor deze activatie, geen handmatige invoer',
			'operation.spots.disabledLocalOff' => 'Spots uitgeschakeld voor deze activatie, schakel Lokale spots in via Instellingen › Spotting',
			'operation.spots.error' => ({required Object error}) => 'Spots laden mislukt: ${error}',
			'operation.spots.unknownBand' => 'Andere',
			'operation.spots.auto' => 'Automatisch',
			'operation.spots.autoValue' => ({required Object value}) => 'Automatisch (momenteel ${value})',
			'operation.spots.valueAuto' => ({required Object value}) => '${value} (auto)',
			'operation.spots.any' => 'Alle',
			'operation.spots.allBands' => 'Alle banden',
			'operation.spots.allModes' => 'Alle modes',
			'operation.spots.phoneAndCw' => 'SSB & CW',
			'operation.spots.spotsCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} spot', other: '${count} spots', ), 
			'operation.spots.spotsCountFiltered' => ({required Object count, required Object total}) => 'Toont ${count} van ${total} spots',
			'operation.spots.pendingUpdates' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'Ververs om ${count} update te zien', other: 'Ververs om ${count} updates te zien', ), 
			'operation.spots.ageMinutes' => ({required Object minutes}) => '${minutes} minuten',
			'operation.spots.callsOfNote' => 'Opmerkelijke roepnamen',
			'operation.spots.yourSpots' => 'Jouw spots',
			'operation.spots.picks' => 'Tips van assistenten',
			'operation.spots.hiddenByAssistants' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} spot verborgen door ${names}', other: '${count} spots verborgen door ${names}', ), 
			'operation.spots.showHidden' => 'Tonen',
			'operation.spots.hideHidden' => 'Verbergen',
			'operation.spots.allSpots' => 'Alle spots',
			'operation.spots.continents.af' => 'Afrika',
			'operation.spots.continents.as' => 'Azië',
			'operation.spots.continents.eu' => 'Europa',
			'operation.spots.continents.na' => 'Noord-Amerika',
			'operation.spots.continents.oc' => 'Oceanië',
			'operation.spots.continents.sa' => 'Zuid-Amerika',
			'operation.spots.continents.an' => 'Antarctica',
			'operation.spots.filters.title' => 'Spots filteren',
			'operation.spots.filters.band' => 'Band',
			'operation.spots.filters.mode' => 'Mode',
			'operation.spots.filters.age' => 'Ouderdom',
			'operation.spots.filters.sources' => 'Bronnen',
			'operation.spots.filters.continent' => 'Continent',
			'operation.spots.filters.sorting' => 'Sortering',
			'operation.spots.filters.sortByTime' => 'Op spottijd',
			'operation.spots.filters.sortByFrequency' => 'Op frequentie',
			'operation.spots.filters.sortByWanted' => 'Meest gezocht',
			'operation.spots.filters.groupByBand' => 'Groeperen per band',
			'operation.spots.filters.groupCallsWithNotes' => 'Roepnamen met notities groeperen',
			'operation.spots.filters.alertingOnly' => 'Alleen spots met meldingen',
			'operation.spots.filters.sourceNoReply' => 'Geen reactie',
			'operation.spots.filters.sourceError' => 'Fout',
			'operation.spots.filters.sourceLocal' => 'Hier ingevoerd',
			'operation.spots.unavailableTitle' => 'Spots niet beschikbaar',
			'operation.spots.unavailableText' => ({required Object sources}) => '${sources} reageerde niet.',
			'operation.spots.failedTitle' => 'Fout bij spotbron',
			'operation.spots.failedText' => ({required Object sources}) => '${sources} gaf een fout terug.',
			'operation.spots.slideLogIt' => 'Loggen',
			'operation.spots.slideIgnore' => 'Negeren',
			'operation.spots.slideRestore' => 'Herstellen',
			'operation.spots.logConflict.title' => 'Logpaneel is in gebruik',
			'operation.spots.logConflict.editingBody' => 'Je bewerkt een gelogd QSO. Deze spot in plaats daarvan loggen, of teruggaan en de bewerking afmaken?',
			'operation.spots.logConflict.composingBody' => 'Je bent begonnen met het invoeren van een QSO. Deze spot in plaats daarvan loggen, of teruggaan en afmaken wat je aan het typen was?',
			'operation.spots.logConflict.goBack' => 'Teruggaan',
			'operation.spots.logConflict.clearAndLog' => 'Wissen en spot loggen',
			'operation.import.integrationsTitle' => 'Integraties',
			'operation.import.integrationSettingsButton' => ({required Object title}) => 'Instellingen voor ${title}',
			'operation.import.manageIntegrationExtensions' => 'Beheer je integratie-extensies…',
			'operation.import.importAdifAction' => 'Importeer QSO\'s uit ADIF',
			'operation.import.protocolStatusReceiving' => 'Gegevens worden ontvangen',
			'operation.import.protocolStatusNoData' => 'Onlangs geen gegevens ontvangen',
			'operation.import.protocolBindError' => ({required Object error}) => 'Kon niet beginnen met luisteren: ${error}',
			'operation.import.protocolPortShared' => 'Poort in gebruik door een andere app',
			'operation.import.captureFailed' => ({required Object error}) => 'Binnenkomende QSO\'s konden niet worden opgeslagen en worden opnieuw geprobeerd: ${error}',
			'operation.import.listenFor' => ({required Object program}) => 'Luister naar ${program}',
			'operation.import.listenerOffer' => ({required Object program}) => 'Installeer de extensie om de QSO\'s te ontvangen die ${program} logt',
			'operation.import.heardSectionTitle' => 'Luisteren naar QSO\'s',
			'operation.import.senderThisComputer' => 'Deze computer',
			'operation.import.senderNetwork' => 'Het netwerk',
			'operation.import.senderNothingHeard' => 'Nog niets',
			'operation.import.senderComputer' => ({required Object name, required Object address}) => '${name} (${address})',
			'operation.import.thisDeviceNoAddress' => '(deze computer is met geen enkel netwerk verbonden)',
			'operation.import.senderApps' => ({required Object apps, required Object address}) => '${apps} op ${address}',
			'operation.import.senderAppsThisComputer' => ({required Object apps}) => '${apps} op deze computer',
			'operation.import.senderAppsNetwork' => ({required Object apps}) => '${apps} op het netwerk',
			'operation.import.senderAdded' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} QSO toegevoegd', other: '${count} QSO\'s toegevoegd', ), 
			'operation.import.senderWaiting' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} QSO wacht', other: '${count} QSO\'s wachten', ), 
			'operation.import.senderAddToOperation' => 'Voeg toe aan activatie',
			'operation.import.senderAddToChasing' => 'Voeg toe aan Jagen',
			'operation.import.senderStopAdding' => 'Stop met toevoegen',
			'operation.import.stationMismatch' => ({required Object call}) => 'Gelogd als ${call}, niet het station van deze activatie',
			'operation.import.stationMismatchChasing' => ({required Object call}) => 'Gelogd als ${call}, niet het station waarmee je jaagt',
			'operation.import.discardAction' => 'Weggooien',
			'operation.import.waitingStatus' => ({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} nieuw QSO van ${programs}', other: '${count} nieuwe QSO\'s van ${programs}', ), 
			'operation.import.gapDialogTitle' => 'Eerdere ontvangsten meenemen?',
			'operation.import.gapDialogBody' => ({required Object count}) => 'Er zijn eerder nog ${count} QSO\'s ontvangen, vóór een onderbreking in de gegevens. Die ook meenemen?',
			'operation.import.gapDialogRecentOnly' => 'Alleen de recente',
			'operation.import.gapDialogIncludeAll' => ({required Object count}) => 'Alle ${count} meenemen',
			'map.outlineIssue.link' => 'Problemen?',
			'map.outlineIssue.title' => 'Meld een probleem met een omtrek',
			'map.outlineIssue.reference' => 'Welke omtrek',
			'map.outlineIssue.severity' => 'Hoe erg is het?',
			'map.outlineIssue.minor' => 'Klein detail',
			'map.outlineIssue.major' => 'Groot probleem',
			'map.outlineIssue.explanation' => 'Wat is er mis mee?',
			'map.outlineIssue.explanationHint' => 'Wat er niet klopt aan de omtrek, en waar',
			'map.outlineIssue.send' => 'Verzenden',
			'map.outlineIssue.sending' => 'Je melding wordt verzonden — bedankt',
			'map.outlineIssue.copy' => 'Kopieer melding',
			'map.outlineIssue.notSent' => 'Kon de melding niet verzenden',
			'map.outlineIssue.copied' => 'Melding gekopieerd',
			'map.outlineIssue.notCopied' => 'Kon de melding niet kopiëren',
			'map.outlinesDisclaimer' => 'Omtrekken zijn alleen ter indicatie. Doe je eigen onderzoek!',
			'map.outlinesCredit' => ({required Object sources}) => 'Omtrekken: ${sources}',
			'map.boundariesCredit' => ({required Object sources}) => 'Grenzen: ${sources}',
			'map.facilitiesCredit' => ({required Object sources}) => 'Voorzieningen: ${sources}',
			'map.fullCredits' => 'Volledige bronvermelding',
			'map.fewerCredits' => 'Beknopte bronvermelding',
			'map.emptyState' => 'Nog geen QSO-locaties.\nQSO\'s met een grid, staat of land verschijnen hier.',
			'map.unavailable' => 'De kaart is nu niet beschikbaar.',
			'map.qthPopupTitle' => ({required Object grid}) => 'QTH: ${grid}',
			'map.distanceKm' => ({required Object distance}) => '${distance} km',
			'map.distanceMiles' => ({required Object distance}) => '${distance} mi',
			'map.flat' => 'Plat',
			'map.globe' => 'Globe',
			'map.zoomIn' => 'Inzoomen',
			'map.zoomOut' => 'Uitzoomen',
			'map.resetNorth' => 'Noorden weer boven',
			'map.postcard.button' => 'Activatie-ansichtkaart',
			'map.postcard.title' => ({required Object title}) => 'Ansichtkaart voor ${title}',
			'map.postcard.portrait' => 'Staand',
			'map.postcard.landscape' => 'Liggend',
			'map.postcard.square' => 'Vierkant',
			'map.postcard.save' => 'Opslaan…',
			'map.postcard.download' => 'Downloaden',
			'map.postcard.share' => 'Delen',
			'map.postcard.copy' => 'Kopiëren',
			'map.postcard.copied' => 'Gekopieerd naar het klembord',
			'map.postcard.saved' => ({required Object path}) => 'Opgeslagen in ${path}',
			'map.postcard.downloaded' => ({required Object name}) => '${name} gedownload',
			'map.postcard.savedMany' => ({required Object count, required Object path}) => '${count} afbeeldingen opgeslagen in ${path}',
			'map.postcard.savedFiles' => ({required Object names}) => '${names} opgeslagen',
			'map.postcard.savePartial' => ({required Object error, required Object names}) => '${error} — al opgeslagen: ${names}',
			_ => null,
		} ?? switch (path) {
			'map.postcard.savePartialFirst' => ({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${error} — de eerste pagina was al opgeslagen', other: '${error} — de eerste ${count} pagina\'s waren al opgeslagen', ), 
			'map.postcard.saveToPhotos' => 'Opslaan in Foto\'s',
			'map.postcard.saveToGallery' => 'Opslaan in galerij',
			'map.postcard.saveToFiles' => 'Opslaan in Bestanden…',
			'map.postcard.savedToPhotos' => 'Opgeslagen in Foto\'s',
			'map.postcard.savedManyToPhotos' => ({required Object count}) => '${count} afbeeldingen opgeslagen in Foto\'s',
			'map.postcard.savedToGallery' => 'Opgeslagen in de galerij',
			'map.postcard.savedManyToGallery' => ({required Object count}) => '${count} afbeeldingen opgeslagen in de galerij',
			'map.postcard.photosDenied' => 'Toegang tot Foto\'s staat uit voor deze app — sta Alleen foto\'s toevoegen toe in Instellingen',
			'map.postcard.photosRestricted' => 'Toevoegen aan Foto\'s is beperkt op dit apparaat, door Schermtijd of een apparaatprofiel',
			'map.postcard.downloadedMany' => ({required Object count}) => '${count} afbeeldingen downloaden — sta ze toe als de browser erom vraagt',
			'map.postcard.mapLeftOut' => 'De kaart is niet geladen en is daarom weggelaten',
			'map.postcard.withMapLeftOut' => ({required Object outcome}) => '${outcome} — de kaart is niet geladen en is daarom weggelaten',
			'map.postcard.continued' => ({required Object title}) => '${title} (vervolg)',
			'map.postcard.previousPage' => 'Vorige pagina',
			'map.postcard.nextPage' => 'Volgende pagina',
			'map.postcard.pageOf' => ({required Object page, required Object count}) => 'Pagina ${page} van ${count}',
			'map.postcard.bandQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} QSO', other: '${count} QSO', ), 
			'map.postcard.options' => 'Ansichtkaartopties',
			'map.postcard.bandLegend' => 'Toon bandlegenda',
			'map.postcard.grayline' => 'Toon grayline',
			'map.postcard.sectionsAndOrder' => 'Secties en volgorde van de samenvatting',
			'map.postcard.sectionDays' => 'Per dag',
			'map.postcard.reset' => 'Resetten',
			'map.postcard.failed' => ({required Object error}) => 'Kon de ansichtkaart niet maken: ${error}',
			'map.postcard.mapNotReady' => 'De kaart is niet volledig geladen. Controleer de verbinding en probeer het opnieuw.',
			'map.postcard.saveFailed' => ({required Object error}) => 'Kon de ansichtkaart niet opslaan: ${error}',
			'map.postcard.copyFailed' => 'Het klembord nam de afbeelding niet aan. Probeer het opnieuw.',
			'map.postcard.shareFailed' => 'Kon de ansichtkaart niet delen. Probeer het opnieuw.',
			'map.postcard.fileName' => 'ansichtkaart',
			'mapsView.title' => 'Kaarten',
			'mapsView.searchHint' => 'Zoek parken, toppen en meer',
			'mapsView.activities' => 'Activiteiten',
			'mapsView.layers' => 'Lagen',
			'mapsView.baseMap' => 'Basiskaart',
			'mapsView.satellite' => 'Satelliet (Esri)',
			'mapsView.facilities' => 'Parkvoorzieningen',
			'mapsView.boundaries' => 'Grenzen',
			'mapsView.currentLocation' => 'Huidige locatie',
			'mapsView.noMatches' => ({required Object text}) => 'Niets gevonden voor “${text}”',
			'mapsView.picksAt' => ({required num count, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} referentie bij ${where}', other: '${count} referenties bij ${where}', ), 
			'mapsView.startOperation' => 'Start een activatie met deze referenties',
			'activitiesView.title' => 'Activiteiten',
			'activitiesView.activitiesCountZero' => 'Geen activiteiten geselecteerd',
			'activitiesView.activitiesCountOne' => '1 activiteit',
			'activitiesView.activitiesCountOther' => ({required Object count}) => '${count} activiteiten',
			'activitiesView.empty' => 'Nog geen activiteiten — gebruik Suggesties & zoeken hieronder om er een toe te voegen',
			'activitiesView.removeActivity' => 'Verwijderen',
			'activitiesView.openReferenceLink' => ({required Object name}) => 'Open ${name}',
			'activitiesView.editActivity' => 'Bewerk activiteit',
			'activitiesView.chooseLocation' => 'Kies op welke van de locaties je bent',
			'activitiesView.changeLocation' => ({required Object location}) => 'In ${location}. Wijzig locatie',
			'activitiesView.pickedLocation' => ({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${location} (van ${count} locatie)', other: '${location} (van ${count} locaties)', ), 
			'activitiesView.manageExtensions' => 'Beheer extensies',
			'activitiesView.manage' => 'Beheren',
			'activitiesView.activitiesTitle1' => ({required Object first}) => 'Activiteitstypen: ${first}',
			'activitiesView.activitiesTitle2' => ({required Object first, required Object second}) => 'Activiteitstypen: ${first} en ${second}',
			'activitiesView.activitiesTitleMore' => ({required Object first, required Object second, required Object more}) => 'Activiteitstypen: ${first}, ${second} en ${more} meer',
			'activitiesView.reference' => 'Referentie',
			'activitiesView.invalidReference' => 'Ongeldig',
			'activitiesView.duplicateReference' => 'Al toegevoegd',
			'activitiesView.gpsOrReference.title' => 'Welke locatie moeten we gebruiken?',
			'activitiesView.gpsOrReference.body' => ({required Object distance, required Object ref}) => 'Je GPS-locatie ligt ${distance} van ${ref}',
			'activitiesView.gpsOrReference.refBody' => ({required Object ref, required Object distance, required Object other}) => '${ref} ligt ${distance} van ${other}',
			'activitiesView.gpsOrReference.gps' => 'GPS-locatie',
			'activitiesView.gpsOrReference.currentGps' => 'Huidige GPS-locatie',
			'activitiesView.gpsOrReference.liveGps' => 'Live GPS-locatie',
			'activitiesView.gpsOrReference.liveGpsNow' => ({required Object grid}) => '${grid} nu — elke 5 minuten bijgewerkt',
			'activitiesView.gpsOrReference.liveGpsFailed' => 'Live GPS-locatie kon niet worden gewijzigd',
			'activitiesView.searchHint' => 'Zoek op naam, referentie of iets anders…',
			'activitiesView.noSuggestions' => 'Geen resultaten',
			'activitiesView.noSuggestionsHint' => 'Zoek hierboven op naam of nummer van de referentie',
			'activitiesView.noSuggestionsExample' => '(bijvoorbeeld \'trail\' of \'4556\')',
			'activitiesView.allOptions' => 'Activiteitstypen',
			'activitiesView.determiningLocation' => 'Huidige locatie bepalen…\nWachten op GPS-fix om referenties in de buurt te vinden',
			'activitiesView.locationUnavailableTitle' => 'Locatiegegevens niet beschikbaar',
			'activitiesView.locationDeniedTitle' => 'Locatietoestemming geweigerd',
			'activitiesView.locationBlockedTitle' => 'Locatietoestemming geblokkeerd',
			'activitiesView.noNearbyReason' => 'Kan referenties in de buurt niet bepalen',
			'activitiesView.locationManualHint' => ({required Object icon}) => 'Tik op ${icon} om je locatie handmatig in te voeren,\nof zoek referenties gewoon op naam',
			'activitiesView.locationGrantAction' => 'Sta locatietoegang toe',
			'activitiesView.locationSettingsAction' => 'Open Instellingen',
			'activitiesView.locationSettingsUnavailable' => 'Sta locatietoegang toe in je systeeminstellingen',
			'activitiesView.locationGrantRefused' => 'Nog steeds geen locatie — het systeem weigerde opnieuw',
			'activitiesView.searchUnavailableTitle' => 'Zoeken naar activiteiten niet beschikbaar',
			'activitiesView.searchUnavailableReason' => 'Een activiteitsextensie kon de zoekopdracht niet beantwoorden. Probeer het zo opnieuw.',
			'activitiesView.emptySheet' => 'Gebruik suggesties & zoeken hieronder om er een toe te voegen',
			'activitiesView.exports' => 'Exports',
			'activitiesView.exportLogs' => 'Exporteer logboeken',
			'activitiesView.tools' => 'Hulpmiddelen',
			'activitiesView.toolsTitle' => 'Activatiehulpmiddelen',
			'activitiesView.operationDetails' => 'Activatiegegevens',
			'activitiesView.share' => 'Delen',
			'activitiesView.shareOperation' => 'Deel activatie…',
			'activitiesView.sharingOperation' => 'Delen…',
			'activitiesView.sharedOperation' => 'Gedeelde activatie',
			'activitiesView.operatorTitle' => 'Operator',
			'activitiesView.joinCode' => 'Deelnamecode',
			'activitiesView.joinCodeHint' => 'Anderen kunnen met deze code aan deze activatie deelnemen',
			'activitiesView.joinCodeNotSynced' => 'Nog niet gesynchroniseerd',
			'activitiesView.joinCodeWaiting' => 'De code verschijnt zodra dit apparaat synchroniseert.',
			'activitiesView.newJoinCode' => 'Nieuwe code',
			'activitiesView.copyJoinCode' => 'Kopieer code',
			'activitiesView.copiedJoinCode' => 'Deelnamecode gekopieerd',
			'activitiesView.sharingAutoAdmit' => 'Accepteer alle nieuwe verzoeken als “kijker”',
			'activitiesView.sharingAutoAdmitOn' => 'Iedereen met de deelnamecode wordt zonder te vragen toegevoegd als “kijker”',
			'activitiesView.sharingAutoAdmitOff' => 'Elk lid moet handmatig worden goedgekeurd',
			'activitiesView.shareFailed' => 'Kon deze activatie niet delen',
			'activitiesView.sharingRequests' => 'Verzoeken',
			'activitiesView.sharingMembers' => 'Leden',
			'activitiesView.sharingRemoved' => 'Verwijderd',
			'activitiesView.sharingDevice' => ({required Object id}) => 'Apparaat #${id}',
			'activitiesView.sharingDeviceNamed' => ({required Object id, required Object name}) => 'Apparaat #${id} - ${name}',
			'activitiesView.sharingViewer' => 'Kijker',
			'activitiesView.sharingLogger' => 'Logger',
			'activitiesView.sharingEditor' => 'Bewerker',
			'activitiesView.sharingManager' => 'Beheerder',
			'activitiesView.sharingDecline' => 'Weigeren',
			'activitiesView.sharingRemove' => 'Verwijderen',
			'activitiesView.sharingLetBackIn' => 'Weer toelaten',
			'activitiesView.sharingRefusedTitle' => 'Lid niet gewijzigd',
			'activitiesView.sharingRefusedText' => 'Er is al eerder een andere beslissing over dit lid genomen.',
			'activitiesView.archive' => 'Archiveren',
			'activitiesView.deleteOperation' => 'Activatie verwijderen',
			'activitiesView.undeleteOperation' => 'Activatie herstellen',
			'activitiesView.alreadySelected' => 'Al geselecteerd',
			'activitiesView.selected' => 'Geselecteerd',
			'activitiesView.pickPosition' => ({required Object index, required Object count}) => '${index} van ${count}',
			'activitiesView.previousPick' => 'Vorig resultaat',
			'activitiesView.nextPick' => 'Volgend resultaat',
			'activitiesView.retiredReference' => 'Vervallen',
			'activitiesView.enableExtension' => ({required Object name}) => 'Schakel ${name} in',
			'activitiesView.enableExtensionHint' => 'Deze extensie past bij je zoekopdracht, maar is momenteel niet ingeschakeld',
			'activitiesView.enableExtensionForRefHint' => 'Deze extensie is voor een van de referenties van deze activatie, maar is momenteel niet ingeschakeld',
			'activitiesView.extensionNotRunning' => ({required Object name}) => '${name} is niet actief',
			'activitiesView.extensionNotRunningHint' => 'Deze extensie is uitgeschakeld, open Extensie-instellingen voor meer info',
			'activitiesView.installExtension' => ({required Object name}) => 'Installeer ${name}',
			'activitiesView.installExtensionHint' => 'Deze extensie past bij je zoekopdracht, maar is niet geïnstalleerd',
			'activitiesView.onlyCatalogMatches' => 'Geen resultaten\nSommige extensies in de catalogus hebben mogelijk resultaten.\nInstalleer ze hieronder bij Activiteitstypen.',
			'activitiesView.setupUnavailable' => 'Kon de instellingen van deze activiteit niet laden — probeer het opnieuw via Beheren',
			'activitiesView.controlsUnavailableTitle' => 'Bedieningselementen van activiteit niet beschikbaar',
			'activitiesView.controlsUnavailableReason' => 'Je referenties zijn veilig, maar bewerken is nu niet mogelijk.',
			'activitiesView.controlsUnavailableRetry' => 'Opnieuw proberen',
			'activitiesView.onlyDisabledMatches' => 'Geen resultaten\nSommige beschikbare extensies hebben mogelijk resultaten.\nSchakel ze hieronder in bij Activiteitstypen.',
			'activitiesView.onlyNotRunningMatches' => 'Geen resultaten\nSommige extensies die mogelijk resultaten hebben, zijn niet actief.\nZie Activiteitstypen hieronder.',
			'activitiesView.mapToggle' => 'Kaart',
			'activitiesView.searchToggle' => 'Zoeken',
			'activitiesView.addToOperation' => 'Voeg toe aan activatie',
			'activitiesView.addToOperationShort' => 'Voeg toe',
			'activitiesView.mapEmptyState' => 'Geen resultaten om op de kaart te tonen',
			'activitiesView.mapEmptyStateHint' => 'Ga terug naar de lijst, of zoek iets anders',
			'activitiesView.integrations' => 'Integraties',
			'loggingControls.timeUtc' => 'Tijd (UTC)',
			'loggingControls.timeInvalid' => 'Geen geldige tijd: typ bijv. 0802 of 08:02',
			'loggingControls.dateInvalid' => 'Geen geldige datum: typ bijv. 2026-12-12 of 20261212',
			'loggingControls.date' => 'Datum',
			'loggingControls.now' => 'Nu',
			'loggingControls.manualTimeSettings' => 'Handmatige tijd',
			'loggingControls.manualTimeIncrement' => 'Stap per QSO',
			'loggingControls.manualTimeIncrementNone' => 'Geen',
			'loggingControls.manualTimeIncrementMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} minuut', other: '${count} minuten', ), 
			'loggingControls.frequency' => 'Frequentie',
			'loggingControls.mode' => 'Mode',
			'loggingControls.theirCall' => 'Hun roepnaam',
			'loggingControls.noteField' => 'Notitie',
			'loggingControls.todoField' => 'To-do',
			'loggingControls.sent' => 'Verzonden',
			'loggingControls.rcvd' => 'Ontvangen',
			'loggingControls.more' => 'Meer',
			'loggingControls.revert' => 'Herstellen',
			'loggingControls.undoDelete' => 'Verwijderen ongedaan maken',
			'loggingControls.restore' => 'Terugzetten',
			'loggingControls.wipe' => 'Wissen',
			'loggingControls.undo' => 'Ongedaan maken',
			'loggingControls.pendingDeleteTapWarning' => 'Tik nog een keer op de prullenbak om dit QSO te verwijderen',
			'loggingControls.pendingDeleteClickWarning' => 'Klik nog een keer op de prullenbak om dit QSO te verwijderen',
			'loggingControls.deletedQsoWarning' => 'Verwijderd QSO',
			'loggingControls.pendingDeleteEventTapWarning' => ({required Object kind}) => 'Tik nog een keer op de prullenbak om deze ${kind} te verwijderen',
			'loggingControls.pendingDeleteEventClickWarning' => ({required Object kind}) => 'Klik nog een keer op de prullenbak om deze ${kind} te verwijderen',
			'loggingControls.deletedEventWarning' => ({required Object kind}) => '${kind} verwijderd',
			'loggingControls.timeControl' => 'Tijd',
			'loggingControls.radioControl' => 'Radio',
			'loggingControls.powerControl' => 'Vermogen',
			'loggingControls.notesControl' => 'Notities',
			'loggingControls.operatorControl' => 'Operator',
			'loggingControls.operatorField' => 'Operator',
			'loggingControls.stationCallsOnAir' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} roepnaam', other: '${count} roepnamen', ), 
			'loggingControls.editStationCalls' => 'Bewerk lijst',
			'loggingControls.stationCallsTitle' => 'Stationsroepnamen',
			'loggingControls.stationCallsHint' => 'Roepnamen die je hier toevoegt, tellen vanaf het volgende QSO. Een roepnaam die je hier verwijdert, behoudt de QSO\'s die er al onder zijn gelogd.',
			'loggingControls.stationCallsAdd' => 'Voeg een roepnaam toe',
			'loggingControls.stationCallsAddButton' => 'Toevoegen',
			'loggingControls.stationCallsRemove' => ({required Object call}) => 'Verwijder ${call}',
			'loggingControls.stationSaveFailed' => ({required Object error}) => 'Kon de operator- of stationsroepnamen niet wijzigen: ${error}',
			'loggingControls.power' => 'Vermogen',
			'loggingControls.powerUnit' => 'W',
			'loggingControls.controlSettings' => 'Logbediening',
			'loggingControls.spottingControl' => 'Spotting',
			'loggingControls.spottingSelfControl' => 'Zelfspotting',
			'loggingControls.spotSelfAt' => ({required Object freq}) => 'Zelfspotten op ${freq}',
			'loggingControls.spotOtherAt' => ({required Object call, required Object freq}) => 'Spot ${call} op ${freq}',
			'loggingControls.spotTooLate' => ({required Object call}) => 'Te laat om ${call} te spotten',
			'loggingControls.spotNoFreq' => 'Stel eerst een frequentie in om te spotten',
			'loggingControls.selfSpotDisabled' => 'Zelfspotten uitgeschakeld',
			'loggingControls.spotComment' => 'Opmerking',
			'loggingControls.spottingAutoControl' => 'Automatisch opnieuw spotten',
			'loggingControls.spotAutoEvery' => ({required Object minutes}) => 'Herhaal elke ${minutes} min',
			'loggingControls.spotAutoNext' => ({required Object time}) => 'Auto over ${time}. Stoppen?',
			'loggingControls.spotAutoInMinutes' => ({required Object minutes}) => 'Auto over ${minutes}m',
			'loggingControls.spotAutoInSeconds' => ({required Object seconds}) => 'Auto over ${seconds}s',
			'loggingControls.spotAutoInCount' => ({required Object seconds}) => 'Auto over ${seconds}',
			'loggingControls.spotAutoNotStarted' => 'Automatisch opnieuw spotten niet gestart: de spot is niet doorgekomen',
			'loggingControls.spotAutoMoved' => 'Automatisch opnieuw spotten niet gestart: de frequentie veranderde tijdens het spotten',
			'loggingControls.spotAutoStopped' => 'Automatisch opnieuw spotten gestopt',
			'loggingControls.spotAutoLeftFreq' => 'Automatisch opnieuw spotten gestopt: de frequentie is veranderd',
			'loggingControls.spotAutoNoFreq' => 'Automatisch opnieuw spotten gestopt: de radio meldt geen frequentie',
			'loggingControls.spotBusy' => 'Er wordt nog een andere spot verzonden',
			'loggingControls.bandOrFreqRequired' => 'Stel een frequentie of band in voordat je logt',
			'loggingControls.modeRequired' => 'Kies een mode voordat je logt',
			'loggingControls.localSpotNeedsFrequency' => 'Een lokale spot heeft een frequentie nodig',
			'loggingControls.localSpotNeedsLiveTime' => 'Lokale spots worden alleen bij de actuele tijd gemaakt',
			'loggingControls.localSpotsOff' => 'Lokale spots staan uit in Instellingen › Spotting',
			'loggingControls.incompleteExchange' => ({required Object fields}) => 'Vul ${fields} in, of zet een ? waar je het niet goed hebt ontvangen',
			'loggingControls.incompleteExchangeShift' => ({required Object fields}) => 'Vul ${fields} in, of zet een ? waar je het niet goed hebt ontvangen. Shift+Enter logt het zoals het is',
			'loggingControls.missingBand' => 'Geen band',
			'loggingControls.missingMode' => 'Geen mode',
			'loggingControls.saveFailed' => ({required Object error}) => 'Kon niet opslaan: ${error}',
			'loggingControls.deleteFailed' => ({required Object error}) => 'Kon niet verwijderen: ${error}',
			'loggingControls.slideNotLogged' => ({required Object call, required Object reason}) => '${call} niet gelogd. ${reason}',
			'loggingControls.slideNotLoggedPlain' => ({required Object call}) => '${call} niet gelogd',
			'loggingControls.slideNoCall' => 'Spot niet gelogd: er is geen roepnaam',
			'loggingControls.slideEditOpen' => 'Er staat een QSO open om te bewerken',
			'loggingControls.slideEntryInProgress' => 'In het logpaneel is een invoer bezig',
			'loggingControls.info.noQsos' => 'Nog geen QSO\'s… Laten we starten!',
			'loggingControls.info.qsoCountOne' => '1 QSO',
			'loggingControls.info.qsoCountOther' => ({required Object count}) => '${count} QSO\'s',
			'loggingControls.info.qsosInTime' => ({required Object count, required Object time}) => '${count} in ${time}',
			'loggingControls.info.ratePerHour' => ({required Object rate}) => '${rate} QSO/u',
			'loggingControls.info.rateWithSplit' => ({required Object rate, required Object paused, required Object active}) => '${rate} (${paused} gepauzeerd, ${active} actief)',
			'loggingControls.info.ratePerDay' => ({required Object rate}) => '${rate} QSO/dag',
			'loggingControls.info.sinceLast' => ({required Object time}) => '${time} sinds de laatste',
			'loggingControls.info.ratePer10' => ({required Object rate}) => '${rate} Q/h voor de laatste 10',
			'loggingControls.info.ratePer100' => ({required Object rate}) => '${rate} Q/h voor de laatste 100',
			'loggingControls.info.distanceTo' => ({required Object distance}) => '${distance} naar',
			'loggingControls.info.distanceBearingTo' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) naar',
			'loggingControls.info.distanceBearingsTo' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) naar',
			'loggingControls.info.distanceAway' => ({required Object distance}) => '${distance} verwijderd',
			'loggingControls.info.distanceBearingAway' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) verwijderd',
			'loggingControls.info.distanceBearingsAway' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) verwijderd',
			'loggingControls.info.noticeFromScorer' => ({required Object scorer, required Object notice}) => '${scorer}: ${notice}',
			'loggingControls.info.noticeDupe' => 'Dupe!',
			'loggingControls.info.noticeNewBand' => 'Nieuwe band',
			'loggingControls.info.noticeNewMode' => 'Nieuwe mode',
			'loggingControls.info.noticeNewDXCC' => 'Nieuwe DXCC',
			'loggingControls.info.noticeNewState' => 'Nieuwe staat',
			'loggingControls.info.noticeNewProvince' => 'Nieuwe provincie',
			'loggingControls.info.noticeNewDay' => 'Nieuwe dag',
			'loggingControls.info.noticeNewRef' => 'Nieuwe ref',
			'loggingControls.info.noticeNewMult' => 'Nieuwe multiplier',
			'loggingControls.info.noticeNewZone' => 'Nieuwe zone',
			'loggingControls.info.noticeInvalidMode' => 'Verkeerde mode',
			'loggingControls.info.noticeInvalidBand' => 'Verkeerde band',
			'loggingControls.info.noticeInvalidCategory' => 'Niet werkbaar',
			'loggingControls.info.noticeOverTime' => 'Tijd verstreken',
			'loggingControls.info.noticeWorkedBefore' => 'Eerder gewerkt',
			'loggingControls.info.noticeNewPark' => 'Nieuw park',
			'loggingControls.info.noticeNewSection' => 'Nieuwe sectie',
			'loggingControls.info.noticeBonusStation' => 'Bonusstation!',
			'loggingControls.info.noticeMissingExchange' => 'Geen uitwisseling',
			'loggingControls.info.noticeInvalidExchange' => 'Foute uitwisseling',
			'loggingControls.info.noticeUnknownEvent' => 'Onbekend evenement',
			'loggingControls.info.noticeIncompleteCall' => 'Onvolledige roepnaam — telt niet',
			'loggingControls.info.noticeOurGrid' => 'Stel ons grid in',
			'loggingControls.info.noticeRareCounty' => 'Zeldzame county!',
			'loggingControls.info.noticeOurLocation' => 'Stel onze county in',
			'loggingControls.info.noticeShortGrid' => 'Grid te kort',
			'formChrome.untitled' => '(zonder titel)',
			'formChrome.showMore' => 'Toon meer',
			'formChrome.showAll' => 'Toon alles',
			'formChrome.showFewer' => 'Toon minder',
			'formChrome.defaults' => 'Standaardwaarden',
			'formChrome.search' => 'Zoeken',
			'formChrome.clear' => 'Wissen',
			'formChrome.openPage' => 'Open pagina',
			'formChrome.connected' => 'Verbonden',
			'formChrome.notConnected' => 'Niet verbonden',
			'formChrome.manage' => 'Beheren',
			'formChrome.connect' => 'Verbinden',
			'formChrome.formTitle' => 'Formulier',
			'formChrome.addItem' => ({required Object label}) => 'Voeg ${label} toe',
			'formChrome.editItem' => ({required Object label}) => 'Bewerk ${label}',
			'formChrome.multiselectStatus' => ({required Object shown, required Object total, required Object selected}) => 'Toont ${shown} van ${total} (${selected} geselecteerd)',
			'formChrome.validationError' => ({required Object error}) => 'Validatiefout: ${error}',
			'formChrome.transformationError' => ({required Object error}) => 'Transformatiefout: ${error}',
			'formChrome.notANumber' => 'Geen getal',
			'formChrome.actionError' => ({required Object error}) => 'Fout: ${error}',
			'formChrome.removeItem' => 'Verwijderen',
			'formChrome.deleteItemTitle' => ({required Object name}) => '${name} verwijderen?',
			'formChrome.storageUnavailable' => 'Inloggegevens niet beschikbaar',
			'formChrome.notSaved' => 'Niet opgeslagen: deze wijziging kon niet worden bewaard',
			'qsoEditForm.title' => 'QSO bewerken',
			'qsoEditForm.operatorCall' => 'Operator',
			'qsoEditForm.position' => 'Positie',
			'qsoEditForm.ourGrid' => 'Ons grid',
			'qsoEditForm.theirName' => 'Naam',
			'qsoEditForm.theirGrid' => 'Grid',
			'qsoEditForm.theirState' => 'Staat',
			'qsoEditForm.band' => 'Band',
			'qsoEditForm.notes' => 'Notities',
			'qsoEditForm.sectionQso' => 'QSO',
			'qsoEditForm.sectionTheir' => 'Hun info',
			'qsoEditForm.sectionOur' => 'Onze info',
			'qsoEditForm.sectionNotes' => 'Notities',
			'qsoEditForm.theirCity' => 'Stad',
			'qsoEditForm.theirCounty' => 'County',
			'qsoEditForm.theirEntity' => 'Entiteit',
			'qsoEditForm.theirCqZone' => 'CQ Zone',
			'qsoEditForm.theirItuZone' => 'ITU Zone',
			'qsoEditForm.theirArrlSection' => 'ARRL-sectie',
			'qsoEditForm.theirLat' => 'Breedtegraad',
			'qsoEditForm.theirLon' => 'Lengtegraad',
			'qsoEditForm.theirPower' => 'Hun vermogen',
			'qsoList.empty' => 'Nog geen QSO\'s — werk iemand!',
			'qsoList.bandOrModeWarning' => 'Controleer of je band en mode kloppen',
			'qsoList.today' => 'Vandaag',
			'qsoList.yesterday' => 'Gisteren',
			'qsoList.tomorrow' => 'Morgen',
			'qsoList.find.menuItem' => ({required Object shortcut}) => 'Zoek in logboek (${shortcut})',
			'qsoList.find.menuItemNoShortcut' => 'Zoek in logboek',
			'qsoList.find.hint' => 'QSO-nummer of roepnaam',
			'qsoList.find.noMatches' => 'Geen resultaat',
			'qsoList.find.noOperationQsos' => 'Geen QSO\'s in deze activatie',
			'qsoList.find.noPeriodQsos' => 'Geen QSO\'s in deze periode',
			'qsoList.find.outsideQsosOne' => '1 QSO buiten deze activatie',
			'qsoList.find.outsideQsosOther' => ({required Object count}) => '${count} QSO\'s buiten deze activatie',
			'qsoList.find.pastQsosOne' => '1 eerder QSO',
			'qsoList.find.pastQsosOther' => ({required Object count}) => '${count} eerdere QSO\'s',
			'loggingPanel.stats' => 'Activatiestatistieken',
			'loggingPanel.scoring' => 'Puntentelling',
			'loggingPanel.duplicates' => 'Dupes',
			'fyi.swrAlert' => ({required Object swr}) => 'Hoge SWR ${swr}',
			'fyi.swrWarning' => ({required Object swr}) => 'SWR ${swr}',
			'fyi.respotIn' => ({required Object seconds}) => 'Opnieuw spotten over ${seconds} s',
			'fyi.spottedBy' => ({required Object spotter}) => 'Gespot door ${spotter}',
			'fyi.spottedByOn' => ({required Object spotter, required Object freq}) => 'Gespot door ${spotter} op ${freq}',
			'fyi.run' => 'Run',
			'fyi.sp' => 'S&P',
			'callInfo.qrz' => 'QRZ',
			'callInfo.showImage' => 'Afbeelding tonen',
			'callInfo.loadPhotoFrom' => ({required Object host}) => 'Laad foto van ${host}',
			'callInfo.imageUnavailable' => 'Foto niet beschikbaar',
			'callInfo.photo' => 'Foto',
			'callInfo.notes' => 'Notities',
			'callInfo.distanceTo' => ({required Object distance}) => '${distance} naar',
			'callInfo.distanceBearingTo' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) naar',
			'callInfo.distanceBearingsTo' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) naar',
			'callInfo.distanceAway' => ({required Object distance}) => '${distance} verwijderd',
			'callInfo.distanceBearingAway' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) verwijderd',
			'callInfo.distanceBearingsAway' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) verwijderd',
			'callInfo.awayPortable' => 'Portabel',
			'callInfo.awayMobile' => 'Mobiel',
			'callInfo.awayMaritimeMobile' => 'Maritiem mobiel',
			'callInfo.awayAeronauticalMobile' => 'Aeronautisch mobiel',
			'callInfo.awayParachuteMobile' => 'Mobiel aan een parachute',
			'callInfo.withAway' => ({required Object place, required Object away}) => '${place} (${away})',
			'callInfo.thisOpCountOne' => '1 QSO in deze activatie',
			'callInfo.thisOpCountOther' => ({required Object count}) => '${count} QSO\'s in deze activatie',
			'callInfo.otherOpsCountOne' => '1 QSO in andere activaties',
			'callInfo.otherOpsCountOther' => ({required Object count}) => '${count} QSO\'s in andere activaties',
			'callInfo.andMore' => ({required Object count}) => '… en ${count} meer',
			'callInfo.withCall' => ({required Object call}) => 'met ${call}',
			'callInfo.fromOperation' => ({required Object where}) => 'uit ${where}',
			'callInfo.history.last7days' => ({required Object n}) => '${n} in de laatste 7 dagen',
			'callInfo.history.today' => ({required Object n}) => '${n} vandaag',
			'callInfo.history.qsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} QSO', other: '${n} QSO\'s', ), 
			'settings.title' => 'Instellingen',
			'settings.language' => 'Taal',
			'settings.languageSystem' => ({required Object language}) => 'Volg systeeminstellingen (${language})',
			'settings.theme.title' => 'Thema',
			'settings.theme.system' => 'Volg systeeminstellingen',
			'settings.theme.light' => 'Licht',
			'settings.theme.dark' => 'Donker',
			'settings.themeDescription.system' => 'Volgt de systeeminstellingen',
			'settings.themeDescription.light' => 'Altijd in lichte modus',
			'settings.themeDescription.dark' => 'Altijd in donkere modus',
			'settings.fontScale' => 'Lettergrootte',
			'settings.fontScaleOpts.smallestMinusMinus' => 'Kleinste--',
			'settings.fontScaleOpts.smallestMinus' => 'Kleinste-',
			'settings.fontScaleOpts.smallest' => 'Kleinste',
			'settings.fontScaleOpts.smaller' => 'Kleiner',
			'settings.fontScaleOpts.normal' => 'Normaal',
			'settings.fontScaleOpts.larger' => 'Groter',
			'settings.fontScaleOpts.largest' => 'Grootste',
			'settings.fontScaleOpts.largestPlus' => 'Grootste+',
			'settings.fontScaleOpts.largestPlusPlus' => 'Grootste++',
			'settings.keepDeviceAwake.title' => 'Houd apparaat actief',
			'settings.keepDeviceAwake.descriptionOn' => 'Blijft wakker zolang je in de logweergave bent of er een synchronisatie loopt',
			'settings.keepDeviceAwake.descriptionOff' => 'Slaapt zoals gewoonlijk',
			'settings.layoutDensity' => 'Indelingsdichtheid',
			'settings.layoutDensityOpts.auto' => 'Automatisch',
			'settings.layoutDensityOpts.densest' => 'Dichtst',
			'settings.layoutDensityOpts.dense' => 'Dicht',
			'settings.layoutDensityOpts.normal' => 'Normaal',
			'settings.layoutDensityOpts.sparse' => 'Ruim',
			'settings.layoutDensityOpts.sparsest' => 'Ruimst',
			'settings.layoutDensityClamped' => ({required Object effective}) => 'het venster is te laag, ${effective} wordt gebruikt',
			'settings.layoutDensityAtLimit' => 'maximaal',
			'settings.distanceUnits' => 'Afstandseenheden',
			'settings.distanceUnitsOpts.kilometers' => 'Kilometers',
			'settings.distanceUnitsOpts.miles' => 'Mijlen',
			'settings.userInterface' => 'Gebruikersinterface',
			'settings.logging.title' => 'Loggen',
			'settings.logging.leftieMode.title' => 'Linkshandige modus',
			'settings.logging.leftieMode.descriptionOn' => 'Gebruikt de indeling voor linkshandigen',
			'settings.logging.leftieMode.descriptionOff' => 'Gebruikt de indeling voor rechtshandigen',
			'settings.logging.countryFlags.title' => 'Vlaggen van landen',
			'settings.logging.countryFlags.dx' => 'Toon alleen voor DX-QSO\'s',
			'settings.logging.countryFlags.all' => 'Toon vlaggen voor alle QSO\'s',
			'settings.logging.countryFlags.none' => 'Toon geen vlaggen',
			'settings.logging.countryFlagsDescription.dx' => 'Vlaggen worden alleen getoond voor DX-QSO\'s',
			'settings.logging.countryFlagsDescription.all' => 'Vlaggen worden getoond voor alle QSO\'s',
			'settings.logging.countryFlagsDescription.none' => 'Er worden geen vlaggen getoond',
			'settings.logging.suggestDefaultOperator.title' => 'Stel operator voor',
			'settings.logging.suggestDefaultOperator.descriptionOn' => 'Stelt je roepnaam voor als operator wanneer een activatie onder een andere stationsroepnaam loopt',
			'settings.logging.suggestDefaultOperator.descriptionOff' => 'Laat de operator leeg tenzij je die zelf invult',
			'settings.logging.showBearing.title' => 'Toon peiling',
			'settings.logging.showBearing.descriptionOn' => 'Toont de geschatte peiling naar het station',
			'settings.logging.showBearing.descriptionOff' => 'Toont geen peilingsinformatie',
			'settings.logging.showReverseBearing.title' => 'Ook tegenpeiling tonen',
			'settings.logging.showReverseBearing.descriptionOn' => 'Toont ook de peiling vanaf het station, als "45° / 225°"',
			'settings.logging.showReverseBearing.descriptionOff' => 'Toont alleen de peiling naar het station',
			'settings.logging.swapLoggingFields.title' => 'Wissel logvelden om',
			'settings.logging.swapLoggingFields.oursFirst' => 'Onze eerst',
			'settings.logging.swapLoggingFields.theirsFirst' => 'Hun eerst',
			'settings.logging.swapLoggingFields.byStyle' => 'Volgens Run / S&P',
			'settings.logging.swapLoggingFieldsDescription.oursFirst' => 'Toont altijd eerst onze velden',
			'settings.logging.swapLoggingFieldsDescription.theirsFirst' => 'Toont altijd eerst hun velden',
			'settings.logging.swapLoggingFieldsDescription.byStyle' => 'Toont hun velden eerst tijdens S&P',
			'settings.logging.trackOpStyle.title' => 'Houd Run / S&P-werkwijze bij',
			'settings.logging.trackOpStyle.never' => 'Nooit',
			'settings.logging.trackOpStyle.keyer' => 'Bij gebruik van een keyer',
			'settings.logging.trackOpStyle.always' => 'Altijd',
			'settings.logging.trackOpStyleDescription.never' => 'Houdt niet bij of je Run of S&P werkt',
			'settings.logging.trackOpStyleDescription.keyer' => 'Houdt het bij zodra je in een activatie een bericht seint, of zelf Run of S&P kiest',
			'settings.logging.trackOpStyleDescription.always' => 'Houdt bij of je Run of S&P werkt, en legt het bij elk QSO vast',
			'settings.logging.alwaysShowStyle.title' => 'Toon Run/S&P-indicator altijd',
			'settings.logging.alwaysShowStyle.descriptionOn' => 'Toont het bij Run en bij S&P',
			'settings.logging.alwaysShowStyle.descriptionOff' => 'Toont het alleen bij Run',
			'settings.logging.autoAdvanceFields.title' => 'Velden automatisch doorschuiven',
			'settings.logging.autoAdvanceFields.description' => 'Gaat automatisch naar het volgende veld als de waarde volledig is, alleen bij sommige velden (gemarkeerd met *)',
			'settings.logging.defaultReport.title' => 'Standaardrapport — fonie',
			'settings.logging.defaultReport.description' => 'Gebruikt als Verzonden of Ontvangen leeg blijft bij SSB, FM of AM',
			'settings.logging.defaultReportCW.title' => 'Standaardrapport — CW en digitaal',
			'settings.logging.defaultReportCW.description' => 'Gebruikt als Verzonden of Ontvangen leeg blijft bij CW, RTTY en andere digitale modes',
			'settings.logging.invalidReport' => ({required Object example}) => 'Geen volledig rapport: geef het in cijfers, zoals ${example}',
			'settings.logging.defaultReportFT8.title' => 'Standaardrapport — FT8 en weak-signal-modes',
			'settings.logging.defaultReportFT8.description' => 'Gebruikt als Verzonden of Ontvangen leeg blijft bij FT8, FT4, JS8, Q65 en de JT-modes',
			'settings.logging.numbersRow.title' => 'Cijferrij',
			'settings.logging.numbersRow.description' => 'Toont een rij cijfertoetsen boven het toetsenbord tijdens het loggen',
			'settings.logging.numbersRowExtra.title' => 'Toets voor schuine streep en punt',
			'settings.logging.numbersRowExtra.description' => 'Voegt een toets toe die past bij het veld: “/” voor roepnamen, “.” voor getallen',
			'settings.logging.numbersRowVibrate.title' => 'Trillen bij toetsaanslag',
			'settings.logging.numbersRowVibrate.description' => 'Haptische feedback als je op een cijfertoets tikt',
			'settings.logging.bands' => 'Voorkeursbanden',
			'settings.logging.modes' => 'Voorkeursmodes',
			'settings.catServer.title' => 'CAT-server',
			'settings.catServer.description' => 'Laat andere apps (WSJT-X, logprogramma\'s, enz.) de radio besturen via Ham2K Power Logger.',
			'settings.catServer.protocol' => 'Protocol',
			'settings.catServer.protocolOpts.off' => 'Uitgeschakeld',
			'settings.catServer.protocolOpts.rigctld' => 'Hamlib rigctld',
			'settings.catServer.protocolOpts.flrig' => 'flrig',
			'settings.catServer.protocolOpts.hrd' => 'Ham Radio Deluxe®',
			'settings.catServer.protocolOpts.n3fjp' => 'N3FJP',
			'settings.catServer.port' => 'Poort',
			'settings.catServer.openAccess' => 'Open toegang',
			'settings.catServer.openAccessOn' => 'Elke computer op het lokale netwerk kan verbinding maken.',
			'settings.catServer.openAccessOff' => 'Alleen apps op deze computer kunnen verbinding maken.',
			'settings.catServer.allowTransmit' => 'Laat apps zenden',
			'settings.catServer.allowTransmitOn' => ({required Object minutes}) => 'Apps kunnen de PTT van de radio schakelen, telkens maximaal ${minutes} minuten.',
			'settings.catServer.allowTransmitOnNetwork' => ({required Object minutes}) => 'Apps op elke computer op het lokale netwerk kunnen de PTT van de radio schakelen, telkens maximaal ${minutes} minuten.',
			'settings.catServer.allowTransmitOff' => 'Apps kunnen de radio niet op zenden zetten. Gebruik VOX of hun eigen PTT-instelling.',
			'settings.catServer.allowTransmitUnsupported' => 'De hoofd-VFO-radio kan niet vanuit Ham2K Power Logger op zenden worden gezet, dus apps kunnen er niet mee zenden.',
			'settings.catServer.off' => 'Uit.',
			'settings.catServer.starting' => ({required Object protocol}) => '${protocol}, starten…',
			'settings.catServer.listening' => ({required Object protocol, required Object port, required Object clients}) => '${protocol} op poort ${port}. Verbonden clients: ${clients}.',
			'settings.catServer.listeningNoRadio' => ({required Object protocol, required Object port}) => '${protocol} op poort ${port}, maar er is geen hoofd-VFO-radio verbonden.',
			'settings.catServer.failed' => ({required Object protocol, required Object port, required Object error}) => '${protocol} kan niet luisteren op poort ${port}: ${error}',
			'settings.catServer.portInUse' => ({required Object protocol, required Object port}) => '${protocol} kan niet luisteren op poort ${port}: een ander programma gebruikt die, vaak ${protocol} zelf. Sluit dat programma of kies een andere poort.',
			'settings.catServer.portDenied' => ({required Object protocol, required Object port}) => '${protocol} kan niet luisteren op poort ${port}: deze computer staat dat niet toe. Kies een poort boven 1024.',
			'settings.catServer.stopped' => ({required Object protocol, required Object port}) => '${protocol} luistert niet meer op poort ${port}. Nieuwe poging…',
			'settings.cluster.title' => 'DX-cluster',
			'settings.cluster.description' => 'De server waar extensies spots naartoe sturen en vandaan halen, ingelogd als de operator.',
			'settings.cluster.connect' => 'Verbind met cluster',
			'settings.cluster.connectOn' => 'Extensies verbinden met het cluster wanneer ze het nodig hebben',
			'settings.cluster.connectOff' => 'Niets verbindt met het cluster',
			'settings.cluster.nodeFilters' => 'Stel filters in op het cluster',
			'settings.cluster.nodeFiltersOn' => 'Extensies beperken wat het cluster je stuurt, ook voor je andere clusterprogramma\'s',
			'settings.cluster.nodeFiltersOff' => 'Het cluster stuurt alles wat de filters voor je roepnaam doorlaten',
			'settings.cluster.console' => 'Toon console',
			'settings.cluster.consoleDescription' => 'Wat het cluster stuurt, en een plek om commando\'s te typen',
			'settings.cluster.consoleTitle' => 'Clusterconsole',
			'settings.cluster.consoleConnect' => 'Verbinden',
			'settings.cluster.consoleDisconnect' => 'Verbinding verbreken',
			'settings.cluster.consoleCommand' => 'Commando',
			'settings.cluster.consoleEmpty' => 'Nog niets. Maak verbinding, of wacht tot een extensie het cluster gebruikt.',
			'settings.cluster.consoleRetry' => ({required Object command}) => 'Opnieuw verzenden: ${command}',
			'settings.cluster.consoleGaveUp' => ({required Object command, required Object reason}) => 'Niet verzonden: ${command} (${reason})',
			'settings.cluster.server' => 'Clusterserver',
			'settings.cluster.selectServer' => 'Kies server',
			'settings.cluster.serverOther' => 'Andere',
			'settings.cluster.serverOtherIncomplete' => ({required Object node}) => 'Nog geen host ingevoerd, dus spots gaan naar ${node}',
			'settings.cluster.customHost' => 'Server',
			_ => null,
		} ?? switch (path) {
			'settings.cluster.customPort' => 'Poort',
			'settings.cluster.password' => 'Wachtwoord',
			'settings.cluster.passwordDescription' => 'Alleen indien nodig',
			'settings.cluster.passwordStored' => ({required Object node}) => 'Wachtwoord opgeslagen voor ${node}',
			'settings.cluster.scrollback' => 'Bewaarde regels',
			'settings.cluster.scrollbackOpt' => ({required Object count}) => '${count} regels',
			'settings.cluster.connection' => 'Verbinding',
			'settings.cluster.statusIdle' => 'Niet verbonden. Verbindt wanneer een extensie het nodig heeft. Tik om te testen.',
			'settings.cluster.statusConnecting' => ({required Object node}) => 'Verbinden met ${node}…',
			'settings.cluster.statusConnected' => ({required Object node, required Object call}) => 'Verbonden met ${node} als ${call}.',
			'settings.cluster.statusFailed' => ({required Object node, required Object reason}) => 'Kon niet verbinden met ${node}: ${reason}',
			'settings.cluster.statusUnsupported' => 'Niet beschikbaar in de webversie.',
			'settings.cluster.statusOff' => 'Uit. Zet Verbind met cluster aan om het te gebruiken.',
			'settings.cluster.errors.noCall' => 'geen roepnaam van de operator om mee in te loggen',
			'settings.cluster.errors.connectFailed' => 'de node was niet bereikbaar',
			'settings.cluster.errors.needsPassword' => 'de node vraagt een wachtwoord en er is er geen opgeslagen',
			'settings.cluster.errors.loginFailed' => 'de node accepteerde de login niet',
			'settings.cluster.errors.disconnected' => 'de node heeft de verbinding gesloten',
			'settings.cluster.errors.timeout' => 'de node antwoordde niet',
			'settings.cluster.errors.off' => 'Verbinden met cluster staat uit',
			'settings.spotting.title' => 'Spotting',
			'settings.spotting.respotInterval' => 'Automatisch opnieuw spotten elke',
			'settings.spotting.minutes' => ({required Object minutes}) => '${minutes} min',
			'settings.spotting.autoRespotByDefault' => 'Standaard automatisch opnieuw spotten',
			'settings.spotting.autoRespotByDefaultOn' => 'Automatisch opnieuw spotten wordt ingeschakeld na elke geplaatste spot',
			'settings.spotting.autoRespotByDefaultOff' => 'Automatisch opnieuw spotten schakel je zelf in',
			'settings.spotting.pulseBeforeRespot' => 'Pulseer vóór elke automatische nieuwe spot',
			'settings.spotting.pulseBeforeRespotOn' => ({required Object seconds}) => 'De Spotting-chip pulseert blauw in de ${seconds} seconden vóór elke nieuwe spot',
			'settings.spotting.pulseBeforeRespotOff' => 'Er wordt niet gepulseerd vóór een automatische nieuwe spot',
			'settings.spotting.localSpots' => 'Schakel lokale spots in',
			'settings.spotting.localSpotsDescription' => 'Sla roepnamen die je hoort op in de spotlijst',
			'settings.spotting.destinations' => 'Bestemmingen',
			'settings.spotting.destinationAll' => 'Alle spots',
			'settings.spotting.destinationQrvQrt' => 'Alleen QRV en QRT',
			'settings.spotting.destinationExceptAuto' => 'Alles behalve automatisch opnieuw spotten',
			'settings.spotting.destinationNone' => 'Geen spots verzenden',
			'settings.radio.title' => 'CAT-besturing',
			'settings.radio.loggingAndCat' => 'Loggen & CAT',
			'settings.radio.tuningSection' => 'Afstemming',
			'settings.radio.keyerSection' => 'Keyer',
			'settings.radio.servicesSection' => 'Diensten',
			'settings.radio.stationConfigurationSection' => 'Stationsconfiguratie',
			'settings.radio.moreSettings' => 'Meer instellingen voor stationsconfiguratie',
			'settings.radio.units.ms' => 'ms',
			'settings.radio.units.kHz' => 'kHz',
			'settings.radio.units.kHzPerSecond' => 'kHz/s',
			'settings.radio.units.hz' => 'Hz',
			'settings.radio.pttKey.title' => 'Schakel PTT met toetsenbord',
			'settings.radio.pttKey.modes.off' => 'Nee',
			'settings.radio.pttKey.modes.toggle' => 'Wisselen',
			'settings.radio.pttKey.modes.hold' => 'Ingedrukt houden',
			'settings.radio.pttKey.descriptions.off' => 'Het toetsenbord zet de radio niet op zenden.',
			'settings.radio.pttKey.descriptions.toggle' => 'In foniemodes zet de PTT-toets de radio op zenden en zet nog een keer indrukken hem terug op ontvangen. Na een minuut gaat hij vanzelf terug op ontvangen.',
			'settings.radio.pttKey.descriptions.hold' => 'In foniemodes zendt de radio zolang de PTT-toets ingedrukt wordt gehouden, maximaal een minuut.',
			'settings.radio.pttKey.key' => 'PTT-toets',
			'settings.radio.pttKey.pill' => 'TX',
			'settings.radio.pttKey.transmitting' => 'Zenden',
			'settings.radio.smartVfoSnap.title' => 'Slimme VFO-afronding',
			'settings.radio.smartVfoSnap.descriptionOn' => 'Rondt de frequentie af op een logische stap nadat je stopt met draaien. Alleen spraakmodes.',
			'settings.radio.smartVfoSnap.descriptionOff' => 'Blijft precies waar je hebt afgestemd.',
			'settings.radio.snapDebounce.title' => 'Slimme afronding: wachttijd',
			'settings.radio.snapDebounce.description' => 'Hoe lang de afstemknop stil moet staan voordat de frequentie wordt afgerond. Korter voelt direct; langer laat ruimte voor een trage beweging.',
			'settings.radio.snapLongMove.title' => 'Slimme afronding: lange beweging',
			'settings.radio.snapLongMove.description' => 'Draai minstens zo ver en de frequentie wordt afgerond op een hele kHz, hoe langzaam je ook eindigde.',
			'settings.radio.snapMinMove.title' => 'Slimme afronding: kleinste beweging',
			'settings.radio.snapMinMove.description' => 'Draai minder dan dit en de frequentie wordt niet afgerond, zodat fijnafstemming ongemoeid blijft.',
			'settings.radio.snapMinSpeed.title' => 'Slimme afronding: traagste beweging',
			'settings.radio.snapMinSpeed.description' => 'Draai langzamer dan dit en de frequentie wordt niet afgerond, tenzij het een lange beweging was.',
			'settings.radio.enterSends.pillOff' => 'ESM uit',
			'settings.radio.enterSends.pillRun' => 'ESM Run',
			'settings.radio.enterSends.pillSp' => 'ESM S&P',
			'settings.radio.enterSends.field' => 'Enter verzendt berichten',
			'settings.radio.enterSends.off' => 'Uit',
			'settings.radio.enterSends.run' => 'Run',
			'settings.radio.enterSends.sp' => 'S&P',
			'settings.radio.enterSends.semantics' => ({required Object state}) => 'Enter verzendt berichten: ${state}. Tik om te wijzigen.',
			'settings.radio.keyerSpeed.title' => 'Keyersnelheid',
			'settings.radio.keyerSpeed.unit' => 'WPM',
			'settings.radio.keyerSpeed.pill' => ({required Object wpm}) => '${wpm} wpm',
			'settings.radio.cwMessages.title' => 'CW-keyerberichten',
			'settings.radio.cwMessages.notSupported' => 'De huidige radio ondersteunt geen CW-sleutelen',
			'settings.radio.cwMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.cwMessages.messageTitle' => ({required Object n}) => 'Bericht ${n}',
			'settings.radio.cwMessages.labelField' => 'Label',
			'settings.radio.cwMessages.labelKey' => ({required Object n}) => 'Label F${n}',
			'settings.radio.cwMessages.details' => 'Details',
			'settings.radio.cwMessages.empty' => '(leeg)',
			'settings.radio.cwMessages.sets' => 'Berichtenset',
			'settings.radio.cwMessages.setDefault' => 'Standaard',
			'settings.radio.cwMessages.setPota' => 'POTA',
			'settings.radio.cwMessages.setEsm' => 'ESM-berichten',
			'settings.radio.cwMessages.setSaved' => 'Mijn berichten',
			'settings.radio.cwMessages.setsTitle' => 'CW-berichtensets',
			'settings.radio.cwMessages.manageSets' => 'Beheer CW-sets…',
			'settings.radio.cwMessages.fileLabel' => 'Ham2K CW-berichtenset',
			'settings.radio.cwMessages.fileStem' => 'CW-berichten',
			'settings.radio.cwMessages.repeat' => 'Herhaal bericht 1',
			'settings.radio.cwMessages.repeatShort' => 'Herhaal M1',
			'settings.radio.cwMessages.cooldown' => 'Pauze vóór herhaling',
			'settings.radio.cwMessages.cooldownSeconds' => ({required Object n}) => '${n} seconden',
			'settings.radio.cwMessages.repeatWait' => 'Herhalen',
			'settings.radio.cwMessages.keyboard' => 'Typ om te verzenden',
			'settings.radio.cwMessages.keyboardField' => 'Typ om te verzenden',
			'settings.radio.cwMessages.help' => 'Help',
			'settings.radio.cwMessages.helpTitle' => 'CW-berichten schrijven',
			'settings.radio.cwMessages.helpIntro' => 'Berichten kunnen sjablonen met de volgende waarden gebruiken:',
			'settings.radio.cwMessages.helpOpCall' => 'Je roepnaam',
			'settings.radio.cwMessages.helpQsoCall' => 'Hun roepnaam — in een //-stapel de roepnaam die gelogd wordt',
			'settings.radio.cwMessages.helpQsoFullCall' => 'Hun roepnaam, als er een geldige roepnaam is; leeg bij een gedeeltelijke',
			'settings.radio.cwMessages.helpQsoPartial' => 'Een gedeeltelijke roepnaam; leeg als er een volledige geldige roepnaam is',
			'settings.radio.cwMessages.helpQsoNextCall' => 'In een //-stapel de roepnaam die hierna voor het loggen wordt geselecteerd, als er een geldige volledige roepnaam is',
			'settings.radio.cwMessages.helpQsoNextPartial' => 'In een //-stapel de volgende gedeeltelijke roepnaam na het loggen van het huidige QSO',
			'settings.radio.cwMessages.helpQsoName' => 'Hun voornaam, zoals getypt of anders uit de opzoeking',
			'settings.radio.cwMessages.helpQsoState' => 'Hun staat, zoals getypt of anders uit de opzoeking',
			'settings.radio.cwMessages.helpKeyerMsg' => 'Bericht 1 zoals het verzonden zou worden, binnen een ander bericht. Geldig voor berichten 1 tot en met 8',
			'settings.radio.cwMessages.helpQsoRst' => 'Het rapport dat je verzendt',
			'settings.radio.cwMessages.helpQsoSerial' => 'Je volgnummer, in een contest waarin dat wordt verzonden',
			'settings.radio.cwMessages.helpPad' => 'Vult aan met nullen tot zoveel cijfers: 7 wordt verzonden als 007',
			'settings.radio.cwMessages.helpCut' => 'Afgekorte cijfers, T voor 0 en N voor 9: 599 wordt verzonden als 5NN',
			'settings.radio.cwMessages.helpCutDigits' => 'Kiest de af te korten cijfers, tussen aanhalingstekens — 0 is T, 1 is A, 5 is E, 9 is N',
			'settings.radio.cwMessages.helpFullExample' => 'Volledig voorbeeld:',
			'settings.radio.cwMessages.helpExample' => 'Verzendt W1AW 5NN TT7',
			'settings.radio.cwMessages.helpEsmIntro' => 'Met Enter verzendt berichten aan, seint Enter berichten via hun functietoets, zoals N1MM doet. De set ESM-berichten begint met deze:',
			'settings.radio.cwMessages.helpEsmCq' => 'Bij Run roept Enter met een leeg roepnaamveld CQ',
			'settings.radio.cwMessages.helpEsmExchange' => 'Je uitwisseling: na hun roepnaam bij Run, nadat ze antwoorden bij S&P',
			'settings.radio.cwMessages.helpEsmThanks' => 'Bedankt, zodra het QSO gelogd is: qso is het QSO zoals gelogd, next het volgende',
			'settings.radio.cwMessages.helpEsmMyCall' => 'Bij S&P je roepnaam aan het station dat je beantwoordt',
			'settings.radio.cwMessages.helpEsmHisCall' => 'Bij Run hun roepnaam vóór je uitwisseling',
			'settings.radio.cwMessages.helpEsmAgain' => 'Vraagt opnieuw als er niets van hun uitwisseling is opgenomen',
			'settings.radio.cwMessages.helpEsmStackThanks' => 'Voorgestelde F3 voor //-stapels: bedankt, roept dan het volgende gestapelde station en verzendt je uitwisseling, of vraagt een gedeeltelijke roepnaam terug (TU KR?); als er niets over is, alleen TU',
			'settings.radio.keyerControl.label' => 'Keyer',
			'settings.radio.keyerControl.cw' => 'WPM',
			'settings.radio.keyerControl.cwSpeed' => ({required Object wpm}) => '${wpm} WPM',
			'settings.radio.keyerControl.voice' => 'Spraak',
			'settings.radio.voiceMessages.title' => 'Spraakkeyerberichten',
			'settings.radio.voiceMessages.notSupported' => 'De huidige radio ondersteunt geen spraakberichten',
			'settings.radio.voiceMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.voiceMessages.message' => ({required Object n}) => 'Bericht ${n}',
			'settings.radio.voiceMessages.messageTitle' => ({required Object n}) => 'Spraakgeheugen ${n}',
			'settings.radio.voiceMessages.labelField' => 'Label',
			'settings.radio.voiceMessages.labelKey' => ({required Object n}) => 'Label spraakgeheugen ${n}',
			'settings.radio.voiceMessages.durationSeconds' => ({required Object n}) => '${n} s',
			'settings.radio.voiceMessages.emptyOnRadio' => 'Leeg',
			'settings.radio.voiceMessages.notMeasured' => 'Onbekende lengte',
			'settings.radio.voiceMessages.recordButton' => 'Opnemen',
			'settings.radio.voiceMessages.stopButton' => 'Stoppen',
			'settings.radio.voiceMessages.repeat' => 'Herhaal bericht 1',
			'settings.radio.voiceMessages.recordHelpTitle' => ({required Object model}) => 'Notities bij ${model}:',
			'settings.radio.voiceMessages.namedOnDevice' => ({required Object device}) => 'Deze geheugens staan in de radio van ${device}. Hun namen en lengtes horen bij dat apparaat.',
			'settings.radio.voiceMessages.namedOnRadio' => 'Opgeslagen in de radio, waar de andere clients het ook zien.',
			'settings.radio.voiceMessages.recordHelpYaesuDvs' => 'Wacht op de [REC]-indicator op de radio, houd dan de PTT-knop ingedrukt en neem je bericht op. Beëindig de opname door hier in de app op STOP te drukken voordat je de PTT loslaat, om ongewenste klikken te voorkomen.',
			'settings.radio.voiceMessages.recordHelpFt891' => 'Wacht tot de [REC]-indicator minstens vier keer knippert, houd dan de PTT-knop ingedrukt en neem je bericht op. Beëindig de opname door hier in de app op STOP te drukken voordat je de PTT loslaat, om ongewenste klikken te voorkomen.',
			'settings.radio.voiceMessages.recordHelpK3' => 'Stel de MIC-gain zo in dat spraakpieken 5 ALC-streepjes geven. Druk op REC (nooit PTT), dan M1–M4, spreek, en druk op REC om te stoppen. Houd REC ingedrukt om te wisselen tussen de twee banken van de radio.',
			'settings.radio.voiceMessages.pill' => 'Spraak',
			'settings.radio.voiceMessages.play' => ({required Object n}) => 'Speel geheugen ${n} af',
			'settings.radio.voiceMessages.stop' => 'Stoppen',
			'settings.radio.voiceMessages.record' => ({required Object n}) => 'Neem geheugen ${n} op',
			'settings.radio.voiceMessages.stopRecording' => 'Stop de opname',
			'settings.radio.voiceMessages.playing' => 'Afspelen…',
			'settings.radio.voiceMessages.recording' => 'Opnemen…',
			'settings.radio.voiceMessages.recordingMemory' => ({required Object label}) => 'Opnemen ${label}',
			'settings.radio.voiceMessages.doubtful' => 'Heeft de radio het afgespeeld? Hij meldde meteen dat hij inactief was.',
			'settings.radio.voiceMessages.recordOnRadio' => 'Je moet de geheugens op de radio zelf opnemen.',
			'settings.radio.voiceMessages.sets' => 'Berichtenset',
			'settings.radio.voiceMessages.soundFilesSet' => 'Geluidsbestanden op deze computer',
			'settings.radio.voiceMessages.openFileButton' => 'Open bestand',
			'settings.radio.voiceMessages.deleteSetConfirm' => ({required Object name}) => '${name} en de bijbehorende opnames verwijderen? Dit kan niet ongedaan worden gemaakt.',
			'settings.radio.voiceMessages.setsTitle' => 'Spraakberichtensets',
			'settings.radio.voiceMessages.manageSets' => 'Beheer spraaksets…',
			'settings.radio.voiceMessages.fileLabel' => 'Ham2K spraakberichtenset',
			'settings.radio.voiceMessages.fileStem' => 'Spraakberichten',
			'settings.radio.voiceMessages.output' => 'Audio verzenden naar',
			'settings.radio.voiceMessages.outputFor' => ({required Object radio}) => 'Audio voor radio ${radio} verzenden naar',
			'settings.radio.voiceMessages.input' => 'Opnemen van',
			'settings.radio.voiceMessages.outputRadio' => 'Via het netwerk naar de radio verzenden',
			'settings.radio.voiceMessages.inputDefault' => 'Systeemstandaard',
			'settings.radio.voiceMessages.pickDevice' => 'Kies een geluidsapparaat',
			'settings.radio.voiceMessages.deviceMissing' => ({required Object name}) => '${name} (niet verbonden)',
			'settings.radio.voiceMessages.lead' => 'Vertraging na PTT in',
			'settings.radio.voiceMessages.tail' => 'Vertraging vóór PTT uit',
			'settings.radio.voiceMessages.millis' => ({required Object n}) => '${n} ms',
			'settings.radio.voiceMessages.listenButton' => 'Luisteren',
			'settings.radio.voiceMessages.notRecorded' => 'Niet opgenomen',
			'settings.radio.voiceMessages.unplayable' => 'Kan dit bestand niet afspelen',
			'settings.radio.voiceMessages.problemNoOutput' => 'Kies het geluidsapparaat dat audio naar de radio stuurt voordat je een bericht afspeelt.',
			'settings.radio.voiceMessages.problemOutputMissing' => 'Het geluidsapparaat dat audio naar de radio stuurt is niet verbonden.',
			'settings.radio.voiceMessages.problemInputMissing' => 'Het opnameapparaat is niet verbonden.',
			'settings.radio.voiceMessages.problemDeviceFailed' => 'Het geluidsapparaat kon niet worden geopend.',
			'settings.radio.voiceMessages.problemNotRecorded' => 'Dat bericht heeft nog geen opname.',
			'settings.radio.voiceMessages.problemRecordingSilent' => 'Het opnameapparaat heeft geen geluid opgevangen, dus het bericht is ongewijzigd gelaten. Controleer de ingang, en of de app de microfoon mag gebruiken.',
			'settings.radio.voiceMessages.problemRadioAudioUnavailable' => 'De radio neemt op dit moment geen audio van de app aan. Daarvoor is een netwerkverbinding met de radio nodig.',
			'settings.radio.voiceMessages.problemSourceRefused' => 'De radio wilde zijn zendaudio niet naar de app omschakelen, dus het bericht is gestopt. Stel de radio in om de audio van de app uit te zenden.',
			'settings.radio.voiceMessages.problemCannotKey' => 'Deze radio kan niet via CAT op zenden worden gezet, dus de computer kan er geen berichten op afspelen.',
			'settings.radio.voiceMessages.problemUnplayable' => 'Het bestand van dat bericht is geen geluidsbestand dat de app kan afspelen. Gebruik een WAV-, FLAC- of MP3-bestand, of neem het opnieuw op.',
			'settings.radio.voiceMessages.problemRecordingFailed' => 'De opname is afgebroken, dus het bericht is ongewijzigd gelaten. Controleer of het opnameapparaat nog verbonden is en of er ruimte op de schijf is.',
			'settings.radio.voiceMessages.problemFileFailed' => 'De opname kon niet op de plek van het bericht worden opgeslagen, dus het bericht is ongewijzigd gelaten.',
			'settings.radio.voiceMessages.problemWordsMissing' => ({required Object words}) => 'Dat bericht heeft woorden nodig die je nog niet hebt opgenomen: ${words}.',
			'settings.radio.voiceMessages.problemTemplateFailed' => ({required Object error}) => 'Het sjabloon van dat bericht heeft een probleem: ${error}',
			'settings.radio.voiceMessages.problemNoOperation' => 'Berichten met je eigen woorden worden afgespeeld in een activatie of in Jagen, waar een QSO is om ze voor uit te spreken.',
			'settings.radio.voiceMessages.problemNothingSaid' => 'Dat bericht zegt niets voor dit QSO.',
			'settings.radio.voiceMessages.templateField' => 'Uitspreken met mijn woorden',
			'settings.radio.voiceMessages.templateHelp' => 'Laat leeg om de opname af te spelen. Anders wordt het bericht uitgesproken met de woorden die je hebt opgenomen, per QSO ingevuld, met deze waarden:',
			'settings.radio.voiceMessages.help' => 'Help',
			'settings.radio.voiceMessages.helpTitle' => 'Berichten uitspreken met je eigen woorden',
			'settings.radio.voiceMessages.helpFullExample' => 'Een volledig bericht:',
			'settings.radio.voiceMessages.helpExample' => 'Hun roepnaam, hun rapport, en jouw opname van “QSL?”',
			'settings.radio.voiceMessages.playOnRadio' => 'Speel af op radio',
			'settings.radio.voiceMessages.templateHelpCall' => 'Hun roepnaam',
			'settings.radio.voiceMessages.templateHelpReport' => 'Het rapport dat je hun geeft',
			'settings.radio.voiceMessages.templateHelpMessage' => 'De opname van bericht 2, afgespeeld zoals opgenomen',
			'settings.radio.voiceMessages.voiced' => 'Uitgesproken met je woorden',
			'settings.radio.voiceMessages.willSay' => ({required Object words}) => 'Zegt: ${words}',
			'settings.radio.voiceMessages.willSayMissing' => ({required Object words}) => 'Nog niet opgenomen: ${words}',
			'settings.radio.voiceMessages.previewNoOperation' => 'Open een activatie om te zien wat het gaat zeggen.',
			'settings.radio.voiceMessages.wordsDescription' => 'Gebruik je eigen stem voor roepnamen, cijfers en meer.',
			'settings.radio.voiceWords.title' => 'Woordopnames',
			'settings.radio.voiceWords.callField' => 'Woorden voor operator',
			'settings.radio.voiceWords.intro' => 'Neem elk woord of cijfer drie keer op, snel achter elkaar, zoals je het in een roepnaam uitspreekt. Langere zinnen neem je maar één keer op. Neem extra opnames op, tot vijf, dan wisselen berichten ze af, zodat ze nooit twee keer hetzelfde klinken.',
			'settings.radio.voiceWords.recordAnother' => 'Neem er nog een op',
			'settings.radio.voiceWords.reading' => ({required Object n}) => 'Opname ${n}',
			'settings.radio.voiceWords.takeOpening' => ({required Object n}) => 'Eerste versie ${n}',
			'settings.radio.voiceWords.takeMiddle' => ({required Object n}) => 'Middelste versie ${n}',
			'settings.radio.voiceWords.takeClosing' => ({required Object n}) => 'Laatste versie ${n}',
			'settings.radio.voiceWords.deleteReading' => 'Verwijder opname',
			'settings.radio.voiceWords.deleteReadingTitle' => ({required Object word}) => 'Deze opname van “${word}” verwijderen?',
			'settings.radio.voiceWords.recordAll' => 'Neem alles op',
			'settings.radio.voiceWords.deleteAll' => 'Verwijder alles',
			'settings.radio.voiceWords.deleteAllTitle' => ({required Object call}) => 'Alle opnames voor ${call} verwijderen?',
			'settings.radio.voiceWords.recordAllIntro' => 'Lees elk woord voor zoals je dat in de ether zou doen en stop dan. Elk woord dat je zei wordt apart afgespeeld: accepteer het en ga door naar het volgende, of neem het opnieuw op.',
			'settings.radio.voiceWords.recordAllSet' => ({required Object n, required Object missing, required Object total}) => 'Set ${n}: nog ${missing} van ${total} op te nemen',
			'settings.radio.voiceWords.recordAllDone' => 'Elk woord heeft alle vijf opnames van elke versie.',
			'settings.radio.voiceWords.reRecord' => 'Opnieuw opnemen (Backspace)',
			'settings.radio.voiceWords.acceptNext' => 'Volgende (Spatie)',
			'settings.radio.voiceWords.recordSpace' => 'Opnemen (Spatie)',
			'settings.radio.voiceWords.stopSpace' => 'Stoppen (Spatie)',
			'settings.radio.voiceWords.skip' => 'Overslaan',
			'settings.radio.voiceWords.splitWordCount' => 'Kon niet elk woord erin vinden. Lees het opnieuw, iets duidelijker.',
			'settings.radio.voiceWords.recordingOne' => ({required Object word}) => 'Zeg “${word} ${word} ${word}” en druk dan op Stoppen.',
			'settings.radio.voiceWords.recordingOnce' => ({required Object words}) => 'Zeg “${words}” en druk dan op Stoppen.',
			'settings.radio.voiceWords.notRecorded' => 'Niet opgenomen',
			'settings.radio.voiceWords.addPhrase' => 'Voeg zin toe',
			'settings.radio.voiceWords.phraseField' => 'Zin, zoals je die in een bericht schrijft',
			'settings.radio.voiceWords.deletePhrase' => 'Verwijder zin',
			'settings.radio.voiceWords.tryField' => 'Probeer te zeggen',
			'settings.radio.voiceWords.pauseLetters' => 'Pauze tussen letters',
			'settings.radio.voiceWords.pauseWords' => 'Pauze tussen woorden',
			'settings.radio.voiceWords.pauseValue' => ({required Object ms}) => '${ms} ms',
			'settings.radio.voiceWords.speed' => 'Snelheid',
			'settings.radio.voiceWords.speedValue' => ({required Object speed}) => '${speed}×',
			'settings.radio.voiceWords.advancedSettings' => 'Geavanceerde instellingen',
			'settings.radio.voiceWords.splitSilent' => 'De opname bevat geen geluid.',
			'settings.radio.voiceWords.splitNotThreeTakes' => 'Kon geen drie versies vinden. Zeg het woord drie keer snel achter elkaar en probeer het opnieuw.',
			'settings.radio.voiceWords.splitLineCount' => 'Kon niet elk woord in de opname terugvinden. Lees elk woord drie keer, met een adempauze tussen de woorden.',
			'settings.radio.voiceWords.splitLinesTooClose' => 'Kon de woorden niet uit elkaar houden. Laat een langere adempauze tussen de woorden.',
			'settings.radio.avoidZeroBeat.title' => 'Vermijd zero-beat op spots',
			'settings.radio.avoidZeroBeat.descriptionOn' => 'Met een verbonden radio wordt een paar Hz naast een CW-spot afgestemd, zodat niet iedereen die reageert op dezelfde toon roept.',
			'settings.radio.avoidZeroBeat.descriptionOff' => 'Stemt precies af op de gespotte frequentie.',
			'settings.radio.zeroBeatRange.title' => 'Zero-beat: vermijdingsbereik',
			'settings.radio.zeroBeatRange.description' => 'Hoe ver naast de gespotte frequentie je uitkomt, aan beide kanten. De afwijking is nooit bijna nul — dan zou het weer zero-beat zijn.',
			'settings.help.title' => 'Hulp & bronnen',
			'settings.help.description' => 'Community en ondersteuning',
			'settings.help.forums' => 'Ham2K Forums',
			'settings.help.forumsDescription' => 'Vind hulp, geef feedback, bespreek ideeën…',
			'settings.help.chat' => 'Ham2K Chat',
			'settings.help.chatDescription' => 'De Discord-server voor onze online community',
			'settings.help.youtube' => 'Ham2K YouTube',
			'settings.help.youtubeDescription' => 'Video\'s en livestreams',
			'settings.help.instagram' => 'Ham2K Instagram',
			'settings.help.instagramDescription' => 'Omdat je nooit genoeg foto\'s kunt hebben…',
			'settings.help.bluesky' => 'Ham2K BlueSky',
			'settings.help.blueskyDescription' => 'Volg ons voor nieuws en updates',
			'settings.help.contact' => 'Contacteer ons',
			'settings.help.contactDescription' => 'help@ham2k.com — maar probeer eerst de Forums of Chat!',
			'settings.exports.title' => 'Exporteren & importeren',
			'settings.exports.fileOptions' => 'Exportopties voor bestanden',
			'settings.exports.services' => 'Diensten',
			'settings.exports.serviceAccount' => ({required Object account, required Object identity}) => '${account}: ${identity}',
			'settings.assistants.title' => 'Assistenten',
			'settings.assistants.on' => 'Kijkt mee zolang een activatie open is',
			'settings.assistants.off' => 'Uit',
			'settings.assistants.connectedApps' => 'Verbonden apps',
			'settings.assistants.connectedAppsHint' => 'Agent-apps op deze computer, zoals Claude of Gemini, kunnen met jouw toestemming verbinding maken met Ham2K Power Logger via het commando halo-mcp.',
			'settings.assistants.setupCommand' => 'Het commando halo-mcp',
			'settings.assistants.setupClaudeCode' => 'Voeg toe aan Claude Code',
			'settings.assistants.setupOtherApps' => 'Voeg toe aan een andere agent-app',
			'settings.assistants.setupOtherAppsDescription' => 'Kopieert de mcpServers-vermelding die Claude Desktop, Cursor, Gemini CLI en andere lezen',
			'settings.assistants.setupCopied' => 'Gekopieerd naar het klembord',
			'settings.assistants.setupNoCommand' => 'Deze build van Ham2K Power Logger bevat het commando halo-mcp niet.',
			'settings.assistants.setupMoveApp' => 'Ham2K Power Logger draait vanaf een tijdelijke locatie. Verplaats de app naar je map Apps en open hem daar om een agent-app in te stellen.',
			'settings.assistants.connectedAppsPortInUse' => ({required Object port}) => 'Een ander programma gebruikt poort ${port}, of het systeem reserveert die, dus agent-apps kunnen geen verbinding maken.',
			'settings.assistants.connectedAppsCannotListen' => ({required Object port}) => 'Ham2K Power Logger kon niet luisteren op poort ${port}, dus agent-apps kunnen geen verbinding maken. De app blijft het proberen.',
			'settings.assistants.appWatch' => 'Alleen meekijken',
			'settings.assistants.appChange' => 'Meekijken en wijzigingen aanbrengen',
			'settings.assistants.appRemove' => 'Verwijderen',
			'settings.assistants.appConnected' => ({required Object access}) => '${access} · nu verbonden',
			'settings.assistants.appLauncher' => ({required Object name, required Object launcher}) => '${name}, gestart door ${launcher}',
			'settings.agentLink.title' => ({required Object name}) => '${name} toestaan?',
			'settings.agentLink.body' => ({required Object name}) => '${name} vraagt om Ham2K Power Logger te gebruiken.',
			'settings.agentLink.bodyLauncher' => ({required Object name, required Object launcher}) => '${name}, gestart door ${launcher}, vraagt om Ham2K Power Logger te gebruiken.',
			'settings.agentLink.watch' => 'Meekijken',
			'settings.agentLink.watchDetail' => 'Je activaties en hun QSO\'s, spots, de radio en je apparatuur lezen, zien wat je doet tijdens het loggen, en berichten tonen.',
			'settings.agentLink.change' => 'Wijzigingen aanbrengen',
			'settings.agentLink.changeDetail' => 'Het QSO invullen, spots markeren, de radio en apparatuur besturen, en instellingen en indelingen wijzigen.',
			'settings.agentLink.stoppedWaiting' => ({required Object name}) => '${name} wacht niet meer. Als je het toestaat, komt het binnen zodra het opnieuw verbinding maakt.',
			'settings.agentLink.warning' => 'Sta alleen een app toe die je zelf hebt gestart. De naam geeft de app zelf op, en je kunt wijzigen of verwijderen wat hij mag doen in Instellingen, onder Verbonden apps.',
			'settings.agentLink.deny' => 'Niet toestaan',
			'settings.agentLink.allow' => 'Toestaan',
			'settings.extensionSections.activities' => 'Activiteiten',
			'settings.extensionSections.hunting' => 'Jagen',
			'settings.extensionSections.contests' => 'Contesten',
			'settings.extensionSections.lookups' => 'Opzoeken',
			'settings.extensionSections.dashboard' => 'Dashboard',
			'settings.map.title' => 'Kaarten',
			'settings.map.style.title' => 'Kaartstijl',
			'settings.map.showCallsigns.title' => 'Toon roepnamen',
			'settings.map.showCallsigns.description' => 'Elk QSO is een label met de roepnaam, in de kleur van de band',
			'settings.map.showGrayline.title' => 'Toon grayline',
			'settings.map.showGrayline.description' => 'Kleurt de nachtzijde van de aarde donker, met de schemering als verloop',
			'settings.map.movement.title' => 'Kaartbewegingen',
			'settings.map.movement.zoomLine' => 'Zoom in op de lijn van het huidige QSO',
			'settings.map.movement.zoomLocation' => 'Zoom in op de locatie van het huidige QSO',
			'settings.map.movement.centerLine' => 'Centreer op de lijn van het huidige QSO',
			'settings.map.movement.centerLocation' => 'Centreer op de locatie van het huidige QSO',
			'settings.map.movement.none' => 'Kaartweergave niet wijzigen',
			'settings.map.framing.title' => 'Kaartuitsnede',
			'settings.map.framing.allQsos' => 'Toon alle QSO\'s in beeld',
			'settings.map.framing.country' => 'Pas ons land in beeld',
			'settings.map.framing.continent' => 'Pas ons continent in beeld',
			'settings.map.framing.world' => 'Toon de hele wereld',
			'settings.map.framing.none' => 'Kaartweergave niet wijzigen',
			'settings.map.styleOpts.automatic' => 'Automatisch',
			'settings.map.styleOpts.liberty' => 'Liberty',
			'settings.map.styleOpts.bright' => 'Bright',
			'settings.map.styleOpts.positron' => 'Positron',
			'settings.map.styleOpts.voyager' => 'Voyager',
			'settings.map.styleOpts.darkMatter' => 'Dark Matter',
			'settings.integrations.title' => 'Integraties',
			'settings.linkSenders.title' => 'Links uit andere apps',
			'settings.linkSenders.unknownSender' => 'Alle andere apps',
			'settings.linkSenders.allowed' => 'Toegestaan',
			'settings.linkSenders.denied' => 'Geweigerd',
			'settings.linkSenders.remove' => 'Verwijderen',
			'settings.privacy.title' => 'Privacy',
			'settings.privacy.shareAppData.title' => 'Deel appgebruiksgegevens',
			'settings.privacy.shareAppData.descriptionOn' => 'Helpt ons de app te verbeteren door gebruiks-, configuratie-, crash- en prestatiegegevens te delen',
			'settings.privacy.shareAppData.descriptionOff' => 'Appgebruiksgegevens blijven privé.\nHet Ham2K-team kan crashes of andere problemen niet detecteren.',
			'settings.privacy.shareOpData.title' => 'Deel activatiegegevens',
			'settings.privacy.shareOpData.descriptionOn' => 'Deelt bepaalde activatiegegevens openbaar en met andere gebruikers',
			'settings.privacy.shareOpData.descriptionOff' => 'Activatiegegevens blijven privé',
			'settings.privacy.privacyPolicy' => 'Privacybeleid',
			'settings.privacy.termsOfService' => 'Algemene Voorwaarden',
			'settings.operatorCall' => 'Operatorroepnaam',
			'settings.sync.title' => 'Cloudsynchronisatie',
			'settings.sync.moreSettings' => 'Meer synchronisatie-instellingen',
			'settings.sync.enable' => 'Schakel synchronisatie in',
			'settings.sync.deviceKey' => 'Apparaatsleutel',
			'settings.peers.title' => 'Andere apparaten',
			'settings.peers.enable' => 'Verbind met andere apparaten',
			'settings.peers.enableDescription' => 'Deel activaties, loggen, CAT en GPS met andere apparaten via het lokale netwerk',
			'settings.peers.bleEnable' => 'Verbind via Bluetooth',
			'settings.peers.bleDescription' => 'Gebruik Bluetooth LE om te verbinden, ook zonder lokaal netwerk',
			'settings.peers.thisDevice' => 'Dit apparaat',
			'settings.peers.deviceName' => 'Naam',
			'settings.peers.deviceNameHint' => 'Hoe andere apparaten dit apparaat zien',
			'settings.peers.pairedDevices' => 'Gekoppelde apparaten',
			'settings.peers.noPairedDevices' => 'Nog geen apparaten gekoppeld. Zet dit aan op een ander apparaat op dit netwerk om ze te koppelen.',
			'settings.peers.deviceListProblem' => ({required Object error}) => 'Kan je gekoppelde apparaten niet lezen: ${error}',
			'settings.peers.nearby' => 'In de buurt',
			'settings.peers.connected' => 'Verbonden',
			'settings.peers.viaBluetooth' => 'via Bluetooth',
			'settings.peers.connecting' => 'Verbinden…',
			'settings.peers.syncing' => 'Synchroniseren…',
			'settings.peers.waitingForThem' => 'Wachten op het andere apparaat',
			'settings.peers.notConnected' => 'Niet verbonden',
			'settings.peers.wantsToPair' => 'wil deze activatie delen',
			'settings.peers.allow' => 'Toestaan',
			'settings.peers.link' => 'Koppelen',
			'settings.peers.reject' => 'Weigeren',
			'settings.peers.forget' => 'Vergeten',
			'settings.peers.forgetTitle' => ({required Object name}) => '${name} vergeten?',
			'settings.peers.forgetBody' => 'Het synchroniseren met dit apparaat stopt. Je kunt het later opnieuw toestaan, en QSO\'s die al gelogd zijn blijven bewaard.',
			'settings.peers.pairTitle' => ({required Object name}) => 'Koppelen met ${name}',
			'settings.peers.pairBody' => 'Dit apparaat staat op je lokale netwerk en wil verbinden.',
			'settings.peers.pairBodyBle' => 'Dit apparaat is in de buurt en wil verbinden via Bluetooth LE.',
			'settings.peers.pairIdLabel' => 'Apparaat-ID',
			'settings.peers.pairWarning' => 'Koppel alleen met apparaten die je herkent. Elk apparaat op dit netwerk kan een verzoek verzenden.',
			'settings.peers.pairWarningBle' => 'Koppel alleen met apparaten die je herkent. Elk apparaat in de buurt kan een verzoek verzenden.',
			'settings.peers.problem' => ({required Object error}) => 'Kan het lokale netwerk niet bereiken: ${error}',
			'settings.peers.bleProblem' => ({required Object error}) => 'Bluetooth: ${error}',
			'settings.peers.statusConnected' => ({required Object device}) => 'Verbonden met ${device}',
			'settings.peers.statusLost' => ({required Object device}) => 'Verbinding met ${device} verbroken',
			'settings.peers.statusLeft' => ({required Object device}) => '${device} is vertrokken',
			'settings.peers.contactsSkipped' => ({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '1 QSO van ${device} kon hier niet worden opgeslagen. Het is overgeslagen zodat de rest van het logboek kon synchroniseren.', other: '${formatted} QSO\'s van ${device} konden hier niet worden opgeslagen. Ze zijn overgeslagen zodat de rest van het logboek kon synchroniseren.', ), 
			'settings.peers.statusPerma' => ({required Object connected, required Object linked}) => 'Andere apparaten: ${connected} van ${linked} verbonden',
			'settings.peers.screenEnable' => 'Deel schermen en vensters',
			'settings.peers.screenDescription' => 'Sta andere apparaten toe schermen of vensters van deze computer te tonen',
			'settings.peers.screenSources' => 'Schermen en vensters',
			'settings.peers.screenRefresh' => 'Ververs de lijst',
			'settings.peers.screenUnsupportedPlatform' => 'Dit apparaat kan zijn scherm niet delen. macOS kan dat wel; elk apparaat kan een scherm tonen dat door een ander wordt gedeeld.',
			'settings.peers.screenUnsupportedVersion' => 'Een scherm delen vereist macOS 12.3 of later. Dit apparaat kan nog steeds een scherm tonen dat door een ander wordt gedeeld.',
			'settings.peers.screenNeedsPermission' => 'macOS heeft je toestemming nodig om het scherm op te nemen voordat deze app er een kan delen.',
			'settings.peers.screenGrantPermission' => 'Vraag om toestemming',
			'settings.peers.screenRelaunchAfterGranting' => 'Sta het toe in Systeeminstellingen onder Privacy en beveiliging → Schermopname, en sluit en heropen daarna deze app — macOS meldt de wijziging pas bij de volgende start van een app.',
			'settings.peers.screenProblem' => ({required Object error}) => 'Scherm delen: ${error}',
			'settings.peers.screenChooseTitle' => 'Kies wat je deelt',
			'settings.peers.screenChooseButton' => 'Kies wat je deelt…',
			'settings.peers.screenTabScreens' => 'Schermen',
			'settings.peers.screenTabApps' => 'Apps',
			'settings.peers.screenTabWindows' => 'Vensters',
			'settings.peers.screenTabEmpty' => 'Niets van dit type gevonden.',
			'settings.peers.screenSharedSummaryNone' => 'Nog niets gekozen.',
			'settings.peers.screenThisDevice' => 'Dit apparaat',
			'settings.peers.screenSharedTo' => ({required Object devices}) => 'Getoond op ${devices}',
			'settings.peers.screenSharedToNobody' => 'Wordt niet getoond',
			'settings.peers.screenStopSharing' => ({required Object name}) => 'Stop met delen van ${name}',
			'settings.developerMode' => 'Ontwikkelaarsmodus',
			'settings.supporter.isSupporter' => ({required Object call}) => '${call} is een sponsor van Ham2K',
			'settings.supporter.couldBeSupporter' => ({required Object call}) => '${call} zou een sponsor van Ham2K kunnen zijn',
			'settings.supporter.contribute' => 'Bijdragen',
			'settings.supporter.badge' => ({required Object year}) => 'Sponsorbadge ${year}',
			'settings.syncPanel.subscription' => 'Abonnement',
			'settings.syncPanel.subscribe' => 'Abonneren',
			'settings.syncPanel.subscribeDescription' => 'De gratis versie synchroniseert je laatste 7 dagen tussen twee apparaten met beperkte snelheid. Met een abonnement worden al je activaties op al je apparaten op volle snelheid gesynchroniseerd.',
			'settings.syncPanel.subscribed' => 'Geabonneerd',
			'settings.syncPanel.subscribedDescription' => 'Bedankt voor je abonnement! Alles wordt op volle snelheid tussen al je apparaten gesynchroniseerd. Tik om te beheren.',
			'settings.syncPanel.purchasePending' => 'Rond de aankoop af in je browser. Zodra dat klaar is, verschijnt het abonnement hier.',
			'settings.syncPanel.subscriptionRefused' => ({required Object error}) => 'De synchronisatieserver heeft het abonnement niet geaccepteerd: ${error}',
			'settings.syncPanel.purchaseUnavailable' => 'Aankopen gaan naar je synchronisatieaccount, en dat was niet bereikbaar. Probeer het opnieuw zodra je online bent.',
			'settings.syncPanel.manageUnavailable' => 'De beheerpagina van je abonnement kan nu niet worden geopend. Een abonnement dat op een telefoon is gekocht, beheer je in de appstore van die telefoon.',
			'settings.syncPanel.configuration' => 'Synchronisatieconfiguratie',
			'settings.syncPanel.enableTitle' => 'Synchroniseren met Ham2K Log Filer',
			'settings.syncPanel.enabledDescription' => 'Je logboek wordt geback-upt en tussen apparaten gesynchroniseerd',
			'settings.syncPanel.disabledDescription' => 'Uit — blijft alleen op dit apparaat',
			'settings.syncPanel.syncing' => 'Synchroniseren',
			'settings.syncPanel.account' => 'Account',
			'settings.syncPanel.refresh' => 'Verversen',
			'settings.syncPanel.switchAccounts' => 'Wissel van account',
			'settings.syncPanel.switchAccountsDescription' => 'Koppel dit apparaat aan een ander account via een QR-code of e-mail',
			'settings.syncPanel.connectionRequests' => 'Verbindingsverzoeken',
			'settings.syncPanel.connectionRequestsDescription' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'Een apparaat wacht om deel te nemen aan dit account', other: '${n} apparaten wachten om deel te nemen aan dit account', ), 
			'settings.syncPanel.accountEmailTitle' => 'E-mailadres van account',
			'settings.syncPanel.accountEmailSent' => ({required Object email}) => 'Bevestiging verzonden naar ${email}. Open de link daarin om de wijziging af te ronden.',
			'settings.syncPanel.resendConfirmation' => 'Verzend bevestigingsmail opnieuw',
			'settings.syncPanel.resendConfirmationDescription' => ({required Object email}) => 'Wachten op ${email}',
			'settings.syncPanel.accountEmailResent' => ({required Object email}) => 'Opnieuw verzonden naar ${email}.',
			'settings.syncPanel.deviceLinked' => 'Dat apparaat is nu aan dit account gekoppeld.',
			'settings.syncPanel.checking' => 'Controleren…',
			'settings.syncPanel.notLinked' => 'Nog niet gekoppeld',
			'settings.syncPanel.linkedAccount' => ({required Object account, required Object id}) => '${account} (#${id})',
			'settings.syncPanel.replaceDialogTitle' => 'Lokale gegevens vervangen?',
			'settings.syncPanel.countOperations' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} activatie', other: '${n} activaties', ), 
			'settings.syncPanel.countQsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} QSO', other: '${n} QSO\'s', ), 
			'settings.syncPanel.counts' => 'Gesynchroniseerde gegevens',
			'settings.syncPanel.countsLocal' => ({required Object qsos, required Object operations}) => 'Dit apparaat: ${qsos} · ${operations}',
			'settings.syncPanel.countsPending' => ({required Object items}) => 'Nog te uploaden: ${items}',
			'settings.syncPanel.countsServer' => ({required Object qsos, required Object operations}) => 'Server: ${qsos} · ${operations}',
			'settings.syncPanel.countsLocalChecking' => 'Dit apparaat: controleren…',
			'settings.syncPanel.countsServerChecking' => 'Server: controleren…',
			'settings.syncPanel.countsServerUnavailable' => 'Server: niet beschikbaar',
			'settings.syncPanel.replaceDialogBody' => ({required Object operations, required Object qsos}) => 'Hiermee wordt een back-up gemaakt van ${operations} en ${qsos} op dit apparaat, worden die daarna gewist en worden in plaats daarvan de gegevens van het account gedownload. De back-up blijft in de database van dit apparaat.',
			'settings.syncPanel.replace' => 'Vervangen',
			'settings.syncPanel.pendingBannerTitle' => 'Nieuw Ham2K Log Filer-account gedetecteerd',
			'settings.syncPanel.pendingBannerBody' => 'Behoud de bestaande activaties en QSO\'s van dit apparaat en voeg ze toe aan het account, of vervang ze door de gegevens van het account (in beide gevallen blijft er een back-up op dit apparaat).',
			'settings.syncPanel.combine' => 'Samenvoegen',
			'settings.syncPanel.authIssueTitle' => 'Synchronisatie kan geen verbinding maken',
			'settings.syncPanel.authIssueText' => 'Ham2K Log Filer blijft dit apparaat weigeren. Controleer je roepnaam in de synchronisatie-instellingen.',
			'settings.syncPanel.stuckTitle' => ({required Object time}) => 'Geen back-up van logboek sinds ${time}',
			'settings.syncPanel.stuckText' => 'Synchronisatie blijft mislukken. Wat je logt, blijft op dit apparaat tot het erdoor komt.',
			'settings.syncPanel.openSettings' => 'Open synchronisatie-instellingen',
			'settings.accounts.title' => 'Accounts, diensten & gegevensbronnen',
			'settings.accounts.none' => 'Geen actieve extensies met accounts',
			'settings.accounts.notConfigured' => 'Niet geconfigureerd',
			'settings.accounts.connected' => 'Verbonden',
			'settings.accounts.cancelLogin' => 'Inloggen annuleren',
			'settings.accounts.openInBrowser' => 'Openen in browser',
			'settings.accounts.loggedInAs' => ({required Object identity}) => 'Ingelogd als ${identity}',
			'settings.accounts.pressSaveToKeep' => 'Druk op Opslaan om dit account verbonden te houden.',
			'settings.accounts.connectedTo' => ({required Object label}) => 'Verbonden met ${label}',
			'settings.accounts.connect' => 'Verbinden',
			'settings.accounts.signsInAt' => ({required Object host, required Object extension}) => 'Logt in bij ${host}, voor ${extension}',
			'settings.accounts.oauthClientRegisteredTo' => ({required Object owner, required Object extension}) => 'Deze inlogmethode is geregistreerd op naam van ${owner}, dus ${extension} kan hem niet gebruiken',
			'settings.accounts.oauthAnsweredByAnother' => ({required Object extension}) => 'Een andere dienst beantwoordde de inlogpoging van ${extension}, dus die is gestopt',
			'settings.accounts.disconnect' => 'Verbinding verbreken',
			'settings.accounts.connectedAs' => 'Verbonden als',
			'settings.accounts.test' => 'Testen',
			'settings.accounts.chooseFile' => 'Kies bestand…',
			'settings.accounts.removeFile' => 'Verwijderen',
			'settings.accounts.noFileChosen' => 'Geen bestand gekozen',
			'settings.accounts.fileChosen' => 'Bestand gekozen',
			'settings.accounts.fileTooLarge' => ({required Object name, required Object size}) => '${name} is te groot: dit account accepteert een bestand van maximaal ${size} KB',
			'settings.accounts.fileTooLargeBytes' => ({required Object name, required Object size}) => '${name} is te groot: dit account accepteert een bestand van maximaal ${size} bytes',
			'settings.accounts.fileUnreadable' => ({required Object error}) => 'Kon dat bestand niet lezen: ${error}',
			'settings.accounts.fileEmpty' => ({required Object name}) => '${name} is leeg',
			'settings.accounts.certificatePassword' => 'Wachtwoord voor dit certificaatbestand',
			'settings.accounts.certificateWrongPassword' => ({required Object name}) => 'Het wachtwoord opent ${name} niet',
			'settings.accounts.certificateNoKey' => ({required Object name}) => '${name} bevat geen privésleutel en kan dus niet ondertekenen. Sla het certificaat opnieuw op, met de sleutel erbij',
			'settings.accounts.certificateNotPkcs12' => ({required Object name}) => '${name} is geen certificaatbestand (.p12)',
			'settings.accounts.certificateUnsupported' => ({required Object name}) => '${name} bevat een certificaat waarmee deze app niet kan ondertekenen',
			'settings.accounts.certificateNotOnDevice' => ({required Object name}) => 'Dit apparaat heeft geen sleutel voor ${name}. Kies het bestand opnieuw om vanaf hier te ondertekenen',
			'settings.accounts.saveFailed' => ({required Object error}) => 'Opslaan mislukt: ${error}',
			'settings.accounts.loginFailed' => ({required Object error}) => 'Inloggen mislukt: ${error}',
			'settings.accounts.lookupFailed' => 'Accounts zijn nu niet beschikbaar — probeer het zo opnieuw',
			'settings.accounts.browserLoginTitle' => 'Rond het inloggen af in je webbrowser',
			'settings.accounts.relayLoginWaiting' => 'Wachten tot je het inloggen afrondt — daarna gaat dit automatisch verder.',
			'settings.accounts.loginNoResponse' => 'Het inloggen heeft nog niet op dit apparaat gereageerd. Als je al klaar bent in je browser, annuleer dan en probeer opnieuw te verbinden.',
			'settings.accounts.relayLoginNotOpened' => 'Ham2K Power Logger kon je browser niet automatisch openen. Gebruik de knop hieronder om de inlogpagina zelf te openen.',
			'settings.accounts.relayLoginUnavailable' => 'Kon de synchronisatieserver die nodig is om dit inloggen af te ronden niet bereiken. Controleer je verbinding en probeer het opnieuw.',
			'settings.accounts.loginIncompleteResponse' => 'Die inlogpoging is niet goed afgerond. Probeer opnieuw te verbinden.',
			'settings.accounts.tokenExchangeFailed' => ({required Object status}) => 'de inlogdienst wilde de code niet inwisselen (HTTP ${status})',
			'settings.accounts.tokenExchangeFailedCode' => ({required Object status, required Object code}) => 'de inlogdienst wilde de code niet inwisselen (HTTP ${status}: ${code})',
			'settings.accounts.tokenReplyUnreadable' => 'de inlogdienst antwoordde zonder de tokens',
			'settings.accounts.noKeyringTitle' => 'Inloggegevens van accounts kunnen niet worden opgeslagen',
			_ => null,
		} ?? switch (path) {
			'settings.accounts.noKeyringText' => 'Ham2K Power Logger kan geen keyring-dienst op deze computer bereiken, dus inloggegevens van accounts kunnen niet worden opgeslagen of gelezen — een account verbinden mislukt totdat dit is opgelost. Installeer en start **gnome-keyring**, **KWallet** of **KeePassXC**, of ontgrendel de keyring die je al hebt, en herstart daarna. Loggen, exports en gegevensbestanden werken gewoon; logsynchronisatie blijft zolang uit.',
			'settings.accounts.noKeyringInline' => 'Inloggegevens kunnen niet worden opgeslagen: de keyring van deze computer is onbereikbaar. Installeer en start gnome-keyring, KWallet of KeePassXC, of ontgrendel de keyring die je hebt.',
			'settings.accounts.noSecureStorageInline' => 'Inloggegevens kunnen niet worden opgeslagen: de beveiligde opslag van deze computer is onbereikbaar.',
			'settings.station.title' => 'Stationsconfiguratie & CAT-besturing',
			'settings.station.none' => 'Geen apparatuur geconfigureerd',
			'settings.station.add' => 'Toevoegen',
			'settings.station.addTitle' => 'Apparatuur toevoegen',
			'settings.station.searchHint' => 'Apparatuur zoeken',
			'settings.station.noMatches' => 'Geen overeenkomstige apparatuur',
			'settings.station.detectedEquipment' => 'Gedetecteerde apparatuur',
			'settings.station.discoveryUnavailable' => ({required Object error}) => 'Kan niet naar radio\'s luisteren: ${error}',
			'settings.station.edit' => 'Apparatuur bewerken',
			'settings.station.name' => 'Naam',
			'settings.station.nameDescription' => 'Hoe je het noemt — "Linker radio". Optioneel.',
			'settings.station.transport' => 'Verbinding',
			'settings.station.transportOther' => 'Andere…',
			'settings.station.speExpertNotes' => '- **Sluit eerst het Term-programma van SPE.** De poort van de eindtrap accepteert één programma tegelijk, en de USB- en RS-232-poorten kunnen niet tegelijk worden gebruikt.\n- **Aanzetten houdt de eindtrap aan.** Het zet de DTR-lijn van de poort hoog en houdt die hoog, zoals het eigen programma van SPE doet, en deze eindtrap onthoudt dat, dus bij elke verbinding wordt die lijn opnieuw hoog gezet. Zolang ze hoog is, kan de eigen aan/uit-schakelaar van de eindtrap hem niet uitzetten. Uitzetten zet de lijn laag en schakelt de eindtrap uit. Ook het afsluiten van de app of het loskoppelen van de kabel kan hem uitschakelen.\n- **De eindtrap kiest zelf zijn band** op basis van de CAT- of bandgegevens van de radio, zoals hij ook zonder de app doet. Band omlaag en Band omhoog zetten hem alleen met de hand een band verder.',
			'settings.station.serialTcpNotes' => 'Een seriële netwerkbrug (ser2net, een seriële device server, socat) zet de seriële poort van de apparatuur door naar een TCP-socket, en de app praat via de brug met de apparatuur zoals via een kabel. Voer het adres en de poort van de brug in, niet die van de apparatuur.\n\n- **Alleen raw-modus.** Een brug in telnet- of RFC 2217-modus voegt eigen bytes toe aan de datastroom, en die leest de apparatuur als onzin. Maak in ser2net de accepter van de verbinding gewoon `tcp`, zonder `telnet`.\n- **De brug bepaalt de snelheid**, en die moet overeenkomen met de eigen snelheid van de apparatuur, net als bij een kabel. Zet Snelheid onder Geavanceerde instellingen op dezelfde waarde, zodat de app zijn tempo op die lijn afstemt. Een lijn die de apparatuur hoog nodig heeft, zoals RTS bij een Kenwood of DTR bij een SPE-eindtrap, moet ook de brug hoog houden: de app kan die niet bedienen.\n- **Eén client tegelijk.** De meeste bruggen accepteren één verbinding per poort en verbreken elke andere meteen. De verbinding mislukt dan met de reden die de brug geeft, of, als die er geen geeft, met de melding dat iets anders de poort mogelijk gebruikt, zoals een logprogramma, WSJT-X of rigctld op het station.\n- **De app wacht na het verbinden een halve seconde** voordat hij iets verzendt, terwijl de brug de seriële poort opent: een brug gooit weg wat eerder binnenkomt.',
			'settings.station.serialTcpBaudRateDescription' => 'De snelheid waarmee de brug de seriële poort van de radio aanstuurt: de CAT-snelheid van de radio. Die stel je in de brug zelf in; dit vertelt de app hoe snel die lijn is.',
			'settings.station.moreBand' => 'Meer',
			'settings.station.host' => 'Adres',
			'settings.station.hostDescription' => 'De hostnaam of het IP-adres van de radio op je netwerk.',
			'settings.station.port' => 'Poort',
			'settings.station.hostRequired' => 'Een adres is verplicht',
			'settings.station.portInvalid' => 'Poort moet tussen 1 en 65535 liggen',
			'settings.station.listenPort' => 'Luisteren op poort',
			'settings.station.listenPortDescription' => 'De poort waarnaar de app die de GPS deelt, is ingesteld om te verzenden.',
			'settings.station.listeningOn' => ({required Object port}) => 'Luistert op poort ${port}',
			'settings.station.connect' => 'Verbinden',
			'settings.station.disconnect' => 'Verbinding verbreken',
			'settings.station.stopConnecting' => 'Stoppen met verbinden',
			'settings.station.remove' => 'Verwijderen',
			'settings.station.removeTitle' => ({required Object name}) => '${name} verwijderen?',
			'settings.station.removeMessage' => 'Dit verwijdert het alleen uit de app. De instellingen van de apparatuur blijven zoals ze zijn.',
			'settings.station.unknownType' => ({required Object typeKey}) => 'Onbekend apparatuurtype "${typeKey}"',
			'settings.station.report' => 'Melden',
			'settings.station.reportTitle' => 'Deze radio melden',
			'settings.station.reportIntro' => 'Vertel ons welke radio dit echt is en hoe het ging. Je melding wordt een kaart die het Ham2K-team leest, en wat je schrijft over hoe je het werkend kreeg, kan de volgende operator met dezelfde radio helpen.',
			'settings.station.reportManufacturer' => 'Fabrikant',
			'settings.station.reportManufacturerDescription' => 'Wie hem maakt — Icom, Yaesu, Kenwood, Elecraft…',
			'settings.station.reportManufacturerRequired' => 'Een fabrikant is verplicht',
			'settings.station.reportModel' => 'Model',
			'settings.station.reportModelDescription' => 'Het model, zoals de radio zelf het noemt — "IC-7300", "FT-991A".',
			'settings.station.reportModelRequired' => 'Een model is verplicht',
			'settings.station.reportOutcome' => 'Hoe ging het?',
			'settings.station.reportOutcomeWorks' => 'Werkte goed',
			'settings.station.reportOutcomeIssues' => 'Werkte, met problemen',
			'settings.station.reportOutcomeFails' => 'Werkte helemaal niet',
			'settings.station.reportOutcomeRequired' => 'Vertel ons hoe het ging',
			'settings.station.reportComments' => 'Opmerkingen',
			'settings.station.reportCommentsPlaceholder' => 'Wat werkte, wat niet, alles wat je verraste.',
			'settings.station.reportHints' => 'Tips voor probleemoplossing',
			'settings.station.reportHintsPlaceholder' => 'Wil je tips voor probleemoplossing voorstellen aan andere gebruikers?',
			'settings.station.reportSend' => 'Verzend melding',
			'settings.station.reportSending' => 'Je melding verzenden…',
			'settings.station.reportSent' => ({required Object ref}) => 'Bedankt — je melding is geregistreerd als ${ref}.',
			'settings.station.reportSentNoRef' => 'Bedankt — je melding is verzonden.',
			'settings.station.reportFailed' => ({required Object error}) => 'De melding is niet verzonden: ${error}',
			'settings.station.troubleshootingNotes' => 'Notities voor probleemoplossing',
			'settings.station.mainVfo' => 'Hoofd-VFO',
			'settings.station.serialPort' => 'Seriële poort',
			'settings.station.serialPortDescription' => 'De poort waarop de CAT-interface van de radio verschijnt.',
			'settings.station.serialPortRequired' => 'Kies een seriële poort',
			'settings.station.serialPortOrdinal' => ({required Object n, required Object total}) => 'poort ${n} van ${total}',
			'settings.station.serialPortSuggested' => 'voorgesteld',
			'settings.station.serialPortJustNow' => 'Recent verbonden',
			'settings.station.serialPortNoDriver' => 'geen driver',
			'settings.station.serialDeviceRequest' => 'USB-apparaat toevoegen…',
			'settings.station.bleDevice' => 'Bluetooth LE-apparaat',
			'settings.station.bleDeviceDescription' => 'De seriële brug waarmee je radio is verbonden, zoals een LiNK500MP in Mode 4 of een seriële BLE-adapter.',
			'settings.station.bleScan' => 'Zoek naar Bluetooth LE-apparaten…',
			'settings.station.bleScanNoneFound' => 'Geen Bluetooth LE-apparaten gevonden. Controleer of de brug aan staat, in de buurt is en in de Bluetooth LE-modus staat (Mode 4 op een LiNK500MP).',
			'settings.station.bleScanFailed' => ({required Object reason}) => 'De Bluetooth LE-scan kon niet worden uitgevoerd: ${reason}',
			'settings.station.bleOff' => 'Bluetooth staat uit.',
			'settings.station.bleDenied' => 'Bluetooth-toestemming is niet verleend. Sta het toe in de systeeminstellingen en probeer het opnieuw.',
			'settings.station.bleUnsupported' => 'Dit apparaat heeft geen Bluetooth LE.',
			'settings.station.bleStarting' => 'Bluetooth is nog aan het opstarten. Probeer het zo opnieuw.',
			'settings.station.bleConnectFailed' => 'Kan het Bluetooth LE-apparaat niet bereiken. Controleer of het aan staat, in de buurt is en niet met een andere app verbonden is.',
			'settings.station.bleNoSerialService' => ({required Object services}) => 'Dit Bluetooth LE-apparaat heeft geen seriële dienst die de app herkent. Meld het, met de diensten die het heeft: ${services}',
			'settings.station.baudRate' => 'Snelheid (baud)',
			'settings.station.baudRateDescription' => 'Moet overeenkomen met het CAT-menu van de radio. Bij een verschil stuurt de radio onzin terug, zonder foutmelding.',
			'settings.station.serialRtsHigh' => 'RTS hoog houden',
			'settings.station.serialRtsHighDescription' => 'Alleen voor een radio die op RTS wacht voordat hij reageert, zoals een Yaesu met CAT RTS aan. Op een Digirig, SignaLink en de meeste zelfgemaakte kabels is RTS de PTT, en als je die hoog houdt, gaat de radio zenden.',
			'settings.station.serialDtrHigh' => 'DTR hoog houden',
			'settings.station.serialDtrHighDescription' => 'Alleen voor een CAT-interface die zijn voeding uit DTR haalt, zoals sommige RS-232-kabels voor de FT-817. Op veel kabels sleutelt DTR de CW of schakelt het de PTT, en als je die hoog houdt, gaat de radio zenden.',
			'settings.station.serialUsbDriver' => 'USB-chipdriver',
			'settings.station.serialUsbDriverDescription' => 'Automatisch herkent de meeste adapters. Kies de chip alleen voor een adapter waarvoor de poortlijst geen driver vermeldt — de verpakking of een lijst van USB-apparaten noemt hem.',
			'settings.station.serialUsbDriverAuto' => 'Automatisch',
			'settings.station.civAddress' => 'CI-V-adres van de radio',
			'settings.station.civAddressDescription' => 'Hexadecimaal, zoals getoond in het CI-V-menu van de radio. De IC-705 wordt geleverd met A4.',
			'settings.station.civAddressInvalid' => 'Een CI-V-adres bestaat uit twee hexcijfers, 01 tot FF',
			'settings.station.flexSliceLabel' => ({required Object letter}) => 'Slice ${letter}',
			'settings.station.flexSliceOnThisApp' => ({required Object letter}) => 'Slice ${letter} in deze app',
			'settings.station.flexSliceOnApp' => ({required Object letter, required Object app}) => 'Slice ${letter} in ${app}',
			'settings.station.flexSliceOnAppAt' => ({required Object letter, required Object app, required Object station}) => 'Slice ${letter} in ${app} bij ${station}',
			'settings.station.flexSliceAt' => ({required Object letter, required Object station}) => 'Slice ${letter} bij ${station}',
			'settings.station.flexNewSlice' => 'Nieuwe slice',
			'settings.station.flexNewSliceRefused' => 'De radio heeft geen nieuwe slice geopend',
			'settings.station.flexCloseSliceRefused' => 'De radio heeft de slice niet gesloten',
			'settings.station.flexStationRefused' => 'De radio weigerde deze app als station',
			'settings.station.flexSliceOtherStation' => ({required Object station}) => 'Niet gesleuteld: nog bezig ${station} te bereiken, dat de slice bestuurt',
			'settings.station.audioProblemOutput' => ({required Object name}) => 'Kan hier niet luisteren: de uitgang ${name} is niet verbonden',
			'settings.station.audioProblemOutputOpen' => 'Kan hier niet luisteren: de audio-uitgang wilde niet openen',
			'settings.station.audioProblemRoute' => 'Kan hier niet luisteren: deze app kon zijn audio niet routeren',
			'settings.station.audioProblemReceiveCard' => ({required Object name}) => 'Kan hier niet luisteren: de geluidskaart ${name} is niet verbonden',
			'settings.station.audioProblemReceiveCardOpen' => 'Kan hier niet luisteren: de geluidskaart wilde niet openen',
			'settings.station.audioProblemDaxChannels' => 'Kan hier niet luisteren: elk DAX-kanaal op de radio is bezet',
			'settings.station.audioProblemStream' => 'Kan hier niet luisteren: de radio weigerde zijn audiostream',
			'settings.station.audioProblemStreamUnanswered' => 'Kan hier niet luisteren: de radio antwoordde niet toen om zijn audio werd gevraagd',
			'settings.station.audioProblemMicrophone' => ({required Object name}) => 'Kan hier niet praten: de microfoon ${name} is niet verbonden',
			'settings.station.audioProblemMicrophoneOpen' => 'Kan hier niet praten: de microfoon wilde niet openen',
			'settings.station.audioProblemTalkStream' => 'Kan hier niet praten: de radio weigerde de microfoonstream',
			'settings.station.audioProblemTalkCard' => ({required Object name}) => 'Kan hier niet praten: de geluidskaart ${name} is niet verbonden',
			'settings.station.audioProblemTalkCardOpen' => 'Kan hier niet praten: de geluidskaart wilde niet openen',
			'settings.station.audioProblemTalkCardRefused' => 'Kan niet zenden: de radio accepteerde de audio van de computer niet',
			'settings.station.audioProblemTalkNotReady' => 'Kan hier nog niet praten: de radio heeft de microfoonstream nog niet aangenomen',
			'settings.station.audioProblemIpv4' => 'Audio kan niet via deze computer: bereik de radio via een IPv4-adres',
			'settings.station.audioProblemEngine' => 'Audio kan niet via deze computer: de audio-engine van deze app wilde niet starten',
			'settings.station.flexStationNameComputer' => 'SmartSDR-naam voor deze computer',
			'settings.station.flexStationNameDevice' => 'SmartSDR-naam voor dit apparaat',
			'settings.station.flexStationNameDescription' => 'De naam waaronder SmartSDR en de andere stations van de radio de eigen slices van deze app tonen. Leeg gelaten is het de naam waaronder dit systeem bekend is.',
			'settings.station.flexCloseSlice' => 'Sluit slice',
			'settings.station.flexSliceInvalid' => 'Kies een van de slices van de radio, A tot en met H',
			'settings.station.flexSliceMissing' => ({required Object letter}) => 'Slice ${letter} is niet in gebruik op deze radio — kies een andere slice, of maak hem aan in SmartSDR',
			'settings.station.listenToAudio' => 'Luister naar audio',
			'settings.station.fullDuplex' => 'Full duplex',
			'settings.station.fullDuplexOn' => 'De andere slices van de radio blijven ontvangen terwijl hij zendt',
			'settings.station.fullDuplexOff' => 'De andere slices van de radio zijn gedempt terwijl hij zendt',
			'settings.station.fullDuplexRefused' => 'De radio wilde Full duplex niet wijzigen',
			'settings.station.audioMixing' => 'Audiomix',
			'settings.station.audioVolume' => 'Volume',
			'settings.station.audioOutput' => 'Uitgang',
			'settings.station.audioOutputDefault' => 'De standaarduitgang van het systeem',
			'settings.station.audioDevicesUnlisted' => ({required Object name}) => '${name} (apparaten konden niet worden opgehaald)',
			'settings.station.audioOnThisComputer' => 'Op deze computer',
			'settings.station.audioOnThisDevice' => 'Op dit apparaat',
			'settings.station.audioOnTheRadio' => 'Op de radio',
			'settings.station.audioThroughCard' => ({required Object name}) => 'Via ${name}',
			'settings.station.audioMixRadioInSet' => ({required Object set, required Object name}) => '${set}: ${name}',
			'settings.station.audioMixRadioChannel' => ({required Object name, required Object channel}) => '${name} ${channel}',
			'settings.station.audioBalanceLeftShort' => 'L',
			'settings.station.audioBalanceRightShort' => 'R',
			'settings.station.audioBalanceOf' => ({required Object name}) => 'Balans van ${name}',
			'settings.station.audioBalanceCentered' => 'In het midden',
			'settings.station.audioBalanceLeft' => ({required Object percent}) => '${percent}% links',
			'settings.station.audioBalanceRight' => ({required Object percent}) => '${percent}% rechts',
			'settings.station.audioMute' => ({required Object name}) => '${name} dempen',
			'settings.station.audioUnmute' => ({required Object name}) => 'Demping van ${name} opheffen',
			'settings.station.audioMixAllMuted' => 'Gedempt',
			'settings.station.audioMixMuted' => ({required Object names}) => 'Gedempt: ${names}',
			'settings.station.receiveAudioOutputMissing' => ({required Object name}) => '${name} (niet verbonden)',
			'settings.station.receiveAudioDelay' => 'Maximale buffer voor ontvangstaudio',
			'settings.station.receiveAudioDelayDescription' => 'Hoe ver de audio achter de radio mag raken om een druk netwerk op te vangen. Korter is directer, maar valt vaker weg, vooral via wifi.',
			'settings.station.receiveAudioDelay40' => 'Kort, tot 40 ms (bekabeld netwerk)',
			'settings.station.receiveAudioDelay100' => 'Middel, tot 100 ms',
			'settings.station.receiveAudioDelay250' => 'Lang, tot 250 ms (wifi)',
			'settings.station.receiveAudioDelay500' => 'Langst, tot 500 ms',
			'settings.station.microphone' => 'Microfoon',
			'settings.station.microphoneDefault' => 'De standaardingang van het systeem',
			'settings.station.channelNotInUse' => 'niet in gebruik',
			'settings.station.channelHeldByUnknown' => 'in gebruik door een ander programma',
			'settings.station.flexNoSlices' => 'Deze radio heeft geen slices gemeld — controleer of SmartSDR draait en of deze client zich mag abonneren',
			'settings.station.spectrumUnsupported' => 'Deze radio stuurt geen spectrum via CAT',
			'settings.station.spectrumRequiresBaud' => 'Vereist CAT op 115200 bps',
			'settings.station.spectrumNoRadio' => 'Geen radio verbonden',
			'settings.station.spectrumWaiting' => 'Wachten op het spectrum van de radio…',
			'settings.station.spectrumUnavailable' => 'Spectrumweergave is niet beschikbaar',
			'settings.station.spectrumScopeUnavailable' => 'Deze SDR is niet beschikbaar',
			'settings.station.spectrumScopeFollows' => ({required Object radio}) => 'Deze SDR volgt ${radio}',
			'settings.station.spectrumFlexNoSlice' => 'De Flex heeft geen vrije slice om de band van deze radio te tonen',
			'settings.station.spectrumFlexNotConnected' => 'De Flex is niet verbonden',
			'settings.station.spectrumFlexRefused' => 'De Flex wilde geen slice openen om de band van deze radio te tonen',
			'settings.station.spectrumFlexSliceDisconnected' => 'Een van de slices op de Flex is niet verbonden',
			'settings.station.spectrumFlexOwnSlice' => 'Deze radio is een van de eigen slices van de Flex, met een eigen scope',
			'settings.station.spectrumNoDaxChannel' => 'Elk DAX IQ-kanaal op deze radio is in gebruik',
			'settings.station.spectrumNoPanadapter' => 'Deze slice heeft geen panadapter op de radio',
			'settings.station.spectrumStreamRefused' => ({required Object code}) => 'De radio weigerde een DAX IQ-stream (fout ${code})',
			'settings.station.spectrumNoUdp' => 'De spectrumgegevens van de radio kunnen dit apparaat niet bereiken',
			'settings.station.spectrumTciNoIq' => 'Er komt geen IQ van de TCI-server. Thetis verzendt het vanaf versie 2.10.3.13.',
			'settings.station.spectrumK4Unavailable' => 'Kan het LAN-spectrum van de K4 niet ontvangen. Nieuwe poging…',
			'settings.station.spectrumK4RemoteUnavailable' => 'Kan het remote spectrum van de K4 niet ontvangen',
			'settings.station.spectrumScopeRefused' => 'De radio weigerde zijn scope-commando\'s',
			'settings.station.spectrumOutOfRange' => 'De scope van de radio staat buiten het bereik dat hij kan tonen',
			'settings.station.spectrumBandUnsupported' => 'De scope van de radio kan op deze band niet worden getoond',
			'settings.station.spectrumCropped' => ({required Object why}) => 'Uitgesneden uit een bredere sweep. ${why}',
			'settings.station.spectrumCroppedCap' => ({required Object max}) => 'Er lopen al ${max} smallere sweeps van deze radio',
			'settings.station.spectrumNoSweepToSpare' => 'De radio heeft geen andere sweep over',
			'settings.station.spectrumSweepFailed' => 'Deze smallere sweep werkt niet meer',
			'settings.station.civScopeAdjust' => 'Pas bandscope automatisch aan',
			'settings.station.civScopeAdjustApp' => 'Laat deze app de bandscope aanpassen',
			'settings.station.civScopeAdjustRadio' => 'Gebruik de bandscope-instellingen van de radio zoals ze zijn',
			'settings.station.spectrumSdrNoRadio' => 'Wachten op de frequentie van de gekoppelde radio…',
			'settings.station.spectrumSdrNotConnected' => 'De SDR is niet verbonden',
			'settings.station.spectrumSdrNoIf' => 'Stel de IF-frequentie van de radio in bij de instellingen van deze SDR',
			'settings.station.spectrumSdrUnreachable' => 'De SDR kan niet afstemmen op waar de radio staat, of een ander programma heeft hem elders afgestemd',
			'settings.station.spectrumSdrServerClosed' => 'De verbinding met de SDR-server is verbroken. Mogelijk is hij bezet, is er geen ontvanger aangesloten of is hij buiten bereik',
			'settings.station.sdrTuning' => 'Antenne-ingang',
			'settings.station.sdrTuningDescription' => 'Waar het signaal van de ontvanger vandaan komt. Op een eigen antenne stemt hij zichzelf af om de radio te volgen; op de IF-uitgang van de radio blijft hij op de IF staan.',
			'settings.station.sdrTuningIndependent' => 'Eigen antenne',
			'settings.station.sdrTuningIfTap' => 'De IF-uitgang van de radio',
			'settings.station.sdrIfHz' => 'IF-frequentie (Hz)',
			'settings.station.sdrIfHzDescription' => 'Alleen voor een IF-uitgang: de frequentie waarop de afstemming van de radio op zijn IF ligt, zoals 68330000 op een FT-817.',
			'settings.station.sdrIfInverted' => 'IF is geïnverteerd',
			'settings.station.sdrGainDb' => 'Versterking (dB)',
			'settings.station.sdrGainDbDescription' => 'Laat leeg voor de automatische versterking van de ontvanger.',
			'settings.station.sdrOffsetHz' => 'Frequentieverschuiving (Hz)',
			'settings.station.sdrOffsetHzDescription' => 'Wordt opgeteld bij elke frequentie die naar de ontvanger gaat, voor een upconverter: 125000000 voor een Ham It Up.',
			'settings.station.sdrPpm' => 'Frequentiecorrectie (ppm)',
			'settings.station.rtlDirectSampling' => 'Direct sampling',
			'settings.station.rtlDirectSamplingDescription' => 'Voor HF op een RTL-SDR V3 zonder upconverter. Een RTL-SDR V4 haalt HF ook zonder.',
			'settings.station.rtlDirectSamplingOff' => 'Uit',
			'settings.station.rtlDirectSamplingI' => 'I-tak',
			'settings.station.rtlDirectSamplingQ' => 'Q-tak',
			'settings.station.rtlTcpNotAServer' => 'Dit is geen rtl_tcp-server',
			'settings.station.rtlTcpNotes' => 'Dit verbindt met een **rtl_tcp-server die je zelf draait** op de computer waar de dongle in zit.\n\n- **Start hem** met `rtl_tcp -a 0.0.0.0` zodat andere computers hem kunnen bereiken; op dezelfde computer volstaat `rtl_tcp` alleen.\n- **Poort** is 1234, tenzij je hem met `-p` hebt gestart.\n- **Eén programma tegelijk:** rtl_tcp bedient één client. De app verbindt alleen zolang er een spectrumweergave in beeld is, en verbreekt de verbinding een paar seconden nadat die is gesloten.\n- **Op Android** draait de app *SDR driver* dezelfde server op de telefoon.',
			'settings.station.rspTcpNotes' => 'Dit verbindt met een **rsp_tcp-server die je zelf draait** op de computer waar de RSP in zit, met daarop de API van SDRplay geïnstalleerd.\n\n- **Start hem** met `rsp_tcp -a 0.0.0.0`.\n- **Poort** is 1234, tenzij je hem met `-p` hebt gestart.\n- **Eén programma tegelijk:** de server bedient één client. De app verbindt alleen zolang er een spectrumweergave in beeld is.',
			'settings.station.spyServerNoDevice' => 'Er is geen ontvanger aangesloten op de SpyServer',
			'settings.station.spyServerNotAServer' => 'Dit is geen SpyServer, of geen versie waarmee deze app kan communiceren',
			'settings.station.spyServerGarbled' => 'De stream van de SpyServer kon niet worden gelezen',
			'settings.station.spyServerNoSpectrum' => 'De SpyServer verzendt geen spectrum',
			'settings.station.spyServerGain' => 'Versterkingsstap',
			'settings.station.spyServerGainDescription' => 'Van 0 tot de hoogste stap van de ontvanger. Laat leeg om de eigen versterking van de server te behouden. Alleen het eerste programma dat met de server verbonden is, kan die wijzigen.',
			'settings.station.sdrUsbSerial' => 'Serienummer',
			'settings.station.sdrUsbSerialDescription' => 'Welke ontvanger, als er meer dan één is aangesloten. Laat leeg om de eerst gevonden ontvanger te gebruiken.',
			'settings.station.sdrUsbGain' => 'Versterkingsstap',
			'settings.station.sdrUsbGainDescription' => 'Van 0 tot 21. Laat leeg voor de automatische versterking van de ontvanger.',
			'settings.station.sdrUsbOpenFailed' => ({required Object why}) => 'De ontvanger kon niet worden geopend: ${why}',
			'settings.station.sdrUsbUnavailable' => 'Deze build van de app kan geen ontvangers via USB gebruiken',
			'settings.station.sdrUsbSdrplayMissing' => 'De API van SDRplay is niet geïnstalleerd. Installeer de software van SDRplay voor deze computer en probeer het opnieuw',
			'settings.station.sdrUsbSdrplayOnMac' => 'Op een Mac verbindt een SDRplay-ontvanger via rsp_tcp: voeg hem toe als SDRplay op het netwerk',
			'settings.station.sdrUsbLost' => 'De ontvanger is gestopt. Is hij nog aangesloten?',
			'settings.station.sdrUsbNotes' => 'Dit opent de ontvanger via de USB van deze computer, zonder dat er andere software hoeft te draaien.\n\n- **Er kan maar één programma tegelijk gebruik van maken.** Sluit eerst SDR#, SDR++ of SpyServer.\n- **Op Windows** heeft de ontvanger, als hij niet wordt gevonden, de WinUSB-driver nodig: installeer die met Zadig, of met het driverinstallatieprogramma dat bij SDR# zit.\n- **Op Linux** heeft de ontvanger een udev-regel nodig om zonder root te kunnen worden geopend, bijvoorbeeld in `/etc/udev/rules.d/52-airspy.rules`:\n  `SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"` voor een Airspy R2 of Mini, en `ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"` voor een Airspy HF+. Koppel hem daarna los en sluit hem opnieuw aan.',
			'settings.station.sdrUsbSdrplayNotes' => 'Dit opent een SDRplay-ontvanger via **de API van SDRplay**, die bij de eigen software van SDRplay voor Windows en Linux zit: installeer die eerst.\n\n- **Er kan maar één programma tegelijk gebruik van maken.** Sluit eerst SDRuno, SDRconnect of SDR++.\n- **Op een Mac** verbind je de ontvanger in plaats daarvan via `rsp_tcp`, en voeg je hem toe als SDRplay op het netwerk.\n- Een RSPduo wordt gebruikt als één ontvanger, op zijn eerste tuner.',
			'settings.station.spyServerNotes' => 'Dit verbindt met **SpyServer van Airspy**, dat draait op de computer waar de ontvanger op is aangesloten, of met een openbare server.\n\n- **Poort** is 5555, tenzij de `spyserver.config` van de server iets anders zegt.\n- **De server berekent het spectrum** en verzendt een paar tientallen kilobytes per seconde, dus het werkt ook via internet.\n- **Alleen het eerste verbonden programma kan de ontvanger anders afstemmen.** Zolang er een ander verbonden is, toont de weergave alleen waar de ontvanger al op is afgestemd.\n- **Als hij verbindt en meteen wegvalt,** is de server vol of is er geen ontvanger aangesloten.',
			'settings.station.n3fjpNoRig' => 'N3FJP heeft geen radio-interface ingesteld, dus dit volgt wat er in N3FJP wordt ingetypt, niet een radio',
			'settings.station.winkeyerKeyPort' => 'Sleuteluitgang',
			'settings.station.winkeyerKeyPortDescription' => 'Op welke van de twee uitgangen van de keyer je radio is aangesloten.',
			'settings.station.winkeyerKeyPortLabel' => ({required Object n}) => 'Poort ${n}',
			'settings.station.winkeyerPtt' => 'Gebruik de PTT van de keyer',
			'settings.station.winkeyerPttDescription' => 'Schakel de PTT-lijn op dezelfde aansluiting, voor een eindtrap of een radio die dat nodig heeft. Laat dit uit voor een radio die via zijn sleutelingang wordt geschakeld.',
			'settings.station.winkeyerNoAnswer' => 'Er reageerde geen WinKeyer op deze poort',
			'settings.station.winkeyerStoppedAnswering' => 'De WinKeyer reageerde niet meer tijdens het verzenden; het bericht is afgebroken',
			'settings.station.icomControlPort' => 'Besturingspoort (UDP)',
			'settings.station.icomControlPortDescription' => 'De Control Port (UDP) van de radio — 50001, tenzij gewijzigd in de netwerkinstellingen van de radio of doorgestuurd naar een andere poort.',
			'settings.station.icomSerialPort' => 'Seriële poort (UDP)',
			'settings.station.icomSerialPortDescription' => 'De Serial Port (UDP) van de radio — 50002, tenzij gewijzigd in de netwerkinstellingen van de radio of doorgestuurd naar een andere poort.',
			'settings.station.icomPortsDiffer' => 'De besturingspoort en de seriële poort moeten verschillen',
			'settings.station.radioUser' => 'Gebruikersnaam radio',
			'settings.station.radioPass' => 'Wachtwoord radio',
			'settings.station.radioLoginDescription' => 'De login onder Network → Remote van de radio, niet je wifi-wachtwoord.',
			'settings.station.radioUserRequired' => 'De gebruikersnaam voor bediening op afstand van de radio is verplicht',
			'settings.station.connectFailedBridgeClosed' => 'De bridge verbrak meteen de verbinding. Mogelijk houdt een ander programma bij het station de poort van de radio bezet: een logprogramma, WSJT-X of rigctld.',
			'settings.station.connectFailedBridgeSaid' => ({required Object said}) => 'De bridge verbrak meteen de verbinding, met de melding “${said}”.',
			'settings.station.connectFailedBusy' => 'Apparaat is in gebruik',
			'settings.station.connectFailedDenied' => 'Toegang geweigerd',
			'settings.station.connectFailedDevice' => 'Apparaat niet gevonden',
			'settings.station.connectFailedUnsupported' => 'Geen driver herkent de chip van deze USB-adapter. Als je weet welke chip het is, kies die dan onder USB-chipdriver in Geavanceerde instellingen.',
			'settings.station.connectFailedLines' => 'RTS/DTR konden niet worden vastgehouden zoals ingesteld, dus is de poort gesloten. Mogelijk heeft een ander programma hardware-handshaking aan laten staan — koppel de kabel los en sluit hem weer aan.',
			'settings.station.connectFailedNetwork' => 'Kan de radio niet vinden op het netwerk. Controleer het adres en of hij aan staat en bereikbaar is.',
			'settings.station.connectFailedListenPort' => ({required Object port}) => 'Poort ${port} op dit apparaat is al in gebruik. Sluit wat er verder op luistert, of wijzig de poort.',
			'settings.station.connectFailedListen' => ({required Object port}) => 'Kon niet luisteren op poort ${port}. Kies een poort van 1024 tot 65535.',
			'settings.station.connectFailedListenDetail' => ({required Object port, required Object detail}) => 'Kon niet luisteren op poort ${port}: ${detail}',
			'settings.station.gpsdNoDevice' => 'gpsd heeft geen GPS-ontvanger',
			'settings.station.gpsdSaid' => ({required Object message}) => 'gpsd weigerde: ${message}',
			'settings.station.gpsWaiting' => 'Wachten op NMEA-gegevens',
			'settings.station.connectFailedReplyPort' => ({required Object port}) => 'Poort ${port} op dit apparaat is al in gebruik, en daar komen de antwoorden aan. Sluit wat er verder op luistert — ook een andere PstRotator-node — of wijzig de poort.',
			'settings.station.connectFailedTimeout' => 'De radio reageerde niet op tijd. Controleer of hij aan staat en bereikbaar is.',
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
			'settings.station.models.yaesuGeneric' => 'Yaesu - Algemeen',
			'settings.station.models.icomGeneric' => 'Icom - Algemeen',
			'settings.station.models.kenwoodGeneric' => 'Kenwood - Algemeen',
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
			'settings.station.models.elecraftGeneric' => 'Elecraft - Algemeen',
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
			'settings.station.models.rigctld' => 'Radio bestuurd via rigctld',
			'settings.station.models.rigctldNodeName' => 'Mijn radio (via rigctld)',
			'settings.station.models.flrig' => 'Radio bestuurd via flrig',
			'settings.station.models.flrigNodeName' => 'Mijn radio (via flrig)',
			'settings.station.models.hrd' => 'Radio bestuurd via Ham Radio Deluxe®',
			'settings.station.models.hrdNodeName' => 'Mijn radio (via HRD)',
			'settings.station.models.n3fjp' => 'Radio bestuurd via N3FJP',
			'settings.station.models.n3fjpNodeName' => 'Mijn radio (via N3FJP)',
			'settings.station.models.commander' => 'Radio bestuurd via DXLab Commander',
			'settings.station.models.commanderNodeName' => 'Mijn radio (via Commander)',
			'settings.station.models.antenna' => 'Antenne',
			'settings.station.models.key' => 'CW-seinsleutel',
			'settings.station.models.midiController' => 'MIDI-controller',
			'settings.station.models.winkeyer' => 'WinKeyer',
			'settings.station.models.nmeaGps' => 'GPS-ontvanger',
			'settings.station.models.gpsd' => 'gpsd',
			'settings.station.models.placeholderRadio' => 'Gesimuleerde radio',
			'settings.station.models.placeholderRadioNodeName' => 'Gesimuleerde radio',
			'settings.station.models.simulatedRotator' => 'Gesimuleerde rotor',
			'settings.station.models.simulatedSwitch' => 'Gesimuleerde antenneschakelaar',
			'settings.station.models.antennaGenius' => '4O3A Antenna Genius',
			'settings.station.models.sierraCoax' => 'Sierra Radio CX-1 Coax Switch',
			'settings.station.models.gs232a' => 'Yaesu GS-232A-rotorinterface',
			'settings.station.models.pstRotator' => 'PstRotator (UDP-besturing)',
			'settings.station.models.buddihex' => 'BuddiHex-mastrotor (MastWerks)',
			'settings.station.models.rotctld' => 'Hamlib rotctld',
			'settings.station.models.everywareServer' => 'Green Heron Everyware-server',
			'settings.station.models.everywareRotor' => 'Green Heron Everyware-rotor',
			'settings.station.models.everywareSwitch' => 'Green Heron Everyware-schakelaar',
			'settings.station.models.everywareDirectional' => 'Green Heron Everyware-richtingschakelaar',
			'settings.station.models.otrsp' => 'SO2R-schakelaar (OTRSP)',
			'settings.station.models.rigSelectPro' => 'DX Engineering RigSelect Pro',
			'settings.station.models.ycccSo2r' => 'YCCC SO2R Box',
			'settings.station.models.so2rduino' => 'SO2Rduino',
			'settings.station.models.rtlSdr' => 'RTL-SDR',
			'settings.station.models.nesdr' => 'Nooelec NESDR',
			'settings.station.models.sdrplay' => 'SDRplay RSP',
			'settings.station.models.airspy' => 'Airspy R2 / Mini',
			'settings.station.models.airspyHf' => 'Airspy HF+',
			'settings.station.models.spyServer' => 'SpyServer (elke ontvanger)',
			'settings.station.models.speExpert' => 'SPE Expert 1.3K-FA, 1.5K-FA, 2K-FA',
			'settings.station.models.speExpertNode' => 'SPE Expert',
			'settings.station.transports.network' => 'Netwerk/wifi',
			'settings.station.transports.networkListen' => 'Netwerk/wifi (inkomend)',
			'settings.station.transports.tci' => 'TCI',
			'settings.station.transports.secureNetwork' => 'Beveiligd netwerk/wifi',
			'settings.station.transports.usbSerial' => 'USB-serieel',
			'settings.station.transports.wifi' => 'Netwerk/wifi',
			'settings.station.transports.bluetoothSerial' => 'Bluetooth-serieel',
			'settings.station.transports.bleSerial' => 'Bluetooth LE',
			'settings.station.transports.serialTcp' => 'Serieel via TCP',
			'settings.station.transports.placeholder' => 'Plaatshouder',
			'settings.station.transports.usb' => 'USB',
			'settings.station.transports.everywareServer' => 'Via zijn Everyware-server',
			'settings.station.troubleshootingTitle' => 'Als de radio verbindt maar geen frequentie toont',
			'settings.station.ft891Troubleshooting' => 'De radio ontvangt commando\'s maar reageert niet. Bijna altijd een van de volgende:\n\n- **CAT RTS uit op de radio, of RTS hoog houden aan.** Met **CAT RTS** aan (FT-891-menu **05-08**) blijft de radio stil zolang RTS laag is — hij antwoordt misschien één keer als de poort opengaat, en daarna niets meer. Kies je de eigen USB-poort van de radio, dan gaat **RTS hoog houden** onder Geavanceerde instellingen aan. Op een Digirig, SignaLink of de meeste zelfgebouwde kabels is RTS de PTT, en als je hem hoog houdt, gaat je zender zenden: zet dan liever CAT RTS uit op de radio.\n- **Snelheid moet overeenkomen** met de CAT RATE van de radio (menu **05-06**). Bij een verschil stuurt de radio rommel of niets terug, en nooit een foutmelding.\n- **Een andere app houdt mogelijk de poort bezet**: WSJT-X, fldigi en rigctld houden hem allemaal open.',
			'settings.station.yaesuBinaryTroubleshootingTitle' => 'Als de radio verbindt maar geen frequentie toont',
			'settings.station.yaesuBinaryTroubleshooting' => 'Deze radio spreekt het oudere CAT-protocol van Yaesu met vijf bytes, en reageert helemaal niet als er iets niet klopt. Bijna altijd een van de volgende:\n\n- **De kabel moet niveaus omzetten.** De CAT-aansluiting achterop is geen RS-232 en geen USB; er is een CT-62 of gelijkwaardige adapter nodig. Een gewone audio- of datakabel werkt niet voor CAT.\n- **Snelheid moet overeenkomen** met het CAT RATE-menu van de radio (**#14** op een FT-817, **#19** op een FT-857 of FT-897). Bij een verschil stuurt de radio niets terug, en nooit een foutmelding.\n- **Laat nooit iets RTS of DTR hoog zetten op deze poort.** Op de meeste kabels voor deze radio\'s schakelen die lijnen de PTT en de seinsleutel. Een oudere interface die uit DTR wordt gevoed is de uitzondering: zet daarvoor **DTR hoog houden** aan onder Geavanceerde instellingen.\n- **Een andere app houdt mogelijk de poort bezet**: WSJT-X, fldigi en rigctld houden hem allemaal open.\n\nDeze driver is geschreven op basis van de gepubliceerde CAT-tabel van Yaesu en is nog niet met een van deze radio\'s getest. Als hij half werkt, is dat het melden waard.',
			'settings.station.tenTecTroubleshootingTitle' => 'Als de radio verbindt maar geen frequentie toont',
			'settings.station.tenTecEagleTroubleshooting' => '- **De USB-B-poort achterop is de CAT-verbinding.** De radio verschijnt als een USB-seriële poort; op Windows is de USB-naar-UART-driver van Ten-Tec nodig, die in Apparaatbeheer verschijnt als "USB to UART (COMx)".\n- **Een andere app houdt mogelijk de poort bezet**: WSJT-X, fldigi en rigctld houden hem allemaal open, en de firmware-updater van Ten-Tec ook.\n- **Stel je de filterbreedte vanuit de app in, dan werkt de BW-knop daar niet meer voor** totdat de radio uit en weer aan is gezet. Zo werkt de radio nu eenmaal.\n\nDeze driver is geschreven op basis van de programmeursreferentie van Ten-Tec. Als hij half werkt, is dat het melden waard, met de firmwareversie uit het menu van de radio.',
			'settings.station.tenTecOrionTroubleshooting' => '- **Gebruik een rechte DB-9-seriële kabel** naar de SERIAL DATA-poort, geen null-modemkabel.\n- **Deze optie houdt RTS hoog**, omdat de Orion RTS en CTS als handshake gebruikt. Op een interface die de PTT via RTS schakelt, zoals een Digirig, zet je RTS hoog houden onder Geavanceerde instellingen uit, anders gaat de radio zenden zodra de app verbindt.\n- **CW vanuit de app vereist dat de interne keyer van de radio aan staat.** Staat die uit, dan negeert de radio wat de app stuurt.\n- **Een andere app houdt mogelijk de poort bezet**: WSJT-X, fldigi en rigctld houden hem allemaal open.\n\nDeze driver is geschreven op basis van de programmeursreferentie van Ten-Tec en is nog niet met een Orion getest. Als hij half werkt, is dat het melden waard, met de firmwareversie uit het menu van de radio.',
			'settings.station.tenTecNoCw' => 'De firmware van deze radio accepteert geen CW vanuit de app. Ten-Tec heeft dat toegevoegd in Orion-firmware 1.366.',
			'settings.station.tenTecKeyerOff' => 'De interne keyer van de radio staat uit, dus hij negeert CW vanuit de app. Zet de keyer aan in het menu van de radio.',
			'settings.station.guohetecTroubleshootingTitle' => 'Als de radio verbindt maar geen frequentie toont',
			'settings.station.guohetecTroubleshooting' => 'De Q900 heeft twee CAT-protocollen, en deze optie gebruikt het eigen protocol in plaats van de FT-817-imitatie. Kies hier **Guohetec Q900**, geen FT-817 — de imitatie ondersteunt minder commando\'s, en de radio meldt niet welke hij gebruikt.\n\n- **De USB-C-kabel is de CAT-verbinding**, en verbindt ook de geluidskaart. Snelheid maakt daarbij niet uit; de poort negeert wat er is ingesteld.\n- **Laat nooit iets RTS of DTR hoog zetten op deze poort.** Op een seriële kabel schakelen die lijnen de PTT en de seinsleutel.\n- **Een andere app houdt mogelijk de poort bezet**: WSJT-X, fldigi en rigctld houden hem allemaal open.\n- **Een radio van de tweede generatie gedraagt zich anders** dan een van de eerste. Houd Menu lang ingedrukt en kies dan About: HW 2.0 is de tweede generatie.\n\nDeze driver is geschreven op basis van het gepubliceerde protocol van de fabrikant en is nog niet met een van deze radio\'s getest. Als hij half werkt, is dat het melden waard.',
			'settings.station.thetisTroubleshootingTitle' => 'Als de radio geen verbinding maakt, of wel verbindt maar niet volgt',
			'settings.station.thetisTroubleshooting' => 'Dit verbindt met **Thetis**, het programma dat de radio aanstuurt, niet met de radio zelf: een ANAN heeft geen eigen CAT.\n\n- **De CAT-server van Thetis moet draaien.** Vink in Thetis onder Setup → Serial/Network/Midi CAT → Network **Server Running** aan. Dat is niet de TCI-server; dat is iets anders.\n- **Poort** is 13013, tenzij je die daar hebt gewijzigd.\n- **Vanaf een andere computer** moet de server van Thetis op zijn netwerkadres luisteren in plaats van op 127.0.0.1, en moet de firewall de poort doorlaten.\n- **Nominaal vermogen** is wat de radio bij volle uitsturing afgeeft: 100 W op de meeste ANAN\'s, 200 W op de 8000DLE, 10 W op de 10E. De app stelt het vermogen in als percentage daarvan.\n- **CW-berichten gaan via de CWX-keyer van Thetis.** Als er een niet uitgaat, open dan het CWX-venster in Thetis en probeer het opnieuw.\n\nDeze optie is geschreven op basis van de gepubliceerde CAT-referentie van Thetis en is nog niet met een radio getest. Als het half werkt, is dat het melden waard.',
			'settings.station.tciTroubleshootingTitle' => 'Als de radio geen verbinding maakt, of wel verbindt maar niet volgt',
			'settings.station.thetisTciTroubleshooting' => 'Dit verbindt via **TCI** met **Thetis**, het programma dat de radio aanstuurt, niet met de radio zelf: een ANAN heeft geen eigen CAT. De **TCI-server** van Thetis moet draaien; die stel je in onder Setup in Thetis, los van de TCP/IP CAT-server. De bandscope heeft Thetis 2.10.3.13 of nieuwer nodig.',
			'settings.station.expertSdrTciTroubleshooting' => 'Dit verbindt via **TCI** met **ExpertSDR3**, het programma dat de radio aanstuurt. De **TCI-server** van ExpertSDR3 moet in de instellingen zijn ingeschakeld.',
			'settings.station.tciTroubleshooting' => '- **Poort** is 50001, tenzij je die daar hebt gewijzigd. ExpertSDR2 gebruikte 40001.\n- **Vanaf een andere computer** moet de server op zijn netwerkadres luisteren in plaats van op 127.0.0.1, en moet de firewall de poort doorlaten.\n- **Nominaal vermogen** is wat de radio bij volle uitsturing afgeeft. De app stelt het vermogen in als percentage daarvan.\n\nDeze optie is geschreven op basis van de TCI-specificatie en is nog niet met een radio getest. Als het half werkt, is dat het melden waard.',
			'settings.station.yaesuTroubleshootingTitle' => 'Als de radio verbindt maar geen frequentie toont',
			'settings.station.yaesuTroubleshooting' => 'De radio ontvangt commando\'s maar reageert niet. Bijna altijd een van de volgende:\n\n- **CAT RTS moet op OFF staan op de radio.** Staat het aan, dan wacht de radio op een handshakelijn die de app laag houdt. Op een Digirig, SignaLink of de meeste zelfgebouwde kabels is diezelfde lijn de PTT, dus die hoog zetten zou je zender laten zenden. Op de eigen USB-poort van de radio is **RTS hoog houden** onder Geavanceerde instellingen het alternatief. Waar die instelling zit, verschilt per model (menu **05-08** op een FT-891).\n- **Snelheid moet overeenkomen** met het CAT RATE-menu van de radio. Bij een verschil stuurt de radio onzin of niets terug, en nooit een foutmelding.\n- **Een andere app houdt mogelijk de poort bezet**: WSJT-X, fldigi en rigctld houden hem allemaal open.\n- **Modes volgen de tabel van de FT-891.** De meeste Yaesu-modellen komen daarmee overeen, maar een radio die zijn modes anders nummert, toont en zet voor die modes de verkeerde. De frequentie blijft correct.',
			'settings.station.ftdx3000Troubleshooting' => '**Menu 037 CAT SELECT moet op USB staan** voor CAT via de USB-poort van de radio; op RS232C zit CAT op de aansluiting achterop.\n\nDeze optie is geschreven op basis van gepubliceerde CAT-documentatie en is nog niet met een FTDX3000 getest. Als hij half werkt, is dat het melden waard.',
			'settings.station.yaesuRs232Troubleshooting' => 'De radio ontvangt commando\'s maar reageert niet. Bijna altijd een van de volgende:\n\n- **De CAT-aansluiting is RS-232.** Je hebt een USB-naar-serieel-adapter en een rechte DB-9-kabel nodig — een null-modemkabel verwisselt de lijnen, en dan ontvangt de radio helemaal niets.\n- **CAT RTS moet op OFF staan op de radio.** Staat het aan, dan wacht de radio op een handshakelijn die de app laag houdt, tenzij **RTS hoog houden** aan staat onder Geavanceerde instellingen.\n- **Snelheid moet overeenkomen** met het CAT RATE-menu van de radio. Bij een verschil stuurt de radio onzin of niets terug, en nooit een foutmelding.\n- **Een andere app houdt mogelijk de poort bezet**: WSJT-X, fldigi en rigctld houden hem allemaal open.\n\nDeze optie is geschreven op basis van gepubliceerde CAT-documentatie en is nog niet met een van deze radio\'s getest. Als hij half werkt, is dat het melden waard.',
			'settings.station.yaesuUsbTroubleshooting' => 'De radio ontvangt commando\'s maar reageert niet. Bijna altijd een van de volgende:\n\n- **Gebruik de eerste van de twee USB-poorten van de radio.** CAT zit normaal op de eerste (de **Enhanced** COM-poort op Windows); de tweede (**Standard**) is voor PTT en sleutelen. De keuzelijst wijst de eerste aan als hij de twee kan onderscheiden.\n- **CAT RTS uit op de radio, of RTS hoog houden aan.** Staat het **CAT RTS**-menu van de radio aan, dan blijft hij stil zolang RTS laag is — hij antwoordt misschien één keer als de poort opengaat, en daarna niets meer. Kies je de eigen USB-poort van de radio, dan gaat **RTS hoog houden** onder Geavanceerde instellingen aan. Op een Digirig, SignaLink of de meeste zelfgebouwde kabels is RTS de PTT, en RTS hoog houden laat je zender zenden: zet dan liever CAT RTS uit op de radio.\n- **Snelheid moet overeenkomen** met het CAT RATE-menu van de radio. Bij een verschil stuurt de radio onzin of niets terug, en nooit een foutmelding.\n- **Een andere app houdt mogelijk de poort bezet**: WSJT-X, fldigi en rigctld houden hem allemaal open.',
			'settings.station.k4SerialNotes' => 'Sluit de USB-B-aansluiting (PC) achterop de K4 aan. USB-PC1 en USB-PC2 werken allebei voor CAT; kies een ongebruikte poort en stel de bijbehorende instelling Serial USB-PCn: Baud Rate op de radio gelijk in. Deze app vult 38400 vooraf in; wijzig dat zo nodig. Een ander programma moet de andere poort of Ethernet gebruiken.\n\nDeze verbinding bestuurt de radio en zijn keyers; ze stuurt geen audio naar deze app.',
			'settings.station.k4TcpNotes' => 'Sluit de Ethernet-aansluiting van de K4 aan op je lokale netwerk. Voer de hostnaam of het IP-adres in en CAT-poort 9200. Deze app gebruikt dezelfde host op de vaste poort 9201 wanneer een panadapter of waterval zichtbaar is; de CAT-poort wijzigen verandert de spectrumpoort niet.\n\nHet spectrum toont de hoofdontvanger. De zoom, de referentie-instelling en de snelheid ervan beïnvloeden alleen de weergave in deze app. Audiostreaming wordt niet ondersteund.',
			'settings.station.k4PowerTimeout' => 'Het K4-vermogen is niet gewijzigd omdat de radio zijn uitgangsbereik niet bevestigde. Probeer het opnieuw.',
			'settings.station.k4RemoteNotes' => 'Schakel toegang op afstand in op je K4 en voer het netwerkwachtwoord in. Main en Sub delen één versleutelde verbinding voor radiobesturing en spectrum. De standaardpoort is 9204; voer je doorgestuurde poort in als je op afstand verbindt.\n\nAudio afspelen en microfoonstreaming worden niet ondersteund.',
			'settings.station.k4ReceiverMain' => 'Main',
			'settings.station.k4ReceiverSub' => 'Sub',
			'settings.station.k4SubReceiverOff' => 'De subontvanger van de K4 staat uit',
			'settings.station.k4RemotePasswordRequired' => 'Voer het netwerkwachtwoord van de K4 in om beveiligd te verbinden.',
			'settings.station.k4RemoteHandshakeFailed' => 'De K4 kon geen beveiligde verbinding opzetten. Controleer het netwerkwachtwoord en de instellingen voor toegang op afstand.',
			'settings.station.k4RemoteUnreachable' => 'De beveiligde verbinding van de K4 was niet bereikbaar. Controleer het adres, de poort en de instellingen voor toegang op afstand.',
			'settings.station.k4PowerRange' => 'Het K4-vermogen moet 0,1–110 W zijn, of 0,0001–0,01 W als de milliwatt-uitgang voor transverters actief is.',
			'settings.station.k3CwVoxOff' => 'VOX staat uit voor CW, dus de radio geeft alleen de mithoortoon. Druk op VOX op de radio om uit te zenden.',
			'settings.station.elecraftTroubleshootingTitle' => 'Als de radio verbindt maar geen frequentie toont',
			'settings.station.elecraftTroubleshooting' => 'Elecraft-rigs spreken Kenwood-CAT, en zowel een KX2 als een KX3 is zo gebruikt — VFO in beide richtingen, modewissel en CW-zero-beat werken allemaal.\n\nAls de radio niet reageert, is het bijna altijd een van de volgende:\n\n- **Snelheid moet overeenkomen** met de snelheid onder **RS232** in het menu van de radio. Ze worden geleverd met 38400. Bij een verschil stuurt de radio onzin of niets terug, en nooit een foutmelding.\n- **Een andere app houdt mogelijk de poort bezet**: WSJT-X, fldigi en rigctld houden hem allemaal open.\n\n**Als de frequentie klopt maar de mode niet**, laat het ons weten. De KX2- en KX3-opties lezen de mode uit een positie in het statusantwoord van de radio die we hebben vastgesteld aan de hand van de rigs die we kennen, en firmware die hem ergens anders zet, merken we alleen via een melding.\n\nVan de K3 is nog niets gemeld, goed of fout, dus laat weten wat er gebeurt als je er een gebruikt. Een K4 heeft een eigen optie.',
			'settings.station.lab599TroubleshootingTitle' => 'Als de radio verbindt maar geen frequentie toont',
			'settings.station.lab599Troubleshooting' => 'De TX-500-reeks spreekt Kenwood-CAT. Frequentie en mode zijn getest via een LiNK500MP; vermogen en meters zijn geschreven op basis van de CAT-referentie van Lab599, dus meld wat er gebeurt, of het nu werkt of niet.\n\n- **Snelheid moet overeenkomen** met de CAT-instelling van de radio, 9600 tenzij je die hebt gewijzigd. Bij een verschil stuurt de radio onzin of niets terug, en nooit een foutmelding.\n- **Kies het CAT-protocol op de radio.** TS-2000 dekt frequentie, mode en vermogen. Met LAB599 kan de app de radio ook naar DIG schakelen, zien dat hij in DIG zendt, en de voedingsspanning uitlezen.\n- **Via een LiNK500MP** houd je de VFO-knop ongeveer drie seconden ingedrukt om de CAT-besturing aan de interface over te dragen.\n- **Zet de LiNK500MP in de juiste modus voor de verbinding**: Mode 3 voor Bluetooth, Mode 4 voor Bluetooth LE. In elke andere modus vindt een Bluetooth LE-scan hem niet.\n- **Via Bluetooth** koppelt de LiNK500MP als twee seriële poorten, waarvan er maar één CAT draagt. Blijft de radio stil, kies dan de andere.',
			'settings.station.lab599TroubleshootingIos' => 'De TX-500-reeks spreekt Kenwood-CAT. Frequentie en mode zijn getest via een LiNK500MP; vermogen en meters zijn geschreven op basis van de CAT-referentie van Lab599, dus meld wat er gebeurt, of het nu werkt of niet.\n\n- **Zet de LiNK500MP in Mode 4**, zijn Bluetooth LE-modus, voordat je ernaar scant. In elke andere modus kan een iPhone of iPad hem niet vinden.\n- **Draag de CAT-besturing over aan de LiNK500MP**: houd de VFO-knop van de radio ongeveer drie seconden ingedrukt.\n- **Kies het CAT-protocol op de radio.** TS-2000 dekt frequentie, mode en vermogen. Met LAB599 kan de app de radio ook naar DIG schakelen, zien dat hij in DIG zendt, en de voedingsspanning uitlezen.',
			'settings.station.rgoTroubleshootingTitle' => 'Als de radio verbindt maar geen frequentie toont',
			'settings.station.rgoTroubleshooting' => 'De RGO ONE spreekt Kenwood-CAT via zijn USB-poort, vanaf firmware 1.11 (menu 37 toont de jouwe). Frequentie, mode, zenden, vermogen, de S-meter en CW-sleutelen zijn allemaal op de radio getest.\n\n- **Gebruik de USB-poort.** Die verschijnt als seriële poort en antwoordt op elke snelheid: menu 22 stelt alleen de snelheid van de TTL-CAT-poort achterop in.\n- **Laat RTS hoog houden en DTR hoog houden uit** (onder Geavanceerde instellingen). Met menu 32 en 33 aan sleutelt de radio CW via DTR en zendt hij op RTS.\n- **Een andere app houdt mogelijk de poort bezet**: WSJT-X, fldigi en rigctld houden hem allemaal open.',
			'settings.station.kenwoodTroubleshootingTitle' => 'Als de radio verbindt maar geen frequentie toont',
			'settings.station.kenwoodTroubleshooting' => 'Deze driver is getest met de TS-590SG en TS-480 van Kenwood, de QMX en QCX-mini van QRP Labs, en de KX2 en KX3 van Elecraft. De rest van de reeks is geschreven op basis van gepubliceerde CAT-referenties, dus meld wat er gebeurt, of het nu werkt of niet.\n\nAls de radio niet reageert, is het bijna altijd een van de volgende:\n\n- **Snelheid moet overeenkomen** met het CAT-menu van de radio. Bij een verschil stuurt de radio onzin of niets terug, en nooit een foutmelding.\n- **Een andere app houdt mogelijk de poort bezet**: WSJT-X, fldigi en rigctld houden hem allemaal open.\n- **Sommige rigs moeten CAT in het menu ingeschakeld hebben** voordat ze überhaupt reageren.\n- **Kenwood-radio\'s wachten op RTS**: hun CAT-poort gebruikt het als handshake, dus RTS hoog houden (onder Geavanceerde instellingen) moet aan staan. Een verbinding die is ingesteld voordat dit standaard aan stond, kan het uit hebben staan. Op een Digirig of een andere kabel die de PTT via RTS schakelt, zet je het uit, anders gaat de radio zenden.\n\n**Diverse SDR-front-ends spreken hetzelfde protocol**, dus het is de moeite waard deze optie ook daarvoor te proberen; Elecraft-rigs staan apart, onder Elecraft. Als de frequentie klopt maar de mode fout is of ontbreekt: dat is het enige deel dat binnen de reeks verschilt — de app leidt het af uit de radio en vraagt het anders direct op, dus de mode kan gewoon wat achterlopen.',
			'settings.station.statusConnected' => 'Verbonden',
			'settings.station.statusLost' => 'Verbinding verbroken',
			'settings.station.notConfigured' => 'Niet geconfigureerd',
			'settings.station.currentConfiguration' => 'Huidige configuratie',
			'settings.station.so2rRadioName' => ({required Object radio, required Object name}) => '${radio}: ${name}',
			'settings.station.so2rQueueMessages' => 'Berichten in de wachtrij in plaats van onderbreken',
			'settings.station.so2rQueueMessagesDescription' => 'Met twee radio\'s wacht een bericht voor de ene radio terwijl de andere aan het zenden is, in plaats van die te onderbreken.',
			'settings.station.so2rSwitch' => 'SO2R-schakelaar',
			'settings.station.so2rSwitchBuiltIn' => ({required Object radio}) => 'Ingebouwd in ${radio}',
			'settings.station.so2rSwitchComputer' => 'Deze computer',
			'settings.station.so2rSwitchSettings' => 'Instellingen SO2R-schakelaar',
			'settings.station.so2rStereo' => 'Stereo: Radio A links, Radio B rechts',
			'settings.station.so2rListenWhileTransmitting' => 'Luister naar de andere radio tijdens het zenden',
			'settings.station.noRadioBSelected' => 'Geen Radio B geselecteerd',
			'settings.station.radioMode' => 'Radiomode',
			'settings.station.keyerNotSupported' => 'Niet ondersteund door de huidige radio',
			'settings.station.catControlPreferences' => 'Voorkeuren CAT-besturing',
			'settings.station.chooseTransceiver' => 'Kies transceiver',
			'settings.station.configurationSection' => 'Meer details',
			'settings.station.noTransceiverSelected' => 'Geen transceiver geselecteerd',
			'settings.station.makeMainVfo' => ({required Object name}) => 'Gebruik ${name} voor de hoofd-VFO',
			'settings.station.sectionTransceivers' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, zero: 'Geen transceivers', one: '${count} transceiver', other: '${count} transceivers', ), 
			'settings.station.sectionAntennas' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} antenne', other: '${count} antennes', ), 
			'settings.station.sectionOtherEquipment' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} ander apparaat', other: '${count} andere apparaten', ), 
			'settings.station.equipmentInventory' => 'Apparatuuroverzicht',
			'settings.station.equipmentInUse' => 'Radiobediening',
			'settings.station.noTransceiver' => 'Geen',
			'settings.station.peerRadioNotAvailable' => 'Niet beschikbaar',
			'settings.station.peerRadioOnDevice' => ({required Object device}) => 'Op ${device}',
			'settings.station.peerRadioElsewhereTitle' => ({required Object radio}) => '${radio} zit op een ander apparaat',
			'settings.station.peerRadioElsewhereMessage' => ({required Object device}) => 'Deze radio is verbonden met ${device}. De verbinding en instellingen worden op dat apparaat geconfigureerd.',
			'settings.station.antennaInUse' => 'Antenne in gebruik',
			'settings.station.loggedKey' => 'Seinsleutel in gebruik',
			'settings.station.chooseLocationSource' => 'Kies waar de locatie vandaan komt',
			'settings.station.locationFromThis' => ({required Object name}) => 'Neem de locatie over van ${name}',
			'settings.station.systemLocation.windows' => 'Windows-locatieservices',
			'settings.station.systemLocation.macos' => 'macOS-locatievoorzieningen',
			'settings.station.systemLocation.linux' => 'Linux-locatiediensten',
			'settings.station.systemLocation.browser' => 'Browserlocatie',
			'settings.station.systemLocation.device' => 'Apparaatlocatie',
			'settings.station.scopeInUse' => 'Spectrum van',
			'settings.station.scopeRadiosOwn' => 'De eigen scope van de radio',
			'settings.station.split' => 'Split',
			'settings.station.splitSwap' => 'Wissel A/B',
			'settings.station.splitCopy' => 'Kopieer A naar B',
			'settings.station.splitMode' => 'Modus',
			'settings.station.splitNormal' => 'Normaal',
			'settings.station.splitNormalDetail' => 'Normaal (RX op A, TX en afstemmen op B)',
			'settings.station.splitRunning' => 'Run',
			'settings.station.splitRunningDetail' => 'Run (RX en afstemmen op A, TX op B)',
			'settings.station.secondReceiver' => 'Tweede ontvanger',
			'settings.station.secondReceiverFollows' => 'Tweede ontvanger volgt',
			'settings.station.secondReceiverFollowsNothing' => 'Niets, eigen afstemming',
			'settings.station.secondReceiverFollowsReceive' => 'De ontvangstfrequentie',
			'settings.station.secondReceiverFollowsTransmit' => 'De zendfrequentie',
			'settings.station.keyInUse' => 'CW-sleutelen',
			'settings.station.phoneKeying' => 'Spraakkeyer',
			'settings.station.phoneKeyingNone' => 'Geen',
			'settings.station.phoneKeyingRadio' => ({required Object radio}) => 'Geheugens in ${radio}',
			'settings.station.phoneKeyingComputer' => 'Audio op deze computer',
			'settings.station.phoneKeyingComputerWords' => 'Audio en woorden op deze computer',
			'settings.station.phoneKeyingOff' => 'Spraakkeyer staat uit',
			'settings.station.computerVoiceSettings' => 'Computeraudio',
			'settings.station.cwKeyingOptions' => 'Opties CW-sleutelen',
			'settings.station.noneSelected' => 'Geen',
			'settings.station.moreSettings' => 'Meer instellingen',
			'settings.station.icomCivTroubleshootingTitle' => 'Als er twee seriële poorten voor dezelfde radio verschijnen',
			'settings.station.icomCivTroubleshooting' => 'Diverse Icom-radio\'s, waaronder de IC-705, tonen **twee** USB-seriële poorten tegelijk (Icom noemt ze Port A en Port B), allebei standaard ingesteld op CI-V. Verder kunnen deze app en je besturingssysteem ze niet onderscheiden: dezelfde USB-vendor/product-ID verschijnt gewoon twee keer, hier soms gemarkeerd met een achtervoegsel `#2`. **Port A is meestal de juiste** — normaal de eerste die je besturingssysteem of browser toont, en als deze app de twee poorten kan onderscheiden, markeert ze die als voorgesteld. Als er commando\'s uitgaan en de radio nooit reageert, probeer dan de andere poort.',
			'settings.station.civAddressTroubleshootingTitle' => 'Als de radio nooit reageert',
			'settings.station.civAddressTroubleshooting' => '- **Het CI-V-adres moet overeenkomen** met het menu van de radio. Deze optie vult het adres in waarmee het model wordt geleverd, maar juist bij een rig op een gedeelde CI-V-bus wordt dat gewijzigd. Een frame naar het verkeerde adres wordt stil genegeerd, en dat ziet er precies zo uit als een defecte kabel.\n- **Snelheid moet overeenkomen** met de CI-V BAUD RATE van de radio (via USB: CI-V USB Baud Rate). Stel de radio in op hetzelfde getal als hier, **niet Auto**. Op Auto verbinden sommige radio\'s, waaronder de IC-7300, en reageren ze na een minuut of zo niet meer.\n- **Een andere app houdt mogelijk de poort bezet**: WSJT-X, fldigi en rigctld houden hem allemaal open.',
			'settings.station.civAddressFixedSpeedTroubleshooting' => ({required Object speed}) => '- **Het CI-V-adres moet overeenkomen** met het menu van de radio. Deze optie vult het adres in waarmee het model wordt geleverd, maar juist bij een rig op een gedeelde CI-V-bus wordt dat gewijzigd. Een frame naar het verkeerde adres wordt stil genegeerd, en dat ziet er precies zo uit als een defecte kabel.\n${speed}\n- **Een andere app houdt mogelijk de poort bezet**: WSJT-X, fldigi en rigctld houden hem allemaal open.',
			'settings.station.icomUsbSpeedFollows' => '- **Er is geen snelheid in te stellen.** Via USB praat deze radio op de snelheid die de computer gebruikt, en deze optie gebruikt altijd 115200, de snelheid die de scope nodig heeft.',
			'settings.station.ic7610UsbSpeed' => '- **Zet CI-V USB Baud Rate op 115200**, de snelheid die deze optie altijd gebruikt omdat de scope die nodig heeft — **niet Auto**. Een radio op een andere snelheid antwoordt met stilte.',
			'settings.station.civTransceiveTitle' => 'Als de app de radio traag volgt',
			'settings.station.civTransceive' => 'Als de app er enkele seconden over doet om een frequentie- of modewissel op de radio te tonen, zet dan de instelling **CI-V Transceive** van de radio aan (op de meeste huidige modellen onder SET > Connectors > CI-V). Staat die aan, dan meldt de radio elke wijziging op het moment zelf. Staat die uit, dan ziet de app een wijziging pas de volgende keer dat hij ernaar vraagt, om de paar seconden.',
			'settings.station.ic7300Mk2Note' => '\n- De **IC-7300 MK2** wordt geleverd met adres `B6`, niet het hier ingevulde `94` — kies in plaats daarvan de optie IC-7300 MK2.',
			'settings.station.ic705PortNote' => '\n- De **IC-705** toont twee USB-seriële poorten, allebei vernoemd naar de radio. CI-V zit op de **eerste**, die de keuzelijst aanwijst als hij de twee kan onderscheiden.',
			'settings.station.ic7760PortNote' => '\n- De **IC-7760** spreekt CI-V op **Port A** van de twee USB-seriële poorten die hij toont.',
			'settings.station.x6100PortNote' => '\n- De **X6100** spreekt CI-V op zijn **DEV**-poort — de tweede van de twee seriële poorten die hij toont, en de poort die de keuzelijst aanwijst.',
			'settings.station.rigctldTroubleshootingTitle' => 'Als de app geen verbinding kan maken',
			'settings.station.rigctldTroubleshooting' => 'Dit verbindt met een **rigctld-daemon die je zelf draait**, niet direct met de radio — de backend van Hamlib praat met de radio en ondersteunt honderden modellen.\n\n- **De daemon moet al draaien**, bijv. `rigctld -m 1035 -r /dev/ttyUSB0`. Zoek het modelnummer van je radio op met `rigctl -l`.\n- **Vanaf een andere machine** start je hem met `-T 0.0.0.0`: standaard accepteert rigctld alleen verbindingen van de machine waarop hij draait.\n- **Poort** is 4532, tenzij je de daemon met `-t` hebt gestart.\n- Eenmaal verbonden betekent een ontbrekende frequentie meestal dat de daemon zelf de radio niet bereikt. Test dat met `rigctl -m 2 f` op de machine van de daemon.',
			'settings.station.flrigTroubleshootingTitle' => 'Als de app geen verbinding kan maken',
			'settings.station.flrigTroubleshooting' => 'Dit verbindt met een **flrig-programma dat je zelf draait**, niet direct met de radio — flrig praat met de radio en ondersteunt de meeste merken en modellen.\n\n- **flrig moet al draaien**, met de transceiver geconfigureerd en verbonden.\n- **Poort** is 12345, tenzij je dat in de configuratie van flrig hebt gewijzigd (Config → Setup → Server).\n- **Vanaf een andere machine**: zorg dat de server van flrig bereikbaar is. Hij luistert op alle interfaces, maar je firewall is het daar misschien niet mee eens.\n- Eenmaal verbonden betekent een ontbrekende frequentie meestal dat flrig zelf de radio niet bereikt. Controleer of het display van flrig de afstemknop volgt.',
			'settings.station.hrdTroubleshootingTitle' => 'Als de app geen verbinding kan maken',
			'settings.station.hrdTroubleshooting' => 'Dit verbindt met **Rig Control van Ham Radio Deluxe, draaiend op je computer**, niet direct met de radio — HRD praat met de radio.\n\n- **Rig Control moet al draaien** en met de radio verbonden zijn.\n- **De IP-server ervan moet ingeschakeld zijn.** Rig Control praat alleen via die server met andere programma\'s.\n- **Poort** is 7809, tenzij je die in de instellingen van de IP-server hebt gewijzigd.\n- **Vanaf een andere machine**: zorg dat je firewall de verbinding doorlaat.\n\nDeze optie is geschreven op basis van gepubliceerde beschrijvingen van het HRD-protocol en is nog niet met HRD getest. Als hij half werkt, is dat het melden waard.',
			'settings.station.n3fjpTroubleshootingTitle' => 'Als de app geen verbinding kan maken',
			'settings.station.n3fjpTroubleshooting' => 'Dit verbindt met **een N3FJP-logprogramma dat op je computer draait**, niet direct met de radio — N3FJP praat met de radio.\n\n- **De API van het programma moet aan staan**: Settings → Application Program Interface, vink **TCP API Enabled** aan.\n- **Poort** is 1100, tenzij je die daar hebt gewijzigd.\n- **N3FJP moet een radio-interface ingesteld hebben** om de radio te volgen of af te stemmen. Zonder interface meldt het alleen wat in het invoervenster wordt getypt.\n- N3FJP meldt alleen band, mode en frequentie: geen vermogen, geen zendstatus.\n\nDeze optie is geschreven op basis van de gepubliceerde API van N3FJP en is nog niet met N3FJP getest. Als hij half werkt, is dat het melden waard.',
			'settings.station.commanderTroubleshootingTitle' => 'Als de app geen verbinding kan maken',
			'settings.station.commanderTroubleshooting' => 'Dit verbindt met **DXLab Commander, draaiend op je computer**, niet direct met de radio — Commander praat met de radio.\n\n- **Commander moet al draaien** en met de radio verbonden zijn.\n- **De netwerkdienst moet aan staan**: de knop **Net Serv** in het Radio-paneel van het Configuration-venster van Commander.\n- **Poort** is 52002, de derde poort van het blok dat begint bij de **Base Port** van Net Serv (52000, tenzij je die hebt gewijzigd).\n- **Vanaf een andere machine**: zorg dat je firewall de verbinding doorlaat.\n\nDeze optie is geschreven op basis van de gepubliceerde TCP-berichten van Commander en is nog niet met Commander getest. Als hij half werkt, is dat het melden waard.',
			'settings.station.ic705TroubleshootingTitle' => 'Als de radio nooit reageert',
			'settings.station.ic705Troubleshooting' => 'De radio heeft **één enkele** sessie voor bediening op afstand. Als de login wordt genegeerd, gebruikt bijna altijd iets anders die sessie.\n\n- **Sluit elke andere client.** wfview of RS-BA1 verbonden met dezelfde radio houdt die ene sessie bezet, en de login hier wordt zolang gewoon genegeerd.\n- **Controleer de netwerkinstellingen van de radio.** WLAN moet aan staan, de radio moet op hetzelfde netwerk zitten, en de functie voor bediening op afstand (Network) moet ingeschakeld zijn.\n- **De poorten moeten overeenkomen** met de Control Port en Serial Port (UDP) van de radio, of met de poorten die ernaar zijn doorgestuurd. Een verkeerde poort wordt met stilte beantwoord, net als een radio die uit staat.\n- **Zet de WLAN van de radio uit en weer aan** als het vast blijft hangen. Dat ruimt een vastgelopen sessie op de radio betrouwbaar op.\n\nEen **verkeerd wachtwoord wordt expliciet geweigerd**, niet met stilte beantwoord. Als je hier terechtkwam in plaats van bij een melding "geweigerd", is het wachtwoord niet het probleem.',
			'settings.station.icomLanTroubleshooting' => 'De radio heeft **één enkele** sessie voor bediening op afstand. Als de login wordt genegeerd, gebruikt bijna altijd iets anders die sessie.\n\n- **Sluit elke andere client.** wfview, RS-BA1 of de Remote Utility van Icom verbonden met dezelfde radio houdt die ene sessie bezet, en de login hier wordt zolang gewoon genegeerd.\n- **Controleer de netwerkinstellingen van de radio.** De LAN-poort moet op hetzelfde netwerk zijn aangesloten als dit apparaat, **Network Control** moet aan staan, en de gebruikersnaam en het wachtwoord moeten als netwerkgebruiker op de radio zijn ingesteld.\n- **De poorten moeten overeenkomen** met de Control Port en Serial Port (UDP) van de radio, of met de poorten die ernaar zijn doorgestuurd. Een verkeerde poort wordt met stilte beantwoord, net als een radio die uit staat.\n- **Als hij verbindt maar nooit antwoordt**, moet het CI-V-adres hier overeenkomen met het CI-V ADDRESS-menu van de radio. Deze optie vult het adres in waarmee het model wordt geleverd.\n- **Zet de radio uit en weer aan** als het vast blijft hangen.',
			'settings.station.statusStale' => 'Reageert niet',
			_ => null,
		} ?? switch (path) {
			'settings.station.statusDisconnected' => 'Niet verbonden',
			'settings.station.statusConnecting' => 'Verbinden…',
			'settings.station.statusDisconnecting' => 'Verbinding verbreken…',
			'settings.station.statusError' => 'Verbinding mislukt',
			'settings.station.currentRadioSettings' => 'Huidige radio-instellingen',
			'settings.station.antennaBands' => 'Banden',
			'settings.station.antennaType' => 'Antennetype',
			'settings.station.antennaTypeRequired' => 'Kies een antennetype',
			'settings.station.antennaTypes.dipole' => 'Dipool',
			'settings.station.antennaTypes.vertical' => 'Verticaal',
			'settings.station.antennaTypes.yagiBeam' => 'Yagi / Beam',
			'settings.station.antennaTypes.loop' => 'Loop',
			'settings.station.antennaTypes.longWire' => 'Langdraad / EFHW',
			'settings.station.antennaTypes.otherType' => 'Andere',
			'settings.station.keyType' => 'Type seinsleutel',
			'settings.station.keyTypeRequired' => 'Kies een type seinsleutel',
			'settings.station.keyTypes.straight' => 'Rechte seinsleutel',
			'settings.station.keyTypes.sideswiper' => 'Sideswiper',
			'settings.station.keyTypes.bug' => 'Bug (mechanisch halfautomatisch)',
			'settings.station.keyTypes.fullyAutomatic' => 'Volautomatische keyer',
			'settings.station.keyTypes.singlePaddle' => 'Enkele paddle',
			'settings.station.keyTypes.dualPaddle' => 'Dubbele paddle',
			'settings.station.keyTypes.computerDriven' => 'Computergestuurd',
			'settings.station.keyTypes.otherType' => 'Andere',
			'settings.station.softwareIntermediaries' => 'Tussenliggende software',
			'settings.station.otherBrands' => 'Andere merken',
			'settings.station.otherEquipment' => 'Andere apparatuur (antennes, seinsleutels, enz.)',
			'settings.station.developmentTools' => 'Ontwikkelaarstools',
			'settings.station.newAntenna' => 'Nieuwe antenne',
			'settings.station.newKey' => 'Nieuwe seinsleutel',
			'settings.station.newKeyer' => 'WinKeyer (K1EL of compatibel)',
			'settings.station.newMidiController' => 'MIDI-controller',
			'settings.station.newGpsReceiver' => 'GPS-ontvanger (USB, serieel of netwerk)',
			'settings.station.newGpsd' => 'gpsd (GPS-daemon)',
			'settings.station.midi.name' => 'Naam',
			'settings.station.midi.device' => 'Apparaat',
			'settings.station.midi.deviceNone' => 'Kies een apparaat',
			'settings.station.midi.deviceMissing' => ({required Object name}) => '${name} (niet verbonden)',
			'settings.station.midi.statusConnected' => 'Verbonden',
			'settings.station.midi.statusWaiting' => 'Niet verbonden — sluit hem aan of zet hem aan',
			'settings.station.midi.statusNoDevice' => 'Kies welk apparaat deze controller is',
			'settings.station.midi.statusUnavailable' => 'MIDI is niet beschikbaar op dit apparaat',
			'settings.station.midi.statusFailed' => ({required Object message}) => 'Kon het niet openen: ${message}',
			'settings.station.midi.lastMessage' => 'Laatste bericht',
			'settings.station.midi.lastNone' => 'Beweeg een bedieningselement om te zien wat het verzendt',
			'settings.station.midi.notMapped' => 'niet toegewezen',
			'settings.station.midi.shortcut' => ({required Object command}) => 'sneltoets ${command}',
			'settings.station.midi.sectionRadioA' => 'Radio A',
			'settings.station.midi.sectionRadioB' => 'Radio B',
			'settings.station.midi.radioBNeedsSo2r' => 'De bedieningselementen van radio B werken alleen als SO2R aan staat.',
			'settings.station.midi.sectionKeying' => 'Berichten',
			'settings.station.midi.learn' => 'Leren',
			'settings.station.midi.learning' => 'Beweeg een bedieningselement…',
			'settings.station.midi.clear' => 'Wissen',
			'settings.station.midi.unmapped' => '—',
			'settings.station.midi.needsButton' => 'Vereist een knop of pad — probeer een andere',
			'settings.station.midi.needsEncoder' => 'Vereist een draaiknop die CC verzendt — probeer een andere',
			'settings.station.midi.needsFader' => 'Vereist een draaiknop of schuifregelaar — probeer een andere',
			'settings.station.midi.coding' => 'Codering',
			'settings.station.midi.codings.relative' => 'Relatief (auto)',
			'settings.station.midi.codings.twos' => 'Relatief (tweecomplement)',
			'settings.station.midi.codings.offset64' => 'Relatief (offset 64)',
			'settings.station.midi.codings.sign' => 'Relatief (tekenbit)',
			'settings.station.midi.codings.absolute' => 'Absolute draaiknop',
			'settings.station.midi.step' => 'Stap',
			'settings.station.midi.stepCw' => 'CW-stap',
			'settings.station.midi.pttHold' => 'Ingedrukt houden',
			'settings.station.midi.pttToggle' => 'Wisselen',
			'settings.station.midi.pttMode' => 'PTT-modus',
			'settings.station.midi.settingsFor' => ({required Object target}) => 'Instellingen ${target}',
			'settings.station.midi.control.cc' => ({required Object number, required Object channel}) => 'CC ${number} · kan. ${channel}',
			'settings.station.midi.control.note' => ({required Object number, required Object channel}) => 'Noot ${number} · kan. ${channel}',
			'settings.station.midi.control.pb' => ({required Object channel}) => 'Pitch bend · kan. ${channel}',
			'settings.station.midi.targets.vfoCoarse' => 'VFO grof',
			'settings.station.midi.targets.vfoFine' => 'VFO fijn',
			'settings.station.midi.targets.ptt' => 'PTT',
			'settings.station.midi.targets.power' => 'Vermogen',
			'settings.station.midi.targets.wpm' => 'Keyersnelheid',
			'settings.station.midi.targets.bandUp' => 'Band omhoog',
			'settings.station.midi.targets.bandDown' => 'Band omlaag',
			'settings.station.midi.targets.modeNext' => 'Volgende mode',
			'settings.station.midi.targets.passbandLow' => 'Onderrand doorlaatband',
			'settings.station.midi.targets.passbandHigh' => 'Bovenrand doorlaatband',
			'settings.station.midi.targets.afGain' => 'AF-gain',
			'settings.station.midi.targets.rfGain' => 'RF-gain',
			'settings.station.midi.targets.mute' => 'Dempen',
			'settings.station.midi.targets.message' => ({required Object n}) => 'Bericht ${n}',
			'settings.station.midi.targets.stop' => 'Stop met zenden',
			'settings.station.midi.ignored.noRadio' => 'geen radio',
			'settings.station.midi.ignored.so2rOff' => 'SO2R staat uit',
			'settings.station.midi.ignored.dataMode' => 'niet afgestemd in een digitale mode',
			'settings.station.midi.ignored.noPtt' => 'deze radio heeft geen PTT die de app kan schakelen',
			'settings.station.midi.ignored.notPhone' => 'PTT schakelt alleen in foniemodes',
			'settings.station.midi.ignored.keyedElsewhere' => 'al elders geschakeld — met rust gelaten',
			'settings.station.midi.ignored.unsupported' => 'de radio meldt het niet',
			'settings.station.midi.ignored.noMovement' => 'geen beweging',
			'settings.station.midi.ignored.muteNeedsAf' => 'deze radio dempt via zijn AF-gain — beweeg eerst één keer het AF-gain-bedieningselement',
			'settings.station.keyViaRadio' => ({required Object radio}) => 'CAT-keyer in ${radio}',
			'settings.station.keyOnDevice' => ({required Object device}) => 'Seinsleutel op ${device}',
			'settings.station.trackStationInfo' => 'Stationsinfo per QSO bijhouden',
			'settings.station.includeStationInfoInAdif' => 'Opnemen in ADIF-exports',
			'settings.station.whatToTrack' => 'Wat bijhouden?',
			'settings.station.trackFieldRig' => 'Transceiver',
			'settings.station.trackFieldPower' => 'Vermogen',
			'settings.station.watts' => 'Watt',
			'settings.station.trackFieldAntenna' => 'Antenne',
			'settings.station.trackFieldKey' => 'CW-seinsleutel',
			'settings.station.placeholderConnectDelay' => 'Verbindingsvertraging (ms)',
			'settings.station.placeholderConnectDelayDescription' => 'Hoe lang de gesimuleerde handshake duurt. Leeg of 0 verbindt meteen.',
			'settings.station.placeholderDropAfter' => 'Verbreken na (seconden)',
			'settings.station.placeholderDropAfterDescription' => 'Verbreekt de verbinding vanzelf, om het opnieuw verbinden te testen. Leeg of 0 verbreekt nooit.',
			'settings.station.placeholderFailConnect' => 'Verbinden altijd laten mislukken',
			'settings.station.placeholderConnectFailure' => 'Deze apparatuur is ingesteld om de verbinding te weigeren',
			'settings.station.placeholderFreq' => 'Frequentie (kHz)',
			'settings.station.placeholderFreqDescription' => 'De frequentie waarop deze radio begint. Daarna meldt hij steeds de frequentie waarop de app hem afstemt.',
			'settings.station.placeholderMode' => 'Mode',
			'settings.station.placeholderModeDescription' => 'De mode waarmee deze radio begint, bijv. USB, CW, FT8.',
			'settings.station.placeholderPower' => 'Vermogen (watt)',
			'settings.station.placeholderPurpose' => 'Gebruik deze radio om in je logboek bij te houden welke rig je gebruikt',
			'settings.station.placeholderReplyDelay' => 'Antwoordvertraging (ms)',
			'settings.station.placeholderReplyDelayDescription' => 'Hoe lang deze radio erover doet om een wijziging terug te melden. Leeg of 0 meldt meteen.',
			'settings.station.cwKeyerField' => 'CAT CW-keyer',
			'settings.station.cwKeyerFieldDescription' => 'Of deze radio via CAT tekst als CW sleutelt. Uit voor een rig die de app niet kent.',
			'settings.station.voiceMemories' => 'Spraakgeheugens',
			'settings.station.voiceMemoriesDescription' => 'Hoeveel spraakgeheugens de radio via CAT afspeelt. 0 voor geen.',
			'settings.station.voiceMemoriesInvalid' => 'Een geheel getal, 0 of meer',
			'settings.station.provides' => 'Biedt',
			'settings.station.providesScope' => 'Bandscope',
			'settings.station.providesKeyer' => 'CW-keyer',
			'settings.station.providesVoice' => 'Spraakkeyer',
			'settings.station.providesSwitch' => 'Antenneschakelaar',
			'settings.station.providesRotator' => 'Rotor',
			'settings.station.providesAudioMixer' => 'Audiomixer',
			'settings.station.providesSo2rController' => 'SO2R-controller',
			'settings.station.providesAntenna' => 'Antenne',
			'settings.station.providesKey' => 'CW-seinsleutel',
			'settings.station.yaesuMeterCapture' => 'Meteruitlezingen vastleggen',
			'settings.station.yaesuBinaryMeterCaptureDescription' => 'Leest tijdens het zenden de vermogensmeter en de hoge-SWR-vlag van de radio uit en schrijft de ruwe waarden naar het log. Bedoeld om de schaal op te bouwen die Yaesu niet publiceert — de waarden worden niet als meters getoond.',
			'settings.station.kenwoodMeterCaptureDescription' => 'Leest tijdens het ontvangen de S-meter van de radio uit en tijdens het zenden de vermogens-, SWR-, COMP- en ALC-meters, en schrijft de ruwe waarden naar het log. Bedoeld om de schalen op te bouwen die Kenwood niet publiceert.',
			'settings.station.yaesuMeterCaptureDescription' => 'Leest tijdens het zenden de PO-, SWR- en ALC-meters van de radio uit en schrijft de ruwe waarden naar het log. Bedoeld om de schaal op te bouwen die Yaesu niet publiceert — de waarden worden niet als meters getoond.',
			'settings.station.telemetryInterval' => 'Interval meteruitlezing (ms)',
			'settings.station.telemetryIntervalDescription' => 'Hoe vaak de meters van de radio tijdens het zenden worden uitgelezen. Laat leeg voor het snelste wat deze verbinding aankan, tot 200 ms.',
			'settings.station.telemetryIntervalInvalid' => ({required Object min, required Object max}) => 'Een geheel aantal milliseconden, ${min} tot ${max}',
			'settings.station.pollInterval' => 'Pollinginterval in rust (ms)',
			'settings.station.pollIntervalDescription' => ({required Object fallback}) => 'Hoe vaak de radio om frequentie en mode wordt gevraagd zolang geen van beide verandert. Laat leeg voor ${fallback} ms.',
			'settings.station.pollIntervalInvalid' => ({required Object min, required Object max}) => 'Een geheel aantal milliseconden, ${min} tot ${max}',
			'settings.station.ratedPower' => 'Nominaal vermogen (W)',
			'settings.station.ratedPowerDescription' => 'Wat deze radio bij volle uitsturing afgeeft. Het SDR-programma stelt het vermogen in als deel daarvan. Laat leeg voor 100 W.',
			'settings.station.ratedPowerInvalid' => ({required Object max}) => 'Een geheel aantal watt, 1 tot ${max}',
			'settings.station.advancedSettings' => 'Geavanceerde instellingen',
			'settings.station.placeholderSwr' => 'SWR-waarde',
			'settings.station.placeholderSwrDescription' => 'Wat deze radio tijdens het zenden op zijn SWR-meter meldt. Boven 1,8 waarschuwt het paneel.',
			'settings.station.placeholderSwrInvalid' => 'Een getal, 1 of meer',
			'settings.station.keyerNone' => 'Geen',
			'settings.station.cwDialect' => 'CW-sleuteldialect',
			'settings.station.cwDialectDescription' => 'Welke vorm van het KY-commando deze radio gebruikt. Geen betekent geen CW-sleutelen via CAT.',
			'settings.station.cwDialectKenwood' => 'Kenwood (KY, aangevuld tot 24)',
			'settings.station.cwDialectElecraft' => 'Elecraft (KY-tekst)',
			'settings.station.voiceDialect' => 'Spraakkeyerdialect',
			'settings.station.voiceDialectDescription' => 'Hoe deze radio zijn spraakgeheugens via CAT afspeelt. Geen betekent geen spraakgeheugens via CAT. Met een dialect en zonder aantal geldt het standaardaantal van het dialect.',
			'settings.station.voiceDialectPb' => 'Kenwood (PB, TS-590-stijl)',
			'settings.station.voiceDialectK4' => 'Elecraft K4 (PB en DA)',
			'settings.station.voiceDialectKx' => 'Elecraft KX2/KX3 (gesimuleerde knopdrukken)',
			'settings.station.voiceDialectK3' => 'Elecraft K3/K3S met KDVR3 (gesimuleerde knopdrukken)',
			'settings.station.placeholderDiagnostic' => 'Gesimuleerd',
			'settings.station.placeholderWholeNumberInvalid' => 'Moet een geheel getal zijn, 0 of meer',
			'settings.station.placeholderFreqInvalid' => 'Moet een frequentie in kHz zijn, groter dan nul',
			'settings.station.placeholderModeInvalid' => 'Moet een modenaam zijn, bijv. USB, CW, FT8',
			'settings.station.simulatedSwitchAntennas' => 'Antennes',
			'settings.station.simulatedSwitchRadios' => 'Radiopoorten',
			'settings.station.simulatedSwitchCountInvalid' => ({required Object min, required Object max}) => 'Een geheel getal, ${min} tot ${max}',
			'settings.station.switchLayout' => 'Indeling',
			'settings.station.switchLayoutDescription' => 'Op welke kant van de schakelaar je radio\'s zijn aangesloten.',
			'settings.station.switchLayoutRequired' => 'Kies hoe de schakelaar is bedraad',
			'settings.station.switchCommandRefused' => ({required Object command, required Object code}) => 'De schakelaar weigerde "${command}" (fout ${code})',
			'settings.station.switchBusyTransmitting' => 'Die poort is aan het zenden — antenne niet gewijzigd',
			'settings.station.switchNoAntenna' => 'Geen',
			'settings.station.switchLayoutSides' => ({required Object antennas, required Object radios}) => '${antennas} antennes, ${radios} radio\'s',
			'settings.station.switchLayoutSidesOneRadio' => ({required Object antennas}) => '${antennas} antennes, 1 radio',
			'settings.station.switchLayoutSidesOneAntenna' => ({required Object radios}) => '1 antenne, ${radios} radio\'s',
			'settings.station.switchCommonPort' => 'Gemeenschappelijk',
			'settings.station.dcnAddress' => 'Apparaatadres',
			'settings.station.dcnAddressDescription' => 'Het adres dat met de DIP-schakelaars van de module is ingesteld. Een coaxrelaismodule staat af fabriek op 2.',
			'settings.station.dcnAddressRequired' => 'Moet een apparaatadres van 1 tot 99 zijn',
			'settings.station.switchPortLabel' => ({required Object port}) => 'Poort ${port}',
			'settings.station.switchPortAutoHint' => 'volgt bandgegevens',
			'settings.station.switchPortTransmittingHint' => 'zendt — nu niet te wijzigen',
			'settings.station.switchCurrentStateHeader' => 'Huidige status',
			'settings.station.switchCurrentStateDescription' => 'Op welke antenne elke radiopoort nu staat. Wijzigingen gaan meteen in.',
			'settings.station.switchWiringHeader' => 'Bedrading',
			'settings.station.switchWiringDescription' => 'Geef elke antennepoort de naam die jij ervoor gebruikt, en kies welke van je antennes erop zit.',
			'settings.station.switchPortNamePlaceholder' => 'Jouw naam ervoor',
			'settings.station.switchPortAntenna' => 'Antenne',
			'settings.station.switchPortInhibitedHint' => 'zenden geblokkeerd',
			'settings.station.rotatorAxes' => 'Assen',
			'settings.station.rotatorAxesDescription' => 'Of de rotor alleen in azimut draait, of ook in elevatie (een G-5500 of vergelijkbaar).',
			'settings.station.rotatorAxesAzimuth' => 'Alleen azimut',
			'settings.station.rotatorAxesAzimuthElevation' => 'Azimut en elevatie',
			'settings.station.rotatorAzimuthOffset' => 'Azimutverschuiving',
			'settings.station.rotatorAzimuthOffsetDescription' => 'Graden die worden opgeteld bij wat de controller uitleest, als zijn nulpunt niet het ware noorden is. Draaiopdrachten worden overeenkomstig gecorrigeerd.',
			'settings.station.rotatorElevationOffset' => 'Elevatieverschuiving',
			'settings.station.rotatorAzimuthMin' => 'Laagste azimut',
			'settings.station.rotatorAzimuthMax' => 'Hoogste azimut',
			'settings.station.rotatorAzimuthMaxDescription' => 'In de eigen graden van de controller. Boven 360 voor een rotor met overlap, die dan de kortste draai neemt.',
			'settings.station.rotatorElevationMin' => 'Laagste elevatie',
			'settings.station.rotatorElevationMax' => 'Hoogste elevatie',
			'settings.station.rotatorElevationMaxDescription' => 'In de eigen graden van de controller. Boven 90 voor een rotor die over de kop kan.',
			'settings.station.rotatorDegreesInvalid' => ({required Object min, required Object max}) => 'Hele graden, ${min} tot ${max}',
			'settings.station.rotatorLimitsInvalid' => 'De laagste grens moet onder de hoogste liggen',
			'settings.station.rotatorPollInterval' => 'Pollinginterval (ms)',
			'settings.station.rotatorPollIntervalDescription' => ({required Object fallback}) => 'Hoe vaak de rotor wordt gevraagd waar hij heen wijst. Laat leeg voor ${fallback} ms.',
			'settings.station.rotatorAxesRequired' => 'Kies in welke assen de rotor draait',
			'settings.station.rotatorRefused' => 'De controller weigerde een commando. Controleer of hij in GS-232-modus staat.',
			'settings.station.buddihexStuck' => 'De mast is gestopt met draaien voordat hij de laatst gestuurde richting bereikte. Controleer of er iets in de weg zit en draai hem daarna meer dan 5° van zijn huidige stand om dit op te heffen.',
			'settings.station.buddihexCompassMissing' => 'De controller van de rotor kan zijn kompas niet vinden. Controleer de bedrading van het kompas naar de controllerprint.',
			'settings.station.buddihexCompassNotReady' => 'Het kompas van de rotor is nog niet gereed. Zet de controller uit en weer aan als dit niet verdwijnt.',
			'settings.station.buddihexCompassCalibration' => 'Het kompas van de rotor heeft bij het opstarten van de controller de kalibratiecontrole niet doorstaan. Zet de controller uit en weer aan om het opnieuw te controleren.',
			'settings.station.buddihexFault' => 'De controller van de rotor meldt een fout met zijn kompas.',
			'settings.station.buddihexTroubleshooting' => 'De controller van de BuddiHex-rotor antwoordt via wifi, op UDP-poort 4210:\n\n- **Op zijn eigen wifinetwerk**, het netwerk dat hij aanmaakt totdat hij is ingesteld (met als naam ESP- en zes letters en cijfers), is zijn adres 192.168.4.1. Verbind dit apparaat eerst met dat netwerk.\n- **Op je eigen wifi**, zodra je dat op de webpagina van de controller hebt ingevoerd, gebruik je het adres dat je router hem gaf: in de apparatenlijst van de router heet de controller ESP- met dezelfde zes letters en cijfers.\n- **Kalibreer de richting na elke keer opstarten**: richt de antenne op het ware noorden en druk dan op Calibrate North op de webpagina van de controller. Hij vergeet de kalibratie zodra hij wordt uitgezet, en meldt tot die tijd de magnetische richting van het kompas.\n- **Op een Mac, iPhone of iPad** heeft Ham2K Power Logger toegang tot het lokale netwerk nodig (Instellingen → Privacy en beveiliging → Lokaal netwerk).',
			'settings.station.rotctldRefused' => ({required Object code}) => 'rotctld weigerde het commando (Hamlib-fout ${code}).',
			'settings.station.rotctldReadFailed' => ({required Object code}) => 'rotctld kon niet uitlezen waar de rotor heen wijst (Hamlib-fout ${code}).',
			'settings.station.rotctldPastLimits' => ({required Object code}) => 'rotctld weigerde die richting omdat die buiten de grenzen van de rotor ligt (Hamlib-fout ${code}). Controleer met welke grenzen rotctld is gestart.',
			'settings.station.rotctldTimedOut' => ({required Object code}) => 'rotctld kreeg geen antwoord van de rotor (Hamlib-fout ${code}). Controleer de verbinding van de rotor met de computer waarop rotctld draait.',
			'settings.station.rotctldUnreadable' => 'Er antwoordt iets op deze poort, maar niet zoals rotctld dat doet. Controleer host en poort.',
			'settings.station.rotctldTroubleshooting' => 'Dit verbindt met een **rotctld-daemon die je zelf draait**, niet direct met de rotor — de backend van Hamlib praat met de controller en ondersteunt de meeste controllers.\n\n- **De daemon moet al draaien**, bijv. `rotctld -m 601 -r /dev/ttyUSB0` voor een GS-232A. Zoek het modelnummer van je controller op met `rotctl -l`.\n- **Vanaf een andere machine**: laat poort 4533 door de firewall van die machine. rotctld luistert op elk adres, tenzij hij met `-T` is gestart.\n- **Poort** is 4533, tenzij je de daemon met `-t` hebt gestart.\n- **PstRotator** antwoordt ook, met **Gpredict** gekozen als tracker en Tracking aan.\n- Draaiopdrachten gaan alleen zo ver als de grenzen die rotctld afdwingt, en die meldt hij zelf — stel ze bij het starten in met `-C min_az=…,max_az=…`. De verschuivingen hier zijn voor een controller waarvan het nulpunt niet het ware noorden is.',
			'settings.station.connectionRouted' => ({required Object port, required Object antenna}) => '${port}: ${antenna}',
			'settings.station.connectionDevices' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} apparaat', other: '${count} apparaten', ), 
			'settings.station.gpsFix' => ({required Object grid, required Object satellites}) => '${grid} · ${satellites}',
			'settings.station.gpsSearching' => 'Zoeken naar satellieten',
			'settings.station.gpsSearchingWith' => ({required Object satellites}) => 'Zoeken · ${satellites}',
			'settings.station.gpsSatellites' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} satelliet', other: '${count} satellieten', ), 
			'settings.station.everywareUser' => 'Gebruiker',
			'settings.station.everywareUserDescription' => 'Alleen als de server om een login vraagt. Laat het anders leeg.',
			'settings.station.everywarePassword' => 'Wachtwoord',
			'settings.station.everywareNeedsLogin' => 'Deze server vraagt om een gebruiker en wachtwoord.',
			'settings.station.everywareLoginRefused' => 'De server weigerde deze gebruiker en dit wachtwoord.',
			'settings.station.everywareServerOffline' => 'Verbind eerst de bijbehorende Everyware-server.',
			'settings.station.everywareRotorUnreachable' => 'De server kan de controller van deze rotor niet bereiken.',
			'settings.station.everywareDeviceGone' => 'De server heeft dit apparaat niet meer.',
			'settings.station.everywareNoDirectionOpen' => 'Elke richting is geblokkeerd door een andere schakelaar.',
			'settings.station.everywarePositionLocked' => ({required Object position}) => '${position} is geblokkeerd door een andere schakelaar.',
			'settings.station.everywareDevicesHeader' => 'Apparaten',
			'settings.station.everywareDevicesDescription' => 'Elk ingeschakeld apparaat wordt een eigen stuk apparatuur, in deze lijst en in elk paneel. Uitschakelen verwijdert het weer.',
			'settings.station.everywareDevicesDisconnected' => 'Verbind om de rotors en schakelaars van deze server te zien.',
			'settings.station.everywareDevicesLastSeen' => 'Niet verbonden: dit is wat de server had bij de laatste verbinding.',
			'settings.station.everywareKindRotor' => 'Rotor',
			'settings.station.everywareKindSwitch' => 'Schakelaar',
			'settings.station.everywareKindMap' => 'Richtingschakelaar',
			'settings.station.everywareKindBand' => 'Bandschakelaar',
			'settings.station.everywareKindBank' => 'Aan/uit-schakelaarbank, nog niet ondersteund',
			'settings.station.everywareKindStack' => 'Stack, nog niet ondersteund',
			'settings.station.everywareFollowHeader' => 'Automatisch schakelen',
			'settings.station.everywareFollowRadio' => 'Volgt',
			'settings.station.everywareFollowRadioA' => 'Radio A',
			'settings.station.everywareFollowRadioB' => 'Radio B (SO2R)',
			'settings.station.everywareFollowBand' => 'Volg de band van de radio',
			'settings.station.everywareFollowBandDescription' => 'Kiest de positie die de frequentie van de hoofdradio dekt, telkens als die verandert. Anderen die het station delen, zien hem ook omschakelen.',
			'settings.station.everywareFollowBearing' => 'Richt op het station dat je werkt',
			'settings.station.everywareFollowBearingDescription' => 'Kiest de richting die het dichtst bij het station in het roepnaamveld ligt, telkens als dat verandert. Anderen die het station delen, zien hem ook omschakelen.',
			'settings.station.everywareTroubleshooting' => 'Dit verbindt met een **GH Everyware-server**, het programma dat de Green Heron-rotors en -schakelaars van een station via het netwerk deelt.\n\n- **Poort** is 17220, tenzij de server op een andere is ingesteld. Van buiten het netwerk van het station moet de router die poort doorsturen naar de computer van de server.\n- **Gebruiker en wachtwoord** alleen als de server gebruikersauthenticatie aan heeft staan. Laat ze anders allebei leeg.\n- **De server neemt een beperkt aantal clients aan**, vier tenzij anders ingesteld. Is hij vol, sluit dan een andere client en verbind opnieuw.\n- Vink na het verbinden onder **Apparaten** de rotors en schakelaars aan die je wilt. Elk wordt een eigen stuk apparatuur, in deze lijst en in elk paneel.\n- **Andere operators kunnen het station delen.** Draai je hier een rotor of schakel je een antenne om, dan verandert dat voor iedereen.',
			'settings.station.pstRotatorTroubleshooting' => 'PstRotator antwoordt pas als het daarvoor is ingesteld, en zegt anders helemaal niets:\n\n- **Zet UDP Control aan** in het Setup-menu van PstRotator.\n- **Zorg dat de poort overeenkomt**: Communication → UDP Control Port, 12000 tenzij gewijzigd. PstRotator antwoordt op de volgende poort (12001), die op dit apparaat vrij moet zijn.\n- **Verbind PstRotator met zijn controller.** Tot dan antwoordt het niets via UDP.\n- **Laat het door de firewall** op de pc waarop PstRotator draait, en op dit apparaat, dat naar de antwoorden luistert.\n- **Op een Mac, iPhone of iPad** heeft Ham2K Power Logger toegang tot het lokale netwerk nodig (Instellingen → Privacy en beveiliging → Lokaal netwerk).',
			'settings.station.rotatorCurrentStateHeader' => ({required Object position}) => 'Huidige status: ${position}',
			'settings.station.rotatorDisconnected' => 'niet verbonden',
			'settings.station.rotatorAzimuthReading' => ({required Object degrees}) => '${degrees}° azimut',
			'settings.station.rotatorAzimuthReadingShort' => ({required Object degrees}) => '${degrees}° az',
			'settings.station.rotatorElevationReading' => ({required Object degrees}) => '${degrees}° elevatie',
			'settings.station.rotatorElevationReadingShort' => ({required Object degrees}) => '${degrees}° el',
			'settings.station.rotatorNoReading' => 'Wachten tot de controller zijn positie meldt…',
			'settings.station.rotatorNotResponding' => 'reageert niet',
			'settings.station.rotatorHeldAtLimit' => ({required Object heading}) => 'Draait naar ${heading}, zover de grenzen van deze rotor het toelaten',
			'settings.station.rotatorTargetAzimuth' => 'Draai naar azimut',
			'settings.station.rotatorTargetAzimuthShort' => 'Draai naar az',
			'settings.station.rotatorTargetElevation' => 'Draai naar elevatie',
			'settings.station.rotatorTargetElevationShort' => 'Draai naar el',
			'settings.station.rotatorAzimuthInvalid' => 'Moet tussen 0 en 360 liggen',
			'settings.station.rotatorElevationInvalid' => 'Moet tussen 0 en 180 liggen',
			'settings.station.rotatorTurn' => 'Draaien',
			'settings.station.rotatorStop' => 'Stoppen',
			'settings.station.amplifierDisconnected' => 'Niet verbonden',
			'settings.station.amplifierOperate' => 'Operate',
			'settings.station.amplifierStandby' => 'Standby',
			'settings.station.amplifierAntenna' => ({required Object port}) => 'Ant ${port}',
			'settings.station.amplifierLevelLow' => 'Laag',
			'settings.station.amplifierLevelMid' => 'Midden',
			'settings.station.amplifierLevelHigh' => 'Hoog',
			'settings.station.amplifierOnAir' => ({required Object watts, required Object swr}) => '${watts} W, SWR ${swr}',
			'settings.station.amplifierTemperature' => ({required Object degrees}) => '${degrees}°',
			'settings.station.amplifierNoBand' => 'geen band',
			'settings.station.amplifierAlarmLine' => ({required Object alarm}) => 'Alarm: ${alarm}',
			'settings.station.amplifierModelLine' => ({required Object model, required Object reading}) => '${model}: ${reading}',
			'settings.station.amplifierOff' => 'Uit, of reageert niet',
			'settings.station.amplifierWaiting' => 'Wachten tot de eindtrap zich meldt…',
			'settings.station.amplifierHeldOn' => 'Deze computer houdt hem aan. Zolang dat duurt, kan zijn eigen aan/uit-schakelaar hem niet uitzetten: gebruik Uitzetten.',
			'settings.station.amplifierKeyOperate' => 'Operate',
			'settings.station.amplifierKeyStandby' => 'Standby',
			'settings.station.amplifierKeyTune' => 'Afstemmen',
			'settings.station.amplifierKeyAntenna' => 'Antenne',
			'settings.station.amplifierKeyInput' => 'Ingang',
			'settings.station.amplifierKeyLevel' => 'Vermogensniveau',
			'settings.station.amplifierKeyBandDown' => 'Band omlaag',
			'settings.station.amplifierKeyBandUp' => 'Band omhoog',
			'settings.station.amplifierPowerOn' => 'Aanzetten',
			'settings.station.amplifierPowerOff' => 'Uitzetten',
			'settings.station.amplifierPowerUnsupported' => 'Deze verbinding kan de eindtrap niet aanzetten. Daarvoor is de DTR-lijn van de eigen poort van de eindtrap nodig, op een computer.',
			'settings.station.amplifierPowerFailed' => 'De poort wilde zijn DTR-lijn niet wijzigen.',
			'settings.station.amplifierPowerDisconnected' => 'Niet verbonden, dus er is niets naar de eindtrap verzonden.',
			'settings.station.amplifierWarnings.amplifierAlarm' => 'Eindtrapalarm',
			'settings.station.amplifierWarnings.noAntenna' => 'Geen antenne gekozen',
			'settings.station.amplifierWarnings.antennaSwr' => 'Hoge antenne-SWR',
			'settings.station.amplifierWarnings.noBand' => 'Geen geldige band',
			'settings.station.amplifierWarnings.powerLimit' => 'Vermogenslimiet overschreden',
			'settings.station.amplifierWarnings.overheating' => 'Oververhitting',
			'settings.station.amplifierWarnings.tunerUnavailable' => 'Tuner niet beschikbaar',
			'settings.station.amplifierWarnings.tuningWithoutPower' => 'Afstemmen zonder vermogen',
			'settings.station.amplifierWarnings.tunerBypassed' => 'Tuner overbrugd',
			'settings.station.amplifierWarnings.heldByRemote' => 'Op afstand aan gehouden',
			'settings.station.amplifierWarnings.combinerOverheating' => 'Combiner oververhit',
			'settings.station.amplifierWarnings.combinerFault' => 'Combinerstoring',
			'settings.station.amplifierWarnings.generic' => 'Waarschuwing',
			'settings.station.amplifierAlarms.swr' => 'SWR boven de limiet',
			'settings.station.amplifierAlarms.protection' => 'Beveiliging aangesproken',
			'settings.station.amplifierAlarms.overdrive' => 'Ingang overstuurd',
			'settings.station.amplifierAlarms.overheating' => 'Oververhitting',
			'settings.station.amplifierAlarms.combinerFault' => 'Combinerstoring',
			'settings.station.amplifierAlarms.generic' => 'Aangesproken',
			'settings.station.configUnreadable' => 'De opgeslagen instellingen van deze radio konden niet worden gelezen. Open de instellingen en voer ze opnieuw in, of verwijder de radio en voeg hem opnieuw toe.',
			'settings.station.serialUnavailableHere' => 'Seriële poorten zijn niet beschikbaar op iPhone of iPad. Verbind deze radio via Bluetooth of het netwerk.',
			'settings.station.transportUnavailableHere' => 'De verbinding van deze radio is niet beschikbaar op dit apparaat.',
			'settings.station.autoConnectHeld' => 'Deze app reageerde niet meer toen hij de vorige keer met deze radio verbond, dus hij heeft deze keer niet vanzelf verbonden. Druk op Verbinden om het opnieuw te proberen.',
			'settings.offlineData.title' => 'Offline gegevens',
			'settings.offlineData.noFiles' => 'Geen gegevensbestanden',
			'settings.offlineData.noFilesDescription' => 'Schakel activiteits- of opzoekextensies in om hier hun offline gegevens te downloaden.',
			'settings.offlineData.refresh' => 'Verversen',
			'settings.offlineData.refreshing' => 'Verversen…',
			'settings.offlineData.updateAll' => 'Alles bijwerken',
			'settings.offlineData.updatingAll' => 'Alle gegevensbestanden bijwerken…',
			'settings.offlineData.neverDownloaded' => 'Nooit gedownload',
			'settings.offlineData.updatedJustNow' => 'Zojuist bijgewerkt',
			'settings.offlineData.updatedDaysAgo' => ({required Object days}) => '${days}d geleden bijgewerkt',
			'settings.offlineData.updatedDaysHoursAgo' => ({required Object days, required Object hours}) => '${days}d ${hours}u geleden bijgewerkt',
			'settings.offlineData.updatedHoursAgo' => ({required Object hours}) => '${hours}u geleden bijgewerkt',
			'settings.offlineData.updatedHoursMinutesAgo' => ({required Object hours, required Object minutes}) => '${hours}u ${minutes}m geleden bijgewerkt',
			'settings.offlineData.updatedMinutesAgo' => ({required Object minutes}) => '${minutes}m geleden bijgewerkt',
			'settings.offlineData.lastDownloadRefused' => ({required Object imported, required Object existing}) => 'De laatste download had maar ${imported} van ${existing} records en is niet gebruikt. Ververs om hem toch te accepteren.',
			'settings.offlineData.extensionsSection' => 'Extensies',
			'settings.profiles.notSet' => 'Niet ingesteld',
			'settings.profiles.personalInfo' => 'Persoonlijke gegevens',
			'settings.profiles.personalInfoNote' => 'Dit kan worden opgenomen in gegenereerde logboeken als het relevant is voor inzendingen',
			'settings.profiles.name' => 'Naam',
			'settings.profiles.email' => 'E-mail',
			'settings.profiles.club' => 'Club',
			'settings.profiles.arrlSection' => 'ARRL-sectie',
			'settings.profiles.racSection' => 'RAC-sectie',
			'settings.profiles.section' => 'Sectie',
			'settings.search.clear' => 'Wissen',
			'settings.search.hint' => 'Voorkeuren zoeken',
			'settings.developer.developerModeDescription' => 'Ontwikkelaarswaarschuwingen, debuglogs en hulpmiddelen inschakelen.',
			'settings.developer.experiments' => 'Experimenten',
			'settings.developer.showIdleMetrics' => 'Idle-statistieken tonen',
			'settings.developer.showIdleMetricsDescription' => 'Toon in de statusbalk hoe idle de extensie-engine de afgelopen seconde was. Tik erop voor de gemiddelden over 10 en 60 seconden.',
			'settings.developer.idleMetricsReadout' => ({required Object percent}) => '${percent}% idle',
			'settings.developer.idleMetricsAverages' => 'Gem. idle:',
			'settings.developer.idleMetricsWindow' => ({required Object seconds, required Object percent}) => '${seconds}s ${percent}%',
			'settings.developer.experimentsEnabled' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} ingeschakeld', other: '${count} ingeschakeld', ), 
			'settings.developer.patchTrack' => 'Code-push-kanaal',
			'settings.developer.patchTrackDescription' => 'Welk over-the-air code-push-kanaal dit apparaat volgt. Avontuurlijkere kanalen krijgen fixes eerder, maar minder getest. Code-pushes worden bij de volgende herstart toegepast.',
			'settings.developer.trackStable' => 'Stabiel',
			'settings.developer.trackUnstable' => 'Onstabiel',
			'settings.developer.trackBleeding' => 'Bleeding',
			'settings.developer.checkingTrack' => ({required Object track}) => '"${track}" controleren op een code-push…',
			'settings.developer.patchDownloaded' => 'Code-push gedownload — herstart de app om hem toe te passen.',
			'settings.developer.noNewPatch' => ({required Object track}) => 'Geen nieuwe code-push op "${track}".',
			'settings.developer.noPatchInstalled' => 'Geen code-push geïnstalleerd — de release-binary draait.',
			'settings.developer.runningPatch' => ({required Object patch}) => 'Code-push #${patch} draait.',
			'settings.developer.deepLinks' => 'Deep links',
			'settings.developer.registerUrlSchemes' => 'URL-schema\'s registreren',
			'settings.developer.registerUrlSchemesDescription' => 'com.ham2k://-links deze kopie van de app laten openen',
			'settings.developer.registerUrlSchemesDone' => 'Deze kopie opent nu com.ham2k://-links',
			'settings.developer.registerUrlSchemesFailed' => ({required Object error}) => 'Kon niet registreren: ${error}',
			'settings.developer.diagnostics' => 'Diagnose',
			'settings.developer.importExport' => 'Import / export',
			'settings.developer.systemInformation' => 'Systeeminformatie',
			'settings.developer.appVersion' => 'App-versie',
			'settings.developer.dataFolder' => 'Gegevensmap',
			'settings.developer.worktree' => 'Worktree',
			'settings.developer.launchedAt' => 'Gestart',
			'settings.developer.loading' => '(laden…)',
			'settings.developer.panelLoadFailed' => 'Kon dit instellingenpaneel niet laden.',
			'settings.developer.extDevServer' => 'Extensie-devserver',
			'settings.developer.extensionSettings' => 'Extensie-instellingen',
			'settings.developer.extDevServerDescription' => 'Laad extensies van een devserver op je netwerk en herlaad ze als je opslaat.',
			'settings.developer.extDevServerAddress' => 'Serveradres',
			'settings.developer.extDevServerHint' => '192.168.1.20:8787',
			'settings.developer.extDevServerConnect' => 'Verbinden',
			'settings.developer.extDevServerDisconnect' => 'Verbinding verbreken',
			'settings.developer.extDevServerConnecting' => 'Verbinden…',
			'settings.developer.extDevServerConnected' => ({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'Levert ${count} extensie: ${keys}', other: 'Levert ${count} extensies: ${keys}', ), 
			'settings.developer.extDevServerDisconnected' => 'Niet verbonden',
			'settings.developer.extDevServerLastReload' => ({required Object key, required Object time}) => 'Laatst herladen: ${key} om ${time}',
			'settings.developer.extDevServerBuildErrors' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} extensie bouwt niet', other: '${count} extensies bouwen niet', ), 
			'settings.developer.extDevServerRefused' => ({required Object reasons}) => 'Niet van de server geladen: ${reasons}',
			'settings.developer.extDevLink' => 'Dev-tools op deze computer',
			'settings.developer.extDevLinkListening' => ({required Object port}) => 'h2kext-dev, uitgevoerd in de map van een extensie, vraagt hier om die te laden (poort ${port}).',
			'settings.developer.extDevLinkStarting' => 'Klaarmaken om naar dev-tools te luisteren…',
			'settings.developer.extDevLinkUnavailable' => ({required Object ports}) => 'Dev-tools kunnen deze app niet bereiken: poorten ${ports} zijn allemaal bezet.',
			'settings.developer.extDevLinkPortTaken' => ({required Object port}) => 'Dev-tools kunnen deze app niet bereiken: poort ${port} is bezet.',
			'settings.developer.extDevLinkFailed' => ({required Object error}) => 'Dev-tools kunnen deze app niet bereiken: ${error}',
			'settings.developer.extDevLinkConnection' => ({required Object tool, required Object keys}) => '${tool}: ${keys}',
			'settings.developer.extDevLinkTitle' => ({required Object tool}) => 'Een extensie uitvoeren vanuit ${tool}?',
			'settings.developer.extDevLinkBody' => ({required Object tool, required Object keys, required Object dir}) => '${tool} vraagt om ${keys} te laden uit ${dir}, en die te herladen als je opslaat.',
			'settings.developer.extDevLinkWarning' => 'De extensie draait tot de app afsluit, met alles wat een geïnstalleerde extensie mag doen. Sta dit alleen toe als je het zelf hebt gestart.',
			'settings.developer.extDevLinkAllow' => 'Toestaan',
			'settings.developer.extDevLinkDeny' => 'Niet toestaan',
			'settings.developer.catalog' => 'Extensiecatalogus',
			'settings.developer.catalogSearchTracks' => 'Zoekkanalen catalogus',
			'settings.developer.catalogSearchStable' => 'Alleen stabiel',
			'settings.developer.catalogSearchUnstable' => 'Onstabiel of beter',
			'settings.developer.catalogSearchBleeding' => 'Bleeding of beter',
			'settings.about.notices' => 'Kennisgevingen & berichten',
			'settings.about.noticesDescription' => 'Aankondigingen en statusberichten',
			'settings.about.releaseNotes' => 'Release notes',
			'settings.about.copiedVersion' => 'Versiegegevens naar klembord gekopieerd',
			'settings.about.credits' => 'Credits',
			'settings.about.creditsDescription' => 'De mensen die deze app maken',
			'settings.credits.title' => 'Credits',
			'settings.credits.createdBy' => ({required Object callsign}) => 'Gecreëerd door ${callsign}',
			'settings.credits.openSource' => ({required Object app}) => '${app} is Open Source',
			'settings.credits.checkOutCode' => 'Bekijk de code en draag bij op GitHub!',
			'settings.credits.teamPoLo' => 'Team PoLo',
			'settings.credits.creator' => 'Maker & Hoofdontwikkelaar',
			'settings.credits.developer' => 'Ontwikkelaar',
			'settings.credits.leadSupport' => 'Hoofd ondersteuning & Documentatie',
			'settings.credits.moreContributors' => 'Meer bijdragers',
			'settings.credits.codeContributor' => ({required Object contributions}) => 'Code Bijdrager: ${contributions}',
			'settings.credits.documentation' => 'Documentatie',
			'settings.panels.settings' => 'Applicatievoorkeuren',
			'settings.panels.settingsDescription' => 'Laat de app werken zoals jij wilt',
			'settings.panels.commonSettings' => 'Algemene voorkeuren',
			'settings.panels.syncDescription' => 'Back-up en synchronisatie van je logboeken tussen apparaten',
			'settings.panels.accountsDescription' => 'Inloggegevens van diensten, offline gegevens en meer',
			'settings.panels.extensions' => 'Extensies & functies',
			'settings.panels.extensionsDescription' => 'Activiteiten, contesten, dashboardpanelen en meer functies',
			'settings.panels.profilesDescription' => 'Roepnaam van de operator en stationsprofiel',
			'settings.panels.stationProfiles' => 'Stationsprofielen',
			'settings.panels.developerSettings' => 'Ontwikkelaarsinstellingen',
			'settings.panels.developerSettingsDescription' => 'Hulpmiddelen voor debuggen en ontwikkeling',
			'settings.panels.about' => 'Over',
			'settings.panels.aboutDescription' => 'Versie, credits en juridische informatie',
			'settings.panels.unavailableTitle' => 'Sommige instellingen zijn niet beschikbaar',
			'settings.panels.unavailableText' => 'De extensieomgeving kon niet starten, dus instellingen van extensies ontbreken.',
			'settings.panels.station' => 'Stationsconfiguratie',
			'settings.panels.stationDescription' => 'CAT-besturing en meer opties',
			'settings.panels.peers' => 'Andere apparaten',
			'settings.panels.peersDescription' => 'Verbinden met andere apparaten in de buurt',
			'settings.showMoreSettings' => 'Toon meer instellingen',
			'settings.gridPrecision' => 'Gridprecisie',
			'settings.gridPrecisionOpts.six' => '6 tekens (FN31pr)',
			'settings.gridPrecisionOpts.eight' => '8 tekens (FN31pr55)',
			'settings.gridPrecisionDescription.six' => '6 tekens',
			'settings.gridPrecisionDescription.eight' => '8 tekens',
			'settings.systemLists.currentRadio' => 'Huidige radio',
			'settings.systemLists.radioForPosition' => ({required Object position}) => 'Radio voor positie ${position}',
			'settings.systemLists.currentRadioPhrase' => 'de geconfigureerde hoofdradio',
			'settings.systemLists.radioForPositionPhrase' => ({required Object position}) => 'de radio die voor positie ${position} is gekozen',
			'commands.enableSyncFirst' => 'Schakel eerst synchronisatie in bij Instellingen.',
			'commands.fullResyncStarted' => 'Volledige hersynchronisatie gestart — lokale gegevens zijn eerst geback-upt.',
			'commands.noDataFilesMatched' => ({required Object target}) => 'Geen gegevensbestanden gevonden voor "${target}".',
			'commands.reloadFailed' => ({required Object error}) => 'Herladen mislukt: ${error}',
			'commands.reloadingAll' => 'Alle gegevensbestanden herladen…',
			'commands.reloadingTarget' => ({required Object target}) => 'Gegevensbestanden van ${target} herladen…',
			'commands.updatingAllDataFiles' => 'Alle gegevensbestanden controleren op updates…',
			'commands.updatingDataFiles' => ({required Object names}) => '${names} controleren op updates…',
			'commands.updateDataFilesFailed' => ({required Object error}) => 'Bijwerken mislukt: ${error}',
			'commands.appUpdatesNotChecked' => 'Deze build controleert niet op updates',
			'commands.appUpToDate' => 'De app is up-to-date',
			'commands.appUpdateCheckFailed' => 'Kon niet controleren op app-updates',
			'commands.appUpdateNotOpened' => 'Er is een update beschikbaar, maar de pagina in de store ging niet open',
			'commands.noCatalogExtensions' => 'Geen extensies uit de catalogus geïnstalleerd',
			'commands.extensionCheckFailed' => 'Kon de extensiecatalogus niet bereiken',
			'commands.extensionCheckUnderWay' => 'De extensiecatalogus wordt al gecontroleerd — probeer het zo opnieuw',
			'commands.extensionsUpToDate' => 'Extensies zijn up-to-date',
			'commands.extensionsReplaced' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'Een geïnstalleerde extensie is vervangen — zie de kennisgeving', other: '${count} geïnstalleerde extensies zijn vervangen — zie de kennisgevingen', ), 
			'commands.extensionUpdatesFound' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} extensie-update gevonden', other: '${count} extensie-updates gevonden', ), 
			'commands.unknownExperiment' => ({required Object token}) => 'Onbekend experiment "${token}"',
			'commands.experimentEnabled' => ({required Object name}) => '${name} ingeschakeld',
			'commands.experimentDisabled' => ({required Object name}) => '${name} uitgeschakeld',
			'commands.sentryTestSent' => 'Testfoutrapport naar Sentry verzonden',
			'commands.idleMetricsEnabled' => 'Idle-statistieken ingeschakeld in de statusbalk',
			'commands.idleMetricsDisabled' => 'Idle-statistieken uitgeschakeld',
			'commands.sentryTestLocalOnly' => 'Sentry is uitgeschakeld in deze build — testfout alleen lokaal gelogd',
			'commands.noOperationOpen' => 'Dat commando vereist een geopende activatie',
			'commands.notInChasing' => 'Jagen logt buiten elke activatie, dus die opdracht heeft niets te wijzigen',
			'commands.operatorNotInChasing' => 'Jagen logt buiten elke activatie: stel de operator in bij Jagend station',
			'commands.unknownSegmentKind' => ({required Object kind}) => 'Weet niet hoe ik een \'${kind}\' moet markeren',
			'commands.goUnavailable' => ({required Object place}) => '${place} staat niet aan in deze app',
			'commands.goUnknown' => ({required Object to}) => 'Weet niet hoe ik naar \'${to}\' moet gaan',
			'commands.goBlocked' => 'Sluit eerst het geopende venster',
			'commands.operationAlreadyStarted' => 'Deze activatie heeft al een startmarkering',
			'commands.couldNotOpenLocation' => 'Pauze toegevoegd, maar kon het locatiescherm niet openen',
			'commands.noTestOperations' => 'Geen testactivaties om op te ruimen',
			'commands.purgeTestsUnavailable' => 'PURGETESTS moet een bevestigingsvenster tonen, en dat is hier niet beschikbaar',
			'commands.syncAllUnavailable' => 'SYNCALL moet een bevestigingsvenster tonen, en dat is hier niet beschikbaar',
			'commands.testOperationsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} testactivatie opgeruimd', other: '${count} testactivaties opgeruimd', ), 
			'commands.purgeTestsSomeFailed' => ({required Object purged, required Object total}) => '${purged} van ${total} testactivaties opgeruimd — de rest mislukte; probeer PURGETESTS opnieuw',
			'commands.testContactsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} test-QSO zonder activatie opgeruimd', other: '${count} test-QSO\'s zonder activatie opgeruimd', ), 
			'commands.purgeTestsContactsFailed' => 'De testactivaties zijn opgeruimd, maar de test-QSO\'s zonder activatie mislukten; probeer PURGETESTS opnieuw',
			'commands.purgeTestsNothingToDo' => 'Er is niets opgeruimd',
			'commands.receivedPurgesSomeFailed' => ({required Object removed, required Object total}) => '${removed} van ${total} testactivaties verwijderd — de rest mislukte; probeer Bekijken opnieuw',
			'commands.receivedPurgesFailed' => 'Kon die testactivaties niet verwijderen — probeer Bekijken opnieuw',
			'commands.receivedPurgesPending' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} testactivatie is op een ander apparaat verwijderd', other: '${count} testactivaties zijn op een ander apparaat verwijderd', ), 
			'commands.receivedPurgesReview' => 'Bekijken',
			'commands.settingOn' => 'Aan',
			_ => null,
		} ?? switch (path) {
			'commands.settingOff' => 'Uit',
			'commands.settingEmpty' => '(leeg)',
			'commands.settingSecretSet' => '(ingesteld)',
			'commands.settingSecretUnset' => '(niet ingesteld)',
			'commands.settingSelectedCount' => ({required Object count}) => '${count} geselecteerd',
			'commands.settingExpectsOnOff' => 'on of off',
			'commands.settingExpectsOneOf' => ({required Object choices}) => 'een van: ${choices}',
			'commands.settingExpectsNumber' => 'een getal',
			'commands.settingVanished' => ({required Object label}) => '“${label}” is niet meer beschikbaar',
			'commands.noCwKeyer' => 'Geen verbonden radio kan CW sleutelen',
			'commands.noKeyer' => 'Geen verbonden radio kan CW sleutelen of spraakgeheugens afspelen',
			'commands.keyerNeedsOperation' => 'Open een activatie om de CW-keyer te gebruiken',
			'commands.esmExperimentOff' => 'Enter verzendt berichten staat uit — zet het aan met EXP ESM',
			'commands.cwSending' => ({required Object text}) => 'CW verzenden: ${text}',
			'commands.cwMessageError' => ({required Object n, required Object error}) => 'CW-bericht F${n}: ${error}',
			'commands.cwMessageNotRendered' => ({required Object n}) => 'CW-bericht F${n} is niet verzonden: de extensies zijn nog niet klaar',
			'commands.voiceMessageError' => ({required Object n, required Object error}) => 'Spraakbericht M${n}: ${error}',
			'commands.voiceMessageNotRendered' => 'de extensies zijn nog niet klaar',
			'commands.so2rRadioCannotKey' => ({required Object radio}) => 'Niets verzonden: Radio ${radio} kan dat niet sleutelen',
			'commands.opStyleUnknown' => ({required Object opStyle}) => 'Geen werkwijze: ${opStyle}',
			'commands.opStyleTrackingOff' => 'Het bijhouden van Run/S&P staat uit — zet het aan in Instellingen › Loggen',
			'commands.opStyleNeedsOperation' => 'Open een activatie om Run of S&P in te stellen',
			'commands.so2rNoRadioB' => 'Niets verzonden: kies een Radio B in Stationsconfiguratie om vanuit deze set te sleutelen',
			'commands.swapExperimentOff' => 'SO2R staat uit — zet het aan met EXP SO2R',
			'commands.swapNeedsOperation' => 'Open een activatie om radio\'s te wisselen',
			'commands.swapNoRadioB' => 'Niets gewisseld: kies een Radio B in Stationsconfiguratie',
			'commands.swapEditing' => 'Niets gewisseld: rond eerst het bewerken van het QSO af',
			'commands.swapOnAir' => ({required Object radio}) => 'Niets gewisseld: Radio ${radio} is aan het zenden',
			'commands.swapKeyerBusy' => ({required Object radio}) => 'Niets gewisseld: Radio ${radio} heeft berichten die lopen of wachten',
			'commands.swapLocked' => 'Niets gewisseld: deze activatie kan nu geen wijzigingen aannemen',
			'commands.swapDone' => 'Radio A en B gewisseld',
			'commands.swapNotConnected' => ({required Object radio}) => 'Gewisseld, maar Radio ${radio} is niet verbonden en is niet verzet',
			'commands.swapNoneConnected' => 'Gewisseld, maar geen van beide radio\'s is verbonden, dus geen van beide is verzet',
			'commands.swapSplitDone' => 'A en B gewisseld',
			'commands.swapSplitOnAir' => 'Niets gewisseld: de radio is aan het zenden',
			'commands.swapNothing' => 'Niets te wisselen: split staat uit',
			'commands.settingNotStored' => ({required Object label}) => '“${label}” accepteerde die waarde niet',
			'commandDialog.hint' => 'Zoek roepnamen of typ een commando',
			'commandDialog.noResults' => ({required Object text}) => 'Niets gevonden voor “${text}”',
			'commandDialog.sectionCommands' => 'Commando\'s',
			'commandDialog.sectionGoTo' => 'Ga naar',
			'commandDialog.sectionOperations' => 'Activaties',
			'commandDialog.goHome' => 'Start',
			'commandDialog.goSettings' => 'Instellingen',
			'commandDialog.goNewOperation' => 'Nieuwe activatie',
			'commandDialog.sectionSuggestions' => 'Probeer',
			'commandDialog.lookingUp' => 'Roepnaam opzoeken…',
			'commandDialog.blockedByPane' => 'Kan geen commando\'s gebruiken zolang een paneel of venster open is',
			'sets.newFolder' => 'Nieuwe map',
			'sets.deleteFolder' => 'Map verwijderen',
			'sets.deleteFolderConfirm' => ({required Object name}) => 'De map ${name} verwijderen? Wat erin zit, gaat een niveau omhoog.',
			'sets.rename' => 'Naam wijzigen',
			'sets.duplicate' => 'Dupliceren',
			'sets.duplicateName' => ({required Object name}) => 'Kopie van ${name}',
			'sets.duplicateFailed' => ({required Object name, required Object error}) => 'Kon ${name} niet dupliceren: ${error}',
			'sets.moveTo' => 'Verplaatsen naar…',
			'sets.moveTitle' => ({required Object name}) => '${name} verplaatsen naar',
			'sets.topLevel' => 'Hoogste niveau',
			'sets.export' => 'Exporteren…',
			'sets.import' => 'Importeren…',
			'sets.delete' => 'Verwijderen…',
			'sets.deleteSet' => 'Set verwijderen',
			'sets.deleteConfirm' => ({required Object name}) => '${name} verwijderen? Dit kan niet ongedaan worden gemaakt.',
			'sets.deleteFailed' => ({required Object name, required Object error}) => 'Kon ${name} niet verwijderen: ${error}',
			'sets.inUse' => 'In gebruik',
			'sets.actions' => ({required Object name}) => 'Acties voor ${name}',
			'sets.empty' => 'Lege map',
			'sets.exported' => ({required Object location}) => 'Opgeslagen in ${location}',
			'sets.exportedNamed' => ({required Object names}) => '${names} opgeslagen',
			'sets.exportFailed' => ({required Object error}) => 'Kon niet exporteren: ${error}',
			'sets.importPickerFailed' => ({required Object error}) => 'Kon het bestand niet openen: ${error}',
			'sets.importFailed' => ({required Object filename, required Object error}) => 'Kon ${filename} niet importeren: ${error}',
			'sets.imported' => ({required Object name}) => '${name} geïmporteerd',
			'sets.importUnreadable' => ({required Object filename, required Object problem}) => '${filename} is geen set die deze app kan lezen: ${problem}',
			'sets.problemUnreadable' => 'het is geen setbestand',
			'sets.problemWrongKind' => 'het bevat een ander soort set',
			'sets.problemNewerVersion' => 'het is geschreven door een nieuwere versie van de app',
			'sets.problemMalformed' => 'delen ervan zijn beschadigd',
			'sets.extensionsFolder' => 'Extensies',
			'sets.offeredLocked' => ({required Object name, required Object extension, required Object manage}) => '${name} komt uit de extensie ${extension}.\nDupliceer het in ${manage} en gebruik de kopie om wijzigingen aan te brengen.',
			'sets.importedWithProblems' => ({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${name} geïmporteerd, met ${n} probleem', other: '${name} geïmporteerd, met ${n} problemen', ), 
			'sets.problems' => 'Problemen…',
			'sets.problemsTitle' => ({required Object name}) => 'Problemen in ${name}',
			'sets.problemCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${n} probleem', other: '${n} problemen', ), 
			'themes.label' => 'Kleurenthema',
			'themes.title' => 'Thema\'s',
			'themes.manage' => 'Thema\'s beheren…',
			'themes.builtIn' => 'Ham2K',
			'themes.starterName' => 'Mijn thema',
			'themes.fileLabel' => 'Ham2K-thema',
			'themes.fileStem' => 'Thema',
			'themes.missing' => 'Dit thema staat niet op dit apparaat',
			'themes.modeFixed.light' => 'Dit thema staat altijd in lichte modus',
			'themes.modeFixed.dark' => 'Dit thema staat altijd in donkere modus',
			'themes.replaceTitle' => 'Thema vervangen',
			'themes.replaceText' => ({required Object name}) => 'Je hebt ${name} al. Vervangen door dit bestand, of beide houden?',
			'themes.replace' => 'Vervangen',
			'themes.keepBoth' => 'Beide houden',
			'themes.allLayouts' => 'Kleurenthema voor alle indelingen',
			'themes.overrideOption' => 'Aanpassen…',
			'themes.overrideEdit' => 'Aanpassing bewerken…',
			'themes.overrideTitle' => ({required Object name}) => 'Thema-aanpassing voor ${name}',
			'themes.overrideColors' => 'Kleuren',
			'themes.overrideColorsHelp' => 'Stel kleuren in en pas ze aan zoals een themabestand dat doet, bovenop het thema en de modus die hierboven zijn gekozen.',
			'themes.overrideUnreadable' => 'Uit deze tekst kan geen aanpassing worden gelezen.',
			'keyboardShortcuts.title' => 'Sneltoetsen',
			'keyboardShortcuts.description' => 'Toetscombinaties aanpassen',
			'keyboardShortcuts.search' => 'Zoek commando\'s en toetsen',
			'keyboardShortcuts.sets.label' => 'Sneltoetsenset',
			'keyboardShortcuts.sets.title' => 'Sneltoetsensets',
			'keyboardShortcuts.sets.manage' => 'Sneltoetsensets beheren…',
			'keyboardShortcuts.sets.appDefaults' => 'App-standaard',
			'keyboardShortcuts.sets.carriedName' => 'Mijn sneltoetsen',
			'keyboardShortcuts.sets.appDefaultsLocked' => 'App-standaard bevat de eigen toetsen van de app. Dupliceer App-standaard in Sneltoetsensets beheren… en gebruik de kopie om ze te wijzigen.',
			'keyboardShortcuts.sets.fileLabel' => 'Ham2K-sneltoetsen',
			'keyboardShortcuts.sets.fileStem' => 'Sneltoetsen',
			'keyboardShortcuts.resetAll' => 'Alles resetten',
			'keyboardShortcuts.resetAllTitle' => 'Alle sneltoetsen resetten?',
			'keyboardShortcuts.resetAllBody' => 'Elk commando krijgt zijn standaardtoetsen terug, en de toetsen die aan getypte commando\'s zijn gekoppeld worden verwijderd.',
			'keyboardShortcuts.resetAllKeepsMidi' => 'Commando\'s behouden de MIDI-bedieningselementen die eraan gekoppeld zijn.',
			'keyboardShortcuts.reset' => 'Resetten',
			'keyboardShortcuts.noKey' => 'Geen toets',
			'keyboardShortcuts.changed' => 'Gewijzigd',
			'keyboardShortcuts.conflict' => ({required Object keys, required Object commands}) => '${keys} is ook gekoppeld aan ${commands}',
			'keyboardShortcuts.groupApp' => 'App',
			'keyboardShortcuts.groupKeying' => 'Sleutelen',
			'keyboardShortcuts.groupStation' => 'Station',
			'keyboardShortcuts.groupLogging' => 'Loggen',
			'keyboardShortcuts.groupCommands' => 'Commando\'s',
			'keyboardShortcuts.groupFixed' => 'Vaste toetsen',
			'keyboardShortcuts.contextApp' => 'Overal',
			'keyboardShortcuts.contextLogView' => 'Weergaven Activatie, Jagen en Logboeken',
			'keyboardShortcuts.contextOperation' => 'Activatieweergave, bij het sleutelen van een CAT-radio',
			'keyboardShortcuts.contextLogging' => 'In het logpaneel',
			'keyboardShortcuts.contextStation' => 'Weergaven Activatie en Jagen',
			'keyboardShortcuts.addCommand' => 'Commando toevoegen…',
			'keyboardShortcuts.unknownCommand' => ({required Object command}) => 'Onbekend commando: ${command}',
			'keyboardShortcuts.command.commandDialog' => 'Het commandovenster openen',
			'keyboardShortcuts.command.toggleTheme' => 'Wisselen tussen licht en donker',
			'keyboardShortcuts.command.toggleLanguage' => 'Wisselen tussen Engels en Spaans',
			'keyboardShortcuts.command.fontScaleUp' => 'Grotere tekst',
			'keyboardShortcuts.command.fontScaleDown' => 'Kleinere tekst',
			'keyboardShortcuts.command.fontScaleReset' => 'Normale tekstgrootte',
			'keyboardShortcuts.command.densityLooser' => 'Ruimere indeling',
			'keyboardShortcuts.command.densityDenser' => 'Compactere indeling',
			'keyboardShortcuts.command.densityAuto' => 'Automatische indelingsdichtheid',
			'keyboardShortcuts.command.find' => 'Zoeken in het logboek',
			'keyboardShortcuts.command.keyerMessage' => ({required Object n}) => 'Bericht ${n} verzenden',
			'keyboardShortcuts.command.keyboardMode' => 'Toetsenbordmodus aan of uit',
			'keyboardShortcuts.command.stopKeying' => 'Stoppen met zenden',
			'keyboardShortcuts.command.toggleStyle' => 'Wisselen tussen Run en S&P',
			'keyboardShortcuts.command.ptt' => 'Push-to-talk',
			'keyboardShortcuts.command.so2rStereo' => 'SO2R: naar beide radio\'s luisteren, of alleen naar de radio met focus',
			'keyboardShortcuts.command.wipe' => 'Het QSO dat je aan het loggen bent wissen',
			'keyboardShortcuts.command.nextSuggestion' => 'Volgende voorgestelde roepnaam',
			'keyboardShortcuts.command.previousSuggestion' => 'Vorige voorgestelde roepnaam',
			'keyboardShortcuts.command.vfoFineUp' => 'VFO één fijne stap omhoog',
			'keyboardShortcuts.command.vfoFineDown' => 'VFO één fijne stap omlaag',
			'keyboardShortcuts.command.vfoCoarseUp' => 'VFO één grove stap omhoog',
			'keyboardShortcuts.command.vfoCoarseDown' => 'VFO één grove stap omlaag',
			'keyboardShortcuts.command.spotsNext' => 'Volgende spot hoger in de band',
			'keyboardShortcuts.command.spotsPrevious' => 'Volgende spot lager in de band',
			'keyboardShortcuts.command.spotsNextMult' => 'Volgende nieuwe multiplier hoger in de band',
			'keyboardShortcuts.command.spotsPreviousMult' => 'Volgende nieuwe multiplier lager in de band',
			'keyboardShortcuts.fixed.callsign' => 'Roepnamen typen',
			'keyboardShortcuts.fixed.escape' => 'Stoppen met zenden, één stap terug, of sluiten',
			'keyboardShortcuts.fixed.enter' => 'Het QSO loggen',
			'keyboardShortcuts.fixed.space' => 'Volgend veld',
			'keyboardShortcuts.fixed.tab' => 'Volgend of vorig veld',
			'keyboardShortcuts.fixed.arrows' => 'Tussen velden, bedieningselementen en het logboek bewegen',
			'keyboardShortcuts.fixed.walk' => 'Door het logboek bladeren, of naar het begin of einde gaan',
			'keyboardShortcuts.fixed.undo' => 'Een wissen of verwijderen ongedaan maken',
			'keyboardShortcuts.editor.addShortcut' => 'Sneltoets toevoegen',
			'keyboardShortcuts.editor.listening' => 'Druk de toetsen voor de sneltoets in…',
			'keyboardShortcuts.editor.listeningHint' => 'Esc stopt het luisteren',
			'keyboardShortcuts.editor.addMidi' => 'MIDI-bedieningselement toevoegen',
			'keyboardShortcuts.editor.listeningMidi' => 'Druk op een knop van je MIDI-controller…',
			'keyboardShortcuts.editor.midiNoController' => 'Er is geen MIDI-controller verbonden. Voeg er een toe in Stationsconfiguratie.',
			'keyboardShortcuts.editor.midiMappedInController' => ({required Object controller}) => 'Dat bedieningselement is gekoppeld in de eigen instellingen van ${controller}, en die gaan voor op een sneltoets.',
			'keyboardShortcuts.editor.midiAlready' => 'Dat bedieningselement staat hier al.',
			'keyboardShortcuts.editor.midiMoves' => ({required Object command}) => 'Het bediende ${command}; opslaan verplaatst het naar hier.',
			'keyboardShortcuts.editor.midiCap' => ({required Object control}) => 'MIDI ${control}',
			'keyboardShortcuts.editor.add' => 'Toevoegen',
			'keyboardShortcuts.editor.refusedFixed' => ({required Object keys}) => '${keys} hoort bij de logvelden of een venster en kan niet worden gewijzigd.',
			'keyboardShortcuts.editor.refusedCallsign' => ({required Object keys}) => 'Met ${keys} worden roepnamen getypt. Houd er Cmd, Ctrl of Alt bij ingedrukt.',
			'keyboardShortcuts.editor.reserved' => ({required Object keys}) => 'Het systeem kan ${keys} onderscheppen voordat de app het ziet.',
			'keyboardShortcuts.editor.callField' => ({required Object keys}) => '${keys} wordt ook getypt in het roepnaamveld, voor de tijdcommando\'s en bandtags. Is het als sneltoets gekoppeld, dan wint de sneltoets daar.',
			'keyboardShortcuts.editor.already' => ({required Object keys}) => '${keys} is al een van de toetsen van dit commando.',
			'keyboardShortcuts.editor.takeIt' => ({required Object keys, required Object command}) => '${keys} overnemen van “${command}”',
			'keyboardShortcuts.editor.resetDefault' => 'Resetten naar standaard',
			'keyboardShortcuts.editor.remove' => 'Verwijderen',
			'keyboardShortcuts.editor.commandLabel' => 'Commando',
			'keyboardShortcuts.editor.commandHint' => 'Voer een geldig commando in, of meerdere commando\'s gescheiden door ";"',
			'keyboardShortcuts.editor.removeCommand' => 'Commando verwijderen',
			'keyboardShortcuts.editor.commandUnknown' => ({required Object text}) => 'Geen enkel commando heet “${text}”',
			'keyboardShortcuts.editor.noShortcuts' => 'Nog geen toets',
			'keyboardShortcuts.file.importTitle' => 'Sneltoetsen importeren',
			'keyboardShortcuts.file.writtenOn' => ({required Object platform}) => 'Geschreven op ${platform}.',
			'keyboardShortcuts.file.writtenOnUnknown' => 'Het bestand vermeldt niet op welk toetsenbord het is gemaakt.',
			'keyboardShortcuts.file.translate' => 'Wat moet elk van deze toetsen op dit toetsenbord worden?',
			'keyboardShortcuts.file.leaveOut' => 'Die sneltoetsen weglaten',
			'keyboardShortcuts.file.unknown' => ({required Object commands}) => 'Onbekend in deze versie, dus weggelaten: ${commands}',
			'keyboardShortcuts.file.unreadableChords' => ({required Object chords}) => 'Geen sneltoetsen, dus weggelaten: ${chords}',
			'keyboardShortcuts.file.refusedChords' => ({required Object chords}) => 'Toetsen die de app voor zichzelf reserveert, dus weggelaten: ${chords}',
			'keyboardShortcuts.file.conflicts' => ({required Object keys}) => 'Na de import aan meer dan één commando gekoppeld: ${keys}',
			'keyboardShortcuts.file.importAction' => 'Importeren',
			'keyboardShortcuts.modifier.cmd' => '⌘ Command',
			'keyboardShortcuts.modifier.ctrl' => 'Ctrl',
			'keyboardShortcuts.modifier.meta' => 'Windows / Super',
			'keyboardShortcuts.platform.macos' => 'macOS',
			'keyboardShortcuts.platform.ios' => 'iPadOS',
			'keyboardShortcuts.platform.windows' => 'Windows',
			'keyboardShortcuts.platform.linux' => 'Linux',
			'keyboardShortcuts.platform.android' => 'Android',
			'expiredBuild.title' => 'Deze build is verlopen',
			'expiredBuild.body' => 'Ga naar ham2k.com voor een nieuwere versie.',
			'expiredBuild.visit' => 'Naar ham2k.com',
			'expiredBuild.dismiss' => 'Toch doorgaan',
			'staleness.codePushFloorTitle' => 'Er wacht een belangrijke update',
			'staleness.codePushFloorBody' => 'Deze versie bevat een oplossing die je nog niet hebt.',
			'staleness.restartToApply' => 'Start de app opnieuw om de update toe te passen.',
			'staleness.quitAndReopen' => 'Sluit de app af en open hem opnieuw om de update toe te passen.',
			'staleness.reopenToApply' => 'Sluit de app en open hem opnieuw om de update toe te passen.',
			'staleness.ignoreForNow' => 'Voorlopig negeren',
			'spotting.noQsoYet' => 'Nog geen QSO gelogd om te spotten.',
			'spotting.setFrequencyFirst' => 'Stel eerst een frequentie in.',
			'spotting.nothingToSpot' => 'Niets te spotten — geen extensie biedt hier spotten aan.',
			'spotting.noSuchSource' => ({required Object source, required Object sources}) => 'Geen spotbron komt overeen met "${source}" — geïnstalleerd: ${sources}.',
			'spotting.sourceNotOffered' => ({required Object source, required Object sources}) => '"${source}" spot hier niet — beschikbaar: ${sources}.',
			'spotting.selfSpotTo' => ({required Object sources}) => 'Zelfspotten naar ${sources}?',
			'spotting.selfSpotToWithComment' => ({required Object sources, required Object comment}) => 'Zelfspotten naar ${sources} met "${comment}"?',
			'spotting.selfSpottingTo' => ({required Object sources}) => 'Zelfspotten naar ${sources}…',
			'spotting.selfSpottingToComment' => ({required Object sources, required Object comment}) => 'Zelfspotten naar ${sources}: ${comment}',
			'spotting.spotLastTo' => ({required Object sources}) => 'Laatst gelogde QSO spotten naar ${sources}?',
			'spotting.spotLastToWithComment' => ({required Object sources, required Object comment}) => 'Laatst gelogde QSO spotten naar ${sources} met "${comment}"?',
			'spotting.spottingLastTo' => ({required Object sources}) => 'Spotten van laatste QSO naar ${sources}…',
			'spotting.spottingLastToComment' => ({required Object sources, required Object comment}) => 'Spotten van laatste QSO naar ${sources}: ${comment}',
			'spotting.spotCallTo' => ({required Object call, required Object sources}) => '${call} spotten naar ${sources}?',
			'spotting.spotCallToWithComment' => ({required Object call, required Object sources, required Object comment}) => '${call} spotten naar ${sources} met "${comment}"?',
			'spotting.spottingCallTo' => ({required Object call, required Object sources}) => 'Spotten van ${call} naar ${sources}…',
			'spotting.spottingCallToComment' => ({required Object call, required Object sources, required Object comment}) => 'Spotten van ${call} naar ${sources}: ${comment}',
			'spotting.incompleteCall' => 'Kan een onvolledige roepnaam niet spotten — maak de roepnaam eerst af.',
			'spotting.notACall' => ({required Object call}) => 'Kan ${call} niet spotten — het is geen roepnaam.',
			'spotting.needsLiveTime' => 'Spots worden alleen bij de actuele tijd geplaatst.',
			'spotting.spotFailed' => ({required Object source, required Object message}) => '${source} mislukt: ${message}',
			'spotting.unknownError' => 'onbekende fout',
			'spotting.notSent' => 'Spot niet verzonden.',
			'spotting.allSkipped' => 'Spot niet verzonden: elke spotbron heeft hem overgeslagen.',
			'spotting.notRefreshedOffline' => 'Geen verbinding — spots zijn niet ververst',
			'spotting.noDestination' => 'Spot niet verzonden: geen bestemming neemt hem aan — zie Bestemmingen in de Spotting-instellingen.',
			'spotting.noAutoDestination' => 'Geen bestemming neemt automatisch opnieuw spotten aan — zie Bestemmingen in de Spotting-instellingen.',
			'dataFiles.downloading' => 'Downloaden…',
			'dataFiles.upToDate' => 'Al up-to-date',
			'dataFiles.downloadFailedTitle' => ({required Object name}) => 'Kon ${name} niet downloaden',
			'dataFiles.downloadFailedWebHint' => 'Dit kan een netwerkprobleem zijn, of de host van deze link ondersteunt geen directe downloads vanuit een webbrowser. Probeer de desktop- of mobiele app, of een andere hostinglocatie.',
			'dataFiles.downloadTimedOut' => 'De server deed er te lang over om te reageren. Probeer het later opnieuw.',
			'dataFiles.downloadServerError' => ({required Object host, required Object status}) => '${host} reageerde met een fout (HTTP ${status}). Probeer het later opnieuw.',
			'dataFiles.downloadNotAvailable' => ({required Object host, required Object status}) => '${host} kon dit bestand niet leveren (HTTP ${status}). Controleer of het adres nog klopt.',
			'dataFiles.downloadRefused' => ({required Object host}) => '${host} is geen adres waarvan deze extensie mag downloaden.',
			'dataFiles.downloadNotADatabase' => ({required Object host}) => '${host} antwoordde met iets anders dan het bestand — vaak de inlogpagina van een wifinetwerk. Probeer het opnieuw zodra je online bent.',
			'dataFiles.n1mmHistoryNoMatch' => ({required Object stem}) => 'N1MM heeft geen Call History-bestand voor ${stem}.',
			'dataFiles.n1mmHistoryUnavailable' => ({required Object stem}) => 'De Call History-download van N1MM voor ${stem} is mislukt. Probeer het later opnieuw.',
			'dataFiles.processingFailedTitle' => ({required Object name}) => 'Kon ${name} niet verwerken',
			'dataFiles.importTooSmall' => ({required Object imported, required Object existing}) => 'De download had maar ${imported} van de ${existing} records op dit apparaat, dus de weggelaten records zijn behouden. Ververs hem in Instellingen › Offline gegevens om hem toch te accepteren.',
			'dataFiles.importedRecords' => ({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} record geïmporteerd voor ${label}.', other: '${count} records geïmporteerd voor ${label}.', ), 
			'dataFiles.importedData' => ({required Object label}) => 'Gegevens geïmporteerd voor ${label}.',
			'dataFiles.cleanedUpTitle' => 'Extensiegegevens opgeruimd',
			'dataFiles.removedData' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'Gegevens van ${count} gegevensbestand verwijderd van extensies die niet meer geïnstalleerd zijn.', other: 'Gegevens van ${count} gegevensbestanden verwijderd van extensies die niet meer geïnstalleerd zijn.', ), 
			'dataFiles.recordsProgress' => ({required Object end, required Object total}) => '${end} / ${total} records',
			'dataFiles.recordsSoFar' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} record', other: '${count} records', ), 
			'dataFiles.definitionUnavailable' => 'De bron van het bestand leverde geen definitie — de extensie is mogelijk aan het herstarten of verkeerd geconfigureerd. Probeer het zo opnieuw.',
			'updates.updateAvailable' => 'Update beschikbaar',
			'updates.newVersionAvailable' => ({required Object version}) => 'Er is een nieuwe versie (${version}) beschikbaar.',
			'updates.getIt' => 'Ophalen',
			'updates.ok' => 'OK',
			'updates.updateReady' => 'Update klaar',
			'updates.restartToApply' => 'Er is een update gedownload. Herstart om hem toe te passen.',
			'updates.appliesNextLaunch' => 'Er is een update gedownload. Die wordt toegepast als je de app de volgende keer opent.',
			'updates.restartNow' => 'Nu herstarten',
			'updates.reloadToUpdate' => 'Er is een nieuwere versie van deze pagina beschikbaar. Herlaad om hem te krijgen.',
			'updates.reloadNow' => 'Nu herladen',
			'updates.checkForUpdates' => 'Controleer op updates',
			'updates.checkingForUpdates' => 'Controleren op updates…',
			'updates.upToDate' => 'Up-to-date',
			'updates.checkFailed' => 'Kon niet op updates controleren',
			'updates.automaticChecks' => 'Automatisch controleren',
			'updates.automaticChecksDescription' => 'Zoekt op de achtergrond naar nieuwe versies, vanaf de volgende keer dat je de app start',
			'extensionService.runtimeNotReady' => 'Extensieomgeving niet klaar.',
			'extensionService.testFailed' => ({required Object error}) => 'Test mislukt: ${error}',
			'extensionService.connectedAs' => ({required Object identity}) => 'Verbonden als ${identity}',
			'extensionService.invalidFieldConfiguration' => 'Ongeldige veldconfiguratie',
			'extensionService.invalidValue' => 'Ongeldige waarde',
			'extensionService.validationError' => ({required Object error}) => 'Validatiefout: ${error}',
			'extensionService.actionFailed' => ({required Object error}) => 'Actie mislukt: ${error}',
			'extensionService.commandFailed' => 'Het commando kon niet worden uitgevoerd',
			'extensionService.commandMayNotChangeSettings' => ({required Object name}) => '${name} kan geen instellingen wijzigen: daar heeft het bij de installatie niet om gevraagd',
			'extensionService.commandMayNotControlRadio' => ({required Object name}) => '${name} kan de radio niet besturen: daar heeft het bij de installatie niet om gevraagd',
			'extensionService.commandDeveloperOnly' => ({required Object name}) => '${name} kan dat niet uitvoeren: het is een van de eigen ontwikkelaarscommando\'s van de app',
			'extensionService.changedSetting' => ({required Object name, required Object setting, required Object value}) => '${name} heeft ${setting} ingesteld op ${value}',
			'extensionService.switchedLayout' => ({required Object name, required Object layout}) => '${name} is overgeschakeld naar de indeling ${layout}',
			'extensionService.addedLayout' => ({required Object name, required Object layout}) => '${name} heeft de indeling ${layout} toegevoegd',
			'extensionService.changedLayout' => ({required Object name, required Object layout}) => '${name} heeft de indeling ${layout} gewijzigd',
			'extensionService.removedLayout' => ({required Object name, required Object layout}) => '${name} heeft de indeling ${layout} verwijderd',
			'extensionService.changedTheme' => ({required Object name}) => '${name} heeft de kleuren gewijzigd',
			'extensionService.restoredTheme' => ({required Object name}) => '${name} heeft je kleuren teruggezet',
			'extensionService.settingChangeFailed' => ({required Object name}) => '${name} kon een instelling niet wijzigen',
			'extensionService.layoutChangeFailed' => ({required Object name}) => '${name} kon de indelingen niet wijzigen',
			'extensionService.themeChangeFailed' => ({required Object name}) => '${name} kon de kleuren niet wijzigen',
			'extensionService.commandDescribeBy' => ({required Object describe, required Object extension}) => '${describe} · ${extension}',
			'extensionService.reportUnavailable' => 'Meldingen kunnen nu niet worden verzonden',
			'extensionService.stashUnavailable' => 'Ham2K File Stash is nu niet bereikbaar',
			'extensionService.activitySearchSourcesFailed' => ({required Object names}) => 'Geen antwoord van ${names} op het zoeken naar activiteiten, dus er kunnen resultaten ontbreken.',
			'extensionService.activitySearchSomeSourcesFailed' => 'Sommige activiteitsextensies beantwoordden de zoekopdracht niet, dus er kunnen resultaten ontbreken.',
			'extensionService.timersSuspendedBudget' => ({required Object name}) => '${name} besteedde te veel tijd aan zijn timers. Ze zijn gestopt tot de extensies herstarten.',
			'extensionService.timersSuspendedFailures' => ({required Object name}) => 'De timers van ${name} bleven mislukken. Ze zijn gestopt tot de extensies herstarten.',
			'extensionService.timersSuspendedInterrupted' => ({required Object name}) => '${name} bleef hangen in een timer. De timers zijn gestopt tot de extensies herstarten.',
			'gpsFollower.noPermissionTitle' => 'Live GPS-locatie is gepauzeerd',
			'gpsFollower.noPermission' => 'De locatie van dit apparaat kan niet worden bepaald. Sta locatietoegang toe om de locatie van de activatie live te houden.',
			'operationLocationScreen.title' => 'Activatielocatie',
			'operationLocationScreen.selectedLocation' => 'Geselecteerde locatie',
			'operationLocationScreen.gridSquare' => 'Grid square',
			'operationLocationScreen.gridInvalid' => 'Vereist 4, 6, 8 of 10 tekens, zoals FN31pr',
			'operationLocationScreen.suggestedLocations' => 'Voorgestelde locaties',
			'operationLocationScreen.deviceGps' => 'GPS van apparaat',
			'operationLocationScreen.peerGps' => ({required Object device}) => 'GPS van ${device}',
			'operationLocationScreen.receiverGps' => ({required Object receiver}) => 'GPS van ${receiver}',
			'operationLocationScreen.liveGps' => 'Live GPS-locatie',
			'operationLocationScreen.liveGpsNow' => ({required Object grid}) => '${grid} nu — elke 5 minuten bijgewerkt',
			'operationLocationScreen.locating' => 'Locatie bepalen…',
			'operationLocationScreen.gpsUnavailable' => 'Locatie niet beschikbaar',
			'operationLocationScreen.permissionDenied' => 'Locatietoestemming geweigerd',
			'operationLocationScreen.permissionBlocked' => 'Locatietoestemming geblokkeerd',
			'operationLocationScreen.moreDetails' => 'Meer details',
			'operationLocationScreen.stateOrProvince' => 'Staat of provincie (optioneel)',
			'operationLocationScreen.controlsUnavailableTitle' => 'Bedieningselementen van activiteit niet beschikbaar',
			'operationLocationScreen.controlsUnavailableReason' => 'Deze referenties zijn nog bruikbaar; alleen hun activiteiten waren niet bereikbaar.',
			'operationLocationScreen.controlsUnavailableRetry' => 'Opnieuw proberen',
			'operationLocationScreen.county' => 'County (optioneel)',
			'versionLabel.version' => ({required Object version}) => 'Versie ${version}',
			'versionLabel.patch' => ({required Object patch}) => 'Patch ${patch}',
			'versionLabel.build' => ({required Object build}) => 'build ${build}',
			'notices.emptyHistory' => 'Nog geen kennisgevingen',
			'notices.webStorageInMemory' => 'Deze browser kon geen permanente opslag bieden — het logboek staat alleen in het geheugen en gaat VERLOREN als dit tabblad sluit. Gebruik een recente Chrome, Firefox, Safari of Edge.',
			'notices.webStorageUnreliable' => 'Deze browser gebruikt reserve-opslag die niet veilig is met meerdere tabbladen — houd één tabblad open, en laat synchronisatie aan.',
			'notices.logFromNewerBuildTitle' => 'Dit logboek vereist een nieuwere versie',
			'notices.logFromNewerBuild' => ({required Object storage, required Object understood, required Object location}) => 'Je logboek is geschreven door een nieuwere versie van deze app (opslagversie ${storage}; deze versie begrijpt ${understood}), dus het kan niet worden geopend en nieuwe QSO\'s worden niet opgeslagen. Installeer de nieuwere versie opnieuw — of, als je deze build bewust gebruikt, laat hem dan een andere gegevensmap gebruiken. Het logboek staat in ${location}',
			'notices.logFromNewerBuildNoLocation' => ({required Object storage, required Object understood}) => 'Je logboek is geschreven door een nieuwere versie van deze app (opslagversie ${storage}; deze versie begrijpt ${understood}), dus het kan niet worden geopend en nieuwe QSO\'s worden niet opgeslagen. Open dit logboek in plaats daarvan met die nieuwere versie.',
			'notices.uncleanQuit' => 'Deze app werd de vorige keer afgesloten voordat alles was opgeslagen, dus je meest recente wijzigingen kunnen ontbreken.',
			'notices.unfinishedImportTitle' => 'Een import is niet voltooid',
			'notices.unfinishedImport' => ({required Object filename, required Object total}) => 'Deze app werd afgesloten voordat het importeren van ${filename} klaar was, dus een deel van de ${total} QSO\'s kan ontbreken. Importeer het bestand opnieuw om de rest toe te voegen: QSO\'s die al in het logboek staan, worden herkend en niet dubbel toegevoegd.',
			'notices.quitDuringImportTitle' => 'Er loopt nog een import',
			'notices.quitDuringImport' => ({required Object filename, required Object written, required Object total}) => '${filename} wordt nog geïmporteerd (${written} van ${total} QSO\'s). Als je nu afsluit, stopt de import op dat punt.',
			'notices.quitDuringImportKeep' => 'Doorgaan met importeren',
			'notices.quitDuringImportQuit' => 'Toch afsluiten',
			'notices.preferencesRestoredTitle' => 'Instellingen hersteld uit een back-up',
			'notices.preferencesRestored' => 'Het instellingenbestand kon niet worden gelezen, dus de app heeft de laatste goede kopie ervan hersteld. Wat je in je vorige sessie hebt gewijzigd, moet je mogelijk opnieuw instellen. Het onleesbare bestand staat ernaast, met de naam shared_preferences.corrupt-….json.',
			'notices.preferencesResetTitle' => 'Instellingen teruggezet',
			'notices.preferencesReset' => 'Het instellingenbestand kon niet worden gelezen en er was geen back-up om op terug te vallen, dus de app is gestart met de standaardwaarden. Het onleesbare bestand staat in de gegevensmap van de app, met de naam shared_preferences.corrupt-….json.',
			'notices.autoConnectHeldTitle' => ({required Object name}) => '${name} is niet automatisch verbonden',
			'notices.autoConnectHeld' => ({required Object name}) => 'Deze app reageerde niet meer de vorige keer dat hij verbinding begon te maken met ${name}, dus deze keer is dat overgeslagen om het niet opnieuw te riskeren. Controleer of de radio aan staat en de kabel is aangesloten, en druk dan in Instellingen bij die radio op Verbinden.',
			'notices.keychainMoveTitle' => 'Sommige wachtwoorden konden niet worden verplaatst',
			'notices.keychainMove' => 'Ham2K Power Logger bewaart zijn wachtwoorden en inloggegevens nu onder zijn eigen naam in de sleutelhanger, maar een deel van de jouwe kon daar nog niet naartoe worden verplaatst. Tot je een keuze maakt, blijft de app ze gebruiken waar ze nu staan. Kies Opnieuw proberen om het nog eens te proberen — macOS vraagt mogelijk om het wachtwoord van je inlogsleutelhanger — of ga verder zonder en voer ze waar nodig opnieuw in.',
			'notices.keychainMoveRetry' => 'Opnieuw proberen',
			'notices.keychainMoveContinue' => 'Doorgaan zonder',
			'notices.syncAccountReplacedTitle' => 'Deze Mac synchroniseert met een nieuw account',
			'notices.so2rSplit' => ({required Object radio}) => 'Radio ${radio} werkt split onder SO2R.',
			'notices.so2rSplitEnd' => 'Split beëindigen',
			'notices.syncAccountReplaced' => ({required Object account, required Object previous}) => 'De app kon de synchronisatie-identiteit van deze Mac niet meenemen toen hij zijn wachtwoorden in de sleutelhanger verplaatste, dus de synchronisatieserver heeft hem op een nieuw account (#${account}) gezet en je logboek synchroniseert nu daar. Wil je in plaats daarvan met je vorige account (#${previous}) synchroniseren, koppel deze Mac er dan opnieuw aan in de synchronisatie-instellingen.',
			'syncAccount.anonymous' => ({required Object id}) => 'Anoniem account (#${id})',
			'syncAccount.pendingConfirmation' => ({required Object email}) => '${email} (bevestiging in afwachting)',
			'syncAccount.pendingConfirmationWithId' => ({required Object email, required Object id}) => '${email} (bevestiging in afwachting - #${id})',
			'deepLink.needsAnOperation' => 'Start eerst een activatie en verzend dat QSO dan opnieuw',
			'deepLink.waitingInOperation' => 'Dat QSO wacht in de activatie achter dit scherm',
			'deepLink.waitingInChasing' => 'Dat QSO wacht in Jagen, achter dit scherm',
			'deepLink.unknownActivities' => ({required Object refs}) => 'Dit apparaat heeft geen activiteit voor ${refs}, dus die referenties zijn weggelaten',
			'deepLink.activitiesUnavailable' => ({required Object refs}) => 'Kon je activiteiten niet bereiken, dus ${refs} is weggelaten — probeer die link opnieuw',
			'deepLink.askTitle' => ({required Object sender}) => 'Link van ${sender}',
			'deepLink.askTitleUnknown' => 'Link van een andere app',
			'deepLink.askTune' => ({required Object where}) => 'Radio afstemmen op ${where}?',
			'deepLink.askQso' => ({required Object calls}) => 'Een QSO invullen met ${calls}?',
			'deepLink.askQsoTuned' => ({required Object calls, required Object where}) => 'Een QSO invullen met ${calls} en de radio afstemmen op ${where}?',
			'deepLink.askOperation' => ({required Object refs}) => 'De activatie voor ${refs} openen, en er zo nodig een starten?',
			'deepLink.askJoin' => 'Vragen om deel te nemen aan de gedeelde activatie van deze link?',
			'deepLink.askRemember' => ({required Object sender}) => 'Niet meer vragen bij links van ${sender}',
			'deepLink.askRememberUnknown' => 'Niet meer vragen bij links van andere apps',
			'deepLink.allow' => 'Toestaan',
			'deepLink.deny' => 'Weigeren',
			'confirmDevice.title' => 'Apparaat bevestigen',
			'confirmDevice.codePrompt' => 'Voer de code in die wordt getoond op het apparaat dat aan dit account wil deelnemen.',
			'confirmDevice.code' => 'Code',
			'confirmDevice.lookUp' => 'Opzoeken',
			'confirmDevice.codeNotFound' => 'Geen verzoek gevonden bij die code. Codes verlopen na 10 minuten — vraag het andere apparaat om een nieuwe.',
			'confirmDevice.linkExpired' => 'Die link is verlopen. Laat het andere apparaat een nieuwe QR-code tonen.',
			'confirmDevice.areYouSure' => ({required Object device}) => '${device} aan dit account koppelen?',
			'confirmDevice.unnamedDevice' => 'een naamloos apparaat',
			'confirmDevice.grantWarning' => 'Het kan dan elke activatie en elk QSO in dit account lezen en wijzigen.',
			'confirmDevice.needsSyncTitle' => 'Dit apparaat synchroniseert nog niet',
			'confirmDevice.needsSyncText' => 'Zet synchronisatie met Ham2K Log Filer aan en koppel dit apparaat aan een account voordat het een ander apparaat kan toelaten.',
			'confirmDevice.malformedRequest' => 'De synchronisatieserver stuurde een verzoek dat deze app niet kon lezen. Vraag het andere apparaat het opnieuw te proberen.',
			'confirmDevice.linkIt' => 'Apparaat koppelen',
			'switchAccounts.noAccountDetails' => 'Nog geen accountgegevens',
			'switchAccounts.currentAccount' => 'Huidig account',
			'switchAccounts.otherAccounts' => 'Andere accounts',
			'switchAccounts.linkToAnother' => 'Koppelen aan een ander account',
			'switchAccounts.linkWithSibling' => 'Koppelen met andere Ham2K-app',
			'switchAccounts.linkWithPolo' => 'Koppelen met account in oudere versie',
			'switchAccounts.linkWithSiblingDescription' => 'Je hebt een andere Ham2K-app geïnstalleerd. Koppel met het account dat daar in gebruik is.',
			'switchAccounts.siblingPrompt' => ({required Object app}) => 'Keur het verzoek goed in ${app} en kom dan hier terug.',
			'switchAccounts.openSiblingAgain' => ({required Object app}) => '${app} opnieuw openen',
			'switchAccounts.siblingNoGrant' => 'Werkte het niet? Open het opnieuw, of ga terug en koppel op een andere manier.',
			'switchAccounts.siblingOpenFailed' => ({required Object app}) => 'Kon ${app} niet openen.',
			'switchAccounts.siblingLinkRenewed' => ({required Object app}) => 'De link was verlopen en er staat een nieuwe klaar — open ${app} opnieuw.',
			'switchAccounts.tryAgain' => 'Opnieuw proberen',
			'switchAccounts.linkWithQr' => 'Koppelen met een QR-code',
			'switchAccounts.linkWithQrDescription' => 'Scan hem vanaf een apparaat dat het account al gebruikt',
			'switchAccounts.linkWithEmail' => 'Koppelen met een e-mailadres',
			'switchAccounts.linkWithEmailDescription' => 'Bevestigen met een code of een e-maillink',
			'switchAccounts.enterEmailPrompt' => 'Voer het e-mailadres in van het account dat dit apparaat moet gebruiken.',
			'switchAccounts.emailAddress' => 'E-mailadres',
			'switchAccounts.linkAccount' => 'Account koppelen',
			'switchAccounts.copiedCode' => 'Code naar klembord gekopieerd',
			'switchAccounts.copyCode' => 'Kopieer code',
			'switchAccounts.codePrompt' => ({required Object email}) => 'Open de Ham2K-app op een apparaat dat al gekoppeld is met ${email} en voer deze code in om het verzoek goed te keuren:',
			'switchAccounts.waitingForConfirmation' => 'Wachten op bevestiging…',
			'switchAccounts.sendEmailInstead' => 'In plaats daarvan een bevestigingsmail verzenden',
			'switchAccounts.emailSent' => ({required Object email}) => 'Er is een e-mail verzonden naar ${email}. Open hem en bevestig het verzoek om dit apparaat te koppelen.',
			'switchAccounts.resendEmail' => 'E-mail opnieuw verzenden',
			'switchAccounts.qrPrompt' => 'Scan deze QR-code vanaf een apparaat dat al gekoppeld is aan het gewenste account — bijvoorbeeld met een Ham2K-app op je telefoon.',
			'switchAccounts.serverUnreachable' => 'Kon de synchronisatieserver niet bereiken. Probeer het later opnieuw.',
			'switchAccounts.emailRequired' => 'Voer een e-mailadres in om te koppelen.',
			'switchAccounts.noAccountForEmail' => ({required Object email}) => 'Geen account gevonden voor ${email}.',
			'switchAccounts.serverRejected' => ({required Object error}) => 'De synchronisatieserver weigerde het verzoek: ${error}',
			'switchAccounts.noLinkCode' => 'De synchronisatieserver gaf geen koppelcode terug. Probeer het later opnieuw.',
			'switchAccounts.noConfirmationCode' => 'De synchronisatieserver stuurde geen bevestigingscode. Probeer het later opnieuw.',
			'switchAccounts.switchNotAccepted' => 'Dat account accepteerde de overstap niet. Probeer het in plaats daarvan te koppelen met een e-mailadres.',
			'switchAccounts.requestFailed' => 'Er ging iets mis in de communicatie met de synchronisatieserver. Probeer het later opnieuw.',
			'switchAccounts.qsoCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} QSO', other: '${count} QSO\'s', ), 
			'switchAccounts.operationCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} activatie', other: '${count} activaties', ), 
			'qsonImport.title' => 'QSON-activatie importeren',
			'qsonImport.description' => 'Maak een nieuwe activatie van een QSON-bestand, zoals de Ontwikkelaarsmodus dat hier of in PoLo exporteert.',
			'qsonImport.importing' => ({required Object filename}) => 'Importeren van ${filename}…',
			'qsonImport.failed' => ({required Object filename, required Object error}) => 'Kon ${filename} niet importeren: ${error}',
			'qsonImport.pickerFailed' => ({required Object error}) => 'Kon geen bestand openen om te importeren: ${error}',
			'qsonImport.notUtf8' => ({required Object filename}) => '${filename} is geen UTF-8-tekst, dus geen QSON-bestand',
			'qsonImport.notJson' => ({required Object filename}) => '${filename} is geen JSON-bestand, dus geen QSON-bestand',
			'qsonImport.notOperation' => ({required Object filename}) => '${filename} bevat geen QSON-activatie',
			'qsonImport.busy' => 'Er loopt al een import. Wacht tot die klaar is voordat je een nieuwe start.',
			'adifImport.title' => 'Importeer QSO\'s uit ADIF',
			'adifImport.reading' => ({required Object filename}) => 'Lezen van ${filename}…',
			'adifImport.comparing' => ({required Object filename}) => 'Vergelijken van ${filename} met eerdere imports…',
			'adifImport.totalInFile' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} record', other: '${formatted} records', ), 
			'adifImport.totalInFileUnique' => ({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${total} records, ${unique} uniek QSO', other: '${total} records, ${unique} unieke QSO\'s', ), 
			'adifImport.alreadyLogged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} staat al in je logboek', other: '${formatted} staan al in je logboek', ), 
			'adifImport.importedBefore' => ({required Object date}) => 'Dit bestand is al geïmporteerd op ${date}',
			'adifImport.downloadCopy' => 'Downloaden',
			'adifImport.copyUnavailable' => ({required Object filename}) => 'De kopie van ${filename} kon niet worden gedownload.',
			'adifImport.noCopyKept' => ({required Object filename}) => 'Er is geen kopie van ${filename} bewaard.',
			'adifImport.copySaved' => ({required Object location}) => 'Opgeslagen in ${location}',
			'adifImport.copySavedNamed' => ({required Object names}) => '${names} opgeslagen',
			'adifImport.deletedSkipped' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} verwijderd uit je logboek, dus niet opnieuw geïmporteerd', other: '${formatted} verwijderd uit je logboek, dus niet opnieuw geïmporteerd', ), 
			'adifImport.stationCallTitle' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} QSO vermeldt niet met welke roepnaam het is gemaakt', other: '${formatted} QSO\'s vermelden niet met welke roepnaam ze zijn gemaakt', ), 
			'adifImport.stationCallLabel' => 'Importeren als',
			'adifImport.stationCallConfirm' => 'Doorgaan',
			'adifImport.willImport' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} wordt geïmporteerd', other: '${formatted} worden geïmporteerd', ), 
			'adifImport.newContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} nieuw QSO', other: '${formatted} nieuwe QSO\'s', ), 
			'adifImport.merging' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} wordt samengevoegd met een bestaand QSO', other: '${formatted} worden samengevoegd met bestaande QSO\'s', ), 
			'adifImport.showChanges' => 'Wijzigingen tonen',
			'adifImport.hideChanges' => 'Wijzigingen verbergen',
			'adifImport.replacedValue' => ({required Object field, required Object was, required Object now}) => '${field}: ${was} → ${now}',
			'adifImport.emptyValue' => '(leeg)',
			'adifImport.filledFields' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} leeg veld ingevuld', other: '${formatted} lege velden ingevuld', ), 
			'adifImport.moreContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'en nog ${count} QSO', other: 'en nog ${formatted} QSO\'s', ), 
			'adifImport.noReplacements' => 'Er wordt niets in je logboek vervangen',
			'adifImport.unusable' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} kan niet worden geïmporteerd (geen roepnaam)', other: '${formatted} kunnen niet worden geïmporteerd (geen roepnaam)', ), 
			'adifImport.flagged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} verdient een nadere blik', other: '${formatted} verdienen een nadere blik', ), 
			'adifImport.missingRefs' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'Referenties en bevestigingen konden niet worden gelezen voor ${count} QSO', other: 'Referenties en bevestigingen konden niet worden gelezen voor ${formatted} QSO\'s', ), 
			'adifImport.partialRefs' => ({required num count, required Object programs, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'Referenties of bevestigingen van ${programs} zijn mogelijk onvolledig voor ${count} QSO', other: 'Referenties of bevestigingen van ${programs} zijn mogelijk onvolledig voor ${formatted} QSO\'s', ), 
			'adifImport.stackingTypesUnknown' => 'Samengevoegde QSO\'s kunnen een referentie verliezen — de activiteiten konden niet zeggen welke typen stapelen. Annuleer en probeer opnieuw om dit te voorkomen.',
			'adifImport.nothingToImport' => 'Niets in dit bestand kan worden geïmporteerd',
			'adifImport.confirm' => 'Importeren',
			'adifImport.importing' => ({required Object filename}) => 'Importeren van ${filename}…',
			'adifImport.imported' => ({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} QSO geïmporteerd uit ${filename}', other: '${formatted} QSO\'s geïmporteerd uit ${filename}', ), 
			'adifImport.failed' => ({required Object filename, required Object error}) => 'Kon ${filename} niet importeren: ${error}',
			'adifImport.notAdif' => ({required Object filename}) => '${filename} lijkt geen ADIF-bestand',
			'adifImport.needsManage' => 'Alleen de eigenaar of een beheerder van deze gedeelde activatie kan er bestanden in importeren',
			'adifImport.needsAccountManage' => 'Alleen de eigenaar of een beheerder van dit account kan er bestanden in importeren',
			'adifImport.stationWarning' => ({required Object calls, required Object station}) => 'Waarschuwing: deze ADIF bevat QSO\'s van ${calls}, maar ze worden geïmporteerd als ${station} als je doorgaat.',
			'adifImport.stationCallJoin' => ' en ',
			'adifImport.noDate' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} heeft geen datum en kan niet worden geïmporteerd', other: '${formatted} hebben geen datum en kunnen niet worden geïmporteerd', ), 
			'adifImport.activationFound' => ({required Object refs}) => 'Dit bestand bevat een activatie van ${refs}.',
			'adifImport.addActivation' => 'Toevoegen aan deze activatie',
			'adifImport.recordFailed' => ({required Object filename}) => 'De registratie van het importeren van ${filename} kon niet worden opgeslagen, dus bij opnieuw importeren wordt niet gemeld dat het al eerder is geïmporteerd.',
			'adifImport.shortfall' => ({required Object written, required Object planned}) => 'Slechts ${written} van ${planned} konden worden toegepast — het logboek veranderde terwijl je besliste.',
			'adifImport.busy' => 'Er loopt al een import. Wacht tot die klaar is voordat je een nieuwe start.',
			'adifImport.tooMany' => ({required Object filename, required Object limit}) => '${filename} heeft meer dan ${limit} QSO\'s, het maximum dat een activatie in één keer kan importeren.',
			'adifImport.tooManyDeveloper' => ({required Object filename, required Object limit}) => '${filename} heeft meer dan ${limit} QSO\'s. Een ADIF in een activatie importeren is bedoeld om een paar QSO\'s toe te voegen, niet om een groot logboek binnen te halen — gebruik daarvoor de weergave Logboeken. In ontwikkelaarsmodus kun je het toch importeren, als je het zeker weet.',
			'adifImport.importAnyway' => 'Toch importeren',
			'offline.statusOffline' => 'Internet: OFFLINE',
			'offline.statusOnline' => 'Internet: verbonden',
			'offline.noRoute' => 'Helemaal geen netwerkverbinding.',
			'offline.unreachable' => 'Het netwerk werkt, maar geen enkele server reageert — vaak een teken van een inlogpagina die in een browser wacht.',
			'offline.reachable' => 'Alle diensten reageren zoals verwacht.',
			'offline.whatStops' => 'Opzoeken, spots en gegevensbestanden zijn gepauzeerd. Loggen en synchronisatie met apparaten in de buurt niet.',
			'offline.servicesTitle' => 'Diensten',
			'offline.noServices' => 'Nog geen dienst heeft zich gemeld.',
			'offline.lastSuccess' => ({required Object when}) => 'Reageerde ${when} geleden voor het laatst',
			'offline.neverSucceeded' => 'Heeft nog niet gereageerd',
			'offline.nextAttempt' => ({required Object when}) => 'Volgende poging over ${when}',
			'offline.nextAttemptNow' => 'Volgende poging is nu aan de beurt',
			'offline.retry' => 'Nu opnieuw proberen',
			'offline.retrying' => 'Proberen…',
			'offline.retryReached' => 'Weer online.',
			_ => null,
		} ?? switch (path) {
			'offline.retryUnreachable' => 'Nog steeds geen reactie.',
			'offline.retryNotAttempted' => 'Nu niets te verzenden.',
			'offline.retryThrottled' => 'Net geprobeerd — even geduld.',
			'offline.retryDisabled' => 'Synchronisatie staat uit, dus er is niets om mee te testen.',
			'offline.syncService' => 'Ham2K LoFi-synchronisatie',
			'offline.retryInFlight' => 'Al bezig — even geduld.',
			'exportSettings.defaultsDescription' => 'Basisinstellingen voor alle exports, met aparte sjablonen voor bestandsnaam en titel voor referentieactiviteiten en andere activiteiten. Elk exporttype kan eigen standaardwaarden of aangepaste instellingen hebben.',
			'exportSettings.referenceActivities' => 'Referentieactiviteiten',
			'exportSettings.otherActivities' => 'Andere activiteiten',
			'exportSettings.adifFields' => 'ADIF-velden',
			'exportSettings.loadFailed' => 'Exportinstellingen konden niet worden geladen.',
			'exportSettings.retry' => 'Opnieuw proberen',
			'exportSettings.compactFileNamesDescriptionOn' => 'Compacte bestandsnamen, zoals N0CALL@US-1234-20260715.adi.',
			'exportSettings.compactFileNamesDescriptionOff' => 'Beschrijvende bestandsnamen, zoals 2026-07-15 N0CALL at US-1234.adi.',
			'exportSettings.includePrivateDataDescriptionOn' => 'Namen, adressen, e-mails, notities en precieze locaties worden in ADIF-bestanden opgenomen.',
			'exportSettings.includePrivateDataDescriptionOff' => 'Namen, adressen, e-mails en notities worden weggelaten; locaties worden beperkt tot grids van zes tekens.',
			'exportSettings.includeLookupDataDescriptionOn' => 'Informatie van opzoekdiensten voor roepnamen wordt opgenomen.',
			'exportSettings.includeLookupDataDescriptionOff' => 'Informatie van opzoekdiensten voor roepnamen wordt weggelaten; handmatig ingevoerde waarden blijven behouden.',
			'exportSettings.customTemplatesDescriptionOn' => 'Je aangepaste sjablonen zijn actief en kunnen hieronder worden bewerkt.',
			'exportSettings.customTemplatesDescriptionOff' => 'Standaardsjablonen zijn actief. Je aangepaste sjablonen worden bewaard voor later.',
			'exportSettings.type' => 'Exporttype',
			'exportSettings.defaults' => 'Standaardwaarden',
			'exportSettings.includeLookupData' => 'Opzoekgegevens opnemen',
			'exportSettings.customTemplates' => 'Aangepaste sjablonen',
			'exportSettings.filenameTemplate' => 'Bestandsnaamsjabloon',
			'exportSettings.compactFilenameTemplate' => 'Sjabloon voor compacte bestandsnaam',
			'exportSettings.titleTemplate' => 'Titelsjabloon',
			'exportSettings.adifNotesTemplate' => 'ADIF-QSO-notities',
			'exportSettings.adifCommentTemplate' => 'ADIF-QSO-opmerkingen',
			'exportSettings.adifQslMessageTemplate' => 'ADIF-QSL-bericht',
			'exportSettings.shared' => 'Instellingen gelden voor elke extensie die dit exporttype gebruikt.',
			'templateEditor.previewLabel' => 'Voorbeeld:',
			'templateEditor.reset' => 'Resetten',
			'templateEditor.docs' => 'Sjabloondocumentatie',
			'templateEditor.preview' => 'Voorbeeldweergave',
			'templateEditor.reference' => 'Sjabloonreferentie',
			'templateEditor.attributes' => 'Beschikbare attributen',
			'templateEditor.filters' => 'Filters',
			'templateEditor.flowControl' => 'Programmaverloop',
			'templateEditor.unavailable' => 'Voorbeeld is niet beschikbaar tot de extensies klaar zijn.',
			'templateEditor.empty' => '(lege uitvoer)',
			'fileOpen.dropHint' => 'Sleep je bestand hierheen',
			'fileOpen.chooseTitle' => ({required Object filename}) => '${filename} openen',
			'fileOpen.cannotOpen' => ({required Object filename}) => 'Kan ${filename} niet openen',
			'fileOpen.cannotOpenDetail' => 'We herkennen de inhoud van dit bestand niet',
			'fileOpen.installExtension' => 'Installeer de extensie',
			'fileOpen.importKeyboardShortcuts' => 'Importeer als sneltoetsenset',
			'fileOpen.importCwMessages' => 'Importeer als CW-berichtenset',
			'fileOpen.importVoiceMessages' => 'Importeer als spraakberichtenset',
			'fileOpen.importTheme' => 'Importeer als thema',
			'fileOpen.importIntoLogs' => 'Importeer in Logboeken',
			'fileOpen.importInto' => ({required Object name}) => 'Importeer in ${name}',
			'fileOpen.importAsOperation' => 'Importeer als nieuwe activatie',
			'fileOpen.importLayoutInto' => ({required Object view}) => 'Importeer als indeling voor ${view}',
			'fileOpen.importChaseClaims' => 'Importeer in Jagen',
			'sharedOperations.joined' => 'Je neemt nu deel aan een gedeelde activatie',
			'sharedOperations.joinedFor' => ({required Object owner}) => 'Je neemt nu deel aan een gedeelde activatie van ${owner}',
			'sharedOperations.asked' => 'Je hebt gevraagd om deel te nemen. De eigenaar of een beheerder beslist',
			'sharedOperations.askedTo' => ({required Object title, required Object owner}) => 'Je hebt gevraagd om deel te nemen aan ${title}. ${owner} of een beheerder beslist',
			'sharedOperations.unknownCode' => 'Er is geen gedeelde activatie met die deelnamecode',
			'sharedOperations.removed' => 'Dit apparaat is uit die activatie verwijderd',
			'sharedOperations.rateLimited' => 'Te veel pogingen. Probeer het later opnieuw',
			'sharedOperations.rateLimitedFor' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'Te veel pogingen. Probeer het over ${count} minuut opnieuw', other: 'Te veel pogingen. Probeer het over ${count} minuten opnieuw', ), 
			'sharedOperations.ownOperation' => 'Dat is een van je eigen activaties',
			'sharedOperations.unexpected' => 'Kon niet deelnemen: het antwoord werd niet begrepen',
			'sharedOperations.noAccount' => 'Zet synchronisatie aan in Instellingen om deel te nemen aan een gedeelde activatie',
			'sharedOperations.failed' => ({required Object error}) => 'Kon niet deelnemen: ${error}',
			'sharedOperations.unavailable' => 'Kon de synchronisatieserver niet bereiken om deel te nemen',
			'sharedOperations.noNearby' => 'Geen apparaat in de buurt heeft die deelnamecode, en de synchronisatieserver is niet bereikbaar',
			'sharedOperations.request' => ({required Object call}) => '${call} vraagt om deel te nemen',
			'sharedOperations.requestTo' => ({required Object call, required Object title}) => '${call} vraagt om deel te nemen aan ${title}',
			'sharedOperations.requestOpen' => 'Openen',
			'sharedOperations.joinedTo' => ({required Object title}) => 'Je neemt nu deel aan ${title}',
			'sharedOperations.declinedFor' => ({required Object owner}) => 'Je verzoek om deel te nemen aan de gedeelde activatie van ${owner} is afgewezen',
			'sharedOperations.declined' => 'Je verzoek om deel te nemen aan een gedeelde activatie is afgewezen',
			'sharedOperations.recoverFrom' => ({required Object title, required Object device}) => '${title} herstellen vanaf ${device}?',
			'sharedOperations.recoverAnyFrom' => ({required Object device}) => 'Je gedeelde activatie herstellen vanaf ${device}?',
			'sharedOperations.recover' => 'Herstellen',
			'sharedOperations.recoverLater' => 'Niet nu',
			'sharedOperations.proposed.kept' => ({required Object title}) => 'Leden hebben ${title} bewaard terwijl je apparaten weg waren',
			'sharedOperations.proposed.keptAny' => 'Leden hebben een van je gedeelde activaties bewaard terwijl je apparaten weg waren',
			'sharedOperations.proposed.review' => 'Bekijken',
			'sharedOperations.proposed.title' => 'Wat leden hebben bewaard',
			'sharedOperations.proposed.body' => 'Terwijl je apparaten weg waren, hebben de apparaten van leden deze gedeelde activatie bewaard. Accepteer om die met alles wat zij bewaard hebben aan je logboeken toe te voegen.',
			'sharedOperations.proposed.station' => ({required Object call}) => 'Station: ${call}',
			'sharedOperations.proposed.qsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${count} QSO', other: '${count} QSO\'s', ), 
			'sharedOperations.proposed.members' => ({required Object calls}) => 'Bewaard door ${calls}',
			'sharedOperations.proposed.accept' => 'Accepteren',
			'sharedOperations.proposed.unreadable' => 'Kon niet lezen wat leden hebben bewaard. Probeer het later opnieuw',
			'sharedOperations.proposed.gone' => 'Voor deze activatie staat niets meer klaar',
			'sharedOperations.proposed.notTaken' => 'Kon deze activatie niet aan je logboeken toevoegen',
			'sharedOperations.proposed.noRecord' => 'Leden hebben QSO\'s bewaard, maar niet de activatie zelf. Probeer het opnieuw zodra zij hebben gesynchroniseerd',
			'sharedOperations.ended.offer' => ({required Object title}) => '${title} is beëindigd. Een kopie in je logboeken bewaren?',
			'sharedOperations.ended.offerAny' => 'Een gedeelde activatie is beëindigd. Een kopie in je logboeken bewaren?',
			'sharedOperations.ended.keep' => 'Kopie bewaren',
			'sharedOperations.ended.noThanks' => 'Nee, bedankt',
			'sharedOperations.ended.notKept' => ({required Object title}) => 'Kon geen kopie van ${title} bewaren. Opnieuw proberen?',
			'sharedOperations.ended.untitled' => 'een gedeelde activatie',
			'sharedOperations.ended.purgedEnded' => ({required Object title}) => '${title} van dit apparaat verwijderd: het delen is beëindigd',
			'sharedOperations.ended.purgedRemoved' => ({required Object title}) => '${title} van dit apparaat verwijderd: je bent eruit verwijderd',
			'sharedOperations.ended.purgedLeft' => ({required Object title}) => '${title} van dit apparaat verwijderd: je hebt die verlaten',
			'sharedOperations.noAnswer' => 'Het apparaat in de buurt met die deelnamecode reageerde niet. Probeer het opnieuw',
			'sharedOperations.refused.title' => 'Wijziging niet opgeslagen',
			'sharedOperations.refused.sharingEnded' => 'Deze gedeelde activatie is beëindigd. Je kunt die nog inzien, maar niet wijzigen',
			'sharedOperations.refused.notAdmitted' => 'Dit apparaat neemt nu niet deel aan deze gedeelde activatie en kan die dus niet wijzigen',
			'sharedOperations.refused.noMaker' => 'Synchronisatie moet aan staan en verbonden zijn met je account om in deze gedeelde activatie te loggen',
			'sharedOperations.refused.viewOnly' => 'Je kunt deze gedeelde activatie bekijken, maar er niet in loggen',
			'sharedOperations.refused.notOwnContact' => 'In deze gedeelde activatie kun je alleen de QSO\'s wijzigen die dit apparaat heeft gelogd',
			'sharedOperations.refused.needsManage' => 'Alleen de eigenaar of een beheerder van deze gedeelde activatie kan dat wijzigen',
			'sharedOperations.refused.needsOwner' => 'Alleen de eigenaar van deze gedeelde activatie kan dat wijzigen',
			'diagInfo.title' => 'Diagnostische informatie',
			'diagInfo.gathering' => 'Diagnostische informatie verzamelen…',
			'diagInfo.copy' => 'Kopiëren',
			'diagInfo.copied' => 'Diagnostische informatie gekopieerd naar het klembord',
			'diagInfo.send' => 'Verzend naar server',
			'diagInfo.sent' => 'Verzonden. Bedankt!',
			'diagInfo.notSent' => 'Deze build kan geen meldingen verzenden. Kopieer de tekst en stuur die zelf naar ons',
			'diagInfo.sendFailed' => 'Kon het niet verzenden. Kopieer de tekst en stuur die zelf naar ons',
			'diagInfo.offline' => 'Je bent offline. Kopieer de tekst en stuur die zelf naar ons',
			'diagInfo.copyFailed' => 'Kon niet kopiëren. Selecteer de tekst en kopieer die zelf',
			'wrapped.title' => ({required Object year}) => '${year} Wrapped',
			'wrapped.close' => 'Wrapped sluiten',
			'wrapped.previous' => 'Vorige dia',
			'wrapped.next' => 'Volgende dia',
			'wrapped.shareMessage' => ({required Object year}) => 'Mijn ${year} in de ether, met Ham2K Power Logger #Ham2KWrapped',
			'wrapped.fileName' => ({required Object year, required Object slide}) => 'wrapped-${year}-${slide}',
			'wrapped.shareFailed' => 'Kon de dia niet delen. Probeer het opnieuw.',
			'wrapped.saveFailed' => ({required Object error}) => 'Kon de dia niet opslaan: ${error}',
			'wrapped.copyFailed' => 'Het klembord nam de afbeelding niet aan. Probeer het opnieuw.',
			'wrapped.footer.whose' => ({required Object call}) => '${call}\'s',
			'wrapped.intro.kicker' => 'Jouw',
			'wrapped.intro.onTheAir' => 'in de ether',
			'wrapped.intro.counting' => ({required Object percent}) => 'Afstemmen… ${percent}%',
			'wrapped.intro.error' => 'Je logboek kon niet worden gelezen',
			'wrapped.intro.notEnough' => ({required Object count, required Object year}) => 'Wrapped heeft ${count} QSO\'s in ${year} nodig',
			'wrapped.intro.swipe' => 'Veeg omhoog om je jaar uit te pakken!',
			'wrapped.intro.swipeDesktop' => 'Scroll omlaag om je jaar uit te pakken!',
			'wrapped.totals.kicker' => 'Dit jaar logde je',
			'wrapped.totals.qsos' => 'QSO\'s',
			'wrapped.totals.operations' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'in ${fmtCount} activatie', other: 'in ${fmtCount} activaties', ), 
			'wrapped.totals.days' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'op ${fmtCount} dag', other: 'op ${fmtCount} verschillende dagen', ), 
			'wrapped.totals.hours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'in totaal een uur in de ether', other: 'in totaal ${fmtCount} uur in de ether', ), 
			'wrapped.totals.minutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'in totaal een minuut in de ether', other: 'in totaal ${fmtCount} minuten in de ether', ), 
			'wrapped.totals.everyMinutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${fmtCount} minuut', other: '${fmtCount} minuten', ), 
			'wrapped.totals.everyHours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${fmtCount} uur', other: '${fmtCount} uur', ), 
			'wrapped.totals.every' => ({required Object every}) => 'Dat is één QSO per ${every},',
			'wrapped.totals.allYear' => 'het hele jaar door.',
			'wrapped.bandsModes.kicker' => 'Je vaste stek op de schaal was',
			'wrapped.bandsModes.busiest' => ({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${freq} · ${fmtCount} QSO', other: '${freq} · ${fmtCount} QSO\'s', ), 
			'wrapped.bandsModes.cwLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${fmtCount} CW-QSO maakt je', other: '${fmtCount} CW-QSO\'s maken je', ), 
			'wrapped.bandsModes.phoneLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${fmtCount} fonie-QSO maakt je', other: '${fmtCount} fonie-QSO\'s maken je', ), 
			'wrapped.bandsModes.dataLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${fmtCount} digitaal QSO maakt je', other: '${fmtCount} digitale QSO\'s maken je', ), 
			'wrapped.bandsModes.cwPersona' => 'een CW-kenner',
			'wrapped.bandsModes.phonePersona' => 'een stem in de ether',
			'wrapped.bandsModes.dataPersona' => 'een digitale fluisteraar',
			'wrapped.activations.kicker' => 'Je trok erop uit en activeerde',
			'wrapped.activations.countLine' => ({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'in ${fmtCount} volledige ${program}-activatie', other: 'in ${fmtCount} volledige ${program}-activaties', ), 
			'wrapped.activations.favorite' => 'Je favoriete plek',
			'wrapped.activations.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${fmtCount} activatie', other: '${fmtCount} activaties', ), 
			'wrapped.hunting.kicker' => 'Vanaf de andere kant jaagde je op',
			'wrapped.hunting.countLine' => ({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'in ${fmtCount} ${program}-QSO', other: 'in ${fmtCount} ${program}-QSO\'s', ), 
			'wrapped.hunting.favorite' => 'Waar je steeds naar terugkwam',
			'wrapped.hunting.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${fmtCount} QSO', other: '${fmtCount} QSO\'s', ), 
			'wrapped.programRefs' => ({required Object program, required Object unit}) => '${program}-${unit}',
			'wrapped.programs.pota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'park', other: 'parken', ), 
			'wrapped.programs.sota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'top', other: 'toppen', ), 
			'wrapped.programs.wwff' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'natuurgebied', other: 'natuurgebieden', ), 
			'wrapped.programs.gma' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'top', other: 'toppen', ), 
			'wrapped.programs.wwbota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'bunker', other: 'bunkers', ), 
			'wrapped.programs.blha' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'vuurtoren', other: 'vuurtorens', ), 
			'wrapped.programs.ela' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'vuurtoren', other: 'vuurtorens', ), 
			'wrapped.programs.bca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'kasteel', other: 'kastelen', ), 
			'wrapped.programs.eca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'kasteel', other: 'kastelen', ), 
			'wrapped.programs.wca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'kasteel', other: 'kastelen', ), 
			'wrapped.programs.llota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'meer', other: 'meren', ), 
			'wrapped.programs.siota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'silo', other: 'silo\'s', ), 
			'wrapped.programs.tota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'toren', other: 'torens', ), 
			'wrapped.programs.mota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'molen', other: 'molens', ), 
			'wrapped.programs.zlota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'plaats', other: 'plaatsen', ), 
			'wrapped.programs.pga' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'gmina', other: 'gmina\'s', ), 
			'wrapped.programs.generic' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'referentie', other: 'referenties', ), 
			'wrapped.people.kicker' => 'Je werkte',
			'wrapped.people.stations' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'verschillend station', other: 'verschillende stations', ), 
			'wrapped.people.once' => ({required Object fmtCount}) => '${fmtCount} daarvan maar één keer',
			'wrapped.people.bestie' => 'Je beste maatje in de ether',
			'wrapped.people.together' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${fmtCount} QSO samen', other: '${fmtCount} QSO\'s samen', ), 
			'wrapped.people.regulars' => 'Ook vaste klanten in je logboek',
			'wrapped.people.qsos' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: '${fmtCount} QSO', other: '${fmtCount} QSO\'s', ), 
			'wrapped.dxcc.kicker' => 'Je signalen bereikten',
			'wrapped.dxcc.entities' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'DXCC-entiteit', other: 'DXCC-entiteiten', ), 
			'wrapped.dxcc.continents' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'op ${fmtCount} continent', other: 'op ${fmtCount} continenten', ), 
			'wrapped.dxcc.newToLog' => ({required Object fmtCount}) => '${fmtCount} nieuw in je logboek',
			'wrapped.dxcc.andMore' => ({required Object fmtCount}) => 'en nog ${fmtCount}',
			'wrapped.dxcc.mostWorked' => 'Meest gewerkt',
			'wrapped.map.kicker' => 'Waar je QSO\'s landden',
			'wrapped.map.gridSquares' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'grid', other: 'grids', ), 
			'wrapped.map.fields' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'in ${fmtCount} Maidenhead-veld', other: 'in ${fmtCount} Maidenhead-velden', ), 
			'wrapped.map.ours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'en je werkte vanuit ${fmtCount} grid', other: 'en je werkte vanuit ${fmtCount} grids', ), 
			'wrapped.distance.kicker' => 'Je signalen reisden',
			'wrapped.distance.km' => 'kilometer',
			'wrapped.distance.miles' => 'mijl',
			'wrapped.distance.moon' => ({required Object fmtCount}) => 'Dat is ${fmtCount} keer naar de maan',
			'wrapped.distance.laps' => ({required Object fmtCount}) => 'Dat is ${fmtCount} keer rond de aarde',
			'wrapped.distance.partLap' => ({required Object percent}) => 'Dat is ${percent}% van een rondje om de aarde',
			'wrapped.distance.longest' => 'Je langste QSO reikte tot',
			'wrapped.time.kicker' => 'Je uren achter de radio zeggen',
			'wrapped.time.nightOwl' => 'Nachtuil',
			'wrapped.time.nightOwlLine' => 'De banden zijn beter in het donker',
			'wrapped.time.earlyBird' => 'Ochtendpatrouille',
			'wrapped.time.earlyBirdLine' => 'In de ether vóór het ontbijt',
			'wrapped.time.lunchBreak' => 'Lunchpauze-operator',
			'wrapped.time.lunchBreakLine' => 'Boterham in de ene hand, microfoon in de andere',
			'wrapped.time.weekendWarrior' => 'Weekendstrijder',
			'wrapped.time.weekendWarriorLine' => 'Zaterdag en zondag zijn voor de radio',
			'wrapped.time.anytime' => 'Dag-en-nachtoperator',
			'wrapped.time.anytimeLine' => 'Elk uur is een goed uur voor radio',
			'wrapped.time.bestHour' => ({required num count, required Object fmtCount, required Object date, required Object time}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'Beste uur: ${fmtCount} QSO, ${date} om ${time}', other: 'Beste uur: ${fmtCount} QSO\'s, ${date} om ${time}', ), 
			'wrapped.time.busiestDay' => ({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('nl'))(count, one: 'Drukste dag: ${date}, ${fmtCount} QSO', other: 'Drukste dag: ${date}, ${fmtCount} QSO\'s', ), 
			'wrapped.endings.kicker' => 'Je werkte roepnamen eindigend op',
			'wrapped.endings.kickerAll' => 'Roepnamen eindigend op elke letter,',
			'wrapped.endings.aToZ' => 'A tot Z',
			'wrapped.endings.ofLetters' => ({required Object total}) => 'van ${total} letters',
			'wrapped.endings.all' => 'Stuk voor stuk.',
			'wrapped.endings.missing' => ({required Object letters}) => 'Nog niet gewerkt: ${letters}',
			'wrapped.endings.missingCount' => ({required Object fmtCount}) => 'Nog ${fmtCount} letters te vinden',
			'wrapped.endings.nextYear' => 'Iets om volgend jaar op te jagen',
			'wrapped.support.weWantTo' => 'We willen je',
			'wrapped.support.thankYou' => 'Bedanken',
			'wrapped.support.trusting' => 'dat je Ham2K al die QSO\'s toevertrouwt!',
			'wrapped.support.isSupporter' => ({required Object year}) => 'en bedankt dat je in ${year} sponsor bent!',
			'wrapped.support.moreHelp' => 'Maar we kunnen altijd meer hulp gebruiken om dit project draaiende te houden.',
			'wrapped.support.isSubscriber' => 'en bedankt dat je abonnee bent!',
			'wrapped.support.badgeToo' => ({required Object year}) => 'Wil je ook de badge van ${year}?',
			'wrapped.support.lastChance' => ({required Object year}) => 'Dit is je laatste kans op de badge van ${year}',
			'wrapped.support.openSource' => 'Deze app is gratis en open source.',
			'wrapped.support.relyOnYou' => 'We zijn afhankelijk van de steun van gebruikers zoals jij om dit project draaiende te houden!',
			'wrapped.support.sharingHelps' => 'Vandaag niet? Je Wrapped delen helpt ook.',
			'wrapped.support.become' => ({required Object year}) => 'Word sponsor voor ${year}',
			'wrapped.support.contributeMore' => 'Meer bijdragen',
			'wrapped.notice.title' => 'Tijd om terug te blikken',
			'wrapped.notice.text' => ({required Object year}) => 'op je ${year}',
			'wrapped.notice.go' => 'Daar gaan we!',
			'wrapped.settingsRow.title' => ({required Object year}) => '${year} Wrapped',
			'wrapped.settingsRow.description' => 'Je jaar in de amateurradio!',
			_ => null,
		};
	}
}
