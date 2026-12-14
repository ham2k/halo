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
class TranslationsDe extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsDe({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.de,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <de>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsDe _root = this; // ignore: unused_field

	@override 
	TranslationsDe $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsDe(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$de common = _Translations$common$de._(_root);
	@override late final _Translations$onboarding$de onboarding = _Translations$onboarding$de._(_root);
	@override late final _Translations$startScreen$de startScreen = _Translations$startScreen$de._(_root);
	@override late final _Translations$testerOverlay$de testerOverlay = _Translations$testerOverlay$de._(_root);
	@override late final _Translations$extensionsPanel$de extensionsPanel = _Translations$extensionsPanel$de._(_root);
	@override late final _Translations$home$de home = _Translations$home$de._(_root);
	@override late final _Translations$chase$de chase = _Translations$chase$de._(_root);
	@override late final _Translations$dialogs$de dialogs = _Translations$dialogs$de._(_root);
	@override late final _Translations$operation$de operation = _Translations$operation$de._(_root);
	@override late final _Translations$map$de map = _Translations$map$de._(_root);
	@override late final _Translations$mapsView$de mapsView = _Translations$mapsView$de._(_root);
	@override late final _Translations$activitiesView$de activitiesView = _Translations$activitiesView$de._(_root);
	@override late final _Translations$loggingControls$de loggingControls = _Translations$loggingControls$de._(_root);
	@override late final _Translations$formChrome$de formChrome = _Translations$formChrome$de._(_root);
	@override late final _Translations$qsoEditForm$de qsoEditForm = _Translations$qsoEditForm$de._(_root);
	@override late final _Translations$qsoList$de qsoList = _Translations$qsoList$de._(_root);
	@override late final _Translations$loggingPanel$de loggingPanel = _Translations$loggingPanel$de._(_root);
	@override late final _Translations$fyi$de fyi = _Translations$fyi$de._(_root);
	@override late final _Translations$callInfo$de callInfo = _Translations$callInfo$de._(_root);
	@override late final _Translations$settings$de settings = _Translations$settings$de._(_root);
	@override late final _Translations$commands$de commands = _Translations$commands$de._(_root);
	@override late final _Translations$commandDialog$de commandDialog = _Translations$commandDialog$de._(_root);
	@override late final _Translations$sets$de sets = _Translations$sets$de._(_root);
	@override late final _Translations$themes$de themes = _Translations$themes$de._(_root);
	@override late final _Translations$keyboardShortcuts$de keyboardShortcuts = _Translations$keyboardShortcuts$de._(_root);
	@override late final _Translations$expiredBuild$de expiredBuild = _Translations$expiredBuild$de._(_root);
	@override late final _Translations$staleness$de staleness = _Translations$staleness$de._(_root);
	@override late final _Translations$spotting$de spotting = _Translations$spotting$de._(_root);
	@override late final _Translations$dataFiles$de dataFiles = _Translations$dataFiles$de._(_root);
	@override late final _Translations$updates$de updates = _Translations$updates$de._(_root);
	@override late final _Translations$extensionService$de extensionService = _Translations$extensionService$de._(_root);
	@override late final _Translations$gpsFollower$de gpsFollower = _Translations$gpsFollower$de._(_root);
	@override late final _Translations$operationLocationScreen$de operationLocationScreen = _Translations$operationLocationScreen$de._(_root);
	@override late final _Translations$versionLabel$de versionLabel = _Translations$versionLabel$de._(_root);
	@override late final _Translations$notices$de notices = _Translations$notices$de._(_root);
	@override late final _Translations$syncAccount$de syncAccount = _Translations$syncAccount$de._(_root);
	@override late final _Translations$deepLink$de deepLink = _Translations$deepLink$de._(_root);
	@override late final _Translations$confirmDevice$de confirmDevice = _Translations$confirmDevice$de._(_root);
	@override late final _Translations$switchAccounts$de switchAccounts = _Translations$switchAccounts$de._(_root);
	@override late final _Translations$qsonImport$de qsonImport = _Translations$qsonImport$de._(_root);
	@override late final _Translations$adifImport$de adifImport = _Translations$adifImport$de._(_root);
	@override late final _Translations$offline$de offline = _Translations$offline$de._(_root);
	@override late final _Translations$exportSettings$de exportSettings = _Translations$exportSettings$de._(_root);
	@override late final _Translations$templateEditor$de templateEditor = _Translations$templateEditor$de._(_root);
	@override late final _Translations$fileOpen$de fileOpen = _Translations$fileOpen$de._(_root);
	@override late final _Translations$sharedOperations$de sharedOperations = _Translations$sharedOperations$de._(_root);
	@override late final _Translations$diagInfo$de diagInfo = _Translations$diagInfo$de._(_root);
	@override late final _Translations$wrapped$de wrapped = _Translations$wrapped$de._(_root);
}

// Path: common
class _Translations$common$de extends Translations$common$en {
	_Translations$common$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get save => 'Speichern';
	@override String get ok => 'OK';
	@override String get cancel => 'Abbrechen';
	@override String get delete => 'Löschen';
	@override String get create => 'Erstellen';
	@override String get error => 'Fehler';
	@override String get close => 'Schließen';
	@override String get done => 'Fertig';
	@override String get revert => 'Rückgängig machen';
	@override String get callsign => 'Rufzeichen';
	@override String get clear => 'Löschen';
	@override String get dismiss => 'Ausblenden';
	@override String get copyDetails => 'Details kopieren';
	@override String get expand => 'Ausklappen';
	@override String get collapse => 'Einklappen';
	@override late final _Translations$common$list$de list = _Translations$common$list$de._(_root);
}

// Path: onboarding
class _Translations$onboarding$de extends Translations$onboarding$en {
	_Translations$onboarding$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get welcomeHeading => 'Willkommen bei Ham2K Power Logger!';
	@override String get welcomeBody => 'Wir haben ein paar Fragen, damit die App besser zu dir passt.';
	@override String get skip => 'Überspringen';
	@override String get kContinue => 'Weiter';
	@override String get back => 'Zurück';
	@override String get next => 'Weiter';
	@override String get done => 'Fertig';
	@override String get callsignTitle => 'Wie lautet dein Rufzeichen?';
	@override String get callsignBody => 'Diese App ist nur mit einer Amateurfunklizenz wirklich nützlich';
	@override String get callsignLabel => 'Operator-Rufzeichen';
	@override String get alreadyHaveAccount => 'Du hast schon ein Konto?';
	@override String get foundSiblingTitle => 'Bestehendes Konto verknüpfen?';
	@override String foundSiblingBody({required Object app}) => 'Wir haben ${app} auf diesem Gerät gefunden. Verknüpfe diese App mit demselben Konto, dann werden dein Rufzeichen und deine Logs übernommen.';
	@override String get foundPoloBody => 'Wir haben eine ältere Version von Ham2K Portable Logger auf diesem Gerät gefunden. Verknüpfe diese App mit demselben Konto, dann werden dein Rufzeichen und deine Logs übernommen.';
	@override String get foundSiblingsBody => 'Wir haben andere Ham2K-Apps auf diesem Gerät gefunden. Verknüpfe diese App mit einem ihrer Konten, dann werden dein Rufzeichen und deine Logs übernommen.';
	@override String linkWithApp({required Object app}) => 'Mit ${app} verknüpfen';
	@override String get linkWithPolo => 'Mit Konto der älteren Version verknüpfen';
	@override String get setUpFresh => 'Neu einrichten';
	@override String get activitiesTitle => 'Lieblingsaktivitäten';
	@override String get activitiesBody => 'Interessierst du dich für eines dieser beliebten Aktivierungsprogramme?';
	@override String get activitiesFooter => '(Weitere Optionen findest du in den Einstellungen)';
	@override String get activityPota => 'Parks On The Air';
	@override String get activitySota => 'Summits On The Air';
	@override String get activityWwff => 'World Wide Flora & Fauna';
	@override String get syncTitle => 'Cloud-Sync';
	@override String get syncBody => 'Ham2K Log Filer sichert deine Logs in der Cloud und synchronisiert sie auf allen Geräten, auf denen du Ham2K-Apps verwendest.';
	@override String get syncPricing => 'Es ist kostenlos! Mit einem bezahlten Abonnement geht es aber schneller.';
	@override String get syncLabel => 'Cloud-Sync aktivieren';
	@override String get syncOffWarning => 'WARNUNG: Damit steigt das Risiko, Betriebsdaten zu verlieren, zum Beispiel wenn dein Gerät abstürzt oder verloren geht.';
	@override String get notNow => 'Nicht jetzt';
	@override String get consentTitle => 'Daten & Datenschutz';
	@override String get consentUsageBody => 'Um die App zu verbessern, würden wir gerne Leistungs-, Absturz- und Nutzungsdaten erfassen.';
	@override String get consentUsageLabel => 'App-Nutzungsdaten teilen';
	@override String get consentOperationBody => 'Bei einigen Funktionen können deine Betriebsdaten mit anderen Nutzern geteilt werden. Du kannst das jederzeit ausschalten.';
	@override String get consentOperationLabel => 'Betriebsdaten teilen';
	@override String get finishingSetupTitle => 'Schließe Einrichtung ab…';
	@override String get finishingSetup => 'Lade Referenzdaten herunter…';
}

// Path: startScreen
class _Translations$startScreen$de extends Translations$startScreen$en {
	_Translations$startScreen$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get credits => 'von KI2D und Freunden';
}

// Path: testerOverlay
class _Translations$testerOverlay$de extends Translations$testerOverlay$en {
	_Translations$testerOverlay$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get tape => 'ACHTUNG: BAUSTELLE';
	@override String get warningTitle => 'Diese App ist noch in Arbeit';
	@override String get warningBody => 'Die meisten Funktionen haben unebene Oberflächen und überall lauern Stolperfallen. Bitte prüfe regelmäßig auf Updates.';
	@override String whatsNew({required Object build}) => 'Neu in Build ${build}';
	@override String get thanks => 'Danke, dass du dein Log riskierst, um uns zu helfen, diese App besser zu machen!';
}

// Path: extensionsPanel
class _Translations$extensionsPanel$de extends Translations$extensionsPanel$en {
	_Translations$extensionsPanel$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get categoryActivity => 'Aktivitäten';
	@override String get categoryAward => 'Diplome';
	@override String get categoryContest => 'Wettbewerbe';
	@override String get categoryLookup => 'Rufzeichenabfragen';
	@override String get categorySpots => 'Spot-Quellen';
	@override String get categoryDashboard => 'Dashboard-Panels';
	@override String get categoryIntegration => 'Integrationen';
	@override String get categoryOther => 'Andere Erweiterungen';
	@override String get searchHint => 'Erweiterungen durchsuchen';
	@override String get applying => 'Änderungen an Erweiterungen werden aktiviert, dies kann einen Moment dauern…';
	@override String get noMatches => 'Keine Erweiterung passt zu deiner Suche';
	@override String get installFromFile => 'Aus Datei installieren…';
	@override String installVersion({required Object version}) => 'Version ${version}';
	@override String screenshotLabel({required Object n, required Object count}) => 'Screenshot ${n} von ${count}';
	@override String get aboutSection => 'Über diese Erweiterung';
	@override String moreScreenshots({required Object count}) => '+${count}';
	@override String get previousScreenshot => 'Vorheriger Screenshot';
	@override String get nextScreenshot => 'Nächster Screenshot';
	@override String get screenshotUnavailable => 'Screenshot nicht verfügbar';
	@override String get canReach => 'Diese Erweiterung hat Zugriff auf';
	@override String canHoldConnection({required Object host}) => '${host}, über eine Live-Verbindung';
	@override String get canHoldLocalConnection => 'Geräte in deinem lokalen Netzwerk, über eine Live-Verbindung';
	@override String canHearProgram({required Object program}) => '${program} in deinem lokalen Netzwerk, um zu lauschen, was das Programm sendet';
	@override String canSendProgram({required Object program}) => '${program} in deinem lokalen Netzwerk, um dem Programm Nachrichten zu senden';
	@override String canHearAndSendProgram({required Object program}) => '${program} in deinem lokalen Netzwerk, um zu lauschen, was das Programm sendet, und ihm Nachrichten zu senden';
	@override String get canUseLocation => 'Deinen Standort';
	@override String get canReadRadio => 'Dein Funkgerät, deine Antennenumschalter und Rotoren, um ihre Einstellungen auszulesen';
	@override String get canControlRadio => 'Dein Funkgerät, deine Antennenumschalter und Rotoren, um sie zu steuern und zu senden – Abstimmung, Leistung, CW, Sprachspeicher, PTT, Antennen und Richtungen';
	@override String get canCommandRadioRaw => 'Dein Funkgerät, um ihm beliebige Befehle in seinem eigenen Protokoll zu schicken – auch solche, mit denen es sendet oder die seine Einstellungen ändern';
	@override String get canReadCluster => 'Den DX-Cluster, unter deinem Rufzeichen angemeldet, um mitzulesen, was er sendet';
	@override String get canSpotCluster => 'Den DX-Cluster, unter deinem Rufzeichen angemeldet, um in deinem Namen Spots zu melden';
	@override String get canCommandCluster => 'Den DX-Cluster, unter deinem Rufzeichen angemeldet, um ihm in deinem Namen beliebige Befehle zu schicken';
	@override String get canSetUserAgent => 'Sich bei Servern unter eigenem Namen ausweisen';
	@override String get canChangeSettings => 'Deine Einstellungen, um jede davon zu ändern, über ihre Befehle oder von sich aus; über ihre Befehle auch Entwicklermodus und Experimente';
	@override String get canControlLayouts => 'Deine Layouts, um zwischen ihnen zu wechseln, ein Panel in den Vordergrund zu holen und eigene Layouts hinzuzufügen';
	@override String get canControlTheme => 'Die Farben der App, um deine in einer Ansicht, einem Layout oder einem Panel zu überschreiben, solange die Erweiterung läuft';
	@override String get canDownloadAnyUrl => 'Datendateien von beliebigen Webadressen, etwa von einer, die du ihr angibst';
	@override String get canChangeDraft => 'Den Kontakt, den du gerade loggst, um während deiner Eingabe jedes seiner Felder zu ändern, auch das Rufzeichen';
	@override String get canCapture => 'Deine erfassten QSOs, um Kontakte hinzuzufügen, die andere Programme loggen und die in den Betrieb kommen, der sie empfängt, und um sie zu ändern oder zu löschen, wie es diese Programme tun';
	@override String get noCapabilities => 'Sie benötigt nichts außerhalb der App.';
	@override String get sandboxNote => 'Erweiterungen laufen in einer Sandbox: kein Zugriff auf deine Dateien und kein Netzwerk außer dem hier Aufgeführten.';
	@override String get installAction => 'Installieren';
	@override String get updateAction => 'Aktualisieren';
	@override String get installFailed => 'Diese Erweiterung konnte nicht installiert werden';
	@override String get uninstallAction => 'Entfernen';
	@override String uninstallTitle({required Object name}) => '${name} entfernen?';
	@override String get uninstallBody => 'Diese Erweiterung und ihre Einstellungen werden entfernt. Deine Logs bleiben unverändert.';
	@override String installedMessage({required Object name}) => '${name} installiert';
	@override String get installDownloading => 'Lade herunter…';
	@override String get installWaiting => 'Warte auf Installation…';
	@override String get installInstalling => 'Installiere…';
	@override String get installAwaitingApproval => 'Warte auf deine Zustimmung…';
	@override String installAlreadyRunning({required Object name}) => '${name} wird bereits installiert.';
	@override String updatedTo({required Object version}) => 'Auf ${version} aktualisiert';
	@override String installIncomplete({required Object name}) => 'Die Installation von ${name} wurde nicht abgeschlossen. Sie muss eventuell wiederholt werden.';
	@override String uninstallFailed({required Object name}) => '${name} konnte nicht entfernt werden';
	@override String installedFrom({required Object source}) => 'Heruntergeladen von ${source}';
	@override String secretsTitle({required Object name}) => 'Gespeicherte Anmeldeinformationen für ${name}';
	@override String secretsQuestion({required Object name, required Object source, required Object installedSource}) => 'Du installierst ${name} von ${source}, aber deine vorhandene Version stammt von ${installedSource}. Möchtest du ihr Zugriff auf die Logins und Passwörter geben, die du für diese Version gespeichert hast?';
	@override String get secretsAllow => 'Erlauben';
	@override String get secretsRemove => 'Entfernen';
	@override String get sourceHam2k => 'dem Ham2K-Katalog';
	@override String get sourceFile => 'einer Datei';
	@override String secretsNotRemoved({required Object name}) => 'Die gespeicherten Anmeldeinformationen für ${name} konnten nicht vollständig entfernt werden, daher wurde die Erweiterung nicht installiert. Deine vorhandene Version ist unverändert.';
	@override String secretsNotCarried({required Object name}) => 'Die gespeicherten Anmeldeinformationen konnten nicht vollständig zu ${name} kopiert werden, daher wurde die Erweiterung nicht installiert. Die Erweiterung, die sie ersetzt, ist unverändert.';
	@override String installSourceUnknown({required Object name}) => 'Es ließ sich nicht feststellen, woher die installierte Erweiterung ${name} stammt, daher wurde sie nicht aktualisiert.';
	@override String downloadFailed({required Object source, required Object status}) => '${source} lieferte ${status} für diese Erweiterung.';
	@override String get downloadTooLarge => 'Dieser Download ist viel zu groß für eine Erweiterung.';
	@override String get downloadNotSecure => 'Dieser Download wurde an eine unsichere Adresse umgeleitet.';
	@override String get catalogLoading => 'Lade Katalog…';
	@override String get catalogUnreachable => 'Katalog nicht erreichbar';
	@override String get builtIn => 'Integriert';
	@override String get updateAvailableBadge => 'Update verfügbar';
	@override String get updatesAvailableTitle => 'Erweiterungs-Updates';
	@override String updateAvailableFor({required Object name}) => 'Für ${name} ist ein Update verfügbar.';
	@override String updatesAvailable({required Object names, required Object count}) => '${names} und ${count} weitere müssen aktualisiert werden.';
	@override String updatesAvailableFor({required Object names}) => '${names} müssen aktualisiert werden.';
	@override String get pendingUpdatesSection => 'Ausstehende Updates';
	@override String get updateAllAction => 'Alle aktualisieren';
	@override String get updatesUnderWay => 'Diese Updates laufen bereits.';
	@override String get updatesNothingLeft => 'Deine Erweiterungen sind auf dem neuesten Stand.';
	@override String get updatesNoticeAction => 'Weitere Informationen';
	@override String updateAllTitle({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} Erweiterung aktualisieren?',
		other: '${count} Erweiterungen aktualisieren?',
	);
	@override String get upgradeDoneTitle => 'Deine Erweiterungen sind bereit';
	@override String get upgradeDoneBody => 'Sie kommen jetzt aus dem Ham2K-Erweiterungskatalog und können daher aktualisiert werden, ohne auf eine neue Version der App zu warten.';
	@override String upgradeDoneUnserved({required Object names}) => 'Nicht umgestellt: ${names}.';
	@override String upgradeDoneRefused({required Object names}) => 'Ließen sich nicht starten: ${names}.';
	@override String get upgradeDoneRefusedHint => 'Sie sind weiterhin installiert und unter Einstellungen › Erweiterungen markiert – ein Update dort bringt sie zurück.';
	@override String get upgradeDoneUnservedHint => 'Der Katalog hat keinen direkten Ersatz dafür, suche dort also nach Erweiterungen, die abdecken, was du genutzt hast.';
	@override String get retiredQp => 'QSO-Parties';
	@override String get retiredStateparks => 'Veranstaltungen in Staatsparks';
	@override String upgradeDoneMissing({required Object count}) => '${count} deiner Erweiterungen sind noch nicht angekommen. Sie werden heruntergeladen, sobald der Erweiterungskatalog das nächste Mal erreichbar ist.';
	@override String get runtimeDeadBody => 'Deine Erweiterungen ließen sich nicht starten. Ein Neustart der App sollte sie zurückbringen.';
	@override String get refusedTitle => 'Einige Erweiterungen ließen sich nicht starten';
	@override String get upgradeBusyTitle => 'Einrichtung läuft noch';
	@override String get upgradeRuntimeDeadTitle => 'Deine Erweiterungen laufen nicht';
	@override String get restoreTitle => 'Einige deiner Erweiterungen fehlen';
	@override String get restoreBody => 'Diese von dir installierten Erweiterungen sind nicht auf diesem Gerät. Wir können sie erneut aus dem Ham2K-Erweiterungskatalog herunterladen:';
	@override String get restoreFromFile => 'Aus einer Datei installiert. Installiere sie erneut aus ihren Dateien oder vergiss sie:';
	@override String get restoreOtherCatalog => 'Aus einem anderen Erweiterungskatalog installiert, daher hier nicht verfügbar:';
	@override String get restoreForget => 'Vergessen';
	@override String get restoreInstall => 'Installieren';
	@override String get restoreLater => 'Später';
	@override String get restoreInstalling => 'Installiere deine Erweiterungen…';
	@override String get restoreDoneTitle => 'Deine Erweiterungen sind zurück';
	@override String restoreDoneBody({required Object names}) => 'Erneut installiert: ${names}.';
	@override String get restorePartialTitle => 'Einige Erweiterungen konnten nicht installiert werden';
	@override String restoreFailed({required Object names}) => 'Konnten nicht installiert werden: ${names}. Wir bieten sie beim nächsten Öffnen der App erneut an.';
	@override String get restoreBusyBody => 'Die App richtet deine Erweiterungen noch ein. Wir bieten sie beim nächsten Öffnen der App erneut an.';
	@override String get restoreRuntimeDeadBody => 'Wir haben sie erneut installiert, aber deine Erweiterungen ließen sich nicht starten. Ein Neustart der App sollte sie zurückbringen.';
	@override String revokedTitle({required Object name}) => '${name} wurde zurückgezogen';
	@override String get revokedBody => 'Der Katalog hat diese Version zurückgezogen, daher wurde sie deaktiviert.';
	@override String forceDisabledTitle({required Object name}) => '${name} wurde deaktiviert';
	@override String get forceDisabledBody => 'Ham2K hat diese Erweiterung vorerst deaktiviert.';
	@override String replacedTitle({required Object name}) => '${name} wurde ersetzt';
	@override String replacedBody({required Object replacement}) => '${replacement} tritt an ihre Stelle. Du kannst unter Erweiterungen umsteigen.';
	@override String replacedBy({required Object name}) => 'Ersetzt durch ${name}';
	@override String replacedByInstalled({required Object name}) => 'Ersetzt durch ${name}, die du bereits hast';
	@override String get replaceAction => 'Ersetzen';
	@override String replaceInstalledBody({required Object replacement}) => 'Ihre Einstellungen wandern zu ${replacement}, die du bereits hast. Deine Logs bleiben unverändert.';
	@override String get downloadHashMismatch => 'Dieser Download ist nicht die Erweiterung, die der Katalog beschreibt.';
	@override String catalogVersionUnknown({required Object version, required Object key}) => 'Der Katalog hat keine Version ${version} von ${key}.';
	@override String get catalogLinkUnknown => 'Dieser Katalog-Link nennt keine Erweiterungsversion.';
	@override String catalogNoRelease({required Object key}) => 'Der Katalog hat in diesem Zweig keine Version von ${key}.';
	@override String get installFromLink => 'Über Link installieren';
	@override String get unstableReleaseWarning => 'Dies ist eine instabile Version, die ihr Herausgeber noch nicht als fertig bezeichnet. Sie kann sich fehlerhaft verhalten und erhält weiterhin instabile Updates.';
	@override String get assistantWarning => 'Dies ist ein Assistent: Er beobachtet alles, was du beim Funken tust, und handelt ungefragt danach. Assistenten erhalten direkten Zugriff auf die Einstellungen der App, können deine Layouts steuern und dich während eines Betriebs unterbrechen. Installiere einen Assistenten nur aus einer Quelle, der du wirklich vertraust.';
	@override String get bleedingReleaseWarning => 'Dies ist eine experimentelle Version: noch in Arbeit, sie kann kaputtgehen oder ihre Einstellungen verlieren. Sie erhält weiterhin experimentelle Updates.';
	@override String get channelUnstable => 'Instabil';
	@override String get channelBleeding => 'Experimentell';
	@override String get followsUnstable => 'Erhält instabile und stabile Versionen';
	@override String get followsBleeding => 'Erhält experimentelle, instabile und stabile Versionen';
	@override String get followStableAction => 'Nur stabile Versionen erhalten';
	@override String get revokedBadge => 'Zurückgezogen';
	@override String get forceDisabledBadge => 'Von Ham2K deaktiviert';
	@override String get refusedBadge => 'Nicht geladen';
	@override String get downloadNotHttps => 'Dieser Download erfolgt nicht über eine sichere Verbindung.';
	@override String downloadUnreachable({required Object source}) => '${source} war für diese Erweiterung nicht erreichbar.';
	@override String get detailsAction => 'Details';
	@override String get installedFromFile => 'Aus einer Datei installiert';
	@override String get detailsWhatItDoes => 'Bietet Unterstützung für';
	@override String get installedPreloaded => 'Vorinstalliert';
	@override String get hookAccount => 'Kontoanmeldung';
	@override String get hookCallNotes => 'Rufzeichennotizen';
	@override String get hookDataFile => 'Offline-Daten';
	@override String get hookExport => 'Export';
	@override String get hookLookup => 'Rufzeichenabfragen';
	@override String get hookScoring => 'Wertung';
	@override String get hookSpots => 'Spots';
	@override String hookHunting({required Object program}) => '${program} jagen';
	@override String hookActivating({required Object program}) => '${program} aktivieren';
	@override String get suggestedSection => 'Vorgeschlagen';
	@override String moreAvailableSection({required Object count}) => 'Weitere verfügbar (${count})';
}

// Path: home
class _Translations$home$de extends Translations$home$en {
	_Translations$home$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get newOperation => 'Neuer Betrieb';
	@override String get stationCallsign => 'Stations-Rufzeichen';
	@override String get titleOptional => 'Titel (optional)';
	@override String get emptyList => 'Noch keine Betriebe. Erstelle einen, um mit dem Loggen zu beginnen.';
	@override String get quickLookup => 'Schnellabfrage';
	@override late final _Translations$home$nav$de nav = _Translations$home$nav$de._(_root);
	@override late final _Translations$home$panels$de panels = _Translations$home$panels$de._(_root);
	@override String get toggleNav => 'Navigationsbeschriftungen ein- oder ausblenden';
	@override late final _Translations$home$logs$de logs = _Translations$home$logs$de._(_root);
}

// Path: chase
class _Translations$chase$de extends Translations$chase$en {
	_Translations$chase$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get operatorPrefix => 'op';
	@override String get chasing => 'jagt';
	@override String goalsTwo({required Object first, required Object second}) => '${first} & ${second}';
	@override String goalsMore({required Object first, required Object second}) => '${first}, ${second} & mehr';
	@override late final _Translations$chase$station$de station = _Translations$chase$station$de._(_root);
	@override late final _Translations$chase$periodInline$de periodInline = _Translations$chase$periodInline$de._(_root);
	@override late final _Translations$chase$periodStats$de periodStats = _Translations$chase$periodStats$de._(_root);
	@override late final _Translations$chase$period$de period = _Translations$chase$period$de._(_root);
	@override late final _Translations$chase$goals$de goals = _Translations$chase$goals$de._(_root);
	@override late final _Translations$chase$panels$de panels = _Translations$chase$panels$de._(_root);
	@override late final _Translations$chase$claims$de claims = _Translations$chase$claims$de._(_root);
	@override late final _Translations$chase$notice$de notice = _Translations$chase$notice$de._(_root);
	@override late final _Translations$chase$alerts$de alerts = _Translations$chase$alerts$de._(_root);
	@override String get checklists => 'Jagdfortschritt';
	@override late final _Translations$chase$imports$de imports = _Translations$chase$imports$de._(_root);
}

// Path: dialogs
class _Translations$dialogs$de extends Translations$dialogs$en {
	_Translations$dialogs$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get operationDetails => 'Betriebs-Details';
	@override String get activities => 'Aktivitäten';
	@override String get stationCallsign => 'Stations-Rufzeichen';
	@override String get advanced => 'Erweitert';
	@override String get operatingPosition => 'Funkplatz (Mehrstationsbetrieb)';
	@override String get stationOwnerCall => 'Rufzeichen des Stationsinhabers';
	@override String get assistance => 'Unterstützung';
	@override String get assistanceDescription => 'Spotting-Dienste und andere Informationsquellen nutzen';
	@override String get selfSpotting => 'Selbstspot';
	@override String get selfSpottingDescription => 'Funktionen erlauben, die deine eigene Frequenz melden';
	@override String disabledByRules({required Object rules}) => 'Deaktiviert, um die Regeln von ${rules} einzuhalten';
	@override late final _Translations$dialogs$lookupDespiteAssistance$de lookupDespiteAssistance = _Translations$dialogs$lookupDespiteAssistance$de._(_root);
	@override String get notes => 'Notizen';
	@override String get deleteOperationTitle => 'Betrieb löschen';
	@override String get purgeTestsTitle => 'Testbetriebe endgültig löschen';
	@override String get purgeTestsBody => 'Dies löscht diese Testbetriebe und ihre QSOs dauerhaft. Diese Aktion kann nicht rückgängig gemacht werden.';
	@override String purgeTestsLooseQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Dazu ${count} Testkontakt, der zu keinem Betrieb gehört.',
		other: 'Dazu ${count} Testkontakte, die zu keinem Betrieb gehören.',
	);
	@override String get purgeTestsAction => 'Endgültig löschen';
	@override String get syncAllTitle => 'Log dieses Geräts ersetzen?';
	@override String syncAllBody({required Object qsos}) => 'SYNCALL sichert und löscht ${qsos} von diesem Gerät und lädt dann das Log des Kontos erneut vom Server herunter. Die Sicherung bleibt in der Datenbank dieses Geräts.';
	@override String syncAllUnsynced({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} QSO wurde noch nicht synchronisiert – der Server hat es nie erhalten, und es kommt NICHT zurück.',
		other: '${n} QSOs wurden noch nicht synchronisiert – der Server hat sie nie erhalten, und sie kommen NICHT zurück.',
	);
	@override String get syncAllAction => 'Löschen und neu synchronisieren';
	@override String get receivedPurgesTitle => 'Testbetriebe anderswo entfernt';
	@override String get receivedPurgesBody => 'Diese wurden auf einem anderen Gerät als Testbetriebe gelöscht. Auch hier entfernen? Das löscht sie und ihre QSOs dauerhaft und kann nicht rückgängig gemacht werden.';
	@override String get receivedPurgesAction => 'Entfernen';
	@override late final _Translations$dialogs$callChange$de callChange = _Translations$dialogs$callChange$de._(_root);
}

// Path: operation
class _Translations$operation$de extends Translations$operation$en {
	_Translations$operation$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get deletedReadOnly => 'Dieser Betrieb ist gelöscht. Stelle ihn wieder her, um zu loggen oder Änderungen vorzunehmen.';
	@override late final _Translations$operation$tabs$de tabs = _Translations$operation$tabs$de._(_root);
	@override late final _Translations$operation$positions$de positions = _Translations$operation$positions$de._(_root);
	@override String get deleteOperation => 'Betrieb löschen';
	@override String get loggingControlsStale => 'Aktivitätsfelder sind evtl. veraltet – öffne den Betrieb erneut, um sie zu aktualisieren';
	@override String get scoringQsos => 'QSOs werden gewertet';
	@override String get vfoKeysNoFrequency => 'Keine Ausgangsfrequenz zum Abstimmen – gib eine ein oder verbinde ein Funkgerät';
	@override String get spotKeysNoneUp => 'Keine weiteren Spots bandaufwärts';
	@override String get spotKeysNoneDown => 'Keine weiteren Spots bandabwärts';
	@override String get spotKeysNoMultUp => 'Keine weiteren neuen Multiplikatoren bandaufwärts';
	@override String get spotKeysNoMultDown => 'Keine weiteren neuen Multiplikatoren bandabwärts';
	@override String get spotKeysWrappedUp => 'Zum unteren Bandende gesprungen';
	@override String get spotKeysWrappedDown => 'Zum oberen Bandende gesprungen';
	@override String get generalOperation => 'Allgemeiner Betrieb';
	@override late final _Translations$operation$lifecycle$de lifecycle = _Translations$operation$lifecycle$de._(_root);
	@override String titleFor({required Object value}) => 'für ${value}';
	@override String titleAt({required Object value}) => 'bei ${value}';
	@override String segmentNow({required Object description}) => 'Jetzt ${description}';
	@override String get testOperationSuffix => 'Test';
	@override late final _Translations$operation$menu$de menu = _Translations$operation$menu$de._(_root);
	@override late final _Translations$operation$layout$de layout = _Translations$operation$layout$de._(_root);
	@override late final _Translations$operation$export$de export = _Translations$operation$export$de._(_root);
	@override late final _Translations$operation$spots$de spots = _Translations$operation$spots$de._(_root);
	@override late final _Translations$operation$import$de import = _Translations$operation$import$de._(_root);
}

// Path: map
class _Translations$map$de extends Translations$map$en {
	_Translations$map$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override late final _Translations$map$outlineIssue$de outlineIssue = _Translations$map$outlineIssue$de._(_root);
	@override String get outlinesDisclaimer => 'Umrisse dienen nur zur Orientierung. Recherchiere selbst!';
	@override String outlinesCredit({required Object sources}) => 'Umrisse: ${sources}';
	@override String boundariesCredit({required Object sources}) => 'Grenzen: ${sources}';
	@override String facilitiesCredit({required Object sources}) => 'Einrichtungen: ${sources}';
	@override String get fullCredits => 'Alle Quellenangaben';
	@override String get fewerCredits => 'Weniger Quellenangaben';
	@override String get emptyState => 'Noch keine QSO-Standorte.\nQSOs mit Grid, Staat oder Land werden hier angezeigt.';
	@override String get unavailable => 'Die Karte ist gerade nicht verfügbar.';
	@override String qthPopupTitle({required Object grid}) => 'QTH: ${grid}';
	@override String distanceKm({required Object distance}) => '${distance} km';
	@override String distanceMiles({required Object distance}) => '${distance} mi';
	@override String get flat => 'Flach';
	@override String get globe => 'Globus';
	@override String get zoomIn => 'Vergrößern';
	@override String get zoomOut => 'Verkleinern';
	@override String get resetNorth => 'Nach Norden ausrichten';
	@override late final _Translations$map$postcard$de postcard = _Translations$map$postcard$de._(_root);
}

// Path: mapsView
class _Translations$mapsView$de extends Translations$mapsView$en {
	_Translations$mapsView$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Karten';
	@override String get searchHint => 'Parks, Gipfel und mehr suchen';
	@override String get activities => 'Aktivitäten';
	@override String get layers => 'Ebenen';
	@override String get baseMap => 'Basiskarte';
	@override String get satellite => 'Satellit (Esri)';
	@override String get facilities => 'Parkeinrichtungen';
	@override String get boundaries => 'Grenzen';
	@override String get currentLocation => 'Aktueller Standort';
	@override String noMatches({required Object text}) => 'Nichts passt zu „${text}“';
	@override String picksAt({required num count, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} Referenz bei ${where}',
		other: '${count} Referenzen bei ${where}',
	);
	@override String get startOperation => 'Betrieb mit diesen Referenzen starten';
}

// Path: activitiesView
class _Translations$activitiesView$de extends Translations$activitiesView$en {
	_Translations$activitiesView$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Aktivitäten';
	@override String get activitiesCountZero => 'Keine Aktivitäten ausgewählt';
	@override String get activitiesCountOne => '1 Aktivität';
	@override String activitiesCountOther({required Object count}) => '${count} Aktivitäten';
	@override String get empty => 'Noch keine Aktivitäten – füge unten über Vorschläge & Suche eine hinzu';
	@override String get removeActivity => 'Entfernen';
	@override String openReferenceLink({required Object name}) => '${name} öffnen';
	@override String get editActivity => 'Aktivität bearbeiten';
	@override String get chooseLocation => 'Wähle, in welchem der zugehörigen Standorte du bist';
	@override String changeLocation({required Object location}) => 'In ${location}. Standort ändern';
	@override String pickedLocation({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${location} (von ${count} Standort)',
		other: '${location} (von ${count} Standorten)',
	);
	@override String get manageExtensions => 'Erweiterungen verwalten';
	@override String get manage => 'Verwalten';
	@override String activitiesTitle1({required Object first}) => 'Aktivitätsarten: ${first}';
	@override String activitiesTitle2({required Object first, required Object second}) => 'Aktivitätsarten: ${first} und ${second}';
	@override String activitiesTitleMore({required Object first, required Object second, required Object more}) => 'Aktivitätsarten: ${first}, ${second} und ${more} mehr';
	@override String get reference => 'Referenz';
	@override String get invalidReference => 'Ungültig';
	@override String get duplicateReference => 'Bereits hinzugefügt';
	@override late final _Translations$activitiesView$gpsOrReference$de gpsOrReference = _Translations$activitiesView$gpsOrReference$de._(_root);
	@override String get searchHint => 'Suche nach Name, Referenz oder etwas anderem…';
	@override String get noSuggestions => 'Keine Treffer';
	@override String get noSuggestionsHint => 'Suche oben nach Name oder Nummer der Referenz';
	@override String get noSuggestionsExample => '(z.B. „trail“ oder „4556“)';
	@override String get allOptions => 'Aktivitätsarten';
	@override String get determiningLocation => 'Ermittle aktuellen Standort…\nWarte auf GPS-Fix, um Referenzen in der Nähe zu finden';
	@override String get locationUnavailableTitle => 'Standortdaten nicht verfügbar';
	@override String get locationDeniedTitle => 'Standortberechtigung verweigert';
	@override String get locationBlockedTitle => 'Standortberechtigung blockiert';
	@override String get noNearbyReason => 'Referenzen in der Nähe können nicht ermittelt werden';
	@override String locationManualHint({required Object icon}) => 'Tippe auf ${icon}, um deinen Standort manuell einzugeben,\noder suche Referenzen einfach über den Namen';
	@override String get locationGrantAction => 'Standortzugriff erlauben';
	@override String get locationSettingsAction => 'Einstellungen öffnen';
	@override String get locationSettingsUnavailable => 'Erlaube den Standortzugriff in deinen Systemeinstellungen';
	@override String get locationGrantRefused => 'Immer noch kein Standort – das System hat erneut abgelehnt';
	@override String get searchUnavailableTitle => 'Aktivitätssuche nicht verfügbar';
	@override String get searchUnavailableReason => 'Eine Aktivitätserweiterung konnte die Suche nicht beantworten. Versuche es gleich noch einmal.';
	@override String get emptySheet => 'Füge unten über Vorschläge & Suche eine hinzu';
	@override String get exports => 'Exporte';
	@override String get exportLogs => 'Logs exportieren';
	@override String get tools => 'Werkzeuge';
	@override String get toolsTitle => 'Betriebswerkzeuge';
	@override String get operationDetails => 'Betriebs-Details';
	@override String get share => 'Teilen';
	@override String get shareOperation => 'Betrieb teilen…';
	@override String get sharingOperation => 'Wird geteilt…';
	@override String get sharedOperation => 'Geteilter Betrieb';
	@override String get operatorTitle => 'Operator';
	@override String get joinCode => 'Beitrittscode';
	@override String get joinCodeHint => 'Mit diesem Code können andere diesem Betrieb beitreten';
	@override String get joinCodeNotSynced => 'Noch nicht synchronisiert';
	@override String get joinCodeWaiting => 'Der Code kommt, sobald dieses Gerät synchronisiert hat.';
	@override String get newJoinCode => 'Neuer Code';
	@override String get copyJoinCode => 'Code kopieren';
	@override String get copiedJoinCode => 'Beitrittscode kopiert';
	@override String get sharingAutoAdmit => 'Alle neuen Anfragen als „Betrachter“ annehmen';
	@override String get sharingAutoAdmitOn => 'Jeder mit dem Beitrittscode wird ohne Rückfrage als „Betrachter“ hinzugefügt';
	@override String get sharingAutoAdmitOff => 'Jedes Mitglied muss manuell bestätigt werden';
	@override String get shareFailed => 'Dieser Betrieb konnte nicht geteilt werden';
	@override String get sharingRequests => 'Anfragen';
	@override String get sharingMembers => 'Mitglieder';
	@override String get sharingRemoved => 'Entfernt';
	@override String sharingDevice({required Object id}) => 'Gerät #${id}';
	@override String sharingDeviceNamed({required Object id, required Object name}) => 'Gerät #${id} - ${name}';
	@override String get sharingViewer => 'Betrachter';
	@override String get sharingLogger => 'Logger';
	@override String get sharingEditor => 'Bearbeiter';
	@override String get sharingManager => 'Verwalter';
	@override String get sharingDecline => 'Ablehnen';
	@override String get sharingRemove => 'Entfernen';
	@override String get sharingLetBackIn => 'Wieder zulassen';
	@override String get sharingRefusedTitle => 'Mitglied nicht geändert';
	@override String get sharingRefusedText => 'Eine andere Entscheidung zu diesem Mitglied kam zuerst.';
	@override String get archive => 'Archivieren';
	@override String get deleteOperation => 'Betrieb löschen';
	@override String get undeleteOperation => 'Betrieb wiederherstellen';
	@override String get alreadySelected => 'Bereits ausgewählt';
	@override String get selected => 'Ausgewählt';
	@override String pickPosition({required Object index, required Object count}) => '${index} von ${count}';
	@override String get previousPick => 'Vorheriger Treffer';
	@override String get nextPick => 'Nächster Treffer';
	@override String get retiredReference => 'Stillgelegt';
	@override String enableExtension({required Object name}) => '${name} aktivieren';
	@override String get enableExtensionHint => 'Diese Erweiterung passt zu deiner Suche, ist aber derzeit nicht aktiviert';
	@override String get enableExtensionForRefHint => 'Diese Erweiterung ist für eine der Referenzen dieses Betriebs zuständig, ist aber derzeit nicht aktiviert';
	@override String extensionNotRunning({required Object name}) => '${name} läuft nicht';
	@override String get extensionNotRunningHint => 'Diese Erweiterung wurde deaktiviert, öffne die Erweiterungseinstellungen für weitere Informationen';
	@override String installExtension({required Object name}) => '${name} installieren';
	@override String get installExtensionHint => 'Diese Erweiterung passt zu deiner Suche, ist aber nicht installiert';
	@override String get onlyCatalogMatches => 'Keine Treffer\nEinige Erweiterungen im Katalog könnten Ergebnisse haben.\nInstalliere sie unten unter Aktivitätsarten.';
	@override String get setupUnavailable => 'Die Einrichtung dieser Aktivität konnte nicht geladen werden – versuche es erneut über Verwalten';
	@override String get controlsUnavailableTitle => 'Aktivitätssteuerungen nicht verfügbar';
	@override String get controlsUnavailableReason => 'Deine Referenzen sind sicher, können aber gerade nicht bearbeitet werden.';
	@override String get controlsUnavailableRetry => 'Erneut versuchen';
	@override String get onlyDisabledMatches => 'Keine Treffer\nEinige verfügbare Erweiterungen könnten Ergebnisse haben.\nAktiviere sie unten unter Aktivitätsarten.';
	@override String get onlyNotRunningMatches => 'Keine Treffer\nEinige Erweiterungen, die Ergebnisse haben könnten, laufen nicht.\nSiehe Aktivitätsarten unten.';
	@override String get mapToggle => 'Karte';
	@override String get searchToggle => 'Suche';
	@override String get addToOperation => 'Zum Betrieb hinzufügen';
	@override String get addToOperationShort => 'Hinzufügen';
	@override String get mapEmptyState => 'Keine Ergebnisse für die Karte';
	@override String get mapEmptyStateHint => 'Wechsle zurück zur Liste oder suche nach etwas anderem';
	@override String get integrations => 'Integrationen';
}

// Path: loggingControls
class _Translations$loggingControls$de extends Translations$loggingControls$en {
	_Translations$loggingControls$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get timeUtc => 'Zeit (UTC)';
	@override String get timeInvalid => 'Keine Uhrzeit: Gib sie wie 0802 oder 08:02 ein';
	@override String get dateInvalid => 'Kein Datum: Gib es wie 2026-12-12 oder 20261212 ein';
	@override String get date => 'Datum';
	@override String get now => 'Jetzt';
	@override String get manualTimeSettings => 'Manuelle Zeit';
	@override String get manualTimeIncrement => 'Schrittweite pro QSO';
	@override String get manualTimeIncrementNone => 'Keine';
	@override String manualTimeIncrementMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} Minute',
		other: '${count} Minuten',
	);
	@override String get frequency => 'Frequenz';
	@override String get mode => 'Modus';
	@override String get theirCall => 'Deren Rufzeichen';
	@override String get noteField => 'Notiz';
	@override String get todoField => 'To-do';
	@override String get sent => 'Ges.';
	@override String get rcvd => 'Empf.';
	@override String get more => 'Mehr';
	@override String get revert => 'Rückgängig machen';
	@override String get undoDelete => 'Löschen rückgängig machen';
	@override String get restore => 'Wiederherstellen';
	@override String get wipe => 'Leeren';
	@override String get undo => 'Rückgängig';
	@override String get pendingDeleteTapWarning => 'Tippe noch einmal auf den Papierkorb, um dieses QSO zu löschen';
	@override String get pendingDeleteClickWarning => 'Klicke noch einmal auf den Papierkorb, um dieses QSO zu löschen';
	@override String get deletedQsoWarning => 'Gelöschtes QSO';
	@override String pendingDeleteEventTapWarning({required Object kind}) => 'Tippe noch einmal auf den Papierkorb, um dies zu löschen: ${kind}';
	@override String pendingDeleteEventClickWarning({required Object kind}) => 'Klicke noch einmal auf den Papierkorb, um dies zu löschen: ${kind}';
	@override String deletedEventWarning({required Object kind}) => 'Gelöscht: ${kind}';
	@override String get timeControl => 'Zeit';
	@override String get radioControl => 'Funkgerät';
	@override String get powerControl => 'Leistung';
	@override String get notesControl => 'Notizen';
	@override String get operatorControl => 'Operator';
	@override String get operatorField => 'Operator';
	@override String stationCallsOnAir({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} Rufzeichen',
		other: '${count} Rufzeichen',
	);
	@override String get editStationCalls => 'Liste bearbeiten';
	@override String get stationCallsTitle => 'Stations-Rufzeichen';
	@override String get stationCallsHint => 'Hier hinzugefügte Rufzeichen zählen ab dem nächsten Kontakt. Ein hier entferntes Rufzeichen behält die Kontakte, die bereits darunter geloggt wurden.';
	@override String get stationCallsAdd => 'Rufzeichen hinzufügen';
	@override String get stationCallsAddButton => 'Hinzufügen';
	@override String stationCallsRemove({required Object call}) => '${call} entfernen';
	@override String stationSaveFailed({required Object error}) => 'Operator oder Stations-Rufzeichen konnten nicht geändert werden: ${error}';
	@override String get power => 'Leistung';
	@override String get powerUnit => 'W';
	@override String get controlSettings => 'Logging-Steuerungen';
	@override String get spottingControl => 'Spot';
	@override String get spottingSelfControl => 'Selbstspot';
	@override String spotSelfAt({required Object freq}) => 'Selbstspot auf ${freq}';
	@override String spotOtherAt({required Object call, required Object freq}) => 'Spot ${call} auf ${freq}';
	@override String spotTooLate({required Object call}) => 'Zu spät, um Spot auf ${call} zu melden';
	@override String get spotNoFreq => 'Zuerst eine Frequenz zum Spotten einstellen';
	@override String get selfSpotDisabled => 'Selbstspot deaktiviert';
	@override String get spotComment => 'Kommentar';
	@override String get spottingAutoControl => 'Automatischer erneuter Spot';
	@override String spotAutoEvery({required Object minutes}) => 'Alle ${minutes} Minuten erneuter Spot';
	@override String spotAutoNext({required Object time}) => 'Auto in ${time}. Stoppen?';
	@override String spotAutoInMinutes({required Object minutes}) => 'Auto in ${minutes}min';
	@override String spotAutoInSeconds({required Object seconds}) => 'Auto in ${seconds}s';
	@override String spotAutoInCount({required Object seconds}) => 'Auto in ${seconds}';
	@override String get spotAutoNotStarted => 'Automatischer erneuter Spot nicht gestartet: Der Spot ist nicht durchgegangen';
	@override String get spotAutoMoved => 'Automatischer erneuter Spot nicht gestartet: Die Frequenz hat sich beim Spotten geändert';
	@override String get spotAutoStopped => 'Automatischer erneuter Spot gestoppt';
	@override String get spotAutoLeftFreq => 'Automatischer erneuter Spot gestoppt: Die Frequenz hat sich geändert';
	@override String get spotAutoNoFreq => 'Automatischer erneuter Spot gestoppt: Das Funkgerät meldet keine Frequenz';
	@override String get spotBusy => 'Ein anderer Spot wird noch gesendet';
	@override String get bandOrFreqRequired => 'Stelle vor dem Loggen eine Frequenz oder ein Band ein';
	@override String get modeRequired => 'Wähle vor dem Loggen einen Modus';
	@override String get localSpotNeedsFrequency => 'Ein lokaler Spot braucht eine Frequenz';
	@override String get localSpotNeedsLiveTime => 'Lokale Spots sind nur zur Live-Zeit möglich';
	@override String get localSpotsOff => 'Lokale Spots sind unter Einstellungen › Spotting ausgeschaltet';
	@override String incompleteExchange({required Object fields}) => 'Fülle ${fields} aus oder setze ein ?, wo du nichts aufgenommen hast';
	@override String incompleteExchangeShift({required Object fields}) => 'Fülle ${fields} aus oder setze ein ?, wo du nichts aufgenommen hast. Shift+Enter loggt es so, wie es ist';
	@override String get missingBand => 'Kein Band';
	@override String get missingMode => 'Kein Modus';
	@override String saveFailed({required Object error}) => 'Konnte nicht gespeichert werden: ${error}';
	@override String deleteFailed({required Object error}) => 'Konnte nicht gelöscht werden: ${error}';
	@override String slideNotLogged({required Object call, required Object reason}) => '${call} nicht geloggt. ${reason}';
	@override String slideNotLoggedPlain({required Object call}) => '${call} nicht geloggt';
	@override String get slideNoCall => 'Spot nicht geloggt: Er hat kein Rufzeichen';
	@override String get slideEditOpen => 'Ein Kontakt ist zum Bearbeiten geöffnet';
	@override String get slideEntryInProgress => 'Im Logging-Panel ist ein Eintrag in Arbeit';
	@override late final _Translations$loggingControls$info$de info = _Translations$loggingControls$info$de._(_root);
}

// Path: formChrome
class _Translations$formChrome$de extends Translations$formChrome$en {
	_Translations$formChrome$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get untitled => '(ohne Titel)';
	@override String get showMore => 'Mehr anzeigen';
	@override String get showAll => 'Alle anzeigen';
	@override String get showFewer => 'Weniger anzeigen';
	@override String get defaults => 'Standardwerte';
	@override String get search => 'Suchen';
	@override String get clear => 'Leeren';
	@override String get openPage => 'Seite öffnen';
	@override String get connected => 'Verbunden';
	@override String get notConnected => 'Nicht verbunden';
	@override String get manage => 'Verwalten';
	@override String get connect => 'Verbinden';
	@override String get formTitle => 'Formular';
	@override String addItem({required Object label}) => '${label} hinzufügen';
	@override String editItem({required Object label}) => '${label} bearbeiten';
	@override String multiselectStatus({required Object shown, required Object total, required Object selected}) => 'Es werden ${shown} von ${total} angezeigt (${selected} ausgewählt)';
	@override String validationError({required Object error}) => 'Validierungsfehler: ${error}';
	@override String transformationError({required Object error}) => 'Umwandlungsfehler: ${error}';
	@override String get notANumber => 'Keine Zahl';
	@override String actionError({required Object error}) => 'Fehler: ${error}';
	@override String get removeItem => 'Löschen';
	@override String deleteItemTitle({required Object name}) => '${name} löschen?';
	@override String get storageUnavailable => 'Anmeldeinformationen nicht verfügbar';
	@override String get notSaved => 'Nicht gespeichert: Diese Änderung konnte nicht abgelegt werden';
}

// Path: qsoEditForm
class _Translations$qsoEditForm$de extends Translations$qsoEditForm$en {
	_Translations$qsoEditForm$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'QSO bearbeiten';
	@override String get operatorCall => 'Operator';
	@override String get position => 'Funkplatz';
	@override String get ourGrid => 'Unser Grid';
	@override String get theirName => 'Name';
	@override String get theirGrid => 'Grid';
	@override String get theirState => 'Staat';
	@override String get band => 'Band';
	@override String get notes => 'Notizen';
	@override String get sectionQso => 'QSO';
	@override String get sectionTheir => 'Deren Info';
	@override String get sectionOur => 'Unsere Info';
	@override String get sectionNotes => 'Notizen';
	@override String get theirCity => 'Stadt';
	@override String get theirCounty => 'Landkreis';
	@override String get theirEntity => 'Entität';
	@override String get theirCqZone => 'CQ-Zone';
	@override String get theirItuZone => 'ITU-Zone';
	@override String get theirArrlSection => 'ARRL-Sektion';
	@override String get theirLat => 'Breitengrad';
	@override String get theirLon => 'Längengrad';
	@override String get theirPower => 'Deren Leistung';
}

// Path: qsoList
class _Translations$qsoList$de extends Translations$qsoList$en {
	_Translations$qsoList$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get empty => 'Noch keine QSOs – arbeite jemanden!';
	@override String get bandOrModeWarning => 'Bitte prüfe, ob Band und Modus stimmen';
	@override String get today => 'Heute';
	@override String get yesterday => 'Gestern';
	@override String get tomorrow => 'Morgen';
	@override late final _Translations$qsoList$find$de find = _Translations$qsoList$find$de._(_root);
}

// Path: loggingPanel
class _Translations$loggingPanel$de extends Translations$loggingPanel$en {
	_Translations$loggingPanel$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get stats => 'Betriebsstatistik';
	@override String get scoring => 'Wertung';
	@override String get duplicates => 'Duplikate';
}

// Path: fyi
class _Translations$fyi$de extends Translations$fyi$en {
	_Translations$fyi$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String swrAlert({required Object swr}) => 'Hohes SWR ${swr}';
	@override String swrWarning({required Object swr}) => 'SWR ${swr}';
	@override String respotIn({required Object seconds}) => 'Erneuter Spot in ${seconds} s';
	@override String spottedBy({required Object spotter}) => 'Gespottet von ${spotter}';
	@override String spottedByOn({required Object spotter, required Object freq}) => 'Gespottet von ${spotter} auf ${freq}';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
}

// Path: callInfo
class _Translations$callInfo$de extends Translations$callInfo$en {
	_Translations$callInfo$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get qrz => 'QRZ';
	@override String get showImage => 'Bild anzeigen';
	@override String loadPhotoFrom({required Object host}) => 'Foto von ${host} laden';
	@override String get imageUnavailable => 'Foto nicht verfügbar';
	@override String get photo => 'Foto';
	@override String get notes => 'Notizen';
	@override String distanceTo({required Object distance}) => '${distance} nach';
	@override String distanceBearingTo({required Object distance, required Object bearing}) => '${distance} (${bearing}°) nach';
	@override String distanceBearingsTo({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) nach';
	@override String distanceAway({required Object distance}) => '${distance} entfernt';
	@override String distanceBearingAway({required Object distance, required Object bearing}) => '${distance} (${bearing}°) entfernt';
	@override String distanceBearingsAway({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) entfernt';
	@override String get awayPortable => 'Portabel';
	@override String get awayMobile => 'Mobil';
	@override String get awayMaritimeMobile => 'Maritim-mobil';
	@override String get awayAeronauticalMobile => 'Aeronautisch-mobil';
	@override String get awayParachuteMobile => 'Fallschirm-mobil';
	@override String withAway({required Object place, required Object away}) => '${place} (${away})';
	@override String get thisOpCountOne => '1 QSO in diesem Betrieb';
	@override String thisOpCountOther({required Object count}) => '${count} QSOs in diesem Betrieb';
	@override String get otherOpsCountOne => '1 QSO in anderen Betrieben';
	@override String otherOpsCountOther({required Object count}) => '${count} QSOs in anderen Betrieben';
	@override String andMore({required Object count}) => '… und ${count} mehr';
	@override String withCall({required Object call}) => 'mit ${call}';
	@override String fromOperation({required Object where}) => 'aus ${where}';
	@override late final _Translations$callInfo$history$de history = _Translations$callInfo$history$de._(_root);
}

// Path: settings
class _Translations$settings$de extends Translations$settings$en {
	_Translations$settings$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Einstellungen';
	@override String get language => 'Sprache';
	@override String languageSystem({required Object language}) => 'Systemeinstellungen folgen (${language})';
	@override late final _Translations$settings$theme$de theme = _Translations$settings$theme$de._(_root);
	@override late final _Translations$settings$themeDescription$de themeDescription = _Translations$settings$themeDescription$de._(_root);
	@override String get fontScale => 'Schriftgröße';
	@override late final _Translations$settings$fontScaleOpts$de fontScaleOpts = _Translations$settings$fontScaleOpts$de._(_root);
	@override late final _Translations$settings$keepDeviceAwake$de keepDeviceAwake = _Translations$settings$keepDeviceAwake$de._(_root);
	@override String get layoutDensity => 'Layout-Dichte';
	@override late final _Translations$settings$layoutDensityOpts$de layoutDensityOpts = _Translations$settings$layoutDensityOpts$de._(_root);
	@override String layoutDensityClamped({required Object effective}) => 'das Fenster ist zu niedrig, es wird ${effective} verwendet';
	@override String get layoutDensityAtLimit => 'am Anschlag';
	@override String get distanceUnits => 'Entfernungseinheiten';
	@override late final _Translations$settings$distanceUnitsOpts$de distanceUnitsOpts = _Translations$settings$distanceUnitsOpts$de._(_root);
	@override String get userInterface => 'Benutzeroberfläche';
	@override late final _Translations$settings$logging$de logging = _Translations$settings$logging$de._(_root);
	@override late final _Translations$settings$catServer$de catServer = _Translations$settings$catServer$de._(_root);
	@override late final _Translations$settings$cluster$de cluster = _Translations$settings$cluster$de._(_root);
	@override late final _Translations$settings$spotting$de spotting = _Translations$settings$spotting$de._(_root);
	@override late final _Translations$settings$radio$de radio = _Translations$settings$radio$de._(_root);
	@override late final _Translations$settings$help$de help = _Translations$settings$help$de._(_root);
	@override late final _Translations$settings$exports$de exports = _Translations$settings$exports$de._(_root);
	@override late final _Translations$settings$assistants$de assistants = _Translations$settings$assistants$de._(_root);
	@override late final _Translations$settings$agentLink$de agentLink = _Translations$settings$agentLink$de._(_root);
	@override late final _Translations$settings$extensionSections$de extensionSections = _Translations$settings$extensionSections$de._(_root);
	@override late final _Translations$settings$map$de map = _Translations$settings$map$de._(_root);
	@override late final _Translations$settings$integrations$de integrations = _Translations$settings$integrations$de._(_root);
	@override late final _Translations$settings$linkSenders$de linkSenders = _Translations$settings$linkSenders$de._(_root);
	@override late final _Translations$settings$privacy$de privacy = _Translations$settings$privacy$de._(_root);
	@override String get operatorCall => 'Operator-Rufzeichen';
	@override late final _Translations$settings$sync$de sync = _Translations$settings$sync$de._(_root);
	@override late final _Translations$settings$peers$de peers = _Translations$settings$peers$de._(_root);
	@override String get developerMode => 'Entwicklermodus';
	@override late final _Translations$settings$supporter$de supporter = _Translations$settings$supporter$de._(_root);
	@override late final _Translations$settings$syncPanel$de syncPanel = _Translations$settings$syncPanel$de._(_root);
	@override late final _Translations$settings$accounts$de accounts = _Translations$settings$accounts$de._(_root);
	@override late final _Translations$settings$station$de station = _Translations$settings$station$de._(_root);
	@override late final _Translations$settings$offlineData$de offlineData = _Translations$settings$offlineData$de._(_root);
	@override late final _Translations$settings$profiles$de profiles = _Translations$settings$profiles$de._(_root);
	@override late final _Translations$settings$search$de search = _Translations$settings$search$de._(_root);
	@override late final _Translations$settings$developer$de developer = _Translations$settings$developer$de._(_root);
	@override late final _Translations$settings$about$de about = _Translations$settings$about$de._(_root);
	@override late final _Translations$settings$credits$de credits = _Translations$settings$credits$de._(_root);
	@override late final _Translations$settings$panels$de panels = _Translations$settings$panels$de._(_root);
	@override String get showMoreSettings => 'Weitere Einstellungen anzeigen';
	@override String get gridPrecision => 'Grid-Genauigkeit';
	@override late final _Translations$settings$gridPrecisionOpts$de gridPrecisionOpts = _Translations$settings$gridPrecisionOpts$de._(_root);
	@override late final _Translations$settings$gridPrecisionDescription$de gridPrecisionDescription = _Translations$settings$gridPrecisionDescription$de._(_root);
	@override late final _Translations$settings$systemLists$de systemLists = _Translations$settings$systemLists$de._(_root);
}

// Path: commands
class _Translations$commands$de extends Translations$commands$en {
	_Translations$commands$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get enableSyncFirst => 'Aktiviere zuerst die Synchronisierung in den Einstellungen.';
	@override String get fullResyncStarted => 'Vollständige Neusynchronisierung gestartet – lokale Daten wurden vorher gesichert.';
	@override String noDataFilesMatched({required Object target}) => 'Keine Datendateien passen zu „${target}“.';
	@override String reloadFailed({required Object error}) => 'Neuladen fehlgeschlagen: ${error}';
	@override String get reloadingAll => 'Lade alle Datendateien neu…';
	@override String reloadingTarget({required Object target}) => 'Lade Datendateien für ${target} neu…';
	@override String get updatingAllDataFiles => 'Überprüfe alle Datendateien auf Updates…';
	@override String updatingDataFiles({required Object names}) => 'Überprüfe ${names} auf Updates…';
	@override String updateDataFilesFailed({required Object error}) => 'Update fehlgeschlagen: ${error}';
	@override String get appUpdatesNotChecked => 'Dieser Build sucht nicht nach Updates';
	@override String get appUpToDate => 'Die App ist aktuell';
	@override String get appUpdateCheckFailed => 'Nach App-Updates konnte nicht gesucht werden';
	@override String get appUpdateNotOpened => 'Ein Update ist verfügbar, aber seine Store-Seite ließ sich nicht öffnen';
	@override String get noCatalogExtensions => 'Keine Erweiterungen aus dem Katalog installiert';
	@override String get extensionCheckFailed => 'Der Erweiterungskatalog konnte nicht erreicht werden';
	@override String get extensionCheckUnderWay => 'Der Erweiterungskatalog wird bereits überprüft – versuche es gleich noch einmal';
	@override String get extensionsUpToDate => 'Erweiterungen sind aktuell';
	@override String extensionsReplaced({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Eine installierte Erweiterung wurde ersetzt – siehe ihren Hinweis',
		other: '${count} installierte Erweiterungen wurden ersetzt – siehe ihre Hinweise',
	);
	@override String extensionUpdatesFound({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} Erweiterungs-Update gefunden',
		other: '${count} Erweiterungs-Updates gefunden',
	);
	@override String unknownExperiment({required Object token}) => 'Unbekanntes Experiment „${token}“';
	@override String experimentEnabled({required Object name}) => '${name} aktiviert';
	@override String experimentDisabled({required Object name}) => '${name} deaktiviert';
	@override String get sentryTestSent => 'Test-Fehlerbericht an Sentry gesendet';
	@override String get idleMetricsEnabled => 'Leerlaufwerte in der Statusleiste aktiviert';
	@override String get idleMetricsDisabled => 'Leerlaufwerte deaktiviert';
	@override String get sentryTestLocalOnly => 'Sentry ist in diesem Build deaktiviert – Testfehler nur lokal protokolliert';
	@override String get noOperationOpen => 'Dieser Befehl braucht einen geöffneten Betrieb';
	@override String get notInChasing => 'Die Jagd loggt außerhalb jedes Betriebs, daher hat dieser Befehl nichts zu ändern';
	@override String get operatorNotInChasing => 'Die Jagd loggt außerhalb jedes Betriebs: Leg den Operator unter Jagdstation fest';
	@override String unknownSegmentKind({required Object kind}) => 'Unklar, wie „${kind}“ markiert werden soll';
	@override String goUnavailable({required Object place}) => '${place} ist in dieser App nicht eingeschaltet';
	@override String goUnknown({required Object to}) => 'Unklar, wie man zu „${to}“ kommt';
	@override String get goBlocked => 'Schließe zuerst den offenen Dialog';
	@override String get operationAlreadyStarted => 'Dieser Betrieb hat bereits eine Startmarkierung';
	@override String get couldNotOpenLocation => 'Pause hinzugefügt, aber der Standortbildschirm konnte nicht geöffnet werden';
	@override String get noTestOperations => 'Keine Testbetriebe zum endgültigen Löschen';
	@override String get purgeTestsUnavailable => 'PURGETESTS muss einen Bestätigungsdialog anzeigen, der hier nicht verfügbar ist';
	@override String get syncAllUnavailable => 'SYNCALL muss einen Bestätigungsdialog anzeigen, der hier nicht verfügbar ist';
	@override String testOperationsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} Testbetrieb endgültig gelöscht',
		other: '${count} Testbetriebe endgültig gelöscht',
	);
	@override String purgeTestsSomeFailed({required Object purged, required Object total}) => '${purged} von ${total} Testbetrieben endgültig gelöscht – der Rest ist fehlgeschlagen; versuche PURGETESTS erneut';
	@override String testContactsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} Testkontakt ohne Betrieb endgültig gelöscht',
		other: '${count} Testkontakte ohne Betrieb endgültig gelöscht',
	);
	@override String get purgeTestsContactsFailed => 'Die Testbetriebe wurden endgültig gelöscht, aber bei den Testkontakten ohne Betrieb ist es fehlgeschlagen; versuche PURGETESTS erneut';
	@override String get purgeTestsNothingToDo => 'Es wurde nichts endgültig gelöscht';
	@override String receivedPurgesSomeFailed({required Object removed, required Object total}) => '${removed} von ${total} Testbetrieben entfernt – der Rest ist fehlgeschlagen; versuche „Prüfen“ erneut';
	@override String get receivedPurgesFailed => 'Diese Testbetriebe konnten nicht entfernt werden – versuche „Prüfen“ erneut';
	@override String receivedPurgesPending({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} Testbetrieb wurde auf einem anderen Gerät entfernt',
		other: '${count} Testbetriebe wurden auf einem anderen Gerät entfernt',
	);
	@override String get receivedPurgesReview => 'Prüfen';
	@override String get settingOn => 'Ein';
	@override String get settingOff => 'Aus';
	@override String get settingEmpty => '(leer)';
	@override String get settingSecretSet => '(gesetzt)';
	@override String get settingSecretUnset => '(nicht gesetzt)';
	@override String settingSelectedCount({required Object count}) => '${count} ausgewählt';
	@override String get settingExpectsOnOff => 'on oder off';
	@override String settingExpectsOneOf({required Object choices}) => 'eines von: ${choices}';
	@override String get settingExpectsNumber => 'eine Zahl';
	@override String settingVanished({required Object label}) => '„${label}“ ist nicht mehr verfügbar';
	@override String get noCwKeyer => 'Kein verbundenes Funkgerät kann CW tasten';
	@override String get noKeyer => 'Kein verbundenes Funkgerät kann CW tasten oder Sprachspeicher abspielen';
	@override String get keyerNeedsOperation => 'Öffne einen Betrieb, um den CW-Keyer zu verwenden';
	@override String get esmExperimentOff => '„Enter sendet Nachrichten“ ist aus – schalte es mit EXP ESM ein';
	@override String cwSending({required Object text}) => 'Sende CW: ${text}';
	@override String cwMessageError({required Object n, required Object error}) => 'CW-Nachricht F${n}: ${error}';
	@override String cwMessageNotRendered({required Object n}) => 'CW-Nachricht F${n} wurde nicht gesendet: Die Erweiterungen sind nicht bereit';
	@override String voiceMessageError({required Object n, required Object error}) => 'Phone-Nachricht M${n}: ${error}';
	@override String get voiceMessageNotRendered => 'die Erweiterungen sind nicht bereit';
	@override String so2rRadioCannotKey({required Object radio}) => 'Nichts gesendet: Funkgerät ${radio} kann das nicht tasten';
	@override String opStyleUnknown({required Object opStyle}) => 'Kein Betriebsstil: ${opStyle}';
	@override String get opStyleTrackingOff => 'Run/S&P-Verfolgung ist aus – schalte sie unter Einstellungen › Logging ein';
	@override String get opStyleNeedsOperation => 'Öffne einen Betrieb, um Run oder S&P festzulegen';
	@override String get so2rNoRadioB => 'Nichts gesendet: Wähle in der Stationskonfiguration ein Funkgerät B, um aus diesem Satz zu tasten';
	@override String get swapExperimentOff => 'SO2R ist aus – schalte es mit EXP SO2R ein';
	@override String get swapNeedsOperation => 'Öffne einen Betrieb, um die Funkgeräte zu tauschen';
	@override String get swapNoRadioB => 'Nichts getauscht: Wähle in der Stationskonfiguration ein Funkgerät B';
	@override String get swapEditing => 'Nichts getauscht: Schließe zuerst die Bearbeitung des Kontakts ab';
	@override String swapOnAir({required Object radio}) => 'Nichts getauscht: Funkgerät ${radio} ist auf Sendung';
	@override String swapKeyerBusy({required Object radio}) => 'Nichts getauscht: Bei Funkgerät ${radio} laufen oder warten noch Nachrichten';
	@override String get swapLocked => 'Nichts getauscht: Dieser Betrieb nimmt gerade keine Änderungen an';
	@override String get swapDone => 'Funkgeräte A und B getauscht';
	@override String swapNotConnected({required Object radio}) => 'Getauscht, aber Funkgerät ${radio} ist nicht verbunden und wurde nicht verstellt';
	@override String get swapNoneConnected => 'Getauscht, aber keines der Funkgeräte ist verbunden, daher wurde keines verstellt';
	@override String get swapSplitDone => 'A und B getauscht';
	@override String get swapSplitOnAir => 'Nichts getauscht: Das Funkgerät ist auf Sendung';
	@override String get swapNothing => 'Nichts zu tauschen: Split ist aus';
	@override String settingNotStored({required Object label}) => '„${label}“ hat diesen Wert nicht angenommen';
}

// Path: commandDialog
class _Translations$commandDialog$de extends Translations$commandDialog$en {
	_Translations$commandDialog$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Rufzeichen suchen oder Befehl eingeben';
	@override String noResults({required Object text}) => 'Nichts passt zu „${text}“';
	@override String get sectionCommands => 'Befehle';
	@override String get sectionGoTo => 'Gehe zu';
	@override String get sectionOperations => 'Betriebe';
	@override String get goHome => 'Start';
	@override String get goSettings => 'Einstellungen';
	@override String get goNewOperation => 'Neuer Betrieb';
	@override String get sectionSuggestions => 'Ausprobieren';
	@override String get lookingUp => 'Schlage Rufzeichen nach…';
	@override String get blockedByPane => 'Befehle können nicht verwendet werden, solange ein Panel oder Dialog geöffnet ist';
}

// Path: sets
class _Translations$sets$de extends Translations$sets$en {
	_Translations$sets$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get newFolder => 'Neuer Ordner';
	@override String get deleteFolder => 'Ordner löschen';
	@override String deleteFolderConfirm({required Object name}) => 'Ordner ${name} löschen? Sein Inhalt rückt eine Ebene nach oben.';
	@override String get rename => 'Umbenennen';
	@override String get duplicate => 'Duplizieren';
	@override String duplicateName({required Object name}) => '${name} Kopie';
	@override String duplicateFailed({required Object name, required Object error}) => '${name} konnte nicht dupliziert werden: ${error}';
	@override String get moveTo => 'Verschieben nach…';
	@override String moveTitle({required Object name}) => '${name} verschieben nach';
	@override String get topLevel => 'Oberste Ebene';
	@override String get export => 'Exportieren…';
	@override String get import => 'Import…';
	@override String get delete => 'Löschen…';
	@override String get deleteSet => 'Satz löschen';
	@override String deleteConfirm({required Object name}) => '${name} löschen? Diese Aktion kann nicht rückgängig gemacht werden.';
	@override String deleteFailed({required Object name, required Object error}) => '${name} konnte nicht gelöscht werden: ${error}';
	@override String get inUse => 'In Verwendung';
	@override String actions({required Object name}) => 'Aktionen für ${name}';
	@override String get empty => 'Leerer Ordner';
	@override String exported({required Object location}) => 'Unter ${location} gespeichert';
	@override String exportedNamed({required Object names}) => '${names} gespeichert';
	@override String exportFailed({required Object error}) => 'Konnte nicht exportiert werden: ${error}';
	@override String importPickerFailed({required Object error}) => 'Die Datei konnte nicht geöffnet werden: ${error}';
	@override String importFailed({required Object filename, required Object error}) => '${filename} konnte nicht importiert werden: ${error}';
	@override String imported({required Object name}) => '${name} importiert';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename} ist kein Satz, den diese App lesen kann: ${problem}';
	@override String get problemUnreadable => 'es ist keine Satzdatei';
	@override String get problemWrongKind => 'es enthält eine andere Art von Satz';
	@override String get problemNewerVersion => 'es wurde von einer neueren Version der App geschrieben';
	@override String get problemMalformed => 'Teile davon sind beschädigt';
	@override String get extensionsFolder => 'Erweiterungen';
	@override String offeredLocked({required Object name, required Object extension, required Object manage}) => '${name} stammt aus der Erweiterung ${extension}.\nUm Änderungen vorzunehmen, dupliziere es unter ${manage} und verwende die Kopie.';
	@override String importedWithProblems({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${name} importiert, mit ${n} Problem',
		other: '${name} importiert, mit ${n} Problemen',
	);
	@override String get problems => 'Probleme…';
	@override String problemsTitle({required Object name}) => 'Probleme in ${name}';
	@override String problemCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} Problem',
		other: '${n} Probleme',
	);
}

// Path: themes
class _Translations$themes$de extends Translations$themes$en {
	_Translations$themes$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get label => 'Farbdesign';
	@override String get title => 'Designs';
	@override String get manage => 'Designs verwalten…';
	@override String get builtIn => 'Ham2K';
	@override String get starterName => 'Mein Design';
	@override String get fileLabel => 'Ham2K-Design';
	@override String get fileStem => 'Design';
	@override String get missing => 'Dieses Design ist nicht auf diesem Gerät';
	@override late final _Translations$themes$modeFixed$de modeFixed = _Translations$themes$modeFixed$de._(_root);
	@override String get replaceTitle => 'Design ersetzen';
	@override String replaceText({required Object name}) => 'Du hast ${name} bereits. Durch diese Datei ersetzen oder beide behalten?';
	@override String get replace => 'Ersetzen';
	@override String get keepBoth => 'Beide behalten';
	@override String get allLayouts => 'Farbdesign für alle Layouts';
	@override String get overrideOption => 'Überschreibung…';
	@override String get overrideEdit => 'Überschreibung bearbeiten…';
	@override String overrideTitle({required Object name}) => 'Design-Überschreibung für ${name}';
	@override String get overrideColors => 'Farben';
	@override String get overrideColorsHelp => 'Lege Farben fest und passe sie an wie in einer Designdatei, zusätzlich zum oben gewählten Design und Modus.';
	@override String get overrideUnreadable => 'Aus diesem Text lässt sich keine Überschreibung lesen.';
}

// Path: keyboardShortcuts
class _Translations$keyboardShortcuts$de extends Translations$keyboardShortcuts$en {
	_Translations$keyboardShortcuts$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tastenkürzel';
	@override String get description => 'Tastenbelegung anpassen';
	@override String get search => 'Befehle und Tasten suchen';
	@override late final _Translations$keyboardShortcuts$sets$de sets = _Translations$keyboardShortcuts$sets$de._(_root);
	@override String get resetAll => 'Alle zurücksetzen';
	@override String get resetAllTitle => 'Alle Tastenkürzel zurücksetzen?';
	@override String get resetAllBody => 'Jeder Befehl erhält wieder seine Standardtasten, und die Tasten, die eingetippten Befehlen zugewiesen sind, werden entfernt.';
	@override String get resetAllKeepsMidi => 'Befehle behalten die ihnen zugewiesenen MIDI-Bedienelemente.';
	@override String get reset => 'Zurücksetzen';
	@override String get noKey => 'Keine Taste';
	@override String get changed => 'Geändert';
	@override String conflict({required Object keys, required Object commands}) => '${keys} ist auch ${commands} zugewiesen';
	@override String get groupApp => 'App';
	@override String get groupKeying => 'Tastung';
	@override String get groupStation => 'Station';
	@override String get groupLogging => 'Logging';
	@override String get groupCommands => 'Befehle';
	@override String get groupFixed => 'Feste Tasten';
	@override String get contextApp => 'Überall';
	@override String get contextLogView => 'Ansichten Betrieb, Jagd und Logs';
	@override String get contextOperation => 'Betriebsansicht, beim Tasten eines CAT-Funkgeräts';
	@override String get contextLogging => 'Im Logging-Panel';
	@override String get contextStation => 'Ansichten Betrieb und Jagd';
	@override String get addCommand => 'Befehl hinzufügen…';
	@override String unknownCommand({required Object command}) => 'Unbekannter Befehl: ${command}';
	@override late final _Translations$keyboardShortcuts$command$de command = _Translations$keyboardShortcuts$command$de._(_root);
	@override late final _Translations$keyboardShortcuts$fixed$de fixed = _Translations$keyboardShortcuts$fixed$de._(_root);
	@override late final _Translations$keyboardShortcuts$editor$de editor = _Translations$keyboardShortcuts$editor$de._(_root);
	@override late final _Translations$keyboardShortcuts$file$de file = _Translations$keyboardShortcuts$file$de._(_root);
	@override late final _Translations$keyboardShortcuts$modifier$de modifier = _Translations$keyboardShortcuts$modifier$de._(_root);
	@override late final _Translations$keyboardShortcuts$platform$de platform = _Translations$keyboardShortcuts$platform$de._(_root);
}

// Path: expiredBuild
class _Translations$expiredBuild$de extends Translations$expiredBuild$en {
	_Translations$expiredBuild$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Dieser Build ist abgelaufen';
	@override String get body => 'Bitte besuche ham2k.com und hole dir eine neuere Version.';
	@override String get visit => 'ham2k.com besuchen';
	@override String get dismiss => 'Trotzdem fortfahren';
}

// Path: staleness
class _Translations$staleness$de extends Translations$staleness$en {
	_Translations$staleness$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get codePushFloorTitle => 'Ein wichtiges Update wartet';
	@override String get codePushFloorBody => 'Diese Version enthält eine Fehlerbehebung, die du noch nicht hast.';
	@override String get restartToApply => 'Starte die App neu, um es anzuwenden.';
	@override String get quitAndReopen => 'Beende die App und öffne sie erneut, um es anzuwenden.';
	@override String get reopenToApply => 'Schließe die App und öffne sie erneut, um es anzuwenden.';
	@override String get ignoreForNow => 'Vorerst ignorieren';
}

// Path: spotting
class _Translations$spotting$de extends Translations$spotting$en {
	_Translations$spotting$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get noQsoYet => 'Noch kein QSO zum Spotten geloggt.';
	@override String get setFrequencyFirst => 'Stelle zuerst eine Frequenz ein.';
	@override String get nothingToSpot => 'Kein Spot zu melden – keine Erweiterung bietet hier Spotting an.';
	@override String noSuchSource({required Object source, required Object sources}) => 'Keine Spot-Quelle passt zu „${source}“ – installiert: ${sources}.';
	@override String sourceNotOffered({required Object source, required Object sources}) => '„${source}“ spottet hier nicht – zur Auswahl: ${sources}.';
	@override String selfSpotTo({required Object sources}) => 'Selbstspot bei ${sources}?';
	@override String selfSpotToWithComment({required Object sources, required Object comment}) => 'Selbstspot bei ${sources} mit „${comment}“?';
	@override String selfSpottingTo({required Object sources}) => 'Selbstspot bei ${sources}…';
	@override String selfSpottingToComment({required Object sources, required Object comment}) => 'Selbstspot bei ${sources}: ${comment}';
	@override String spotLastTo({required Object sources}) => 'Letztes geloggtes QSO bei ${sources} spotten?';
	@override String spotLastToWithComment({required Object sources, required Object comment}) => 'Letztes geloggtes QSO bei ${sources} mit „${comment}“ spotten?';
	@override String spottingLastTo({required Object sources}) => 'Spotte letztes QSO bei ${sources}…';
	@override String spottingLastToComment({required Object sources, required Object comment}) => 'Spotte letztes QSO bei ${sources}: ${comment}';
	@override String spotCallTo({required Object call, required Object sources}) => '${call} bei ${sources} spotten?';
	@override String spotCallToWithComment({required Object call, required Object sources, required Object comment}) => '${call} bei ${sources} mit „${comment}“ spotten?';
	@override String spottingCallTo({required Object call, required Object sources}) => 'Spotte ${call} bei ${sources}…';
	@override String spottingCallToComment({required Object call, required Object sources, required Object comment}) => 'Spotte ${call} bei ${sources}: ${comment}';
	@override String get incompleteCall => 'Ein unvollständiges Rufzeichen kann nicht gespottet werden – vervollständige es zuerst.';
	@override String notACall({required Object call}) => '${call} kann nicht gespottet werden – das ist kein Rufzeichen.';
	@override String get needsLiveTime => 'Spots werden nur zur Live-Zeit gemeldet.';
	@override String spotFailed({required Object source, required Object message}) => '${source} fehlgeschlagen: ${message}';
	@override String get unknownError => 'unbekannter Fehler';
	@override String get notSent => 'Spot nicht gesendet.';
	@override String get allSkipped => 'Spot nicht gesendet: Jede Spot-Quelle hat ihn übersprungen.';
	@override String get notRefreshedOffline => 'Keine Verbindung – Spots wurden nicht aktualisiert';
	@override String get noDestination => 'Spot nicht gesendet: Kein Ziel nimmt ihn an – siehe Ziele in den Spotting-Einstellungen.';
	@override String get noAutoDestination => 'Kein Ziel nimmt automatische erneute Spots an – siehe Ziele in den Spotting-Einstellungen.';
}

// Path: dataFiles
class _Translations$dataFiles$de extends Translations$dataFiles$en {
	_Translations$dataFiles$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get downloading => 'Lade herunter…';
	@override String get upToDate => 'Bereits auf dem neuesten Stand';
	@override String downloadFailedTitle({required Object name}) => '${name} konnte nicht heruntergeladen werden';
	@override String get downloadFailedWebHint => 'Das könnte ein Netzwerkproblem sein, oder der Host dieses Links unterstützt keine direkten Downloads aus einem Webbrowser. Versuche es mit der Desktop- oder Mobil-App oder mit einem anderen Speicherort für die Datei.';
	@override String get downloadTimedOut => 'Der Server hat zu lange für die Antwort gebraucht. Versuche es später erneut.';
	@override String downloadServerError({required Object host, required Object status}) => '${host} hat mit einem Fehler geantwortet (HTTP ${status}). Versuche es später erneut.';
	@override String downloadNotAvailable({required Object host, required Object status}) => '${host} konnte diese Datei nicht bereitstellen (HTTP ${status}). Prüfe, ob ihre Adresse noch stimmt.';
	@override String downloadRefused({required Object host}) => '${host} ist keine Adresse, von der diese Erweiterung herunterladen darf.';
	@override String downloadNotADatabase({required Object host}) => '${host} hat mit etwas anderem als der Datei geantwortet – oft ist das die Anmeldeseite eines WLANs. Versuche es erneut, sobald du online bist.';
	@override String n1mmHistoryNoMatch({required Object stem}) => 'N1MM hat keine Call-History-Datei für ${stem}.';
	@override String n1mmHistoryUnavailable({required Object stem}) => 'Der Download der N1MM-Call-History für ${stem} hat nicht funktioniert. Versuche es später erneut.';
	@override String processingFailedTitle({required Object name}) => '${name} konnte nicht verarbeitet werden';
	@override String importTooSmall({required Object imported, required Object existing}) => 'Der Download enthielt nur ${imported} der ${existing} Einträge auf diesem Gerät, daher wurden die fehlenden behalten. Eine Aktualisierung unter Einstellungen › Offline-Daten übernimmt ihn trotzdem.';
	@override String importedRecords({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} Eintrag für ${label} importiert.',
		other: '${count} Einträge für ${label} importiert.',
	);
	@override String importedData({required Object label}) => 'Daten für ${label} importiert.';
	@override String get cleanedUpTitle => 'Erweiterungsdaten bereinigt';
	@override String removedData({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Daten für ${count} Datendatei von nicht mehr installierten Erweiterungen entfernt.',
		other: 'Daten für ${count} Datendateien von nicht mehr installierten Erweiterungen entfernt.',
	);
	@override String recordsProgress({required Object end, required Object total}) => '${end} / ${total} Einträge';
	@override String recordsSoFar({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} Eintrag',
		other: '${count} Einträge',
	);
	@override String get definitionUnavailable => 'Die Quelle der Datei hat keine Definition geliefert – ihre Erweiterung startet vielleicht gerade neu oder ist falsch konfiguriert. Versuche es gleich noch einmal.';
}

// Path: updates
class _Translations$updates$de extends Translations$updates$en {
	_Translations$updates$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get updateAvailable => 'Update verfügbar';
	@override String newVersionAvailable({required Object version}) => 'Eine neue Version (${version}) ist verfügbar.';
	@override String get getIt => 'Holen';
	@override String get ok => 'OK';
	@override String get updateReady => 'Update bereit';
	@override String get restartToApply => 'Ein Update wurde heruntergeladen. Starte neu, um es anzuwenden.';
	@override String get appliesNextLaunch => 'Ein Update wurde heruntergeladen. Es wird beim nächsten Öffnen der App angewendet.';
	@override String get restartNow => 'Jetzt neu starten';
	@override String get reloadToUpdate => 'Eine neuere Version dieser Seite ist verfügbar. Lade die Seite neu, um sie zu erhalten.';
	@override String get reloadNow => 'Jetzt neu laden';
	@override String get checkForUpdates => 'Suche nach Updates';
	@override String get checkingForUpdates => 'Überprüfe auf Updates…';
	@override String get upToDate => 'Auf dem neuesten Stand';
	@override String get checkFailed => 'Es konnte nicht nach Updates gesucht werden';
	@override String get automaticChecks => 'Automatisch suchen';
	@override String get automaticChecksDescription => 'Sucht im Hintergrund nach neuen Versionen, ab dem nächsten Start der App';
}

// Path: extensionService
class _Translations$extensionService$de extends Translations$extensionService$en {
	_Translations$extensionService$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get runtimeNotReady => 'Laufzeitumgebung für Erweiterungen nicht bereit.';
	@override String testFailed({required Object error}) => 'Test fehlgeschlagen: ${error}';
	@override String connectedAs({required Object identity}) => 'Verbunden als ${identity}';
	@override String get invalidFieldConfiguration => 'Ungültige Feldkonfiguration';
	@override String get invalidValue => 'Ungültiger Wert';
	@override String validationError({required Object error}) => 'Validierungsfehler: ${error}';
	@override String actionFailed({required Object error}) => 'Aktion fehlgeschlagen: ${error}';
	@override String get commandFailed => 'Der Befehl konnte nicht ausgeführt werden';
	@override String commandMayNotChangeSettings({required Object name}) => '${name} darf keine Einstellungen ändern: Das wurde bei der Installation nicht angefragt';
	@override String commandMayNotControlRadio({required Object name}) => '${name} darf das Funkgerät nicht steuern: Das wurde bei der Installation nicht angefragt';
	@override String commandDeveloperOnly({required Object name}) => '${name} darf das nicht ausführen: Das ist einer der eigenen Entwicklerbefehle der App';
	@override String changedSetting({required Object name, required Object setting, required Object value}) => '${name} hat ${setting} auf ${value} gesetzt';
	@override String switchedLayout({required Object name, required Object layout}) => '${name} hat zum Layout ${layout} gewechselt';
	@override String addedLayout({required Object name, required Object layout}) => '${name} hat das Layout ${layout} hinzugefügt';
	@override String changedLayout({required Object name, required Object layout}) => '${name} hat das Layout ${layout} geändert';
	@override String removedLayout({required Object name, required Object layout}) => '${name} hat das Layout ${layout} entfernt';
	@override String changedTheme({required Object name}) => '${name} hat die Farben geändert';
	@override String restoredTheme({required Object name}) => '${name} hat deine Farben wiederhergestellt';
	@override String settingChangeFailed({required Object name}) => '${name} konnte eine Einstellung nicht ändern';
	@override String layoutChangeFailed({required Object name}) => '${name} konnte die Layouts nicht ändern';
	@override String themeChangeFailed({required Object name}) => '${name} konnte die Farben nicht ändern';
	@override String commandDescribeBy({required Object describe, required Object extension}) => '${describe} · ${extension}';
	@override String get reportUnavailable => 'Berichte können gerade nicht gesendet werden';
	@override String get stashUnavailable => 'Ham2K File Stash ist gerade nicht erreichbar';
	@override String activitySearchSourcesFailed({required Object names}) => 'Keine Antwort von ${names} auf die Aktivitätssuche, daher fehlen möglicherweise einige Ergebnisse.';
	@override String get activitySearchSomeSourcesFailed => 'Einige Aktivitäts-Erweiterungen haben auf die Suche nicht geantwortet, daher fehlen möglicherweise einige Ergebnisse.';
	@override String timersSuspendedBudget({required Object name}) => '${name} hat zu viel Zeit in den eigenen Timern verbraucht. Sie bleiben angehalten, bis die Erweiterungen neu starten.';
	@override String timersSuspendedFailures({required Object name}) => 'Die Timer von ${name} sind wiederholt fehlgeschlagen. Sie bleiben angehalten, bis die Erweiterungen neu starten.';
	@override String timersSuspendedInterrupted({required Object name}) => '${name} ist in einem Timer hängen geblieben. Die Timer dieser Erweiterung bleiben angehalten, bis die Erweiterungen neu starten.';
}

// Path: gpsFollower
class _Translations$gpsFollower$de extends Translations$gpsFollower$en {
	_Translations$gpsFollower$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get noPermissionTitle => 'Live-GPS-Standort ist pausiert';
	@override String get noPermission => 'Der Standort dieses Geräts kann nicht ermittelt werden. Erlaube den Standortzugriff, damit der Betriebsort live bleibt.';
}

// Path: operationLocationScreen
class _Translations$operationLocationScreen$de extends Translations$operationLocationScreen$en {
	_Translations$operationLocationScreen$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Betriebsort';
	@override String get selectedLocation => 'Ausgewählter Ort';
	@override String get gridSquare => 'Maidenhead Grid Square Locator';
	@override String get gridInvalid => 'Benötigt 4, 6, 8 oder 10 Zeichen, z.B. FN31pr';
	@override String get suggestedLocations => 'Vorgeschlagene Orte';
	@override String get deviceGps => 'Geräte-GPS';
	@override String peerGps({required Object device}) => 'GPS von ${device}';
	@override String receiverGps({required Object receiver}) => 'GPS von ${receiver}';
	@override String get liveGps => 'Live-GPS-Standort';
	@override String liveGpsNow({required Object grid}) => 'Jetzt ${grid} – wird alle 5 Minuten aktualisiert';
	@override String get locating => 'Ermittle Standort…';
	@override String get gpsUnavailable => 'Standort nicht verfügbar';
	@override String get permissionDenied => 'Standortberechtigung verweigert';
	@override String get permissionBlocked => 'Standortberechtigung blockiert';
	@override String get moreDetails => 'Weitere Details';
	@override String get stateOrProvince => 'Bundesland oder Provinz (optional)';
	@override String get controlsUnavailableTitle => 'Aktivitätssteuerungen nicht verfügbar';
	@override String get controlsUnavailableReason => 'Diese Referenzen sind weiterhin nutzbar; nur ihre Aktivitäten waren nicht erreichbar.';
	@override String get controlsUnavailableRetry => 'Erneut versuchen';
	@override String get county => 'Landkreis (optional)';
}

// Path: versionLabel
class _Translations$versionLabel$de extends Translations$versionLabel$en {
	_Translations$versionLabel$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String version({required Object version}) => 'Version ${version}';
	@override String patch({required Object patch}) => 'Patch ${patch}';
	@override String build({required Object build}) => 'Build ${build}';
}

// Path: notices
class _Translations$notices$de extends Translations$notices$en {
	_Translations$notices$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get emptyHistory => 'Noch keine Hinweise';
	@override String get webStorageInMemory => 'Dieser Browser konnte keinen dauerhaften Speicher bereitstellen – das Log liegt nur im Arbeitsspeicher und geht VERLOREN, wenn dieser Tab geschlossen wird. Verwende eine aktuelle Version von Chrome, Firefox, Safari oder Edge.';
	@override String get webStorageUnreliable => 'Dieser Browser verwendet einen Ersatzspeicher, der mit mehreren Tabs nicht sicher ist – lass nur einen einzigen Tab offen und lass den Sync eingeschaltet.';
	@override String get logFromNewerBuildTitle => 'Dieses Log braucht eine neuere Version';
	@override String logFromNewerBuild({required Object storage, required Object understood, required Object location}) => 'Dein Log wurde von einer neueren Version dieser App geschrieben (Speicherversion ${storage}; diese hier versteht ${understood}), daher kann es nicht geöffnet werden, und neue Kontakte werden nicht gespeichert. Installiere wieder die neuere Version – oder, falls du diesen Build ausführen wolltest, lass ihn einen anderen Datenordner verwenden. Das Log liegt in ${location}';
	@override String logFromNewerBuildNoLocation({required Object storage, required Object understood}) => 'Dein Log wurde von einer neueren Version dieser App geschrieben (Speicherversion ${storage}; diese hier versteht ${understood}), daher kann es nicht geöffnet werden, und neue Kontakte werden nicht gespeichert. Öffne dieses Log stattdessen mit der neueren Version.';
	@override String get uncleanQuit => 'Diese App wurde beim letzten Mal geschlossen, bevor sie fertig gespeichert hatte, daher fehlen möglicherweise deine letzten Änderungen.';
	@override String get unfinishedImportTitle => 'Ein Import wurde nicht abgeschlossen';
	@override String unfinishedImport({required Object filename, required Object total}) => 'Diese App wurde geschlossen, bevor der Import von ${filename} abgeschlossen war, daher fehlen möglicherweise einige der ${total} Kontakte. Importiere die Datei erneut, um den Rest hinzuzufügen: Die Kontakte, die schon im Log sind, werden erkannt und nicht doppelt hinzugefügt.';
	@override String get quitDuringImportTitle => 'Ein Import läuft noch';
	@override String quitDuringImport({required Object filename, required Object written, required Object total}) => '${filename} wird noch importiert (${written} von ${total} Kontakten). Wenn du die App jetzt beendest, bricht der Import an dieser Stelle ab.';
	@override String get quitDuringImportKeep => 'Weiter importieren';
	@override String get quitDuringImportQuit => 'Trotzdem beenden';
	@override String get preferencesRestoredTitle => 'Einstellungen aus einer Sicherung wiederhergestellt';
	@override String get preferencesRestored => 'Die Einstellungsdatei konnte nicht gelesen werden, daher hat die App die letzte intakte Kopie wiederhergestellt. Was du in deiner letzten Sitzung geändert hast, musst du möglicherweise erneut einstellen. Die unlesbare Datei liegt weiterhin daneben, unter dem Namen shared_preferences.corrupt-….json.';
	@override String get preferencesResetTitle => 'Einstellungen zurückgesetzt';
	@override String get preferencesReset => 'Die Einstellungsdatei konnte nicht gelesen werden, und es gab keine Sicherung, auf die zurückgegriffen werden konnte, daher ist die App mit ihren Standardwerten gestartet. Die unlesbare Datei liegt weiterhin im Datenordner der App, unter dem Namen shared_preferences.corrupt-….json.';
	@override String autoConnectHeldTitle({required Object name}) => '${name} wurde nicht automatisch verbunden';
	@override String autoConnectHeld({required Object name}) => 'Diese App hat beim letzten Verbindungsaufbau zu ${name} nicht mehr reagiert, daher hat sie es diesmal gelassen, statt das erneut zu riskieren. Prüfe, ob das Funkgerät eingeschaltet und das Kabel eingesteckt ist, und drücke dann in den Einstellungen bei diesem Funkgerät auf Verbinden.';
	@override String get keychainMoveTitle => 'Einige Passwörter konnten nicht verschoben werden';
	@override String get keychainMove => 'Ham2K Power Logger bewahrt Passwörter und Anmeldungen jetzt unter eigenem Namen im Schlüsselbund auf, aber einige von deinen konnten noch nicht dorthin verschoben werden. Bis du dich entscheidest, werden sie weiter dort verwendet, wo sie sind. Wähle „Erneut versuchen“ für einen neuen Versuch – macOS fragt dich möglicherweise nach dem Passwort deines Schlüsselbunds „Anmeldung“ – oder fahre ohne sie fort und gib sie dort, wo sie gebraucht werden, erneut ein.';
	@override String get keychainMoveRetry => 'Erneut versuchen';
	@override String get keychainMoveContinue => 'Ohne sie fortfahren';
	@override String get syncAccountReplacedTitle => 'Dieser Mac synchronisiert mit einem neuen Konto';
	@override String so2rSplit({required Object radio}) => 'Funkgerät ${radio} arbeitet unter SO2R im Split.';
	@override String get so2rSplitEnd => 'Split beenden';
	@override String syncAccountReplaced({required Object account, required Object previous}) => 'Die App konnte die Sync-Identität dieses Macs nicht mitnehmen, als sie ihre Passwörter im Schlüsselbund verschoben hat, daher hat der Sync-Server ihm ein neues Konto (#${account}) zugewiesen, und dein Log wird jetzt dorthin synchronisiert. Um stattdessen mit deinem bisherigen Konto (#${previous}) zu synchronisieren, verknüpfe diesen Mac in den Sync-Einstellungen erneut damit.';
}

// Path: syncAccount
class _Translations$syncAccount$de extends Translations$syncAccount$en {
	_Translations$syncAccount$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String anonymous({required Object id}) => 'Anonymes Konto (#${id})';
	@override String pendingConfirmation({required Object email}) => '${email} (Bestätigung ausstehend)';
	@override String pendingConfirmationWithId({required Object email, required Object id}) => '${email} (Bestätigung ausstehend - #${id})';
}

// Path: deepLink
class _Translations$deepLink$de extends Translations$deepLink$en {
	_Translations$deepLink$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get needsAnOperation => 'Starte zuerst einen Betrieb und sende diesen Kontakt dann erneut';
	@override String get waitingInOperation => 'Dieser Kontakt wartet im Betrieb hinter diesem Bildschirm';
	@override String get waitingInChasing => 'Dieser Kontakt wartet in der Jagd, hinter diesem Bildschirm';
	@override String unknownActivities({required Object refs}) => 'Dieses Gerät hat keine Aktivität für ${refs}, daher wurden diese Referenzen weggelassen';
	@override String activitiesUnavailable({required Object refs}) => 'Deine Aktivitäten waren nicht erreichbar, daher wurde ${refs} weggelassen – versuche es noch einmal mit dem Link';
	@override String askTitle({required Object sender}) => 'Link von ${sender}';
	@override String get askTitleUnknown => 'Link von einer anderen App';
	@override String askTune({required Object where}) => 'Funkgerät auf ${where} abstimmen?';
	@override String askQso({required Object calls}) => 'Felder für einen Kontakt mit ${calls} ausfüllen?';
	@override String askQsoTuned({required Object calls, required Object where}) => 'Felder für einen Kontakt mit ${calls} ausfüllen und Funkgerät auf ${where} abstimmen?';
	@override String askOperation({required Object refs}) => 'Betrieb für ${refs} öffnen und bei Bedarf einen neuen starten?';
	@override String get askJoin => 'Beitritt zum geteilten Betrieb anfragen, zu dem dieser Link gehört?';
	@override String askRemember({required Object sender}) => 'Bei Links von ${sender} nicht mehr fragen';
	@override String get askRememberUnknown => 'Bei Links von anderen Apps nicht mehr fragen';
	@override String get allow => 'Erlauben';
	@override String get deny => 'Ablehnen';
}

// Path: confirmDevice
class _Translations$confirmDevice$de extends Translations$confirmDevice$en {
	_Translations$confirmDevice$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gerät bestätigen';
	@override String get codePrompt => 'Gib den Code ein, der auf dem Gerät angezeigt wird, das diesem Konto beitreten möchte.';
	@override String get code => 'Code';
	@override String get lookUp => 'Nachschlagen';
	@override String get codeNotFound => 'Keine Anfrage passt zu diesem Code. Codes laufen nach 10 Minuten ab – lass dir vom anderen Gerät einen neuen anzeigen.';
	@override String get linkExpired => 'Dieser Link ist abgelaufen. Lass das andere Gerät einen neuen QR-Code anzeigen.';
	@override String areYouSure({required Object device}) => 'Soll ${device} mit diesem Konto verknüpft werden?';
	@override String get unnamedDevice => 'ein unbenanntes Gerät';
	@override String get grantWarning => 'Es kann dann jeden Betrieb und jedes QSO in diesem Konto lesen und ändern.';
	@override String get needsSyncTitle => 'Dieses Gerät synchronisiert noch nicht';
	@override String get needsSyncText => 'Schalte den Sync mit Ham2K Log Filer ein und verknüpfe dieses Gerät mit einem Konto, bevor es ein weiteres Gerät aufnehmen kann.';
	@override String get malformedRequest => 'Der Sync-Server hat eine Anfrage gesendet, die diese App nicht lesen konnte. Lass es das andere Gerät erneut versuchen.';
	@override String get linkIt => 'Gerät verknüpfen';
}

// Path: switchAccounts
class _Translations$switchAccounts$de extends Translations$switchAccounts$en {
	_Translations$switchAccounts$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get noAccountDetails => 'Noch keine Kontodetails';
	@override String get currentAccount => 'Aktuelles Konto';
	@override String get otherAccounts => 'Andere Konten';
	@override String get linkToAnother => 'Mit einem anderen Konto verknüpfen';
	@override String get linkWithSibling => 'Mit anderer Ham2K-App verknüpfen';
	@override String get linkWithPolo => 'Mit Konto der älteren Version verknüpfen';
	@override String get linkWithSiblingDescription => 'Du hast eine weitere Ham2K-App installiert. Verknüpfe mit dem Konto, das dort verwendet wird.';
	@override String siblingPrompt({required Object app}) => 'Bestätige die Anfrage in ${app} und komm dann hierher zurück.';
	@override String openSiblingAgain({required Object app}) => '${app} erneut öffnen';
	@override String get siblingNoGrant => 'Hat nicht geklappt? Öffne sie erneut oder geh zurück und verknüpfe auf andere Weise.';
	@override String siblingOpenFailed({required Object app}) => '${app} konnte nicht geöffnet werden.';
	@override String siblingLinkRenewed({required Object app}) => 'Der Link ist abgelaufen, und ein neuer ist bereit – öffne ${app} erneut.';
	@override String get tryAgain => 'Erneut versuchen';
	@override String get linkWithQr => 'Mit QR-Code verknüpfen';
	@override String get linkWithQrDescription => 'Scanne ihn mit einem Gerät, das das Konto bereits verwendet';
	@override String get linkWithEmail => 'Mit E-Mail-Adresse verknüpfen';
	@override String get linkWithEmailDescription => 'Bestätige mit einem Code oder einem E-Mail-Link';
	@override String get enterEmailPrompt => 'Gib die E-Mail-Adresse des Kontos ein, das dieses Gerät verwenden soll.';
	@override String get emailAddress => 'E-Mail-Adresse';
	@override String get linkAccount => 'Konto verknüpfen';
	@override String get copiedCode => 'Code in die Zwischenablage kopiert';
	@override String get copyCode => 'Code kopieren';
	@override String codePrompt({required Object email}) => 'Öffne die Ham2K-App auf einem Gerät, das bereits mit ${email} verknüpft ist, und gib diesen Code ein, um die Anfrage zu bestätigen:';
	@override String get waitingForConfirmation => 'Warte auf Bestätigung…';
	@override String get sendEmailInstead => 'Stattdessen eine Bestätigungs-E-Mail senden';
	@override String emailSent({required Object email}) => 'Eine E-Mail wurde an ${email} gesendet. Öffne sie und bestätige die Anfrage, um dieses Gerät zu verknüpfen.';
	@override String get resendEmail => 'E-Mail erneut senden';
	@override String get qrPrompt => 'Scanne diesen QR-Code mit einem Gerät, das bereits mit dem gewünschten Konto verknüpft ist – zum Beispiel mit einer Ham2K-App auf deinem Handy.';
	@override String get serverUnreachable => 'Der Sync-Server konnte nicht erreicht werden. Versuche es später erneut.';
	@override String get emailRequired => 'Gib zum Verknüpfen eine E-Mail-Adresse ein.';
	@override String noAccountForEmail({required Object email}) => 'Kein Konto für ${email} gefunden.';
	@override String serverRejected({required Object error}) => 'Der Sync-Server hat die Anfrage abgelehnt: ${error}';
	@override String get noLinkCode => 'Der Sync-Server hat keinen Verknüpfungscode zurückgegeben. Versuche es später erneut.';
	@override String get noConfirmationCode => 'Der Sync-Server hat keinen Bestätigungscode gesendet. Versuche es später erneut.';
	@override String get switchNotAccepted => 'Dieses Konto hat den Wechsel nicht angenommen. Versuche stattdessen, es mit einer E-Mail-Adresse zu verknüpfen.';
	@override String get requestFailed => 'Bei der Kommunikation mit dem Sync-Server ist etwas schiefgelaufen. Versuche es später erneut.';
	@override String qsoCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} QSO',
		other: '${count} QSOs',
	);
	@override String operationCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} Betrieb',
		other: '${count} Betriebe',
	);
}

// Path: qsonImport
class _Translations$qsonImport$de extends Translations$qsonImport$en {
	_Translations$qsonImport$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'QSON-Betrieb importieren';
	@override String get description => 'Neuen Betrieb aus einer QSON-Datei erstellen, wie sie der Entwicklermodus hier oder in PoLo exportiert.';
	@override String importing({required Object filename}) => 'Importiere ${filename}…';
	@override String failed({required Object filename, required Object error}) => '${filename} konnte nicht importiert werden: ${error}';
	@override String pickerFailed({required Object error}) => 'Es konnte keine Datei zum Importieren geöffnet werden: ${error}';
	@override String notUtf8({required Object filename}) => '${filename} ist kein UTF-8-Text, also keine QSON-Datei';
	@override String notJson({required Object filename}) => '${filename} ist keine JSON-Datei, also keine QSON-Datei';
	@override String notOperation({required Object filename}) => '${filename} enthält keinen QSON-Betrieb';
	@override String get busy => 'Ein Import läuft bereits. Warte, bis er fertig ist, bevor du einen weiteren startest.';
}

// Path: adifImport
class _Translations$adifImport$de extends Translations$adifImport$en {
	_Translations$adifImport$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'QSOs aus ADIF importieren';
	@override String reading({required Object filename}) => 'Lese ${filename}…';
	@override String comparing({required Object filename}) => 'Vergleiche ${filename} mit früheren Importen…';
	@override String totalInFile({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} Eintrag',
		other: '${formatted} Einträge',
	);
	@override String totalInFileUnique({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${total} Einträge, ${unique} eindeutiges QSO',
		other: '${total} Einträge, ${unique} eindeutige QSOs',
	);
	@override String alreadyLogged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} bereits in deinem Log',
		other: '${formatted} bereits in deinem Log',
	);
	@override String importedBefore({required Object date}) => 'Diese Datei wurde bereits am ${date} importiert';
	@override String get downloadCopy => 'Herunterladen';
	@override String copyUnavailable({required Object filename}) => 'Die Kopie von ${filename} konnte nicht heruntergeladen werden.';
	@override String noCopyKept({required Object filename}) => 'Es wird keine Kopie von ${filename} aufbewahrt.';
	@override String copySaved({required Object location}) => 'Unter ${location} gespeichert';
	@override String copySavedNamed({required Object names}) => '${names} gespeichert';
	@override String deletedSkipped({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} aus deinem Log gelöscht, daher nicht erneut importiert',
		other: '${formatted} aus deinem Log gelöscht, daher nicht erneut importiert',
	);
	@override String stationCallTitle({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Bei ${count} QSO fehlt die Angabe, mit welchem Rufzeichen es geführt wurde',
		other: 'Bei ${formatted} QSOs fehlt die Angabe, mit welchem Rufzeichen sie geführt wurden',
	);
	@override String get stationCallLabel => 'Importieren als';
	@override String get stationCallConfirm => 'Fortfahren';
	@override String willImport({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} wird importiert',
		other: '${formatted} werden importiert',
	);
	@override String newContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} neuer Kontakt',
		other: '${formatted} neue Kontakte',
	);
	@override String merging({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} wird mit einem vorhandenen Kontakt zusammengeführt',
		other: '${formatted} werden mit vorhandenen Kontakten zusammengeführt',
	);
	@override String get showChanges => 'Änderungen anzeigen';
	@override String get hideChanges => 'Änderungen ausblenden';
	@override String replacedValue({required Object field, required Object was, required Object now}) => '${field}: ${was} → ${now}';
	@override String get emptyValue => '(leer)';
	@override String filledFields({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} leeres Feld ausgefüllt',
		other: '${formatted} leere Felder ausgefüllt',
	);
	@override String moreContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'und ${count} weiterer Kontakt',
		other: 'und ${formatted} weitere Kontakte',
	);
	@override String get noReplacements => 'Nichts in deinem Log wird ersetzt';
	@override String unusable({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} kann nicht importiert werden (kein Rufzeichen)',
		other: '${formatted} können nicht importiert werden (kein Rufzeichen)',
	);
	@override String flagged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} sollte genauer geprüft werden',
		other: '${formatted} sollten genauer geprüft werden',
	);
	@override String missingRefs({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Referenzen und Bestätigungen konnten für ${count} Kontakt nicht gelesen werden',
		other: 'Referenzen und Bestätigungen konnten für ${formatted} Kontakte nicht gelesen werden',
	);
	@override String partialRefs({required num count, required Object programs, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Referenzen oder Bestätigungen von ${programs} sind für ${count} Kontakt möglicherweise unvollständig',
		other: 'Referenzen oder Bestätigungen von ${programs} sind für ${formatted} Kontakte möglicherweise unvollständig',
	);
	@override String get stackingTypesUnknown => 'Zusammengeführte Kontakte können eine Referenz verlieren – die Aktivitäten konnten nicht angeben, welche Typen sich kombinieren lassen. Brich ab und versuche es erneut, um das zu vermeiden.';
	@override String get nothingToImport => 'Nichts in dieser Datei kann importiert werden';
	@override String get confirm => 'Import';
	@override String importing({required Object filename}) => 'Importiere ${filename}…';
	@override String imported({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} Kontakt aus ${filename} importiert',
		other: '${formatted} Kontakte aus ${filename} importiert',
	);
	@override String failed({required Object filename, required Object error}) => '${filename} konnte nicht importiert werden: ${error}';
	@override String notAdif({required Object filename}) => '${filename} sieht nicht wie eine ADIF-Datei aus';
	@override String get needsManage => 'Nur der Eigentümer oder ein Verwalter dieses geteilten Betriebs kann Dateien dorthin importieren';
	@override String get needsAccountManage => 'Nur der Eigentümer oder ein Verwalter dieses Kontos kann Dateien dorthin importieren';
	@override String stationWarning({required Object calls, required Object station}) => 'Warnung: Diese ADIF-Datei enthält QSOs von ${calls}, sie werden aber als ${station} importiert, wenn du fortfährst.';
	@override String get stationCallJoin => ' und ';
	@override String noDate({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} hat kein Datum und kann nicht importiert werden',
		other: '${formatted} haben kein Datum und können nicht importiert werden',
	);
	@override String activationFound({required Object refs}) => 'Diese Datei enthält eine Aktivierung von ${refs}.';
	@override String get addActivation => 'Zu diesem Betrieb hinzufügen';
	@override String recordFailed({required Object filename}) => 'Der Vermerk über den Import von ${filename} konnte nicht gespeichert werden, daher wird bei einem erneuten Import nicht angezeigt, dass die Datei schon einmal importiert wurde.';
	@override String shortfall({required Object written, required Object planned}) => 'Nur ${written} von ${planned} konnten übernommen werden – das Log hat sich geändert, während du dich entschieden hast.';
	@override String get busy => 'Ein Import läuft bereits. Warte, bis er fertig ist, bevor du einen weiteren startest.';
	@override String tooMany({required Object filename, required Object limit}) => '${filename} enthält mehr als ${limit} QSOs, das Maximum, das ein Betrieb auf einmal importieren kann.';
	@override String tooManyDeveloper({required Object filename, required Object limit}) => '${filename} enthält mehr als ${limit} QSOs. Der ADIF-Import in einen Betrieb ist dafür gedacht, ein paar QSOs hinzuzufügen, nicht ein großes Log einzulesen – nutze dafür die Logs-Ansicht. Im Entwicklermodus kannst du die Datei trotzdem importieren, wenn du dir sicher bist.';
	@override String get importAnyway => 'Trotzdem importieren';
}

// Path: offline
class _Translations$offline$de extends Translations$offline$en {
	_Translations$offline$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get statusOffline => 'Internet: OFFLINE';
	@override String get statusOnline => 'Internet: verbunden';
	@override String get noRoute => 'Überhaupt keine Netzwerkverbindung.';
	@override String get unreachable => 'Das Netzwerk steht, aber kein Server antwortet – oft ein Zeichen für eine Anmeldeseite, die in einem Browser wartet.';
	@override String get reachable => 'Alle Dienste antworten wie erwartet.';
	@override String get whatStops => 'Abfragen, Spots und Datendateien sind pausiert. Logging und Sync mit Geräten in der Nähe nicht.';
	@override String get servicesTitle => 'Dienste';
	@override String get noServices => 'Noch hat sich kein Dienst gemeldet.';
	@override String lastSuccess({required Object when}) => 'Zuletzt vor ${when} geantwortet';
	@override String get neverSucceeded => 'Hat noch nicht geantwortet';
	@override String nextAttempt({required Object when}) => 'Nächster Versuch in ${when}';
	@override String get nextAttemptNow => 'Nächster Versuch fällig';
	@override String get retry => 'Jetzt erneut versuchen';
	@override String get retrying => 'Versuche…';
	@override String get retryReached => 'Wieder online.';
	@override String get retryUnreachable => 'Immer noch keine Antwort.';
	@override String get retryNotAttempted => 'Gerade nichts zu senden.';
	@override String get retryThrottled => 'Gerade erst versucht – einen Moment Geduld.';
	@override String get retryDisabled => 'Sync ist ausgeschaltet, daher gibt es nichts, womit geprüft werden kann.';
	@override String get syncService => 'Ham2K LoFi Sync';
	@override String get retryInFlight => 'Versuche es bereits – einen Moment.';
}

// Path: exportSettings
class _Translations$exportSettings$de extends Translations$exportSettings$en {
	_Translations$exportSettings$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get defaultsDescription => 'Grundeinstellungen für alle Exporte, mit getrennten Dateinamen- und Titelvorlagen für Referenzaktivitäten und andere Aktivitäten. Jede Exportart kann eigene Standardwerte oder benutzerdefinierte Einstellungen mitbringen.';
	@override String get referenceActivities => 'Referenzaktivitäten';
	@override String get otherActivities => 'Andere Aktivitäten';
	@override String get adifFields => 'ADIF-Felder';
	@override String get loadFailed => 'Exporteinstellungen konnten nicht geladen werden.';
	@override String get retry => 'Erneut versuchen';
	@override String get compactFileNamesDescriptionOn => 'Kompakte Dateinamen werden verwendet, z.B. N0CALL@US-1234-20260715.adi.';
	@override String get compactFileNamesDescriptionOff => 'Beschreibende Dateinamen werden verwendet, z.B. 2026-07-15 N0CALL at US-1234.adi.';
	@override String get includePrivateDataDescriptionOn => 'Namen, Adressen, E-Mails, Notizen und genaue Standorte werden in ADIF-Dateien aufgenommen.';
	@override String get includePrivateDataDescriptionOff => 'Namen, Adressen, E-Mails und Notizen werden weggelassen; Standorte werden auf 6-stellige Grids begrenzt.';
	@override String get includeLookupDataDescriptionOn => 'Informationen von Rufzeichen-Nachschlagediensten werden aufgenommen.';
	@override String get includeLookupDataDescriptionOff => 'Informationen von Rufzeichen-Nachschlagediensten werden weggelassen; manuell eingegebene Werte bleiben erhalten.';
	@override String get customTemplatesDescriptionOn => 'Deine eigenen Vorlagen sind aktiv und können unten bearbeitet werden.';
	@override String get customTemplatesDescriptionOff => 'Standardvorlagen sind aktiv. Deine eigenen Vorlagen bleiben für später erhalten.';
	@override String get type => 'Exportart';
	@override String get defaults => 'Standardwerte';
	@override String get includeLookupData => 'Abfragedaten einbeziehen';
	@override String get customTemplates => 'Eigene Vorlagen';
	@override String get filenameTemplate => 'Dateiname-Vorlage';
	@override String get compactFilenameTemplate => 'Vorlage für kompakten Dateinamen';
	@override String get titleTemplate => 'Titel-Vorlage';
	@override String get adifNotesTemplate => 'ADIF QSO Notizen';
	@override String get adifCommentTemplate => 'ADIF QSO Kommentare';
	@override String get adifQslMessageTemplate => 'ADIF QSL Nachricht';
	@override String get shared => 'Die Einstellungen gelten für jede Erweiterung, die diese Exportart verwendet.';
}

// Path: templateEditor
class _Translations$templateEditor$de extends Translations$templateEditor$en {
	_Translations$templateEditor$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get previewLabel => 'Vorschau:';
	@override String get reset => 'Zurücksetzen';
	@override String get docs => 'Doku zu Vorlagen';
	@override String get preview => 'Beispielvorschau';
	@override String get reference => 'Vorlagenreferenz';
	@override String get attributes => 'Verfügbare Attribute';
	@override String get filters => 'Filter';
	@override String get flowControl => 'Ablaufsteuerung';
	@override String get unavailable => 'Die Vorschau ist erst verfügbar, wenn die Erweiterungen bereit sind.';
	@override String get empty => '(leere Ausgabe)';
}

// Path: fileOpen
class _Translations$fileOpen$de extends Translations$fileOpen$en {
	_Translations$fileOpen$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get dropHint => 'Lege deine Datei hier ab';
	@override String chooseTitle({required Object filename}) => '${filename} öffnen';
	@override String cannotOpen({required Object filename}) => '${filename} kann nicht geöffnet werden';
	@override String get cannotOpenDetail => 'Wir erkennen den Inhalt dieser Datei nicht';
	@override String get installExtension => 'Erweiterung installieren';
	@override String get importKeyboardShortcuts => 'Als Tastenkürzelsatz importieren';
	@override String get importCwMessages => 'Als CW-Nachrichtensatz importieren';
	@override String get importVoiceMessages => 'Als Sprachnachrichtensatz importieren';
	@override String get importTheme => 'Als Design importieren';
	@override String get importIntoLogs => 'In Logs importieren';
	@override String importInto({required Object name}) => 'In ${name} importieren';
	@override String get importAsOperation => 'Als neuen Betrieb importieren';
	@override String importLayoutInto({required Object view}) => 'Als Layout für ${view} importieren';
	@override String get importChaseClaims => 'In Jagd importieren';
}

// Path: sharedOperations
class _Translations$sharedOperations$de extends Translations$sharedOperations$en {
	_Translations$sharedOperations$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get joined => 'Du bist einem geteilten Betrieb beigetreten';
	@override String joinedFor({required Object owner}) => 'Du bist einem geteilten Betrieb von ${owner} beigetreten';
	@override String get asked => 'Du hast den Beitritt angefragt. Der Eigentümer oder ein Verwalter entscheidet';
	@override String askedTo({required Object title, required Object owner}) => 'Du hast den Beitritt zu ${title} angefragt. ${owner} oder ein Verwalter entscheidet';
	@override String get unknownCode => 'Kein geteilter Betrieb hat diesen Beitrittscode';
	@override String get removed => 'Dieses Gerät wurde aus diesem Betrieb entfernt';
	@override String get rateLimited => 'Zu viele Versuche. Versuche es später erneut';
	@override String rateLimitedFor({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Zu viele Versuche. Versuche es in ${count} Minute erneut',
		other: 'Zu viele Versuche. Versuche es in ${count} Minuten erneut',
	);
	@override String get ownOperation => 'Das ist einer deiner eigenen Betriebe';
	@override String get unexpected => 'Beitritt fehlgeschlagen: Die Antwort wurde nicht verstanden';
	@override String get noAccount => 'Schalte Sync in den Einstellungen ein, um einem geteilten Betrieb beizutreten';
	@override String failed({required Object error}) => 'Beitritt fehlgeschlagen: ${error}';
	@override String get unavailable => 'Der Sync-Server konnte für den Beitritt nicht erreicht werden';
	@override String get noNearby => 'Kein Gerät in der Nähe hat diesen Beitrittscode, und der Sync-Server ist nicht erreichbar';
	@override String request({required Object call}) => '${call} möchte beitreten';
	@override String requestTo({required Object call, required Object title}) => '${call} möchte ${title} beitreten';
	@override String get requestOpen => 'Öffnen';
	@override String joinedTo({required Object title}) => 'Du bist ${title} beigetreten';
	@override String declinedFor({required Object owner}) => 'Deine Anfrage, dem geteilten Betrieb von ${owner} beizutreten, wurde abgelehnt';
	@override String get declined => 'Deine Anfrage, einem geteilten Betrieb beizutreten, wurde abgelehnt';
	@override String recoverFrom({required Object title, required Object device}) => '${title} von ${device} wiederherstellen?';
	@override String recoverAnyFrom({required Object device}) => 'Deinen geteilten Betrieb von ${device} wiederherstellen?';
	@override String get recover => 'Wiederherstellen';
	@override String get recoverLater => 'Nicht jetzt';
	@override late final _Translations$sharedOperations$proposed$de proposed = _Translations$sharedOperations$proposed$de._(_root);
	@override late final _Translations$sharedOperations$ended$de ended = _Translations$sharedOperations$ended$de._(_root);
	@override String get noAnswer => 'Das Gerät in der Nähe mit diesem Beitrittscode hat nicht geantwortet. Versuche es erneut';
	@override late final _Translations$sharedOperations$refused$de refused = _Translations$sharedOperations$refused$de._(_root);
}

// Path: diagInfo
class _Translations$diagInfo$de extends Translations$diagInfo$en {
	_Translations$diagInfo$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Diagnoseinformationen';
	@override String get gathering => 'Sammle Diagnoseinformationen…';
	@override String get copy => 'Kopieren';
	@override String get copied => 'Diagnoseinformationen in die Zwischenablage kopiert';
	@override String get send => 'An Server senden';
	@override String get sent => 'Gesendet. Vielen Dank!';
	@override String get notSent => 'Dieser Build kann keine Berichte senden. Kopiere stattdessen den Text und schick ihn uns';
	@override String get sendFailed => 'Der Bericht konnte nicht gesendet werden. Kopiere stattdessen den Text und schick ihn uns';
	@override String get offline => 'Du bist offline. Kopiere stattdessen den Text und schick ihn uns';
	@override String get copyFailed => 'Der Text konnte nicht kopiert werden. Wähle ihn stattdessen aus und kopiere ihn';
}

// Path: wrapped
class _Translations$wrapped$de extends Translations$wrapped$en {
	_Translations$wrapped$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => '${year} Wrapped';
	@override String get close => 'Wrapped schließen';
	@override String get previous => 'Vorherige Folie';
	@override String get next => 'Nächste Folie';
	@override String shareMessage({required Object year}) => 'Mein ${year} auf den Bändern, mit Ham2K Power Logger #Ham2KWrapped';
	@override String fileName({required Object year, required Object slide}) => 'wrapped-${year}-${slide}';
	@override String get shareFailed => 'Die Folie konnte nicht geteilt werden. Versuche es erneut.';
	@override String saveFailed({required Object error}) => 'Die Folie konnte nicht gespeichert werden: ${error}';
	@override String get copyFailed => 'Die Zwischenablage hat das Bild nicht angenommen. Versuche es erneut.';
	@override late final _Translations$wrapped$footer$de footer = _Translations$wrapped$footer$de._(_root);
	@override late final _Translations$wrapped$intro$de intro = _Translations$wrapped$intro$de._(_root);
	@override late final _Translations$wrapped$totals$de totals = _Translations$wrapped$totals$de._(_root);
	@override late final _Translations$wrapped$bandsModes$de bandsModes = _Translations$wrapped$bandsModes$de._(_root);
	@override late final _Translations$wrapped$activations$de activations = _Translations$wrapped$activations$de._(_root);
	@override late final _Translations$wrapped$hunting$de hunting = _Translations$wrapped$hunting$de._(_root);
	@override String programRefs({required Object program, required Object unit}) => '${program}-${unit}';
	@override late final _Translations$wrapped$programs$de programs = _Translations$wrapped$programs$de._(_root);
	@override late final _Translations$wrapped$people$de people = _Translations$wrapped$people$de._(_root);
	@override late final _Translations$wrapped$dxcc$de dxcc = _Translations$wrapped$dxcc$de._(_root);
	@override late final _Translations$wrapped$map$de map = _Translations$wrapped$map$de._(_root);
	@override late final _Translations$wrapped$distance$de distance = _Translations$wrapped$distance$de._(_root);
	@override late final _Translations$wrapped$time$de time = _Translations$wrapped$time$de._(_root);
	@override late final _Translations$wrapped$endings$de endings = _Translations$wrapped$endings$de._(_root);
	@override late final _Translations$wrapped$support$de support = _Translations$wrapped$support$de._(_root);
	@override late final _Translations$wrapped$notice$de notice = _Translations$wrapped$notice$de._(_root);
	@override late final _Translations$wrapped$settingsRow$de settingsRow = _Translations$wrapped$settingsRow$de._(_root);
}

// Path: common.list
class _Translations$common$list$de extends Translations$common$list$en {
	_Translations$common$list$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String pair({required Object first, required Object second}) => '${first} & ${second}';
	@override String more({required Object first, required Object rest}) => '${first}, ${rest}';
}

// Path: home.nav
class _Translations$home$nav$de extends Translations$home$nav$en {
	_Translations$home$nav$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get operations => 'Betriebe';
	@override String get chase => 'Jagd';
	@override String get logs => 'Logs';
	@override String get maps => 'Karten';
	@override String get settings => 'Einstellungen';
}

// Path: home.panels
class _Translations$home$panels$de extends Translations$home$panels$en {
	_Translations$home$panels$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get operations => 'Betriebsliste';
	@override String get operationsDescription => 'Deine Betriebe, die neuesten zuerst.';
	@override String get version => 'Aktuelle Version';
	@override String get versionDescription => 'Das Ham2K-Logo, der Name dieser App und der Build, den du verwendest.';
}

// Path: home.logs
class _Translations$home$logs$de extends Translations$home$logs$en {
	_Translations$home$logs$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Logs';
	@override String get titleFor => 'Logs für';
	@override String get emptyCallsigns => 'Noch keine QSOs geloggt';
	@override String emptyQsos({required Object call}) => 'Keine QSOs für ${call}';
	@override String get mapNoSelection => 'Wähle ein QSO aus, um es auf der Karte zu sehen';
	@override String get searchHint => 'Rufzeichen oder Name suchen';
	@override String get noSearchMatches => 'Keine QSOs passen zu deiner Suche';
	@override String get readFailed => 'Dieses Log konnte nicht gelesen werden';
	@override String get refreshFailed => 'Dieses Log konnte nicht aktualisiert werden und wird daher so angezeigt, wie es zuletzt gelesen wurde';
	@override String get exportStale => 'Dieses Log konnte nicht aktualisiert werden, und einem Export würde fehlen, was sich seitdem geändert hat';
	@override late final _Translations$home$logs$unreadable$de unreadable = _Translations$home$logs$unreadable$de._(_root);
	@override String get titleAll => 'Alle Logs';
	@override String get allCallsigns => 'Alle Rufzeichen';
	@override String get noOperation => 'Gehört zu keinem Betrieb';
	@override String get unsavedTitle => 'Ungespeicherte Änderungen';
	@override String get unsavedBody => 'Dieses QSO hat Änderungen, die du nicht gespeichert hast.';
	@override String get pendingDeleteBody => 'Dieses QSO ist zum Löschen markiert.';
	@override String get editGone => 'Nicht gespeichert: Dieses QSO ist nicht mehr in diesem Log.';
	@override String get discard => 'Verwerfen';
	@override late final _Translations$home$logs$sheet$de sheet = _Translations$home$logs$sheet$de._(_root);
	@override late final _Translations$home$logs$groupBy$de groupBy = _Translations$home$logs$groupBy$de._(_root);
	@override late final _Translations$home$logs$period$de period = _Translations$home$logs$period$de._(_root);
	@override late final _Translations$home$logs$periodTitle$de periodTitle = _Translations$home$logs$periodTitle$de._(_root);
	@override late final _Translations$home$logs$columns$de columns = _Translations$home$logs$columns$de._(_root);
	@override late final _Translations$home$logs$imports$de imports = _Translations$home$logs$imports$de._(_root);
	@override late final _Translations$home$logs$qsl$de qsl = _Translations$home$logs$qsl$de._(_root);
	@override late final _Translations$home$logs$panels$de panels = _Translations$home$logs$panels$de._(_root);
	@override late final _Translations$home$logs$import$de import = _Translations$home$logs$import$de._(_root);
	@override late final _Translations$home$logs$review$de review = _Translations$home$logs$review$de._(_root);
}

// Path: chase.station
class _Translations$chase$station$de extends Translations$chase$station$en {
	_Translations$chase$station$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Jagdstation';
	@override String get stationLabel => 'Station: ';
	@override String get operatorLabel => 'Op: ';
	@override String get noLocation => 'Kein Standort';
}

// Path: chase.periodInline
class _Translations$chase$periodInline$de extends Translations$chase$periodInline$en {
	_Translations$chase$periodInline$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get today => 'heute';
	@override String get thisWeek => 'diese Woche';
	@override String get last14Days => 'in den letzten 14 Tagen';
	@override String get thisMonth => 'diesen Monat';
}

// Path: chase.periodStats
class _Translations$chase$periodStats$de extends Translations$chase$periodStats$en {
	_Translations$chase$periodStats$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get today => 'Statistik für heute';
	@override String get thisWeek => 'Statistik für diese Woche';
	@override String get last14Days => 'Statistik der letzten 14 Tage';
	@override String get thisMonth => 'Statistik für diesen Monat';
}

// Path: chase.period
class _Translations$chase$period$de extends Translations$chase$period$en {
	_Translations$chase$period$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get today => 'Heute';
	@override String get thisWeek => 'Diese Woche';
	@override String get last14Days => 'Letzte 14 Tage';
	@override String get thisMonth => 'Dieser Monat';
}

// Path: chase.goals
class _Translations$chase$goals$de extends Translations$chase$goals$en {
	_Translations$chase$goals$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Jagdziele';
	@override String remove({required Object name}) => '${name} nicht mehr jagen';
	@override String get extensionsTitle => 'Weitere Jagdprogramme';
	@override String setSetting({required Object label}) => '${label} festlegen';
	@override String settingTitle({required Object program, required Object label}) => '${program} ${label}';
	@override String invalidGrid({required Object grid}) => '${grid} ist kein gültiger Grid';
}

// Path: chase.panels
class _Translations$chase$panels$de extends Translations$chase$panels$en {
	_Translations$chase$panels$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get logging => 'QSOs';
	@override String get loggingDescription => 'Logging-Steuerungen über den im Zeitraum gejagten QSOs.';
	@override String get info => 'Info';
	@override String get infoDescription => 'Das gerade geloggte Rufzeichen oder die Statistik des Zeitraums.';
	@override String get spots => 'Spots';
	@override String get spotsDescription => 'Gespottete Stationen in der Luft, bereit zum Jagen.';
	@override String get map => 'Karte';
	@override String get mapDescription => 'Die QSOs des Zeitraums und die gerade geloggte Station.';
}

// Path: chase.claims
class _Translations$chase$claims$de extends Translations$chase$claims$en {
	_Translations$chase$claims$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get checking => 'Prüfe QSOs für die Jagd';
	@override String rebuilding({required Object program}) => 'Prüfe das Log für ${program}';
	@override String progress({required Object done, required Object total}) => '${done} von ${total} QSOs';
}

// Path: chase.notice
class _Translations$chase$notice$de extends Translations$chase$notice$en {
	_Translations$chase$notice$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String newRef({required Object program}) => 'Neu: ${program}';
	@override String newRefGuess({required Object program}) => 'Wahrscheinlich neu: ${program}';
	@override String newBand({required Object program}) => 'Neues ${program}-Band';
	@override String newBandGuess({required Object program}) => 'Wahrscheinlich neues ${program}-Band';
	@override String newMode({required Object program}) => 'Neuer ${program}-Modus';
	@override String newModeGuess({required Object program}) => 'Wahrscheinlich neuer ${program}-Modus';
	@override String unconfirmed({required Object program}) => '${program} unbestätigt';
	@override String programGuess({required Object notice}) => 'Wahrscheinlich ${notice}';
}

// Path: chase.alerts
class _Translations$chase$alerts$de extends Translations$chase$alerts$en {
	_Translations$chase$alerts$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Alarme';
	@override String get newRef => 'Neue Referenz';
	@override String get newBand => 'Neues Band';
	@override String get newMode => 'Neuer Modus';
	@override String get unconfirmed => 'Unbestätigt';
}

// Path: chase.imports
class _Translations$chase$imports$de extends Translations$chase$imports$en {
	_Translations$chase$imports$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String importFrom({required Object label}) => '${label} importieren';
	@override String pickTitle({required Object file}) => '${file} importieren als';
	@override String done({required Object count, required Object program, required Object file}) => '${count} ${program}-Einträge aus ${file} importiert';
	@override String doneSkipped({required Object count, required Object program, required Object file, required Object skipped}) => '${count} ${program}-Einträge aus ${file} importiert, ${skipped} nicht lesbare übersprungen';
	@override String nothing({required Object file, required Object program}) => '${file} enthält nichts, was ${program} importieren kann';
	@override String failed({required Object program, required Object file}) => '${program} konnte ${file} nicht lesen';
	@override String unreadable({required Object program, required Object skipped, required Object file}) => '${program} konnte keinen der ${skipped} Datensätze in ${file} lesen';
	@override String noProgram({required Object file}) => 'Kein Jagdprogramm importiert ${file}';
}

// Path: dialogs.lookupDespiteAssistance
class _Translations$dialogs$lookupDespiteAssistance$de extends Translations$dialogs$lookupDespiteAssistance$en {
	_Translations$dialogs$lookupDespiteAssistance$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Online nachschlagen?';
	@override String get body => 'Unterstützung ist für diesen Betrieb deaktiviert. „Alle QSOs nachschlagen“ nutzt für diesen einen Durchgang Online-Dienste wie QRZ.';
	@override String bodyRules({required Object rules}) => 'Unterstützung ist für diesen Betrieb deaktiviert, um die Regeln von ${rules} einzuhalten. „Alle QSOs nachschlagen“ nutzt für diesen einen Durchgang Online-Dienste wie QRZ.';
	@override String get action => 'Online nachschlagen';
}

// Path: dialogs.callChange
class _Translations$dialogs$callChange$de extends Translations$dialogs$callChange$en {
	_Translations$dialogs$callChange$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String invalidCallsign({required Object call}) => 'Ungültiges Rufzeichen: ${call}';
	@override String invalidCallsigns({required Object calls}) => 'Ungültige Rufzeichen: ${calls}';
	@override String operatorSoFar({required Object previous, required Object typed}) => 'Bisher hat ${previous} gefunkt. ${typed} wird für neue Kontakte eingetragen.';
	@override String operatorNoneSoFar({required Object typed}) => 'Bisher ist kein Operator eingetragen. ${typed} wird für neue Kontakte eingetragen.';
	@override String operatorSeveral({required Object calls, required Object typed}) => 'Dieser Betrieb hat bereits Kontakte von ${calls}. ${typed} wird nur für neue eingetragen.';
	@override String operatorRestamp({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${typed} auch als Operator des bereits geloggten Kontakts eintragen',
		other: '${typed} auch als Operator aller ${count} bereits geloggten Kontakte eintragen',
	);
	@override String get operatorSeveralStations => 'Bei mehreren Stationen in der Luft werden getrennte Operatoren nicht unterstützt';
	@override String get contactsUnreadable => 'Die Kontakte dieses Betriebs konnten nicht gelesen werden, daher wird beim Ändern eines Rufzeichens hier keine Aktualisierung angeboten';
	@override String restampFailed({required Object error}) => 'Die bereits geloggten Kontakte konnten nicht aktualisiert werden, daher wurde nichts geändert: ${error}';
	@override String restampShortfall({required Object written, required Object planned}) => '${written} von ${planned} Kontakten wurden aktualisiert – die übrigen sind nicht mehr in diesem Betrieb';
}

// Path: operation.tabs
class _Translations$operation$tabs$de extends Translations$operation$tabs$en {
	_Translations$operation$tabs$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String qsos({required Object count}) => '${count} QSOs';
	@override String get info => 'INFO';
	@override String get spots => 'SPOTS';
	@override String get map => 'KARTE';
	@override String get qsosPlain => 'QSOs';
	@override String get clock => 'Uhr';
	@override String get weather => 'Wetter';
	@override String get website => 'Website';
	@override String get remoteScreen => 'Remote-Bildschirm';
	@override String get solar => 'Solar';
	@override String get radio => 'Funkgerät';
	@override String get summaries => 'Betriebszusammenfassungen';
}

// Path: operation.positions
class _Translations$operation$positions$de extends Translations$operation$positions$en {
	_Translations$operation$positions$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get nobodyYet => 'Noch teilen keine anderen Funkplätze diesen Betrieb.';
	@override String positionLabel({required Object number}) => 'Pos: ${number}';
	@override String operatorLabel({required Object call}) => 'Op: ${call}';
	@override String get unnamedPosition => 'Anderer Funkplatz';
	@override String get thisDevice => 'Unser Funkplatz';
	@override String get nameIn => ' in ';
	@override String get panelTitle => 'Funkplätze';
	@override String get panelDescription => 'Was jeder Funkplatz, der diesen Betrieb teilt, gerade loggt.';
}

// Path: operation.lifecycle
class _Translations$operation$lifecycle$de extends Translations$operation$lifecycle$en {
	_Translations$operation$lifecycle$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get paused => 'Pausiert';
	@override String pausedFor({required Object time}) => 'Pausiert für ${time}';
	@override String get completed => 'Betrieb abgeschlossen';
	@override String get start => 'Start markieren';
	@override String get pause => 'Pausieren';
	@override String get continueOperation => 'Fortsetzen';
	@override String get restart => 'Neu starten';
	@override String get exports => 'Exporte';
	@override String get end => 'Betrieb beenden';
	@override String get moveFailed => 'Status des Betriebs konnte nicht geändert werden';
	@override String get started => 'Gestartet';
	@override String get restarted => 'Neu gestartet';
	@override String restartedAfter({required Object name, required Object time}) => '${name} nach ${time}';
	@override String get finished => 'Beendet';
	@override String finishedWith({required Object name, required Object qsos, required Object time}) => '${name}, mit ${qsos} in ${time}';
	@override String lastExportAgo({required Object time}) => 'Letzter Export\n${time}';
	@override String lastExportOn({required Object date}) => 'Letzter Export am\n${date}';
	@override String get justNow => 'gerade eben';
	@override String minutesAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'vor ${count} Minute',
		other: 'vor ${count} Minuten',
	);
	@override String hoursAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'vor ${count} Stunde',
		other: 'vor ${count} Stunden',
	);
}

// Path: operation.menu
class _Translations$operation$menu$de extends Translations$operation$menu$en {
	_Translations$operation$menu$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get showRstFields => 'RST-Felder anzeigen';
	@override String get showStateField => 'Bundesstaaten-Feld anzeigen';
	@override String get showGridField => 'Grid-Feld anzeigen';
	@override String get showOptionalFields => 'Optionale Logging-Felder anzeigen';
	@override String get includeOurExchange => 'Unseren Austausch in die Logging-Felder aufnehmen';
	@override String get showDeletedQsos => 'Gelöschte QSOs anzeigen';
	@override String get showDeletedOps => 'Gelöschte Betriebe anzeigen';
	@override String get showQsoNumbers => 'QSO-Nummern anzeigen';
	@override String get lookupAllQsos => 'Alle QSOs nachschlagen';
	@override String get loggingSettingsTitle => 'Logging-Einstellungen';
	@override String get actionsSection => 'Aktionen';
}

// Path: operation.layout
class _Translations$operation$layout$de extends Translations$operation$layout$en {
	_Translations$operation$layout$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Panel hinzufügen';
	@override String get availableSection => 'Verfügbare Panels';
	@override String panelSettings({required Object panel}) => 'Einstellungen für ${panel}';
	@override String get panelSettingsAction => 'Panel-Einstellungen';
	@override String get panelImportFile => 'Aus Datei importieren…';
	@override String get panelExportFile => 'In Datei exportieren…';
	@override String panelFileSaved({required Object location}) => 'Unter ${location} gespeichert';
	@override String panelFileFailed({required Object error}) => 'Datei konnte nicht gespeichert werden: ${error}';
	@override String panelFileUnreadable({required Object error}) => 'Diese Datei konnte nicht gelesen werden: ${error}';
	@override String panelImportFailed({required Object panel}) => '${panel} konnte diese Datei nicht übernehmen';
	@override String panelMenuFailed({required Object panel, required Object entry}) => '${panel} konnte ${entry} nicht ausführen';
	@override String panelSettingsFailed({required Object panel}) => '${panel} konnte die Einstellungen nicht behalten';
	@override String get viewName => 'Betriebsansicht';
	@override String get viewOptions => 'Layout-Optionen der Ansicht';
	@override String get viewTitleBuiltIn => 'Diese Ansicht ist fest in die App eingebaut, ebenso ihr Name';
	@override String get resetOptions => 'Standardwerte wiederherstellen';
	@override String get removePane => 'Entfernen';
	@override String resetPaneConfirm({required Object panel}) => '${panel} auf die Standardwerte zurücksetzen?';
	@override String get resetPaneConfirmBody => 'Titel, Kopfzeile und Größe werden auf die Standardwerte zurückgesetzt. Der Rest des Layouts bleibt unverändert.';
	@override String get resetViewConfirm => 'Diese Ansicht auf ihr Standard-Layout zurücksetzen?';
	@override String get resetViewConfirmBody => 'Die Panels kehren zu ihrer Standardanordnung zurück, und die Optionen der Ansicht und aller Panels werden auf die Standardwerte zurückgesetzt.';
	@override String paneOptionsTitle({required Object panel}) => 'Layout-Einstellungen für ${panel}';
	@override String get paneTitle => 'Titel';
	@override String get paneShowHeader => 'Kopfzeile anzeigen';
	@override String get paneShowHeaderTabset => 'Wird immer angezeigt, solange dieser Bereich eine Gruppe teilt – über die Kopfzeile erreicht man die anderen';
	@override String get paneInherit => 'Wie in der App';
	@override String get searchHint => 'Panels durchsuchen';
	@override String get noPanelsMatch => 'Kein Panel passt zu deiner Suche.';
	@override String get nothingToAdd => 'Diese Ansicht enthält bereits alle möglichen Panels';
	@override String addPanel({required Object panel}) => '${panel} hinzufügen';
	@override String showPreview({required Object panel}) => 'Vorschau von ${panel}';
	@override String missingExtension({required Object name}) => 'Erweiterung „${name}“ fehlt';
	@override String get missingExtensionEnable => 'Aktivieren';
	@override String get missingExtensionInstall => 'Installieren…';
	@override String get missingExtensionWontRun => 'Diese Version läuft nicht. Aktualisiere sie unter Einstellungen › Erweiterungen.';
	@override String get missingExtensionUnavailable => 'In dieser App nicht verfügbar';
	@override String get missingExtensionNotInCatalog => 'Nicht im Katalog';
	@override String get missingExtensionCatalogUnreachable => 'Katalog nicht erreichbar. Versuche es erneut';
	@override String get missingExtensionFailed => 'Das hat nicht geklappt. Versuche es erneut';
	@override String get previewUnavailable => 'Das Vorschaubild dieses Panels konnte nicht angezeigt werden.';
	@override String get nestedPaneTitle => 'Mehr';
	@override late final _Translations$operation$layout$layouts$de layouts = _Translations$operation$layout$layouts$de._(_root);
	@override String get editLayout => 'Layout bearbeiten';
	@override String get editingLayout => 'Layout wird bearbeitet';
	@override String get editingLayoutShort => 'Bearbeitung';
	@override String get revertLayout => 'Layout-Änderungen verwerfen';
	@override String get done => 'Fertig';
	@override String get layoutUnreadableTitle => 'Layout konnte nicht gelesen werden';
	@override String get layoutUnreadableBody => 'Dein gespeichertes Layout konnte nicht gelesen werden, daher wird stattdessen die Standardanordnung angezeigt. Dein Original wird erst überschrieben, wenn du dich entscheidest, sie zu behalten.';
	@override String get layoutUnreadableAction => 'Dieses Layout verwenden';
	@override String panelRenderFailed({required Object panel}) => '${panel} konnte nicht angezeigt werden';
	@override String panelOverCharacters({required Object panel, required Object max}) => '${panel} konnte nicht angezeigt werden: Es wurden mehr als ${max} Zeichen gesendet';
	@override String panelOverElements({required Object panel, required Object max}) => '${panel} konnte nicht angezeigt werden: Die Grafik hat mehr als ${max} Elemente';
	@override String panelOverDepth({required Object panel, required Object max}) => '${panel} konnte nicht angezeigt werden: Die Grafik ist mehr als ${max} Stufen tief verschachtelt';
	@override String panelNotArtwork({required Object panel}) => '${panel} konnte nicht angezeigt werden: Die Grafik ist nicht in sich abgeschlossen';
	@override String panelOverLayers({required Object panel, required Object max}) => '${panel} konnte nicht angezeigt werden: Die Szene hat mehr als ${max} Ebenen';
	@override String panelOverControls({required Object panel, required Object max}) => '${panel} konnte nicht angezeigt werden: Die Szene hat mehr als ${max} Steuerungen';
	@override String panelOverItems({required Object panel, required Object max}) => '${panel} konnte nicht angezeigt werden: Ein Teil der Szene hat mehr als ${max} Einträge';
	@override String panelOverStringLength({required Object panel, required Object max}) => '${panel} konnte nicht angezeigt werden: Ein Text der Szene ist länger als ${max} Zeichen';
	@override String panelOverLayoutDepth({required Object panel, required Object max}) => '${panel} konnte nicht angezeigt werden: Das Layout ist mehr als ${max} Stufen tief verschachtelt';
	@override String get panelRenderRetry => 'Erneut versuchen';
	@override String get panelActionFailed => 'Diese Panel-Aktion ist fehlgeschlagen. Versuche es erneut.';
	@override late final _Translations$operation$layout$panels$de panels = _Translations$operation$layout$panels$de._(_root);
	@override String get htmlPanelUnsupported => 'Dieses Panel benötigt eine Webansicht, die diese Plattform nicht bietet';
	@override String get htmlPanelUnsupportedOnWeb => 'Dieses Panel benötigt eine Sandbox, die die Web-Version nicht bieten kann';
}

// Path: operation.export
class _Translations$operation$export$de extends Translations$operation$export$en {
	_Translations$operation$export$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Betriebsexporte';
	@override String titleWithCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Betriebsexporte: ${n} QSO',
		other: 'Betriebsexporte: ${n} QSOs',
	);
	@override String get logTitle => 'Log-Exporte';
	@override String get chaseTitle => 'Jagdexporte';
	@override String get filesTitle => 'Dateiexporte';
	@override String get cloudSync => 'Ham2K Cloud Sync';
	@override String get syncNow => 'Jetzt synchronisieren';
	@override String get syncOff => 'Sync ist aus';
	@override String syncFailed({required Object error}) => 'Sync fehlgeschlagen: ${error}';
	@override String get syncNotRun => 'Sync wurde nicht ausgeführt. Prüfe Ham2K Cloud Sync in den Einstellungen.';
	@override String get syncedOperation => 'Betrieb ist synchronisiert';
	@override String get unsyncedOperation => 'Betrieb hat nicht synchronisierte Änderungen';
	@override String qsosInOperation({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} QSO in diesem Betrieb',
		other: '${n} QSOs in diesem Betrieb',
	);
	@override String qsosToExport({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} QSO wird exportiert',
		other: '${n} QSOs werden exportiert',
	);
	@override String get progressTitle => 'Export läuft';
	@override String progressCount({required num count, required Object done, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${done} von ${n} QSO',
		other: '${done} von ${n} QSOs',
	);
	@override String qsosSynced({required Object total}) => 'Alle ${total} QSOs sind synchronisiert';
	@override String qsosPending({required Object pending, required Object total}) => '${pending} von ${total} QSOs warten auf Synchronisierung';
	@override String eventsSynced({required Object total}) => '${total} Ereignismarkierungen synchronisiert';
	@override String eventsPending({required Object pending, required Object total}) => '${pending} von ${total} Ereignismarkierungen ausstehend';
	@override String get loading => 'Lade Exportoptionen…';
	@override String get noOptions => 'Keine Exportformate verfügbar (Erweiterungen starten noch?)';
	@override String get nothingLogged => 'Noch nichts zu exportieren – dieser Betrieb hat keine QSOs.';
	@override String get share => 'Teilen';
	@override String saveFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} Datei speichern',
		other: '${n} Dateien speichern',
	);
	@override String shareFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} Datei teilen',
		other: '${n} Dateien teilen',
	);
	@override String exportFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} Datei exportieren',
		other: '${n} Dateien exportieren',
	);
	@override String downloadFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} Datei herunterladen',
		other: '${n} Dateien herunterladen',
	);
	@override String saveCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} kombinierte Datei speichern',
		other: '${n} kombinierte Dateien speichern',
	);
	@override String saveAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} Datei speichern',
		other: 'Alle ${n} Dateien speichern',
	);
	@override String shareCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} kombinierte Datei teilen',
		other: '${n} kombinierte Dateien teilen',
	);
	@override String shareAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} Datei teilen',
		other: 'Alle ${n} Dateien teilen',
	);
	@override String exportCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} kombinierte Datei exportieren',
		other: '${n} kombinierte Dateien exportieren',
	);
	@override String exportAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} Datei exportieren',
		other: 'Alle ${n} Dateien exportieren',
	);
	@override String downloadCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} kombinierte Datei herunterladen',
		other: '${n} kombinierte Dateien herunterladen',
	);
	@override String downloadAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} Datei herunterladen',
		other: 'Alle ${n} Dateien herunterladen',
	);
	@override String saveOne({required Object name}) => '${name} speichern';
	@override String shareOne({required Object name}) => '${name} teilen';
	@override String exportOne({required Object name}) => '${name} exportieren';
	@override String downloadOne({required Object name}) => '${name} herunterladen';
	@override String stashFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} Datei ablegen',
		other: '${n} Dateien ablegen',
	);
	@override String stashCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} kombinierte Datei ablegen',
		other: '${n} kombinierte Dateien ablegen',
	);
	@override String stashAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} Datei ablegen',
		other: 'Alle ${n} Dateien ablegen',
	);
	@override String get settingsButton => 'Export-Einstellungen';
	@override String get settingsTitle => 'Export-Einstellungen';
	@override late final _Translations$operation$export$compactFileNames$de compactFileNames = _Translations$operation$export$compactFileNames$de._(_root);
	@override late final _Translations$operation$export$includePrivateData$de includePrivateData = _Translations$operation$export$includePrivateData$de._(_root);
	@override String get resultTitle => 'Export abgeschlossen';
	@override String get resultFailedTitle => 'Export fehlgeschlagen';
	@override String get resultPartialTitle => 'Export unvollständig';
	@override String get replaceTitle => 'Vorhandene Dateien ersetzen?';
	@override String replace({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${names} ist bereits in diesem Ordner vorhanden. Ersetzen?',
		other: '${count} dieser Dateien sind bereits in diesem Ordner vorhanden: ${names}. Ersetzen?',
	);
	@override String get replaceConfirm => 'Ersetzen';
	@override String notGenerated({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Diese Datei konnte nicht erstellt werden:',
		other: 'Diese Dateien konnten nicht erstellt werden:',
	);
	@override String saveSuccess({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} Datei nach ${path} exportiert',
		other: '${n} Dateien nach ${path} exportiert',
	);
	@override String saveSuccessNamed({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} Datei exportiert: ${path}',
		other: '${n} Dateien exportiert: ${path}',
	);
	@override String shareSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} Datei geteilt',
		other: '${n} Dateien geteilt',
	);
	@override String downloadSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} Datei heruntergeladen',
		other: '${n} Dateien heruntergeladen',
	);
	@override String exportFailed({required Object error}) => 'Export fehlgeschlagen: ${error}';
	@override late final _Translations$operation$export$stash$de stash = _Translations$operation$export$stash$de._(_root);
	@override late final _Translations$operation$export$push$de push = _Translations$operation$export$push$de._(_root);
}

// Path: operation.spots
class _Translations$operation$spots$de extends Translations$operation$spots$en {
	_Translations$operation$spots$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get empty => 'Keine Spots passen zu deinen Filtern';
	@override String get disabledNoLocal => 'Spots sind für diesen Betrieb deaktiviert, keine manuellen Einträge';
	@override String get disabledLocalOff => 'Spots sind für diesen Betrieb deaktiviert, aktiviere Lokale Spots unter Einstellungen › Spotting';
	@override String error({required Object error}) => 'Fehler beim Laden der Spots: ${error}';
	@override String get unknownBand => 'Andere';
	@override String get auto => 'Automatisch';
	@override String autoValue({required Object value}) => 'Automatisch (Derzeit ${value})';
	@override String valueAuto({required Object value}) => '${value} (Auto)';
	@override String get any => 'Beliebig';
	@override String get allBands => 'Alle Bänder';
	@override String get allModes => 'Alle Modi';
	@override String get phoneAndCw => 'Phone & CW';
	@override String spotsCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} Spot',
		other: '${count} Spots',
	);
	@override String spotsCountFiltered({required Object count, required Object total}) => 'Es werden ${count} von ${total} Spots angezeigt';
	@override String pendingUpdates({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Aktualisiere, um ${count} Änderung zu sehen',
		other: 'Aktualisiere, um ${count} Änderungen zu sehen',
	);
	@override String ageMinutes({required Object minutes}) => '${minutes} Minuten';
	@override String get callsOfNote => 'Bemerkenswerte Rufzeichen';
	@override String get yourSpots => 'Deine Spots';
	@override String get picks => 'Empfehlungen der Assistenten';
	@override String hiddenByAssistants({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} Spot von ${names} ausgeblendet',
		other: '${count} Spots von ${names} ausgeblendet',
	);
	@override String get showHidden => 'Anzeigen';
	@override String get hideHidden => 'Ausblenden';
	@override String get allSpots => 'Alle Spots';
	@override late final _Translations$operation$spots$continents$de continents = _Translations$operation$spots$continents$de._(_root);
	@override late final _Translations$operation$spots$filters$de filters = _Translations$operation$spots$filters$de._(_root);
	@override String get unavailableTitle => 'Spots nicht verfügbar';
	@override String unavailableText({required Object sources}) => 'Keine Antwort von ${sources}.';
	@override String get failedTitle => 'Fehler der Spot-Quelle';
	@override String failedText({required Object sources}) => 'Fehlermeldung von ${sources}.';
	@override String get slideLogIt => 'Loggen';
	@override String get slideIgnore => 'Ignorieren';
	@override String get slideRestore => 'Wiederherstellen';
	@override late final _Translations$operation$spots$logConflict$de logConflict = _Translations$operation$spots$logConflict$de._(_root);
}

// Path: operation.import
class _Translations$operation$import$de extends Translations$operation$import$en {
	_Translations$operation$import$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get integrationsTitle => 'Integrationen';
	@override String integrationSettingsButton({required Object title}) => 'Einstellungen für ${title}';
	@override String get manageIntegrationExtensions => 'Integrations-Erweiterungen verwalten…';
	@override String get importAdifAction => 'QSOs aus ADIF importieren';
	@override String get protocolStatusReceiving => 'Empfange Daten';
	@override String get protocolStatusNoData => 'In letzter Zeit keine Daten empfangen';
	@override String protocolBindError({required Object error}) => 'Lauschen konnte nicht gestartet werden: ${error}';
	@override String get protocolPortShared => 'Port wird von einer anderen App verwendet';
	@override String captureFailed({required Object error}) => 'Eingehende QSOs konnten nicht gespeichert werden, es wird erneut versucht: ${error}';
	@override String listenFor({required Object program}) => 'Auf ${program} lauschen';
	@override String listenerOffer({required Object program}) => 'Installiere die zugehörige Erweiterung, um die QSOs zu erfassen, die ${program} loggt';
	@override String get heardSectionTitle => 'Lausche auf QSOs';
	@override String get senderThisComputer => 'Dieser Computer';
	@override String get senderNetwork => 'Das Netzwerk';
	@override String get senderNothingHeard => 'Noch nichts';
	@override String senderComputer({required Object name, required Object address}) => '${name} (${address})';
	@override String get thisDeviceNoAddress => '(dieser Computer ist in keinem Netzwerk)';
	@override String senderApps({required Object apps, required Object address}) => '${apps} auf ${address}';
	@override String senderAppsThisComputer({required Object apps}) => '${apps} auf diesem Computer';
	@override String senderAppsNetwork({required Object apps}) => '${apps} im Netzwerk';
	@override String senderAdded({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} QSO hinzugefügt',
		other: '${count} QSOs hinzugefügt',
	);
	@override String senderWaiting({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} QSO wartet',
		other: '${count} QSOs warten',
	);
	@override String get senderAddToOperation => 'Zum Betrieb hinzufügen';
	@override String get senderAddToChasing => 'Zur Jagd hinzufügen';
	@override String get senderStopAdding => 'Hinzufügen stoppen';
	@override String stationMismatch({required Object call}) => 'Als ${call} geloggt, nicht als Station dieses Betriebs';
	@override String stationMismatchChasing({required Object call}) => 'Als ${call} geloggt, nicht als Jagdstation';
	@override String get discardAction => 'Verwerfen';
	@override String waitingStatus({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} neues QSO von ${programs}',
		other: '${count} neue QSOs von ${programs}',
	);
	@override String get gapDialogTitle => 'Früher erfasste QSOs einbeziehen?';
	@override String gapDialogBody({required Object count}) => '${count} weitere QSOs wurden früher erfasst, vor einer Lücke in den Daten. Diese auch einbeziehen?';
	@override String get gapDialogRecentOnly => 'Nur die neuesten';
	@override String gapDialogIncludeAll({required Object count}) => 'Alle ${count} einbeziehen';
}

// Path: map.outlineIssue
class _Translations$map$outlineIssue$de extends Translations$map$outlineIssue$en {
	_Translations$map$outlineIssue$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get link => 'Probleme?';
	@override String get title => 'Problem mit Umriss melden';
	@override String get reference => 'Welcher Umriss';
	@override String get severity => 'Wie schlimm ist es?';
	@override String get minor => 'Kleinigkeit';
	@override String get major => 'Großes Problem';
	@override String get explanation => 'Was stimmt damit nicht?';
	@override String get explanationHint => 'Was am Umriss falsch ist, und wo';
	@override String get send => 'Senden';
	@override String get sending => 'Sende deinen Bericht – danke';
	@override String get copy => 'Bericht kopieren';
	@override String get notSent => 'Bericht konnte nicht gesendet werden';
	@override String get copied => 'Bericht kopiert';
	@override String get notCopied => 'Bericht konnte nicht kopiert werden';
}

// Path: map.postcard
class _Translations$map$postcard$de extends Translations$map$postcard$en {
	_Translations$map$postcard$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get button => 'Betriebspostkarte';
	@override String title({required Object title}) => 'Postkarte für ${title}';
	@override String get portrait => 'Hochformat';
	@override String get landscape => 'Querformat';
	@override String get square => 'Quadratisch';
	@override String get save => 'Speichern…';
	@override String get download => 'Herunterladen';
	@override String get share => 'Teilen';
	@override String get copy => 'Kopieren';
	@override String get copied => 'In die Zwischenablage kopiert';
	@override String saved({required Object path}) => 'Unter ${path} gespeichert';
	@override String downloaded({required Object name}) => '${name} heruntergeladen';
	@override String savedMany({required Object count, required Object path}) => '${count} Bilder unter ${path} gespeichert';
	@override String savedFiles({required Object names}) => '${names} gespeichert';
	@override String savePartial({required Object error, required Object names}) => '${error} – bereits gespeichert: ${names}';
	@override String savePartialFirst({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${error} – die erste Seite war bereits gespeichert',
		other: '${error} – die ersten ${count} Seiten waren bereits gespeichert',
	);
	@override String get saveToPhotos => 'In Fotos speichern';
	@override String get saveToGallery => 'In Galerie speichern';
	@override String get saveToFiles => 'In Dateien speichern…';
	@override String get savedToPhotos => 'In Fotos gespeichert';
	@override String savedManyToPhotos({required Object count}) => '${count} Bilder in Fotos gespeichert';
	@override String get savedToGallery => 'In der Galerie gespeichert';
	@override String savedManyToGallery({required Object count}) => '${count} Bilder in der Galerie gespeichert';
	@override String get photosDenied => 'Der Fotos-Zugriff ist für diese App ausgeschaltet – erlaube „Nur Fotos hinzufügen“ in den Einstellungen';
	@override String get photosRestricted => 'Das Hinzufügen zu Fotos ist auf diesem Gerät eingeschränkt, durch Bildschirmzeit oder ein Geräteprofil';
	@override String downloadedMany({required Object count}) => 'Lade ${count} Bilder herunter – erlaube sie, falls der Browser fragt';
	@override String get mapLeftOut => 'Die Karte wurde nicht geladen und daher weggelassen';
	@override String withMapLeftOut({required Object outcome}) => '${outcome} – die Karte wurde nicht geladen und daher weggelassen';
	@override String continued({required Object title}) => '${title} (Fortsetzung)';
	@override String get previousPage => 'Vorherige Seite';
	@override String get nextPage => 'Nächste Seite';
	@override String pageOf({required Object page, required Object count}) => 'Seite ${page} von ${count}';
	@override String bandQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} Q',
		other: '${count} Qs',
	);
	@override String get options => 'Postkartenoptionen';
	@override String get bandLegend => 'Bandlegende anzeigen';
	@override String get grayline => 'Grayline anzeigen';
	@override String get sectionsAndOrder => 'Abschnitte und Reihenfolge der Zusammenfassung';
	@override String get sectionDays => 'Pro Tag';
	@override String get reset => 'Zurücksetzen';
	@override String failed({required Object error}) => 'Postkarte konnte nicht erstellt werden: ${error}';
	@override String get mapNotReady => 'Die Karte wurde nicht fertig geladen. Prüfe die Verbindung und versuche es erneut.';
	@override String saveFailed({required Object error}) => 'Postkarte konnte nicht gespeichert werden: ${error}';
	@override String get copyFailed => 'Die Zwischenablage hat das Bild nicht angenommen. Versuche es erneut.';
	@override String get shareFailed => 'Postkarte konnte nicht geteilt werden. Versuche es erneut.';
	@override String get fileName => 'postkarte';
}

// Path: activitiesView.gpsOrReference
class _Translations$activitiesView$gpsOrReference$de extends Translations$activitiesView$gpsOrReference$en {
	_Translations$activitiesView$gpsOrReference$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Welchen Standort sollen wir verwenden?';
	@override String body({required Object distance, required Object ref}) => 'Dein GPS-Standort ist ${distance} von ${ref} entfernt';
	@override String refBody({required Object ref, required Object distance, required Object other}) => '${ref} ist ${distance} von ${other} entfernt';
	@override String get gps => 'GPS-Standort';
	@override String get currentGps => 'Aktueller GPS-Standort';
	@override String get liveGps => 'Live-GPS-Standort';
	@override String liveGpsNow({required Object grid}) => 'Jetzt ${grid} – wird alle 5 Minuten aktualisiert';
	@override String get liveGpsFailed => 'Live-GPS-Standort konnte nicht geändert werden';
}

// Path: loggingControls.info
class _Translations$loggingControls$info$de extends Translations$loggingControls$info$en {
	_Translations$loggingControls$info$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get noQsos => 'Noch keine QSOs… Lass uns loslegen!';
	@override String get qsoCountOne => '1 QSO';
	@override String qsoCountOther({required Object count}) => '${count} QSOs';
	@override String qsosInTime({required Object count, required Object time}) => '${count} in ${time}';
	@override String ratePerHour({required Object rate}) => '${rate} QSO/h';
	@override String rateWithSplit({required Object rate, required Object paused, required Object active}) => '${rate} (${paused} pausiert, ${active} aktiv)';
	@override String ratePerDay({required Object rate}) => '${rate} QSO/Tag';
	@override String sinceLast({required Object time}) => '${time} seit dem letzten Mal';
	@override String ratePer10({required Object rate}) => '${rate} Q/h für die letzten 10';
	@override String ratePer100({required Object rate}) => '${rate} Q/h für die letzten 100';
	@override String distanceTo({required Object distance}) => '${distance} nach';
	@override String distanceBearingTo({required Object distance, required Object bearing}) => '${distance} (${bearing}°) nach';
	@override String distanceBearingsTo({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) nach';
	@override String distanceAway({required Object distance}) => '${distance} entfernt';
	@override String distanceBearingAway({required Object distance, required Object bearing}) => '${distance} (${bearing}°) entfernt';
	@override String distanceBearingsAway({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) entfernt';
	@override String noticeFromScorer({required Object scorer, required Object notice}) => '${scorer}: ${notice}';
	@override String get noticeDupe => 'Dupe!';
	@override String get noticeNewBand => 'Neues Band';
	@override String get noticeNewMode => 'Neuer Modus';
	@override String get noticeNewDXCC => 'Neues DXCC';
	@override String get noticeNewState => 'Neuer Staat';
	@override String get noticeNewProvince => 'Neue Provinz';
	@override String get noticeNewDay => 'Neuer Tag';
	@override String get noticeNewRef => 'Neue Ref';
	@override String get noticeNewMult => 'Neuer Multi';
	@override String get noticeNewZone => 'Neue Zone';
	@override String get noticeInvalidMode => 'Falscher Modus';
	@override String get noticeInvalidBand => 'Falsches Band';
	@override String get noticeInvalidCategory => 'Nicht arbeitbar';
	@override String get noticeOverTime => 'Zeit abgelaufen';
	@override String get noticeWorkedBefore => 'Schon gearbeitet';
	@override String get noticeNewPark => 'Neuer Park';
	@override String get noticeNewSection => 'Neue Sektion';
	@override String get noticeBonusStation => 'Bonusstation!';
	@override String get noticeMissingExchange => 'Kein Austausch';
	@override String get noticeInvalidExchange => 'Fehlerhafter Austausch';
	@override String get noticeUnknownEvent => 'Unbekanntes Event';
	@override String get noticeIncompleteCall => 'Unvollständiges Rufzeichen – nicht gewertet';
	@override String get noticeOurGrid => 'Unseren Grid festlegen';
	@override String get noticeRareCounty => 'Seltener Landkreis!';
	@override String get noticeOurLocation => 'Unseren Landkreis festlegen';
	@override String get noticeShortGrid => 'Grid zu kurz';
}

// Path: qsoList.find
class _Translations$qsoList$find$de extends Translations$qsoList$find$en {
	_Translations$qsoList$find$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String menuItem({required Object shortcut}) => 'Im Log suchen (${shortcut})';
	@override String get menuItemNoShortcut => 'Im Log suchen';
	@override String get hint => 'QSO-Nummer oder Rufzeichen';
	@override String get noMatches => 'Kein Treffer';
	@override String get noOperationQsos => 'Keine QSOs in diesem Betrieb';
	@override String get noPeriodQsos => 'Keine QSOs in diesem Zeitraum';
	@override String get outsideQsosOne => '1 QSO außerhalb dieses Betriebs';
	@override String outsideQsosOther({required Object count}) => '${count} QSOs außerhalb dieses Betriebs';
	@override String get pastQsosOne => '1 früheres QSO';
	@override String pastQsosOther({required Object count}) => '${count} frühere QSOs';
}

// Path: callInfo.history
class _Translations$callInfo$history$de extends Translations$callInfo$history$en {
	_Translations$callInfo$history$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String last7days({required Object n}) => '${n} in den letzten 7 Tagen';
	@override String today({required Object n}) => '${n} heute';
	@override String qsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} QSO',
		other: '${n} QSOs',
	);
}

// Path: settings.theme
class _Translations$settings$theme$de extends Translations$settings$theme$en {
	_Translations$settings$theme$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Design';
	@override String get system => 'Systemeinstellungen folgen';
	@override String get light => 'Hell';
	@override String get dark => 'Dunkel';
}

// Path: settings.themeDescription
class _Translations$settings$themeDescription$de extends Translations$settings$themeDescription$en {
	_Translations$settings$themeDescription$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get system => 'Das Design folgt den Systemeinstellungen';
	@override String get light => 'Immer im Hellmodus';
	@override String get dark => 'Immer im Dunkelmodus';
}

// Path: settings.fontScaleOpts
class _Translations$settings$fontScaleOpts$de extends Translations$settings$fontScaleOpts$en {
	_Translations$settings$fontScaleOpts$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get smallestMinusMinus => 'Kleinste--';
	@override String get smallestMinus => 'Kleinste-';
	@override String get smallest => 'Kleinste';
	@override String get smaller => 'Kleiner';
	@override String get normal => 'Normal';
	@override String get larger => 'Größer';
	@override String get largest => 'Größte';
	@override String get largestPlus => 'Größte+';
	@override String get largestPlusPlus => 'Größte++';
}

// Path: settings.keepDeviceAwake
class _Translations$settings$keepDeviceAwake$de extends Translations$settings$keepDeviceAwake$en {
	_Translations$settings$keepDeviceAwake$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gerät wach halten';
	@override String get descriptionOn => 'Das Gerät bleibt wach, solange du in der Logging-Ansicht bist oder ein Sync läuft';
	@override String get descriptionOff => 'Das Gerät geht wie gewohnt in den Ruhezustand';
}

// Path: settings.layoutDensityOpts
class _Translations$settings$layoutDensityOpts$de extends Translations$settings$layoutDensityOpts$en {
	_Translations$settings$layoutDensityOpts$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get auto => 'Automatisch';
	@override String get densest => 'Am dichtesten';
	@override String get dense => 'Dicht';
	@override String get normal => 'Normal';
	@override String get sparse => 'Locker';
	@override String get sparsest => 'Am lockersten';
}

// Path: settings.distanceUnitsOpts
class _Translations$settings$distanceUnitsOpts$de extends Translations$settings$distanceUnitsOpts$en {
	_Translations$settings$distanceUnitsOpts$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get kilometers => 'Kilometer';
	@override String get miles => 'Meilen';
}

// Path: settings.logging
class _Translations$settings$logging$de extends Translations$settings$logging$en {
	_Translations$settings$logging$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Logging';
	@override late final _Translations$settings$logging$leftieMode$de leftieMode = _Translations$settings$logging$leftieMode$de._(_root);
	@override late final _Translations$settings$logging$countryFlags$de countryFlags = _Translations$settings$logging$countryFlags$de._(_root);
	@override late final _Translations$settings$logging$countryFlagsDescription$de countryFlagsDescription = _Translations$settings$logging$countryFlagsDescription$de._(_root);
	@override late final _Translations$settings$logging$suggestDefaultOperator$de suggestDefaultOperator = _Translations$settings$logging$suggestDefaultOperator$de._(_root);
	@override late final _Translations$settings$logging$showBearing$de showBearing = _Translations$settings$logging$showBearing$de._(_root);
	@override late final _Translations$settings$logging$showReverseBearing$de showReverseBearing = _Translations$settings$logging$showReverseBearing$de._(_root);
	@override late final _Translations$settings$logging$swapLoggingFields$de swapLoggingFields = _Translations$settings$logging$swapLoggingFields$de._(_root);
	@override late final _Translations$settings$logging$swapLoggingFieldsDescription$de swapLoggingFieldsDescription = _Translations$settings$logging$swapLoggingFieldsDescription$de._(_root);
	@override late final _Translations$settings$logging$trackOpStyle$de trackOpStyle = _Translations$settings$logging$trackOpStyle$de._(_root);
	@override late final _Translations$settings$logging$trackOpStyleDescription$de trackOpStyleDescription = _Translations$settings$logging$trackOpStyleDescription$de._(_root);
	@override late final _Translations$settings$logging$alwaysShowStyle$de alwaysShowStyle = _Translations$settings$logging$alwaysShowStyle$de._(_root);
	@override late final _Translations$settings$logging$autoAdvanceFields$de autoAdvanceFields = _Translations$settings$logging$autoAdvanceFields$de._(_root);
	@override late final _Translations$settings$logging$defaultReport$de defaultReport = _Translations$settings$logging$defaultReport$de._(_root);
	@override late final _Translations$settings$logging$defaultReportCW$de defaultReportCW = _Translations$settings$logging$defaultReportCW$de._(_root);
	@override String invalidReport({required Object example}) => 'Kein vollständiger Rapport: Gib ihn in Ziffern an, z.B. ${example}';
	@override late final _Translations$settings$logging$defaultReportFT8$de defaultReportFT8 = _Translations$settings$logging$defaultReportFT8$de._(_root);
	@override late final _Translations$settings$logging$numbersRow$de numbersRow = _Translations$settings$logging$numbersRow$de._(_root);
	@override late final _Translations$settings$logging$numbersRowExtra$de numbersRowExtra = _Translations$settings$logging$numbersRowExtra$de._(_root);
	@override late final _Translations$settings$logging$numbersRowVibrate$de numbersRowVibrate = _Translations$settings$logging$numbersRowVibrate$de._(_root);
	@override String get bands => 'Bevorzugte Bänder';
	@override String get modes => 'Bevorzugte Modi';
}

// Path: settings.catServer
class _Translations$settings$catServer$de extends Translations$settings$catServer$en {
	_Translations$settings$catServer$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'CAT-Server';
	@override String get description => 'Anderen Apps (WSJT-X, Logging-Programme usw.) erlauben, das Funkgerät über Ham2K Power Logger zu steuern.';
	@override String get protocol => 'Protokoll';
	@override late final _Translations$settings$catServer$protocolOpts$de protocolOpts = _Translations$settings$catServer$protocolOpts$de._(_root);
	@override String get port => 'Port';
	@override String get openAccess => 'Offener Zugriff';
	@override String get openAccessOn => 'Jeder Computer im lokalen Netzwerk kann sich verbinden.';
	@override String get openAccessOff => 'Nur Apps auf diesem Computer können sich verbinden.';
	@override String get allowTransmit => 'Apps das Senden erlauben';
	@override String allowTransmitOn({required Object minutes}) => 'Apps können die PTT des Funkgeräts tasten, jeweils bis zu ${minutes} Minuten lang.';
	@override String allowTransmitOnNetwork({required Object minutes}) => 'Apps auf jedem Computer im lokalen Netzwerk können die PTT des Funkgeräts tasten, jeweils bis zu ${minutes} Minuten lang.';
	@override String get allowTransmitOff => 'Apps können das Funkgerät nicht tasten. Nutze VOX oder die eigene PTT-Lösung der Apps.';
	@override String get allowTransmitUnsupported => 'Das Funkgerät am Haupt-VFO kann von Ham2K Power Logger nicht getastet werden, daher können Apps nicht darüber senden.';
	@override String get off => 'Aus.';
	@override String starting({required Object protocol}) => '${protocol}, startet…';
	@override String listening({required Object protocol, required Object port, required Object clients}) => '${protocol} auf Port ${port}. Verbundene Clients: ${clients}.';
	@override String listeningNoRadio({required Object protocol, required Object port}) => '${protocol} auf Port ${port}, aber am Haupt-VFO ist kein Funkgerät verbunden.';
	@override String failed({required Object protocol, required Object port, required Object error}) => '${protocol} kann nicht auf Port ${port} lauschen: ${error}';
	@override String portInUse({required Object protocol, required Object port}) => '${protocol} kann nicht auf Port ${port} lauschen: Ein anderes Programm verwendet ihn, oft ${protocol} selbst. Schließe dieses Programm oder wähle einen anderen Port.';
	@override String portDenied({required Object protocol, required Object port}) => '${protocol} kann nicht auf Port ${port} lauschen: Dieser Computer erlaubt es nicht. Wähle einen Port über 1024.';
	@override String stopped({required Object protocol, required Object port}) => '${protocol} lauscht nicht mehr auf Port ${port}. Versuche es erneut…';
}

// Path: settings.cluster
class _Translations$settings$cluster$de extends Translations$settings$cluster$en {
	_Translations$settings$cluster$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'DX-Cluster';
	@override String get description => 'Der Server, an den Erweiterungen Spots senden und von dem sie Spots lesen, angemeldet mit dem Rufzeichen des Operators.';
	@override String get connect => 'Mit Cluster verbinden';
	@override String get connectOn => 'Erweiterungen verbinden sich mit dem Cluster, wenn sie ihn brauchen';
	@override String get connectOff => 'Nichts verbindet sich mit dem Cluster';
	@override String get nodeFilters => 'Filter am Cluster einstellen';
	@override String get nodeFiltersOn => 'Erweiterungen schränken ein, was der Cluster dir sendet, auch für deine anderen Cluster-Programme';
	@override String get nodeFiltersOff => 'Der Cluster sendet alles, was seine Filter für dein Rufzeichen durchlassen';
	@override String get console => 'Konsole anzeigen';
	@override String get consoleDescription => 'Was der Cluster sendet, und ein Feld zum Eingeben von Befehlen';
	@override String get consoleTitle => 'Cluster-Konsole';
	@override String get consoleConnect => 'Verbinden';
	@override String get consoleDisconnect => 'Trennen';
	@override String get consoleCommand => 'Befehl';
	@override String get consoleEmpty => 'Noch nichts. Verbinde dich oder warte, bis eine Erweiterung den Cluster nutzt.';
	@override String consoleRetry({required Object command}) => 'Sende erneut: ${command}';
	@override String consoleGaveUp({required Object command, required Object reason}) => 'Nicht gesendet: ${command} (${reason})';
	@override String get server => 'Cluster-Server';
	@override String get selectServer => 'Server auswählen';
	@override String get serverOther => 'Anderer';
	@override String serverOtherIncomplete({required Object node}) => 'Noch kein Host eingegeben, daher gehen Spots an ${node}';
	@override String get customHost => 'Server';
	@override String get customPort => 'Port';
	@override String get password => 'Passwort';
	@override String get passwordDescription => 'Nur falls nötig';
	@override String passwordStored({required Object node}) => 'Passwort für ${node} gespeichert';
	@override String get scrollback => 'Gespeicherte Zeilen';
	@override String scrollbackOpt({required Object count}) => '${count} Zeilen';
	@override String get connection => 'Verbindung';
	@override String get statusIdle => 'Nicht verbunden. Die Verbindung wird hergestellt, wenn eine Erweiterung sie braucht. Tippe, um zu testen.';
	@override String statusConnecting({required Object node}) => 'Verbinde mit ${node}…';
	@override String statusConnected({required Object node, required Object call}) => 'Verbunden mit ${node} als ${call}.';
	@override String statusFailed({required Object node, required Object reason}) => 'Verbindung mit ${node} konnte nicht hergestellt werden: ${reason}';
	@override String get statusUnsupported => 'In der Web-Version nicht verfügbar.';
	@override String get statusOff => 'Aus. Schalte „Mit Cluster verbinden“ ein, um ihn zu nutzen.';
	@override late final _Translations$settings$cluster$errors$de errors = _Translations$settings$cluster$errors$de._(_root);
}

// Path: settings.spotting
class _Translations$settings$spotting$de extends Translations$settings$spotting$en {
	_Translations$settings$spotting$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Spotting';
	@override String get respotInterval => 'Automatischer erneuter Spot alle';
	@override String minutes({required Object minutes}) => '${minutes} min';
	@override String get autoRespotByDefault => 'Automatischer erneuter Spot als Standard';
	@override String get autoRespotByDefaultOn => 'Der automatische erneute Spot wird nach jedem gemeldeten Spot aktiviert';
	@override String get autoRespotByDefaultOff => 'Der automatische erneute Spot muss von Hand aktiviert werden';
	@override String get pulseBeforeRespot => 'Vor jedem automatischen erneuten Spot pulsieren';
	@override String pulseBeforeRespotOn({required Object seconds}) => 'Der Spot-Chip pulsiert in den ${seconds} Sekunden vor jedem erneuten Spot blau';
	@override String get pulseBeforeRespotOff => 'Kein Pulsieren vor einem automatischen erneuten Spot';
	@override String get localSpots => 'Lokale Spots aktivieren';
	@override String get localSpotsDescription => 'Rufzeichen, die du hörst, in der Spots-Liste speichern';
	@override String get destinations => 'Ziele';
	@override String get destinationAll => 'Alle Spots';
	@override String get destinationQrvQrt => 'Nur QRV und QRT';
	@override String get destinationExceptAuto => 'Alle außer automatischen erneuten Spots';
	@override String get destinationNone => 'Keine Spots senden';
}

// Path: settings.radio
class _Translations$settings$radio$de extends Translations$settings$radio$en {
	_Translations$settings$radio$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'CAT-Steuerung';
	@override String get loggingAndCat => 'Logging & CAT';
	@override String get tuningSection => 'Abstimmung';
	@override String get keyerSection => 'Keyer';
	@override String get servicesSection => 'Dienste';
	@override String get stationConfigurationSection => 'Stationskonfiguration';
	@override String get moreSettings => 'Weitere Einstellungen zur Stationskonfiguration';
	@override late final _Translations$settings$radio$units$de units = _Translations$settings$radio$units$de._(_root);
	@override late final _Translations$settings$radio$pttKey$de pttKey = _Translations$settings$radio$pttKey$de._(_root);
	@override late final _Translations$settings$radio$smartVfoSnap$de smartVfoSnap = _Translations$settings$radio$smartVfoSnap$de._(_root);
	@override late final _Translations$settings$radio$snapDebounce$de snapDebounce = _Translations$settings$radio$snapDebounce$de._(_root);
	@override late final _Translations$settings$radio$snapLongMove$de snapLongMove = _Translations$settings$radio$snapLongMove$de._(_root);
	@override late final _Translations$settings$radio$snapMinMove$de snapMinMove = _Translations$settings$radio$snapMinMove$de._(_root);
	@override late final _Translations$settings$radio$snapMinSpeed$de snapMinSpeed = _Translations$settings$radio$snapMinSpeed$de._(_root);
	@override late final _Translations$settings$radio$enterSends$de enterSends = _Translations$settings$radio$enterSends$de._(_root);
	@override late final _Translations$settings$radio$keyerSpeed$de keyerSpeed = _Translations$settings$radio$keyerSpeed$de._(_root);
	@override late final _Translations$settings$radio$cwMessages$de cwMessages = _Translations$settings$radio$cwMessages$de._(_root);
	@override late final _Translations$settings$radio$keyerControl$de keyerControl = _Translations$settings$radio$keyerControl$de._(_root);
	@override late final _Translations$settings$radio$voiceMessages$de voiceMessages = _Translations$settings$radio$voiceMessages$de._(_root);
	@override late final _Translations$settings$radio$voiceWords$de voiceWords = _Translations$settings$radio$voiceWords$de._(_root);
	@override late final _Translations$settings$radio$avoidZeroBeat$de avoidZeroBeat = _Translations$settings$radio$avoidZeroBeat$de._(_root);
	@override late final _Translations$settings$radio$zeroBeatRange$de zeroBeatRange = _Translations$settings$radio$zeroBeatRange$de._(_root);
}

// Path: settings.help
class _Translations$settings$help$de extends Translations$settings$help$en {
	_Translations$settings$help$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Hilfe & Ressourcen';
	@override String get description => 'Community und Support';
	@override String get forums => 'Ham2K Foren';
	@override String get forumsDescription => 'Hilfe finden, Feedback geben, Ideen diskutieren…';
	@override String get chat => 'Ham2K Chat';
	@override String get chatDescription => 'Der Discord-Server für unsere Online-Community';
	@override String get youtube => 'Ham2K YouTube';
	@override String get youtubeDescription => 'Videos und Live-Streams';
	@override String get instagram => 'Ham2K Instagram';
	@override String get instagramDescription => 'Weil man nie genug Fotos haben kann…';
	@override String get bluesky => 'Ham2K BlueSky';
	@override String get blueskyDescription => 'Folge uns für Neuigkeiten und Updates';
	@override String get contact => 'Kontaktiere uns';
	@override String get contactDescription => 'help@ham2k.com – aber versuche erst die Foren oder den Chat!';
}

// Path: settings.exports
class _Translations$settings$exports$de extends Translations$settings$exports$en {
	_Translations$settings$exports$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Exporte & Importe';
	@override String get fileOptions => 'Datei-Exportoptionen';
	@override String get services => 'Dienste';
	@override String serviceAccount({required Object account, required Object identity}) => '${account}: ${identity}';
}

// Path: settings.assistants
class _Translations$settings$assistants$de extends Translations$settings$assistants$en {
	_Translations$settings$assistants$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Assistenten';
	@override String get on => 'Die Assistenten schauen zu, solange ein Betrieb geöffnet ist';
	@override String get off => 'Aus';
	@override String get connectedApps => 'Verbundene Apps';
	@override String get connectedAppsHint => 'Agenten-Apps auf diesem Computer, etwa Claude oder Gemini, können sich mit deiner Zustimmung über den Befehl halo-mcp mit Ham2K Power Logger verbinden.';
	@override String get setupCommand => 'Der Befehl halo-mcp';
	@override String get setupClaudeCode => 'Zu Claude Code hinzufügen';
	@override String get setupOtherApps => 'Zu einer anderen Agenten-App hinzufügen';
	@override String get setupOtherAppsDescription => 'Kopiert den mcpServers-Eintrag, den Claude Desktop, Cursor, Gemini CLI und andere lesen';
	@override String get setupCopied => 'In die Zwischenablage kopiert';
	@override String get setupNoCommand => 'Dieser Build von Ham2K Power Logger enthält den Befehl halo-mcp nicht.';
	@override String get setupMoveApp => 'Ham2K Power Logger läuft von einem temporären Speicherort aus. Verschiebe die App in deinen Programme-Ordner und öffne sie von dort, um eine Agenten-App einzurichten.';
	@override String connectedAppsPortInUse({required Object port}) => 'Ein anderes Programm belegt Port ${port}, oder das System reserviert ihn, daher können sich Agenten-Apps nicht verbinden.';
	@override String connectedAppsCannotListen({required Object port}) => 'Ham2K Power Logger konnte nicht auf Port ${port} lauschen, daher können sich Agenten-Apps nicht verbinden. Die App versucht es weiter.';
	@override String get appWatch => 'Nur zuschauen';
	@override String get appChange => 'Zuschauen und Änderungen vornehmen';
	@override String get appRemove => 'Entfernen';
	@override String appConnected({required Object access}) => '${access} · jetzt verbunden';
	@override String appLauncher({required Object name, required Object launcher}) => '${name}, gestartet von ${launcher}';
}

// Path: settings.agentLink
class _Translations$settings$agentLink$de extends Translations$settings$agentLink$en {
	_Translations$settings$agentLink$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String title({required Object name}) => '${name} erlauben?';
	@override String body({required Object name}) => '${name} möchte Ham2K Power Logger verwenden.';
	@override String bodyLauncher({required Object name, required Object launcher}) => '${name}, gestartet von ${launcher}, möchte Ham2K Power Logger verwenden.';
	@override String get watch => 'Zuschauen';
	@override String get watchDetail => 'Deine Betriebe und deren QSOs, Spots, das Funkgerät und deine Stationsgeräte lesen, beobachten, was du beim Loggen tust, und Nachrichten anzeigen.';
	@override String get change => 'Änderungen vornehmen';
	@override String get changeDetail => 'Das QSO ausfüllen, Spots markieren, Funkgerät und Stationsgeräte steuern sowie Einstellungen und Layouts ändern.';
	@override String stoppedWaiting({required Object name}) => '${name} wartet nicht mehr. Wenn du die App erlaubst, erhält sie Zugang, sobald sie sich das nächste Mal verbindet.';
	@override String get warning => 'Erlaube nur eine App, die du selbst gestartet hast. Der Name ist die eigene Angabe der App, und was sie darf, kannst du in den Einstellungen unter Verbundene Apps ändern oder entfernen.';
	@override String get deny => 'Nicht erlauben';
	@override String get allow => 'Erlauben';
}

// Path: settings.extensionSections
class _Translations$settings$extensionSections$de extends Translations$settings$extensionSections$en {
	_Translations$settings$extensionSections$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get activities => 'Aktivitäten';
	@override String get hunting => 'Jagd';
	@override String get contests => 'Wettbewerbe';
	@override String get lookups => 'Abfragen';
	@override String get dashboard => 'Dashboard';
}

// Path: settings.map
class _Translations$settings$map$de extends Translations$settings$map$en {
	_Translations$settings$map$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Karten';
	@override late final _Translations$settings$map$style$de style = _Translations$settings$map$style$de._(_root);
	@override late final _Translations$settings$map$showCallsigns$de showCallsigns = _Translations$settings$map$showCallsigns$de._(_root);
	@override late final _Translations$settings$map$showGrayline$de showGrayline = _Translations$settings$map$showGrayline$de._(_root);
	@override late final _Translations$settings$map$movement$de movement = _Translations$settings$map$movement$de._(_root);
	@override late final _Translations$settings$map$framing$de framing = _Translations$settings$map$framing$de._(_root);
	@override late final _Translations$settings$map$styleOpts$de styleOpts = _Translations$settings$map$styleOpts$de._(_root);
}

// Path: settings.integrations
class _Translations$settings$integrations$de extends Translations$settings$integrations$en {
	_Translations$settings$integrations$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Integrationen';
}

// Path: settings.linkSenders
class _Translations$settings$linkSenders$de extends Translations$settings$linkSenders$en {
	_Translations$settings$linkSenders$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Links von anderen Apps';
	@override String get unknownSender => 'Alle anderen Apps';
	@override String get allowed => 'Erlaubt';
	@override String get denied => 'Abgelehnt';
	@override String get remove => 'Entfernen';
}

// Path: settings.privacy
class _Translations$settings$privacy$de extends Translations$settings$privacy$en {
	_Translations$settings$privacy$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Datenschutz';
	@override late final _Translations$settings$privacy$shareAppData$de shareAppData = _Translations$settings$privacy$shareAppData$de._(_root);
	@override late final _Translations$settings$privacy$shareOpData$de shareOpData = _Translations$settings$privacy$shareOpData$de._(_root);
	@override String get privacyPolicy => 'Datenschutzerklärung';
	@override String get termsOfService => 'Nutzungsbedingungen';
}

// Path: settings.sync
class _Translations$settings$sync$de extends Translations$settings$sync$en {
	_Translations$settings$sync$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cloud-Sync';
	@override String get moreSettings => 'Weitere Sync-Einstellungen';
	@override String get enable => 'Sync aktivieren';
	@override String get deviceKey => 'Geräteschlüssel';
}

// Path: settings.peers
class _Translations$settings$peers$de extends Translations$settings$peers$en {
	_Translations$settings$peers$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Andere Geräte';
	@override String get enable => 'Mit anderen Geräten verbinden';
	@override String get enableDescription => 'Teilen von Betrieben, Logging, CAT und GPS mit anderen Geräten über das lokale Netzwerk erlauben';
	@override String get bleEnable => 'Über Bluetooth verbinden';
	@override String get bleDescription => 'Bluetooth LE verwenden, um auch ohne lokales Netzwerk zu verbinden';
	@override String get thisDevice => 'Dieses Gerät';
	@override String get deviceName => 'Name';
	@override String get deviceNameHint => 'So sehen andere Geräte dieses Gerät';
	@override String get pairedDevices => 'Verknüpfte Geräte';
	@override String get noPairedDevices => 'Noch keine Geräte verknüpft. Schalte dies auf einem anderen Gerät in diesem Netzwerk ein, um sie zu verknüpfen.';
	@override String deviceListProblem({required Object error}) => 'Deine verknüpften Geräte können nicht gelesen werden: ${error}';
	@override String get nearby => 'In der Nähe';
	@override String get connected => 'Verbunden';
	@override String get viaBluetooth => 'über Bluetooth';
	@override String get connecting => 'Verbinde…';
	@override String get syncing => 'Synchronisiere…';
	@override String get waitingForThem => 'Warte auf das andere Gerät';
	@override String get notConnected => 'Nicht verbunden';
	@override String get wantsToPair => 'möchte diesen Betrieb teilen';
	@override String get allow => 'Erlauben';
	@override String get link => 'Verknüpfen';
	@override String get reject => 'Ablehnen';
	@override String get forget => 'Vergessen';
	@override String forgetTitle({required Object name}) => '${name} vergessen?';
	@override String get forgetBody => 'Es synchronisiert dann nicht mehr mit diesem Gerät. Du kannst es später wieder erlauben, und bereits geloggte Kontakte bleiben erhalten.';
	@override String pairTitle({required Object name}) => 'Mit ${name} verknüpfen';
	@override String get pairBody => 'Dieses Gerät ist in deinem lokalen Netzwerk und möchte sich verbinden.';
	@override String get pairBodyBle => 'Dieses Gerät ist in der Nähe und möchte sich über Bluetooth LE verbinden.';
	@override String get pairIdLabel => 'Geräte-ID';
	@override String get pairWarning => 'Verknüpfe nur Geräte, die du kennst. Jedes Gerät in diesem Netzwerk kann eine Anfrage senden.';
	@override String get pairWarningBle => 'Verknüpfe nur Geräte, die du kennst. Jedes Gerät in der Nähe kann eine Anfrage senden.';
	@override String problem({required Object error}) => 'Das lokale Netzwerk kann nicht erreicht werden: ${error}';
	@override String bleProblem({required Object error}) => 'Bluetooth: ${error}';
	@override String statusConnected({required Object device}) => 'Verbunden mit ${device}';
	@override String statusLost({required Object device}) => 'Verbindung zu ${device} verloren';
	@override String statusLeft({required Object device}) => '${device} hat sich getrennt';
	@override String contactsSkipped({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '1 Kontakt von ${device} konnte hier nicht gespeichert werden. Er wurde übersprungen, damit der Rest des Logs synchronisiert werden konnte.',
		other: '${formatted} Kontakte von ${device} konnten hier nicht gespeichert werden. Sie wurden übersprungen, damit der Rest des Logs synchronisiert werden konnte.',
	);
	@override String statusPerma({required Object connected, required Object linked}) => 'Andere Geräte: ${connected} von ${linked} verbunden';
	@override String get screenEnable => 'Bildschirme und Fenster teilen';
	@override String get screenDescription => 'Anderen Geräten erlauben, Bildschirme oder Fenster dieses Computers anzuzeigen';
	@override String get screenSources => 'Bildschirme und Fenster';
	@override String get screenRefresh => 'Liste aktualisieren';
	@override String get screenUnsupportedPlatform => 'Dieses Gerät kann seinen Bildschirm nicht teilen. macOS kann es; jedes Gerät kann einen Bildschirm anzeigen, den ein anderes teilt.';
	@override String get screenUnsupportedVersion => 'Zum Teilen eines Bildschirms ist macOS 12.3 oder neuer nötig. Dieses Gerät kann trotzdem einen Bildschirm anzeigen, den ein anderes teilt.';
	@override String get screenNeedsPermission => 'macOS braucht deine Berechtigung zur Bildschirmaufnahme, bevor diese App einen Bildschirm teilen kann.';
	@override String get screenGrantPermission => 'Berechtigung anfragen';
	@override String get screenRelaunchAfterGranting => 'Erlaube es in den Systemeinstellungen unter Datenschutz & Sicherheit → Bildschirmaufnahme, beende dann diese App und öffne sie erneut – macOS teilt einer App die Änderung erst beim nächsten Start mit.';
	@override String screenProblem({required Object error}) => 'Bildschirmfreigabe: ${error}';
	@override String get screenChooseTitle => 'Wählen, was geteilt wird';
	@override String get screenChooseButton => 'Wählen, was geteilt wird…';
	@override String get screenTabScreens => 'Bildschirme';
	@override String get screenTabApps => 'Apps';
	@override String get screenTabWindows => 'Fenster';
	@override String get screenTabEmpty => 'Nichts dieser Art gefunden.';
	@override String get screenSharedSummaryNone => 'Noch nichts gewählt.';
	@override String get screenThisDevice => 'Dieses Gerät';
	@override String screenSharedTo({required Object devices}) => 'Angezeigt auf ${devices}';
	@override String get screenSharedToNobody => 'Wird nicht angezeigt';
	@override String screenStopSharing({required Object name}) => 'Teilen von ${name} beenden';
}

// Path: settings.supporter
class _Translations$settings$supporter$de extends Translations$settings$supporter$en {
	_Translations$settings$supporter$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String isSupporter({required Object call}) => '${call} ist ein Unterstützer von Ham2K';
	@override String couldBeSupporter({required Object call}) => '${call} könnte ein Unterstützer von Ham2K sein';
	@override String get contribute => 'Unterstützen';
	@override String badge({required Object year}) => 'Unterstützerabzeichen ${year}';
}

// Path: settings.syncPanel
class _Translations$settings$syncPanel$de extends Translations$settings$syncPanel$en {
	_Translations$settings$syncPanel$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get subscription => 'Abonnement';
	@override String get subscribe => 'Abonnieren';
	@override String get subscribeDescription => 'Der kostenlose Plan synchronisiert deine letzten 7 Tage zwischen zwei Geräten mit begrenzter Geschwindigkeit. Ein Abonnement synchronisiert alle deine Betriebe zwischen all deinen Geräten mit voller Geschwindigkeit.';
	@override String get subscribed => 'Abonniert';
	@override String get subscribedDescription => 'Danke für dein Abonnement! Alles wird mit voller Geschwindigkeit zwischen all deinen Geräten synchronisiert. Tippe, um zu verwalten.';
	@override String get purchasePending => 'Schließe den Kauf in deinem Browser ab. Er erscheint hier, sobald er abgeschlossen ist.';
	@override String subscriptionRefused({required Object error}) => 'Der Sync-Server hat das Abonnement nicht angenommen: ${error}';
	@override String get purchaseUnavailable => 'Käufe werden deinem Sync-Konto zugeordnet, und es konnte nicht erreicht werden. Versuche es erneut, sobald du online bist.';
	@override String get manageUnavailable => 'Die Verwaltungsseite deines Abonnements kann gerade nicht geöffnet werden. Ein auf einem Telefon gekauftes Abonnement wird im App-Store dieses Telefons verwaltet.';
	@override String get configuration => 'Sync-Konfiguration';
	@override String get enableTitle => 'Mit Ham2K Log Filer synchronisieren';
	@override String get enabledDescription => 'Dein Log wird gesichert und zwischen Geräten synchronisiert';
	@override String get disabledDescription => 'Aus – bleibt nur auf diesem Gerät';
	@override String get syncing => 'Synchronisiere';
	@override String get account => 'Konto';
	@override String get refresh => 'Aktualisieren';
	@override String get switchAccounts => 'Konto wechseln';
	@override String get switchAccountsDescription => 'Dieses Gerät per QR-Code oder E-Mail mit einem anderen Konto verknüpfen';
	@override String get connectionRequests => 'Verbindungsanfragen';
	@override String connectionRequestsDescription({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Ein Gerät wartet darauf, diesem Konto beizutreten',
		other: '${n} Geräte warten darauf, diesem Konto beizutreten',
	);
	@override String get accountEmailTitle => 'Konto-E-Mail';
	@override String accountEmailSent({required Object email}) => 'Bestätigung an ${email} gesendet. Öffne den Link dort, um die Änderung abzuschließen.';
	@override String get resendConfirmation => 'Bestätigungs-E-Mail erneut senden';
	@override String resendConfirmationDescription({required Object email}) => 'Warte auf ${email}';
	@override String accountEmailResent({required Object email}) => 'Erneut an ${email} gesendet.';
	@override String get deviceLinked => 'Das andere Gerät ist jetzt mit diesem Konto verknüpft.';
	@override String get checking => 'Prüfe…';
	@override String get notLinked => 'Noch nicht verknüpft';
	@override String linkedAccount({required Object account, required Object id}) => '${account} (#${id})';
	@override String get replaceDialogTitle => 'Lokale Daten ersetzen?';
	@override String countOperations({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} Betrieb',
		other: '${n} Betriebe',
	);
	@override String countQsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} QSO',
		other: '${n} QSOs',
	);
	@override String get counts => 'Synchronisierte Daten';
	@override String countsLocal({required Object qsos, required Object operations}) => 'Dieses Gerät: ${qsos} · ${operations}';
	@override String countsPending({required Object items}) => 'Noch hochzuladen: ${items}';
	@override String countsServer({required Object qsos, required Object operations}) => 'Server: ${qsos} · ${operations}';
	@override String get countsLocalChecking => 'Dieses Gerät: wird geprüft…';
	@override String get countsServerChecking => 'Server: wird geprüft…';
	@override String get countsServerUnavailable => 'Server: nicht verfügbar';
	@override String replaceDialogBody({required Object operations, required Object qsos}) => 'Dies sichert und löscht ${operations} und ${qsos} von diesem Gerät und lädt stattdessen die Daten des Kontos herunter. Die Sicherung bleibt in der Datenbank dieses Geräts.';
	@override String get replace => 'Ersetzen';
	@override String get pendingBannerTitle => 'Neues Konto bei Ham2K Log Filer erkannt';
	@override String get pendingBannerBody => 'Behalte die vorhandenen Betriebe und QSOs dieses Geräts und führe sie mit dem Konto zusammen, oder ersetze sie durch die Daten des Kontos (in beiden Fällen bleibt eine Sicherung auf diesem Gerät).';
	@override String get combine => 'Kombinieren';
	@override String get authIssueTitle => 'Sync kann sich nicht verbinden';
	@override String get authIssueText => 'Ham2K Log Filer lehnt dieses Gerät immer wieder ab. Prüfe dein Rufzeichen in den Sync-Einstellungen.';
	@override String stuckTitle({required Object time}) => 'Log seit ${time} nicht gesichert';
	@override String get stuckText => 'Der Sync schlägt immer wieder fehl. Was du loggst, bleibt auf diesem Gerät, bis er wieder durchkommt.';
	@override String get openSettings => 'Sync-Einstellungen öffnen';
}

// Path: settings.accounts
class _Translations$settings$accounts$de extends Translations$settings$accounts$en {
	_Translations$settings$accounts$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Konten, Dienste & Datenquellen';
	@override String get none => 'Keine aktiven Erweiterungen mit Konten';
	@override String get notConfigured => 'Nicht konfiguriert';
	@override String get connected => 'Verbunden';
	@override String get cancelLogin => 'Anmeldung abbrechen';
	@override String get openInBrowser => 'Im Browser öffnen';
	@override String loggedInAs({required Object identity}) => 'Angemeldet als ${identity}';
	@override String get pressSaveToKeep => 'Drücke „Speichern“, damit dieses Konto verbunden bleibt.';
	@override String connectedTo({required Object label}) => 'Verbunden mit ${label}';
	@override String get connect => 'Verbinden';
	@override String signsInAt({required Object host, required Object extension}) => 'Meldet sich bei ${host} an, für ${extension}';
	@override String oauthClientRegisteredTo({required Object owner, required Object extension}) => 'Diese Anmeldung ist auf ${owner} registriert, daher kann ${extension} sie nicht verwenden';
	@override String oauthAnsweredByAnother({required Object extension}) => 'Ein anderer Dienst hat auf die Anmeldung von ${extension} geantwortet, daher wurde sie abgebrochen';
	@override String get disconnect => 'Trennen';
	@override String get connectedAs => 'Verbunden als';
	@override String get test => 'Testen';
	@override String get chooseFile => 'Datei wählen…';
	@override String get removeFile => 'Entfernen';
	@override String get noFileChosen => 'Keine Datei gewählt';
	@override String get fileChosen => 'Datei gewählt';
	@override String fileTooLarge({required Object name, required Object size}) => '${name} ist zu groß: Dieses Konto nimmt eine Datei mit bis zu ${size} KB an';
	@override String fileTooLargeBytes({required Object name, required Object size}) => '${name} ist zu groß: Dieses Konto nimmt eine Datei mit bis zu ${size} Bytes an';
	@override String fileUnreadable({required Object error}) => 'Diese Datei konnte nicht gelesen werden: ${error}';
	@override String fileEmpty({required Object name}) => '${name} ist leer';
	@override String get certificatePassword => 'Passwort für diese Zertifikatsdatei';
	@override String certificateWrongPassword({required Object name}) => 'Das Passwort öffnet ${name} nicht';
	@override String certificateNoKey({required Object name}) => '${name} enthält keinen privaten Schlüssel und kann daher nicht signieren. Speichere das Zertifikat erneut, zusammen mit seinem Schlüssel';
	@override String certificateNotPkcs12({required Object name}) => '${name} ist keine Zertifikatsdatei (.p12)';
	@override String certificateUnsupported({required Object name}) => '${name} enthält ein Zertifikat, mit dem diese App nicht signieren kann';
	@override String certificateNotOnDevice({required Object name}) => 'Dieses Gerät hat keinen Schlüssel für ${name}. Wähle die Datei erneut, um von hier aus zu signieren';
	@override String saveFailed({required Object error}) => 'Speichern fehlgeschlagen: ${error}';
	@override String loginFailed({required Object error}) => 'Anmeldung fehlgeschlagen: ${error}';
	@override String get lookupFailed => 'Konten sind gerade nicht verfügbar – versuche es gleich noch einmal';
	@override String get browserLoginTitle => 'Schließe die Anmeldung in deinem Webbrowser ab';
	@override String get relayLoginWaiting => 'Warte, bis du die Anmeldung abgeschlossen hast – danach geht es automatisch weiter.';
	@override String get loginNoResponse => 'Dieses Gerät hat noch keine Rückmeldung von der Anmeldung erhalten. Wenn du im Browser schon fertig bist, brich ab und versuche noch einmal, das Konto zu verbinden.';
	@override String get relayLoginNotOpened => 'Ham2K Power Logger konnte deinen Browser nicht automatisch öffnen. Öffne die Anmeldeseite mit der Schaltfläche unten selbst.';
	@override String get relayLoginUnavailable => 'Der für diese Anmeldung nötige Sync-Server konnte nicht erreicht werden. Prüfe deine Verbindung und versuche es erneut.';
	@override String get loginIncompleteResponse => 'Dieser Anmeldeversuch wurde nicht korrekt abgeschlossen. Bitte versuche noch einmal, das Konto zu verbinden.';
	@override String tokenExchangeFailed({required Object status}) => 'der Anmeldedienst hat den Code nicht eingelöst (HTTP ${status})';
	@override String tokenExchangeFailedCode({required Object status, required Object code}) => 'der Anmeldedienst hat den Code nicht eingelöst (HTTP ${status}: ${code})';
	@override String get tokenReplyUnreadable => 'der Anmeldedienst hat ohne die Tokens geantwortet';
	@override String get noKeyringTitle => 'Kontoanmeldungen können nicht gespeichert werden';
	@override String get noKeyringText => 'Ham2K Power Logger erreicht keinen Schlüsselbunddienst auf diesem Computer, daher können Kontoanmeldungen weder gespeichert noch gelesen werden – das Verbinden eines Kontos schlägt fehl, bis das behoben ist. Installiere und starte **gnome-keyring**, **KWallet** oder **KeePassXC** oder entsperre deinen vorhandenen Schlüsselbund und starte dann neu. Logging, Exporte und Datendateien sind nicht betroffen; der Log-Sync bleibt so lange aus.';
	@override String get noKeyringInline => 'Anmeldungen können nicht gespeichert werden: Der Schlüsselbund dieses Computers ist nicht erreichbar. Installiere und starte gnome-keyring, KWallet oder KeePassXC oder entsperre deinen vorhandenen.';
	@override String get noSecureStorageInline => 'Anmeldungen können nicht gespeichert werden: Der sichere Speicher dieses Computers ist nicht erreichbar.';
}

// Path: settings.station
class _Translations$settings$station$de extends Translations$settings$station$en {
	_Translations$settings$station$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Stationskonfiguration & CAT-Steuerung';
	@override String get none => 'Keine Stationsgeräte konfiguriert';
	@override String get add => 'Hinzufügen';
	@override String get addTitle => 'Gerät hinzufügen';
	@override String get searchHint => 'Stationsgeräte suchen';
	@override String get noMatches => 'Kein passendes Gerät';
	@override String get detectedEquipment => 'Erkannte Stationsgeräte';
	@override String discoveryUnavailable({required Object error}) => 'Es kann nicht nach Funkgeräten gelauscht werden: ${error}';
	@override String get edit => 'Gerät bearbeiten';
	@override String get name => 'Name';
	@override String get nameDescription => 'Wie du es nennst – „Linkes Funkgerät“. Optional.';
	@override String get transport => 'Verbindung';
	@override String get transportOther => 'Andere…';
	@override String get speExpertNotes => '- **Schließe zuerst das Term-Programm von SPE.** Der Port der Endstufe nimmt immer nur ein Programm an, und ihre USB- und RS-232-Ports können nicht gleichzeitig verwendet werden.\n- **„Einschalten“ hält die Endstufe eingeschaltet.** Es legt die DTR-Leitung des Ports auf High und hält sie dort, wie es das SPE-eigene Programm tut, und diese Endstufe merkt sich das, sodass jedes Verbinden die Leitung wieder auf High legt. Solange sie auf High liegt, lässt sich die Endstufe nicht mit ihrem eigenen Netzschalter ausschalten. „Ausschalten“ legt die Leitung auf Low und schaltet die Endstufe aus. Auch das Beenden der App oder das Abziehen des Kabels kann sie ausschalten.\n- **Die Endstufe wählt ihr Band selbst** anhand der CAT- oder Banddaten des Funkgeräts, wie sie es auch ohne die App tut. „Band runter“ und „Band hoch“ schalten es nur von Hand weiter.';
	@override String get serialTcpNotes => 'Eine serielle Netzwerkbrücke (ser2net, ein serieller Geräteserver, socat) reicht den seriellen Port des Geräts an einen TCP-Socket weiter, und die App spricht über die Brücke mit ihm wie über ein Kabel. Gib Adresse und Port der Brücke ein, nicht die des Geräts.\n\n- **Nur Raw-Modus.** Eine Brücke im Telnet- oder RFC-2217-Modus fügt dem Datenstrom eigene Bytes hinzu, die das Gerät als Datenmüll liest. Stelle in ser2net den Accepter der Verbindung auf reines `tcp`, ohne `telnet`.\n- **Die Brücke legt die Geschwindigkeit fest**, und sie muss wie bei einem Kabel zur Rate des Geräts passen. Stelle „Geschwindigkeit“ unter „Erweiterte Einstellungen“ auf denselben Wert, damit die App ihr Tempo an diese Leitung anpasst. Eine Leitung, die für das Gerät gehalten werden muss, etwa RTS bei einem Kenwood oder DTR bei einer SPE-Endstufe, muss ebenfalls die Brücke halten: Die App kann sie nicht schalten.\n- **Immer nur ein Client.** Die meisten Brücken nehmen eine Verbindung pro Port an und legen bei jeder weiteren sofort auf. Die Verbindung schlägt dann mit der Begründung der Brücke fehl oder meldet, wenn die Brücke keine nennt, dass vielleicht etwas anderes den Port belegt, etwa ein Logger, WSJT-X oder rigctld an der Station.\n- **Die App wartet nach dem Verbinden eine halbe Sekunde**, bevor sie etwas sendet, während die Brücke den seriellen Port öffnet: Eine Brücke verwirft, was vorher ankommt.';
	@override String get serialTcpBaudRateDescription => 'Die Geschwindigkeit, mit der die Brücke den seriellen Port des Funkgeräts betreibt: die CAT-Rate des Funkgeräts. Festgelegt wird sie durch die Einstellung der Brücke selbst; diese Angabe sagt der App, wie schnell diese Leitung ist.';
	@override String get moreBand => 'Mehr';
	@override String get host => 'Adresse';
	@override String get hostDescription => 'Hostname oder IP-Adresse des Funkgeräts in deinem Netzwerk.';
	@override String get port => 'Port';
	@override String get hostRequired => 'Eine Adresse ist erforderlich';
	@override String get portInvalid => 'Der Port muss zwischen 1 und 65535 liegen';
	@override String get listenPort => 'Auf Port lauschen';
	@override String get listenPortDescription => 'Der Port, an den die App sendet, die das GPS teilt.';
	@override String listeningOn({required Object port}) => 'Lauscht auf Port ${port}';
	@override String get connect => 'Verbinden';
	@override String get disconnect => 'Trennen';
	@override String get stopConnecting => 'Verbinden abbrechen';
	@override String get remove => 'Entfernen';
	@override String removeTitle({required Object name}) => '${name} entfernen?';
	@override String get removeMessage => 'Es wird nur aus der App entfernt. Die Einstellungen des Geräts bleiben unverändert.';
	@override String unknownType({required Object typeKey}) => 'Unbekannter Gerätetyp „${typeKey}“';
	@override String get report => 'Melden';
	@override String get reportTitle => 'Dieses Funkgerät melden';
	@override String get reportIntro => 'Sag uns, welches Funkgerät das wirklich ist und wie es lief. Dein Bericht wird zu einer Karte, die das Ham2K-Team liest, und was du darüber schreibst, wie du es zum Laufen gebracht hast, hilft vielleicht dem nächsten Operator mit demselben Funkgerät.';
	@override String get reportManufacturer => 'Hersteller';
	@override String get reportManufacturerDescription => 'Wer es herstellt – Icom, Yaesu, Kenwood, Elecraft…';
	@override String get reportManufacturerRequired => 'Ein Hersteller ist erforderlich';
	@override String get reportModel => 'Modell';
	@override String get reportModelDescription => 'Das Modell, wie das Funkgerät selbst es nennt – „IC-7300“, „FT-991A“.';
	@override String get reportModelRequired => 'Ein Modell ist erforderlich';
	@override String get reportOutcome => 'Wie lief es?';
	@override String get reportOutcomeWorks => 'Hat gut funktioniert';
	@override String get reportOutcomeIssues => 'Hat funktioniert, mit Problemen';
	@override String get reportOutcomeFails => 'Hat gar nicht funktioniert';
	@override String get reportOutcomeRequired => 'Bitte sag uns, wie es lief';
	@override String get reportComments => 'Kommentare';
	@override String get reportCommentsPlaceholder => 'Was funktioniert hat, was nicht, alles, was dich überrascht hat.';
	@override String get reportHints => 'Tipps zur Fehlerbehebung';
	@override String get reportHintsPlaceholder => 'Möchtest du anderen Nutzern Tipps zur Fehlerbehebung geben?';
	@override String get reportSend => 'Bericht senden';
	@override String get reportSending => 'Sende deinen Bericht…';
	@override String reportSent({required Object ref}) => 'Danke – dein Bericht wurde als ${ref} erfasst.';
	@override String get reportSentNoRef => 'Danke – dein Bericht wurde gesendet.';
	@override String reportFailed({required Object error}) => 'Der Bericht wurde nicht gesendet: ${error}';
	@override String get troubleshootingNotes => 'Hinweise zur Fehlerbehebung';
	@override String get mainVfo => 'Haupt-VFO';
	@override String get serialPort => 'Serieller Port';
	@override String get serialPortDescription => 'Der Port, an dem die CAT-Schnittstelle des Funkgeräts erscheint.';
	@override String get serialPortRequired => 'Wähle einen seriellen Port';
	@override String serialPortOrdinal({required Object n, required Object total}) => 'Port ${n} von ${total}';
	@override String get serialPortSuggested => 'vorgeschlagen';
	@override String get serialPortJustNow => 'Kürzlich verbunden';
	@override String get serialPortNoDriver => 'kein Treiber';
	@override String get serialDeviceRequest => 'USB-Gerät hinzufügen…';
	@override String get bleDevice => 'Bluetooth-LE-Gerät';
	@override String get bleDeviceDescription => 'Die serielle Brücke, über die dein Funkgerät verbunden ist, z.B. ein LiNK500MP im Modus 4 oder ein BLE-Seriell-Adapter.';
	@override String get bleScan => 'Nach Bluetooth-LE-Geräten suchen…';
	@override String get bleScanNoneFound => 'Keine Bluetooth-LE-Geräte gefunden. Prüfe, ob die Brücke eingeschaltet, in der Nähe und in ihrem Bluetooth-LE-Modus ist (Modus 4 beim LiNK500MP).';
	@override String bleScanFailed({required Object reason}) => 'Die Bluetooth-LE-Suche konnte nicht ausgeführt werden: ${reason}';
	@override String get bleOff => 'Bluetooth ist ausgeschaltet.';
	@override String get bleDenied => 'Die Bluetooth-Berechtigung wurde nicht erteilt. Erlaube sie in den Systemeinstellungen und versuche es dann erneut.';
	@override String get bleUnsupported => 'Dieses Gerät hat kein Bluetooth LE.';
	@override String get bleStarting => 'Bluetooth startet noch. Versuche es gleich noch einmal.';
	@override String get bleConnectFailed => 'Das Bluetooth-LE-Gerät ist nicht erreichbar. Prüfe, ob es eingeschaltet, in der Nähe und nicht mit einer anderen App verbunden ist.';
	@override String bleNoSerialService({required Object services}) => 'Dieses Bluetooth-LE-Gerät hat keinen seriellen Dienst, den die App erkennt. Bitte melde es zusammen mit seinen Diensten: ${services}';
	@override String get baudRate => 'Geschwindigkeit (Baud)';
	@override String get baudRateDescription => 'Muss mit dem CAT-Menü des Funkgeräts übereinstimmen. Bei einer Abweichung sendet das Funkgerät Datenmüll zurück und keinen Fehler.';
	@override String get serialRtsHigh => 'RTS hoch halten';
	@override String get serialRtsHighDescription => 'Nur für ein Funkgerät, das vor dem Antworten auf RTS wartet, z.B. ein Yaesu mit eingeschaltetem CAT RTS. Bei einem Digirig, SignaLink und den meisten selbstgebauten Kabeln ist RTS die PTT, und RTS dauerhaft auf High bedeutet Senden.';
	@override String get serialDtrHigh => 'DTR hoch halten';
	@override String get serialDtrHighDescription => 'Nur für eine CAT-Schnittstelle, die ihren Strom aus DTR bezieht, z.B. manche RS-232-Kabel für den FT-817. Bei vielen Kabeln tastet DTR CW oder PTT, und DTR dauerhaft auf High bedeutet Senden.';
	@override String get serialUsbDriver => 'USB-Chip-Treiber';
	@override String get serialUsbDriverDescription => '„Automatisch“ erkennt die meisten Adapter. Wähle den Chip nur bei einem Adapter, für den die Portliste „kein Treiber“ meldet – seine Verpackung oder eine USB-Geräteliste nennt ihn.';
	@override String get serialUsbDriverAuto => 'Automatisch';
	@override String get civAddress => 'CI-V-Adresse des Funkgeräts';
	@override String get civAddressDescription => 'Hexadezimal, wie im CI-V-Menü des Funkgeräts angezeigt. Der IC-705 wird mit A4 ausgeliefert.';
	@override String get civAddressInvalid => 'Eine CI-V-Adresse besteht aus zwei Hex-Ziffern, 01 bis FF';
	@override String flexSliceLabel({required Object letter}) => 'Slice ${letter}';
	@override String flexSliceOnThisApp({required Object letter}) => 'Slice ${letter} in dieser App';
	@override String flexSliceOnApp({required Object letter, required Object app}) => 'Slice ${letter} in ${app}';
	@override String flexSliceOnAppAt({required Object letter, required Object app, required Object station}) => 'Slice ${letter} in ${app} an ${station}';
	@override String flexSliceAt({required Object letter, required Object station}) => 'Slice ${letter} an ${station}';
	@override String get flexNewSlice => 'Neuer Slice';
	@override String get flexNewSliceRefused => 'Das Funkgerät hat keinen neuen Slice geöffnet';
	@override String get flexCloseSliceRefused => 'Das Funkgerät hat den Slice nicht geschlossen';
	@override String get flexStationRefused => 'Das Funkgerät hat diese App als Station abgelehnt';
	@override String flexSliceOtherStation({required Object station}) => 'Nicht getastet: Versuche noch, ${station} zu erreichen, die den Slice steuert';
	@override String audioProblemOutput({required Object name}) => 'Hören hier nicht möglich: Der Ausgang ${name} ist nicht verbunden';
	@override String get audioProblemOutputOpen => 'Hören hier nicht möglich: Der Audioausgang ließ sich nicht öffnen';
	@override String get audioProblemRoute => 'Hören hier nicht möglich: Diese App konnte ihr Audio nicht weiterleiten';
	@override String audioProblemReceiveCard({required Object name}) => 'Hören hier nicht möglich: Die Soundkarte ${name} ist nicht verbunden';
	@override String get audioProblemReceiveCardOpen => 'Hören hier nicht möglich: Die zugehörige Soundkarte ließ sich nicht öffnen';
	@override String get audioProblemDaxChannels => 'Hören hier nicht möglich: Alle DAX-Kanäle des Funkgeräts sind belegt';
	@override String get audioProblemStream => 'Hören hier nicht möglich: Das Funkgerät hat seinen Audio-Stream abgelehnt';
	@override String get audioProblemStreamUnanswered => 'Hören hier nicht möglich: Das Funkgerät hat auf die Anfrage nach seinem Audio nicht geantwortet';
	@override String audioProblemMicrophone({required Object name}) => 'Sprechen hier nicht möglich: Das Mikrofon ${name} ist nicht verbunden';
	@override String get audioProblemMicrophoneOpen => 'Sprechen hier nicht möglich: Das Mikrofon ließ sich nicht öffnen';
	@override String get audioProblemTalkStream => 'Sprechen hier nicht möglich: Das Funkgerät hat den Mikrofon-Stream abgelehnt';
	@override String audioProblemTalkCard({required Object name}) => 'Sprechen hier nicht möglich: Die Soundkarte ${name} ist nicht verbunden';
	@override String get audioProblemTalkCardOpen => 'Sprechen hier nicht möglich: Die zugehörige Soundkarte ließ sich nicht öffnen';
	@override String get audioProblemTalkCardRefused => 'Senden nicht möglich: Das Funkgerät hat das Audio des Computers nicht angenommen';
	@override String get audioProblemTalkNotReady => 'Sprechen hier noch nicht möglich: Das Funkgerät hat den Mikrofon-Stream noch nicht angenommen';
	@override String get audioProblemIpv4 => 'Audio kann nicht über diesen Computer laufen: Verbinde dich über eine IPv4-Adresse mit dem Funkgerät';
	@override String get audioProblemEngine => 'Audio kann nicht über diesen Computer laufen: Die Audio-Engine dieser App ließ sich nicht starten';
	@override String get flexStationNameComputer => 'SmartSDR-Name für diesen Computer';
	@override String get flexStationNameDevice => 'SmartSDR-Name für dieses Gerät';
	@override String get flexStationNameDescription => 'Der Name, unter dem SmartSDR und die anderen Stationen des Funkgeräts die Slices dieser App aufführen. Bleibt das Feld leer, ist es der Name dieses Systems.';
	@override String get flexCloseSlice => 'Slice schließen';
	@override String get flexSliceInvalid => 'Wähle einen der Slices des Funkgeräts, A bis H';
	@override String flexSliceMissing({required Object letter}) => 'Slice ${letter} wird auf diesem Funkgerät nicht verwendet – wähle einen anderen Slice oder erstelle ihn in SmartSDR';
	@override String get listenToAudio => 'Audio hören';
	@override String get fullDuplex => 'Full Duplex';
	@override String get fullDuplexOn => 'Die anderen Slices des Funkgeräts empfangen weiter, während es sendet';
	@override String get fullDuplexOff => 'Die anderen Slices des Funkgeräts sind stummgeschaltet, während es sendet';
	@override String get fullDuplexRefused => 'Das Funkgerät hat Full Duplex nicht umgeschaltet';
	@override String get audioMixing => 'Audiomischung';
	@override String get audioVolume => 'Lautstärke';
	@override String get audioOutput => 'Ausgang';
	@override String get audioOutputDefault => 'Standardausgang des Systems';
	@override String audioDevicesUnlisted({required Object name}) => '${name} (Geräte konnten nicht aufgelistet werden)';
	@override String get audioOnThisComputer => 'Auf diesem Computer';
	@override String get audioOnThisDevice => 'Auf diesem Gerät';
	@override String get audioOnTheRadio => 'Am Funkgerät';
	@override String audioThroughCard({required Object name}) => 'Über ${name}';
	@override String audioMixRadioInSet({required Object set, required Object name}) => '${set}: ${name}';
	@override String audioMixRadioChannel({required Object name, required Object channel}) => '${name} ${channel}';
	@override String get audioBalanceLeftShort => 'L';
	@override String get audioBalanceRightShort => 'R';
	@override String audioBalanceOf({required Object name}) => 'Balance von ${name}';
	@override String get audioBalanceCentered => 'Mittig';
	@override String audioBalanceLeft({required Object percent}) => '${percent}% links';
	@override String audioBalanceRight({required Object percent}) => '${percent}% rechts';
	@override String audioMute({required Object name}) => '${name} stummschalten';
	@override String audioUnmute({required Object name}) => 'Stummschaltung von ${name} aufheben';
	@override String get audioMixAllMuted => 'Stummgeschaltet';
	@override String audioMixMuted({required Object names}) => 'Stummgeschaltet: ${names}';
	@override String receiveAudioOutputMissing({required Object name}) => '${name} (nicht verbunden)';
	@override String get receiveAudioDelay => 'Max. Pufferung des Empfangsaudios';
	@override String get receiveAudioDelayDescription => 'Wie weit das Audio hinter dem Funkgerät zurückliegen darf, um ein ausgelastetes Netzwerk zu überbrücken. Kürzer ist unmittelbarer, hat aber häufiger Aussetzer, besonders über WLAN.';
	@override String get receiveAudioDelay40 => 'Kurz, bis 40 ms (kabelgebundenes Netzwerk)';
	@override String get receiveAudioDelay100 => 'Mittel, bis 100 ms';
	@override String get receiveAudioDelay250 => 'Lang, bis 250 ms (WLAN)';
	@override String get receiveAudioDelay500 => 'Am längsten, bis 500 ms';
	@override String get microphone => 'Mikrofon';
	@override String get microphoneDefault => 'Standardeingang des Systems';
	@override String get channelNotInUse => 'nicht belegt';
	@override String get channelHeldByUnknown => 'von einem anderen Programm belegt';
	@override String get flexNoSlices => 'Dieses Funkgerät hat keine Slices gemeldet – prüfe, ob SmartSDR läuft und ob dieser Client abonnieren darf';
	@override String get spectrumUnsupported => 'Dieses Funkgerät sendet kein Spektrum über CAT';
	@override String get spectrumRequiresBaud => 'Erfordert CAT mit 115200 bps';
	@override String get spectrumNoRadio => 'Kein Funkgerät verbunden';
	@override String get spectrumWaiting => 'Warte auf das Spektrum des Funkgeräts…';
	@override String get spectrumUnavailable => 'Spektrumanzeige nicht verfügbar';
	@override String get spectrumScopeUnavailable => 'Dieser SDR ist nicht verfügbar';
	@override String spectrumScopeFollows({required Object radio}) => 'Dieser SDR folgt ${radio}';
	@override String get spectrumFlexNoSlice => 'Der Flex hat keinen freien Slice, um das Band dieses Funkgeräts anzuzeigen';
	@override String get spectrumFlexNotConnected => 'Der Flex ist nicht verbunden';
	@override String get spectrumFlexRefused => 'Der Flex hat keinen Slice geöffnet, um das Band dieses Funkgeräts anzuzeigen';
	@override String get spectrumFlexSliceDisconnected => 'Einer der Slices auf dem Flex ist getrennt';
	@override String get spectrumFlexOwnSlice => 'Dieses Funkgerät ist einer der Slices des Flex selbst und hat ein eigenes Scope';
	@override String get spectrumNoDaxChannel => 'Alle DAX-IQ-Kanäle dieses Funkgeräts sind belegt';
	@override String get spectrumNoPanadapter => 'Dieser Slice hat keinen Panadapter auf dem Funkgerät';
	@override String spectrumStreamRefused({required Object code}) => 'Das Funkgerät hat einen DAX-IQ-Stream abgelehnt (Fehler ${code})';
	@override String get spectrumNoUdp => 'Die Spektrumdaten des Funkgeräts können dieses Gerät nicht erreichen';
	@override String get spectrumTciNoIq => 'Vom TCI-Server kommt kein IQ. Thetis sendet es ab Version 2.10.3.13.';
	@override String get spectrumK4Unavailable => 'Das LAN-Spektrum des K4 kann nicht empfangen werden. Neuer Versuch…';
	@override String get spectrumK4RemoteUnavailable => 'Das Remote-Spektrum des K4 kann nicht empfangen werden';
	@override String get spectrumScopeRefused => 'Das Funkgerät hat seine Scope-Befehle abgelehnt';
	@override String get spectrumOutOfRange => 'Das Scope des Funkgeräts ist außerhalb des darstellbaren Bereichs eingestellt';
	@override String get spectrumBandUnsupported => 'Das Scope des Funkgeräts kann auf diesem Band nicht angezeigt werden';
	@override String spectrumCropped({required Object why}) => 'Ausschnitt aus einem breiteren Sweep. ${why}';
	@override String spectrumCroppedCap({required Object max}) => '${max} schmalere Sweeps dieses Funkgeräts laufen bereits';
	@override String get spectrumNoSweepToSpare => 'Das Funkgerät hat keinen weiteren Sweep frei';
	@override String get spectrumSweepFailed => 'Dieser schmalere Sweep funktioniert nicht mehr';
	@override String get civScopeAdjust => 'Bandscope automatisch anpassen';
	@override String get civScopeAdjustApp => 'Diese App passt das Bandscope an';
	@override String get civScopeAdjustRadio => 'Die Bandscope-Einstellungen des Funkgeräts werden unverändert verwendet';
	@override String get spectrumSdrNoRadio => 'Warte auf die Frequenz des verknüpften Funkgeräts…';
	@override String get spectrumSdrNotConnected => 'Der SDR ist nicht verbunden';
	@override String get spectrumSdrNoIf => 'Stelle die ZF-Frequenz des Funkgeräts in den Einstellungen dieses SDR ein';
	@override String get spectrumSdrUnreachable => 'Der SDR kann nicht dorthin abstimmen, wo das Funkgerät ist, oder ein anderes Programm hat ihn woanders abgestimmt';
	@override String get spectrumSdrServerClosed => 'Die Verbindung zum SDR-Server wurde beendet. Er ist möglicherweise belegt, hat keinen Empfänger angeschlossen oder ist nicht erreichbar';
	@override String get sdrTuning => 'Antenneneingang';
	@override String get sdrTuningDescription => 'Woher das Signal des Empfängers kommt. An einer eigenen Antenne stimmt er sich selbst ab und folgt dem Funkgerät; am ZF-Ausgang des Funkgeräts bleibt er auf der ZF.';
	@override String get sdrTuningIndependent => 'Eigene Antenne';
	@override String get sdrTuningIfTap => 'ZF-Ausgang des Funkgeräts';
	@override String get sdrIfHz => 'ZF-Frequenz (Hz)';
	@override String get sdrIfHzDescription => 'Nur für einen ZF-Ausgang: die Frequenz, auf der die Anzeigefrequenz des Funkgeräts in seiner ZF liegt, z.B. 68330000 bei einem FT-817.';
	@override String get sdrIfInverted => 'ZF ist invertiert';
	@override String get sdrGainDb => 'Verstärkung (dB)';
	@override String get sdrGainDbDescription => 'Lass das Feld leer für die automatische Verstärkung des Empfängers.';
	@override String get sdrOffsetHz => 'Frequenzversatz (Hz)';
	@override String get sdrOffsetHzDescription => 'Wird zu jeder Frequenz addiert, die an den Empfänger gesendet wird, für einen Upconverter: 125000000 bei einem Ham It Up.';
	@override String get sdrPpm => 'Frequenzkorrektur (ppm)';
	@override String get rtlDirectSampling => 'Direct Sampling';
	@override String get rtlDirectSamplingDescription => 'Für Kurzwelle mit einem RTL-SDR V3 ohne Upconverter. Ein RTL-SDR V4 erreicht die Kurzwelle auch ohne.';
	@override String get rtlDirectSamplingOff => 'Aus';
	@override String get rtlDirectSamplingI => 'I-Zweig';
	@override String get rtlDirectSamplingQ => 'Q-Zweig';
	@override String get rtlTcpNotAServer => 'Das ist kein rtl_tcp-Server';
	@override String get rtlTcpNotes => 'Die Verbindung geht zu einem **rtl_tcp-Server, den du selbst betreibst**, auf dem Computer, an dem der Dongle steckt.\n\n- **Starte ihn** mit `rtl_tcp -a 0.0.0.0`, damit andere Rechner ihn erreichen können; auf demselben Rechner genügt `rtl_tcp` allein.\n- Der **Port** ist 1234, sofern du den Server nicht mit `-p` gestartet hast.\n- **Nur ein Programm gleichzeitig:** rtl_tcp bedient einen einzigen Client. Die App verbindet sich nur, solange eine Spektrumanzeige zu sehen ist, und gibt den Server ein paar Sekunden nach deren Schließen wieder frei.\n- **Unter Android** stellt die App *SDR driver* denselben Server auf dem Telefon bereit.';
	@override String get rspTcpNotes => 'Die Verbindung geht zu einem **rsp_tcp-Server, den du selbst betreibst**, auf dem Computer, an dem der RSP steckt und auf dem die SDRplay-API installiert ist.\n\n- **Starte ihn** mit `rsp_tcp -a 0.0.0.0`.\n- Der **Port** ist 1234, sofern du den Server nicht mit `-p` gestartet hast.\n- **Nur ein Programm gleichzeitig:** Der Server nimmt einen einzigen Client an. Die App verbindet sich nur, solange eine Spektrumanzeige zu sehen ist.';
	@override String get spyServerNoDevice => 'Am SpyServer ist kein Empfänger angeschlossen';
	@override String get spyServerNotAServer => 'Das ist kein SpyServer oder keine Version, mit der diese App sprechen kann';
	@override String get spyServerGarbled => 'Der Datenstrom des SpyServers konnte nicht gelesen werden';
	@override String get spyServerNoSpectrum => 'Der SpyServer sendet kein Spektrum';
	@override String get spyServerGain => 'Verstärkungsstufe';
	@override String get spyServerGainDescription => 'Von 0 bis zur höchsten Stufe des Empfängers. Lass das Feld leer, um die Verstärkung des Servers beizubehalten. Nur das erste Programm, das mit dem Server verbunden ist, kann sie ändern.';
	@override String get sdrUsbSerial => 'Seriennummer';
	@override String get sdrUsbSerialDescription => 'Welcher Empfänger, wenn mehrere angeschlossen sind. Lass das Feld leer, um den ersten gefundenen zu verwenden.';
	@override String get sdrUsbGain => 'Verstärkungsstufe';
	@override String get sdrUsbGainDescription => 'Von 0 bis 21. Lass das Feld leer für die automatische Verstärkung des Empfängers.';
	@override String sdrUsbOpenFailed({required Object why}) => 'Der Empfänger konnte nicht geöffnet werden: ${why}';
	@override String get sdrUsbUnavailable => 'Dieser Build der App kann keine Empfänger über USB verwenden';
	@override String get sdrUsbSdrplayMissing => 'Die SDRplay-API ist nicht installiert. Installiere die SDRplay-Software für diesen Computer und versuche es dann erneut';
	@override String get sdrUsbSdrplayOnMac => 'Auf einem Mac wird ein SDRplay-Empfänger über rsp_tcp verbunden: Füge ihn als SDRplay im Netzwerk hinzu';
	@override String get sdrUsbLost => 'Der Empfänger liefert keine Daten mehr. Ist er noch angeschlossen?';
	@override String get sdrUsbNotes => 'Hier wird der Empfänger direkt am USB dieses Computers geöffnet, ohne dass dafür andere Software laufen muss.\n\n- **Nur ein Programm kann ihn gleichzeitig verwenden.** Schließe zuerst SDR#, SDR++ oder SpyServer.\n- **Unter Windows** braucht der Empfänger den WinUSB-Treiber, falls er nicht gefunden wird: Installiere ihn mit Zadig oder mit dem Treiber-Installer, der SDR# beiliegt.\n- **Unter Linux** braucht der Empfänger eine udev-Regel, damit er ohne root geöffnet werden kann, zum Beispiel in `/etc/udev/rules.d/52-airspy.rules`:\n  `SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"` für einen Airspy R2 oder Mini und `ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"` für einen Airspy HF+. Zieh ihn danach ab und steck ihn wieder ein.';
	@override String get sdrUsbSdrplayNotes => 'Hier wird ein SDRplay-Empfänger über die **SDRplay-API** geöffnet, die SDRplays eigener Software für Windows und Linux beiliegt: Installiere diese zuerst.\n\n- **Nur ein Programm kann ihn gleichzeitig verwenden.** Schließe zuerst SDRuno, SDRconnect oder SDR++.\n- **Auf einem Mac** verbindest du den Empfänger stattdessen über `rsp_tcp` und fügst ihn als SDRplay im Netzwerk hinzu.\n- Ein RSPduo wird als ein einzelner Empfänger verwendet, mit seinem ersten Tuner.';
	@override String get spyServerNotes => 'Die Verbindung geht zu **Airspys SpyServer**, der auf dem Computer läuft, an dem der Empfänger steckt, oder zu einem öffentlichen.\n\n- Der **Port** ist 5555, sofern in der `spyserver.config` des Servers nichts anderes steht.\n- **Der Server berechnet das Spektrum** und sendet ein paar Dutzend Kilobyte pro Sekunde, es funktioniert also auch über das Internet.\n- **Nur das erste verbundene Programm kann den Empfänger abstimmen.** Solange ein anderes verbunden ist, zeigt die Anzeige nur, worauf der Empfänger bereits abgestimmt ist.\n- **Wenn die Verbindung zustande kommt und sofort wieder abbricht,** ist der Server voll oder hat keinen Empfänger angeschlossen.';
	@override String get n3fjpNoRig => 'In N3FJP ist keine Funkgerät-Schnittstelle eingerichtet, daher folgt dies dem, was in N3FJP eingegeben wird, nicht einem Funkgerät';
	@override String get winkeyerKeyPort => 'Tastausgang';
	@override String get winkeyerKeyPortDescription => 'An welche der beiden Ausgangsbuchsen des Keyers dein Funkgerät angeschlossen ist.';
	@override String winkeyerKeyPortLabel({required Object n}) => 'Port ${n}';
	@override String get winkeyerPtt => 'PTT des Keyers verwenden';
	@override String get winkeyerPttDescription => 'Tastet die PTT-Leitung an derselben Buchse, für eine Endstufe oder ein Funkgerät, das das braucht. Lass es ausgeschaltet bei einem Funkgerät, das über seine Tastbuchse getastet wird.';
	@override String get winkeyerNoAnswer => 'An diesem Port hat kein WinKeyer geantwortet';
	@override String get winkeyerStoppedAnswering => 'Der WinKeyer hat beim Senden nicht mehr geantwortet; die Nachricht wurde verworfen';
	@override String get icomControlPort => 'Steuerport (UDP)';
	@override String get icomControlPortDescription => 'Der Control Port (UDP) des Funkgeräts – 50001, sofern er nicht in dessen Netzwerkeinstellungen geändert oder auf einen anderen Port weitergeleitet wurde.';
	@override String get icomSerialPort => 'Serieller Port (UDP)';
	@override String get icomSerialPortDescription => 'Der Serial Port (UDP) des Funkgeräts – 50002, sofern er nicht in dessen Netzwerkeinstellungen geändert oder auf einen anderen Port weitergeleitet wurde.';
	@override String get icomPortsDiffer => 'Steuerport und serieller Port müssen sich unterscheiden';
	@override String get radioUser => 'Benutzername des Funkgeräts';
	@override String get radioPass => 'Passwort des Funkgeräts';
	@override String get radioLoginDescription => 'Die Anmeldedaten unter Network → Remote am Funkgerät, nicht dein WLAN-Passwort.';
	@override String get radioUserRequired => 'Der Benutzername für die Fernsteuerung des Funkgeräts ist erforderlich';
	@override String get connectFailedBridgeClosed => 'Die Brücke hat die Verbindung sofort wieder getrennt. Möglicherweise belegt ein anderes Programm an der Station den Port des Funkgeräts: ein Logging-Programm, WSJT-X oder rigctld.';
	@override String connectFailedBridgeSaid({required Object said}) => 'Die Brücke hat die Verbindung sofort wieder getrennt und meldete „${said}“.';
	@override String get connectFailedBusy => 'Gerät ist belegt';
	@override String get connectFailedDenied => 'Zugriff verweigert';
	@override String get connectFailedDevice => 'Gerät nicht gefunden';
	@override String get connectFailedUnsupported => 'Kein Treiber erkennt den Chip dieses USB-Adapters. Wenn du weißt, welcher Chip es ist, wähle ihn unter USB-Chip-Treiber in den Erweiterten Einstellungen.';
	@override String get connectFailedLines => 'RTS/DTR konnten nicht wie eingestellt gehalten werden, daher wurde der Port geschlossen. Möglicherweise hat ein anderes Programm den Hardware-Handshake eingeschaltet gelassen – zieh das Kabel ab und steck es wieder ein.';
	@override String get connectFailedNetwork => 'Das Funkgerät kann im Netzwerk nicht gefunden werden. Prüfe seine Adresse und ob es eingeschaltet und erreichbar ist.';
	@override String connectFailedListenPort({required Object port}) => 'Port ${port} auf diesem Gerät ist bereits belegt. Schließe, was sonst darauf lauscht, oder ändere den Port.';
	@override String connectFailedListen({required Object port}) => 'Auf Port ${port} konnte nicht gelauscht werden. Wähle einen Port von 1024 bis 65535.';
	@override String connectFailedListenDetail({required Object port, required Object detail}) => 'Auf Port ${port} konnte nicht gelauscht werden: ${detail}';
	@override String get gpsdNoDevice => 'gpsd hat keinen GPS-Empfänger';
	@override String gpsdSaid({required Object message}) => 'gpsd hat abgelehnt: ${message}';
	@override String get gpsWaiting => 'Warte auf NMEA-Daten';
	@override String connectFailedReplyPort({required Object port}) => 'Port ${port} auf diesem Gerät ist bereits belegt, und dort kommen die Antworten an. Schließe, was sonst darauf lauscht – auch einen weiteren PstRotator-Eintrag – oder ändere den Port.';
	@override String get connectFailedTimeout => 'Das Funkgerät hat nicht rechtzeitig geantwortet. Prüfe, ob es eingeschaltet und erreichbar ist.';
	@override late final _Translations$settings$station$models$de models = _Translations$settings$station$models$de._(_root);
	@override late final _Translations$settings$station$transports$de transports = _Translations$settings$station$transports$de._(_root);
	@override String get troubleshootingTitle => 'Wenn das Funkgerät verbunden ist, aber keine Frequenz angezeigt wird';
	@override String get ft891Troubleshooting => 'Das Funkgerät empfängt Befehle, antwortet aber nicht. Fast immer liegt es an einem dieser Punkte:\n\n- **CAT RTS am Funkgerät aus oder „RTS hoch halten“ an.** Ist **CAT RTS** eingeschaltet (FT-891-Menü **05-08**), bleibt das Funkgerät stumm, solange RTS auf Low liegt – es antwortet vielleicht einmal beim Öffnen des Ports, danach nicht mehr. Wenn du den eigenen USB-Port des Funkgeräts wählst, wird **RTS hoch halten** unter Erweiterte Einstellungen eingeschaltet. Bei einem Digirig, einem SignaLink oder den meisten Eigenbau-Kabeln ist RTS die PTT, und RTS hoch zu halten tastet deinen Sender: Schalte stattdessen CAT RTS am Funkgerät aus.\n- **Die Geschwindigkeit muss stimmen:** Sie muss der CAT RATE des Funkgeräts entsprechen (Menü **05-06**). Passt sie nicht, sendet das Funkgerät Datenmüll oder gar nichts zurück, aber nie eine Fehlermeldung.\n- **Möglicherweise belegt eine andere App den Port**: WSJT-X, fldigi und rigctld halten ihn alle offen.';
	@override String get yaesuBinaryTroubleshootingTitle => 'Wenn das Funkgerät verbunden ist, aber keine Frequenz angezeigt wird';
	@override String get yaesuBinaryTroubleshooting => 'Dieses Funkgerät spricht Yaesus älteres Fünf-Byte-CAT und antwortet überhaupt nicht, wenn etwas nicht stimmt. Fast immer liegt es an einem dieser Punkte:\n\n- **Das Kabel muss die Pegel wandeln.** Die CAT-Buchse auf der Rückseite ist weder RS-232 noch USB; sie braucht ein CT-62 oder einen gleichwertigen Adapter. Ein einfaches Audio- oder Datenkabel funktioniert für CAT nicht.\n- **Die Geschwindigkeit muss stimmen:** Sie muss dem Menü CAT RATE des Funkgeräts entsprechen (**#14** beim FT-817, **#19** beim FT-857 oder FT-897). Passt sie nicht, sendet das Funkgerät nichts zurück, auch nie eine Fehlermeldung.\n- **Lass nie zu, dass irgendetwas RTS oder DTR an diesem Port auf High setzt.** Bei den meisten Kabeln für diese Funkgeräte sind diese Leitungen PTT und Tastung. Die Ausnahme ist eine ältere Schnittstelle, die über DTR gespeist wird: Schalte für diese **DTR hoch halten** unter Erweiterte Einstellungen ein.\n- **Möglicherweise belegt eine andere App den Port**: WSJT-X, fldigi und rigctld halten ihn alle offen.\n\nDieser Treiber wurde nach Yaesus veröffentlichter CAT-Tabelle geschrieben und noch an keinem dieser Funkgeräte ausprobiert. Wenn er nur teilweise funktioniert, ist das eine Meldung wert.';
	@override String get tenTecTroubleshootingTitle => 'Wenn das Funkgerät verbunden ist, aber keine Frequenz angezeigt wird';
	@override String get tenTecEagleTroubleshooting => '- **Der USB-B-Port auf der Rückseite ist die CAT-Verbindung.** Das Funkgerät erscheint als serieller USB-Port; unter Windows braucht es Ten-Tecs USB-to-UART-Treiber, der im Geräte-Manager als „USB to UART (COMx)“ erscheint.\n- **Möglicherweise belegt eine andere App den Port**: WSJT-X, fldigi und rigctld halten ihn alle offen, ebenso Ten-Tecs Firmware-Updater.\n- **Wird die Filterbreite aus der App eingestellt, ist sie dem BW-Knopf entzogen**, bis das Funkgerät aus- und wieder eingeschaltet wird. So funktioniert das Funkgerät nun einmal.\n\nDieser Treiber wurde nach Ten-Tecs Programmer\'s Reference Guide geschrieben. Wenn er nur teilweise funktioniert, ist das eine Meldung wert, zusammen mit der Firmware-Version aus dem Menü des Funkgeräts.';
	@override String get tenTecOrionTroubleshooting => '- **Verwende ein 1:1 durchverbundenes serielles DB-9-Kabel** zur Buchse SERIAL DATA, kein Nullmodemkabel.\n- **Dieser Eintrag hält RTS hoch**, weil der Orion RTS und CTS als Handshake nutzt. Bei einer Schnittstelle, die die PTT über RTS tastet, etwa einem Digirig, schalte „RTS hoch halten“ unter Erweiterte Einstellungen aus, sonst geht das Funkgerät auf Sendung, sobald sich die App verbindet.\n- **CW aus der App braucht den eingeschalteten internen Keyer des Funkgeräts.** Ist er aus, ignoriert das Funkgerät, was die App sendet.\n- **Möglicherweise belegt eine andere App den Port**: WSJT-X, fldigi und rigctld halten ihn alle offen.\n\nDieser Treiber wurde nach Ten-Tecs Programmer\'s Reference Guide geschrieben und noch an keinem Orion ausprobiert. Wenn er nur teilweise funktioniert, ist das eine Meldung wert, zusammen mit der Firmware-Version aus dem Menü des Funkgeräts.';
	@override String get tenTecNoCw => 'Die Firmware dieses Funkgeräts nimmt kein CW von der App an. Ten-Tec hat das mit der Orion-Firmware 1.366 eingeführt.';
	@override String get tenTecKeyerOff => 'Der interne Keyer des Funkgeräts ist aus, daher ignoriert es CW, das die App sendet. Schalte den Keyer im Menü des Funkgeräts ein.';
	@override String get guohetecTroubleshootingTitle => 'Wenn das Funkgerät verbunden ist, aber keine Frequenz angezeigt wird';
	@override String get guohetecTroubleshooting => 'Der Q900 hat zwei CAT-Protokolle, und dieser Eintrag nutzt sein eigenes statt der FT-817-Nachahmung. Wähle hier **Guohetec Q900**, keinen FT-817 – die Nachahmung unterstützt weniger Befehle, und das Funkgerät sagt nicht, welches Protokoll es gerade verwendet.\n\n- **Das USB-C-Kabel ist die CAT-Verbindung** und bindet auch die Soundkarte an. Die Geschwindigkeit spielt dabei keine Rolle; der Port ignoriert, was eingestellt ist.\n- **Lass nie zu, dass irgendetwas RTS oder DTR an diesem Port auf High setzt.** Bei einem seriellen Kabel sind diese Leitungen PTT und Tastung.\n- **Möglicherweise belegt eine andere App den Port**: WSJT-X, fldigi und rigctld halten ihn alle offen.\n- **Ein Funkgerät der zweiten Generation verhält sich anders** als eines der ersten. Halte Menu gedrückt, dann About: HW 2.0 ist die zweite Generation.\n\nDieser Treiber wurde nach dem veröffentlichten Protokoll des Herstellers geschrieben und noch an keinem dieser Funkgeräte ausprobiert. Wenn er nur teilweise funktioniert, ist das eine Meldung wert.';
	@override String get thetisTroubleshootingTitle => 'Wenn das Funkgerät keine Verbindung bekommt oder verbunden ist, aber nicht folgt';
	@override String get thetisTroubleshooting => 'Die Verbindung geht zu **Thetis**, dem Programm, das das Funkgerät betreibt, nicht zum Funkgerät selbst: Ein ANAN hat kein eigenes CAT.\n\n- **Der CAT-Server von Thetis muss laufen.** Setze in Thetis unter Setup → Serial/Network/Midi CAT → Network den Haken bei **Server Running**. Das ist nicht der TCI-Server, der etwas anderes ist.\n- Der **Port** ist 13013, sofern du ihn dort nicht geändert hast.\n- **Von einem anderen Computer aus** muss der Server von Thetis auf seiner Netzwerkadresse statt auf 127.0.0.1 lauschen, und seine Firewall muss den Port durchlassen.\n- **Nennleistung** ist, was bei voller Ansteuerung herauskommt: 100 W bei den meisten ANANs, 200 W beim 8000DLE, 10 W beim 10E. Die App stellt die Leistung als Anteil davon ein.\n- **CW-Nachrichten gehen über den CWX-Keyer von Thetis hinaus.** Falls eine nicht gesendet wird, öffne das CWX-Fenster in Thetis und versuche es erneut.\n\nDieser Eintrag wurde nach der veröffentlichten CAT-Referenz von Thetis geschrieben und noch an keinem Funkgerät ausprobiert. Wenn er nur teilweise funktioniert, ist das eine Meldung wert.';
	@override String get tciTroubleshootingTitle => 'Wenn das Funkgerät keine Verbindung bekommt oder verbunden ist, aber nicht folgt';
	@override String get thetisTciTroubleshooting => 'Die Verbindung geht über **TCI** zu **Thetis**, dem Programm, das das Funkgerät betreibt, nicht zum Funkgerät selbst: Ein ANAN hat kein eigenes CAT. Der **TCI-Server** von Thetis muss laufen; er wird im Setup von Thetis eingerichtet, getrennt vom TCP/IP-CAT-Server. Das Bandscope braucht Thetis 2.10.3.13 oder neuer.';
	@override String get expertSdrTciTroubleshooting => 'Die Verbindung geht über **TCI** zu **ExpertSDR3**, dem Programm, das das Funkgerät betreibt. Der **TCI-Server** von ExpertSDR3 muss in dessen Einstellungen eingeschaltet sein.';
	@override String get tciTroubleshooting => '- Der **Port** ist 50001, sofern du ihn dort nicht geändert hast. ExpertSDR2 verwendete 40001.\n- **Von einem anderen Computer aus** muss der Server auf seiner Netzwerkadresse statt auf 127.0.0.1 lauschen, und seine Firewall muss den Port durchlassen.\n- **Nennleistung** ist, was bei voller Ansteuerung herauskommt. Die App stellt die Leistung als Anteil davon ein.\n\nDieser Eintrag wurde nach der TCI-Spezifikation geschrieben und noch an keinem Funkgerät ausprobiert. Wenn er nur teilweise funktioniert, ist das eine Meldung wert.';
	@override String get yaesuTroubleshootingTitle => 'Wenn das Funkgerät verbunden ist, aber keine Frequenz angezeigt wird';
	@override String get yaesuTroubleshooting => 'Das Funkgerät empfängt Befehle, antwortet aber nicht. Fast immer liegt es an einem dieser Punkte:\n\n- **CAT RTS muss am Funkgerät auf OFF stehen.** Ist es eingeschaltet, wartet das Funkgerät auf eine Handshake-Leitung, die die App auf Low hält. Bei einem Digirig, SignaLink oder den meisten Selbstbaukabeln ist dieselbe Leitung die PTT, sie auf High zu legen würde also deinen Sender tasten. Am eigenen USB-Port des Funkgeräts ist **RTS hoch halten** unter Erweiterte Einstellungen die Alternative. Wo diese Einstellung zu finden ist, hängt vom Modell ab (Menü **05-08** beim FT-891).\n- **Die Geschwindigkeit muss übereinstimmen** mit dem Menü CAT RATE des Funkgeräts. Bei einer Abweichung sendet das Funkgerät Datenmüll oder gar nichts zurück, aber nie einen Fehler.\n- **Eine andere App belegt vielleicht den Port**: WSJT-X, fldigi und rigctld halten ihn alle offen.\n- **Die Modi folgen der Tabelle des FT-891.** Die meisten Yaesu-Funkgeräte stimmen damit überein, aber bei einem Funkgerät, das seine Modi anders nummeriert, wird für diese der falsche Modus angezeigt und gesetzt. Die Frequenz ist davon nicht betroffen.';
	@override String get ftdx3000Troubleshooting => '**Menü 037 CAT SELECT muss auf USB stehen**, damit CAT über den USB-Port des Funkgeräts läuft; steht es auf RS232C, liegt CAT an der Buchse auf der Rückseite.\n\nDieser Eintrag wurde anhand veröffentlichter CAT-Dokumentation geschrieben und nicht an einem FTDX3000 getestet. Wenn er nur halb funktioniert, ist das eine Meldung wert.';
	@override String get yaesuRs232Troubleshooting => 'Das Funkgerät empfängt Befehle, antwortet aber nicht. Fast immer liegt es an einem dieser Punkte:\n\n- **Die CAT-Buchse ist RS-232.** Sie braucht einen USB-Seriell-Adapter und ein 1:1 durchverbundenes DB-9-Kabel – ein Nullmodemkabel vertauscht die Leitungen, und beim Funkgerät kommt nie etwas an.\n- **CAT RTS muss am Funkgerät auf OFF stehen.** Ist es eingeschaltet, wartet das Funkgerät auf eine Handshake-Leitung, die die App auf Low hält, sofern nicht **RTS hoch halten** unter Erweiterte Einstellungen eingeschaltet ist.\n- **Die Geschwindigkeit muss übereinstimmen** mit dem Menü CAT RATE des Funkgeräts. Bei einer Abweichung sendet das Funkgerät Datenmüll oder gar nichts zurück, aber nie einen Fehler.\n- **Eine andere App belegt vielleicht den Port**: WSJT-X, fldigi und rigctld halten ihn alle offen.\n\nDieser Eintrag wurde anhand veröffentlichter CAT-Dokumentation geschrieben und nicht an einem dieser Funkgeräte getestet. Wenn er nur halb funktioniert, ist das eine Meldung wert.';
	@override String get yaesuUsbTroubleshooting => 'Das Funkgerät empfängt Befehle, antwortet aber nicht. Fast immer liegt es an einem dieser Punkte:\n\n- **Verwende den ersten der beiden USB-Ports des Funkgeräts.** CAT liegt normalerweise auf dem ersten (unter Windows der COM-Port **Enhanced**); der zweite (**Standard**) ist für PTT und Tastung. Die Port-Auswahl zeigt auf den ersten, wo immer sie die beiden unterscheiden kann.\n- **CAT RTS am Funkgerät aus oder „RTS hoch halten“ ein.** Ist das Menü **CAT RTS** des Funkgeräts eingeschaltet, bleibt es stumm, solange RTS auf Low liegt – es antwortet vielleicht einmal beim Öffnen des Ports, danach nicht mehr. Wenn du den eigenen USB-Port des Funkgeräts wählst, wird **RTS hoch halten** unter Erweiterte Einstellungen eingeschaltet. Bei einem Digirig, SignaLink oder den meisten Selbstbaukabeln ist RTS die PTT, und es auf High zu halten tastet deinen Sender: Schalte stattdessen CAT RTS am Funkgerät aus.\n- **Die Geschwindigkeit muss übereinstimmen** mit dem Menü CAT RATE des Funkgeräts. Bei einer Abweichung sendet das Funkgerät Datenmüll oder gar nichts zurück, aber nie einen Fehler.\n- **Eine andere App belegt vielleicht den Port**: WSJT-X, fldigi und rigctld halten ihn alle offen.';
	@override String get k4SerialNotes => 'Schließe die hintere USB-B-Buchse (PC) des K4 an. Für CAT funktioniert sowohl USB-PC1 als auch USB-PC2; wähle einen freien Port und verwende die Geschwindigkeit, die am Funkgerät unter Serial USB-PCn: Baud Rate eingestellt ist. Diese App trägt 38400 vorab ein; ändere den Wert bei Bedarf. Eine andere Anwendung muss den anderen Port oder Ethernet verwenden.\n\nDiese Verbindung steuert das Funkgerät und seine Keyer; sie überträgt kein Audio an diese App.';
	@override String get k4TcpNotes => 'Verbinde die Ethernet-Buchse des K4 mit deinem lokalen Netzwerk. Gib seinen Hostnamen oder seine IP-Adresse und den CAT-Port 9200 ein. Diese App nutzt denselben Host auf dem festen Port 9201, wenn ein Panadapter oder Wasserfall sichtbar ist; eine Änderung des CAT-Ports ändert den Spektrum-Port nicht.\n\nDas Spektrum zeigt den Hauptempfänger. Zoom, Referenzanpassung und Geschwindigkeit wirken sich nur auf die Anzeige dieser App aus. Audio-Streaming wird nicht unterstützt.';
	@override String get k4PowerTimeout => 'Die Leistung des K4 wurde nicht geändert, weil das Funkgerät seinen Leistungsbereich nicht bestätigt hat. Versuche es erneut.';
	@override String get k4RemoteNotes => 'Aktiviere den Fernzugriff an deinem K4 und gib sein Netzwerkpasswort ein. Main und Sub teilen sich eine verschlüsselte Verbindung für Funkgerät-Steuerung und Spektrum. Der Standardport ist 9204; gib deinen weitergeleiteten Port ein, wenn du dich aus der Ferne verbindest.\n\nAudiowiedergabe und Mikrofon-Streaming werden nicht unterstützt.';
	@override String get k4ReceiverMain => 'Main';
	@override String get k4ReceiverSub => 'Sub';
	@override String get k4SubReceiverOff => 'Der Sub-Empfänger des K4 ist aus';
	@override String get k4RemotePasswordRequired => 'Gib das Netzwerkpasswort des K4 ein, um eine sichere Verbindung herzustellen.';
	@override String get k4RemoteHandshakeFailed => 'Der K4 konnte keine sichere Verbindung aufbauen. Prüfe sein Netzwerkpasswort und die Einstellungen für den Fernzugriff.';
	@override String get k4RemoteUnreachable => 'Die sichere Verbindung des K4 konnte nicht erreicht werden. Prüfe Adresse, Port und die Einstellungen für den Fernzugriff.';
	@override String get k4PowerRange => 'Die Leistung des K4 muss 0,1–110 W betragen oder 0,0001–0,01 W, wenn der Milliwatt-Ausgang für Transverter aktiv ist.';
	@override String get k3CwVoxOff => 'VOX ist für CW aus, daher gibt das Funkgerät nur den Mithörton aus. Tippe am Funkgerät auf VOX, um auf Sendung zu gehen.';
	@override String get elecraftTroubleshootingTitle => 'Wenn das Funkgerät verbunden ist, aber keine Frequenz angezeigt wird';
	@override String get elecraftTroubleshooting => 'Elecraft-Funkgeräte sprechen Kenwood-CAT, und sowohl ein KX2 als auch ein KX3 wurden so betrieben – VFO in beide Richtungen, Moduswechsel und CW-Zero-Beat funktionieren alle.\n\nWenn das Funkgerät nicht antwortet, liegt es fast immer an einem dieser Punkte:\n\n- **Die Geschwindigkeit muss übereinstimmen** mit der Rate, die im Menü des Funkgeräts unter **RS232** eingestellt ist. Ab Werk sind es 38400. Bei einer Abweichung sendet das Funkgerät Datenmüll oder gar nichts zurück, aber nie einen Fehler.\n- **Eine andere App belegt vielleicht den Port**: WSJT-X, fldigi und rigctld halten ihn alle offen.\n\n**Wenn die Frequenz stimmt, aber der Modus falsch ist**, sag uns Bescheid. Die Einträge für KX2 und KX3 lesen den Modus an einer Stelle der Statusantwort des Funkgeräts, die wir anhand der Geräte festgelegt haben, die wir gesehen haben, und von einer Firmware, die ihn woanders ablegt, erfahren wir nur durch eine Meldung.\n\nZum K3 gibt es bisher weder gute noch schlechte Meldungen, sag uns also bitte, was passiert, wenn du einen betreibst. Der K4 hat einen eigenen Eintrag.';
	@override String get lab599TroubleshootingTitle => 'Wenn das Funkgerät verbunden ist, aber keine Frequenz angezeigt wird';
	@override String get lab599Troubleshooting => 'Die TX-500-Reihe spricht Kenwood-CAT. Frequenz und Modus wurden über einen LiNK500MP erprobt; Leistung und Messwerte sind nach der CAT-Referenz von Lab599 geschrieben, melde also bitte in jedem Fall, was passiert.\n\n- **Die Geschwindigkeit muss übereinstimmen** mit der CAT-Einstellung des Funkgeräts, 9600, sofern du sie nicht geändert hast. Bei einer Abweichung sendet das Funkgerät Datenmüll oder gar nichts zurück, aber nie einen Fehler.\n- **Wähle das CAT-Protokoll am Funkgerät.** TS-2000 deckt Frequenz, Modus und Leistung ab. Mit LAB599 kann die App das Funkgerät außerdem auf DIG schalten, erkennen, wenn es in DIG sendet, und seine Versorgungsspannung auslesen.\n- **Über einen LiNK500MP** hältst du den VFO-Knopf etwa drei Sekunden gedrückt, um die CAT-Steuerung an die Schnittstelle zu übergeben.\n- **Stelle den Modus des LiNK500MP passend zur Verbindung ein**: Modus 3 für Bluetooth, Modus 4 für Bluetooth LE. In jedem anderen Modus findet ihn eine Bluetooth-LE-Suche nicht.\n- **Über Bluetooth** koppelt sich der LiNK500MP als zwei serielle Ports, und nur einer davon überträgt CAT. Bleibt das Funkgerät stumm, wähle den anderen.';
	@override String get lab599TroubleshootingIos => 'Die TX-500-Reihe spricht Kenwood-CAT. Frequenz und Modus wurden über einen LiNK500MP erprobt; Leistung und Messwerte sind nach der CAT-Referenz von Lab599 geschrieben, melde also bitte in jedem Fall, was passiert.\n\n- **Stelle den LiNK500MP auf Modus 4**, seinen Bluetooth-LE-Modus, bevor du nach ihm suchst. In jedem anderen Modus kann ein iPhone oder iPad ihn nicht finden.\n- **Übergib die CAT-Steuerung an den LiNK500MP**: Halte den VFO-Knopf des Funkgeräts etwa drei Sekunden gedrückt.\n- **Wähle das CAT-Protokoll am Funkgerät.** TS-2000 deckt Frequenz, Modus und Leistung ab. Mit LAB599 kann die App das Funkgerät außerdem auf DIG schalten, erkennen, wenn es in DIG sendet, und seine Versorgungsspannung auslesen.';
	@override String get rgoTroubleshootingTitle => 'Wenn das Funkgerät verbunden ist, aber keine Frequenz angezeigt wird';
	@override String get rgoTroubleshooting => 'Der RGO ONE spricht Kenwood-CAT über seinen USB-Port, ab Firmware 1.11 (Menü 37 zeigt deine an). Frequenz, Modus, Senden, Leistung, S-Meter und CW-Tastung wurden alle am Funkgerät erprobt.\n\n- **Verwende den USB-Port.** Er erscheint als serieller Port und antwortet bei jeder Geschwindigkeit: Menü 22 legt nur die Geschwindigkeit des hinteren TTL-CAT-Ports fest.\n- **Lass „RTS hoch halten“ und „DTR hoch halten“ aus** (unter Erweiterte Einstellungen). Sind die Menüs 32 und 33 eingeschaltet, tastet das Funkgerät CW über DTR und sendet über RTS.\n- **Eine andere App belegt vielleicht den Port**: WSJT-X, fldigi und rigctld halten ihn alle offen.';
	@override String get kenwoodTroubleshootingTitle => 'Wenn das Funkgerät verbunden ist, aber keine Frequenz angezeigt wird';
	@override String get kenwoodTroubleshooting => 'Dieser Treiber ist mit Kenwoods TS-590SG und TS-480, dem QMX und dem QCX-mini von QRP Labs sowie Elecrafts KX2 und KX3 erprobt. Der Rest der Reihe ist anhand veröffentlichter CAT-Referenzen geschrieben, melde also bitte in jedem Fall, was passiert.\n\nWenn das Funkgerät nicht antwortet, liegt es fast immer an einem dieser Punkte:\n\n- **Die Geschwindigkeit muss übereinstimmen** mit dem CAT-Menü des Funkgeräts. Bei einer Abweichung sendet das Funkgerät Datenmüll oder gar nichts zurück, aber nie einen Fehler.\n- **Eine andere App belegt vielleicht den Port**: WSJT-X, fldigi und rigctld halten ihn alle offen.\n- **Manche Funkgeräte brauchen aktiviertes CAT** im Menü, bevor sie überhaupt antworten.\n- **Kenwood-Funkgeräte warten auf RTS**: Ihr CAT-Port nutzt es als Handshake, daher muss „RTS hoch halten“ (unter Erweiterte Einstellungen) eingeschaltet sein. Bei einer Verbindung, die eingerichtet wurde, bevor das der Standard war, kann es ausgeschaltet sein. Bei einem Digirig oder einem anderen Kabel, das die PTT über RTS tastet, schalte es aus, sonst sendet das Funkgerät.\n\n**Mehrere SDR-Frontends sprechen dasselbe Protokoll**, daher lohnt es sich, diesen Eintrag auch für sie auszuprobieren; Elecraft-Funkgeräte sind separat unter Elecraft aufgeführt. Wenn die Frequenz stimmt, aber der Modus falsch ist oder fehlt, ist das der eine Teil, der sich innerhalb der Reihe unterscheidet – die App ermittelt ihn aus dem Funkgerät und fragt ersatzweise direkt nach, der Modus kann also einfach etwas nachhinken.';
	@override String get statusConnected => 'Verbunden';
	@override String get statusLost => 'Getrennt';
	@override String get notConfigured => 'Nicht konfiguriert';
	@override String get currentConfiguration => 'Aktuelle Konfiguration';
	@override String so2rRadioName({required Object radio, required Object name}) => '${radio}: ${name}';
	@override String get so2rQueueMessages => 'Nachrichten einreihen statt unterbrechen';
	@override String get so2rQueueMessagesDescription => 'Bei zwei Funkgeräten wartet eine Nachricht für das eine, solange das andere sendet, statt es zu unterbrechen.';
	@override String get so2rSwitch => 'SO2R-Umschalter';
	@override String so2rSwitchBuiltIn({required Object radio}) => 'In ${radio} eingebaut';
	@override String get so2rSwitchComputer => 'Dieser Computer';
	@override String get so2rSwitchSettings => 'Einstellungen für SO2R-Umschalter';
	@override String get so2rStereo => 'Stereo: Funkgerät A links, Funkgerät B rechts';
	@override String get so2rListenWhileTransmitting => 'Beim Senden das andere Funkgerät hören';
	@override String get noRadioBSelected => 'Kein Funkgerät B ausgewählt';
	@override String get radioMode => 'Modus des Funkgeräts';
	@override String get keyerNotSupported => 'Vom aktuellen Funkgerät nicht unterstützt';
	@override String get catControlPreferences => 'Einstellungen für CAT-Steuerung';
	@override String get chooseTransceiver => 'Transceiver wählen';
	@override String get configurationSection => 'Weitere Details';
	@override String get noTransceiverSelected => 'Kein Transceiver ausgewählt';
	@override String makeMainVfo({required Object name}) => '${name} für den Haupt-VFO verwenden';
	@override String sectionTransceivers({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		zero: 'Keine Transceiver',
		one: '${count} Transceiver',
		other: '${count} Transceiver',
	);
	@override String sectionAntennas({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} Antenne',
		other: '${count} Antennen',
	);
	@override String sectionOtherEquipment({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} weiteres Gerät',
		other: '${count} weitere Geräte',
	);
	@override String get equipmentInventory => 'Inventar der Stationsgeräte';
	@override String get equipmentInUse => 'Funkgerät-Steuerungen';
	@override String get noTransceiver => 'Keiner';
	@override String get peerRadioNotAvailable => 'Nicht verfügbar';
	@override String peerRadioOnDevice({required Object device}) => 'An ${device}';
	@override String peerRadioElsewhereTitle({required Object radio}) => '${radio} ist an einem anderen Gerät';
	@override String peerRadioElsewhereMessage({required Object device}) => 'Dieses Funkgerät ist mit ${device} verbunden. Seine Verbindung und Einstellungen werden dort konfiguriert.';
	@override String get antennaInUse => 'Verwendete Antenne';
	@override String get loggedKey => 'Verwendete Morsetaste';
	@override String get chooseLocationSource => 'Standortquelle wählen';
	@override String locationFromThis({required Object name}) => 'Standort von ${name} übernehmen';
	@override late final _Translations$settings$station$systemLocation$de systemLocation = _Translations$settings$station$systemLocation$de._(_root);
	@override String get scopeInUse => 'Spektrum von';
	@override String get scopeRadiosOwn => 'Das eigene Scope des Funkgeräts';
	@override String get split => 'Split';
	@override String get splitSwap => 'A/B tauschen';
	@override String get splitCopy => 'A nach B kopieren';
	@override String get splitMode => 'Modus';
	@override String get splitNormal => 'Normal';
	@override String get splitNormalDetail => 'Normal (RX auf A, TX und Abstimmung auf B)';
	@override String get splitRunning => 'Running';
	@override String get splitRunningDetail => 'Running (RX und Abstimmung auf A, TX auf B)';
	@override String get secondReceiver => 'Zweiter Empfänger';
	@override String get secondReceiverFollows => 'Zweiter Empfänger folgt';
	@override String get secondReceiverFollowsNothing => 'Nichts, wird separat abgestimmt';
	@override String get secondReceiverFollowsReceive => 'Der Empfangsfrequenz';
	@override String get secondReceiverFollowsTransmit => 'Der Sendefrequenz';
	@override String get keyInUse => 'CW-Tastung';
	@override String get phoneKeying => 'Phone-Tastung';
	@override String get phoneKeyingNone => 'Keine';
	@override String phoneKeyingRadio({required Object radio}) => 'Speicher in ${radio}';
	@override String get phoneKeyingComputer => 'Audio auf diesem Computer';
	@override String get phoneKeyingComputerWords => 'Audio und Wörter auf diesem Computer';
	@override String get phoneKeyingOff => 'Phone-Tastung ist aus';
	@override String get computerVoiceSettings => 'Computer-Audio';
	@override String get cwKeyingOptions => 'Optionen für CW-Tastung';
	@override String get noneSelected => 'Keine';
	@override String get moreSettings => 'Weitere Einstellungen';
	@override String get icomCivTroubleshootingTitle => 'Wenn für dasselbe Funkgerät zwei serielle Ports erscheinen';
	@override String get icomCivTroubleshooting => 'Mehrere Icom-Funkgeräte, darunter der IC-705, stellen **zwei** serielle USB-Ports gleichzeitig bereit (Icom nennt sie Port A und Port B), beide standardmäßig auf CI-V eingestellt. Weder diese App noch dein Betriebssystem kann sie darüber hinaus unterscheiden: Dieselbe USB-Vendor-/Product-ID erscheint einfach zweimal, hier manchmal mit dem Zusatz `#2` gekennzeichnet. **Port A ist meist der richtige** – normalerweise der erste, den dein Betriebssystem oder Browser auflistet, und wo diese App die beiden Ports unterscheiden kann, kennzeichnet sie ihn als empfohlen. Wenn Befehle rausgehen und das Funkgerät nie antwortet, probiere als Nächstes den anderen Port.';
	@override String get civAddressTroubleshootingTitle => 'Wenn das Funkgerät nie antwortet';
	@override String get civAddressTroubleshooting => '- **Die CI-V-Adresse muss übereinstimmen** mit dem Menü des Funkgeräts. Dieser Eintrag ist mit der Adresse vorbelegt, mit der das Modell ausgeliefert wird, aber gerade bei einem Funkgerät an einem gemeinsamen CI-V-Bus wird sie geändert. Ein an die falsche Adresse gesendeter Frame wird stillschweigend ignoriert, was genau wie ein totes Kabel aussieht.\n- **Die Geschwindigkeit muss übereinstimmen** mit CI-V BAUD RATE des Funkgeräts (bei USB: CI-V USB Baud Rate). Stelle am Funkgerät denselben Wert ein, der hier angezeigt wird, **nicht Auto**. Mit Auto verbinden sich manche Funkgeräte, darunter der IC-7300, und antworten nach etwa einer Minute nicht mehr.\n- **Eine andere App belegt vielleicht den Port**: WSJT-X, fldigi und rigctld halten ihn alle offen.';
	@override String civAddressFixedSpeedTroubleshooting({required Object speed}) => '- **Die CI-V-Adresse muss übereinstimmen** mit dem Menü des Funkgeräts. Dieser Eintrag ist mit der Adresse vorbelegt, mit der das Modell ausgeliefert wird, aber gerade bei einem Funkgerät an einem gemeinsamen CI-V-Bus wird sie geändert. Ein an die falsche Adresse gesendeter Frame wird stillschweigend ignoriert, was genau wie ein totes Kabel aussieht.\n${speed}\n- **Eine andere App belegt vielleicht den Port**: WSJT-X, fldigi und rigctld halten ihn alle offen.';
	@override String get icomUsbSpeedFollows => '- **Hier ist keine Geschwindigkeit einzustellen.** Über USB arbeitet dieses Funkgerät mit der Geschwindigkeit, die der Computer verwendet, und dieser Eintrag verwendet immer 115200, die Geschwindigkeit, die das Scope braucht.';
	@override String get ic7610UsbSpeed => '- **Stelle CI-V USB Baud Rate auf 115200**, die Geschwindigkeit, die dieser Eintrag immer verwendet, weil das Scope sie braucht – **nicht Auto**. Ein Funkgerät, das auf eine andere Geschwindigkeit eingestellt ist, bleibt stumm.';
	@override String get civTransceiveTitle => 'Wenn die App dem Funkgerät nur langsam folgt';
	@override String get civTransceive => 'Wenn die App mehrere Sekunden braucht, um eine am Funkgerät vorgenommene Frequenz- oder Modusänderung anzuzeigen, schalte am Funkgerät die Einstellung **CI-V Transceive** ein (bei den meisten aktuellen Modellen unter SET > Connectors > CI-V). Ist sie eingeschaltet, meldet das Funkgerät jede Änderung in dem Moment, in dem sie passiert. Ist sie ausgeschaltet, sieht die App eine Änderung erst bei ihrer nächsten Abfrage, alle paar Sekunden.';
	@override String get ic7300Mk2Note => '\n- Der **IC-7300 MK2** wird mit der Adresse `B6` ausgeliefert, nicht mit der hier vorbelegten `94` – wähle stattdessen den Eintrag IC-7300 MK2.';
	@override String get ic705PortNote => '\n- Der **IC-705** stellt zwei serielle USB-Ports bereit, die beide nach dem Funkgerät benannt sind. CI-V liegt auf dem **ersten** davon, auf den die Port-Auswahl zeigt, wo immer sie die beiden unterscheiden kann.';
	@override String get ic7760PortNote => '\n- Der **IC-7760** spricht CI-V auf **Port A** der beiden seriellen USB-Ports, die er bereitstellt.';
	@override String get x6100PortNote => '\n- Der **X6100** spricht CI-V auf seinem **DEV**-Port – dem zweiten der beiden seriellen Ports, die er bereitstellt, und dem, auf den die Port-Auswahl zeigt.';
	@override String get rigctldTroubleshootingTitle => 'Wenn die App sich nicht verbinden kann';
	@override String get rigctldTroubleshooting => 'Diese Verbindung geht zu einem **rigctld-Daemon, den du selbst ausführst**, nicht direkt zum Funkgerät – das Backend von Hamlib spricht mit dem Funkgerät und unterstützt Hunderte von Modellen.\n\n- **Der Daemon muss bereits laufen**, z.B. `rigctld -m 1035 -r /dev/ttyUSB0`. Die Modellnummer deines Funkgeräts findest du mit `rigctl -l`.\n- **Für den Zugriff von einem anderen Rechner** startest du ihn mit `-T 0.0.0.0`: Standardmäßig nimmt rigctld nur Verbindungen von dem Rechner an, auf dem er läuft.\n- **Der Port** ist 4532, sofern du den Daemon nicht mit `-t` gestartet hast.\n- Fehlt nach dem Verbinden die Frequenz, kann meist der Daemon selbst das Funkgerät nicht erreichen. Teste das mit `rigctl -m 2 f` auf dem Rechner des Daemons.';
	@override String get flrigTroubleshootingTitle => 'Wenn die App sich nicht verbinden kann';
	@override String get flrigTroubleshooting => 'Die Verbindung geht zu einem **flrig-Programm, das du selbst betreibst**, nicht direkt zum Funkgerät – flrig spricht mit dem Funkgerät und unterstützt die meisten Hersteller und Modelle.\n\n- **flrig muss bereits laufen**, mit konfiguriertem und verbundenem Transceiver.\n- **Port** ist 12345, sofern du ihn nicht in der flrig-Konfiguration geändert hast (Config → Setup → Server).\n- **Von einem anderen Rechner aus**: Stelle sicher, dass der flrig-Server erreichbar ist. Er lauscht auf allen Schnittstellen, aber deine Firewall sieht das vielleicht anders.\n- Fehlt nach dem Verbinden die Frequenz, erreicht meist flrig selbst das Funkgerät nicht. Prüfe, ob die Anzeige von flrig dem Abstimmknopf folgt.';
	@override String get hrdTroubleshootingTitle => 'Wenn die App sich nicht verbinden kann';
	@override String get hrdTroubleshooting => 'Die Verbindung geht zu **Rig Control von Ham Radio Deluxe auf deinem Computer**, nicht direkt zum Funkgerät – HRD spricht mit dem Funkgerät.\n\n- **Rig Control muss bereits laufen** und mit dem Funkgerät verbunden sein.\n- **Sein IP-Server muss aktiviert sein.** Nur darüber spricht Rig Control mit anderen Programmen.\n- **Port** ist 7809, sofern du ihn nicht in den Einstellungen des IP-Servers geändert hast.\n- **Von einem anderen Rechner aus**: Stelle sicher, dass deine Firewall die Verbindung durchlässt.\n\nDieser Eintrag wurde anhand veröffentlichter Beschreibungen des HRD-Protokolls geschrieben und nicht mit HRD getestet. Wenn er nur halb funktioniert, ist das eine Meldung wert.';
	@override String get n3fjpTroubleshootingTitle => 'Wenn die App sich nicht verbinden kann';
	@override String get n3fjpTroubleshooting => 'Die Verbindung geht zu **einem N3FJP-Logprogramm auf deinem Computer**, nicht direkt zum Funkgerät – N3FJP spricht mit dem Funkgerät.\n\n- **Die API des Programms muss eingeschaltet sein**: Settings → Application Program Interface, dort **TCP API Enabled** ankreuzen.\n- **Port** ist 1100, sofern du ihn dort nicht geändert hast.\n- **In N3FJP muss eine Funkgerät-Schnittstelle eingerichtet sein**, damit es dem Funkgerät folgen oder es abstimmen kann. Ohne sie meldet es nur, was in sein Eingabefenster getippt wird.\n- N3FJP meldet nur Band, Modus und Frequenz: keine Leistung, keinen Sendestatus.\n\nDieser Eintrag wurde anhand der veröffentlichten API von N3FJP geschrieben und nicht mit N3FJP getestet. Wenn er nur halb funktioniert, ist das eine Meldung wert.';
	@override String get commanderTroubleshootingTitle => 'Wenn die App sich nicht verbinden kann';
	@override String get commanderTroubleshooting => 'Die Verbindung geht zu **DXLab Commander auf deinem Computer**, nicht direkt zum Funkgerät – Commander spricht mit dem Funkgerät.\n\n- **Commander muss bereits laufen** und mit dem Funkgerät verbunden sein.\n- **Sein Netzwerkdienst muss eingeschaltet sein**: die Schaltfläche **Net Serv** im Radio-Panel des Configuration-Fensters von Commander.\n- **Port** ist 52002, der dritte Port des Blocks, der am **Base Port** von Net Serv beginnt (52000, sofern du ihn nicht geändert hast).\n- **Von einem anderen Rechner aus**: Stelle sicher, dass deine Firewall die Verbindung durchlässt.\n\nDieser Eintrag wurde anhand der veröffentlichten TCP-Nachrichten von Commander geschrieben und nicht mit Commander getestet. Wenn er nur halb funktioniert, ist das eine Meldung wert.';
	@override String get ic705TroubleshootingTitle => 'Wenn das Funkgerät nie antwortet';
	@override String get ic705Troubleshooting => 'Das Funkgerät hat nur eine **einzige** Fernsteuerungssitzung. Wird die Anmeldung ignoriert, ist sie fast immer schon anderweitig belegt.\n\n- **Schließe alle anderen Clients.** Ist wfview oder RS-BA1 mit demselben Funkgerät verbunden, belegt es diese eine Sitzung, und die Anmeldung hier wird so lange einfach ignoriert.\n- **Prüfe die Netzwerkeinstellungen des Funkgeräts.** WLAN muss eingeschaltet sein, das Funkgerät muss im selben Netzwerk sein, und seine Fernsteuerungsfunktion (Network) muss aktiviert sein.\n- **Die Ports müssen passen**: zu Control Port und Serial Port (UDP) des Funkgeräts oder zu den Ports, die dorthin weitergeleitet werden. Bei einem falschen Port kommt keine Antwort, genau wie bei einem ausgeschalteten Funkgerät.\n- **Schalte das WLAN des Funkgeräts aus und wieder ein**, wenn es weiter hängt. Das löst zuverlässig eine Sitzung, die am Funkgerät hängen geblieben ist.\n\nEin **falsches Passwort wird ausdrücklich abgelehnt** und nicht einfach ignoriert. Wenn du hier gelandet bist und keine Meldung „abgelehnt“ bekommen hast, liegt es nicht am Passwort.';
	@override String get icomLanTroubleshooting => 'Das Funkgerät hat nur eine **einzige** Fernsteuerungssitzung. Wird die Anmeldung ignoriert, ist sie fast immer schon anderweitig belegt.\n\n- **Schließe alle anderen Clients.** Ist wfview, RS-BA1 oder Icoms Remote Utility mit demselben Funkgerät verbunden, belegt es diese eine Sitzung, und die Anmeldung hier wird so lange einfach ignoriert.\n- **Prüfe die Netzwerkeinstellungen des Funkgeräts.** Sein LAN-Port muss mit demselben Netzwerk verbunden sein wie dieses Gerät, **Network Control** muss eingeschaltet sein, und Benutzername und Passwort müssen am Funkgerät als Netzwerkbenutzer eingerichtet sein.\n- **Die Ports müssen passen**: zu Control Port und Serial Port (UDP) des Funkgeräts oder zu den Ports, die dorthin weitergeleitet werden. Bei einem falschen Port kommt keine Antwort, genau wie bei einem ausgeschalteten Funkgerät.\n- **Wenn es sich verbindet, aber nie antwortet**, muss die CI-V-Adresse hier mit dem Menü CI-V ADDRESS des Funkgeräts übereinstimmen. Dieser Eintrag ist mit der Werksadresse des Modells vorbelegt.\n- **Schalte das Funkgerät aus und wieder ein**, wenn es weiter hängt.';
	@override String get statusStale => 'Reagiert nicht';
	@override String get statusDisconnected => 'Nicht verbunden';
	@override String get statusConnecting => 'Verbinde…';
	@override String get statusDisconnecting => 'Trenne…';
	@override String get statusError => 'Verbindung fehlgeschlagen';
	@override String get currentRadioSettings => 'Aktuelle Funkgerät-Einstellungen';
	@override String get antennaBands => 'Bänder';
	@override String get antennaType => 'Antennentyp';
	@override String get antennaTypeRequired => 'Wähle einen Antennentyp';
	@override late final _Translations$settings$station$antennaTypes$de antennaTypes = _Translations$settings$station$antennaTypes$de._(_root);
	@override String get keyType => 'Morsetastentyp';
	@override String get keyTypeRequired => 'Wähle einen Morsetastentyp';
	@override late final _Translations$settings$station$keyTypes$de keyTypes = _Translations$settings$station$keyTypes$de._(_root);
	@override String get softwareIntermediaries => 'Zwischengeschaltete Software';
	@override String get otherBrands => 'Andere Marken';
	@override String get otherEquipment => 'Weitere Stationsgeräte (Antennen, Morsetasten usw.)';
	@override String get developmentTools => 'Entwicklerwerkzeuge';
	@override String get newAntenna => 'Neue Antenne';
	@override String get newKey => 'Neue Morsetaste';
	@override String get newKeyer => 'WinKeyer (K1EL oder kompatibel)';
	@override String get newMidiController => 'MIDI-Controller';
	@override String get newGpsReceiver => 'GPS-Empfänger (USB, seriell oder Netzwerk)';
	@override String get newGpsd => 'gpsd (GPS-Daemon)';
	@override late final _Translations$settings$station$midi$de midi = _Translations$settings$station$midi$de._(_root);
	@override String keyViaRadio({required Object radio}) => 'CAT-Keyer in ${radio}';
	@override String keyOnDevice({required Object device}) => 'Morsetaste an ${device}';
	@override String get trackStationInfo => 'Stationsinfo für jedes QSO erfassen';
	@override String get includeStationInfoInAdif => 'In ADIF-Exporte aufnehmen';
	@override String get whatToTrack => 'Was erfassen?';
	@override String get trackFieldRig => 'Transceiver';
	@override String get trackFieldPower => 'Leistung';
	@override String get watts => 'Watt';
	@override String get trackFieldAntenna => 'Antenne';
	@override String get trackFieldKey => 'Morsetaste';
	@override String get placeholderConnectDelay => 'Verbindungsverzögerung (ms)';
	@override String get placeholderConnectDelayDescription => 'Wie lange der simulierte Handshake dauert. Leer oder 0 verbindet sofort.';
	@override String get placeholderDropAfter => 'Trennen nach (Sekunden)';
	@override String get placeholderDropAfterDescription => 'Schließt die Verbindung von selbst, um das Wiederverbinden zu testen. Leer oder 0 trennt nie.';
	@override String get placeholderFailConnect => 'Verbindung immer fehlschlagen lassen';
	@override String get placeholderConnectFailure => 'Dieses Gerät wurde angewiesen, die Verbindung abzulehnen';
	@override String get placeholderFreq => 'Frequenz (kHz)';
	@override String get placeholderFreqDescription => 'Wo dieses Funkgerät startet. Danach meldet es zurück, worauf die App es abstimmt.';
	@override String get placeholderMode => 'Modus';
	@override String get placeholderModeDescription => 'Der Modus, in dem dieses Funkgerät startet, z.B. USB, CW, FT8.';
	@override String get placeholderPower => 'Leistung (Watt)';
	@override String get placeholderPurpose => 'Verwende dieses Funkgerät, um im Log festzuhalten, welches Gerät du benutzt';
	@override String get placeholderReplyDelay => 'Antwortverzögerung (ms)';
	@override String get placeholderReplyDelayDescription => 'Wie lange dieses Funkgerät braucht, um eine Änderung zurückzumelden. Leer oder 0 antwortet sofort.';
	@override String get cwKeyerField => 'CAT-CW-Keyer';
	@override String get cwKeyerFieldDescription => 'Ob dieses Funkgerät CW aus Text über CAT tastet. Aus bei einem Funkgerät, das die App nicht kennt.';
	@override String get voiceMemories => 'Sprachspeicher';
	@override String get voiceMemoriesDescription => 'Wie viele Sprachspeicher das Funkgerät über CAT abspielt. 0 für keine.';
	@override String get voiceMemoriesInvalid => 'Eine ganze Zahl, 0 oder mehr';
	@override String get provides => 'Bietet';
	@override String get providesScope => 'Bandscope';
	@override String get providesKeyer => 'CW-Keyer';
	@override String get providesVoice => 'Voice-Keyer';
	@override String get providesSwitch => 'Antennenumschalter';
	@override String get providesRotator => 'Rotor';
	@override String get providesAudioMixer => 'Audio-Mixer';
	@override String get providesSo2rController => 'SO2R-Controller';
	@override String get providesAntenna => 'Antenne';
	@override String get providesKey => 'Morsetaste';
	@override String get yaesuMeterCapture => 'Messwerte aufzeichnen';
	@override String get yaesuBinaryMeterCaptureDescription => 'Liest beim Senden das Instrument für die Ausgangsleistung und das High-SWR-Flag des Funkgeräts aus und schreibt die Rohwerte ins Log. Dient zum Erstellen der Skala, die Yaesu nicht veröffentlicht – die Werte werden nicht als Instrumente angezeigt.';
	@override String get kenwoodMeterCaptureDescription => 'Liest beim Empfangen das S-Meter des Funkgeräts und beim Senden seine Instrumente für Leistung, SWR, COMP und ALC aus und schreibt die Rohwerte ins Log. Dient zum Erstellen der Skalen, die Kenwood nicht veröffentlicht.';
	@override String get yaesuMeterCaptureDescription => 'Liest beim Senden die PO-, SWR- und ALC-Instrumente des Funkgeräts aus und schreibt die Rohwerte ins Log. Dient zum Erstellen der Skala, die Yaesu nicht veröffentlicht – die Werte werden nicht als Instrumente angezeigt.';
	@override String get telemetryInterval => 'Intervall für Messwerte (ms)';
	@override String get telemetryIntervalDescription => 'Wie oft die Instrumente des Funkgeräts beim Senden ausgelesen werden. Lass das Feld leer für das schnellste Intervall, das diese Verbindung schafft, bis zu 200 ms.';
	@override String telemetryIntervalInvalid({required Object min, required Object max}) => 'Eine ganze Zahl in Millisekunden, ${min} bis ${max}';
	@override String get pollInterval => 'Abfrageintervall im Leerlauf (ms)';
	@override String pollIntervalDescription({required Object fallback}) => 'Wie oft das Funkgerät nach Frequenz und Modus gefragt wird, solange sich keines davon ändert. Lass das Feld leer für ${fallback} ms.';
	@override String pollIntervalInvalid({required Object min, required Object max}) => 'Eine ganze Zahl in Millisekunden, ${min} bis ${max}';
	@override String get ratedPower => 'Nennleistung (W)';
	@override String get ratedPowerDescription => 'Was dieses Funkgerät bei voller Ansteuerung abgibt. Sein SDR-Programm stellt die Leistung als Anteil davon ein. Lass das Feld leer für 100 W.';
	@override String ratedPowerInvalid({required Object max}) => 'Eine ganze Zahl in Watt, 1 bis ${max}';
	@override String get advancedSettings => 'Erweiterte Einstellungen';
	@override String get placeholderSwr => 'SWR-Wert';
	@override String get placeholderSwrDescription => 'Was dieses Funkgerät beim Senden auf seinem SWR-Instrument meldet. Über 1,8 warnt das Panel.';
	@override String get placeholderSwrInvalid => 'Eine Zahl, 1 oder mehr';
	@override String get keyerNone => 'Keiner';
	@override String get cwDialect => 'CW-Tastungsdialekt';
	@override String get cwDialectDescription => 'Welche Form des KY-Befehls dieses Funkgerät erwartet. „Keiner“ bedeutet keine CW-Tastung über CAT.';
	@override String get cwDialectKenwood => 'Kenwood (KY, auf 24 aufgefüllt)';
	@override String get cwDialectElecraft => 'Elecraft (KY-Text)';
	@override String get voiceDialect => 'Voice-Keyer-Dialekt';
	@override String get voiceDialectDescription => 'Wie dieses Funkgerät seine Sprachspeicher über CAT abspielt. „Keiner“ bedeutet keine Sprachspeicher über CAT. Mit Dialekt, aber ohne Anzahl gilt die Standardanzahl des Dialekts.';
	@override String get voiceDialectPb => 'Kenwood (PB, wie TS-590)';
	@override String get voiceDialectK4 => 'Elecraft K4 (PB und DA)';
	@override String get voiceDialectKx => 'Elecraft KX2/KX3 (Tastendrücke)';
	@override String get voiceDialectK3 => 'Elecraft K3/K3S mit KDVR3 (Tastendrücke)';
	@override String get placeholderDiagnostic => 'Simuliert';
	@override String get placeholderWholeNumberInvalid => 'Muss eine ganze Zahl sein, 0 oder mehr';
	@override String get placeholderFreqInvalid => 'Muss eine Frequenz in kHz sein, größer als null';
	@override String get placeholderModeInvalid => 'Muss ein Modusname sein, z.B. USB, CW, FT8';
	@override String get simulatedSwitchAntennas => 'Antennen';
	@override String get simulatedSwitchRadios => 'Funkgeräte-Ports';
	@override String simulatedSwitchCountInvalid({required Object min, required Object max}) => 'Eine ganze Zahl, ${min} bis ${max}';
	@override String get switchLayout => 'Anordnung';
	@override String get switchLayoutDescription => 'An welcher Seite des Umschalters deine Funkgeräte angeschlossen sind.';
	@override String get switchLayoutRequired => 'Wähle, wie der Umschalter verkabelt ist';
	@override String switchCommandRefused({required Object command, required Object code}) => 'Der Umschalter hat „${command}“ abgelehnt (Fehler ${code})';
	@override String get switchBusyTransmitting => 'Dieser Port sendet – Antenne nicht umgeschaltet';
	@override String get switchNoAntenna => 'Keine';
	@override String switchLayoutSides({required Object antennas, required Object radios}) => '${antennas} Antennen, ${radios} Funkgeräte';
	@override String switchLayoutSidesOneRadio({required Object antennas}) => '${antennas} Antennen, 1 Funkgerät';
	@override String switchLayoutSidesOneAntenna({required Object radios}) => '1 Antenne, ${radios} Funkgeräte';
	@override String get switchCommonPort => 'Gemeinsam';
	@override String get dcnAddress => 'Geräteadresse';
	@override String get dcnAddressDescription => 'Die an den DIP-Schaltern des Moduls eingestellte Adresse. Ein Koax-Relaismodul ist ab Werk auf 2 eingestellt.';
	@override String get dcnAddressRequired => 'Muss eine Geräteadresse von 1 bis 99 sein';
	@override String switchPortLabel({required Object port}) => 'Port ${port}';
	@override String get switchPortAutoHint => 'folgt den Banddaten';
	@override String get switchPortTransmittingHint => 'sendet – jetzt nicht umschaltbar';
	@override String get switchCurrentStateHeader => 'Aktueller Zustand';
	@override String get switchCurrentStateDescription => 'An welcher Antenne jeder Funkgeräte-Port gerade hängt. Änderungen wirken sofort.';
	@override String get switchWiringHeader => 'Verkabelung';
	@override String get switchWiringDescription => 'Benenne jeden Antennen-Port so, wie du ihn kennst, und wähle, welche deiner Antennen daran hängt.';
	@override String get switchPortNamePlaceholder => 'Dein Name dafür';
	@override String get switchPortAntenna => 'Antenne';
	@override String get switchPortInhibitedHint => 'Senden gesperrt';
	@override String get rotatorAxes => 'Achsen';
	@override String get rotatorAxesDescription => 'Ob der Rotor nur im Azimut dreht oder auch in der Elevation (ein G-5500 oder ähnlich).';
	@override String get rotatorAxesAzimuth => 'Nur Azimut';
	@override String get rotatorAxesAzimuthElevation => 'Azimut und Elevation';
	@override String get rotatorAzimuthOffset => 'Azimut-Offset';
	@override String get rotatorAzimuthOffsetDescription => 'Grad, die zum Messwert des Steuergeräts addiert werden, wenn dessen Null nicht geografisch Nord ist. Drehungen werden entsprechend korrigiert.';
	@override String get rotatorElevationOffset => 'Elevations-Offset';
	@override String get rotatorAzimuthMin => 'Kleinster Azimut';
	@override String get rotatorAzimuthMax => 'Größter Azimut';
	@override String get rotatorAzimuthMaxDescription => 'In den Gradwerten des Steuergeräts selbst. Über 360 bei einem Rotor mit Überlappung, der dann den kürzeren Weg nimmt.';
	@override String get rotatorElevationMin => 'Kleinste Elevation';
	@override String get rotatorElevationMax => 'Größte Elevation';
	@override String get rotatorElevationMaxDescription => 'In den Gradwerten des Steuergeräts selbst. Über 90 bei einem Rotor, der über Kopf dreht.';
	@override String rotatorDegreesInvalid({required Object min, required Object max}) => 'Ganze Grad, ${min} bis ${max}';
	@override String get rotatorLimitsInvalid => 'Die untere Grenze muss unter der oberen liegen';
	@override String get rotatorPollInterval => 'Abfrageintervall (ms)';
	@override String rotatorPollIntervalDescription({required Object fallback}) => 'Wie oft der Rotor gefragt wird, wohin er zeigt. Lass das Feld leer für ${fallback} ms.';
	@override String get rotatorAxesRequired => 'Wähle, um welche Achsen der Rotor dreht';
	@override String get rotatorRefused => 'Das Steuergerät hat einen Befehl abgelehnt. Prüfe, ob es auf GS-232-Modus eingestellt ist.';
	@override String get buddihexStuck => 'Der Mast ist stehen geblieben, bevor er die zuletzt angefahrene Richtung erreicht hat. Prüfe, ob etwas im Weg ist, und drehe ihn dann um mehr als 5° aus seiner jetzigen Stellung, um diese Meldung zu löschen.';
	@override String get buddihexCompassMissing => 'Das Steuergerät des Rotors findet seinen Kompass nicht. Prüfe die Verkabelung des Kompasses zur Steuerplatine.';
	@override String get buddihexCompassNotReady => 'Der Kompass des Rotors ist noch nicht bereit. Schalte das Steuergerät aus und wieder ein, wenn das nicht von selbst verschwindet.';
	@override String get buddihexCompassCalibration => 'Der Kompass des Rotors hat beim Start des Steuergeräts seine Kalibrierungsprüfung nicht bestanden. Schalte das Steuergerät aus und wieder ein, um ihn erneut zu prüfen.';
	@override String get buddihexFault => 'Das Steuergerät des Rotors meldet einen Fehler an seinem Kompass.';
	@override String get buddihexTroubleshooting => 'Das Steuergerät des BuddiHex-Rotors antwortet über WLAN auf UDP-Port 4210:\n\n- **In seinem eigenen WLAN**, das es aufspannt, bis es eingerichtet ist (es heißt ESP- und sechs Buchstaben und Ziffern), hat es die Adresse 192.168.4.1. Verbinde dieses Gerät zuerst mit diesem Netzwerk.\n- **In deinem WLAN**, sobald du es auf der Webseite des Steuergeräts eingetragen hast, verwendest du die Adresse, die dein Router ihm gegeben hat: In dessen Geräteliste heißt das Steuergerät ESP- und dieselben sechs Buchstaben und Ziffern.\n- **Kalibriere seine Richtung nach jedem Einschalten**: Richte die Antenne auf geografisch Nord aus und drücke dann Calibrate North auf der Webseite des Steuergeräts. Beim Ausschalten vergisst es die Kalibrierung, und bis zur nächsten meldet es die magnetische Richtung des Kompasses.\n- **Auf einem Mac, iPhone oder iPad** braucht Ham2K Power Logger Zugriff auf das lokale Netzwerk (Einstellungen → Datenschutz & Sicherheit → Lokales Netzwerk).';
	@override String rotctldRefused({required Object code}) => 'rotctld hat den Befehl abgelehnt (Hamlib-Fehler ${code}).';
	@override String rotctldReadFailed({required Object code}) => 'rotctld konnte nicht auslesen, wohin der Rotor zeigt (Hamlib-Fehler ${code}).';
	@override String rotctldPastLimits({required Object code}) => 'rotctld hat diese Richtung abgelehnt, weil sie außerhalb der Grenzen des Rotors liegt (Hamlib-Fehler ${code}). Prüfe die Grenzen, mit denen rotctld gestartet wurde.';
	@override String rotctldTimedOut({required Object code}) => 'rotctld hat keine Antwort vom Rotor bekommen (Hamlib-Fehler ${code}). Prüfe die Verbindung des Rotors zu dem Computer, auf dem rotctld läuft.';
	@override String get rotctldUnreadable => 'Auf diesem Port antwortet etwas, aber nicht so, wie rotctld es tut. Prüfe Host und Port.';
	@override String get rotctldTroubleshooting => 'Die Verbindung geht zu einem **rotctld-Daemon, den du selbst betreibst**, nicht direkt zum Rotor – das Hamlib-Backend spricht mit dem Steuergerät und unterstützt die meisten davon.\n\n- **Der Daemon muss bereits laufen**, z.B. `rotctld -m 601 -r /dev/ttyUSB0` für einen GS-232A. Die Modellnummer deines Steuergeräts findest du mit `rotctl -l`.\n- **Von einem anderen Rechner aus**: Gib Port 4533 in der Firewall jenes Rechners frei. rotctld lauscht auf allen Adressen, sofern es nicht mit `-T` gestartet wurde.\n- **Port** ist 4533, sofern du den Daemon nicht mit `-t` gestartet hast.\n- **PstRotator** antwortet ebenfalls, wenn dort **Gpredict** als Tracker ausgewählt und Tracking eingeschaltet ist.\n- Gedreht wird nur bis zu den Grenzen, die rotctld durchsetzt und selbst meldet – lege sie beim Start mit `-C min_az=…,max_az=…` fest. Die Offsets hier sind für ein Steuergerät, dessen Null nicht geografisch Nord ist.';
	@override String connectionRouted({required Object port, required Object antenna}) => '${port}: ${antenna}';
	@override String connectionDevices({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} Gerät',
		other: '${count} Geräte',
	);
	@override String gpsFix({required Object grid, required Object satellites}) => '${grid} · ${satellites}';
	@override String get gpsSearching => 'Suche nach Satelliten';
	@override String gpsSearchingWith({required Object satellites}) => 'Suche · ${satellites}';
	@override String gpsSatellites({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} Satellit',
		other: '${count} Satelliten',
	);
	@override String get everywareUser => 'Benutzer';
	@override String get everywareUserDescription => 'Nur, wenn der Server eine Anmeldung verlangt. Sonst lass das Feld leer.';
	@override String get everywarePassword => 'Passwort';
	@override String get everywareNeedsLogin => 'Dieser Server verlangt Benutzer und Passwort.';
	@override String get everywareLoginRefused => 'Der Server hat diesen Benutzer und dieses Passwort abgelehnt.';
	@override String get everywareServerOffline => 'Verbinde zuerst den zugehörigen Everyware-Server.';
	@override String get everywareRotorUnreachable => 'Der Server kann das Steuergerät dieses Rotors nicht erreichen.';
	@override String get everywareDeviceGone => 'Der Server hat dieses Gerät nicht mehr.';
	@override String get everywareNoDirectionOpen => 'Jede Richtung ist durch einen anderen Umschalter gesperrt.';
	@override String everywarePositionLocked({required Object position}) => '${position} ist durch einen anderen Umschalter gesperrt.';
	@override String get everywareDevicesHeader => 'Geräte';
	@override String get everywareDevicesDescription => 'Jedes eingeschaltete Gerät wird zu einem eigenen Stationsgerät, in dieser Liste und in jedem Panel. Ausschalten entfernt es wieder.';
	@override String get everywareDevicesDisconnected => 'Verbinde dich, um die Rotoren und Umschalter dieses Servers zu sehen.';
	@override String get everywareDevicesLastSeen => 'Nicht verbunden: Diese Geräte hatte der Server bei der letzten Verbindung.';
	@override String get everywareKindRotor => 'Rotor';
	@override String get everywareKindSwitch => 'Umschalter';
	@override String get everywareKindMap => 'Richtungsumschalter';
	@override String get everywareKindBand => 'Bandumschalter';
	@override String get everywareKindBank => 'Ein/Aus-Schalterbank, noch nicht unterstützt';
	@override String get everywareKindStack => 'Stack, noch nicht unterstützt';
	@override String get everywareFollowHeader => 'Automatische Umschaltung';
	@override String get everywareFollowRadio => 'Folgt';
	@override String get everywareFollowRadioA => 'Funkgerät A';
	@override String get everywareFollowRadioB => 'Funkgerät B (SO2R)';
	@override String get everywareFollowBand => 'Dem Band des Funkgeräts folgen';
	@override String get everywareFollowBandDescription => 'Wählt die Position, die die Frequenz des Hauptfunkgeräts abdeckt, sobald diese sich ändert. Andere, die die Station mitbenutzen, sehen die Umschaltung ebenfalls.';
	@override String get everywareFollowBearing => 'Auf die gerade gearbeitete Station ausrichten';
	@override String get everywareFollowBearingDescription => 'Wählt die Richtung, die der Station im Rufzeichenfeld am nächsten liegt, sobald diese sich ändert. Andere, die die Station mitbenutzen, sehen die Umschaltung ebenfalls.';
	@override String get everywareTroubleshooting => 'Hier wird eine Verbindung zu einem **GH-Everyware-Server** hergestellt, dem Programm, das die Green-Heron-Rotoren und -Umschalter einer Station über das Netzwerk freigibt.\n\n- **Port** ist 17220, sofern der Server nicht auf einem anderen eingerichtet wurde. Von außerhalb des Stationsnetzwerks muss der Router diesen Port an den Computer des Servers weiterleiten.\n- **Benutzer und Passwort** nur, wenn am Server die Benutzerauthentifizierung eingeschaltet ist. Lass sonst beide leer.\n- **Der Server nimmt nur eine begrenzte Zahl von Clients an**, vier, sofern nicht anders eingestellt. Wenn er voll ist, schließe einen anderen Client und verbinde erneut.\n- Sobald die Verbindung steht, hake unter **Geräte** die Rotoren und Umschalter an, die du haben möchtest. Jeder wird zu einem eigenen Gerät, in dieser Liste und in jedem Panel.\n- **Andere Operatoren können die Station mitbenutzen.** Wenn du hier einen Rotor drehst oder eine Antenne umschaltest, gilt das für alle.';
	@override String get pstRotatorTroubleshooting => 'PstRotator antwortet erst, wenn es dafür eingerichtet ist, und bleibt sonst völlig stumm:\n\n- **Schalte UDP Control ein**, im Setup-Menü von PstRotator.\n- **Stelle denselben Port ein**: Communication → UDP Control Port, 12000, sofern nicht geändert. PstRotator antwortet auf dem nächsthöheren Port (12001), der auf diesem Gerät frei sein muss.\n- **Verbinde PstRotator mit seinem Steuergerät.** Vorher antwortet es über UDP gar nicht.\n- **Gib es in der Firewall frei**, auf dem PC, auf dem PstRotator läuft, und auf diesem Gerät, das auf die Antworten lauscht.\n- **Auf einem Mac, iPhone oder iPad** braucht Ham2K Power Logger Zugriff auf das lokale Netzwerk (Einstellungen → Datenschutz & Sicherheit → Lokales Netzwerk).';
	@override String rotatorCurrentStateHeader({required Object position}) => 'Aktueller Zustand: ${position}';
	@override String get rotatorDisconnected => 'nicht verbunden';
	@override String rotatorAzimuthReading({required Object degrees}) => '${degrees}° Azimut';
	@override String rotatorAzimuthReadingShort({required Object degrees}) => '${degrees}° Az';
	@override String rotatorElevationReading({required Object degrees}) => '${degrees}° Elevation';
	@override String rotatorElevationReadingShort({required Object degrees}) => '${degrees}° El';
	@override String get rotatorNoReading => 'Warte, bis das Steuergerät seine Position meldet…';
	@override String get rotatorNotResponding => 'antwortet nicht';
	@override String rotatorHeldAtLimit({required Object heading}) => 'Drehe auf ${heading}, so weit es die Grenzen dieses Rotors erlauben';
	@override String get rotatorTargetAzimuth => 'Auf Azimut drehen';
	@override String get rotatorTargetAzimuthShort => 'Auf Az drehen';
	@override String get rotatorTargetElevation => 'Auf Elevation drehen';
	@override String get rotatorTargetElevationShort => 'Auf El drehen';
	@override String get rotatorAzimuthInvalid => 'Muss zwischen 0 und 360 liegen';
	@override String get rotatorElevationInvalid => 'Muss zwischen 0 und 180 liegen';
	@override String get rotatorTurn => 'Drehen';
	@override String get rotatorStop => 'Stopp';
	@override String get amplifierDisconnected => 'Nicht verbunden';
	@override String get amplifierOperate => 'Operate';
	@override String get amplifierStandby => 'Standby';
	@override String amplifierAntenna({required Object port}) => 'Ant ${port}';
	@override String get amplifierLevelLow => 'Niedrig';
	@override String get amplifierLevelMid => 'Mittel';
	@override String get amplifierLevelHigh => 'Hoch';
	@override String amplifierOnAir({required Object watts, required Object swr}) => '${watts} W, SWR ${swr}';
	@override String amplifierTemperature({required Object degrees}) => '${degrees}°';
	@override String get amplifierNoBand => 'kein Band';
	@override String amplifierAlarmLine({required Object alarm}) => 'Alarm: ${alarm}';
	@override String amplifierModelLine({required Object model, required Object reading}) => '${model}: ${reading}';
	@override String get amplifierOff => 'Aus oder antwortet nicht';
	@override String get amplifierWaiting => 'Warte auf Meldung der Endstufe…';
	@override String get amplifierHeldOn => 'Wird von diesem Computer eingeschaltet gehalten. Solange das so ist, kann ihr eigener Netzschalter sie nicht ausschalten: Verwende „Ausschalten“.';
	@override String get amplifierKeyOperate => 'Operate';
	@override String get amplifierKeyStandby => 'Standby';
	@override String get amplifierKeyTune => 'Abstimmen';
	@override String get amplifierKeyAntenna => 'Antenne';
	@override String get amplifierKeyInput => 'Eingang';
	@override String get amplifierKeyLevel => 'Leistungsstufe';
	@override String get amplifierKeyBandDown => 'Band runter';
	@override String get amplifierKeyBandUp => 'Band hoch';
	@override String get amplifierPowerOn => 'Einschalten';
	@override String get amplifierPowerOff => 'Ausschalten';
	@override String get amplifierPowerUnsupported => 'Über diese Verbindung lässt sich die Endstufe nicht einschalten. Dafür wird die DTR-Leitung am eigenen Port der Endstufe gebraucht, an einem Computer.';
	@override String get amplifierPowerFailed => 'Der Port hat seine DTR-Leitung nicht umgeschaltet.';
	@override String get amplifierPowerDisconnected => 'Nicht verbunden, daher wurde nichts an die Endstufe gesendet.';
	@override late final _Translations$settings$station$amplifierWarnings$de amplifierWarnings = _Translations$settings$station$amplifierWarnings$de._(_root);
	@override late final _Translations$settings$station$amplifierAlarms$de amplifierAlarms = _Translations$settings$station$amplifierAlarms$de._(_root);
	@override String get configUnreadable => 'Die gespeicherten Einstellungen dieses Funkgeräts konnten nicht gelesen werden. Öffne seine Einstellungen und gib sie erneut ein, oder entferne es und füge es wieder hinzu.';
	@override String get serialUnavailableHere => 'Serielle Ports sind auf iPhone und iPad nicht verfügbar. Verbinde dieses Funkgerät über Bluetooth oder das Netzwerk.';
	@override String get transportUnavailableHere => 'Die Verbindungsart dieses Funkgeräts ist auf diesem Gerät nicht verfügbar.';
	@override String get autoConnectHeld => 'Diese App hat beim letzten Verbinden mit diesem Funkgerät nicht mehr reagiert, daher hat sie sich diesmal nicht von selbst verbunden. Drücke „Verbinden“, um es erneut zu versuchen.';
}

// Path: settings.offlineData
class _Translations$settings$offlineData$de extends Translations$settings$offlineData$en {
	_Translations$settings$offlineData$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Offline-Daten';
	@override String get noFiles => 'Keine Datendateien';
	@override String get noFilesDescription => 'Aktiviere Aktivitäts- oder Abfrage-Erweiterungen, um ihre Offline-Daten hier herunterzuladen.';
	@override String get refresh => 'Aktualisieren';
	@override String get refreshing => 'Aktualisiere…';
	@override String get updateAll => 'Alle aktualisieren';
	@override String get updatingAll => 'Aktualisiere alle Datendateien…';
	@override String get neverDownloaded => 'Nie heruntergeladen';
	@override String get updatedJustNow => 'Gerade eben aktualisiert';
	@override String updatedDaysAgo({required Object days}) => 'Vor ${days} Tg. aktualisiert';
	@override String updatedDaysHoursAgo({required Object days, required Object hours}) => 'Vor ${days} Tg. ${hours} Std. aktualisiert';
	@override String updatedHoursAgo({required Object hours}) => 'Vor ${hours} Std. aktualisiert';
	@override String updatedHoursMinutesAgo({required Object hours, required Object minutes}) => 'Vor ${hours} Std. ${minutes} Min. aktualisiert';
	@override String updatedMinutesAgo({required Object minutes}) => 'Vor ${minutes} Min. aktualisiert';
	@override String lastDownloadRefused({required Object imported, required Object existing}) => 'Der letzte Download enthielt nur ${imported} von ${existing} Einträgen und wurde nicht verwendet. Aktualisiere, um ihn trotzdem zu übernehmen.';
	@override String get extensionsSection => 'Erweiterungen';
}

// Path: settings.profiles
class _Translations$settings$profiles$de extends Translations$settings$profiles$en {
	_Translations$settings$profiles$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get notSet => 'Nicht gesetzt';
	@override String get personalInfo => 'Persönliche Daten';
	@override String get personalInfoNote => 'Kann in erzeugte Logs aufgenommen werden, wenn es für Einreichungen relevant ist';
	@override String get name => 'Name';
	@override String get email => 'E-Mail';
	@override String get club => 'Club';
	@override String get arrlSection => 'ARRL-Sektion';
	@override String get racSection => 'RAC-Sektion';
	@override String get section => 'Sektion';
}

// Path: settings.search
class _Translations$settings$search$de extends Translations$settings$search$en {
	_Translations$settings$search$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get clear => 'Löschen';
	@override String get hint => 'Einstellungen durchsuchen';
}

// Path: settings.developer
class _Translations$settings$developer$de extends Translations$settings$developer$en {
	_Translations$settings$developer$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get developerModeDescription => 'Aktiviert Entwicklerwarnungen, Debug-Logs und Werkzeuge.';
	@override String get experiments => 'Experimente';
	@override String get showIdleMetrics => 'Leerlaufwerte anzeigen';
	@override String get showIdleMetricsDescription => 'Zeigt in der Statusleiste an, wie viel Leerlauf die Erweiterungs-Engine in der letzten Sekunde hatte. Tippe darauf, um die Mittelwerte über 10 und 60 Sekunden zu sehen.';
	@override String idleMetricsReadout({required Object percent}) => '${percent}% Leerlauf';
	@override String get idleMetricsAverages => 'Leerlauf Ø:';
	@override String idleMetricsWindow({required Object seconds, required Object percent}) => '${seconds}s ${percent}%';
	@override String experimentsEnabled({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} aktiviert',
		other: '${count} aktiviert',
	);
	@override String get patchTrack => 'Code-Push-Zweig';
	@override String get patchTrackDescription => 'Welchem Over-the-Air-Code-Push-Ring dieses Gerät folgt. Wagemutigere Ringe erhalten Korrekturen früher, dafür weniger getestet. Code-Pushes werden beim nächsten Neustart angewendet.';
	@override String get trackStable => 'Stabil';
	@override String get trackUnstable => 'Instabil';
	@override String get trackBleeding => 'Experimentell';
	@override String checkingTrack({required Object track}) => 'Überprüfe „${track}“ auf einen Code-Push…';
	@override String get patchDownloaded => 'Code-Push heruntergeladen – starte die App neu, um ihn anzuwenden.';
	@override String noNewPatch({required Object track}) => 'Kein neuer Code-Push auf „${track}“.';
	@override String get noPatchInstalled => 'Kein Code-Push installiert – das Release-Binary läuft.';
	@override String runningPatch({required Object patch}) => 'Code-Push #${patch} läuft.';
	@override String get deepLinks => 'Deep-Links';
	@override String get registerUrlSchemes => 'URL-Schemata registrieren';
	@override String get registerUrlSchemesDescription => 'Lässt com.ham2k://-Links diese Kopie der App öffnen';
	@override String get registerUrlSchemesDone => 'Diese Kopie öffnet jetzt com.ham2k://-Links';
	@override String registerUrlSchemesFailed({required Object error}) => 'URL-Schemata konnten nicht registriert werden: ${error}';
	@override String get diagnostics => 'Diagnose';
	@override String get importExport => 'Import / Export';
	@override String get systemInformation => 'Systeminformationen';
	@override String get appVersion => 'App-Version';
	@override String get dataFolder => 'Datenordner';
	@override String get worktree => 'Worktree';
	@override String get launchedAt => 'Gestartet';
	@override String get loading => '(lädt…)';
	@override String get panelLoadFailed => 'Dieses Einstellungspanel konnte nicht geladen werden.';
	@override String get extDevServer => 'Erweiterungs-Dev-Server';
	@override String get extensionSettings => 'Erweiterungseinstellungen';
	@override String get extDevServerDescription => 'Lädt Erweiterungen von einem Dev-Server in deinem Netzwerk und lädt sie neu, sobald du speicherst.';
	@override String get extDevServerAddress => 'Serveradresse';
	@override String get extDevServerHint => '192.168.1.20:8787';
	@override String get extDevServerConnect => 'Verbinden';
	@override String get extDevServerDisconnect => 'Trennen';
	@override String get extDevServerConnecting => 'Verbinde…';
	@override String extDevServerConnected({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Stellt ${count} Erweiterung bereit: ${keys}',
		other: 'Stellt ${count} Erweiterungen bereit: ${keys}',
	);
	@override String get extDevServerDisconnected => 'Nicht verbunden';
	@override String extDevServerLastReload({required Object key, required Object time}) => 'Zuletzt neu geladen: ${key} um ${time}';
	@override String extDevServerBuildErrors({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} Erweiterung lässt sich nicht bauen',
		other: '${count} Erweiterungen lassen sich nicht bauen',
	);
	@override String extDevServerRefused({required Object reasons}) => 'Nicht vom Server geladen: ${reasons}';
	@override String get extDevLink => 'Entwicklerwerkzeuge auf diesem Computer';
	@override String extDevLinkListening({required Object port}) => 'h2kext-dev, im Ordner einer Erweiterung ausgeführt, fragt hier an, sie zu laden (Port ${port}).';
	@override String get extDevLinkStarting => 'Bereite das Lauschen auf Entwicklerwerkzeuge vor…';
	@override String extDevLinkUnavailable({required Object ports}) => 'Entwicklerwerkzeuge können diese App nicht erreichen: Die Ports ${ports} sind alle belegt.';
	@override String extDevLinkPortTaken({required Object port}) => 'Entwicklerwerkzeuge können diese App nicht erreichen: Port ${port} ist belegt.';
	@override String extDevLinkFailed({required Object error}) => 'Entwicklerwerkzeuge können diese App nicht erreichen: ${error}';
	@override String extDevLinkConnection({required Object tool, required Object keys}) => '${tool}: ${keys}';
	@override String extDevLinkTitle({required Object tool}) => 'Erweiterung aus ${tool} ausführen?';
	@override String extDevLinkBody({required Object tool, required Object keys, required Object dir}) => '${tool} möchte ${keys} aus ${dir} laden und beim Speichern neu laden.';
	@override String get extDevLinkWarning => 'Sie läuft, bis die App beendet wird, und darf alles, was eine installierte Erweiterung darf. Erlaube das nur, wenn du es selbst gestartet hast.';
	@override String get extDevLinkAllow => 'Erlauben';
	@override String get extDevLinkDeny => 'Nicht erlauben';
	@override String get catalog => 'Erweiterungskatalog';
	@override String get catalogSearchTracks => 'Zweige für die Katalogsuche';
	@override String get catalogSearchStable => 'Nur Stabil';
	@override String get catalogSearchUnstable => 'Instabil oder besser';
	@override String get catalogSearchBleeding => 'Experimentell oder besser';
}

// Path: settings.about
class _Translations$settings$about$de extends Translations$settings$about$en {
	_Translations$settings$about$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get notices => 'Hinweise & Nachrichten';
	@override String get noticesDescription => 'Ankündigungen und Statusmeldungen';
	@override String get releaseNotes => 'Versionshinweise';
	@override String get copiedVersion => 'Versionsdetails in die Zwischenablage kopiert';
	@override String get credits => 'Danksagungen';
	@override String get creditsDescription => 'Die Leute, die diese App machen';
}

// Path: settings.credits
class _Translations$settings$credits$de extends Translations$settings$credits$en {
	_Translations$settings$credits$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Danksagungen';
	@override String createdBy({required Object callsign}) => 'Erstellt von ${callsign}';
	@override String openSource({required Object app}) => '${app} ist Open Source';
	@override String get checkOutCode => 'Schau dir den Quellcode auf GitHub an und trage bei!';
	@override String get teamPoLo => 'Team PoLo';
	@override String get creator => 'Urheber & Hauptentwickler';
	@override String get developer => 'Entwickler';
	@override String get leadSupport => 'Leiter Support & Dokumentation';
	@override String get moreContributors => 'Weitere Mitwirkende';
	@override String codeContributor({required Object contributions}) => 'Code-Mitwirkende: ${contributions}';
	@override String get documentation => 'Dokumentation';
}

// Path: settings.panels
class _Translations$settings$panels$de extends Translations$settings$panels$en {
	_Translations$settings$panels$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get settings => 'App-Einstellungen';
	@override String get settingsDescription => 'Richte die App so ein, wie du sie haben willst';
	@override String get commonSettings => 'Allgemeine Einstellungen';
	@override String get syncDescription => 'Sichere deine Logs und synchronisiere sie zwischen deinen Geräten';
	@override String get accountsDescription => 'Anmeldeinformationen für Dienste, Offline-Daten und mehr';
	@override String get extensions => 'Erweiterungen & Funktionen';
	@override String get extensionsDescription => 'Aktivitäten, Wettbewerbe, Dashboard-Panels und weitere Funktionen';
	@override String get profilesDescription => 'Operator-Rufzeichen und Stationsprofil';
	@override String get stationProfiles => 'Stationsprofile';
	@override String get developerSettings => 'Entwicklereinstellungen';
	@override String get developerSettingsDescription => 'Debugging- und Entwicklungswerkzeuge';
	@override String get about => 'Über';
	@override String get aboutDescription => 'Version, Danksagungen und rechtliche Informationen';
	@override String get unavailableTitle => 'Einige Einstellungen sind nicht verfügbar';
	@override String get unavailableText => 'Die Laufzeitumgebung für Erweiterungen konnte nicht gestartet werden, daher fehlen die von Erweiterungen beigesteuerten Einstellungen.';
	@override String get station => 'Stationskonfiguration';
	@override String get stationDescription => 'CAT-Steuerung und weitere Optionen';
	@override String get peers => 'Andere Geräte';
	@override String get peersDescription => 'Verbinde dich mit anderen Geräten in der Nähe';
}

// Path: settings.gridPrecisionOpts
class _Translations$settings$gridPrecisionOpts$de extends Translations$settings$gridPrecisionOpts$en {
	_Translations$settings$gridPrecisionOpts$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get six => '6 Stellen (FN31pr)';
	@override String get eight => '8 Stellen (FN31pr55)';
}

// Path: settings.gridPrecisionDescription
class _Translations$settings$gridPrecisionDescription$de extends Translations$settings$gridPrecisionDescription$en {
	_Translations$settings$gridPrecisionDescription$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get six => '6 Stellen';
	@override String get eight => '8 Stellen';
}

// Path: settings.systemLists
class _Translations$settings$systemLists$de extends Translations$settings$systemLists$en {
	_Translations$settings$systemLists$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get currentRadio => 'Aktuelles Funkgerät';
	@override String radioForPosition({required Object position}) => 'Funkgerät für Position ${position}';
	@override String get currentRadioPhrase => 'das konfigurierte Hauptfunkgerät';
	@override String radioForPositionPhrase({required Object position}) => 'das für Position ${position} gewählte Funkgerät';
}

// Path: themes.modeFixed
class _Translations$themes$modeFixed$de extends Translations$themes$modeFixed$en {
	_Translations$themes$modeFixed$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get light => 'Dieses Design ist immer im Hellmodus';
	@override String get dark => 'Dieses Design ist immer im Dunkelmodus';
}

// Path: keyboardShortcuts.sets
class _Translations$keyboardShortcuts$sets$de extends Translations$keyboardShortcuts$sets$en {
	_Translations$keyboardShortcuts$sets$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get label => 'Tastenkürzelsatz';
	@override String get title => 'Tastenkürzelsätze';
	@override String get manage => 'Tastenkürzelsätze verwalten…';
	@override String get appDefaults => 'App-Standard';
	@override String get carriedName => 'Meine Tastenkürzel';
	@override String get appDefaultsLocked => '„App-Standard“ enthält die eigenen Tasten der App. Um sie zu ändern, dupliziere „App-Standard“ unter „Tastenkürzelsätze verwalten…“ und verwende die Kopie.';
	@override String get fileLabel => 'Ham2K-Tastenkürzel';
	@override String get fileStem => 'Tastenkürzel';
}

// Path: keyboardShortcuts.command
class _Translations$keyboardShortcuts$command$de extends Translations$keyboardShortcuts$command$en {
	_Translations$keyboardShortcuts$command$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get commandDialog => 'Befehlsdialog öffnen';
	@override String get toggleTheme => 'Zwischen Hell und Dunkel wechseln';
	@override String get toggleLanguage => 'Zwischen Englisch und Spanisch wechseln';
	@override String get fontScaleUp => 'Größerer Text';
	@override String get fontScaleDown => 'Kleinerer Text';
	@override String get fontScaleReset => 'Normale Textgröße';
	@override String get densityLooser => 'Luftigeres Layout';
	@override String get densityDenser => 'Dichteres Layout';
	@override String get densityAuto => 'Automatische Layout-Dichte';
	@override String get find => 'Im Log suchen';
	@override String keyerMessage({required Object n}) => 'Nachricht ${n} senden';
	@override String get keyboardMode => 'Tastaturmodus ein oder aus';
	@override String get stopKeying => 'Senden stoppen';
	@override String get toggleStyle => 'Zwischen Run und S&P wechseln';
	@override String get ptt => 'PTT tasten';
	@override String get so2rStereo => 'SO2R: beide Funkgeräte hören oder nur das mit dem Fokus';
	@override String get wipe => 'Aktuelle Kontakteingabe leeren';
	@override String get nextSuggestion => 'Nächstes vorgeschlagenes Rufzeichen';
	@override String get previousSuggestion => 'Vorheriges vorgeschlagenes Rufzeichen';
	@override String get vfoFineUp => 'VFO einen Feinschritt nach oben';
	@override String get vfoFineDown => 'VFO einen Feinschritt nach unten';
	@override String get vfoCoarseUp => 'VFO einen Grobschritt nach oben';
	@override String get vfoCoarseDown => 'VFO einen Grobschritt nach unten';
	@override String get spotsNext => 'Nächster Spot bandaufwärts';
	@override String get spotsPrevious => 'Nächster Spot bandabwärts';
	@override String get spotsNextMult => 'Nächster neuer Multiplikator bandaufwärts';
	@override String get spotsPreviousMult => 'Nächster neuer Multiplikator bandabwärts';
}

// Path: keyboardShortcuts.fixed
class _Translations$keyboardShortcuts$fixed$de extends Translations$keyboardShortcuts$fixed$en {
	_Translations$keyboardShortcuts$fixed$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get callsign => 'Rufzeichen eingeben';
	@override String get escape => 'Senden stoppen, einen Schritt zurück oder schließen';
	@override String get enter => 'Kontakt loggen';
	@override String get space => 'Nächstes Feld';
	@override String get tab => 'Nächstes oder vorheriges Feld';
	@override String get arrows => 'Zwischen Feldern, Steuerungen und dem Log wechseln';
	@override String get walk => 'Im Log blättern oder zu seinem Anfang oder Ende springen';
	@override String get undo => 'Ein Leeren oder Löschen zurücknehmen';
}

// Path: keyboardShortcuts.editor
class _Translations$keyboardShortcuts$editor$de extends Translations$keyboardShortcuts$editor$en {
	_Translations$keyboardShortcuts$editor$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get addShortcut => 'Tastenkürzel hinzufügen';
	@override String get listening => 'Drücke die Tasten für das Tastenkürzel…';
	@override String get listeningHint => 'Esc beendet die Erfassung';
	@override String get addMidi => 'MIDI-Bedienelement hinzufügen';
	@override String get listeningMidi => 'Drücke eine Taste an deinem MIDI-Controller…';
	@override String get midiNoController => 'Kein MIDI-Controller verbunden. Füge einen in der Stationskonfiguration hinzu.';
	@override String midiMappedInController({required Object controller}) => 'Dieses Bedienelement ist in den eigenen Einstellungen von ${controller} belegt, und die haben Vorrang vor einem Tastenkürzel.';
	@override String get midiAlready => 'Dieses Bedienelement ist hier schon vorhanden.';
	@override String midiMoves({required Object command}) => 'Bisher löste es ${command} aus; beim Speichern wird es hierher verschoben.';
	@override String midiCap({required Object control}) => 'MIDI ${control}';
	@override String get add => 'Hinzufügen';
	@override String refusedFixed({required Object keys}) => '${keys} gehört zu den Logging-Feldern oder einem Dialog und kann nicht geändert werden.';
	@override String refusedCallsign({required Object keys}) => 'Mit ${keys} werden Rufzeichen eingegeben. Halte dabei Cmd, Strg oder Alt gedrückt.';
	@override String reserved({required Object keys}) => 'Das System fängt ${keys} möglicherweise ab, bevor die App es sieht.';
	@override String callField({required Object keys}) => '${keys} wird auch im Rufzeichenfeld eingegeben, für die Zeitbefehle und Band-Tags. Ist es zugewiesen, hat dort das Tastenkürzel Vorrang.';
	@override String already({required Object keys}) => '${keys} ist bereits eine der Tasten dieses Befehls.';
	@override String takeIt({required Object keys, required Object command}) => '${keys} von „${command}“ übernehmen';
	@override String get resetDefault => 'Auf Standard zurücksetzen';
	@override String get remove => 'Entfernen';
	@override String get commandLabel => 'Befehl';
	@override String get commandHint => 'Gib einen beliebigen gültigen Befehl ein oder mehrere Befehle, getrennt durch „;“';
	@override String get removeCommand => 'Befehl entfernen';
	@override String commandUnknown({required Object text}) => 'Kein Befehl lautet „${text}“';
	@override String get noShortcuts => 'Noch keine Taste';
}

// Path: keyboardShortcuts.file
class _Translations$keyboardShortcuts$file$de extends Translations$keyboardShortcuts$file$en {
	_Translations$keyboardShortcuts$file$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get importTitle => 'Tastenkürzel importieren';
	@override String writtenOn({required Object platform}) => 'Unter ${platform} geschrieben.';
	@override String get writtenOnUnknown => 'Die Datei gibt nicht an, auf welcher Tastatur sie geschrieben wurde.';
	@override String get translate => 'Welcher Taste auf dieser Tastatur soll jede dieser Tasten entsprechen?';
	@override String get leaveOut => 'Diese Tastenkürzel weglassen';
	@override String unknown({required Object commands}) => 'In dieser Version unbekannt, daher weggelassen: ${commands}';
	@override String unreadableChords({required Object chords}) => 'Keine Tastenkürzel, daher weggelassen: ${chords}';
	@override String refusedChords({required Object chords}) => 'Tasten, die die App für sich reserviert, daher weggelassen: ${chords}';
	@override String conflicts({required Object keys}) => 'Nach dem Import mehr als einem Befehl zugewiesen: ${keys}';
	@override String get importAction => 'Import';
}

// Path: keyboardShortcuts.modifier
class _Translations$keyboardShortcuts$modifier$de extends Translations$keyboardShortcuts$modifier$en {
	_Translations$keyboardShortcuts$modifier$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get cmd => '⌘ Command';
	@override String get ctrl => 'Strg';
	@override String get meta => 'Windows / Super';
}

// Path: keyboardShortcuts.platform
class _Translations$keyboardShortcuts$platform$de extends Translations$keyboardShortcuts$platform$en {
	_Translations$keyboardShortcuts$platform$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get macos => 'macOS';
	@override String get ios => 'iPadOS';
	@override String get windows => 'Windows';
	@override String get linux => 'Linux';
	@override String get android => 'Android';
}

// Path: sharedOperations.proposed
class _Translations$sharedOperations$proposed$de extends Translations$sharedOperations$proposed$en {
	_Translations$sharedOperations$proposed$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String kept({required Object title}) => 'Mitglieder haben ${title} aufbewahrt, während deine Geräte abwesend waren';
	@override String get keptAny => 'Mitglieder haben einen deiner geteilten Betriebe aufbewahrt, während deine Geräte abwesend waren';
	@override String get review => 'Prüfen';
	@override String get title => 'Was Mitglieder aufbewahrt haben';
	@override String get body => 'Während deine Geräte abwesend waren, haben die Geräte von Mitgliedern diesen geteilten Betrieb aufbewahrt. Nimm ihn an, um ihn mit allem, was sie aufbewahrt haben, zu deinen Logs hinzuzufügen.';
	@override String station({required Object call}) => 'Station: ${call}';
	@override String qsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${count} Kontakt',
		other: '${count} Kontakte',
	);
	@override String members({required Object calls}) => 'Aufbewahrt von ${calls}';
	@override String get accept => 'Annehmen';
	@override String get unreadable => 'Was Mitglieder aufbewahrt haben, konnte nicht gelesen werden. Versuche es später erneut';
	@override String get gone => 'Für diesen Betrieb wartet nichts mehr';
	@override String get notTaken => 'Dieser Betrieb konnte nicht zu deinen Logs hinzugefügt werden';
	@override String get noRecord => 'Mitglieder haben Kontakte aufbewahrt, aber nicht den Betrieb selbst. Versuche es erneut, sobald sie synchronisiert haben';
}

// Path: sharedOperations.ended
class _Translations$sharedOperations$ended$de extends Translations$sharedOperations$ended$en {
	_Translations$sharedOperations$ended$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String offer({required Object title}) => '${title} ist beendet. Eine Kopie in deinen Logs behalten?';
	@override String get offerAny => 'Ein geteilter Betrieb ist beendet. Eine Kopie in deinen Logs behalten?';
	@override String get keep => 'Kopie behalten';
	@override String get noThanks => 'Nein danke';
	@override String notKept({required Object title}) => 'Als Kopie konnte ${title} nicht behalten werden. Erneut versuchen?';
	@override String get untitled => 'ein geteilter Betrieb';
	@override String purgedEnded({required Object title}) => 'Das Teilen ist beendet, daher wurde ${title} von diesem Gerät entfernt';
	@override String purgedRemoved({required Object title}) => 'Du wurdest als Mitglied entfernt, daher wurde ${title} von diesem Gerät entfernt';
	@override String purgedLeft({required Object title}) => 'Du hast den Betrieb verlassen, daher wurde ${title} von diesem Gerät entfernt';
}

// Path: sharedOperations.refused
class _Translations$sharedOperations$refused$de extends Translations$sharedOperations$refused$en {
	_Translations$sharedOperations$refused$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Änderung nicht gespeichert';
	@override String get sharingEnded => 'Dieser geteilte Betrieb ist beendet. Du kannst ihn noch lesen, aber nicht mehr ändern';
	@override String get notAdmitted => 'Dieses Gerät nimmt derzeit nicht an diesem geteilten Betrieb teil und kann ihn daher nicht ändern';
	@override String get noMaker => 'Sync muss eingeschaltet und mit deinem Konto verbunden sein, um in diesem geteilten Betrieb zu loggen';
	@override String get viewOnly => 'Du kannst diesen geteilten Betrieb ansehen, aber nicht darin loggen';
	@override String get notOwnContact => 'In diesem geteilten Betrieb kannst du nur die Kontakte ändern, die dieses Gerät geloggt hat';
	@override String get needsManage => 'Nur der Eigentümer oder ein Verwalter dieses geteilten Betriebs kann das ändern';
	@override String get needsOwner => 'Nur der Eigentümer dieses geteilten Betriebs kann das ändern';
}

// Path: wrapped.footer
class _Translations$wrapped$footer$de extends Translations$wrapped$footer$en {
	_Translations$wrapped$footer$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String whose({required Object call}) => '${call}\'s';
}

// Path: wrapped.intro
class _Translations$wrapped$intro$de extends Translations$wrapped$intro$en {
	_Translations$wrapped$intro$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Dein';
	@override String get onTheAir => 'auf den Bändern';
	@override String counting({required Object percent}) => 'Stimme ab… ${percent}%';
	@override String get error => 'Dein Log konnte nicht gelesen werden';
	@override String notEnough({required Object count, required Object year}) => 'Wrapped braucht ${count} QSOs im Jahr ${year}';
	@override String get swipe => 'Wische nach oben, um dein Jahr auszupacken!';
	@override String get swipeDesktop => 'Scrolle nach unten, um dein Jahr auszupacken!';
}

// Path: wrapped.totals
class _Translations$wrapped$totals$de extends Translations$wrapped$totals$en {
	_Translations$wrapped$totals$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Dieses Jahr stehen in deinem Log';
	@override String get qsos => 'QSOs';
	@override String operations({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'in ${fmtCount} Betrieb',
		other: 'in ${fmtCount} Betrieben',
	);
	@override String days({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'an ${fmtCount} Tag',
		other: 'an ${fmtCount} verschiedenen Tagen',
	);
	@override String hours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'über eine Stunde auf den Bändern',
		other: 'über ${fmtCount} Stunden auf den Bändern',
	);
	@override String minutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'über eine Minute auf den Bändern',
		other: 'über ${fmtCount} Minuten auf den Bändern',
	);
	@override String everyMinutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${fmtCount} Minute',
		other: '${fmtCount} Minuten',
	);
	@override String everyHours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${fmtCount} Stunde',
		other: '${fmtCount} Stunden',
	);
	@override String every({required Object every}) => 'Das ist ein QSO alle ${every},';
	@override String get allYear => 'das ganze Jahr über.';
}

// Path: wrapped.bandsModes
class _Translations$wrapped$bandsModes$de extends Translations$wrapped$bandsModes$en {
	_Translations$wrapped$bandsModes$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Zu Hause warst du auf';
	@override String busiest({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${freq} · ${fmtCount} QSO',
		other: '${freq} · ${fmtCount} QSOs',
	);
	@override String cwLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Mit ${fmtCount} CW-QSO bist du',
		other: 'Mit ${fmtCount} CW-QSOs bist du',
	);
	@override String phoneLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Mit ${fmtCount} Phone-QSO bist du',
		other: 'Mit ${fmtCount} Phone-QSOs bist du',
	);
	@override String dataLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Mit ${fmtCount} Digital-QSO bist du',
		other: 'Mit ${fmtCount} Digital-QSOs bist du',
	);
	@override String get cwPersona => 'ein CW-Kenner';
	@override String get phonePersona => 'eine Stimme im Äther';
	@override String get dataPersona => 'ein Digital-Flüsterer';
}

// Path: wrapped.activations
class _Translations$wrapped$activations$de extends Translations$wrapped$activations$en {
	_Translations$wrapped$activations$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Draußen aktiviert hast du';
	@override String countLine({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'in ${fmtCount} vollständiger ${program}-Aktivierung',
		other: 'in ${fmtCount} vollständigen ${program}-Aktivierungen',
	);
	@override String get favorite => 'Dein Lieblingsplatz';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${fmtCount} Aktivierung',
		other: '${fmtCount} Aktivierungen',
	);
}

// Path: wrapped.hunting
class _Translations$wrapped$hunting$de extends Translations$wrapped$hunting$en {
	_Translations$wrapped$hunting$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Vom anderen Ende aus gejagt hast du';
	@override String countLine({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'in ${fmtCount} ${program}-QSO',
		other: 'in ${fmtCount} ${program}-QSOs',
	);
	@override String get favorite => 'Darauf kamst du immer wieder zurück';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${fmtCount} QSO',
		other: '${fmtCount} QSOs',
	);
}

// Path: wrapped.programs
class _Translations$wrapped$programs$de extends Translations$wrapped$programs$en {
	_Translations$wrapped$programs$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String pota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Park',
		other: 'Parks',
	);
	@override String sota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Gipfel',
		other: 'Gipfel',
	);
	@override String wwff({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Naturschutzgebiet',
		other: 'Naturschutzgebiete',
	);
	@override String gma({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Gipfel',
		other: 'Gipfel',
	);
	@override String wwbota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Bunker',
		other: 'Bunker',
	);
	@override String blha({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Leuchtturm',
		other: 'Leuchttürme',
	);
	@override String ela({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Leuchtturm',
		other: 'Leuchttürme',
	);
	@override String bca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Burg',
		other: 'Burgen',
	);
	@override String eca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Burg',
		other: 'Burgen',
	);
	@override String wca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Burg',
		other: 'Burgen',
	);
	@override String llota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'See',
		other: 'Seen',
	);
	@override String siota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Silo',
		other: 'Silos',
	);
	@override String tota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Turm',
		other: 'Türme',
	);
	@override String mota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Mühle',
		other: 'Mühlen',
	);
	@override String zlota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Ort',
		other: 'Orte',
	);
	@override String pga({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Gmina',
		other: 'Gminas',
	);
	@override String generic({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Referenz',
		other: 'Referenzen',
	);
}

// Path: wrapped.people
class _Translations$wrapped$people$de extends Translations$wrapped$people$en {
	_Translations$wrapped$people$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Gearbeitet hast du';
	@override String stations({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'verschiedene Station',
		other: 'verschiedene Stationen',
	);
	@override String once({required Object fmtCount}) => '${fmtCount} davon nur einmal';
	@override String get bestie => 'Dein bester Freund auf den Bändern';
	@override String together({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${fmtCount} gemeinsames QSO',
		other: '${fmtCount} gemeinsame QSOs',
	);
	@override String get regulars => 'Ebenfalls auf deiner Kurzwahl';
	@override String qsos({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${fmtCount} QSO',
		other: '${fmtCount} QSOs',
	);
}

// Path: wrapped.dxcc
class _Translations$wrapped$dxcc$de extends Translations$wrapped$dxcc$en {
	_Translations$wrapped$dxcc$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Deine Signale erreichten';
	@override String entities({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'DXCC-Entität',
		other: 'DXCC-Entitäten',
	);
	@override String continents({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'auf ${fmtCount} Kontinent',
		other: 'auf ${fmtCount} Kontinenten',
	);
	@override String newToLog({required Object fmtCount}) => '${fmtCount} neu in deinem Log';
	@override String andMore({required Object fmtCount}) => 'und ${fmtCount} mehr';
	@override String get mostWorked => 'Am häufigsten gearbeitet';
}

// Path: wrapped.map
class _Translations$wrapped$map$de extends Translations$wrapped$map$en {
	_Translations$wrapped$map$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Wo deine QSOs gelandet sind';
	@override String gridSquares({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Grid',
		other: 'Grids',
	);
	@override String fields({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'in ${fmtCount} Maidenhead-Großfeld',
		other: 'in ${fmtCount} Maidenhead-Großfeldern',
	);
	@override String ours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'und du hast aus ${fmtCount} Grid gefunkt',
		other: 'und du hast aus ${fmtCount} Grids gefunkt',
	);
}

// Path: wrapped.distance
class _Translations$wrapped$distance$de extends Translations$wrapped$distance$en {
	_Translations$wrapped$distance$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Deine Signale reisten';
	@override String get km => 'Kilometer';
	@override String get miles => 'Meilen';
	@override String moon({required Object fmtCount}) => 'Das sind ${fmtCount} Reisen zum Mond';
	@override String laps({required Object fmtCount}) => 'Das sind ${fmtCount} Runden um die Erde';
	@override String partLap({required Object percent}) => 'Das sind ${percent}% einer Erdumrundung';
	@override String get longest => 'Dein weitestes QSO erreichte';
}

// Path: wrapped.time
class _Translations$wrapped$time$de extends Translations$wrapped$time$en {
	_Translations$wrapped$time$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Deine Betriebszeiten verraten';
	@override String get nightOwl => 'Nachteule';
	@override String get nightOwlLine => 'Nach Einbruch der Dunkelheit sind die Bänder besser';
	@override String get earlyBird => 'Frühschicht';
	@override String get earlyBirdLine => 'Schon vor dem Frühstück auf den Bändern';
	@override String get lunchBreak => 'Mittagspausen-Operator';
	@override String get lunchBreakLine => 'Pausenbrot in der einen Hand, Mikrofon in der anderen';
	@override String get weekendWarrior => 'Wochenendkrieger';
	@override String get weekendWarriorLine => 'Samstag und Sonntag gehören dem Funk';
	@override String get anytime => 'Rund-um-die-Uhr-Operator';
	@override String get anytimeLine => 'Jede Stunde ist eine gute Stunde zum Funken';
	@override String bestHour({required num count, required Object fmtCount, required Object date, required Object time}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Beste Stunde: ${fmtCount} QSO, ${date} um ${time}',
		other: 'Beste Stunde: ${fmtCount} QSOs, ${date} um ${time}',
	);
	@override String busiestDay({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Stärkster Tag: ${date}, ${fmtCount} QSO',
		other: 'Stärkster Tag: ${date}, ${fmtCount} QSOs',
	);
}

// Path: wrapped.endings
class _Translations$wrapped$endings$de extends Translations$wrapped$endings$en {
	_Translations$wrapped$endings$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Deine gearbeiteten Rufzeichen enden auf';
	@override String get kickerAll => 'Rufzeichen mit jedem Endbuchstaben,';
	@override String get aToZ => 'A bis Z';
	@override String ofLetters({required Object total}) => 'von ${total} Buchstaben';
	@override String get all => 'Jeder einzelne.';
	@override String missing({required Object letters}) => 'Es fehlen noch: ${letters}';
	@override String missingCount({required Object fmtCount}) => 'Noch ${fmtCount} Buchstaben zu finden';
	@override String get nextYear => 'Etwas zum Jagen fürs nächste Jahr';
}

// Path: wrapped.support
class _Translations$wrapped$support$de extends Translations$wrapped$support$en {
	_Translations$wrapped$support$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get weWantTo => 'Wir sagen';
	@override String get thankYou => 'Danke';
	@override String get trusting => 'dafür, dass du Ham2K all diese QSOs anvertraut hast!';
	@override String isSupporter({required Object year}) => 'und danke, dass du ${year} Unterstützer bist!';
	@override String get moreHelp => 'Aber wir können immer mehr Hilfe gebrauchen, um dieses Projekt am Laufen zu halten.';
	@override String get isSubscriber => 'und danke, dass du Abonnent bist!';
	@override String badgeToo({required Object year}) => 'Möchtest du auch das Abzeichen für ${year}?';
	@override String lastChance({required Object year}) => 'Das ist deine letzte Chance auf das Abzeichen für ${year}';
	@override String get openSource => 'Diese App ist kostenlos und Open Source.';
	@override String get relyOnYou => 'Wir sind auf die Unterstützung von Nutzern wie dir angewiesen, um dieses Projekt am Laufen zu halten!';
	@override String get sharingHelps => 'Heute nicht? Auch das Teilen deines Wrapped hilft.';
	@override String become({required Object year}) => 'Unterstützer ${year} werden';
	@override String get contributeMore => 'Mehr beitragen';
}

// Path: wrapped.notice
class _Translations$wrapped$notice$de extends Translations$wrapped$notice$en {
	_Translations$wrapped$notice$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zeit für einen Rückblick';
	@override String text({required Object year}) => 'auf dein ${year}';
	@override String get go => 'Los geht\'s!';
}

// Path: wrapped.settingsRow
class _Translations$wrapped$settingsRow$de extends Translations$wrapped$settingsRow$en {
	_Translations$wrapped$settingsRow$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => '${year} Wrapped';
	@override String get description => 'Dein Jahr im Amateurfunk!';
}

// Path: home.logs.unreadable
class _Translations$home$logs$unreadable$de extends Translations$home$logs$unreadable$en {
	_Translations$home$logs$unreadable$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String banner({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} QSO in diesem Log konnte nicht gelesen werden',
		other: '${n} QSOs in diesem Log konnten nicht gelesen werden',
	);
	@override String exportRefused({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} QSO in diesem Log konnte nicht gelesen werden und würde in einem Export fehlen',
		other: '${n} QSOs in diesem Log konnten nicht gelesen werden und würden in einem Export fehlen',
	);
	@override String get details => 'Details…';
	@override String get title => 'Nicht lesbare QSOs';
	@override String get intro => 'Diese QSOs sind auf diesem Gerät gespeichert, aber ihre Daten sind beschädigt, daher lässt das Log sie aus. Kopiere die Details, um sie mit einer Support-Anfrage zu senden.';
	@override String notJson({required Object detail}) => 'Kein gültiges JSON: ${detail}';
	@override String notAnObject({required Object detail}) => 'Kein QSO-Datensatz: Die Daten sind JSON ${detail}';
	@override String operation({required Object title}) => 'Betrieb: ${title}';
	@override String get unknownOperation => 'Betrieb auf diesem Gerät nicht gefunden';
	@override String get operationLookupFailed => 'Betrieb konnte nicht ermittelt werden';
	@override String storedData({required Object count}) => 'Gespeicherte Daten (${count} Zeichen)';
	@override String get copied => 'Details in die Zwischenablage kopiert';
	@override String get notCopied => 'Details konnten nicht kopiert werden';
}

// Path: home.logs.sheet
class _Translations$home$logs$sheet$de extends Translations$home$logs$sheet$en {
	_Translations$home$logs$sheet$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get callsigns => 'Stations-Rufzeichen';
	@override String get groupBy => 'Gruppieren nach';
	@override String get period => 'Zeitraum';
}

// Path: home.logs.groupBy
class _Translations$home$logs$groupBy$de extends Translations$home$logs$groupBy$en {
	_Translations$home$logs$groupBy$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get none => 'Nicht gruppiert';
	@override String get date => 'Datum';
	@override String get dx => 'DX';
	@override String get unknownContinent => 'Unbekannter Kontinent';
	@override String get unknownEntity => 'Unbekannte Entität';
	@override String get unknownDate => 'Kein Datum';
}

// Path: home.logs.period
class _Translations$home$logs$period$de extends Translations$home$logs$period$en {
	_Translations$home$logs$period$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get thisMonth => 'Dieser Monat';
	@override String get last3Months => 'Letzte 3 Monate';
	@override String get thisYear => 'Dieses Jahr';
	@override String get lastYear => 'Letztes Jahr';
	@override String get allTime => 'Gesamter Zeitraum';
	@override String get custom => 'Benutzerdefinierter Zeitraum';
}

// Path: home.logs.periodTitle
class _Translations$home$logs$periodTitle$de extends Translations$home$logs$periodTitle$en {
	_Translations$home$logs$periodTitle$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String inSpan({required Object span}) => '(${span})';
	@override String get custom => 'Benutzerdefinierter Zeitraum';
}

// Path: home.logs.columns
class _Translations$home$logs$columns$de extends Translations$home$logs$columns$en {
	_Translations$home$logs$columns$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get date => 'Datum';
	@override String get time => 'Zeit';
	@override String get freq => 'Frequenz';
	@override String get mode => 'Modus';
	@override String get call => 'Rufzeichen';
	@override String get name => 'Name';
	@override String get station => 'Station';
	@override String get band => 'Band';
	@override String get sent => 'Ges.';
	@override String get rcvd => 'Empf.';
	@override String get grid => 'Grid';
	@override String get state => 'Staat';
	@override String get country => 'Land';
	@override String get refs => 'Refs';
	@override String get qsl => 'QSL';
}

// Path: home.logs.imports
class _Translations$home$logs$imports$de extends Translations$home$logs$imports$en {
	_Translations$home$logs$imports$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Importe';
	@override String get adif => 'ADIF importieren…';
	@override String get adifDescription => 'Die Kontakte einer ADIF-Datei zu deinen Logs hinzufügen';
	@override String get pullSection => 'Von Diensten abrufen';
	@override String pullFrom({required Object service, required Object destination}) => '${service} · ${destination}';
	@override String lastPulled({required Object date}) => 'Zuletzt abgerufen: ${date}';
	@override String get neverPulled => 'Noch nie abgerufen: Der erste Abruf holt alles';
	@override String get pullEverything => 'Alles abrufen';
	@override String pulling({required Object service}) => 'Rufe von ${service} ab…';
	@override String pullFailed({required Object service, required Object error}) => 'Von ${service} konnte nicht abgerufen werden: ${error}';
	@override String get pullsUnavailable => 'Dienste sind gerade nicht verfügbar';
}

// Path: home.logs.qsl
class _Translations$home$logs$qsl$de extends Translations$home$logs$qsl$en {
	_Translations$home$logs$qsl$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get lotw => 'LoTW';
	@override String get card => 'QSL-Karte';
	@override String get qrz => 'QRZ.com';
	@override String get eqsl => 'eQSL';
	@override String get clublog => 'Club Log';
}

// Path: home.logs.panels
class _Translations$home$logs$panels$de extends Translations$home$logs$panels$en {
	_Translations$home$logs$panels$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get qsos => 'QSO-Log';
	@override String get qsosDescription => 'Die QSOs des ausgewählten Rufzeichens, über alle Betriebe hinweg.';
	@override String get info => 'Info';
	@override String get infoDescription => 'Gesamtzahl der QSOs oder die Rufzeichenabfrage des ausgewählten QSOs.';
	@override String get map => 'Karte';
	@override String get mapDescription => 'Der Standort des ausgewählten QSOs.';
}

// Path: home.logs.import
class _Translations$home$logs$import$de extends Translations$home$logs$import$en {
	_Translations$home$logs$import$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String fileCallsigns({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Rufzeichen: ${calls}',
		other: 'Rufzeichen: ${calls}',
	);
	@override String get noStationCall => 'Kein Stations-Rufzeichen';
	@override String date({required Object date}) => 'Datum: ${date}';
	@override String dateRange({required Object range}) => 'Zeitraum: ${range}';
	@override String get skippedOne => '1 Datensatz konnte nicht gelesen werden';
	@override String skippedOther({required Object count}) => '${count} Datensätze konnten nicht gelesen werden';
	@override String get readingTitle => 'Lese ADIF-Datei…';
	@override String get parsingTitle => 'Verarbeite Datensätze…';
	@override String get comparingTitle => 'Vergleiche mit früheren Importen…';
	@override String get checkingTitle => 'Suche nach Duplikaten…';
	@override String get importingTitle => 'Importiere QSOs…';
	@override String readingDetail({required Object kb}) => '${kb} kB';
	@override String checkingDetail({required Object done, required Object total}) => '${done} von ${total} geprüft';
	@override String parsingDetail({required Object done, required Object total}) => '${done} von ${total} kB';
	@override String comparingDetail({required Object done, required Object total}) => '${done} von ${total} verglichen';
	@override String importingDetail({required Object imported, required Object total}) => '${imported} von ${total} importiert';
}

// Path: home.logs.review
class _Translations$home$logs$review$de extends Translations$home$logs$review$en {
	_Translations$home$logs$review$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get sheet => 'Prüflisten';
	@override String get title => 'Prüfung';
	@override String get column => 'Problem';
	@override String count({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} QSO zu prüfen',
		other: '${n} QSOs zu prüfen',
	);
	@override String get pin => 'Für später behalten';
	@override String get unpin => 'Nicht mehr behalten';
	@override String get dismissAll => 'Alle ausblenden';
	@override String get close => 'Zurück zum Log';
	@override String get dismiss => 'Ausblenden';
	@override String get restore => 'Wiederherstellen';
	@override String get edited => 'Seitdem bearbeitet';
	@override String get empty => 'Hier gibt es nichts mehr zu prüfen';
	@override String get gone => 'Diese Prüfliste gibt es nicht mehr';
}

// Path: operation.layout.layouts
class _Translations$operation$layout$layouts$de extends Translations$operation$layout$layouts$en {
	_Translations$operation$layout$layouts$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get defaultName => 'Standard';
	@override String untitledName({required Object number}) => 'Layout ${number}';
	@override String switcherLabel({required Object name}) => 'Layout: ${name}';
	@override String get menuNew => 'Neu…';
	@override String get menuExport => 'Exportieren…';
	@override String get menuImport => 'Import…';
	@override String get menuTitle => 'Layouts';
	@override String get newTitle => 'Neues Layout';
	@override String get editTitle => 'Layout bearbeiten';
	@override String get edit => 'Bearbeiten';
	@override String get duplicateCurrent => 'Aktuelles Layout duplizieren';
	@override String get startFromDefault => 'Mit dem Standard-Layout beginnen';
	@override String get nameLabel => 'Name';
	@override String get descriptionLabel => 'Beschreibung';
	@override String get create => 'Erstellen';
	@override String leaveEditTitle({required Object name}) => 'Änderungen an „${name}“ speichern?';
	@override String get leaveEditBody => 'Dieses Layout enthält Änderungen, die du noch nicht gespeichert hast.';
	@override String get discard => 'Verwerfen';
	@override String get deleteTitle => 'Dieses Layout löschen?';
	@override String deleteBody({required Object name}) => 'Bist du sicher, dass du das Layout „${name}“ löschen möchtest?';
	@override String get exportTitle => 'Layout exportieren';
	@override String get exportPick => 'Zu exportierende Panels';
	@override String get tabSet => 'Tab-Gruppe';
	@override String get exportAction => 'Exportieren';
	@override String exported({required Object location}) => 'Layout unter ${location} gespeichert';
	@override String exportFailed({required Object error}) => 'Layout konnte nicht exportiert werden: ${error}';
	@override String get importTitle => 'Layout importieren';
	@override String importFromOtherView({required Object view}) => 'Für die Ansicht „${view}“ erstellt: Panels, die es nur in dieser Ansicht gibt, werden weggelassen.';
	@override String get viewHome => 'Start';
	@override String get viewOperation => 'Betrieb';
	@override String get viewLogs => 'Logs';
	@override String get viewChase => 'Jagd';
	@override String get importAsNew => 'Als neues Layout';
	@override String get importReplace => 'Anstelle dieses Layouts';
	@override String get importAdd => 'Zusätzlich zu diesem Layout';
	@override String get importAddHint => 'Die Panels kommen in eine neue Spalte rechts.';
	@override String get importPick => 'Zu importierende Panels';
	@override String get importReplaceSettings => 'Einstellungen der hier bereits eingerichteten Panels ersetzen';
	@override String get importAction => 'Import';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename} ist kein Layout, das diese App lesen kann: ${problem}';
	@override String problemNotYaml({required Object line}) => 'der Text ist kein gültiges YAML (Zeile ${line})';
	@override String get problemNotLayoutFile => 'es ist keine Ham2K-Layout-Datei';
	@override String get problemNewerVersion => 'es wurde von einer neueren Version der App geschrieben';
	@override String get problemNoArrangement => 'es enthält keine Anordnung';
	@override String get problemMalformed => 'ein Teil davon entspricht nicht dem Layout-Format';
	@override String get problemTooLarge => 'es ist zu groß';
	@override String importPickerFailed({required Object error}) => 'Datei konnte nicht geöffnet werden: ${error}';
	@override String importFailed({required Object error}) => 'Layout konnte nicht importiert werden: ${error}';
	@override String duplicateFailed({required Object error}) => 'Layout konnte nicht kopiert werden: ${error}';
	@override String get importNothing => 'Kein Panel ausgewählt, daher wurde nichts importiert.';
	@override String importSkipped({required Object panels}) => 'Weggelassen: ${panels}';
	@override String importKeptPinned({required Object panels}) => '${panels} beibehalten: Die Anordnung für kleine Bildschirme kommt nicht ohne aus.';
	@override String get notOffered => 'In dieser Ansicht nicht verfügbar';
	@override String get alreadyPlaced => 'Bereits in diesem Layout';
	@override String needsExtension({required Object name}) => 'Benötigt ${name}';
	@override String get listRecoveredTitle => 'Layout-Namen konnten nicht gelesen werden';
	@override String get listRecoveredBody => 'Die Layout-Liste dieser Ansicht konnte nicht gelesen werden. Alle Layouts sind noch da, nummeriert statt benannt.';
}

// Path: operation.layout.panels
class _Translations$operation$layout$panels$de extends Translations$operation$layout$panels$en {
	_Translations$operation$layout$panels$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get loggingDescription => 'Das Log und die Eingabefelder';
	@override String get infoDescription => 'Was wir über die Gegenstation wissen';
	@override String get infoTheme => 'Design';
	@override String get infoThemeApp => 'Automatisch';
	@override String get infoThemeGray => 'Grau';
	@override String get infoThemeMuted => 'Gedeckt';
	@override String get infoThemeContrast => 'Kontrast';
	@override String get infoThemeTeal => 'Petrol';
	@override String get infoChecklistStyle => 'Checklistenstil';
	@override String get infoHighlightPending => 'Ausstehende hervorheben';
	@override String get infoHighlightWorked => 'Gearbeitete hervorheben';
	@override String get spotsDescription => 'Spots aus den Clustern und Aktivitätsprogrammen';
	@override String get mapDescription => 'Wo die Kontakte sind';
	@override String get summariesDescription => 'Statistiken und Punkte des Betriebs, in den Abschnitten und der Reihenfolge deiner Wahl';
	@override String get summariesSections => 'Abschnitte und Reihenfolge';
	@override String get summariesDays => 'Pro Tag';
	@override String get summariesReset => 'Liste zurücksetzen';
	@override String get summariesAllHidden => 'Alle Abschnitte sind ausgeblendet. Wähle in den Einstellungen dieses Panels, welche angezeigt werden.';
	@override String get clockDescription => 'Eine Uhr in beliebiger Zeitzone';
	@override String get clockFace => 'Anzeige';
	@override String get clockFaceLcd => 'LCD';
	@override String get clockFaceAnalog => 'Analog';
	@override String get clockZone => 'Zeitzone';
	@override String get clockZoneUtc => 'UTC';
	@override String get clockZoneDevice => 'Dieses Gerät';
	@override String get clockShowSeconds => 'Sekunden anzeigen';
	@override String get weatherDescription => 'Das Wetter jetzt und in den nächsten acht Stunden, dort, wo du funkst';
	@override String get weatherUseOperationLocation => 'Standort des Betriebs verwenden';
	@override String get weatherLocation => 'Standort';
	@override String get weatherLocationDescription => 'Ein Grid (FN31pr) oder Breite,Länge. Wird ignoriert, solange „Standort des Betriebs verwenden“ aktiviert ist.';
	@override String get weatherNoLocation => 'Kein Standort gesetzt. Gib diesem Panel in seinen Einstellungen einen Standort oder platziere es in einem Betrieb, der einen hat.';
	@override String weatherBadLocation({required Object location}) => 'Der Standort ${location} konnte nicht gelesen werden. Verwende einen Grid wie FN31pr oder 42.36,-71.06.';
	@override String get weatherUnreachable => 'Open-Meteo nicht erreichbar – kein Netzwerk? Neuer Versuch in Kürze.';
	@override String get weatherUnreadable => 'Open-Meteo hat geantwortet, aber nichts Lesbares geliefert. Neuer Versuch in Kürze.';
	@override String weatherGusts({required Object speed}) => 'Böen ${speed}';
	@override String get panelAgeNow => 'gerade eben';
	@override String panelAgeMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'vor ${count} min',
		other: 'vor ${count} min',
	);
	@override String panelAgeHours({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'vor ${count} h',
		other: 'vor ${count} h',
	);
	@override late final _Translations$operation$layout$panels$weatherConditions$de weatherConditions = _Translations$operation$layout$panels$weatherConditions$de._(_root);
	@override String get websiteDescription => 'Eine Webseite deiner Wahl in einem Bereich';
	@override String get websiteUrl => 'Adresse';
	@override String get websiteRefresh => 'Aktualisieren';
	@override String get websiteRefreshNever => 'Nie';
	@override String get websiteRefresh1 => 'Jede Minute';
	@override String get websiteRefresh5 => 'Alle 5 Minuten';
	@override String get websiteRefresh15 => 'Alle 15 Minuten';
	@override String get websiteTitle => 'Panel-Name';
	@override String get websiteRefreshNow => 'Jetzt aktualisieren';
	@override String get websiteNoUrl => 'Noch keine Adresse. Öffne die Einstellungen dieses Panels, um eine Seite auszuwählen.';
	@override String get websiteBadUrl => 'Das sieht nicht wie eine Webadresse aus. Sie muss mit https:// beginnen';
	@override String get websiteNotHttps => 'Hier können nur https://-Adressen angezeigt werden.';
	@override String get websiteUnsupported => 'Webseiten können auf diesem System nicht in einem Panel angezeigt werden.';
	@override String get websiteOpenExternally => 'Im Browser öffnen';
	@override String websiteLoadFailed({required Object reason}) => 'Seite konnte nicht geladen werden: ${reason}';
	@override String websiteBack({required Object site}) => 'Zurück zu ${site}';
	@override String get remoteScreenDescription => 'Ein Bildschirm, eine App oder ein Fenster, geteilt von einem anderen deiner Geräte.';
	@override String get remoteScreenTarget => 'Bildschirm';
	@override String get remoteScreenChoose => 'Bildschirm wählen…';
	@override String get remoteScreenPickerTitle => 'Geteilte Bildschirme';
	@override String get remoteScreenPickerEmpty => 'Keines deiner Geräte teilt einen Bildschirm. Schalte auf dem Gerät, das du sehen möchtest, unter Einstellungen → Andere Geräte die Option „Bildschirme und Fenster teilen“ ein.';
	@override String get remoteScreenUnset => 'Kein Bildschirm gewählt. Öffne die Einstellungen dieses Panels, um einen auszuwählen, den deine anderen Geräte teilen.';
	@override String get remoteScreenConnecting => 'Verbinde…';
	@override String get remoteScreenPeerAway => 'Dieses Gerät ist gerade nicht verbunden.';
	@override String get remoteScreenNotOffered => 'Dieses Gerät teilt diesen Bildschirm nicht mehr.';
	@override String get remoteScreenNoListener => 'Dieses Gerät kann keine Verbindungen annehmen – prüfe seine Firewall.';
	@override String get remoteScreenNoLan => 'Bildschirme werden nur über das lokale Netzwerk geteilt, nicht über Bluetooth.';
	@override String get remoteScreenRefused => 'Dieses Gerät hat das Teilen dieses Bildschirms abgelehnt.';
	@override String get remoteScreenAdjust => 'Ansicht anpassen';
	@override String get remoteScreenDetail => 'Detailgrad';
	@override String get remoteScreenDetailStandard => 'Standard';
	@override String get remoteScreenDetailHigh => 'Hoch';
	@override String get remoteScreenDetailMaximum => 'Maximal';
	@override String get remoteScreenAdjustDone => 'OK';
	@override String get remoteScreenZoomIn => 'Vergrößern';
	@override String get remoteScreenZoomOut => 'Verkleinern';
	@override String get remoteScreenStopped => 'Dieser Bildschirm oder dieses Fenster wird nicht mehr angezeigt.';
	@override String get remoteScreenCaptureFailed => 'Dieses Gerät konnte diesen Bildschirm nicht aufnehmen – evtl. fehlt ihm die Berechtigung für Bildschirmaufnahmen.';
	@override String get remoteScreenNoAnswer => 'Dieses Gerät hat nicht geantwortet. Möglicherweise ist das Teilen von Bildschirmen dort nicht eingeschaltet.';
	@override String get remoteScreenNoMedia => 'Für das Bild konnte keine Verbindung geöffnet werden. Prüfe die Firewall auf diesem Gerät.';
	@override String get remoteScreenWrongAddress => 'Dieses Gerät hat die Verbindung für das Bild abgelehnt, weil sie von einer anderen Netzwerkadresse kam. Wenn dieses Gerät in mehr als einem Netzwerk ist, verwende nur eines.';
	@override String get solarDescription => 'Solare und geomagnetische Bedingungen, mit Ausbreitung pro Band';
	@override String get solarUnreachable => 'hamqsl.com nicht erreichbar – kein Netzwerk? Neuer Versuch in Kürze.';
	@override String get solarUnreadable => 'hamqsl.com hat geantwortet, aber keine verwendbaren Werte geliefert. Neuer Versuch in Kürze.';
	@override String get solarAIndex => 'A';
	@override String get solarKIndex => 'Kp';
	@override String get solarBandDay => 'Tag';
	@override String get solarBandNight => 'Nacht';
	@override String get solarBandGood => 'Gut';
	@override String get solarBandFair => 'Mäßig';
	@override String get solarBandPoor => 'Schlecht';
	@override String solarSources({required Object primary, required Object secondary}) => 'Quellen: ${primary}, ${secondary}';
	@override String get remoteScreenDegraded => 'Die Verbindung hat Mühe – Frames werden übersprungen.';
	@override String get remoteScreenStalled => 'Es kommen keine Frames mehr durch – diese Verbindung ist evtl. zu langsam.';
	@override String get radioDescription => 'Die Frontplatte eines Funkgeräts – Frequenz, Modus und Leistung, per CAT-Steuerung';
	@override String get radioStyle => 'Stil';
	@override String get radioStyleLcd => 'LCD';
	@override String get radioStyleModern => 'Modern';
	@override String get radioRadio => 'Funkgerät';
	@override String radioAutoNamed({required Object name}) => 'VFO A – ${name}';
	@override String get radioAutoNone => 'VFO A – kein Funkgerät festgelegt';
	@override String get radioNoRadio => 'Kein Funkgerät zum Anzeigen. Wähle eines in den Einstellungen dieses Panels oder füge eines unter Stationskonfiguration hinzu.';
	@override String get radioNotConfigured => 'Dieses Funkgerät ist noch nicht konfiguriert. Wähle seinen Port oder seine Adresse unter Stationskonfiguration.';
	@override String get radioNoFrequency => '—';
	@override String get radioOff => 'Funkgerät nicht verbunden';
	@override String get radioWatts => 'W';
	@override String get radioConnect => 'Dieses Funkgerät verbinden';
	@override String get radioDisconnect => 'Dieses Funkgerät trennen';
	@override String get radioStopConnecting => 'Verbindungsaufbau zu diesem Funkgerät abbrechen';
	@override String get radioStale => 'KEINE DATEN';
	@override String get radioTransmitting => 'TX';
	@override String get radioSwr => 'SWR';
	@override String get radioAlc => 'ALC';
	@override String get radioComp => 'COMP';
	@override String get radioVolts => 'V';
	@override String get radioSwrHigh => 'hohes SWR';
	@override String get rotatorNoRotator => 'Kein Rotor zum Anzeigen. Wähle einen in den Einstellungen dieses Panels oder füge einen unter Stationskonfiguration hinzu.';
	@override String get rotatorNoLocation => 'Kein Standort, auf den die Karte zentriert werden kann. Lege einen in den Einstellungen dieses Panels fest.';
	@override String get rotatorDisconnected => 'nicht verbunden';
	@override String get rotatorNoReading => '—';
	@override String get rotatorNotResponding => 'antwortet nicht';
	@override String get rotatorResetView => 'Wieder die ganze Karte anzeigen';
	@override String get mapResetView => 'Zurück zur eigenen Ansicht des Panels';
	@override String rotatorElevation({required Object degrees}) => '${degrees}° El';
	@override String get rotatorNorth => 'N';
	@override String get rotatorEast => 'O';
	@override String get rotatorSouth => 'S';
	@override String get rotatorWest => 'W';
}

// Path: operation.export.compactFileNames
class _Translations$operation$export$compactFileNames$de extends Translations$operation$export$compactFileNames$en {
	_Translations$operation$export$compactFileNames$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Verwende kompakte Dateinamen';
	@override String get descriptionOn => 'Kurze Namen für Upload-Programme, z.B. N0CALL@US-1234-20260727.adi';
	@override String get descriptionOff => 'Lesbare Namen, z.B. 2026-07-27 N0CALL at US-1234.adi';
}

// Path: operation.export.includePrivateData
class _Translations$operation$export$includePrivateData$de extends Translations$operation$export$includePrivateData$en {
	_Translations$operation$export$includePrivateData$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Private Daten einbeziehen';
	@override String get descriptionOn => 'Namen, Adressen, E-Mails, Grids und Notizen werden einbezogen';
	@override String get descriptionOff => 'Namen, Adressen, E-Mails, Grids und Notizen werden weggelassen';
	@override String get note => 'Der vollständige ADIF-Export enthält immer alles';
}

// Path: operation.export.stash
class _Translations$operation$export$stash$de extends Translations$operation$export$stash$en {
	_Translations$operation$export$stash$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get needsEmailTitle => 'Füge zuerst eine E-Mail-Adresse hinzu';
	@override String get needsEmailBody => 'Ham2K File Stash sendet deine Dateien an die E-Mail-Adresse deines LoFi-Kontos, und mit ihr meldest du dich auf stash.ham2k.net an. Dein Konto hat noch keine bestätigte Adresse – füge sie unter Einstellungen › Cloud-Sync hinzu.';
	@override String get openSyncSettings => 'Cloud-Sync öffnen';
	@override String get replaceTitle => 'Letzter Stash wird ersetzt';
	@override String replaceBody({required Object name}) => 'Du hast „${name}“ vor weniger als 6 Stunden gesendet und es wurde noch nicht heruntergeladen. Kostenlose Konten behalten immer nur einen Stash, daher wird er beim Senden jetzt ersetzt.';
	@override String get replaceConfirm => 'Trotzdem senden';
	@override String get failedTitle => 'Senden an Ham2K File Stash fehlgeschlagen';
	@override String get sentTitle => 'An Ham2K File Stash gesendet';
	@override String retrieve({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Du kannst diese Datei abrufen, indem du **[stash.ham2k.net](https://stash.ham2k.net)** in einem beliebigen Browser aufrufst.',
		other: 'Du kannst diese Dateien abrufen, indem du **[stash.ham2k.net](https://stash.ham2k.net)** in einem beliebigen Browser aufrufst.',
	);
	@override String get mayHaveArrived => 'Keine Antwort vom Stash – die Datei ist vielleicht trotzdem angekommen. Prüfe stash.ham2k.net, bevor du erneut sendest';
	@override String get notSent => 'nicht gesendet';
	@override String notArrived({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: 'Diese Datei ist nicht angekommen:',
		other: 'Diese ${n} Dateien sind nicht angekommen:',
	);
	@override String get emailOffer => 'Oder wir können dir der Einfachheit halber eine E-Mail mit einem direkten Link senden.';
	@override String get emailMe => 'Link per E-Mail senden';
	@override String get emailSent => 'Wir haben dir einen Download-Link per E-Mail gesendet.';
	@override String emailFailed({required Object error}) => 'E-Mail konnte nicht gesendet werden: ${error}';
	@override String get freeTier => 'Kostenlose Konten können immer nur einen Stash gleichzeitig behalten. Abonnenten können so viele behalten, wie sie möchten.';
	@override String sentStatus({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} Datei an Ham2K File Stash gesendet (stash.ham2k.net)',
		other: '${n} Dateien an Ham2K File Stash gesendet (stash.ham2k.net)',
	);
}

// Path: operation.export.push
class _Translations$operation$export$push$de extends Translations$operation$export$push$en {
	_Translations$operation$export$push$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sync & Übertragung an Dienste';
	@override String get pushOnlyTitle => 'An Dienste übertragen';
	@override String toSend({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} QSO zu senden',
		other: '${n} QSOs zu senden',
	);
	@override String toDelete({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} zu entfernen',
		other: '${n} zu entfernen',
	);
	@override String toSendTo({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} QSO an ${destination} zu senden',
		other: '${n} QSOs an ${destination} zu senden',
	);
	@override String allSent({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} QSO gesendet',
		other: 'Alle ${n} QSOs gesendet',
	);
	@override String allSentTo({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} QSO an ${destination} gesendet',
		other: 'Alle ${n} QSOs an ${destination} gesendet',
	);
	@override String sentSoFar({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} QSO gesendet',
		other: '${n} QSOs gesendet',
	);
	@override String get nothingToSend => 'Nichts zu senden';
	@override String get done => 'Fertig';
	@override String pending({required Object count}) => '${count} ausstehend';
	@override String completed({required Object count}) => '${count} abgeschlossen';
	@override String get button => 'Übertragen';
	@override String buttonFor({required Object name}) => 'Übertragen: ${name}';
	@override String progress({required Object done, required Object total}) => 'Übertrage ${done} von ${total}…';
	@override String failed({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count,
		one: '${n} fehlgeschlagen: ${error}',
		other: '${n} fehlgeschlagen, der erste Fehler: ${error}',
	);
	@override String pushFailed({required Object error}) => 'Übertragung fehlgeschlagen: ${error}';
	@override String get timedOut => 'Der Dienst hat zu lange für die Antwort gebraucht, daher wurde die Übertragung abgebrochen. Übertrage erneut, um sie abzuschließen.';
	@override String loadFailed({required Object error}) => 'Dienste konnten nicht überprüft werden: ${error}';
	@override String get checkFailed => 'Überprüfung fehlgeschlagen';
	@override String get review => 'Prüfen';
	@override String reviewFor({required Object name}) => 'QSOs prüfen, die ${name} nicht angenommen hat';
	@override String get reviewNotKept => 'Aus unerwarteten Gründen konnte die Prüfliste der Fehler und anderen Probleme nicht erstellt werden. Übertrage erneut, um es noch einmal zu versuchen.';
}

// Path: operation.spots.continents
class _Translations$operation$spots$continents$de extends Translations$operation$spots$continents$en {
	_Translations$operation$spots$continents$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get af => 'Afrika';
	@override String get as => 'Asien';
	@override String get eu => 'Europa';
	@override String get na => 'Nordamerika';
	@override String get oc => 'Ozeanien';
	@override String get sa => 'Südamerika';
	@override String get an => 'Antarktis';
}

// Path: operation.spots.filters
class _Translations$operation$spots$filters$de extends Translations$operation$spots$filters$en {
	_Translations$operation$spots$filters$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Spots filtern';
	@override String get band => 'Band';
	@override String get mode => 'Modus';
	@override String get age => 'Alter';
	@override String get sources => 'Quellen';
	@override String get continent => 'Kontinent';
	@override String get sorting => 'Sortierung';
	@override String get sortByTime => 'Spot-Zeit';
	@override String get sortByFrequency => 'Frequenz';
	@override String get sortByWanted => 'Meistgesucht';
	@override String get groupByBand => 'Nach Band gruppieren';
	@override String get groupCallsWithNotes => 'Rufzeichen mit Notizen gruppieren';
	@override String get alertingOnly => 'Nur Spots mit Alarm';
	@override String get sourceNoReply => 'Keine Antwort';
	@override String get sourceError => 'Fehler';
	@override String get sourceLocal => 'Hier eingegeben';
}

// Path: operation.spots.logConflict
class _Translations$operation$spots$logConflict$de extends Translations$operation$spots$logConflict$en {
	_Translations$operation$spots$logConflict$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Logging-Panel ist belegt';
	@override String get editingBody => 'Du bearbeitest gerade einen geloggten Kontakt. Stattdessen diesen Spot loggen oder zurückgehen und die Bearbeitung abschließen?';
	@override String get composingBody => 'Du hast begonnen, einen Kontakt einzugeben. Stattdessen diesen Spot loggen oder zurückgehen und die Eingabe abschließen?';
	@override String get goBack => 'Zurück';
	@override String get clearAndLog => 'Eingabe löschen und Spot loggen';
}

// Path: settings.logging.leftieMode
class _Translations$settings$logging$leftieMode$de extends Translations$settings$logging$leftieMode$en {
	_Translations$settings$logging$leftieMode$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Linkshänder-Modus';
	@override String get descriptionOn => 'Das Layout für Linkshänder wird verwendet';
	@override String get descriptionOff => 'Das Layout für Rechtshänder wird verwendet';
}

// Path: settings.logging.countryFlags
class _Translations$settings$logging$countryFlags$de extends Translations$settings$logging$countryFlags$en {
	_Translations$settings$logging$countryFlags$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Länderflaggen';
	@override String get dx => 'Nur für DX-Kontakte anzeigen';
	@override String get all => 'Flaggen für alle Kontakte anzeigen';
	@override String get none => 'Keine Flaggen anzeigen';
}

// Path: settings.logging.countryFlagsDescription
class _Translations$settings$logging$countryFlagsDescription$de extends Translations$settings$logging$countryFlagsDescription$en {
	_Translations$settings$logging$countryFlagsDescription$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get dx => 'Flaggen werden nur für DX-Kontakte angezeigt';
	@override String get all => 'Flaggen werden für alle Kontakte angezeigt';
	@override String get none => 'Es werden keine Flaggen angezeigt';
}

// Path: settings.logging.suggestDefaultOperator
class _Translations$settings$logging$suggestDefaultOperator$de extends Translations$settings$logging$suggestDefaultOperator$en {
	_Translations$settings$logging$suggestDefaultOperator$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Operator vorschlagen';
	@override String get descriptionOn => 'Dein Rufzeichen wird als Operator vorgeschlagen, wenn ein Betrieb unter einem anderen Stations-Rufzeichen läuft';
	@override String get descriptionOff => 'Der Operator bleibt leer, solange du ihn nicht ausfüllst';
}

// Path: settings.logging.showBearing
class _Translations$settings$logging$showBearing$de extends Translations$settings$logging$showBearing$en {
	_Translations$settings$logging$showBearing$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Peilung anzeigen';
	@override String get descriptionOn => 'Geschätzte Peilung zur Station wird angezeigt';
	@override String get descriptionOff => 'Peilungsinformationen werden nicht angezeigt';
}

// Path: settings.logging.showReverseBearing
class _Translations$settings$logging$showReverseBearing$de extends Translations$settings$logging$showReverseBearing$en {
	_Translations$settings$logging$showReverseBearing$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Auch Gegenpeilung anzeigen';
	@override String get descriptionOn => 'Peilung von der Station wird ebenfalls angezeigt, als „45° / 225°“';
	@override String get descriptionOff => 'Nur die Peilung zur Station wird angezeigt';
}

// Path: settings.logging.swapLoggingFields
class _Translations$settings$logging$swapLoggingFields$de extends Translations$settings$logging$swapLoggingFields$en {
	_Translations$settings$logging$swapLoggingFields$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Logging-Felder tauschen';
	@override String get oursFirst => 'Unsere zuerst';
	@override String get theirsFirst => 'Deren zuerst';
	@override String get byStyle => 'Nach Run / S&P';
}

// Path: settings.logging.swapLoggingFieldsDescription
class _Translations$settings$logging$swapLoggingFieldsDescription$de extends Translations$settings$logging$swapLoggingFieldsDescription$en {
	_Translations$settings$logging$swapLoggingFieldsDescription$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get oursFirst => 'Unsere Felder werden immer zuerst angezeigt';
	@override String get theirsFirst => 'Deren Felder werden immer zuerst angezeigt';
	@override String get byStyle => 'Im S&P-Betrieb werden deren Felder zuerst angezeigt';
}

// Path: settings.logging.trackOpStyle
class _Translations$settings$logging$trackOpStyle$de extends Translations$settings$logging$trackOpStyle$en {
	_Translations$settings$logging$trackOpStyle$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Betriebsstil Run / S&P erfassen';
	@override String get never => 'Nie';
	@override String get keyer => 'Bei Verwendung eines Keyers';
	@override String get always => 'Immer';
}

// Path: settings.logging.trackOpStyleDescription
class _Translations$settings$logging$trackOpStyleDescription$de extends Translations$settings$logging$trackOpStyleDescription$en {
	_Translations$settings$logging$trackOpStyleDescription$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get never => 'Es wird nicht erfasst, ob du im Run- oder im S&P-Betrieb arbeitest';
	@override String get keyer => 'Der Betriebsstil wird erfasst, sobald du in einem Betrieb eine Keyer-Nachricht sendest oder selbst Run oder S&P wählst';
	@override String get always => 'Es wird erfasst, ob du im Run- oder im S&P-Betrieb arbeitest, und bei jedem Kontakt vermerkt';
}

// Path: settings.logging.alwaysShowStyle
class _Translations$settings$logging$alwaysShowStyle$de extends Translations$settings$logging$alwaysShowStyle$en {
	_Translations$settings$logging$alwaysShowStyle$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Run/S&P-Indikator immer anzeigen';
	@override String get descriptionOn => 'Wird im Run- und im S&P-Betrieb angezeigt';
	@override String get descriptionOff => 'Wird nur im Run-Betrieb angezeigt';
}

// Path: settings.logging.autoAdvanceFields
class _Translations$settings$logging$autoAdvanceFields$de extends Translations$settings$logging$autoAdvanceFields$en {
	_Translations$settings$logging$autoAdvanceFields$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Felder automatisch weiterschalten';
	@override String get description => 'Springt automatisch zum nächsten Feld, sobald der Wert vollständig eingegeben ist, nur bei manchen Feldern (mit * markiert)';
}

// Path: settings.logging.defaultReport
class _Translations$settings$logging$defaultReport$de extends Translations$settings$logging$defaultReport$en {
	_Translations$settings$logging$defaultReport$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Standard-Rapport – Phone';
	@override String get description => 'Wird verwendet, wenn „Ges.“ oder „Empf.“ bei SSB, FM oder AM leer bleibt';
}

// Path: settings.logging.defaultReportCW
class _Translations$settings$logging$defaultReportCW$de extends Translations$settings$logging$defaultReportCW$en {
	_Translations$settings$logging$defaultReportCW$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Standard-Rapport – CW und Digital';
	@override String get description => 'Wird verwendet, wenn „Ges.“ oder „Empf.“ bei CW, RTTY und anderen Digitalmodi leer bleibt';
}

// Path: settings.logging.defaultReportFT8
class _Translations$settings$logging$defaultReportFT8$de extends Translations$settings$logging$defaultReportFT8$en {
	_Translations$settings$logging$defaultReportFT8$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Standard-Rapport – FT8 und Weak-Signal-Modi';
	@override String get description => 'Wird verwendet, wenn „Ges.“ oder „Empf.“ bei FT8, FT4, JS8, Q65 und den JT-Modi leer bleibt';
}

// Path: settings.logging.numbersRow
class _Translations$settings$logging$numbersRow$de extends Translations$settings$logging$numbersRow$en {
	_Translations$settings$logging$numbersRow$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zahlenreihe';
	@override String get description => 'Zeigt beim Loggen eine Reihe Zifferntasten über der Tastatur an';
}

// Path: settings.logging.numbersRowExtra
class _Translations$settings$logging$numbersRowExtra$de extends Translations$settings$logging$numbersRowExtra$en {
	_Translations$settings$logging$numbersRowExtra$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Schrägstrich- und Punkttaste';
	@override String get description => 'Fügt eine kontextabhängige Taste hinzu: „/“ für Rufzeichen, „.“ für Zahlen';
}

// Path: settings.logging.numbersRowVibrate
class _Translations$settings$logging$numbersRowVibrate$de extends Translations$settings$logging$numbersRowVibrate$en {
	_Translations$settings$logging$numbersRowVibrate$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bei Tastendruck vibrieren';
	@override String get description => 'Haptisches Feedback, wenn du auf eine Zifferntaste tippst';
}

// Path: settings.catServer.protocolOpts
class _Translations$settings$catServer$protocolOpts$de extends Translations$settings$catServer$protocolOpts$en {
	_Translations$settings$catServer$protocolOpts$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get off => 'Deaktiviert';
	@override String get rigctld => 'Hamlib rigctld';
	@override String get flrig => 'flrig';
	@override String get hrd => 'Ham Radio Deluxe®';
	@override String get n3fjp => 'N3FJP';
}

// Path: settings.cluster.errors
class _Translations$settings$cluster$errors$de extends Translations$settings$cluster$errors$en {
	_Translations$settings$cluster$errors$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get noCall => 'kein Operator-Rufzeichen zum Anmelden';
	@override String get connectFailed => 'der Knoten konnte nicht erreicht werden';
	@override String get needsPassword => 'der Knoten verlangt ein Passwort, und es ist keines gespeichert';
	@override String get loginFailed => 'der Knoten hat die Anmeldung nicht akzeptiert';
	@override String get disconnected => 'der Knoten hat die Verbindung beendet';
	@override String get timeout => 'der Knoten hat nicht geantwortet';
	@override String get off => '„Mit Cluster verbinden“ ist aus';
}

// Path: settings.radio.units
class _Translations$settings$radio$units$de extends Translations$settings$radio$units$en {
	_Translations$settings$radio$units$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get ms => 'ms';
	@override String get kHz => 'kHz';
	@override String get kHzPerSecond => 'kHz/s';
	@override String get hz => 'Hz';
}

// Path: settings.radio.pttKey
class _Translations$settings$radio$pttKey$de extends Translations$settings$radio$pttKey$en {
	_Translations$settings$radio$pttKey$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'PTT per Tastatur steuern';
	@override late final _Translations$settings$radio$pttKey$modes$de modes = _Translations$settings$radio$pttKey$modes$de._(_root);
	@override late final _Translations$settings$radio$pttKey$descriptions$de descriptions = _Translations$settings$radio$pttKey$descriptions$de._(_root);
	@override String get key => 'PTT-Taste';
	@override String get pill => 'TX';
	@override String get transmitting => 'Sendet';
}

// Path: settings.radio.smartVfoSnap
class _Translations$settings$radio$smartVfoSnap$de extends Translations$settings$radio$smartVfoSnap$en {
	_Translations$settings$radio$smartVfoSnap$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Intelligentes VFO-Einrasten';
	@override String get descriptionOn => 'Sobald du nicht mehr am Abstimmknopf drehst, wird die Frequenz auf einen sinnvollen Schritt gerundet. Nur in Phone-Modi.';
	@override String get descriptionOff => 'Die Frequenz bleibt genau dort, wo du sie eingestellt hast.';
}

// Path: settings.radio.snapDebounce
class _Translations$settings$radio$snapDebounce$de extends Translations$settings$radio$snapDebounce$en {
	_Translations$settings$radio$snapDebounce$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'VFO-Einrasten: Wartezeit';
	@override String get description => 'Wie lange der Abstimmknopf stillstehen muss, bevor die Frequenz gerundet wird. Kürzer wirkt unmittelbar; länger lässt Raum für langsames Drehen.';
}

// Path: settings.radio.snapLongMove
class _Translations$settings$radio$snapLongMove$de extends Translations$settings$radio$snapLongMove$en {
	_Translations$settings$radio$snapLongMove$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'VFO-Einrasten: Lange Bewegung';
	@override String get description => 'Drehst du mindestens so weit, wird die Frequenz auf ein ganzes kHz gerundet, egal wie langsam du zum Schluss gedreht hast.';
}

// Path: settings.radio.snapMinMove
class _Translations$settings$radio$snapMinMove$de extends Translations$settings$radio$snapMinMove$en {
	_Translations$settings$radio$snapMinMove$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'VFO-Einrasten: Kleinste Bewegung';
	@override String get description => 'Drehst du weniger weit, wird die Frequenz nicht gerundet, damit die Feinabstimmung unberührt bleibt.';
}

// Path: settings.radio.snapMinSpeed
class _Translations$settings$radio$snapMinSpeed$de extends Translations$settings$radio$snapMinSpeed$en {
	_Translations$settings$radio$snapMinSpeed$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'VFO-Einrasten: Langsamste Bewegung';
	@override String get description => 'Drehst du langsamer am Abstimmknopf, wird die Frequenz nicht gerundet, außer es war eine lange Bewegung.';
}

// Path: settings.radio.enterSends
class _Translations$settings$radio$enterSends$de extends Translations$settings$radio$enterSends$en {
	_Translations$settings$radio$enterSends$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get pillOff => 'ESM Aus';
	@override String get pillRun => 'ESM Run';
	@override String get pillSp => 'ESM S&P';
	@override String get field => 'Enter sendet Nachrichten';
	@override String get off => 'Aus';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
	@override String semantics({required Object state}) => 'Enter sendet Nachrichten: ${state}. Tippe, um zu ändern.';
}

// Path: settings.radio.keyerSpeed
class _Translations$settings$radio$keyerSpeed$de extends Translations$settings$radio$keyerSpeed$en {
	_Translations$settings$radio$keyerSpeed$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Keyer-Geschwindigkeit';
	@override String get unit => 'WPM';
	@override String pill({required Object wpm}) => '${wpm} wpm';
}

// Path: settings.radio.cwMessages
class _Translations$settings$radio$cwMessages$de extends Translations$settings$radio$cwMessages$en {
	_Translations$settings$radio$cwMessages$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'CW-Keyer-Nachrichten';
	@override String get notSupported => 'Das aktuelle Funkgerät unterstützt keine CW-Tastung';
	@override String key({required Object n}) => 'M${n}';
	@override String messageTitle({required Object n}) => 'Nachricht ${n}';
	@override String get labelField => 'Beschriftung';
	@override String labelKey({required Object n}) => 'Beschriftung F${n}';
	@override String get details => 'Details';
	@override String get empty => '(leer)';
	@override String get sets => 'Nachrichtensatz';
	@override String get setDefault => 'Standard';
	@override String get setPota => 'POTA';
	@override String get setEsm => 'ESM-Nachrichten';
	@override String get setSaved => 'Meine Nachrichten';
	@override String get setsTitle => 'CW-Nachrichtensätze';
	@override String get manageSets => 'CW-Sätze verwalten…';
	@override String get fileLabel => 'Ham2K-CW-Nachrichtensatz';
	@override String get fileStem => 'CW-Nachrichten';
	@override String get repeat => 'Nachricht 1 wiederholen';
	@override String get repeatShort => 'M1 wiederholen';
	@override String get cooldown => 'Pause vor Wiederholung';
	@override String cooldownSeconds({required Object n}) => '${n} Sekunden';
	@override String get repeatWait => 'Wird wiederholt';
	@override String get keyboard => 'Text zum Senden eingeben';
	@override String get keyboardField => 'Text zum Senden eingeben';
	@override String get help => 'Hilfe';
	@override String get helpTitle => 'CW-Nachrichten schreiben';
	@override String get helpIntro => 'Nachrichten können Vorlagen mit den folgenden Werten verwenden:';
	@override String get helpOpCall => 'Dein Rufzeichen';
	@override String get helpQsoCall => 'Deren Rufzeichen – in einem //-Stapel das Rufzeichen, das geloggt wird';
	@override String get helpQsoFullCall => 'Deren Rufzeichen, wenn ein gültiges vorliegt; leer bei einem Teilrufzeichen';
	@override String get helpQsoPartial => 'Ein Teilrufzeichen; leer, wenn ein vollständiges gültiges Rufzeichen vorliegt';
	@override String get helpQsoNextCall => 'In einem //-Stapel das Rufzeichen, das als Nächstes zum Loggen ausgewählt wird, wenn es ein gültiges vollständiges Rufzeichen ist';
	@override String get helpQsoNextPartial => 'In einem //-Stapel das nächste Teilrufzeichen nach dem Loggen des aktuellen Kontakts';
	@override String get helpQsoName => 'Deren Vorname, wie eingegeben, sonst aus der Abfrage';
	@override String get helpQsoState => 'Deren Staat, wie eingegeben, sonst aus der Abfrage';
	@override String get helpKeyerMsg => 'Nachricht 1, wie sie gesendet würde, innerhalb einer anderen Nachricht. Gültig für die Nachrichten 1 bis 8';
	@override String get helpQsoRst => 'Der Rapport, den du sendest';
	@override String get helpQsoSerial => 'Deine laufende Nummer, in einem Wettbewerb, der eine sendet';
	@override String get helpPad => 'Füllt mit Nullen auf so viele Stellen auf: 7 wird als 007 gesendet';
	@override String get helpCut => 'Abgekürzte Zahlen, T für 0 und N für 9: 599 wird als 5NN gesendet';
	@override String get helpCutDigits => 'Wählt die abzukürzenden Ziffern, in Anführungszeichen – 0 ist T, 1 ist A, 5 ist E, 9 ist N';
	@override String get helpFullExample => 'Vollständiges Beispiel:';
	@override String get helpExample => 'Sendet W1AW 5NN TT7';
	@override String get helpEsmIntro => 'Ist „Enter sendet Nachrichten“ eingeschaltet, sendet Enter Nachrichten über ihre Funktionstaste, wie bei N1MM. Der Satz „ESM-Nachrichten“ beginnt mit diesen:';
	@override String get helpEsmCq => 'Im Run ruft Enter bei leerem Rufzeichenfeld CQ';
	@override String get helpEsmExchange => 'Dein Austausch: im Run nach deren Rufzeichen, bei S&P nach deren Antwort';
	@override String get helpEsmThanks => 'Dank, sobald der Kontakt geloggt ist: qso ist der Kontakt, wie er geloggt wurde, next der nächste in der Reihe';
	@override String get helpEsmMyCall => 'Bei S&P dein Rufzeichen an die Station, der du antwortest';
	@override String get helpEsmHisCall => 'Im Run deren Rufzeichen vor deinem Austausch';
	@override String get helpEsmAgain => 'Fragt nach, wenn nichts von deren Austausch aufgenommen wurde';
	@override String get helpEsmStackThanks => 'Vorschlag für F3 bei //-Stapeln: bedankt sich, ruft dann die nächste gestapelte Station und sendet deinen Austausch oder fragt bei einem Teilrufzeichen nach (TU KR?); ist nichts mehr übrig, nur TU';
}

// Path: settings.radio.keyerControl
class _Translations$settings$radio$keyerControl$de extends Translations$settings$radio$keyerControl$en {
	_Translations$settings$radio$keyerControl$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get label => 'Keyer';
	@override String get cw => 'WPM';
	@override String cwSpeed({required Object wpm}) => '${wpm} WPM';
	@override String get voice => 'Sprache';
}

// Path: settings.radio.voiceMessages
class _Translations$settings$radio$voiceMessages$de extends Translations$settings$radio$voiceMessages$en {
	_Translations$settings$radio$voiceMessages$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Phone-Keyer-Nachrichten';
	@override String get notSupported => 'Das aktuelle Funkgerät unterstützt keine Phone-Nachrichten';
	@override String key({required Object n}) => 'M${n}';
	@override String message({required Object n}) => 'Nachricht ${n}';
	@override String messageTitle({required Object n}) => 'Sprachspeicher ${n}';
	@override String get labelField => 'Beschriftung';
	@override String labelKey({required Object n}) => 'Beschriftung Sprachspeicher ${n}';
	@override String durationSeconds({required Object n}) => '${n} s';
	@override String get emptyOnRadio => 'Leer';
	@override String get notMeasured => 'Unbekannte Länge';
	@override String get recordButton => 'Aufnehmen';
	@override String get stopButton => 'Stopp';
	@override String get repeat => 'Nachricht 1 wiederholen';
	@override String recordHelpTitle({required Object model}) => 'Hinweise zum ${model}:';
	@override String namedOnDevice({required Object device}) => 'Diese Speicher liegen im Funkgerät von ${device}. Ihre Namen und Längen gehören zu diesem Gerät.';
	@override String get namedOnRadio => 'Im Funkgerät gespeichert, wo es auch dessen andere Clients sehen.';
	@override String get recordHelpYaesuDvs => 'Warte auf die [REC]-Anzeige am Funkgerät, halte dann die PTT-Taste gedrückt und sprich deine Nachricht auf. Beende die Aufnahme mit der Stopp-Schaltfläche hier in der App, bevor du die PTT loslässt, um unerwünschte Klickgeräusche zu vermeiden.';
	@override String get recordHelpFt891 => 'Warte, bis die [REC]-Anzeige mindestens viermal geblinkt hat, halte dann die PTT-Taste gedrückt und sprich deine Nachricht auf. Beende die Aufnahme mit der Stopp-Schaltfläche hier in der App, bevor du die PTT loslässt, um unerwünschte Klickgeräusche zu vermeiden.';
	@override String get recordHelpK3 => 'Stelle MIC Gain so ein, dass bei Sprachspitzen 5 ALC-Balken erscheinen. Tippe auf REC (niemals PTT), dann auf M1–M4, sprich und tippe zum Beenden auf REC. Halte REC gedrückt, um zwischen den beiden Speicherbänken des Funkgeräts zu wechseln.';
	@override String get pill => 'Sprache';
	@override String play({required Object n}) => 'Speicher ${n} abspielen';
	@override String get stop => 'Stopp';
	@override String record({required Object n}) => 'Speicher ${n} aufnehmen';
	@override String get stopRecording => 'Aufnahme beenden';
	@override String get playing => 'Spiele ab…';
	@override String get recording => 'Nehme auf…';
	@override String recordingMemory({required Object label}) => 'Nehme ${label} auf';
	@override String get doubtful => 'Hat das Funkgerät etwas abgespielt? Es meldete sofort wieder Leerlauf.';
	@override String get recordOnRadio => 'Die Speicher musst du direkt am Funkgerät aufnehmen.';
	@override String get sets => 'Nachrichtensatz';
	@override String get soundFilesSet => 'Audiodateien auf diesem Computer';
	@override String get openFileButton => 'Datei öffnen';
	@override String deleteSetConfirm({required Object name}) => '${name} und die zugehörigen Aufnahmen löschen? Diese Aktion kann nicht rückgängig gemacht werden.';
	@override String get setsTitle => 'Sprachnachrichtensätze';
	@override String get manageSets => 'Sprachsätze verwalten…';
	@override String get fileLabel => 'Ham2K-Sprachnachrichtensatz';
	@override String get fileStem => 'Sprachnachrichten';
	@override String get output => 'Audio senden an';
	@override String outputFor({required Object radio}) => 'Audio für Funkgerät ${radio} senden an';
	@override String get input => 'Aufnehmen von';
	@override String get outputRadio => 'Über das Netzwerk ans Funkgerät senden';
	@override String get inputDefault => 'Systemstandard';
	@override String get pickDevice => 'Audiogerät wählen';
	@override String deviceMissing({required Object name}) => '${name} (nicht verbunden)';
	@override String get lead => 'PTT-Vorlauf';
	@override String get tail => 'PTT-Nachlauf';
	@override String millis({required Object n}) => '${n} ms';
	@override String get listenButton => 'Anhören';
	@override String get notRecorded => 'Nicht aufgenommen';
	@override String get unplayable => 'Diese Datei kann nicht abgespielt werden';
	@override String get problemNoOutput => 'Wähle das Audiogerät, das das Funkgerät speist, bevor du eine Nachricht abspielst.';
	@override String get problemOutputMissing => 'Das Audiogerät, das das Funkgerät speist, ist nicht verbunden.';
	@override String get problemInputMissing => 'Das Aufnahmegerät ist nicht verbunden.';
	@override String get problemDeviceFailed => 'Das Audiogerät konnte nicht geöffnet werden.';
	@override String get problemNotRecorded => 'Für diese Nachricht gibt es noch keine Aufnahme.';
	@override String get problemRecordingSilent => 'Das Aufnahmegerät hat keinen Ton aufgenommen, die Nachricht wurde daher nicht verändert. Prüfe den Eingang und ob die App das Mikrofon verwenden darf.';
	@override String get problemRadioAudioUnavailable => 'Das Funkgerät nimmt gerade kein Audio von der App an. Dafür ist eine Netzwerkverbindung zum Funkgerät nötig.';
	@override String get problemSourceRefused => 'Das Funkgerät hat sein Sendeaudio nicht auf die App umgeschaltet, die Nachricht wurde daher gestoppt. Stelle das Funkgerät so ein, dass es das Audio der App sendet.';
	@override String get problemCannotKey => 'Dieses Funkgerät kann nicht über CAT getastet werden, daher kann der Computer keine Nachrichten darüber abspielen.';
	@override String get problemUnplayable => 'Die Datei dieser Nachricht ist keine Audiodatei, die die App abspielen kann. Verwende eine WAV-, FLAC- oder MP3-Datei oder nimm die Nachricht neu auf.';
	@override String get problemRecordingFailed => 'Die Aufnahme ist vorzeitig abgebrochen, die Nachricht wurde daher nicht verändert. Prüfe, ob das Aufnahmegerät noch verbunden ist und ob auf dem Datenträger noch Platz ist.';
	@override String get problemFileFailed => 'Die Aufnahme konnte nicht anstelle der Nachricht gespeichert werden, die Nachricht wurde daher nicht verändert.';
	@override String problemWordsMissing({required Object words}) => 'Für diese Nachricht fehlen Wörter, die du noch nicht aufgenommen hast: ${words}.';
	@override String problemTemplateFailed({required Object error}) => 'Die Vorlage dieser Nachricht hat ein Problem: ${error}';
	@override String get problemNoOperation => 'Nachrichten, die mit deinen Wörtern gesagt werden, laufen in einem Betrieb oder in der Jagd, wo es einen Kontakt gibt, für den sie gesagt werden.';
	@override String get problemNothingSaid => 'Diese Nachricht sagt für diesen Kontakt nichts.';
	@override String get templateField => 'Mit meinen Wörtern sagen';
	@override String get templateHelp => 'Lass das Feld leer, um die Aufnahme abzuspielen. Andernfalls wird die Nachricht mit den Wörtern gesagt, die du aufgenommen hast, für jeden Kontakt ausgefüllt mit diesen Werten:';
	@override String get help => 'Hilfe';
	@override String get helpTitle => 'Nachrichten mit deinen Wörtern sagen';
	@override String get helpFullExample => 'Eine ganze Nachricht:';
	@override String get helpExample => 'Deren Rufzeichen, deren Rapport und deine Aufnahme von „QSL?“';
	@override String get playOnRadio => 'Über das Funkgerät abspielen';
	@override String get templateHelpCall => 'Deren Rufzeichen';
	@override String get templateHelpReport => 'Der Rapport, den du ihnen gibst';
	@override String get templateHelpMessage => 'Die Aufnahme von Nachricht 2, abgespielt wie aufgenommen';
	@override String get voiced => 'Mit deinen Wörtern gesagt';
	@override String willSay({required Object words}) => 'Sagt: ${words}';
	@override String willSayMissing({required Object words}) => 'Noch nicht aufgenommen: ${words}';
	@override String get previewNoOperation => 'Öffne einen Betrieb, um zu sehen, was gesagt wird.';
	@override String get wordsDescription => 'Verwende deine eigene Stimme für Rufzeichen, Zahlen und mehr.';
}

// Path: settings.radio.voiceWords
class _Translations$settings$radio$voiceWords$de extends Translations$settings$radio$voiceWords$en {
	_Translations$settings$radio$voiceWords$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Wortaufnahmen';
	@override String get callField => 'Wörter für Operator';
	@override String get intro => 'Nimm jedes Wort und jede Zahl dreimal auf, zügig hintereinander gesprochen, so wie du es bei einem Rufzeichen sagst. Längere Phrasen werden nur einmal aufgenommen. Nimm weitere Aufnahmen auf, bis zu fünf, dann mischen die Nachrichten sie, sodass sie nie zweimal gleich klingen.';
	@override String get recordAnother => 'Weitere aufnehmen';
	@override String reading({required Object n}) => 'Aufnahme ${n}';
	@override String takeOpening({required Object n}) => 'Erster Take ${n}';
	@override String takeMiddle({required Object n}) => 'Mittlerer Take ${n}';
	@override String takeClosing({required Object n}) => 'Letzter Take ${n}';
	@override String get deleteReading => 'Aufnahme löschen';
	@override String deleteReadingTitle({required Object word}) => 'Diese Aufnahme von „${word}“ löschen?';
	@override String get recordAll => 'Alle aufnehmen';
	@override String get deleteAll => 'Alle löschen';
	@override String deleteAllTitle({required Object call}) => 'Alle Aufnahmen für ${call} löschen?';
	@override String get recordAllIntro => 'Lies jeden Satz so vor, wie du es auf dem Band tun würdest, und stoppe dann. Jedes gesprochene Wort wird einzeln wiedergegeben: Übernimm es und geh zum nächsten, oder nimm es noch einmal auf.';
	@override String recordAllSet({required Object n, required Object missing, required Object total}) => 'Satz ${n}: noch ${missing} von ${total} aufzunehmen';
	@override String get recordAllDone => 'Jedes Wort hat von jedem Take alle fünf Aufnahmen.';
	@override String get reRecord => 'Neu aufnehmen (Rücktaste)';
	@override String get acceptNext => 'Weiter (Leertaste)';
	@override String get recordSpace => 'Aufnehmen (Leertaste)';
	@override String get stopSpace => 'Stopp (Leertaste)';
	@override String get skip => 'Überspringen';
	@override String get splitWordCount => 'Es konnten nicht alle Wörter darin gefunden werden. Lies es noch einmal vor, etwas deutlicher.';
	@override String recordingOne({required Object word}) => 'Sag „${word} ${word} ${word}“ und drücke dann auf Stopp.';
	@override String recordingOnce({required Object words}) => 'Sag „${words}“ und drücke dann auf Stopp.';
	@override String get notRecorded => 'Nicht aufgenommen';
	@override String get addPhrase => 'Phrase hinzufügen';
	@override String get phraseField => 'Phrase, so wie du sie in einer Nachricht schreibst';
	@override String get deletePhrase => 'Phrase löschen';
	@override String get tryField => 'Probeweise sagen';
	@override String get pauseLetters => 'Pause zwischen Buchstaben';
	@override String get pauseWords => 'Pause zwischen Wörtern';
	@override String pauseValue({required Object ms}) => '${ms} ms';
	@override String get speed => 'Geschwindigkeit';
	@override String speedValue({required Object speed}) => '${speed}×';
	@override String get advancedSettings => 'Erweiterte Einstellungen';
	@override String get splitSilent => 'Die Aufnahme ist stumm.';
	@override String get splitNotThreeTakes => 'Es konnten keine drei Takes gefunden werden. Sag das Wort dreimal direkt hintereinander und versuche es erneut.';
	@override String get splitLineCount => 'In der Aufnahme konnten nicht alle Wörter gefunden werden. Lies jedes dreimal, mit einer Atempause zwischen den Wörtern.';
	@override String get splitLinesTooClose => 'Die Wörter konnten nicht auseinandergehalten werden. Lass eine längere Atempause zwischen den Wörtern.';
}

// Path: settings.radio.avoidZeroBeat
class _Translations$settings$radio$avoidZeroBeat$de extends Translations$settings$radio$avoidZeroBeat$en {
	_Translations$settings$radio$avoidZeroBeat$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zero-Beat bei Spots vermeiden';
	@override String get descriptionOn => 'Bei verbundenem Funkgerät wird ein paar Hz neben einen CW-Spot abgestimmt, damit nicht alle, die darauf antworten, auf demselben Ton rufen.';
	@override String get descriptionOff => 'Es wird genau auf die gespottete Frequenz abgestimmt.';
}

// Path: settings.radio.zeroBeatRange
class _Translations$settings$radio$zeroBeatRange$de extends Translations$settings$radio$zeroBeatRange$en {
	_Translations$settings$radio$zeroBeatRange$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Zero-Beat: Ausweichbereich';
	@override String get description => 'Wie weit neben der gespotteten Frequenz abgestimmt wird, nach beiden Seiten. Der Versatz liegt nie nahe null – das wäre wieder ein Zero-Beat.';
}

// Path: settings.map.style
class _Translations$settings$map$style$de extends Translations$settings$map$style$en {
	_Translations$settings$map$style$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kartenstil';
}

// Path: settings.map.showCallsigns
class _Translations$settings$map$showCallsigns$de extends Translations$settings$map$showCallsigns$en {
	_Translations$settings$map$showCallsigns$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Rufzeichen anzeigen';
	@override String get description => 'Jeder Kontakt ist ein Etikett mit seinem Rufzeichen, in der Farbe seines Bands';
}

// Path: settings.map.showGrayline
class _Translations$settings$map$showGrayline$de extends Translations$settings$map$showGrayline$en {
	_Translations$settings$map$showGrayline$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Grayline anzeigen';
	@override String get description => 'Schattiert die Nachtseite der Erde, mit der Dämmerung als Farbverlauf';
}

// Path: settings.map.movement
class _Translations$settings$map$movement$de extends Translations$settings$map$movement$en {
	_Translations$settings$map$movement$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kartenbewegungen';
	@override String get zoomLine => 'Auf die Linie des aktuellen QSOs zoomen';
	@override String get zoomLocation => 'Auf den Standort des aktuellen QSOs zoomen';
	@override String get centerLine => 'Auf die Linie des aktuellen QSOs zentrieren';
	@override String get centerLocation => 'Auf den Standort des aktuellen QSOs zentrieren';
	@override String get none => 'Kartenansicht nicht ändern';
}

// Path: settings.map.framing
class _Translations$settings$map$framing$de extends Translations$settings$map$framing$en {
	_Translations$settings$map$framing$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Kartenausschnitt';
	@override String get allQsos => 'Ausschnitt an alle QSOs anpassen';
	@override String get country => 'Ausschnitt an unser Land anpassen';
	@override String get continent => 'Ausschnitt an unseren Kontinent anpassen';
	@override String get world => 'Die ganze Welt als Ausschnitt';
	@override String get none => 'Kartenansicht nicht ändern';
}

// Path: settings.map.styleOpts
class _Translations$settings$map$styleOpts$de extends Translations$settings$map$styleOpts$en {
	_Translations$settings$map$styleOpts$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get automatic => 'Automatisch';
	@override String get liberty => 'Liberty';
	@override String get bright => 'Bright';
	@override String get positron => 'Positron';
	@override String get voyager => 'Voyager';
	@override String get darkMatter => 'Dark Matter';
}

// Path: settings.privacy.shareAppData
class _Translations$settings$privacy$shareAppData$de extends Translations$settings$privacy$shareAppData$en {
	_Translations$settings$privacy$shareAppData$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'App-Nutzungsdaten teilen';
	@override String get descriptionOn => 'Nutzungs-, Konfigurations-, Absturz- und Leistungsdaten werden geteilt, um uns bei der Verbesserung der App zu helfen';
	@override String get descriptionOff => 'App-Nutzungsdaten bleiben privat.\nDas Ham2K-Team kann Abstürze oder andere Probleme nicht erkennen.';
}

// Path: settings.privacy.shareOpData
class _Translations$settings$privacy$shareOpData$de extends Translations$settings$privacy$shareOpData$en {
	_Translations$settings$privacy$shareOpData$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Betriebsdaten teilen';
	@override String get descriptionOn => 'Einige Betriebsdaten werden öffentlich und mit anderen Nutzern geteilt';
	@override String get descriptionOff => 'Betriebsdaten bleiben privat';
}

// Path: settings.station.models
class _Translations$settings$station$models$de extends Translations$settings$station$models$en {
	_Translations$settings$station$models$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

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
	@override String get yaesuGeneric => 'Yaesu - Generisch';
	@override String get icomGeneric => 'Icom - Generisch';
	@override String get kenwoodGeneric => 'Kenwood - Generisch';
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
	@override String get elecraftGeneric => 'Elecraft - Generisch';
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
	@override String get rigctld => 'Funkgerät über rigctld gesteuert';
	@override String get rigctldNodeName => 'Mein Funkgerät (über rigctld)';
	@override String get flrig => 'Funkgerät über flrig gesteuert';
	@override String get flrigNodeName => 'Mein Funkgerät (über flrig)';
	@override String get hrd => 'Funkgerät über Ham Radio Deluxe® gesteuert';
	@override String get hrdNodeName => 'Mein Funkgerät (über HRD)';
	@override String get n3fjp => 'Funkgerät über N3FJP gesteuert';
	@override String get n3fjpNodeName => 'Mein Funkgerät (über N3FJP)';
	@override String get commander => 'Funkgerät über DXLab Commander gesteuert';
	@override String get commanderNodeName => 'Mein Funkgerät (über Commander)';
	@override String get antenna => 'Antenne';
	@override String get key => 'Morsetaste';
	@override String get midiController => 'MIDI-Controller';
	@override String get winkeyer => 'WinKeyer';
	@override String get nmeaGps => 'GPS-Empfänger';
	@override String get gpsd => 'gpsd';
	@override String get placeholderRadio => 'Simuliertes Funkgerät';
	@override String get placeholderRadioNodeName => 'Simuliertes Funkgerät';
	@override String get simulatedRotator => 'Simulierter Rotor';
	@override String get simulatedSwitch => 'Simulierter Antennenumschalter';
	@override String get antennaGenius => '4O3A Antenna Genius';
	@override String get sierraCoax => 'Sierra Radio CX-1 Koaxumschalter';
	@override String get gs232a => 'Yaesu GS-232A Rotorschnittstelle';
	@override String get pstRotator => 'PstRotator (UDP-Steuerung)';
	@override String get buddihex => 'BuddiHex-Mastrotor (MastWerks)';
	@override String get rotctld => 'Hamlib rotctld';
	@override String get everywareServer => 'Green Heron Everyware-Server';
	@override String get everywareRotor => 'Green Heron Everyware-Rotor';
	@override String get everywareSwitch => 'Green Heron Everyware-Umschalter';
	@override String get everywareDirectional => 'Green Heron Everyware-Richtungsumschalter';
	@override String get otrsp => 'SO2R-Umschalter (OTRSP)';
	@override String get rigSelectPro => 'DX Engineering RigSelect Pro';
	@override String get ycccSo2r => 'YCCC SO2R Box';
	@override String get so2rduino => 'SO2Rduino';
	@override String get rtlSdr => 'RTL-SDR';
	@override String get nesdr => 'Nooelec NESDR';
	@override String get sdrplay => 'SDRplay RSP';
	@override String get airspy => 'Airspy R2 / Mini';
	@override String get airspyHf => 'Airspy HF+';
	@override String get spyServer => 'SpyServer (beliebiger Empfänger)';
	@override String get speExpert => 'SPE Expert 1.3K-FA, 1.5K-FA, 2K-FA';
	@override String get speExpertNode => 'SPE Expert';
}

// Path: settings.station.transports
class _Translations$settings$station$transports$de extends Translations$settings$station$transports$en {
	_Translations$settings$station$transports$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get network => 'Netzwerk/WLAN';
	@override String get networkListen => 'Netzwerk/WLAN (eingehend)';
	@override String get tci => 'TCI';
	@override String get secureNetwork => 'Sicheres Netzwerk/WLAN';
	@override String get usbSerial => 'USB-Seriell';
	@override String get wifi => 'Netzwerk/WLAN';
	@override String get bluetoothSerial => 'Bluetooth-Seriell';
	@override String get bleSerial => 'Bluetooth LE';
	@override String get serialTcp => 'Seriell über TCP';
	@override String get placeholder => 'Platzhalter';
	@override String get usb => 'USB';
	@override String get everywareServer => 'Über seinen Everyware-Server';
}

// Path: settings.station.systemLocation
class _Translations$settings$station$systemLocation$de extends Translations$settings$station$systemLocation$en {
	_Translations$settings$station$systemLocation$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get windows => 'Windows-Ortungsdienste';
	@override String get macos => 'macOS-Ortungsdienste';
	@override String get linux => 'Linux-Ortungsdienste';
	@override String get browser => 'Browser-Standort';
	@override String get device => 'Gerätestandort';
}

// Path: settings.station.antennaTypes
class _Translations$settings$station$antennaTypes$de extends Translations$settings$station$antennaTypes$en {
	_Translations$settings$station$antennaTypes$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get dipole => 'Dipol';
	@override String get vertical => 'Vertikal';
	@override String get yagiBeam => 'Yagi / Beam';
	@override String get loop => 'Loop';
	@override String get longWire => 'Langdraht / EFHW';
	@override String get otherType => 'Andere';
}

// Path: settings.station.keyTypes
class _Translations$settings$station$keyTypes$de extends Translations$settings$station$keyTypes$en {
	_Translations$settings$station$keyTypes$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get straight => 'Handtaste';
	@override String get sideswiper => 'Sideswiper';
	@override String get bug => 'Bug (mechanischer Halbautomat)';
	@override String get fullyAutomatic => 'Vollautomatischer Keyer';
	@override String get singlePaddle => 'Einhebel-Paddle';
	@override String get dualPaddle => 'Zweihebel-Paddle';
	@override String get computerDriven => 'Computergesteuert';
	@override String get otherType => 'Andere';
}

// Path: settings.station.midi
class _Translations$settings$station$midi$de extends Translations$settings$station$midi$en {
	_Translations$settings$station$midi$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get name => 'Name';
	@override String get device => 'Gerät';
	@override String get deviceNone => 'Wähle ein Gerät';
	@override String deviceMissing({required Object name}) => '${name} (nicht verbunden)';
	@override String get statusConnected => 'Verbunden';
	@override String get statusWaiting => 'Nicht verbunden – schließe es an oder schalte es ein';
	@override String get statusNoDevice => 'Wähle, welches Gerät dieser Controller ist';
	@override String get statusUnavailable => 'MIDI ist auf diesem Gerät nicht verfügbar';
	@override String statusFailed({required Object message}) => 'Konnte nicht geöffnet werden: ${message}';
	@override String get lastMessage => 'Letzte Nachricht';
	@override String get lastNone => 'Bewege ein Bedienelement, um zu sehen, was es sendet';
	@override String get notMapped => 'nicht zugeordnet';
	@override String shortcut({required Object command}) => 'Tastenkürzel ${command}';
	@override String get sectionRadioA => 'Funkgerät A';
	@override String get sectionRadioB => 'Funkgerät B';
	@override String get radioBNeedsSo2r => 'Die Bedienelemente für Funkgerät B wirken nur, solange SO2R eingeschaltet ist.';
	@override String get sectionKeying => 'Nachrichten';
	@override String get learn => 'Lernen';
	@override String get learning => 'Bewege ein Bedienelement…';
	@override String get clear => 'Löschen';
	@override String get unmapped => '—';
	@override String get needsButton => 'Braucht einen Taster oder ein Pad – probiere ein anderes';
	@override String get needsEncoder => 'Braucht einen Drehregler, der CC sendet – probiere einen anderen';
	@override String get needsFader => 'Braucht einen Dreh- oder Schieberegler – probiere einen anderen';
	@override String get coding => 'Kodierung';
	@override late final _Translations$settings$station$midi$codings$de codings = _Translations$settings$station$midi$codings$de._(_root);
	@override String get step => 'Schrittweite';
	@override String get stepCw => 'CW-Schrittweite';
	@override String get pttHold => 'Halten';
	@override String get pttToggle => 'Umschalten';
	@override String get pttMode => 'PTT-Modus';
	@override String settingsFor({required Object target}) => 'Einstellungen für ${target}';
	@override late final _Translations$settings$station$midi$control$de control = _Translations$settings$station$midi$control$de._(_root);
	@override late final _Translations$settings$station$midi$targets$de targets = _Translations$settings$station$midi$targets$de._(_root);
	@override late final _Translations$settings$station$midi$ignored$de ignored = _Translations$settings$station$midi$ignored$de._(_root);
}

// Path: settings.station.amplifierWarnings
class _Translations$settings$station$amplifierWarnings$de extends Translations$settings$station$amplifierWarnings$en {
	_Translations$settings$station$amplifierWarnings$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get amplifierAlarm => 'Endstufenalarm';
	@override String get noAntenna => 'Keine Antenne ausgewählt';
	@override String get antennaSwr => 'Hohes SWR an der Antenne';
	@override String get noBand => 'Kein gültiges Band';
	@override String get powerLimit => 'Leistungsgrenze überschritten';
	@override String get overheating => 'Überhitzung';
	@override String get tunerUnavailable => 'Tuner nicht verfügbar';
	@override String get tuningWithoutPower => 'Abstimmung ohne Leistung';
	@override String get tunerBypassed => 'Tuner überbrückt';
	@override String get heldByRemote => 'Aus der Ferne eingeschaltet gehalten';
	@override String get combinerOverheating => 'Combiner überhitzt';
	@override String get combinerFault => 'Combiner-Fehler';
	@override String get generic => 'Warnung';
}

// Path: settings.station.amplifierAlarms
class _Translations$settings$station$amplifierAlarms$de extends Translations$settings$station$amplifierAlarms$en {
	_Translations$settings$station$amplifierAlarms$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get swr => 'SWR über dem Grenzwert';
	@override String get protection => 'Schutzschaltung ausgelöst';
	@override String get overdrive => 'Eingang übersteuert';
	@override String get overheating => 'Überhitzung';
	@override String get combinerFault => 'Combiner-Fehler';
	@override String get generic => 'Ausgelöst';
}

// Path: operation.layout.panels.weatherConditions
class _Translations$operation$layout$panels$weatherConditions$de extends Translations$operation$layout$panels$weatherConditions$en {
	_Translations$operation$layout$panels$weatherConditions$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get unknown => 'Unbekannt';
	@override String get sunny => 'Sonnig';
	@override String get clear => 'Klar';
	@override String get mainlySunny => 'Überwiegend sonnig';
	@override String get mainlyClear => 'Überwiegend klar';
	@override String get partlyCloudy => 'Teilweise bewölkt';
	@override String get cloudy => 'Bewölkt';
	@override String get foggy => 'Neblig';
	@override String get rimeFog => 'Reifnebel';
	@override String get lightDrizzle => 'Leichter Nieselregen';
	@override String get drizzle => 'Nieselregen';
	@override String get heavyDrizzle => 'Starker Nieselregen';
	@override String get lightFreezingDrizzle => 'Leichter gefrierender Nieselregen';
	@override String get freezingDrizzle => 'Gefrierender Nieselregen';
	@override String get lightRain => 'Leichter Regen';
	@override String get rain => 'Regen';
	@override String get heavyRain => 'Starker Regen';
	@override String get lightFreezingRain => 'Leichter gefrierender Regen';
	@override String get freezingRain => 'Gefrierender Regen';
	@override String get lightSnow => 'Leichter Schneefall';
	@override String get snow => 'Schneefall';
	@override String get heavySnow => 'Starker Schneefall';
	@override String get snowGrains => 'Schneegriesel';
	@override String get lightShowers => 'Leichte Schauer';
	@override String get showers => 'Schauer';
	@override String get heavyShowers => 'Starke Schauer';
	@override String get lightSnowShowers => 'Leichte Schneeschauer';
	@override String get snowShowers => 'Schneeschauer';
	@override String get thunderstorm => 'Gewitter';
	@override String get lightThunderstormsWithHail => 'Leichte Gewitter mit Hagel';
	@override String get thunderstormWithHail => 'Gewitter mit Hagel';
}

// Path: settings.radio.pttKey.modes
class _Translations$settings$radio$pttKey$modes$de extends Translations$settings$radio$pttKey$modes$en {
	_Translations$settings$radio$pttKey$modes$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get off => 'Nein';
	@override String get toggle => 'Umschalten';
	@override String get hold => 'Halten';
}

// Path: settings.radio.pttKey.descriptions
class _Translations$settings$radio$pttKey$descriptions$de extends Translations$settings$radio$pttKey$descriptions$en {
	_Translations$settings$radio$pttKey$descriptions$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get off => 'Die Tastatur tastet das Funkgerät nicht.';
	@override String get toggle => 'In Phone-Modi tastet die PTT-Taste das Funkgerät, und erneutes Drücken schaltet wieder auf Empfang. Nach einer Minute schaltet es von selbst auf Empfang zurück.';
	@override String get hold => 'In Phone-Modi sendet das Funkgerät, solange die PTT-Taste gedrückt gehalten wird, höchstens eine Minute lang.';
}

// Path: settings.station.midi.codings
class _Translations$settings$station$midi$codings$de extends Translations$settings$station$midi$codings$en {
	_Translations$settings$station$midi$codings$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get relative => 'Relativ (automatisch)';
	@override String get twos => 'Relativ (Zweierkomplement)';
	@override String get offset64 => 'Relativ (Offset 64)';
	@override String get sign => 'Relativ (Vorzeichenbit)';
	@override String get absolute => 'Absoluter Drehregler';
}

// Path: settings.station.midi.control
class _Translations$settings$station$midi$control$de extends Translations$settings$station$midi$control$en {
	_Translations$settings$station$midi$control$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String cc({required Object number, required Object channel}) => 'CC ${number} · Kan. ${channel}';
	@override String note({required Object number, required Object channel}) => 'Note ${number} · Kan. ${channel}';
	@override String pb({required Object channel}) => 'Pitchbend · Kan. ${channel}';
}

// Path: settings.station.midi.targets
class _Translations$settings$station$midi$targets$de extends Translations$settings$station$midi$targets$en {
	_Translations$settings$station$midi$targets$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get vfoCoarse => 'VFO grob';
	@override String get vfoFine => 'VFO fein';
	@override String get ptt => 'PTT';
	@override String get power => 'Leistung';
	@override String get wpm => 'Keyer-Geschwindigkeit';
	@override String get bandUp => 'Band hoch';
	@override String get bandDown => 'Band runter';
	@override String get modeNext => 'Nächster Modus';
	@override String get passbandLow => 'Untere Passband-Grenze';
	@override String get passbandHigh => 'Obere Passband-Grenze';
	@override String get afGain => 'AF Gain';
	@override String get rfGain => 'RF Gain';
	@override String get mute => 'Stummschalten';
	@override String message({required Object n}) => 'Nachricht ${n}';
	@override String get stop => 'Senden stoppen';
}

// Path: settings.station.midi.ignored
class _Translations$settings$station$midi$ignored$de extends Translations$settings$station$midi$ignored$en {
	_Translations$settings$station$midi$ignored$de._(TranslationsDe root) : this._root = root, super.internal(root);

	final TranslationsDe _root; // ignore: unused_field

	// Translations
	@override String get noRadio => 'kein Funkgerät';
	@override String get so2rOff => 'SO2R ist aus';
	@override String get dataMode => 'in einem Digital-Modus wird nicht abgestimmt';
	@override String get noPtt => 'dieses Funkgerät hat keine PTT, die die App tasten kann';
	@override String get notPhone => 'PTT tastet nur in Phone-Modi';
	@override String get keyedElsewhere => 'bereits von anderswo getastet – nicht angerührt';
	@override String get unsupported => 'das Funkgerät meldet es nicht';
	@override String get noMovement => 'keine Bewegung';
	@override String get muteNeedsAf => 'dieses Funkgerät schaltet über AF Gain stumm – bewege zuerst einmal das Bedienelement für AF Gain';
}

/// The flat map containing all translations for locale <de>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsDe {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.save' => 'Speichern',
			'common.ok' => 'OK',
			'common.cancel' => 'Abbrechen',
			'common.delete' => 'Löschen',
			'common.create' => 'Erstellen',
			'common.error' => 'Fehler',
			'common.close' => 'Schließen',
			'common.done' => 'Fertig',
			'common.revert' => 'Rückgängig machen',
			'common.callsign' => 'Rufzeichen',
			'common.clear' => 'Löschen',
			'common.dismiss' => 'Ausblenden',
			'common.copyDetails' => 'Details kopieren',
			'common.expand' => 'Ausklappen',
			'common.collapse' => 'Einklappen',
			'common.list.pair' => ({required Object first, required Object second}) => '${first} & ${second}',
			'common.list.more' => ({required Object first, required Object rest}) => '${first}, ${rest}',
			'onboarding.welcomeHeading' => 'Willkommen bei Ham2K Power Logger!',
			'onboarding.welcomeBody' => 'Wir haben ein paar Fragen, damit die App besser zu dir passt.',
			'onboarding.skip' => 'Überspringen',
			'onboarding.kContinue' => 'Weiter',
			'onboarding.back' => 'Zurück',
			'onboarding.next' => 'Weiter',
			'onboarding.done' => 'Fertig',
			'onboarding.callsignTitle' => 'Wie lautet dein Rufzeichen?',
			'onboarding.callsignBody' => 'Diese App ist nur mit einer Amateurfunklizenz wirklich nützlich',
			'onboarding.callsignLabel' => 'Operator-Rufzeichen',
			'onboarding.alreadyHaveAccount' => 'Du hast schon ein Konto?',
			'onboarding.foundSiblingTitle' => 'Bestehendes Konto verknüpfen?',
			'onboarding.foundSiblingBody' => ({required Object app}) => 'Wir haben ${app} auf diesem Gerät gefunden. Verknüpfe diese App mit demselben Konto, dann werden dein Rufzeichen und deine Logs übernommen.',
			'onboarding.foundPoloBody' => 'Wir haben eine ältere Version von Ham2K Portable Logger auf diesem Gerät gefunden. Verknüpfe diese App mit demselben Konto, dann werden dein Rufzeichen und deine Logs übernommen.',
			'onboarding.foundSiblingsBody' => 'Wir haben andere Ham2K-Apps auf diesem Gerät gefunden. Verknüpfe diese App mit einem ihrer Konten, dann werden dein Rufzeichen und deine Logs übernommen.',
			'onboarding.linkWithApp' => ({required Object app}) => 'Mit ${app} verknüpfen',
			'onboarding.linkWithPolo' => 'Mit Konto der älteren Version verknüpfen',
			'onboarding.setUpFresh' => 'Neu einrichten',
			'onboarding.activitiesTitle' => 'Lieblingsaktivitäten',
			'onboarding.activitiesBody' => 'Interessierst du dich für eines dieser beliebten Aktivierungsprogramme?',
			'onboarding.activitiesFooter' => '(Weitere Optionen findest du in den Einstellungen)',
			'onboarding.activityPota' => 'Parks On The Air',
			'onboarding.activitySota' => 'Summits On The Air',
			'onboarding.activityWwff' => 'World Wide Flora & Fauna',
			'onboarding.syncTitle' => 'Cloud-Sync',
			'onboarding.syncBody' => 'Ham2K Log Filer sichert deine Logs in der Cloud und synchronisiert sie auf allen Geräten, auf denen du Ham2K-Apps verwendest.',
			'onboarding.syncPricing' => 'Es ist kostenlos! Mit einem bezahlten Abonnement geht es aber schneller.',
			'onboarding.syncLabel' => 'Cloud-Sync aktivieren',
			'onboarding.syncOffWarning' => 'WARNUNG: Damit steigt das Risiko, Betriebsdaten zu verlieren, zum Beispiel wenn dein Gerät abstürzt oder verloren geht.',
			'onboarding.notNow' => 'Nicht jetzt',
			'onboarding.consentTitle' => 'Daten & Datenschutz',
			'onboarding.consentUsageBody' => 'Um die App zu verbessern, würden wir gerne Leistungs-, Absturz- und Nutzungsdaten erfassen.',
			'onboarding.consentUsageLabel' => 'App-Nutzungsdaten teilen',
			'onboarding.consentOperationBody' => 'Bei einigen Funktionen können deine Betriebsdaten mit anderen Nutzern geteilt werden. Du kannst das jederzeit ausschalten.',
			'onboarding.consentOperationLabel' => 'Betriebsdaten teilen',
			'onboarding.finishingSetupTitle' => 'Schließe Einrichtung ab…',
			'onboarding.finishingSetup' => 'Lade Referenzdaten herunter…',
			'startScreen.credits' => 'von KI2D und Freunden',
			'testerOverlay.tape' => 'ACHTUNG: BAUSTELLE',
			'testerOverlay.warningTitle' => 'Diese App ist noch in Arbeit',
			'testerOverlay.warningBody' => 'Die meisten Funktionen haben unebene Oberflächen und überall lauern Stolperfallen. Bitte prüfe regelmäßig auf Updates.',
			'testerOverlay.whatsNew' => ({required Object build}) => 'Neu in Build ${build}',
			'testerOverlay.thanks' => 'Danke, dass du dein Log riskierst, um uns zu helfen, diese App besser zu machen!',
			'extensionsPanel.categoryActivity' => 'Aktivitäten',
			'extensionsPanel.categoryAward' => 'Diplome',
			'extensionsPanel.categoryContest' => 'Wettbewerbe',
			'extensionsPanel.categoryLookup' => 'Rufzeichenabfragen',
			'extensionsPanel.categorySpots' => 'Spot-Quellen',
			'extensionsPanel.categoryDashboard' => 'Dashboard-Panels',
			'extensionsPanel.categoryIntegration' => 'Integrationen',
			'extensionsPanel.categoryOther' => 'Andere Erweiterungen',
			'extensionsPanel.searchHint' => 'Erweiterungen durchsuchen',
			'extensionsPanel.applying' => 'Änderungen an Erweiterungen werden aktiviert, dies kann einen Moment dauern…',
			'extensionsPanel.noMatches' => 'Keine Erweiterung passt zu deiner Suche',
			'extensionsPanel.installFromFile' => 'Aus Datei installieren…',
			'extensionsPanel.installVersion' => ({required Object version}) => 'Version ${version}',
			'extensionsPanel.screenshotLabel' => ({required Object n, required Object count}) => 'Screenshot ${n} von ${count}',
			'extensionsPanel.aboutSection' => 'Über diese Erweiterung',
			'extensionsPanel.moreScreenshots' => ({required Object count}) => '+${count}',
			'extensionsPanel.previousScreenshot' => 'Vorheriger Screenshot',
			'extensionsPanel.nextScreenshot' => 'Nächster Screenshot',
			'extensionsPanel.screenshotUnavailable' => 'Screenshot nicht verfügbar',
			'extensionsPanel.canReach' => 'Diese Erweiterung hat Zugriff auf',
			'extensionsPanel.canHoldConnection' => ({required Object host}) => '${host}, über eine Live-Verbindung',
			'extensionsPanel.canHoldLocalConnection' => 'Geräte in deinem lokalen Netzwerk, über eine Live-Verbindung',
			'extensionsPanel.canHearProgram' => ({required Object program}) => '${program} in deinem lokalen Netzwerk, um zu lauschen, was das Programm sendet',
			'extensionsPanel.canSendProgram' => ({required Object program}) => '${program} in deinem lokalen Netzwerk, um dem Programm Nachrichten zu senden',
			'extensionsPanel.canHearAndSendProgram' => ({required Object program}) => '${program} in deinem lokalen Netzwerk, um zu lauschen, was das Programm sendet, und ihm Nachrichten zu senden',
			'extensionsPanel.canUseLocation' => 'Deinen Standort',
			'extensionsPanel.canReadRadio' => 'Dein Funkgerät, deine Antennenumschalter und Rotoren, um ihre Einstellungen auszulesen',
			'extensionsPanel.canControlRadio' => 'Dein Funkgerät, deine Antennenumschalter und Rotoren, um sie zu steuern und zu senden – Abstimmung, Leistung, CW, Sprachspeicher, PTT, Antennen und Richtungen',
			'extensionsPanel.canCommandRadioRaw' => 'Dein Funkgerät, um ihm beliebige Befehle in seinem eigenen Protokoll zu schicken – auch solche, mit denen es sendet oder die seine Einstellungen ändern',
			'extensionsPanel.canReadCluster' => 'Den DX-Cluster, unter deinem Rufzeichen angemeldet, um mitzulesen, was er sendet',
			'extensionsPanel.canSpotCluster' => 'Den DX-Cluster, unter deinem Rufzeichen angemeldet, um in deinem Namen Spots zu melden',
			'extensionsPanel.canCommandCluster' => 'Den DX-Cluster, unter deinem Rufzeichen angemeldet, um ihm in deinem Namen beliebige Befehle zu schicken',
			'extensionsPanel.canSetUserAgent' => 'Sich bei Servern unter eigenem Namen ausweisen',
			'extensionsPanel.canChangeSettings' => 'Deine Einstellungen, um jede davon zu ändern, über ihre Befehle oder von sich aus; über ihre Befehle auch Entwicklermodus und Experimente',
			'extensionsPanel.canControlLayouts' => 'Deine Layouts, um zwischen ihnen zu wechseln, ein Panel in den Vordergrund zu holen und eigene Layouts hinzuzufügen',
			'extensionsPanel.canControlTheme' => 'Die Farben der App, um deine in einer Ansicht, einem Layout oder einem Panel zu überschreiben, solange die Erweiterung läuft',
			'extensionsPanel.canDownloadAnyUrl' => 'Datendateien von beliebigen Webadressen, etwa von einer, die du ihr angibst',
			'extensionsPanel.canChangeDraft' => 'Den Kontakt, den du gerade loggst, um während deiner Eingabe jedes seiner Felder zu ändern, auch das Rufzeichen',
			'extensionsPanel.canCapture' => 'Deine erfassten QSOs, um Kontakte hinzuzufügen, die andere Programme loggen und die in den Betrieb kommen, der sie empfängt, und um sie zu ändern oder zu löschen, wie es diese Programme tun',
			'extensionsPanel.noCapabilities' => 'Sie benötigt nichts außerhalb der App.',
			'extensionsPanel.sandboxNote' => 'Erweiterungen laufen in einer Sandbox: kein Zugriff auf deine Dateien und kein Netzwerk außer dem hier Aufgeführten.',
			'extensionsPanel.installAction' => 'Installieren',
			'extensionsPanel.updateAction' => 'Aktualisieren',
			'extensionsPanel.installFailed' => 'Diese Erweiterung konnte nicht installiert werden',
			'extensionsPanel.uninstallAction' => 'Entfernen',
			'extensionsPanel.uninstallTitle' => ({required Object name}) => '${name} entfernen?',
			'extensionsPanel.uninstallBody' => 'Diese Erweiterung und ihre Einstellungen werden entfernt. Deine Logs bleiben unverändert.',
			'extensionsPanel.installedMessage' => ({required Object name}) => '${name} installiert',
			'extensionsPanel.installDownloading' => 'Lade herunter…',
			'extensionsPanel.installWaiting' => 'Warte auf Installation…',
			'extensionsPanel.installInstalling' => 'Installiere…',
			'extensionsPanel.installAwaitingApproval' => 'Warte auf deine Zustimmung…',
			'extensionsPanel.installAlreadyRunning' => ({required Object name}) => '${name} wird bereits installiert.',
			'extensionsPanel.updatedTo' => ({required Object version}) => 'Auf ${version} aktualisiert',
			'extensionsPanel.installIncomplete' => ({required Object name}) => 'Die Installation von ${name} wurde nicht abgeschlossen. Sie muss eventuell wiederholt werden.',
			'extensionsPanel.uninstallFailed' => ({required Object name}) => '${name} konnte nicht entfernt werden',
			'extensionsPanel.installedFrom' => ({required Object source}) => 'Heruntergeladen von ${source}',
			'extensionsPanel.secretsTitle' => ({required Object name}) => 'Gespeicherte Anmeldeinformationen für ${name}',
			'extensionsPanel.secretsQuestion' => ({required Object name, required Object source, required Object installedSource}) => 'Du installierst ${name} von ${source}, aber deine vorhandene Version stammt von ${installedSource}. Möchtest du ihr Zugriff auf die Logins und Passwörter geben, die du für diese Version gespeichert hast?',
			'extensionsPanel.secretsAllow' => 'Erlauben',
			'extensionsPanel.secretsRemove' => 'Entfernen',
			'extensionsPanel.sourceHam2k' => 'dem Ham2K-Katalog',
			'extensionsPanel.sourceFile' => 'einer Datei',
			'extensionsPanel.secretsNotRemoved' => ({required Object name}) => 'Die gespeicherten Anmeldeinformationen für ${name} konnten nicht vollständig entfernt werden, daher wurde die Erweiterung nicht installiert. Deine vorhandene Version ist unverändert.',
			'extensionsPanel.secretsNotCarried' => ({required Object name}) => 'Die gespeicherten Anmeldeinformationen konnten nicht vollständig zu ${name} kopiert werden, daher wurde die Erweiterung nicht installiert. Die Erweiterung, die sie ersetzt, ist unverändert.',
			'extensionsPanel.installSourceUnknown' => ({required Object name}) => 'Es ließ sich nicht feststellen, woher die installierte Erweiterung ${name} stammt, daher wurde sie nicht aktualisiert.',
			'extensionsPanel.downloadFailed' => ({required Object source, required Object status}) => '${source} lieferte ${status} für diese Erweiterung.',
			'extensionsPanel.downloadTooLarge' => 'Dieser Download ist viel zu groß für eine Erweiterung.',
			'extensionsPanel.downloadNotSecure' => 'Dieser Download wurde an eine unsichere Adresse umgeleitet.',
			'extensionsPanel.catalogLoading' => 'Lade Katalog…',
			'extensionsPanel.catalogUnreachable' => 'Katalog nicht erreichbar',
			'extensionsPanel.builtIn' => 'Integriert',
			'extensionsPanel.updateAvailableBadge' => 'Update verfügbar',
			'extensionsPanel.updatesAvailableTitle' => 'Erweiterungs-Updates',
			'extensionsPanel.updateAvailableFor' => ({required Object name}) => 'Für ${name} ist ein Update verfügbar.',
			'extensionsPanel.updatesAvailable' => ({required Object names, required Object count}) => '${names} und ${count} weitere müssen aktualisiert werden.',
			'extensionsPanel.updatesAvailableFor' => ({required Object names}) => '${names} müssen aktualisiert werden.',
			'extensionsPanel.pendingUpdatesSection' => 'Ausstehende Updates',
			'extensionsPanel.updateAllAction' => 'Alle aktualisieren',
			'extensionsPanel.updatesUnderWay' => 'Diese Updates laufen bereits.',
			'extensionsPanel.updatesNothingLeft' => 'Deine Erweiterungen sind auf dem neuesten Stand.',
			'extensionsPanel.updatesNoticeAction' => 'Weitere Informationen',
			'extensionsPanel.updateAllTitle' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} Erweiterung aktualisieren?', other: '${count} Erweiterungen aktualisieren?', ), 
			'extensionsPanel.upgradeDoneTitle' => 'Deine Erweiterungen sind bereit',
			'extensionsPanel.upgradeDoneBody' => 'Sie kommen jetzt aus dem Ham2K-Erweiterungskatalog und können daher aktualisiert werden, ohne auf eine neue Version der App zu warten.',
			'extensionsPanel.upgradeDoneUnserved' => ({required Object names}) => 'Nicht umgestellt: ${names}.',
			'extensionsPanel.upgradeDoneRefused' => ({required Object names}) => 'Ließen sich nicht starten: ${names}.',
			'extensionsPanel.upgradeDoneRefusedHint' => 'Sie sind weiterhin installiert und unter Einstellungen › Erweiterungen markiert – ein Update dort bringt sie zurück.',
			'extensionsPanel.upgradeDoneUnservedHint' => 'Der Katalog hat keinen direkten Ersatz dafür, suche dort also nach Erweiterungen, die abdecken, was du genutzt hast.',
			'extensionsPanel.retiredQp' => 'QSO-Parties',
			'extensionsPanel.retiredStateparks' => 'Veranstaltungen in Staatsparks',
			'extensionsPanel.upgradeDoneMissing' => ({required Object count}) => '${count} deiner Erweiterungen sind noch nicht angekommen. Sie werden heruntergeladen, sobald der Erweiterungskatalog das nächste Mal erreichbar ist.',
			'extensionsPanel.runtimeDeadBody' => 'Deine Erweiterungen ließen sich nicht starten. Ein Neustart der App sollte sie zurückbringen.',
			'extensionsPanel.refusedTitle' => 'Einige Erweiterungen ließen sich nicht starten',
			'extensionsPanel.upgradeBusyTitle' => 'Einrichtung läuft noch',
			'extensionsPanel.upgradeRuntimeDeadTitle' => 'Deine Erweiterungen laufen nicht',
			'extensionsPanel.restoreTitle' => 'Einige deiner Erweiterungen fehlen',
			'extensionsPanel.restoreBody' => 'Diese von dir installierten Erweiterungen sind nicht auf diesem Gerät. Wir können sie erneut aus dem Ham2K-Erweiterungskatalog herunterladen:',
			'extensionsPanel.restoreFromFile' => 'Aus einer Datei installiert. Installiere sie erneut aus ihren Dateien oder vergiss sie:',
			'extensionsPanel.restoreOtherCatalog' => 'Aus einem anderen Erweiterungskatalog installiert, daher hier nicht verfügbar:',
			'extensionsPanel.restoreForget' => 'Vergessen',
			'extensionsPanel.restoreInstall' => 'Installieren',
			'extensionsPanel.restoreLater' => 'Später',
			'extensionsPanel.restoreInstalling' => 'Installiere deine Erweiterungen…',
			'extensionsPanel.restoreDoneTitle' => 'Deine Erweiterungen sind zurück',
			'extensionsPanel.restoreDoneBody' => ({required Object names}) => 'Erneut installiert: ${names}.',
			'extensionsPanel.restorePartialTitle' => 'Einige Erweiterungen konnten nicht installiert werden',
			'extensionsPanel.restoreFailed' => ({required Object names}) => 'Konnten nicht installiert werden: ${names}. Wir bieten sie beim nächsten Öffnen der App erneut an.',
			'extensionsPanel.restoreBusyBody' => 'Die App richtet deine Erweiterungen noch ein. Wir bieten sie beim nächsten Öffnen der App erneut an.',
			'extensionsPanel.restoreRuntimeDeadBody' => 'Wir haben sie erneut installiert, aber deine Erweiterungen ließen sich nicht starten. Ein Neustart der App sollte sie zurückbringen.',
			'extensionsPanel.revokedTitle' => ({required Object name}) => '${name} wurde zurückgezogen',
			'extensionsPanel.revokedBody' => 'Der Katalog hat diese Version zurückgezogen, daher wurde sie deaktiviert.',
			'extensionsPanel.forceDisabledTitle' => ({required Object name}) => '${name} wurde deaktiviert',
			'extensionsPanel.forceDisabledBody' => 'Ham2K hat diese Erweiterung vorerst deaktiviert.',
			'extensionsPanel.replacedTitle' => ({required Object name}) => '${name} wurde ersetzt',
			'extensionsPanel.replacedBody' => ({required Object replacement}) => '${replacement} tritt an ihre Stelle. Du kannst unter Erweiterungen umsteigen.',
			'extensionsPanel.replacedBy' => ({required Object name}) => 'Ersetzt durch ${name}',
			'extensionsPanel.replacedByInstalled' => ({required Object name}) => 'Ersetzt durch ${name}, die du bereits hast',
			'extensionsPanel.replaceAction' => 'Ersetzen',
			'extensionsPanel.replaceInstalledBody' => ({required Object replacement}) => 'Ihre Einstellungen wandern zu ${replacement}, die du bereits hast. Deine Logs bleiben unverändert.',
			'extensionsPanel.downloadHashMismatch' => 'Dieser Download ist nicht die Erweiterung, die der Katalog beschreibt.',
			'extensionsPanel.catalogVersionUnknown' => ({required Object version, required Object key}) => 'Der Katalog hat keine Version ${version} von ${key}.',
			'extensionsPanel.catalogLinkUnknown' => 'Dieser Katalog-Link nennt keine Erweiterungsversion.',
			'extensionsPanel.catalogNoRelease' => ({required Object key}) => 'Der Katalog hat in diesem Zweig keine Version von ${key}.',
			'extensionsPanel.installFromLink' => 'Über Link installieren',
			'extensionsPanel.unstableReleaseWarning' => 'Dies ist eine instabile Version, die ihr Herausgeber noch nicht als fertig bezeichnet. Sie kann sich fehlerhaft verhalten und erhält weiterhin instabile Updates.',
			'extensionsPanel.assistantWarning' => 'Dies ist ein Assistent: Er beobachtet alles, was du beim Funken tust, und handelt ungefragt danach. Assistenten erhalten direkten Zugriff auf die Einstellungen der App, können deine Layouts steuern und dich während eines Betriebs unterbrechen. Installiere einen Assistenten nur aus einer Quelle, der du wirklich vertraust.',
			'extensionsPanel.bleedingReleaseWarning' => 'Dies ist eine experimentelle Version: noch in Arbeit, sie kann kaputtgehen oder ihre Einstellungen verlieren. Sie erhält weiterhin experimentelle Updates.',
			'extensionsPanel.channelUnstable' => 'Instabil',
			'extensionsPanel.channelBleeding' => 'Experimentell',
			'extensionsPanel.followsUnstable' => 'Erhält instabile und stabile Versionen',
			'extensionsPanel.followsBleeding' => 'Erhält experimentelle, instabile und stabile Versionen',
			'extensionsPanel.followStableAction' => 'Nur stabile Versionen erhalten',
			'extensionsPanel.revokedBadge' => 'Zurückgezogen',
			'extensionsPanel.forceDisabledBadge' => 'Von Ham2K deaktiviert',
			'extensionsPanel.refusedBadge' => 'Nicht geladen',
			'extensionsPanel.downloadNotHttps' => 'Dieser Download erfolgt nicht über eine sichere Verbindung.',
			'extensionsPanel.downloadUnreachable' => ({required Object source}) => '${source} war für diese Erweiterung nicht erreichbar.',
			'extensionsPanel.detailsAction' => 'Details',
			'extensionsPanel.installedFromFile' => 'Aus einer Datei installiert',
			'extensionsPanel.detailsWhatItDoes' => 'Bietet Unterstützung für',
			'extensionsPanel.installedPreloaded' => 'Vorinstalliert',
			'extensionsPanel.hookAccount' => 'Kontoanmeldung',
			'extensionsPanel.hookCallNotes' => 'Rufzeichennotizen',
			'extensionsPanel.hookDataFile' => 'Offline-Daten',
			'extensionsPanel.hookExport' => 'Export',
			'extensionsPanel.hookLookup' => 'Rufzeichenabfragen',
			'extensionsPanel.hookScoring' => 'Wertung',
			'extensionsPanel.hookSpots' => 'Spots',
			'extensionsPanel.hookHunting' => ({required Object program}) => '${program} jagen',
			'extensionsPanel.hookActivating' => ({required Object program}) => '${program} aktivieren',
			'extensionsPanel.suggestedSection' => 'Vorgeschlagen',
			'extensionsPanel.moreAvailableSection' => ({required Object count}) => 'Weitere verfügbar (${count})',
			'home.newOperation' => 'Neuer Betrieb',
			'home.stationCallsign' => 'Stations-Rufzeichen',
			'home.titleOptional' => 'Titel (optional)',
			'home.emptyList' => 'Noch keine Betriebe. Erstelle einen, um mit dem Loggen zu beginnen.',
			'home.quickLookup' => 'Schnellabfrage',
			'home.nav.operations' => 'Betriebe',
			'home.nav.chase' => 'Jagd',
			'home.nav.logs' => 'Logs',
			'home.nav.maps' => 'Karten',
			'home.nav.settings' => 'Einstellungen',
			'home.panels.operations' => 'Betriebsliste',
			'home.panels.operationsDescription' => 'Deine Betriebe, die neuesten zuerst.',
			'home.panels.version' => 'Aktuelle Version',
			'home.panels.versionDescription' => 'Das Ham2K-Logo, der Name dieser App und der Build, den du verwendest.',
			'home.toggleNav' => 'Navigationsbeschriftungen ein- oder ausblenden',
			'home.logs.title' => 'Logs',
			'home.logs.titleFor' => 'Logs für',
			'home.logs.emptyCallsigns' => 'Noch keine QSOs geloggt',
			'home.logs.emptyQsos' => ({required Object call}) => 'Keine QSOs für ${call}',
			'home.logs.mapNoSelection' => 'Wähle ein QSO aus, um es auf der Karte zu sehen',
			'home.logs.searchHint' => 'Rufzeichen oder Name suchen',
			'home.logs.noSearchMatches' => 'Keine QSOs passen zu deiner Suche',
			'home.logs.readFailed' => 'Dieses Log konnte nicht gelesen werden',
			'home.logs.refreshFailed' => 'Dieses Log konnte nicht aktualisiert werden und wird daher so angezeigt, wie es zuletzt gelesen wurde',
			'home.logs.exportStale' => 'Dieses Log konnte nicht aktualisiert werden, und einem Export würde fehlen, was sich seitdem geändert hat',
			'home.logs.unreadable.banner' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} QSO in diesem Log konnte nicht gelesen werden', other: '${n} QSOs in diesem Log konnten nicht gelesen werden', ), 
			'home.logs.unreadable.exportRefused' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} QSO in diesem Log konnte nicht gelesen werden und würde in einem Export fehlen', other: '${n} QSOs in diesem Log konnten nicht gelesen werden und würden in einem Export fehlen', ), 
			'home.logs.unreadable.details' => 'Details…',
			'home.logs.unreadable.title' => 'Nicht lesbare QSOs',
			'home.logs.unreadable.intro' => 'Diese QSOs sind auf diesem Gerät gespeichert, aber ihre Daten sind beschädigt, daher lässt das Log sie aus. Kopiere die Details, um sie mit einer Support-Anfrage zu senden.',
			'home.logs.unreadable.notJson' => ({required Object detail}) => 'Kein gültiges JSON: ${detail}',
			'home.logs.unreadable.notAnObject' => ({required Object detail}) => 'Kein QSO-Datensatz: Die Daten sind JSON ${detail}',
			'home.logs.unreadable.operation' => ({required Object title}) => 'Betrieb: ${title}',
			'home.logs.unreadable.unknownOperation' => 'Betrieb auf diesem Gerät nicht gefunden',
			'home.logs.unreadable.operationLookupFailed' => 'Betrieb konnte nicht ermittelt werden',
			'home.logs.unreadable.storedData' => ({required Object count}) => 'Gespeicherte Daten (${count} Zeichen)',
			'home.logs.unreadable.copied' => 'Details in die Zwischenablage kopiert',
			'home.logs.unreadable.notCopied' => 'Details konnten nicht kopiert werden',
			'home.logs.titleAll' => 'Alle Logs',
			'home.logs.allCallsigns' => 'Alle Rufzeichen',
			'home.logs.noOperation' => 'Gehört zu keinem Betrieb',
			'home.logs.unsavedTitle' => 'Ungespeicherte Änderungen',
			'home.logs.unsavedBody' => 'Dieses QSO hat Änderungen, die du nicht gespeichert hast.',
			'home.logs.pendingDeleteBody' => 'Dieses QSO ist zum Löschen markiert.',
			'home.logs.editGone' => 'Nicht gespeichert: Dieses QSO ist nicht mehr in diesem Log.',
			'home.logs.discard' => 'Verwerfen',
			'home.logs.sheet.callsigns' => 'Stations-Rufzeichen',
			'home.logs.sheet.groupBy' => 'Gruppieren nach',
			'home.logs.sheet.period' => 'Zeitraum',
			'home.logs.groupBy.none' => 'Nicht gruppiert',
			'home.logs.groupBy.date' => 'Datum',
			'home.logs.groupBy.dx' => 'DX',
			'home.logs.groupBy.unknownContinent' => 'Unbekannter Kontinent',
			'home.logs.groupBy.unknownEntity' => 'Unbekannte Entität',
			'home.logs.groupBy.unknownDate' => 'Kein Datum',
			'home.logs.period.thisMonth' => 'Dieser Monat',
			'home.logs.period.last3Months' => 'Letzte 3 Monate',
			'home.logs.period.thisYear' => 'Dieses Jahr',
			'home.logs.period.lastYear' => 'Letztes Jahr',
			'home.logs.period.allTime' => 'Gesamter Zeitraum',
			'home.logs.period.custom' => 'Benutzerdefinierter Zeitraum',
			'home.logs.periodTitle.inSpan' => ({required Object span}) => '(${span})',
			'home.logs.periodTitle.custom' => 'Benutzerdefinierter Zeitraum',
			'home.logs.columns.date' => 'Datum',
			'home.logs.columns.time' => 'Zeit',
			'home.logs.columns.freq' => 'Frequenz',
			'home.logs.columns.mode' => 'Modus',
			'home.logs.columns.call' => 'Rufzeichen',
			'home.logs.columns.name' => 'Name',
			'home.logs.columns.station' => 'Station',
			'home.logs.columns.band' => 'Band',
			'home.logs.columns.sent' => 'Ges.',
			'home.logs.columns.rcvd' => 'Empf.',
			'home.logs.columns.grid' => 'Grid',
			'home.logs.columns.state' => 'Staat',
			'home.logs.columns.country' => 'Land',
			'home.logs.columns.refs' => 'Refs',
			'home.logs.columns.qsl' => 'QSL',
			'home.logs.imports.title' => 'Importe',
			'home.logs.imports.adif' => 'ADIF importieren…',
			'home.logs.imports.adifDescription' => 'Die Kontakte einer ADIF-Datei zu deinen Logs hinzufügen',
			'home.logs.imports.pullSection' => 'Von Diensten abrufen',
			'home.logs.imports.pullFrom' => ({required Object service, required Object destination}) => '${service} · ${destination}',
			'home.logs.imports.lastPulled' => ({required Object date}) => 'Zuletzt abgerufen: ${date}',
			'home.logs.imports.neverPulled' => 'Noch nie abgerufen: Der erste Abruf holt alles',
			'home.logs.imports.pullEverything' => 'Alles abrufen',
			'home.logs.imports.pulling' => ({required Object service}) => 'Rufe von ${service} ab…',
			'home.logs.imports.pullFailed' => ({required Object service, required Object error}) => 'Von ${service} konnte nicht abgerufen werden: ${error}',
			'home.logs.imports.pullsUnavailable' => 'Dienste sind gerade nicht verfügbar',
			'home.logs.qsl.lotw' => 'LoTW',
			'home.logs.qsl.card' => 'QSL-Karte',
			'home.logs.qsl.qrz' => 'QRZ.com',
			'home.logs.qsl.eqsl' => 'eQSL',
			'home.logs.qsl.clublog' => 'Club Log',
			'home.logs.panels.qsos' => 'QSO-Log',
			'home.logs.panels.qsosDescription' => 'Die QSOs des ausgewählten Rufzeichens, über alle Betriebe hinweg.',
			'home.logs.panels.info' => 'Info',
			'home.logs.panels.infoDescription' => 'Gesamtzahl der QSOs oder die Rufzeichenabfrage des ausgewählten QSOs.',
			'home.logs.panels.map' => 'Karte',
			'home.logs.panels.mapDescription' => 'Der Standort des ausgewählten QSOs.',
			'home.logs.import.fileCallsigns' => ({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Rufzeichen: ${calls}', other: 'Rufzeichen: ${calls}', ), 
			'home.logs.import.noStationCall' => 'Kein Stations-Rufzeichen',
			'home.logs.import.date' => ({required Object date}) => 'Datum: ${date}',
			'home.logs.import.dateRange' => ({required Object range}) => 'Zeitraum: ${range}',
			'home.logs.import.skippedOne' => '1 Datensatz konnte nicht gelesen werden',
			'home.logs.import.skippedOther' => ({required Object count}) => '${count} Datensätze konnten nicht gelesen werden',
			'home.logs.import.readingTitle' => 'Lese ADIF-Datei…',
			'home.logs.import.parsingTitle' => 'Verarbeite Datensätze…',
			'home.logs.import.comparingTitle' => 'Vergleiche mit früheren Importen…',
			'home.logs.import.checkingTitle' => 'Suche nach Duplikaten…',
			'home.logs.import.importingTitle' => 'Importiere QSOs…',
			'home.logs.import.readingDetail' => ({required Object kb}) => '${kb} kB',
			'home.logs.import.checkingDetail' => ({required Object done, required Object total}) => '${done} von ${total} geprüft',
			'home.logs.import.parsingDetail' => ({required Object done, required Object total}) => '${done} von ${total} kB',
			'home.logs.import.comparingDetail' => ({required Object done, required Object total}) => '${done} von ${total} verglichen',
			'home.logs.import.importingDetail' => ({required Object imported, required Object total}) => '${imported} von ${total} importiert',
			'home.logs.review.sheet' => 'Prüflisten',
			'home.logs.review.title' => 'Prüfung',
			'home.logs.review.column' => 'Problem',
			'home.logs.review.count' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} QSO zu prüfen', other: '${n} QSOs zu prüfen', ), 
			'home.logs.review.pin' => 'Für später behalten',
			'home.logs.review.unpin' => 'Nicht mehr behalten',
			'home.logs.review.dismissAll' => 'Alle ausblenden',
			'home.logs.review.close' => 'Zurück zum Log',
			'home.logs.review.dismiss' => 'Ausblenden',
			'home.logs.review.restore' => 'Wiederherstellen',
			'home.logs.review.edited' => 'Seitdem bearbeitet',
			'home.logs.review.empty' => 'Hier gibt es nichts mehr zu prüfen',
			'home.logs.review.gone' => 'Diese Prüfliste gibt es nicht mehr',
			'chase.operatorPrefix' => 'op',
			'chase.chasing' => 'jagt',
			'chase.goalsTwo' => ({required Object first, required Object second}) => '${first} & ${second}',
			'chase.goalsMore' => ({required Object first, required Object second}) => '${first}, ${second} & mehr',
			'chase.station.title' => 'Jagdstation',
			'chase.station.stationLabel' => 'Station: ',
			'chase.station.operatorLabel' => 'Op: ',
			'chase.station.noLocation' => 'Kein Standort',
			'chase.periodInline.today' => 'heute',
			'chase.periodInline.thisWeek' => 'diese Woche',
			'chase.periodInline.last14Days' => 'in den letzten 14 Tagen',
			'chase.periodInline.thisMonth' => 'diesen Monat',
			'chase.periodStats.today' => 'Statistik für heute',
			'chase.periodStats.thisWeek' => 'Statistik für diese Woche',
			'chase.periodStats.last14Days' => 'Statistik der letzten 14 Tage',
			'chase.periodStats.thisMonth' => 'Statistik für diesen Monat',
			'chase.period.today' => 'Heute',
			'chase.period.thisWeek' => 'Diese Woche',
			'chase.period.last14Days' => 'Letzte 14 Tage',
			'chase.period.thisMonth' => 'Dieser Monat',
			'chase.goals.title' => 'Jagdziele',
			'chase.goals.remove' => ({required Object name}) => '${name} nicht mehr jagen',
			'chase.goals.extensionsTitle' => 'Weitere Jagdprogramme',
			'chase.goals.setSetting' => ({required Object label}) => '${label} festlegen',
			'chase.goals.settingTitle' => ({required Object program, required Object label}) => '${program} ${label}',
			'chase.goals.invalidGrid' => ({required Object grid}) => '${grid} ist kein gültiger Grid',
			'chase.panels.logging' => 'QSOs',
			'chase.panels.loggingDescription' => 'Logging-Steuerungen über den im Zeitraum gejagten QSOs.',
			'chase.panels.info' => 'Info',
			'chase.panels.infoDescription' => 'Das gerade geloggte Rufzeichen oder die Statistik des Zeitraums.',
			'chase.panels.spots' => 'Spots',
			'chase.panels.spotsDescription' => 'Gespottete Stationen in der Luft, bereit zum Jagen.',
			'chase.panels.map' => 'Karte',
			'chase.panels.mapDescription' => 'Die QSOs des Zeitraums und die gerade geloggte Station.',
			'chase.claims.checking' => 'Prüfe QSOs für die Jagd',
			'chase.claims.rebuilding' => ({required Object program}) => 'Prüfe das Log für ${program}',
			'chase.claims.progress' => ({required Object done, required Object total}) => '${done} von ${total} QSOs',
			'chase.notice.newRef' => ({required Object program}) => 'Neu: ${program}',
			'chase.notice.newRefGuess' => ({required Object program}) => 'Wahrscheinlich neu: ${program}',
			'chase.notice.newBand' => ({required Object program}) => 'Neues ${program}-Band',
			'chase.notice.newBandGuess' => ({required Object program}) => 'Wahrscheinlich neues ${program}-Band',
			'chase.notice.newMode' => ({required Object program}) => 'Neuer ${program}-Modus',
			'chase.notice.newModeGuess' => ({required Object program}) => 'Wahrscheinlich neuer ${program}-Modus',
			'chase.notice.unconfirmed' => ({required Object program}) => '${program} unbestätigt',
			'chase.notice.programGuess' => ({required Object notice}) => 'Wahrscheinlich ${notice}',
			'chase.alerts.title' => 'Alarme',
			'chase.alerts.newRef' => 'Neue Referenz',
			'chase.alerts.newBand' => 'Neues Band',
			'chase.alerts.newMode' => 'Neuer Modus',
			'chase.alerts.unconfirmed' => 'Unbestätigt',
			'chase.checklists' => 'Jagdfortschritt',
			'chase.imports.importFrom' => ({required Object label}) => '${label} importieren',
			'chase.imports.pickTitle' => ({required Object file}) => '${file} importieren als',
			'chase.imports.done' => ({required Object count, required Object program, required Object file}) => '${count} ${program}-Einträge aus ${file} importiert',
			'chase.imports.doneSkipped' => ({required Object count, required Object program, required Object file, required Object skipped}) => '${count} ${program}-Einträge aus ${file} importiert, ${skipped} nicht lesbare übersprungen',
			'chase.imports.nothing' => ({required Object file, required Object program}) => '${file} enthält nichts, was ${program} importieren kann',
			'chase.imports.failed' => ({required Object program, required Object file}) => '${program} konnte ${file} nicht lesen',
			'chase.imports.unreadable' => ({required Object program, required Object skipped, required Object file}) => '${program} konnte keinen der ${skipped} Datensätze in ${file} lesen',
			'chase.imports.noProgram' => ({required Object file}) => 'Kein Jagdprogramm importiert ${file}',
			'dialogs.operationDetails' => 'Betriebs-Details',
			'dialogs.activities' => 'Aktivitäten',
			'dialogs.stationCallsign' => 'Stations-Rufzeichen',
			'dialogs.advanced' => 'Erweitert',
			'dialogs.operatingPosition' => 'Funkplatz (Mehrstationsbetrieb)',
			'dialogs.stationOwnerCall' => 'Rufzeichen des Stationsinhabers',
			'dialogs.assistance' => 'Unterstützung',
			'dialogs.assistanceDescription' => 'Spotting-Dienste und andere Informationsquellen nutzen',
			'dialogs.selfSpotting' => 'Selbstspot',
			'dialogs.selfSpottingDescription' => 'Funktionen erlauben, die deine eigene Frequenz melden',
			'dialogs.disabledByRules' => ({required Object rules}) => 'Deaktiviert, um die Regeln von ${rules} einzuhalten',
			'dialogs.lookupDespiteAssistance.title' => 'Online nachschlagen?',
			'dialogs.lookupDespiteAssistance.body' => 'Unterstützung ist für diesen Betrieb deaktiviert. „Alle QSOs nachschlagen“ nutzt für diesen einen Durchgang Online-Dienste wie QRZ.',
			'dialogs.lookupDespiteAssistance.bodyRules' => ({required Object rules}) => 'Unterstützung ist für diesen Betrieb deaktiviert, um die Regeln von ${rules} einzuhalten. „Alle QSOs nachschlagen“ nutzt für diesen einen Durchgang Online-Dienste wie QRZ.',
			'dialogs.lookupDespiteAssistance.action' => 'Online nachschlagen',
			'dialogs.notes' => 'Notizen',
			'dialogs.deleteOperationTitle' => 'Betrieb löschen',
			'dialogs.purgeTestsTitle' => 'Testbetriebe endgültig löschen',
			'dialogs.purgeTestsBody' => 'Dies löscht diese Testbetriebe und ihre QSOs dauerhaft. Diese Aktion kann nicht rückgängig gemacht werden.',
			'dialogs.purgeTestsLooseQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Dazu ${count} Testkontakt, der zu keinem Betrieb gehört.', other: 'Dazu ${count} Testkontakte, die zu keinem Betrieb gehören.', ), 
			'dialogs.purgeTestsAction' => 'Endgültig löschen',
			'dialogs.syncAllTitle' => 'Log dieses Geräts ersetzen?',
			'dialogs.syncAllBody' => ({required Object qsos}) => 'SYNCALL sichert und löscht ${qsos} von diesem Gerät und lädt dann das Log des Kontos erneut vom Server herunter. Die Sicherung bleibt in der Datenbank dieses Geräts.',
			'dialogs.syncAllUnsynced' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} QSO wurde noch nicht synchronisiert – der Server hat es nie erhalten, und es kommt NICHT zurück.', other: '${n} QSOs wurden noch nicht synchronisiert – der Server hat sie nie erhalten, und sie kommen NICHT zurück.', ), 
			'dialogs.syncAllAction' => 'Löschen und neu synchronisieren',
			'dialogs.receivedPurgesTitle' => 'Testbetriebe anderswo entfernt',
			'dialogs.receivedPurgesBody' => 'Diese wurden auf einem anderen Gerät als Testbetriebe gelöscht. Auch hier entfernen? Das löscht sie und ihre QSOs dauerhaft und kann nicht rückgängig gemacht werden.',
			'dialogs.receivedPurgesAction' => 'Entfernen',
			'dialogs.callChange.invalidCallsign' => ({required Object call}) => 'Ungültiges Rufzeichen: ${call}',
			'dialogs.callChange.invalidCallsigns' => ({required Object calls}) => 'Ungültige Rufzeichen: ${calls}',
			'dialogs.callChange.operatorSoFar' => ({required Object previous, required Object typed}) => 'Bisher hat ${previous} gefunkt. ${typed} wird für neue Kontakte eingetragen.',
			'dialogs.callChange.operatorNoneSoFar' => ({required Object typed}) => 'Bisher ist kein Operator eingetragen. ${typed} wird für neue Kontakte eingetragen.',
			'dialogs.callChange.operatorSeveral' => ({required Object calls, required Object typed}) => 'Dieser Betrieb hat bereits Kontakte von ${calls}. ${typed} wird nur für neue eingetragen.',
			'dialogs.callChange.operatorRestamp' => ({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${typed} auch als Operator des bereits geloggten Kontakts eintragen', other: '${typed} auch als Operator aller ${count} bereits geloggten Kontakte eintragen', ), 
			'dialogs.callChange.operatorSeveralStations' => 'Bei mehreren Stationen in der Luft werden getrennte Operatoren nicht unterstützt',
			'dialogs.callChange.contactsUnreadable' => 'Die Kontakte dieses Betriebs konnten nicht gelesen werden, daher wird beim Ändern eines Rufzeichens hier keine Aktualisierung angeboten',
			'dialogs.callChange.restampFailed' => ({required Object error}) => 'Die bereits geloggten Kontakte konnten nicht aktualisiert werden, daher wurde nichts geändert: ${error}',
			'dialogs.callChange.restampShortfall' => ({required Object written, required Object planned}) => '${written} von ${planned} Kontakten wurden aktualisiert – die übrigen sind nicht mehr in diesem Betrieb',
			'operation.deletedReadOnly' => 'Dieser Betrieb ist gelöscht. Stelle ihn wieder her, um zu loggen oder Änderungen vorzunehmen.',
			'operation.tabs.qsos' => ({required Object count}) => '${count} QSOs',
			'operation.tabs.info' => 'INFO',
			'operation.tabs.spots' => 'SPOTS',
			'operation.tabs.map' => 'KARTE',
			'operation.tabs.qsosPlain' => 'QSOs',
			'operation.tabs.clock' => 'Uhr',
			'operation.tabs.weather' => 'Wetter',
			'operation.tabs.website' => 'Website',
			'operation.tabs.remoteScreen' => 'Remote-Bildschirm',
			'operation.tabs.solar' => 'Solar',
			'operation.tabs.radio' => 'Funkgerät',
			'operation.tabs.summaries' => 'Betriebszusammenfassungen',
			'operation.positions.nobodyYet' => 'Noch teilen keine anderen Funkplätze diesen Betrieb.',
			'operation.positions.positionLabel' => ({required Object number}) => 'Pos: ${number}',
			'operation.positions.operatorLabel' => ({required Object call}) => 'Op: ${call}',
			'operation.positions.unnamedPosition' => 'Anderer Funkplatz',
			'operation.positions.thisDevice' => 'Unser Funkplatz',
			'operation.positions.nameIn' => ' in ',
			'operation.positions.panelTitle' => 'Funkplätze',
			'operation.positions.panelDescription' => 'Was jeder Funkplatz, der diesen Betrieb teilt, gerade loggt.',
			'operation.deleteOperation' => 'Betrieb löschen',
			'operation.loggingControlsStale' => 'Aktivitätsfelder sind evtl. veraltet – öffne den Betrieb erneut, um sie zu aktualisieren',
			'operation.scoringQsos' => 'QSOs werden gewertet',
			'operation.vfoKeysNoFrequency' => 'Keine Ausgangsfrequenz zum Abstimmen – gib eine ein oder verbinde ein Funkgerät',
			'operation.spotKeysNoneUp' => 'Keine weiteren Spots bandaufwärts',
			'operation.spotKeysNoneDown' => 'Keine weiteren Spots bandabwärts',
			'operation.spotKeysNoMultUp' => 'Keine weiteren neuen Multiplikatoren bandaufwärts',
			'operation.spotKeysNoMultDown' => 'Keine weiteren neuen Multiplikatoren bandabwärts',
			'operation.spotKeysWrappedUp' => 'Zum unteren Bandende gesprungen',
			'operation.spotKeysWrappedDown' => 'Zum oberen Bandende gesprungen',
			'operation.generalOperation' => 'Allgemeiner Betrieb',
			'operation.lifecycle.paused' => 'Pausiert',
			'operation.lifecycle.pausedFor' => ({required Object time}) => 'Pausiert für ${time}',
			'operation.lifecycle.completed' => 'Betrieb abgeschlossen',
			'operation.lifecycle.start' => 'Start markieren',
			'operation.lifecycle.pause' => 'Pausieren',
			'operation.lifecycle.continueOperation' => 'Fortsetzen',
			'operation.lifecycle.restart' => 'Neu starten',
			'operation.lifecycle.exports' => 'Exporte',
			'operation.lifecycle.end' => 'Betrieb beenden',
			'operation.lifecycle.moveFailed' => 'Status des Betriebs konnte nicht geändert werden',
			'operation.lifecycle.started' => 'Gestartet',
			'operation.lifecycle.restarted' => 'Neu gestartet',
			'operation.lifecycle.restartedAfter' => ({required Object name, required Object time}) => '${name} nach ${time}',
			'operation.lifecycle.finished' => 'Beendet',
			'operation.lifecycle.finishedWith' => ({required Object name, required Object qsos, required Object time}) => '${name}, mit ${qsos} in ${time}',
			'operation.lifecycle.lastExportAgo' => ({required Object time}) => 'Letzter Export\n${time}',
			'operation.lifecycle.lastExportOn' => ({required Object date}) => 'Letzter Export am\n${date}',
			'operation.lifecycle.justNow' => 'gerade eben',
			'operation.lifecycle.minutesAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'vor ${count} Minute', other: 'vor ${count} Minuten', ), 
			'operation.lifecycle.hoursAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'vor ${count} Stunde', other: 'vor ${count} Stunden', ), 
			'operation.titleFor' => ({required Object value}) => 'für ${value}',
			'operation.titleAt' => ({required Object value}) => 'bei ${value}',
			'operation.segmentNow' => ({required Object description}) => 'Jetzt ${description}',
			'operation.testOperationSuffix' => 'Test',
			'operation.menu.showRstFields' => 'RST-Felder anzeigen',
			'operation.menu.showStateField' => 'Bundesstaaten-Feld anzeigen',
			'operation.menu.showGridField' => 'Grid-Feld anzeigen',
			'operation.menu.showOptionalFields' => 'Optionale Logging-Felder anzeigen',
			'operation.menu.includeOurExchange' => 'Unseren Austausch in die Logging-Felder aufnehmen',
			'operation.menu.showDeletedQsos' => 'Gelöschte QSOs anzeigen',
			'operation.menu.showDeletedOps' => 'Gelöschte Betriebe anzeigen',
			'operation.menu.showQsoNumbers' => 'QSO-Nummern anzeigen',
			'operation.menu.lookupAllQsos' => 'Alle QSOs nachschlagen',
			'operation.menu.loggingSettingsTitle' => 'Logging-Einstellungen',
			'operation.menu.actionsSection' => 'Aktionen',
			'operation.layout.title' => 'Panel hinzufügen',
			'operation.layout.availableSection' => 'Verfügbare Panels',
			'operation.layout.panelSettings' => ({required Object panel}) => 'Einstellungen für ${panel}',
			'operation.layout.panelSettingsAction' => 'Panel-Einstellungen',
			'operation.layout.panelImportFile' => 'Aus Datei importieren…',
			'operation.layout.panelExportFile' => 'In Datei exportieren…',
			_ => null,
		} ?? switch (path) {
			'operation.layout.panelFileSaved' => ({required Object location}) => 'Unter ${location} gespeichert',
			'operation.layout.panelFileFailed' => ({required Object error}) => 'Datei konnte nicht gespeichert werden: ${error}',
			'operation.layout.panelFileUnreadable' => ({required Object error}) => 'Diese Datei konnte nicht gelesen werden: ${error}',
			'operation.layout.panelImportFailed' => ({required Object panel}) => '${panel} konnte diese Datei nicht übernehmen',
			'operation.layout.panelMenuFailed' => ({required Object panel, required Object entry}) => '${panel} konnte ${entry} nicht ausführen',
			'operation.layout.panelSettingsFailed' => ({required Object panel}) => '${panel} konnte die Einstellungen nicht behalten',
			'operation.layout.viewName' => 'Betriebsansicht',
			'operation.layout.viewOptions' => 'Layout-Optionen der Ansicht',
			'operation.layout.viewTitleBuiltIn' => 'Diese Ansicht ist fest in die App eingebaut, ebenso ihr Name',
			'operation.layout.resetOptions' => 'Standardwerte wiederherstellen',
			'operation.layout.removePane' => 'Entfernen',
			'operation.layout.resetPaneConfirm' => ({required Object panel}) => '${panel} auf die Standardwerte zurücksetzen?',
			'operation.layout.resetPaneConfirmBody' => 'Titel, Kopfzeile und Größe werden auf die Standardwerte zurückgesetzt. Der Rest des Layouts bleibt unverändert.',
			'operation.layout.resetViewConfirm' => 'Diese Ansicht auf ihr Standard-Layout zurücksetzen?',
			'operation.layout.resetViewConfirmBody' => 'Die Panels kehren zu ihrer Standardanordnung zurück, und die Optionen der Ansicht und aller Panels werden auf die Standardwerte zurückgesetzt.',
			'operation.layout.paneOptionsTitle' => ({required Object panel}) => 'Layout-Einstellungen für ${panel}',
			'operation.layout.paneTitle' => 'Titel',
			'operation.layout.paneShowHeader' => 'Kopfzeile anzeigen',
			'operation.layout.paneShowHeaderTabset' => 'Wird immer angezeigt, solange dieser Bereich eine Gruppe teilt – über die Kopfzeile erreicht man die anderen',
			'operation.layout.paneInherit' => 'Wie in der App',
			'operation.layout.searchHint' => 'Panels durchsuchen',
			'operation.layout.noPanelsMatch' => 'Kein Panel passt zu deiner Suche.',
			'operation.layout.nothingToAdd' => 'Diese Ansicht enthält bereits alle möglichen Panels',
			'operation.layout.addPanel' => ({required Object panel}) => '${panel} hinzufügen',
			'operation.layout.showPreview' => ({required Object panel}) => 'Vorschau von ${panel}',
			'operation.layout.missingExtension' => ({required Object name}) => 'Erweiterung „${name}“ fehlt',
			'operation.layout.missingExtensionEnable' => 'Aktivieren',
			'operation.layout.missingExtensionInstall' => 'Installieren…',
			'operation.layout.missingExtensionWontRun' => 'Diese Version läuft nicht. Aktualisiere sie unter Einstellungen › Erweiterungen.',
			'operation.layout.missingExtensionUnavailable' => 'In dieser App nicht verfügbar',
			'operation.layout.missingExtensionNotInCatalog' => 'Nicht im Katalog',
			'operation.layout.missingExtensionCatalogUnreachable' => 'Katalog nicht erreichbar. Versuche es erneut',
			'operation.layout.missingExtensionFailed' => 'Das hat nicht geklappt. Versuche es erneut',
			'operation.layout.previewUnavailable' => 'Das Vorschaubild dieses Panels konnte nicht angezeigt werden.',
			'operation.layout.nestedPaneTitle' => 'Mehr',
			'operation.layout.layouts.defaultName' => 'Standard',
			'operation.layout.layouts.untitledName' => ({required Object number}) => 'Layout ${number}',
			'operation.layout.layouts.switcherLabel' => ({required Object name}) => 'Layout: ${name}',
			'operation.layout.layouts.menuNew' => 'Neu…',
			'operation.layout.layouts.menuExport' => 'Exportieren…',
			'operation.layout.layouts.menuImport' => 'Import…',
			'operation.layout.layouts.menuTitle' => 'Layouts',
			'operation.layout.layouts.newTitle' => 'Neues Layout',
			'operation.layout.layouts.editTitle' => 'Layout bearbeiten',
			'operation.layout.layouts.edit' => 'Bearbeiten',
			'operation.layout.layouts.duplicateCurrent' => 'Aktuelles Layout duplizieren',
			'operation.layout.layouts.startFromDefault' => 'Mit dem Standard-Layout beginnen',
			'operation.layout.layouts.nameLabel' => 'Name',
			'operation.layout.layouts.descriptionLabel' => 'Beschreibung',
			'operation.layout.layouts.create' => 'Erstellen',
			'operation.layout.layouts.leaveEditTitle' => ({required Object name}) => 'Änderungen an „${name}“ speichern?',
			'operation.layout.layouts.leaveEditBody' => 'Dieses Layout enthält Änderungen, die du noch nicht gespeichert hast.',
			'operation.layout.layouts.discard' => 'Verwerfen',
			'operation.layout.layouts.deleteTitle' => 'Dieses Layout löschen?',
			'operation.layout.layouts.deleteBody' => ({required Object name}) => 'Bist du sicher, dass du das Layout „${name}“ löschen möchtest?',
			'operation.layout.layouts.exportTitle' => 'Layout exportieren',
			'operation.layout.layouts.exportPick' => 'Zu exportierende Panels',
			'operation.layout.layouts.tabSet' => 'Tab-Gruppe',
			'operation.layout.layouts.exportAction' => 'Exportieren',
			'operation.layout.layouts.exported' => ({required Object location}) => 'Layout unter ${location} gespeichert',
			'operation.layout.layouts.exportFailed' => ({required Object error}) => 'Layout konnte nicht exportiert werden: ${error}',
			'operation.layout.layouts.importTitle' => 'Layout importieren',
			'operation.layout.layouts.importFromOtherView' => ({required Object view}) => 'Für die Ansicht „${view}“ erstellt: Panels, die es nur in dieser Ansicht gibt, werden weggelassen.',
			'operation.layout.layouts.viewHome' => 'Start',
			'operation.layout.layouts.viewOperation' => 'Betrieb',
			'operation.layout.layouts.viewLogs' => 'Logs',
			'operation.layout.layouts.viewChase' => 'Jagd',
			'operation.layout.layouts.importAsNew' => 'Als neues Layout',
			'operation.layout.layouts.importReplace' => 'Anstelle dieses Layouts',
			'operation.layout.layouts.importAdd' => 'Zusätzlich zu diesem Layout',
			'operation.layout.layouts.importAddHint' => 'Die Panels kommen in eine neue Spalte rechts.',
			'operation.layout.layouts.importPick' => 'Zu importierende Panels',
			'operation.layout.layouts.importReplaceSettings' => 'Einstellungen der hier bereits eingerichteten Panels ersetzen',
			'operation.layout.layouts.importAction' => 'Import',
			'operation.layout.layouts.importUnreadable' => ({required Object filename, required Object problem}) => '${filename} ist kein Layout, das diese App lesen kann: ${problem}',
			'operation.layout.layouts.problemNotYaml' => ({required Object line}) => 'der Text ist kein gültiges YAML (Zeile ${line})',
			'operation.layout.layouts.problemNotLayoutFile' => 'es ist keine Ham2K-Layout-Datei',
			'operation.layout.layouts.problemNewerVersion' => 'es wurde von einer neueren Version der App geschrieben',
			'operation.layout.layouts.problemNoArrangement' => 'es enthält keine Anordnung',
			'operation.layout.layouts.problemMalformed' => 'ein Teil davon entspricht nicht dem Layout-Format',
			'operation.layout.layouts.problemTooLarge' => 'es ist zu groß',
			'operation.layout.layouts.importPickerFailed' => ({required Object error}) => 'Datei konnte nicht geöffnet werden: ${error}',
			'operation.layout.layouts.importFailed' => ({required Object error}) => 'Layout konnte nicht importiert werden: ${error}',
			'operation.layout.layouts.duplicateFailed' => ({required Object error}) => 'Layout konnte nicht kopiert werden: ${error}',
			'operation.layout.layouts.importNothing' => 'Kein Panel ausgewählt, daher wurde nichts importiert.',
			'operation.layout.layouts.importSkipped' => ({required Object panels}) => 'Weggelassen: ${panels}',
			'operation.layout.layouts.importKeptPinned' => ({required Object panels}) => '${panels} beibehalten: Die Anordnung für kleine Bildschirme kommt nicht ohne aus.',
			'operation.layout.layouts.notOffered' => 'In dieser Ansicht nicht verfügbar',
			'operation.layout.layouts.alreadyPlaced' => 'Bereits in diesem Layout',
			'operation.layout.layouts.needsExtension' => ({required Object name}) => 'Benötigt ${name}',
			'operation.layout.layouts.listRecoveredTitle' => 'Layout-Namen konnten nicht gelesen werden',
			'operation.layout.layouts.listRecoveredBody' => 'Die Layout-Liste dieser Ansicht konnte nicht gelesen werden. Alle Layouts sind noch da, nummeriert statt benannt.',
			'operation.layout.editLayout' => 'Layout bearbeiten',
			'operation.layout.editingLayout' => 'Layout wird bearbeitet',
			'operation.layout.editingLayoutShort' => 'Bearbeitung',
			'operation.layout.revertLayout' => 'Layout-Änderungen verwerfen',
			'operation.layout.done' => 'Fertig',
			'operation.layout.layoutUnreadableTitle' => 'Layout konnte nicht gelesen werden',
			'operation.layout.layoutUnreadableBody' => 'Dein gespeichertes Layout konnte nicht gelesen werden, daher wird stattdessen die Standardanordnung angezeigt. Dein Original wird erst überschrieben, wenn du dich entscheidest, sie zu behalten.',
			'operation.layout.layoutUnreadableAction' => 'Dieses Layout verwenden',
			'operation.layout.panelRenderFailed' => ({required Object panel}) => '${panel} konnte nicht angezeigt werden',
			'operation.layout.panelOverCharacters' => ({required Object panel, required Object max}) => '${panel} konnte nicht angezeigt werden: Es wurden mehr als ${max} Zeichen gesendet',
			'operation.layout.panelOverElements' => ({required Object panel, required Object max}) => '${panel} konnte nicht angezeigt werden: Die Grafik hat mehr als ${max} Elemente',
			'operation.layout.panelOverDepth' => ({required Object panel, required Object max}) => '${panel} konnte nicht angezeigt werden: Die Grafik ist mehr als ${max} Stufen tief verschachtelt',
			'operation.layout.panelNotArtwork' => ({required Object panel}) => '${panel} konnte nicht angezeigt werden: Die Grafik ist nicht in sich abgeschlossen',
			'operation.layout.panelOverLayers' => ({required Object panel, required Object max}) => '${panel} konnte nicht angezeigt werden: Die Szene hat mehr als ${max} Ebenen',
			'operation.layout.panelOverControls' => ({required Object panel, required Object max}) => '${panel} konnte nicht angezeigt werden: Die Szene hat mehr als ${max} Steuerungen',
			'operation.layout.panelOverItems' => ({required Object panel, required Object max}) => '${panel} konnte nicht angezeigt werden: Ein Teil der Szene hat mehr als ${max} Einträge',
			'operation.layout.panelOverStringLength' => ({required Object panel, required Object max}) => '${panel} konnte nicht angezeigt werden: Ein Text der Szene ist länger als ${max} Zeichen',
			'operation.layout.panelOverLayoutDepth' => ({required Object panel, required Object max}) => '${panel} konnte nicht angezeigt werden: Das Layout ist mehr als ${max} Stufen tief verschachtelt',
			'operation.layout.panelRenderRetry' => 'Erneut versuchen',
			'operation.layout.panelActionFailed' => 'Diese Panel-Aktion ist fehlgeschlagen. Versuche es erneut.',
			'operation.layout.panels.loggingDescription' => 'Das Log und die Eingabefelder',
			'operation.layout.panels.infoDescription' => 'Was wir über die Gegenstation wissen',
			'operation.layout.panels.infoTheme' => 'Design',
			'operation.layout.panels.infoThemeApp' => 'Automatisch',
			'operation.layout.panels.infoThemeGray' => 'Grau',
			'operation.layout.panels.infoThemeMuted' => 'Gedeckt',
			'operation.layout.panels.infoThemeContrast' => 'Kontrast',
			'operation.layout.panels.infoThemeTeal' => 'Petrol',
			'operation.layout.panels.infoChecklistStyle' => 'Checklistenstil',
			'operation.layout.panels.infoHighlightPending' => 'Ausstehende hervorheben',
			'operation.layout.panels.infoHighlightWorked' => 'Gearbeitete hervorheben',
			'operation.layout.panels.spotsDescription' => 'Spots aus den Clustern und Aktivitätsprogrammen',
			'operation.layout.panels.mapDescription' => 'Wo die Kontakte sind',
			'operation.layout.panels.summariesDescription' => 'Statistiken und Punkte des Betriebs, in den Abschnitten und der Reihenfolge deiner Wahl',
			'operation.layout.panels.summariesSections' => 'Abschnitte und Reihenfolge',
			'operation.layout.panels.summariesDays' => 'Pro Tag',
			'operation.layout.panels.summariesReset' => 'Liste zurücksetzen',
			'operation.layout.panels.summariesAllHidden' => 'Alle Abschnitte sind ausgeblendet. Wähle in den Einstellungen dieses Panels, welche angezeigt werden.',
			'operation.layout.panels.clockDescription' => 'Eine Uhr in beliebiger Zeitzone',
			'operation.layout.panels.clockFace' => 'Anzeige',
			'operation.layout.panels.clockFaceLcd' => 'LCD',
			'operation.layout.panels.clockFaceAnalog' => 'Analog',
			'operation.layout.panels.clockZone' => 'Zeitzone',
			'operation.layout.panels.clockZoneUtc' => 'UTC',
			'operation.layout.panels.clockZoneDevice' => 'Dieses Gerät',
			'operation.layout.panels.clockShowSeconds' => 'Sekunden anzeigen',
			'operation.layout.panels.weatherDescription' => 'Das Wetter jetzt und in den nächsten acht Stunden, dort, wo du funkst',
			'operation.layout.panels.weatherUseOperationLocation' => 'Standort des Betriebs verwenden',
			'operation.layout.panels.weatherLocation' => 'Standort',
			'operation.layout.panels.weatherLocationDescription' => 'Ein Grid (FN31pr) oder Breite,Länge. Wird ignoriert, solange „Standort des Betriebs verwenden“ aktiviert ist.',
			'operation.layout.panels.weatherNoLocation' => 'Kein Standort gesetzt. Gib diesem Panel in seinen Einstellungen einen Standort oder platziere es in einem Betrieb, der einen hat.',
			'operation.layout.panels.weatherBadLocation' => ({required Object location}) => 'Der Standort ${location} konnte nicht gelesen werden. Verwende einen Grid wie FN31pr oder 42.36,-71.06.',
			'operation.layout.panels.weatherUnreachable' => 'Open-Meteo nicht erreichbar – kein Netzwerk? Neuer Versuch in Kürze.',
			'operation.layout.panels.weatherUnreadable' => 'Open-Meteo hat geantwortet, aber nichts Lesbares geliefert. Neuer Versuch in Kürze.',
			'operation.layout.panels.weatherGusts' => ({required Object speed}) => 'Böen ${speed}',
			'operation.layout.panels.panelAgeNow' => 'gerade eben',
			'operation.layout.panels.panelAgeMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'vor ${count} min', other: 'vor ${count} min', ), 
			'operation.layout.panels.panelAgeHours' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'vor ${count} h', other: 'vor ${count} h', ), 
			'operation.layout.panels.weatherConditions.unknown' => 'Unbekannt',
			'operation.layout.panels.weatherConditions.sunny' => 'Sonnig',
			'operation.layout.panels.weatherConditions.clear' => 'Klar',
			'operation.layout.panels.weatherConditions.mainlySunny' => 'Überwiegend sonnig',
			'operation.layout.panels.weatherConditions.mainlyClear' => 'Überwiegend klar',
			'operation.layout.panels.weatherConditions.partlyCloudy' => 'Teilweise bewölkt',
			'operation.layout.panels.weatherConditions.cloudy' => 'Bewölkt',
			'operation.layout.panels.weatherConditions.foggy' => 'Neblig',
			'operation.layout.panels.weatherConditions.rimeFog' => 'Reifnebel',
			'operation.layout.panels.weatherConditions.lightDrizzle' => 'Leichter Nieselregen',
			'operation.layout.panels.weatherConditions.drizzle' => 'Nieselregen',
			'operation.layout.panels.weatherConditions.heavyDrizzle' => 'Starker Nieselregen',
			'operation.layout.panels.weatherConditions.lightFreezingDrizzle' => 'Leichter gefrierender Nieselregen',
			'operation.layout.panels.weatherConditions.freezingDrizzle' => 'Gefrierender Nieselregen',
			'operation.layout.panels.weatherConditions.lightRain' => 'Leichter Regen',
			'operation.layout.panels.weatherConditions.rain' => 'Regen',
			'operation.layout.panels.weatherConditions.heavyRain' => 'Starker Regen',
			'operation.layout.panels.weatherConditions.lightFreezingRain' => 'Leichter gefrierender Regen',
			'operation.layout.panels.weatherConditions.freezingRain' => 'Gefrierender Regen',
			'operation.layout.panels.weatherConditions.lightSnow' => 'Leichter Schneefall',
			'operation.layout.panels.weatherConditions.snow' => 'Schneefall',
			'operation.layout.panels.weatherConditions.heavySnow' => 'Starker Schneefall',
			'operation.layout.panels.weatherConditions.snowGrains' => 'Schneegriesel',
			'operation.layout.panels.weatherConditions.lightShowers' => 'Leichte Schauer',
			'operation.layout.panels.weatherConditions.showers' => 'Schauer',
			'operation.layout.panels.weatherConditions.heavyShowers' => 'Starke Schauer',
			'operation.layout.panels.weatherConditions.lightSnowShowers' => 'Leichte Schneeschauer',
			'operation.layout.panels.weatherConditions.snowShowers' => 'Schneeschauer',
			'operation.layout.panels.weatherConditions.thunderstorm' => 'Gewitter',
			'operation.layout.panels.weatherConditions.lightThunderstormsWithHail' => 'Leichte Gewitter mit Hagel',
			'operation.layout.panels.weatherConditions.thunderstormWithHail' => 'Gewitter mit Hagel',
			'operation.layout.panels.websiteDescription' => 'Eine Webseite deiner Wahl in einem Bereich',
			'operation.layout.panels.websiteUrl' => 'Adresse',
			'operation.layout.panels.websiteRefresh' => 'Aktualisieren',
			'operation.layout.panels.websiteRefreshNever' => 'Nie',
			'operation.layout.panels.websiteRefresh1' => 'Jede Minute',
			'operation.layout.panels.websiteRefresh5' => 'Alle 5 Minuten',
			'operation.layout.panels.websiteRefresh15' => 'Alle 15 Minuten',
			'operation.layout.panels.websiteTitle' => 'Panel-Name',
			'operation.layout.panels.websiteRefreshNow' => 'Jetzt aktualisieren',
			'operation.layout.panels.websiteNoUrl' => 'Noch keine Adresse. Öffne die Einstellungen dieses Panels, um eine Seite auszuwählen.',
			'operation.layout.panels.websiteBadUrl' => 'Das sieht nicht wie eine Webadresse aus. Sie muss mit https:// beginnen',
			'operation.layout.panels.websiteNotHttps' => 'Hier können nur https://-Adressen angezeigt werden.',
			'operation.layout.panels.websiteUnsupported' => 'Webseiten können auf diesem System nicht in einem Panel angezeigt werden.',
			'operation.layout.panels.websiteOpenExternally' => 'Im Browser öffnen',
			'operation.layout.panels.websiteLoadFailed' => ({required Object reason}) => 'Seite konnte nicht geladen werden: ${reason}',
			'operation.layout.panels.websiteBack' => ({required Object site}) => 'Zurück zu ${site}',
			'operation.layout.panels.remoteScreenDescription' => 'Ein Bildschirm, eine App oder ein Fenster, geteilt von einem anderen deiner Geräte.',
			'operation.layout.panels.remoteScreenTarget' => 'Bildschirm',
			'operation.layout.panels.remoteScreenChoose' => 'Bildschirm wählen…',
			'operation.layout.panels.remoteScreenPickerTitle' => 'Geteilte Bildschirme',
			'operation.layout.panels.remoteScreenPickerEmpty' => 'Keines deiner Geräte teilt einen Bildschirm. Schalte auf dem Gerät, das du sehen möchtest, unter Einstellungen → Andere Geräte die Option „Bildschirme und Fenster teilen“ ein.',
			'operation.layout.panels.remoteScreenUnset' => 'Kein Bildschirm gewählt. Öffne die Einstellungen dieses Panels, um einen auszuwählen, den deine anderen Geräte teilen.',
			'operation.layout.panels.remoteScreenConnecting' => 'Verbinde…',
			'operation.layout.panels.remoteScreenPeerAway' => 'Dieses Gerät ist gerade nicht verbunden.',
			'operation.layout.panels.remoteScreenNotOffered' => 'Dieses Gerät teilt diesen Bildschirm nicht mehr.',
			'operation.layout.panels.remoteScreenNoListener' => 'Dieses Gerät kann keine Verbindungen annehmen – prüfe seine Firewall.',
			'operation.layout.panels.remoteScreenNoLan' => 'Bildschirme werden nur über das lokale Netzwerk geteilt, nicht über Bluetooth.',
			'operation.layout.panels.remoteScreenRefused' => 'Dieses Gerät hat das Teilen dieses Bildschirms abgelehnt.',
			'operation.layout.panels.remoteScreenAdjust' => 'Ansicht anpassen',
			'operation.layout.panels.remoteScreenDetail' => 'Detailgrad',
			'operation.layout.panels.remoteScreenDetailStandard' => 'Standard',
			'operation.layout.panels.remoteScreenDetailHigh' => 'Hoch',
			'operation.layout.panels.remoteScreenDetailMaximum' => 'Maximal',
			'operation.layout.panels.remoteScreenAdjustDone' => 'OK',
			'operation.layout.panels.remoteScreenZoomIn' => 'Vergrößern',
			'operation.layout.panels.remoteScreenZoomOut' => 'Verkleinern',
			'operation.layout.panels.remoteScreenStopped' => 'Dieser Bildschirm oder dieses Fenster wird nicht mehr angezeigt.',
			'operation.layout.panels.remoteScreenCaptureFailed' => 'Dieses Gerät konnte diesen Bildschirm nicht aufnehmen – evtl. fehlt ihm die Berechtigung für Bildschirmaufnahmen.',
			'operation.layout.panels.remoteScreenNoAnswer' => 'Dieses Gerät hat nicht geantwortet. Möglicherweise ist das Teilen von Bildschirmen dort nicht eingeschaltet.',
			'operation.layout.panels.remoteScreenNoMedia' => 'Für das Bild konnte keine Verbindung geöffnet werden. Prüfe die Firewall auf diesem Gerät.',
			'operation.layout.panels.remoteScreenWrongAddress' => 'Dieses Gerät hat die Verbindung für das Bild abgelehnt, weil sie von einer anderen Netzwerkadresse kam. Wenn dieses Gerät in mehr als einem Netzwerk ist, verwende nur eines.',
			'operation.layout.panels.solarDescription' => 'Solare und geomagnetische Bedingungen, mit Ausbreitung pro Band',
			'operation.layout.panels.solarUnreachable' => 'hamqsl.com nicht erreichbar – kein Netzwerk? Neuer Versuch in Kürze.',
			'operation.layout.panels.solarUnreadable' => 'hamqsl.com hat geantwortet, aber keine verwendbaren Werte geliefert. Neuer Versuch in Kürze.',
			'operation.layout.panels.solarAIndex' => 'A',
			'operation.layout.panels.solarKIndex' => 'Kp',
			'operation.layout.panels.solarBandDay' => 'Tag',
			'operation.layout.panels.solarBandNight' => 'Nacht',
			'operation.layout.panels.solarBandGood' => 'Gut',
			'operation.layout.panels.solarBandFair' => 'Mäßig',
			'operation.layout.panels.solarBandPoor' => 'Schlecht',
			'operation.layout.panels.solarSources' => ({required Object primary, required Object secondary}) => 'Quellen: ${primary}, ${secondary}',
			'operation.layout.panels.remoteScreenDegraded' => 'Die Verbindung hat Mühe – Frames werden übersprungen.',
			'operation.layout.panels.remoteScreenStalled' => 'Es kommen keine Frames mehr durch – diese Verbindung ist evtl. zu langsam.',
			'operation.layout.panels.radioDescription' => 'Die Frontplatte eines Funkgeräts – Frequenz, Modus und Leistung, per CAT-Steuerung',
			'operation.layout.panels.radioStyle' => 'Stil',
			'operation.layout.panels.radioStyleLcd' => 'LCD',
			'operation.layout.panels.radioStyleModern' => 'Modern',
			'operation.layout.panels.radioRadio' => 'Funkgerät',
			'operation.layout.panels.radioAutoNamed' => ({required Object name}) => 'VFO A – ${name}',
			'operation.layout.panels.radioAutoNone' => 'VFO A – kein Funkgerät festgelegt',
			'operation.layout.panels.radioNoRadio' => 'Kein Funkgerät zum Anzeigen. Wähle eines in den Einstellungen dieses Panels oder füge eines unter Stationskonfiguration hinzu.',
			'operation.layout.panels.radioNotConfigured' => 'Dieses Funkgerät ist noch nicht konfiguriert. Wähle seinen Port oder seine Adresse unter Stationskonfiguration.',
			'operation.layout.panels.radioNoFrequency' => '—',
			'operation.layout.panels.radioOff' => 'Funkgerät nicht verbunden',
			'operation.layout.panels.radioWatts' => 'W',
			'operation.layout.panels.radioConnect' => 'Dieses Funkgerät verbinden',
			'operation.layout.panels.radioDisconnect' => 'Dieses Funkgerät trennen',
			'operation.layout.panels.radioStopConnecting' => 'Verbindungsaufbau zu diesem Funkgerät abbrechen',
			'operation.layout.panels.radioStale' => 'KEINE DATEN',
			'operation.layout.panels.radioTransmitting' => 'TX',
			'operation.layout.panels.radioSwr' => 'SWR',
			'operation.layout.panels.radioAlc' => 'ALC',
			'operation.layout.panels.radioComp' => 'COMP',
			'operation.layout.panels.radioVolts' => 'V',
			'operation.layout.panels.radioSwrHigh' => 'hohes SWR',
			'operation.layout.panels.rotatorNoRotator' => 'Kein Rotor zum Anzeigen. Wähle einen in den Einstellungen dieses Panels oder füge einen unter Stationskonfiguration hinzu.',
			'operation.layout.panels.rotatorNoLocation' => 'Kein Standort, auf den die Karte zentriert werden kann. Lege einen in den Einstellungen dieses Panels fest.',
			'operation.layout.panels.rotatorDisconnected' => 'nicht verbunden',
			'operation.layout.panels.rotatorNoReading' => '—',
			'operation.layout.panels.rotatorNotResponding' => 'antwortet nicht',
			'operation.layout.panels.rotatorResetView' => 'Wieder die ganze Karte anzeigen',
			'operation.layout.panels.mapResetView' => 'Zurück zur eigenen Ansicht des Panels',
			'operation.layout.panels.rotatorElevation' => ({required Object degrees}) => '${degrees}° El',
			'operation.layout.panels.rotatorNorth' => 'N',
			'operation.layout.panels.rotatorEast' => 'O',
			'operation.layout.panels.rotatorSouth' => 'S',
			'operation.layout.panels.rotatorWest' => 'W',
			'operation.layout.htmlPanelUnsupported' => 'Dieses Panel benötigt eine Webansicht, die diese Plattform nicht bietet',
			'operation.layout.htmlPanelUnsupportedOnWeb' => 'Dieses Panel benötigt eine Sandbox, die die Web-Version nicht bieten kann',
			'operation.export.title' => 'Betriebsexporte',
			'operation.export.titleWithCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Betriebsexporte: ${n} QSO', other: 'Betriebsexporte: ${n} QSOs', ), 
			'operation.export.logTitle' => 'Log-Exporte',
			'operation.export.chaseTitle' => 'Jagdexporte',
			'operation.export.filesTitle' => 'Dateiexporte',
			'operation.export.cloudSync' => 'Ham2K Cloud Sync',
			'operation.export.syncNow' => 'Jetzt synchronisieren',
			'operation.export.syncOff' => 'Sync ist aus',
			'operation.export.syncFailed' => ({required Object error}) => 'Sync fehlgeschlagen: ${error}',
			'operation.export.syncNotRun' => 'Sync wurde nicht ausgeführt. Prüfe Ham2K Cloud Sync in den Einstellungen.',
			'operation.export.syncedOperation' => 'Betrieb ist synchronisiert',
			'operation.export.unsyncedOperation' => 'Betrieb hat nicht synchronisierte Änderungen',
			'operation.export.qsosInOperation' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} QSO in diesem Betrieb', other: '${n} QSOs in diesem Betrieb', ), 
			'operation.export.qsosToExport' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} QSO wird exportiert', other: '${n} QSOs werden exportiert', ), 
			'operation.export.progressTitle' => 'Export läuft',
			'operation.export.progressCount' => ({required num count, required Object done, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${done} von ${n} QSO', other: '${done} von ${n} QSOs', ), 
			'operation.export.qsosSynced' => ({required Object total}) => 'Alle ${total} QSOs sind synchronisiert',
			'operation.export.qsosPending' => ({required Object pending, required Object total}) => '${pending} von ${total} QSOs warten auf Synchronisierung',
			'operation.export.eventsSynced' => ({required Object total}) => '${total} Ereignismarkierungen synchronisiert',
			'operation.export.eventsPending' => ({required Object pending, required Object total}) => '${pending} von ${total} Ereignismarkierungen ausstehend',
			'operation.export.loading' => 'Lade Exportoptionen…',
			'operation.export.noOptions' => 'Keine Exportformate verfügbar (Erweiterungen starten noch?)',
			'operation.export.nothingLogged' => 'Noch nichts zu exportieren – dieser Betrieb hat keine QSOs.',
			'operation.export.share' => 'Teilen',
			'operation.export.saveFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} Datei speichern', other: '${n} Dateien speichern', ), 
			'operation.export.shareFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} Datei teilen', other: '${n} Dateien teilen', ), 
			'operation.export.exportFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} Datei exportieren', other: '${n} Dateien exportieren', ), 
			'operation.export.downloadFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} Datei herunterladen', other: '${n} Dateien herunterladen', ), 
			'operation.export.saveCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} kombinierte Datei speichern', other: '${n} kombinierte Dateien speichern', ), 
			'operation.export.saveAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} Datei speichern', other: 'Alle ${n} Dateien speichern', ), 
			'operation.export.shareCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} kombinierte Datei teilen', other: '${n} kombinierte Dateien teilen', ), 
			'operation.export.shareAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} Datei teilen', other: 'Alle ${n} Dateien teilen', ), 
			'operation.export.exportCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} kombinierte Datei exportieren', other: '${n} kombinierte Dateien exportieren', ), 
			'operation.export.exportAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} Datei exportieren', other: 'Alle ${n} Dateien exportieren', ), 
			'operation.export.downloadCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} kombinierte Datei herunterladen', other: '${n} kombinierte Dateien herunterladen', ), 
			'operation.export.downloadAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} Datei herunterladen', other: 'Alle ${n} Dateien herunterladen', ), 
			'operation.export.saveOne' => ({required Object name}) => '${name} speichern',
			'operation.export.shareOne' => ({required Object name}) => '${name} teilen',
			'operation.export.exportOne' => ({required Object name}) => '${name} exportieren',
			'operation.export.downloadOne' => ({required Object name}) => '${name} herunterladen',
			'operation.export.stashFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} Datei ablegen', other: '${n} Dateien ablegen', ), 
			'operation.export.stashCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} kombinierte Datei ablegen', other: '${n} kombinierte Dateien ablegen', ), 
			'operation.export.stashAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} Datei ablegen', other: 'Alle ${n} Dateien ablegen', ), 
			'operation.export.settingsButton' => 'Export-Einstellungen',
			'operation.export.settingsTitle' => 'Export-Einstellungen',
			'operation.export.compactFileNames.title' => 'Verwende kompakte Dateinamen',
			'operation.export.compactFileNames.descriptionOn' => 'Kurze Namen für Upload-Programme, z.B. N0CALL@US-1234-20260727.adi',
			'operation.export.compactFileNames.descriptionOff' => 'Lesbare Namen, z.B. 2026-07-27 N0CALL at US-1234.adi',
			'operation.export.includePrivateData.title' => 'Private Daten einbeziehen',
			'operation.export.includePrivateData.descriptionOn' => 'Namen, Adressen, E-Mails, Grids und Notizen werden einbezogen',
			'operation.export.includePrivateData.descriptionOff' => 'Namen, Adressen, E-Mails, Grids und Notizen werden weggelassen',
			'operation.export.includePrivateData.note' => 'Der vollständige ADIF-Export enthält immer alles',
			'operation.export.resultTitle' => 'Export abgeschlossen',
			'operation.export.resultFailedTitle' => 'Export fehlgeschlagen',
			'operation.export.resultPartialTitle' => 'Export unvollständig',
			'operation.export.replaceTitle' => 'Vorhandene Dateien ersetzen?',
			'operation.export.replace' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${names} ist bereits in diesem Ordner vorhanden. Ersetzen?', other: '${count} dieser Dateien sind bereits in diesem Ordner vorhanden: ${names}. Ersetzen?', ), 
			'operation.export.replaceConfirm' => 'Ersetzen',
			'operation.export.notGenerated' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Diese Datei konnte nicht erstellt werden:', other: 'Diese Dateien konnten nicht erstellt werden:', ), 
			'operation.export.saveSuccess' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} Datei nach ${path} exportiert', other: '${n} Dateien nach ${path} exportiert', ), 
			'operation.export.saveSuccessNamed' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} Datei exportiert: ${path}', other: '${n} Dateien exportiert: ${path}', ), 
			'operation.export.shareSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} Datei geteilt', other: '${n} Dateien geteilt', ), 
			'operation.export.downloadSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} Datei heruntergeladen', other: '${n} Dateien heruntergeladen', ), 
			'operation.export.exportFailed' => ({required Object error}) => 'Export fehlgeschlagen: ${error}',
			'operation.export.stash.needsEmailTitle' => 'Füge zuerst eine E-Mail-Adresse hinzu',
			'operation.export.stash.needsEmailBody' => 'Ham2K File Stash sendet deine Dateien an die E-Mail-Adresse deines LoFi-Kontos, und mit ihr meldest du dich auf stash.ham2k.net an. Dein Konto hat noch keine bestätigte Adresse – füge sie unter Einstellungen › Cloud-Sync hinzu.',
			'operation.export.stash.openSyncSettings' => 'Cloud-Sync öffnen',
			'operation.export.stash.replaceTitle' => 'Letzter Stash wird ersetzt',
			'operation.export.stash.replaceBody' => ({required Object name}) => 'Du hast „${name}“ vor weniger als 6 Stunden gesendet und es wurde noch nicht heruntergeladen. Kostenlose Konten behalten immer nur einen Stash, daher wird er beim Senden jetzt ersetzt.',
			'operation.export.stash.replaceConfirm' => 'Trotzdem senden',
			'operation.export.stash.failedTitle' => 'Senden an Ham2K File Stash fehlgeschlagen',
			'operation.export.stash.sentTitle' => 'An Ham2K File Stash gesendet',
			'operation.export.stash.retrieve' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Du kannst diese Datei abrufen, indem du **[stash.ham2k.net](https://stash.ham2k.net)** in einem beliebigen Browser aufrufst.', other: 'Du kannst diese Dateien abrufen, indem du **[stash.ham2k.net](https://stash.ham2k.net)** in einem beliebigen Browser aufrufst.', ), 
			'operation.export.stash.mayHaveArrived' => 'Keine Antwort vom Stash – die Datei ist vielleicht trotzdem angekommen. Prüfe stash.ham2k.net, bevor du erneut sendest',
			'operation.export.stash.notSent' => 'nicht gesendet',
			'operation.export.stash.notArrived' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Diese Datei ist nicht angekommen:', other: 'Diese ${n} Dateien sind nicht angekommen:', ), 
			'operation.export.stash.emailOffer' => 'Oder wir können dir der Einfachheit halber eine E-Mail mit einem direkten Link senden.',
			'operation.export.stash.emailMe' => 'Link per E-Mail senden',
			'operation.export.stash.emailSent' => 'Wir haben dir einen Download-Link per E-Mail gesendet.',
			'operation.export.stash.emailFailed' => ({required Object error}) => 'E-Mail konnte nicht gesendet werden: ${error}',
			'operation.export.stash.freeTier' => 'Kostenlose Konten können immer nur einen Stash gleichzeitig behalten. Abonnenten können so viele behalten, wie sie möchten.',
			'operation.export.stash.sentStatus' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} Datei an Ham2K File Stash gesendet (stash.ham2k.net)', other: '${n} Dateien an Ham2K File Stash gesendet (stash.ham2k.net)', ), 
			'operation.export.push.title' => 'Sync & Übertragung an Dienste',
			'operation.export.push.pushOnlyTitle' => 'An Dienste übertragen',
			'operation.export.push.toSend' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} QSO zu senden', other: '${n} QSOs zu senden', ), 
			'operation.export.push.toDelete' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} zu entfernen', other: '${n} zu entfernen', ), 
			'operation.export.push.toSendTo' => ({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} QSO an ${destination} zu senden', other: '${n} QSOs an ${destination} zu senden', ), 
			'operation.export.push.allSent' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} QSO gesendet', other: 'Alle ${n} QSOs gesendet', ), 
			'operation.export.push.allSentTo' => ({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} QSO an ${destination} gesendet', other: 'Alle ${n} QSOs an ${destination} gesendet', ), 
			'operation.export.push.sentSoFar' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} QSO gesendet', other: '${n} QSOs gesendet', ), 
			'operation.export.push.nothingToSend' => 'Nichts zu senden',
			'operation.export.push.done' => 'Fertig',
			'operation.export.push.pending' => ({required Object count}) => '${count} ausstehend',
			'operation.export.push.completed' => ({required Object count}) => '${count} abgeschlossen',
			'operation.export.push.button' => 'Übertragen',
			'operation.export.push.buttonFor' => ({required Object name}) => 'Übertragen: ${name}',
			'operation.export.push.progress' => ({required Object done, required Object total}) => 'Übertrage ${done} von ${total}…',
			'operation.export.push.failed' => ({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} fehlgeschlagen: ${error}', other: '${n} fehlgeschlagen, der erste Fehler: ${error}', ), 
			'operation.export.push.pushFailed' => ({required Object error}) => 'Übertragung fehlgeschlagen: ${error}',
			'operation.export.push.timedOut' => 'Der Dienst hat zu lange für die Antwort gebraucht, daher wurde die Übertragung abgebrochen. Übertrage erneut, um sie abzuschließen.',
			'operation.export.push.loadFailed' => ({required Object error}) => 'Dienste konnten nicht überprüft werden: ${error}',
			'operation.export.push.checkFailed' => 'Überprüfung fehlgeschlagen',
			'operation.export.push.review' => 'Prüfen',
			'operation.export.push.reviewFor' => ({required Object name}) => 'QSOs prüfen, die ${name} nicht angenommen hat',
			'operation.export.push.reviewNotKept' => 'Aus unerwarteten Gründen konnte die Prüfliste der Fehler und anderen Probleme nicht erstellt werden. Übertrage erneut, um es noch einmal zu versuchen.',
			'operation.spots.empty' => 'Keine Spots passen zu deinen Filtern',
			'operation.spots.disabledNoLocal' => 'Spots sind für diesen Betrieb deaktiviert, keine manuellen Einträge',
			'operation.spots.disabledLocalOff' => 'Spots sind für diesen Betrieb deaktiviert, aktiviere Lokale Spots unter Einstellungen › Spotting',
			'operation.spots.error' => ({required Object error}) => 'Fehler beim Laden der Spots: ${error}',
			'operation.spots.unknownBand' => 'Andere',
			'operation.spots.auto' => 'Automatisch',
			'operation.spots.autoValue' => ({required Object value}) => 'Automatisch (Derzeit ${value})',
			'operation.spots.valueAuto' => ({required Object value}) => '${value} (Auto)',
			'operation.spots.any' => 'Beliebig',
			'operation.spots.allBands' => 'Alle Bänder',
			'operation.spots.allModes' => 'Alle Modi',
			'operation.spots.phoneAndCw' => 'Phone & CW',
			'operation.spots.spotsCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} Spot', other: '${count} Spots', ), 
			'operation.spots.spotsCountFiltered' => ({required Object count, required Object total}) => 'Es werden ${count} von ${total} Spots angezeigt',
			'operation.spots.pendingUpdates' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Aktualisiere, um ${count} Änderung zu sehen', other: 'Aktualisiere, um ${count} Änderungen zu sehen', ), 
			'operation.spots.ageMinutes' => ({required Object minutes}) => '${minutes} Minuten',
			'operation.spots.callsOfNote' => 'Bemerkenswerte Rufzeichen',
			'operation.spots.yourSpots' => 'Deine Spots',
			'operation.spots.picks' => 'Empfehlungen der Assistenten',
			'operation.spots.hiddenByAssistants' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} Spot von ${names} ausgeblendet', other: '${count} Spots von ${names} ausgeblendet', ), 
			'operation.spots.showHidden' => 'Anzeigen',
			'operation.spots.hideHidden' => 'Ausblenden',
			'operation.spots.allSpots' => 'Alle Spots',
			'operation.spots.continents.af' => 'Afrika',
			'operation.spots.continents.as' => 'Asien',
			'operation.spots.continents.eu' => 'Europa',
			'operation.spots.continents.na' => 'Nordamerika',
			'operation.spots.continents.oc' => 'Ozeanien',
			'operation.spots.continents.sa' => 'Südamerika',
			'operation.spots.continents.an' => 'Antarktis',
			'operation.spots.filters.title' => 'Spots filtern',
			'operation.spots.filters.band' => 'Band',
			'operation.spots.filters.mode' => 'Modus',
			'operation.spots.filters.age' => 'Alter',
			'operation.spots.filters.sources' => 'Quellen',
			'operation.spots.filters.continent' => 'Kontinent',
			'operation.spots.filters.sorting' => 'Sortierung',
			'operation.spots.filters.sortByTime' => 'Spot-Zeit',
			'operation.spots.filters.sortByFrequency' => 'Frequenz',
			'operation.spots.filters.sortByWanted' => 'Meistgesucht',
			'operation.spots.filters.groupByBand' => 'Nach Band gruppieren',
			'operation.spots.filters.groupCallsWithNotes' => 'Rufzeichen mit Notizen gruppieren',
			'operation.spots.filters.alertingOnly' => 'Nur Spots mit Alarm',
			'operation.spots.filters.sourceNoReply' => 'Keine Antwort',
			'operation.spots.filters.sourceError' => 'Fehler',
			'operation.spots.filters.sourceLocal' => 'Hier eingegeben',
			'operation.spots.unavailableTitle' => 'Spots nicht verfügbar',
			'operation.spots.unavailableText' => ({required Object sources}) => 'Keine Antwort von ${sources}.',
			'operation.spots.failedTitle' => 'Fehler der Spot-Quelle',
			'operation.spots.failedText' => ({required Object sources}) => 'Fehlermeldung von ${sources}.',
			'operation.spots.slideLogIt' => 'Loggen',
			'operation.spots.slideIgnore' => 'Ignorieren',
			'operation.spots.slideRestore' => 'Wiederherstellen',
			'operation.spots.logConflict.title' => 'Logging-Panel ist belegt',
			'operation.spots.logConflict.editingBody' => 'Du bearbeitest gerade einen geloggten Kontakt. Stattdessen diesen Spot loggen oder zurückgehen und die Bearbeitung abschließen?',
			'operation.spots.logConflict.composingBody' => 'Du hast begonnen, einen Kontakt einzugeben. Stattdessen diesen Spot loggen oder zurückgehen und die Eingabe abschließen?',
			'operation.spots.logConflict.goBack' => 'Zurück',
			'operation.spots.logConflict.clearAndLog' => 'Eingabe löschen und Spot loggen',
			'operation.import.integrationsTitle' => 'Integrationen',
			'operation.import.integrationSettingsButton' => ({required Object title}) => 'Einstellungen für ${title}',
			'operation.import.manageIntegrationExtensions' => 'Integrations-Erweiterungen verwalten…',
			'operation.import.importAdifAction' => 'QSOs aus ADIF importieren',
			'operation.import.protocolStatusReceiving' => 'Empfange Daten',
			'operation.import.protocolStatusNoData' => 'In letzter Zeit keine Daten empfangen',
			'operation.import.protocolBindError' => ({required Object error}) => 'Lauschen konnte nicht gestartet werden: ${error}',
			'operation.import.protocolPortShared' => 'Port wird von einer anderen App verwendet',
			'operation.import.captureFailed' => ({required Object error}) => 'Eingehende QSOs konnten nicht gespeichert werden, es wird erneut versucht: ${error}',
			'operation.import.listenFor' => ({required Object program}) => 'Auf ${program} lauschen',
			'operation.import.listenerOffer' => ({required Object program}) => 'Installiere die zugehörige Erweiterung, um die QSOs zu erfassen, die ${program} loggt',
			'operation.import.heardSectionTitle' => 'Lausche auf QSOs',
			'operation.import.senderThisComputer' => 'Dieser Computer',
			'operation.import.senderNetwork' => 'Das Netzwerk',
			'operation.import.senderNothingHeard' => 'Noch nichts',
			'operation.import.senderComputer' => ({required Object name, required Object address}) => '${name} (${address})',
			'operation.import.thisDeviceNoAddress' => '(dieser Computer ist in keinem Netzwerk)',
			'operation.import.senderApps' => ({required Object apps, required Object address}) => '${apps} auf ${address}',
			'operation.import.senderAppsThisComputer' => ({required Object apps}) => '${apps} auf diesem Computer',
			'operation.import.senderAppsNetwork' => ({required Object apps}) => '${apps} im Netzwerk',
			'operation.import.senderAdded' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} QSO hinzugefügt', other: '${count} QSOs hinzugefügt', ), 
			'operation.import.senderWaiting' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} QSO wartet', other: '${count} QSOs warten', ), 
			'operation.import.senderAddToOperation' => 'Zum Betrieb hinzufügen',
			'operation.import.senderAddToChasing' => 'Zur Jagd hinzufügen',
			'operation.import.senderStopAdding' => 'Hinzufügen stoppen',
			'operation.import.stationMismatch' => ({required Object call}) => 'Als ${call} geloggt, nicht als Station dieses Betriebs',
			'operation.import.stationMismatchChasing' => ({required Object call}) => 'Als ${call} geloggt, nicht als Jagdstation',
			'operation.import.discardAction' => 'Verwerfen',
			'operation.import.waitingStatus' => ({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} neues QSO von ${programs}', other: '${count} neue QSOs von ${programs}', ), 
			'operation.import.gapDialogTitle' => 'Früher erfasste QSOs einbeziehen?',
			'operation.import.gapDialogBody' => ({required Object count}) => '${count} weitere QSOs wurden früher erfasst, vor einer Lücke in den Daten. Diese auch einbeziehen?',
			'operation.import.gapDialogRecentOnly' => 'Nur die neuesten',
			'operation.import.gapDialogIncludeAll' => ({required Object count}) => 'Alle ${count} einbeziehen',
			'map.outlineIssue.link' => 'Probleme?',
			'map.outlineIssue.title' => 'Problem mit Umriss melden',
			'map.outlineIssue.reference' => 'Welcher Umriss',
			'map.outlineIssue.severity' => 'Wie schlimm ist es?',
			'map.outlineIssue.minor' => 'Kleinigkeit',
			'map.outlineIssue.major' => 'Großes Problem',
			'map.outlineIssue.explanation' => 'Was stimmt damit nicht?',
			'map.outlineIssue.explanationHint' => 'Was am Umriss falsch ist, und wo',
			'map.outlineIssue.send' => 'Senden',
			'map.outlineIssue.sending' => 'Sende deinen Bericht – danke',
			'map.outlineIssue.copy' => 'Bericht kopieren',
			'map.outlineIssue.notSent' => 'Bericht konnte nicht gesendet werden',
			'map.outlineIssue.copied' => 'Bericht kopiert',
			'map.outlineIssue.notCopied' => 'Bericht konnte nicht kopiert werden',
			'map.outlinesDisclaimer' => 'Umrisse dienen nur zur Orientierung. Recherchiere selbst!',
			'map.outlinesCredit' => ({required Object sources}) => 'Umrisse: ${sources}',
			'map.boundariesCredit' => ({required Object sources}) => 'Grenzen: ${sources}',
			'map.facilitiesCredit' => ({required Object sources}) => 'Einrichtungen: ${sources}',
			'map.fullCredits' => 'Alle Quellenangaben',
			'map.fewerCredits' => 'Weniger Quellenangaben',
			'map.emptyState' => 'Noch keine QSO-Standorte.\nQSOs mit Grid, Staat oder Land werden hier angezeigt.',
			'map.unavailable' => 'Die Karte ist gerade nicht verfügbar.',
			'map.qthPopupTitle' => ({required Object grid}) => 'QTH: ${grid}',
			'map.distanceKm' => ({required Object distance}) => '${distance} km',
			'map.distanceMiles' => ({required Object distance}) => '${distance} mi',
			'map.flat' => 'Flach',
			'map.globe' => 'Globus',
			'map.zoomIn' => 'Vergrößern',
			'map.zoomOut' => 'Verkleinern',
			'map.resetNorth' => 'Nach Norden ausrichten',
			'map.postcard.button' => 'Betriebspostkarte',
			'map.postcard.title' => ({required Object title}) => 'Postkarte für ${title}',
			'map.postcard.portrait' => 'Hochformat',
			'map.postcard.landscape' => 'Querformat',
			'map.postcard.square' => 'Quadratisch',
			'map.postcard.save' => 'Speichern…',
			'map.postcard.download' => 'Herunterladen',
			'map.postcard.share' => 'Teilen',
			'map.postcard.copy' => 'Kopieren',
			'map.postcard.copied' => 'In die Zwischenablage kopiert',
			'map.postcard.saved' => ({required Object path}) => 'Unter ${path} gespeichert',
			'map.postcard.downloaded' => ({required Object name}) => '${name} heruntergeladen',
			'map.postcard.savedMany' => ({required Object count, required Object path}) => '${count} Bilder unter ${path} gespeichert',
			'map.postcard.savedFiles' => ({required Object names}) => '${names} gespeichert',
			'map.postcard.savePartial' => ({required Object error, required Object names}) => '${error} – bereits gespeichert: ${names}',
			_ => null,
		} ?? switch (path) {
			'map.postcard.savePartialFirst' => ({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${error} – die erste Seite war bereits gespeichert', other: '${error} – die ersten ${count} Seiten waren bereits gespeichert', ), 
			'map.postcard.saveToPhotos' => 'In Fotos speichern',
			'map.postcard.saveToGallery' => 'In Galerie speichern',
			'map.postcard.saveToFiles' => 'In Dateien speichern…',
			'map.postcard.savedToPhotos' => 'In Fotos gespeichert',
			'map.postcard.savedManyToPhotos' => ({required Object count}) => '${count} Bilder in Fotos gespeichert',
			'map.postcard.savedToGallery' => 'In der Galerie gespeichert',
			'map.postcard.savedManyToGallery' => ({required Object count}) => '${count} Bilder in der Galerie gespeichert',
			'map.postcard.photosDenied' => 'Der Fotos-Zugriff ist für diese App ausgeschaltet – erlaube „Nur Fotos hinzufügen“ in den Einstellungen',
			'map.postcard.photosRestricted' => 'Das Hinzufügen zu Fotos ist auf diesem Gerät eingeschränkt, durch Bildschirmzeit oder ein Geräteprofil',
			'map.postcard.downloadedMany' => ({required Object count}) => 'Lade ${count} Bilder herunter – erlaube sie, falls der Browser fragt',
			'map.postcard.mapLeftOut' => 'Die Karte wurde nicht geladen und daher weggelassen',
			'map.postcard.withMapLeftOut' => ({required Object outcome}) => '${outcome} – die Karte wurde nicht geladen und daher weggelassen',
			'map.postcard.continued' => ({required Object title}) => '${title} (Fortsetzung)',
			'map.postcard.previousPage' => 'Vorherige Seite',
			'map.postcard.nextPage' => 'Nächste Seite',
			'map.postcard.pageOf' => ({required Object page, required Object count}) => 'Seite ${page} von ${count}',
			'map.postcard.bandQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} Q', other: '${count} Qs', ), 
			'map.postcard.options' => 'Postkartenoptionen',
			'map.postcard.bandLegend' => 'Bandlegende anzeigen',
			'map.postcard.grayline' => 'Grayline anzeigen',
			'map.postcard.sectionsAndOrder' => 'Abschnitte und Reihenfolge der Zusammenfassung',
			'map.postcard.sectionDays' => 'Pro Tag',
			'map.postcard.reset' => 'Zurücksetzen',
			'map.postcard.failed' => ({required Object error}) => 'Postkarte konnte nicht erstellt werden: ${error}',
			'map.postcard.mapNotReady' => 'Die Karte wurde nicht fertig geladen. Prüfe die Verbindung und versuche es erneut.',
			'map.postcard.saveFailed' => ({required Object error}) => 'Postkarte konnte nicht gespeichert werden: ${error}',
			'map.postcard.copyFailed' => 'Die Zwischenablage hat das Bild nicht angenommen. Versuche es erneut.',
			'map.postcard.shareFailed' => 'Postkarte konnte nicht geteilt werden. Versuche es erneut.',
			'map.postcard.fileName' => 'postkarte',
			'mapsView.title' => 'Karten',
			'mapsView.searchHint' => 'Parks, Gipfel und mehr suchen',
			'mapsView.activities' => 'Aktivitäten',
			'mapsView.layers' => 'Ebenen',
			'mapsView.baseMap' => 'Basiskarte',
			'mapsView.satellite' => 'Satellit (Esri)',
			'mapsView.facilities' => 'Parkeinrichtungen',
			'mapsView.boundaries' => 'Grenzen',
			'mapsView.currentLocation' => 'Aktueller Standort',
			'mapsView.noMatches' => ({required Object text}) => 'Nichts passt zu „${text}“',
			'mapsView.picksAt' => ({required num count, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} Referenz bei ${where}', other: '${count} Referenzen bei ${where}', ), 
			'mapsView.startOperation' => 'Betrieb mit diesen Referenzen starten',
			'activitiesView.title' => 'Aktivitäten',
			'activitiesView.activitiesCountZero' => 'Keine Aktivitäten ausgewählt',
			'activitiesView.activitiesCountOne' => '1 Aktivität',
			'activitiesView.activitiesCountOther' => ({required Object count}) => '${count} Aktivitäten',
			'activitiesView.empty' => 'Noch keine Aktivitäten – füge unten über Vorschläge & Suche eine hinzu',
			'activitiesView.removeActivity' => 'Entfernen',
			'activitiesView.openReferenceLink' => ({required Object name}) => '${name} öffnen',
			'activitiesView.editActivity' => 'Aktivität bearbeiten',
			'activitiesView.chooseLocation' => 'Wähle, in welchem der zugehörigen Standorte du bist',
			'activitiesView.changeLocation' => ({required Object location}) => 'In ${location}. Standort ändern',
			'activitiesView.pickedLocation' => ({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${location} (von ${count} Standort)', other: '${location} (von ${count} Standorten)', ), 
			'activitiesView.manageExtensions' => 'Erweiterungen verwalten',
			'activitiesView.manage' => 'Verwalten',
			'activitiesView.activitiesTitle1' => ({required Object first}) => 'Aktivitätsarten: ${first}',
			'activitiesView.activitiesTitle2' => ({required Object first, required Object second}) => 'Aktivitätsarten: ${first} und ${second}',
			'activitiesView.activitiesTitleMore' => ({required Object first, required Object second, required Object more}) => 'Aktivitätsarten: ${first}, ${second} und ${more} mehr',
			'activitiesView.reference' => 'Referenz',
			'activitiesView.invalidReference' => 'Ungültig',
			'activitiesView.duplicateReference' => 'Bereits hinzugefügt',
			'activitiesView.gpsOrReference.title' => 'Welchen Standort sollen wir verwenden?',
			'activitiesView.gpsOrReference.body' => ({required Object distance, required Object ref}) => 'Dein GPS-Standort ist ${distance} von ${ref} entfernt',
			'activitiesView.gpsOrReference.refBody' => ({required Object ref, required Object distance, required Object other}) => '${ref} ist ${distance} von ${other} entfernt',
			'activitiesView.gpsOrReference.gps' => 'GPS-Standort',
			'activitiesView.gpsOrReference.currentGps' => 'Aktueller GPS-Standort',
			'activitiesView.gpsOrReference.liveGps' => 'Live-GPS-Standort',
			'activitiesView.gpsOrReference.liveGpsNow' => ({required Object grid}) => 'Jetzt ${grid} – wird alle 5 Minuten aktualisiert',
			'activitiesView.gpsOrReference.liveGpsFailed' => 'Live-GPS-Standort konnte nicht geändert werden',
			'activitiesView.searchHint' => 'Suche nach Name, Referenz oder etwas anderem…',
			'activitiesView.noSuggestions' => 'Keine Treffer',
			'activitiesView.noSuggestionsHint' => 'Suche oben nach Name oder Nummer der Referenz',
			'activitiesView.noSuggestionsExample' => '(z.B. „trail“ oder „4556“)',
			'activitiesView.allOptions' => 'Aktivitätsarten',
			'activitiesView.determiningLocation' => 'Ermittle aktuellen Standort…\nWarte auf GPS-Fix, um Referenzen in der Nähe zu finden',
			'activitiesView.locationUnavailableTitle' => 'Standortdaten nicht verfügbar',
			'activitiesView.locationDeniedTitle' => 'Standortberechtigung verweigert',
			'activitiesView.locationBlockedTitle' => 'Standortberechtigung blockiert',
			'activitiesView.noNearbyReason' => 'Referenzen in der Nähe können nicht ermittelt werden',
			'activitiesView.locationManualHint' => ({required Object icon}) => 'Tippe auf ${icon}, um deinen Standort manuell einzugeben,\noder suche Referenzen einfach über den Namen',
			'activitiesView.locationGrantAction' => 'Standortzugriff erlauben',
			'activitiesView.locationSettingsAction' => 'Einstellungen öffnen',
			'activitiesView.locationSettingsUnavailable' => 'Erlaube den Standortzugriff in deinen Systemeinstellungen',
			'activitiesView.locationGrantRefused' => 'Immer noch kein Standort – das System hat erneut abgelehnt',
			'activitiesView.searchUnavailableTitle' => 'Aktivitätssuche nicht verfügbar',
			'activitiesView.searchUnavailableReason' => 'Eine Aktivitätserweiterung konnte die Suche nicht beantworten. Versuche es gleich noch einmal.',
			'activitiesView.emptySheet' => 'Füge unten über Vorschläge & Suche eine hinzu',
			'activitiesView.exports' => 'Exporte',
			'activitiesView.exportLogs' => 'Logs exportieren',
			'activitiesView.tools' => 'Werkzeuge',
			'activitiesView.toolsTitle' => 'Betriebswerkzeuge',
			'activitiesView.operationDetails' => 'Betriebs-Details',
			'activitiesView.share' => 'Teilen',
			'activitiesView.shareOperation' => 'Betrieb teilen…',
			'activitiesView.sharingOperation' => 'Wird geteilt…',
			'activitiesView.sharedOperation' => 'Geteilter Betrieb',
			'activitiesView.operatorTitle' => 'Operator',
			'activitiesView.joinCode' => 'Beitrittscode',
			'activitiesView.joinCodeHint' => 'Mit diesem Code können andere diesem Betrieb beitreten',
			'activitiesView.joinCodeNotSynced' => 'Noch nicht synchronisiert',
			'activitiesView.joinCodeWaiting' => 'Der Code kommt, sobald dieses Gerät synchronisiert hat.',
			'activitiesView.newJoinCode' => 'Neuer Code',
			'activitiesView.copyJoinCode' => 'Code kopieren',
			'activitiesView.copiedJoinCode' => 'Beitrittscode kopiert',
			'activitiesView.sharingAutoAdmit' => 'Alle neuen Anfragen als „Betrachter“ annehmen',
			'activitiesView.sharingAutoAdmitOn' => 'Jeder mit dem Beitrittscode wird ohne Rückfrage als „Betrachter“ hinzugefügt',
			'activitiesView.sharingAutoAdmitOff' => 'Jedes Mitglied muss manuell bestätigt werden',
			'activitiesView.shareFailed' => 'Dieser Betrieb konnte nicht geteilt werden',
			'activitiesView.sharingRequests' => 'Anfragen',
			'activitiesView.sharingMembers' => 'Mitglieder',
			'activitiesView.sharingRemoved' => 'Entfernt',
			'activitiesView.sharingDevice' => ({required Object id}) => 'Gerät #${id}',
			'activitiesView.sharingDeviceNamed' => ({required Object id, required Object name}) => 'Gerät #${id} - ${name}',
			'activitiesView.sharingViewer' => 'Betrachter',
			'activitiesView.sharingLogger' => 'Logger',
			'activitiesView.sharingEditor' => 'Bearbeiter',
			'activitiesView.sharingManager' => 'Verwalter',
			'activitiesView.sharingDecline' => 'Ablehnen',
			'activitiesView.sharingRemove' => 'Entfernen',
			'activitiesView.sharingLetBackIn' => 'Wieder zulassen',
			'activitiesView.sharingRefusedTitle' => 'Mitglied nicht geändert',
			'activitiesView.sharingRefusedText' => 'Eine andere Entscheidung zu diesem Mitglied kam zuerst.',
			'activitiesView.archive' => 'Archivieren',
			'activitiesView.deleteOperation' => 'Betrieb löschen',
			'activitiesView.undeleteOperation' => 'Betrieb wiederherstellen',
			'activitiesView.alreadySelected' => 'Bereits ausgewählt',
			'activitiesView.selected' => 'Ausgewählt',
			'activitiesView.pickPosition' => ({required Object index, required Object count}) => '${index} von ${count}',
			'activitiesView.previousPick' => 'Vorheriger Treffer',
			'activitiesView.nextPick' => 'Nächster Treffer',
			'activitiesView.retiredReference' => 'Stillgelegt',
			'activitiesView.enableExtension' => ({required Object name}) => '${name} aktivieren',
			'activitiesView.enableExtensionHint' => 'Diese Erweiterung passt zu deiner Suche, ist aber derzeit nicht aktiviert',
			'activitiesView.enableExtensionForRefHint' => 'Diese Erweiterung ist für eine der Referenzen dieses Betriebs zuständig, ist aber derzeit nicht aktiviert',
			'activitiesView.extensionNotRunning' => ({required Object name}) => '${name} läuft nicht',
			'activitiesView.extensionNotRunningHint' => 'Diese Erweiterung wurde deaktiviert, öffne die Erweiterungseinstellungen für weitere Informationen',
			'activitiesView.installExtension' => ({required Object name}) => '${name} installieren',
			'activitiesView.installExtensionHint' => 'Diese Erweiterung passt zu deiner Suche, ist aber nicht installiert',
			'activitiesView.onlyCatalogMatches' => 'Keine Treffer\nEinige Erweiterungen im Katalog könnten Ergebnisse haben.\nInstalliere sie unten unter Aktivitätsarten.',
			'activitiesView.setupUnavailable' => 'Die Einrichtung dieser Aktivität konnte nicht geladen werden – versuche es erneut über Verwalten',
			'activitiesView.controlsUnavailableTitle' => 'Aktivitätssteuerungen nicht verfügbar',
			'activitiesView.controlsUnavailableReason' => 'Deine Referenzen sind sicher, können aber gerade nicht bearbeitet werden.',
			'activitiesView.controlsUnavailableRetry' => 'Erneut versuchen',
			'activitiesView.onlyDisabledMatches' => 'Keine Treffer\nEinige verfügbare Erweiterungen könnten Ergebnisse haben.\nAktiviere sie unten unter Aktivitätsarten.',
			'activitiesView.onlyNotRunningMatches' => 'Keine Treffer\nEinige Erweiterungen, die Ergebnisse haben könnten, laufen nicht.\nSiehe Aktivitätsarten unten.',
			'activitiesView.mapToggle' => 'Karte',
			'activitiesView.searchToggle' => 'Suche',
			'activitiesView.addToOperation' => 'Zum Betrieb hinzufügen',
			'activitiesView.addToOperationShort' => 'Hinzufügen',
			'activitiesView.mapEmptyState' => 'Keine Ergebnisse für die Karte',
			'activitiesView.mapEmptyStateHint' => 'Wechsle zurück zur Liste oder suche nach etwas anderem',
			'activitiesView.integrations' => 'Integrationen',
			'loggingControls.timeUtc' => 'Zeit (UTC)',
			'loggingControls.timeInvalid' => 'Keine Uhrzeit: Gib sie wie 0802 oder 08:02 ein',
			'loggingControls.dateInvalid' => 'Kein Datum: Gib es wie 2026-12-12 oder 20261212 ein',
			'loggingControls.date' => 'Datum',
			'loggingControls.now' => 'Jetzt',
			'loggingControls.manualTimeSettings' => 'Manuelle Zeit',
			'loggingControls.manualTimeIncrement' => 'Schrittweite pro QSO',
			'loggingControls.manualTimeIncrementNone' => 'Keine',
			'loggingControls.manualTimeIncrementMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} Minute', other: '${count} Minuten', ), 
			'loggingControls.frequency' => 'Frequenz',
			'loggingControls.mode' => 'Modus',
			'loggingControls.theirCall' => 'Deren Rufzeichen',
			'loggingControls.noteField' => 'Notiz',
			'loggingControls.todoField' => 'To-do',
			'loggingControls.sent' => 'Ges.',
			'loggingControls.rcvd' => 'Empf.',
			'loggingControls.more' => 'Mehr',
			'loggingControls.revert' => 'Rückgängig machen',
			'loggingControls.undoDelete' => 'Löschen rückgängig machen',
			'loggingControls.restore' => 'Wiederherstellen',
			'loggingControls.wipe' => 'Leeren',
			'loggingControls.undo' => 'Rückgängig',
			'loggingControls.pendingDeleteTapWarning' => 'Tippe noch einmal auf den Papierkorb, um dieses QSO zu löschen',
			'loggingControls.pendingDeleteClickWarning' => 'Klicke noch einmal auf den Papierkorb, um dieses QSO zu löschen',
			'loggingControls.deletedQsoWarning' => 'Gelöschtes QSO',
			'loggingControls.pendingDeleteEventTapWarning' => ({required Object kind}) => 'Tippe noch einmal auf den Papierkorb, um dies zu löschen: ${kind}',
			'loggingControls.pendingDeleteEventClickWarning' => ({required Object kind}) => 'Klicke noch einmal auf den Papierkorb, um dies zu löschen: ${kind}',
			'loggingControls.deletedEventWarning' => ({required Object kind}) => 'Gelöscht: ${kind}',
			'loggingControls.timeControl' => 'Zeit',
			'loggingControls.radioControl' => 'Funkgerät',
			'loggingControls.powerControl' => 'Leistung',
			'loggingControls.notesControl' => 'Notizen',
			'loggingControls.operatorControl' => 'Operator',
			'loggingControls.operatorField' => 'Operator',
			'loggingControls.stationCallsOnAir' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} Rufzeichen', other: '${count} Rufzeichen', ), 
			'loggingControls.editStationCalls' => 'Liste bearbeiten',
			'loggingControls.stationCallsTitle' => 'Stations-Rufzeichen',
			'loggingControls.stationCallsHint' => 'Hier hinzugefügte Rufzeichen zählen ab dem nächsten Kontakt. Ein hier entferntes Rufzeichen behält die Kontakte, die bereits darunter geloggt wurden.',
			'loggingControls.stationCallsAdd' => 'Rufzeichen hinzufügen',
			'loggingControls.stationCallsAddButton' => 'Hinzufügen',
			'loggingControls.stationCallsRemove' => ({required Object call}) => '${call} entfernen',
			'loggingControls.stationSaveFailed' => ({required Object error}) => 'Operator oder Stations-Rufzeichen konnten nicht geändert werden: ${error}',
			'loggingControls.power' => 'Leistung',
			'loggingControls.powerUnit' => 'W',
			'loggingControls.controlSettings' => 'Logging-Steuerungen',
			'loggingControls.spottingControl' => 'Spot',
			'loggingControls.spottingSelfControl' => 'Selbstspot',
			'loggingControls.spotSelfAt' => ({required Object freq}) => 'Selbstspot auf ${freq}',
			'loggingControls.spotOtherAt' => ({required Object call, required Object freq}) => 'Spot ${call} auf ${freq}',
			'loggingControls.spotTooLate' => ({required Object call}) => 'Zu spät, um Spot auf ${call} zu melden',
			'loggingControls.spotNoFreq' => 'Zuerst eine Frequenz zum Spotten einstellen',
			'loggingControls.selfSpotDisabled' => 'Selbstspot deaktiviert',
			'loggingControls.spotComment' => 'Kommentar',
			'loggingControls.spottingAutoControl' => 'Automatischer erneuter Spot',
			'loggingControls.spotAutoEvery' => ({required Object minutes}) => 'Alle ${minutes} Minuten erneuter Spot',
			'loggingControls.spotAutoNext' => ({required Object time}) => 'Auto in ${time}. Stoppen?',
			'loggingControls.spotAutoInMinutes' => ({required Object minutes}) => 'Auto in ${minutes}min',
			'loggingControls.spotAutoInSeconds' => ({required Object seconds}) => 'Auto in ${seconds}s',
			'loggingControls.spotAutoInCount' => ({required Object seconds}) => 'Auto in ${seconds}',
			'loggingControls.spotAutoNotStarted' => 'Automatischer erneuter Spot nicht gestartet: Der Spot ist nicht durchgegangen',
			'loggingControls.spotAutoMoved' => 'Automatischer erneuter Spot nicht gestartet: Die Frequenz hat sich beim Spotten geändert',
			'loggingControls.spotAutoStopped' => 'Automatischer erneuter Spot gestoppt',
			'loggingControls.spotAutoLeftFreq' => 'Automatischer erneuter Spot gestoppt: Die Frequenz hat sich geändert',
			'loggingControls.spotAutoNoFreq' => 'Automatischer erneuter Spot gestoppt: Das Funkgerät meldet keine Frequenz',
			'loggingControls.spotBusy' => 'Ein anderer Spot wird noch gesendet',
			'loggingControls.bandOrFreqRequired' => 'Stelle vor dem Loggen eine Frequenz oder ein Band ein',
			'loggingControls.modeRequired' => 'Wähle vor dem Loggen einen Modus',
			'loggingControls.localSpotNeedsFrequency' => 'Ein lokaler Spot braucht eine Frequenz',
			'loggingControls.localSpotNeedsLiveTime' => 'Lokale Spots sind nur zur Live-Zeit möglich',
			'loggingControls.localSpotsOff' => 'Lokale Spots sind unter Einstellungen › Spotting ausgeschaltet',
			'loggingControls.incompleteExchange' => ({required Object fields}) => 'Fülle ${fields} aus oder setze ein ?, wo du nichts aufgenommen hast',
			'loggingControls.incompleteExchangeShift' => ({required Object fields}) => 'Fülle ${fields} aus oder setze ein ?, wo du nichts aufgenommen hast. Shift+Enter loggt es so, wie es ist',
			'loggingControls.missingBand' => 'Kein Band',
			'loggingControls.missingMode' => 'Kein Modus',
			'loggingControls.saveFailed' => ({required Object error}) => 'Konnte nicht gespeichert werden: ${error}',
			'loggingControls.deleteFailed' => ({required Object error}) => 'Konnte nicht gelöscht werden: ${error}',
			'loggingControls.slideNotLogged' => ({required Object call, required Object reason}) => '${call} nicht geloggt. ${reason}',
			'loggingControls.slideNotLoggedPlain' => ({required Object call}) => '${call} nicht geloggt',
			'loggingControls.slideNoCall' => 'Spot nicht geloggt: Er hat kein Rufzeichen',
			'loggingControls.slideEditOpen' => 'Ein Kontakt ist zum Bearbeiten geöffnet',
			'loggingControls.slideEntryInProgress' => 'Im Logging-Panel ist ein Eintrag in Arbeit',
			'loggingControls.info.noQsos' => 'Noch keine QSOs… Lass uns loslegen!',
			'loggingControls.info.qsoCountOne' => '1 QSO',
			'loggingControls.info.qsoCountOther' => ({required Object count}) => '${count} QSOs',
			'loggingControls.info.qsosInTime' => ({required Object count, required Object time}) => '${count} in ${time}',
			'loggingControls.info.ratePerHour' => ({required Object rate}) => '${rate} QSO/h',
			'loggingControls.info.rateWithSplit' => ({required Object rate, required Object paused, required Object active}) => '${rate} (${paused} pausiert, ${active} aktiv)',
			'loggingControls.info.ratePerDay' => ({required Object rate}) => '${rate} QSO/Tag',
			'loggingControls.info.sinceLast' => ({required Object time}) => '${time} seit dem letzten Mal',
			'loggingControls.info.ratePer10' => ({required Object rate}) => '${rate} Q/h für die letzten 10',
			'loggingControls.info.ratePer100' => ({required Object rate}) => '${rate} Q/h für die letzten 100',
			'loggingControls.info.distanceTo' => ({required Object distance}) => '${distance} nach',
			'loggingControls.info.distanceBearingTo' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) nach',
			'loggingControls.info.distanceBearingsTo' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) nach',
			'loggingControls.info.distanceAway' => ({required Object distance}) => '${distance} entfernt',
			'loggingControls.info.distanceBearingAway' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) entfernt',
			'loggingControls.info.distanceBearingsAway' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) entfernt',
			'loggingControls.info.noticeFromScorer' => ({required Object scorer, required Object notice}) => '${scorer}: ${notice}',
			'loggingControls.info.noticeDupe' => 'Dupe!',
			'loggingControls.info.noticeNewBand' => 'Neues Band',
			'loggingControls.info.noticeNewMode' => 'Neuer Modus',
			'loggingControls.info.noticeNewDXCC' => 'Neues DXCC',
			'loggingControls.info.noticeNewState' => 'Neuer Staat',
			'loggingControls.info.noticeNewProvince' => 'Neue Provinz',
			'loggingControls.info.noticeNewDay' => 'Neuer Tag',
			'loggingControls.info.noticeNewRef' => 'Neue Ref',
			'loggingControls.info.noticeNewMult' => 'Neuer Multi',
			'loggingControls.info.noticeNewZone' => 'Neue Zone',
			'loggingControls.info.noticeInvalidMode' => 'Falscher Modus',
			'loggingControls.info.noticeInvalidBand' => 'Falsches Band',
			'loggingControls.info.noticeInvalidCategory' => 'Nicht arbeitbar',
			'loggingControls.info.noticeOverTime' => 'Zeit abgelaufen',
			'loggingControls.info.noticeWorkedBefore' => 'Schon gearbeitet',
			'loggingControls.info.noticeNewPark' => 'Neuer Park',
			'loggingControls.info.noticeNewSection' => 'Neue Sektion',
			'loggingControls.info.noticeBonusStation' => 'Bonusstation!',
			'loggingControls.info.noticeMissingExchange' => 'Kein Austausch',
			'loggingControls.info.noticeInvalidExchange' => 'Fehlerhafter Austausch',
			'loggingControls.info.noticeUnknownEvent' => 'Unbekanntes Event',
			'loggingControls.info.noticeIncompleteCall' => 'Unvollständiges Rufzeichen – nicht gewertet',
			'loggingControls.info.noticeOurGrid' => 'Unseren Grid festlegen',
			'loggingControls.info.noticeRareCounty' => 'Seltener Landkreis!',
			'loggingControls.info.noticeOurLocation' => 'Unseren Landkreis festlegen',
			'loggingControls.info.noticeShortGrid' => 'Grid zu kurz',
			'formChrome.untitled' => '(ohne Titel)',
			'formChrome.showMore' => 'Mehr anzeigen',
			'formChrome.showAll' => 'Alle anzeigen',
			'formChrome.showFewer' => 'Weniger anzeigen',
			'formChrome.defaults' => 'Standardwerte',
			'formChrome.search' => 'Suchen',
			'formChrome.clear' => 'Leeren',
			'formChrome.openPage' => 'Seite öffnen',
			'formChrome.connected' => 'Verbunden',
			'formChrome.notConnected' => 'Nicht verbunden',
			'formChrome.manage' => 'Verwalten',
			'formChrome.connect' => 'Verbinden',
			'formChrome.formTitle' => 'Formular',
			'formChrome.addItem' => ({required Object label}) => '${label} hinzufügen',
			'formChrome.editItem' => ({required Object label}) => '${label} bearbeiten',
			'formChrome.multiselectStatus' => ({required Object shown, required Object total, required Object selected}) => 'Es werden ${shown} von ${total} angezeigt (${selected} ausgewählt)',
			'formChrome.validationError' => ({required Object error}) => 'Validierungsfehler: ${error}',
			'formChrome.transformationError' => ({required Object error}) => 'Umwandlungsfehler: ${error}',
			'formChrome.notANumber' => 'Keine Zahl',
			'formChrome.actionError' => ({required Object error}) => 'Fehler: ${error}',
			'formChrome.removeItem' => 'Löschen',
			'formChrome.deleteItemTitle' => ({required Object name}) => '${name} löschen?',
			'formChrome.storageUnavailable' => 'Anmeldeinformationen nicht verfügbar',
			'formChrome.notSaved' => 'Nicht gespeichert: Diese Änderung konnte nicht abgelegt werden',
			'qsoEditForm.title' => 'QSO bearbeiten',
			'qsoEditForm.operatorCall' => 'Operator',
			'qsoEditForm.position' => 'Funkplatz',
			'qsoEditForm.ourGrid' => 'Unser Grid',
			'qsoEditForm.theirName' => 'Name',
			'qsoEditForm.theirGrid' => 'Grid',
			'qsoEditForm.theirState' => 'Staat',
			'qsoEditForm.band' => 'Band',
			'qsoEditForm.notes' => 'Notizen',
			'qsoEditForm.sectionQso' => 'QSO',
			'qsoEditForm.sectionTheir' => 'Deren Info',
			'qsoEditForm.sectionOur' => 'Unsere Info',
			'qsoEditForm.sectionNotes' => 'Notizen',
			'qsoEditForm.theirCity' => 'Stadt',
			'qsoEditForm.theirCounty' => 'Landkreis',
			'qsoEditForm.theirEntity' => 'Entität',
			'qsoEditForm.theirCqZone' => 'CQ-Zone',
			'qsoEditForm.theirItuZone' => 'ITU-Zone',
			'qsoEditForm.theirArrlSection' => 'ARRL-Sektion',
			'qsoEditForm.theirLat' => 'Breitengrad',
			'qsoEditForm.theirLon' => 'Längengrad',
			'qsoEditForm.theirPower' => 'Deren Leistung',
			'qsoList.empty' => 'Noch keine QSOs – arbeite jemanden!',
			'qsoList.bandOrModeWarning' => 'Bitte prüfe, ob Band und Modus stimmen',
			'qsoList.today' => 'Heute',
			'qsoList.yesterday' => 'Gestern',
			'qsoList.tomorrow' => 'Morgen',
			'qsoList.find.menuItem' => ({required Object shortcut}) => 'Im Log suchen (${shortcut})',
			'qsoList.find.menuItemNoShortcut' => 'Im Log suchen',
			'qsoList.find.hint' => 'QSO-Nummer oder Rufzeichen',
			'qsoList.find.noMatches' => 'Kein Treffer',
			'qsoList.find.noOperationQsos' => 'Keine QSOs in diesem Betrieb',
			'qsoList.find.noPeriodQsos' => 'Keine QSOs in diesem Zeitraum',
			'qsoList.find.outsideQsosOne' => '1 QSO außerhalb dieses Betriebs',
			'qsoList.find.outsideQsosOther' => ({required Object count}) => '${count} QSOs außerhalb dieses Betriebs',
			'qsoList.find.pastQsosOne' => '1 früheres QSO',
			'qsoList.find.pastQsosOther' => ({required Object count}) => '${count} frühere QSOs',
			'loggingPanel.stats' => 'Betriebsstatistik',
			'loggingPanel.scoring' => 'Wertung',
			'loggingPanel.duplicates' => 'Duplikate',
			'fyi.swrAlert' => ({required Object swr}) => 'Hohes SWR ${swr}',
			'fyi.swrWarning' => ({required Object swr}) => 'SWR ${swr}',
			'fyi.respotIn' => ({required Object seconds}) => 'Erneuter Spot in ${seconds} s',
			'fyi.spottedBy' => ({required Object spotter}) => 'Gespottet von ${spotter}',
			'fyi.spottedByOn' => ({required Object spotter, required Object freq}) => 'Gespottet von ${spotter} auf ${freq}',
			'fyi.run' => 'Run',
			'fyi.sp' => 'S&P',
			'callInfo.qrz' => 'QRZ',
			'callInfo.showImage' => 'Bild anzeigen',
			'callInfo.loadPhotoFrom' => ({required Object host}) => 'Foto von ${host} laden',
			'callInfo.imageUnavailable' => 'Foto nicht verfügbar',
			'callInfo.photo' => 'Foto',
			'callInfo.notes' => 'Notizen',
			'callInfo.distanceTo' => ({required Object distance}) => '${distance} nach',
			'callInfo.distanceBearingTo' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) nach',
			'callInfo.distanceBearingsTo' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) nach',
			'callInfo.distanceAway' => ({required Object distance}) => '${distance} entfernt',
			'callInfo.distanceBearingAway' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) entfernt',
			'callInfo.distanceBearingsAway' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) entfernt',
			'callInfo.awayPortable' => 'Portabel',
			'callInfo.awayMobile' => 'Mobil',
			'callInfo.awayMaritimeMobile' => 'Maritim-mobil',
			'callInfo.awayAeronauticalMobile' => 'Aeronautisch-mobil',
			'callInfo.awayParachuteMobile' => 'Fallschirm-mobil',
			'callInfo.withAway' => ({required Object place, required Object away}) => '${place} (${away})',
			'callInfo.thisOpCountOne' => '1 QSO in diesem Betrieb',
			'callInfo.thisOpCountOther' => ({required Object count}) => '${count} QSOs in diesem Betrieb',
			'callInfo.otherOpsCountOne' => '1 QSO in anderen Betrieben',
			'callInfo.otherOpsCountOther' => ({required Object count}) => '${count} QSOs in anderen Betrieben',
			'callInfo.andMore' => ({required Object count}) => '… und ${count} mehr',
			'callInfo.withCall' => ({required Object call}) => 'mit ${call}',
			'callInfo.fromOperation' => ({required Object where}) => 'aus ${where}',
			'callInfo.history.last7days' => ({required Object n}) => '${n} in den letzten 7 Tagen',
			'callInfo.history.today' => ({required Object n}) => '${n} heute',
			'callInfo.history.qsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} QSO', other: '${n} QSOs', ), 
			'settings.title' => 'Einstellungen',
			'settings.language' => 'Sprache',
			'settings.languageSystem' => ({required Object language}) => 'Systemeinstellungen folgen (${language})',
			'settings.theme.title' => 'Design',
			'settings.theme.system' => 'Systemeinstellungen folgen',
			'settings.theme.light' => 'Hell',
			'settings.theme.dark' => 'Dunkel',
			'settings.themeDescription.system' => 'Das Design folgt den Systemeinstellungen',
			'settings.themeDescription.light' => 'Immer im Hellmodus',
			'settings.themeDescription.dark' => 'Immer im Dunkelmodus',
			'settings.fontScale' => 'Schriftgröße',
			'settings.fontScaleOpts.smallestMinusMinus' => 'Kleinste--',
			'settings.fontScaleOpts.smallestMinus' => 'Kleinste-',
			'settings.fontScaleOpts.smallest' => 'Kleinste',
			'settings.fontScaleOpts.smaller' => 'Kleiner',
			'settings.fontScaleOpts.normal' => 'Normal',
			'settings.fontScaleOpts.larger' => 'Größer',
			'settings.fontScaleOpts.largest' => 'Größte',
			'settings.fontScaleOpts.largestPlus' => 'Größte+',
			'settings.fontScaleOpts.largestPlusPlus' => 'Größte++',
			'settings.keepDeviceAwake.title' => 'Gerät wach halten',
			'settings.keepDeviceAwake.descriptionOn' => 'Das Gerät bleibt wach, solange du in der Logging-Ansicht bist oder ein Sync läuft',
			'settings.keepDeviceAwake.descriptionOff' => 'Das Gerät geht wie gewohnt in den Ruhezustand',
			'settings.layoutDensity' => 'Layout-Dichte',
			'settings.layoutDensityOpts.auto' => 'Automatisch',
			'settings.layoutDensityOpts.densest' => 'Am dichtesten',
			'settings.layoutDensityOpts.dense' => 'Dicht',
			'settings.layoutDensityOpts.normal' => 'Normal',
			'settings.layoutDensityOpts.sparse' => 'Locker',
			'settings.layoutDensityOpts.sparsest' => 'Am lockersten',
			'settings.layoutDensityClamped' => ({required Object effective}) => 'das Fenster ist zu niedrig, es wird ${effective} verwendet',
			'settings.layoutDensityAtLimit' => 'am Anschlag',
			'settings.distanceUnits' => 'Entfernungseinheiten',
			'settings.distanceUnitsOpts.kilometers' => 'Kilometer',
			'settings.distanceUnitsOpts.miles' => 'Meilen',
			'settings.userInterface' => 'Benutzeroberfläche',
			'settings.logging.title' => 'Logging',
			'settings.logging.leftieMode.title' => 'Linkshänder-Modus',
			'settings.logging.leftieMode.descriptionOn' => 'Das Layout für Linkshänder wird verwendet',
			'settings.logging.leftieMode.descriptionOff' => 'Das Layout für Rechtshänder wird verwendet',
			'settings.logging.countryFlags.title' => 'Länderflaggen',
			'settings.logging.countryFlags.dx' => 'Nur für DX-Kontakte anzeigen',
			'settings.logging.countryFlags.all' => 'Flaggen für alle Kontakte anzeigen',
			'settings.logging.countryFlags.none' => 'Keine Flaggen anzeigen',
			'settings.logging.countryFlagsDescription.dx' => 'Flaggen werden nur für DX-Kontakte angezeigt',
			'settings.logging.countryFlagsDescription.all' => 'Flaggen werden für alle Kontakte angezeigt',
			'settings.logging.countryFlagsDescription.none' => 'Es werden keine Flaggen angezeigt',
			'settings.logging.suggestDefaultOperator.title' => 'Operator vorschlagen',
			'settings.logging.suggestDefaultOperator.descriptionOn' => 'Dein Rufzeichen wird als Operator vorgeschlagen, wenn ein Betrieb unter einem anderen Stations-Rufzeichen läuft',
			'settings.logging.suggestDefaultOperator.descriptionOff' => 'Der Operator bleibt leer, solange du ihn nicht ausfüllst',
			'settings.logging.showBearing.title' => 'Peilung anzeigen',
			'settings.logging.showBearing.descriptionOn' => 'Geschätzte Peilung zur Station wird angezeigt',
			'settings.logging.showBearing.descriptionOff' => 'Peilungsinformationen werden nicht angezeigt',
			'settings.logging.showReverseBearing.title' => 'Auch Gegenpeilung anzeigen',
			'settings.logging.showReverseBearing.descriptionOn' => 'Peilung von der Station wird ebenfalls angezeigt, als „45° / 225°“',
			'settings.logging.showReverseBearing.descriptionOff' => 'Nur die Peilung zur Station wird angezeigt',
			'settings.logging.swapLoggingFields.title' => 'Logging-Felder tauschen',
			'settings.logging.swapLoggingFields.oursFirst' => 'Unsere zuerst',
			'settings.logging.swapLoggingFields.theirsFirst' => 'Deren zuerst',
			'settings.logging.swapLoggingFields.byStyle' => 'Nach Run / S&P',
			'settings.logging.swapLoggingFieldsDescription.oursFirst' => 'Unsere Felder werden immer zuerst angezeigt',
			'settings.logging.swapLoggingFieldsDescription.theirsFirst' => 'Deren Felder werden immer zuerst angezeigt',
			'settings.logging.swapLoggingFieldsDescription.byStyle' => 'Im S&P-Betrieb werden deren Felder zuerst angezeigt',
			'settings.logging.trackOpStyle.title' => 'Betriebsstil Run / S&P erfassen',
			'settings.logging.trackOpStyle.never' => 'Nie',
			'settings.logging.trackOpStyle.keyer' => 'Bei Verwendung eines Keyers',
			'settings.logging.trackOpStyle.always' => 'Immer',
			'settings.logging.trackOpStyleDescription.never' => 'Es wird nicht erfasst, ob du im Run- oder im S&P-Betrieb arbeitest',
			'settings.logging.trackOpStyleDescription.keyer' => 'Der Betriebsstil wird erfasst, sobald du in einem Betrieb eine Keyer-Nachricht sendest oder selbst Run oder S&P wählst',
			'settings.logging.trackOpStyleDescription.always' => 'Es wird erfasst, ob du im Run- oder im S&P-Betrieb arbeitest, und bei jedem Kontakt vermerkt',
			'settings.logging.alwaysShowStyle.title' => 'Run/S&P-Indikator immer anzeigen',
			'settings.logging.alwaysShowStyle.descriptionOn' => 'Wird im Run- und im S&P-Betrieb angezeigt',
			'settings.logging.alwaysShowStyle.descriptionOff' => 'Wird nur im Run-Betrieb angezeigt',
			'settings.logging.autoAdvanceFields.title' => 'Felder automatisch weiterschalten',
			'settings.logging.autoAdvanceFields.description' => 'Springt automatisch zum nächsten Feld, sobald der Wert vollständig eingegeben ist, nur bei manchen Feldern (mit * markiert)',
			'settings.logging.defaultReport.title' => 'Standard-Rapport – Phone',
			'settings.logging.defaultReport.description' => 'Wird verwendet, wenn „Ges.“ oder „Empf.“ bei SSB, FM oder AM leer bleibt',
			'settings.logging.defaultReportCW.title' => 'Standard-Rapport – CW und Digital',
			'settings.logging.defaultReportCW.description' => 'Wird verwendet, wenn „Ges.“ oder „Empf.“ bei CW, RTTY und anderen Digitalmodi leer bleibt',
			'settings.logging.invalidReport' => ({required Object example}) => 'Kein vollständiger Rapport: Gib ihn in Ziffern an, z.B. ${example}',
			'settings.logging.defaultReportFT8.title' => 'Standard-Rapport – FT8 und Weak-Signal-Modi',
			'settings.logging.defaultReportFT8.description' => 'Wird verwendet, wenn „Ges.“ oder „Empf.“ bei FT8, FT4, JS8, Q65 und den JT-Modi leer bleibt',
			'settings.logging.numbersRow.title' => 'Zahlenreihe',
			'settings.logging.numbersRow.description' => 'Zeigt beim Loggen eine Reihe Zifferntasten über der Tastatur an',
			'settings.logging.numbersRowExtra.title' => 'Schrägstrich- und Punkttaste',
			'settings.logging.numbersRowExtra.description' => 'Fügt eine kontextabhängige Taste hinzu: „/“ für Rufzeichen, „.“ für Zahlen',
			'settings.logging.numbersRowVibrate.title' => 'Bei Tastendruck vibrieren',
			'settings.logging.numbersRowVibrate.description' => 'Haptisches Feedback, wenn du auf eine Zifferntaste tippst',
			'settings.logging.bands' => 'Bevorzugte Bänder',
			'settings.logging.modes' => 'Bevorzugte Modi',
			'settings.catServer.title' => 'CAT-Server',
			'settings.catServer.description' => 'Anderen Apps (WSJT-X, Logging-Programme usw.) erlauben, das Funkgerät über Ham2K Power Logger zu steuern.',
			'settings.catServer.protocol' => 'Protokoll',
			'settings.catServer.protocolOpts.off' => 'Deaktiviert',
			'settings.catServer.protocolOpts.rigctld' => 'Hamlib rigctld',
			'settings.catServer.protocolOpts.flrig' => 'flrig',
			'settings.catServer.protocolOpts.hrd' => 'Ham Radio Deluxe®',
			'settings.catServer.protocolOpts.n3fjp' => 'N3FJP',
			'settings.catServer.port' => 'Port',
			'settings.catServer.openAccess' => 'Offener Zugriff',
			'settings.catServer.openAccessOn' => 'Jeder Computer im lokalen Netzwerk kann sich verbinden.',
			'settings.catServer.openAccessOff' => 'Nur Apps auf diesem Computer können sich verbinden.',
			'settings.catServer.allowTransmit' => 'Apps das Senden erlauben',
			'settings.catServer.allowTransmitOn' => ({required Object minutes}) => 'Apps können die PTT des Funkgeräts tasten, jeweils bis zu ${minutes} Minuten lang.',
			'settings.catServer.allowTransmitOnNetwork' => ({required Object minutes}) => 'Apps auf jedem Computer im lokalen Netzwerk können die PTT des Funkgeräts tasten, jeweils bis zu ${minutes} Minuten lang.',
			'settings.catServer.allowTransmitOff' => 'Apps können das Funkgerät nicht tasten. Nutze VOX oder die eigene PTT-Lösung der Apps.',
			'settings.catServer.allowTransmitUnsupported' => 'Das Funkgerät am Haupt-VFO kann von Ham2K Power Logger nicht getastet werden, daher können Apps nicht darüber senden.',
			'settings.catServer.off' => 'Aus.',
			'settings.catServer.starting' => ({required Object protocol}) => '${protocol}, startet…',
			'settings.catServer.listening' => ({required Object protocol, required Object port, required Object clients}) => '${protocol} auf Port ${port}. Verbundene Clients: ${clients}.',
			'settings.catServer.listeningNoRadio' => ({required Object protocol, required Object port}) => '${protocol} auf Port ${port}, aber am Haupt-VFO ist kein Funkgerät verbunden.',
			'settings.catServer.failed' => ({required Object protocol, required Object port, required Object error}) => '${protocol} kann nicht auf Port ${port} lauschen: ${error}',
			'settings.catServer.portInUse' => ({required Object protocol, required Object port}) => '${protocol} kann nicht auf Port ${port} lauschen: Ein anderes Programm verwendet ihn, oft ${protocol} selbst. Schließe dieses Programm oder wähle einen anderen Port.',
			'settings.catServer.portDenied' => ({required Object protocol, required Object port}) => '${protocol} kann nicht auf Port ${port} lauschen: Dieser Computer erlaubt es nicht. Wähle einen Port über 1024.',
			'settings.catServer.stopped' => ({required Object protocol, required Object port}) => '${protocol} lauscht nicht mehr auf Port ${port}. Versuche es erneut…',
			'settings.cluster.title' => 'DX-Cluster',
			'settings.cluster.description' => 'Der Server, an den Erweiterungen Spots senden und von dem sie Spots lesen, angemeldet mit dem Rufzeichen des Operators.',
			'settings.cluster.connect' => 'Mit Cluster verbinden',
			'settings.cluster.connectOn' => 'Erweiterungen verbinden sich mit dem Cluster, wenn sie ihn brauchen',
			'settings.cluster.connectOff' => 'Nichts verbindet sich mit dem Cluster',
			'settings.cluster.nodeFilters' => 'Filter am Cluster einstellen',
			'settings.cluster.nodeFiltersOn' => 'Erweiterungen schränken ein, was der Cluster dir sendet, auch für deine anderen Cluster-Programme',
			'settings.cluster.nodeFiltersOff' => 'Der Cluster sendet alles, was seine Filter für dein Rufzeichen durchlassen',
			'settings.cluster.console' => 'Konsole anzeigen',
			'settings.cluster.consoleDescription' => 'Was der Cluster sendet, und ein Feld zum Eingeben von Befehlen',
			'settings.cluster.consoleTitle' => 'Cluster-Konsole',
			'settings.cluster.consoleConnect' => 'Verbinden',
			'settings.cluster.consoleDisconnect' => 'Trennen',
			'settings.cluster.consoleCommand' => 'Befehl',
			'settings.cluster.consoleEmpty' => 'Noch nichts. Verbinde dich oder warte, bis eine Erweiterung den Cluster nutzt.',
			'settings.cluster.consoleRetry' => ({required Object command}) => 'Sende erneut: ${command}',
			'settings.cluster.consoleGaveUp' => ({required Object command, required Object reason}) => 'Nicht gesendet: ${command} (${reason})',
			'settings.cluster.server' => 'Cluster-Server',
			'settings.cluster.selectServer' => 'Server auswählen',
			'settings.cluster.serverOther' => 'Anderer',
			'settings.cluster.serverOtherIncomplete' => ({required Object node}) => 'Noch kein Host eingegeben, daher gehen Spots an ${node}',
			'settings.cluster.customHost' => 'Server',
			_ => null,
		} ?? switch (path) {
			'settings.cluster.customPort' => 'Port',
			'settings.cluster.password' => 'Passwort',
			'settings.cluster.passwordDescription' => 'Nur falls nötig',
			'settings.cluster.passwordStored' => ({required Object node}) => 'Passwort für ${node} gespeichert',
			'settings.cluster.scrollback' => 'Gespeicherte Zeilen',
			'settings.cluster.scrollbackOpt' => ({required Object count}) => '${count} Zeilen',
			'settings.cluster.connection' => 'Verbindung',
			'settings.cluster.statusIdle' => 'Nicht verbunden. Die Verbindung wird hergestellt, wenn eine Erweiterung sie braucht. Tippe, um zu testen.',
			'settings.cluster.statusConnecting' => ({required Object node}) => 'Verbinde mit ${node}…',
			'settings.cluster.statusConnected' => ({required Object node, required Object call}) => 'Verbunden mit ${node} als ${call}.',
			'settings.cluster.statusFailed' => ({required Object node, required Object reason}) => 'Verbindung mit ${node} konnte nicht hergestellt werden: ${reason}',
			'settings.cluster.statusUnsupported' => 'In der Web-Version nicht verfügbar.',
			'settings.cluster.statusOff' => 'Aus. Schalte „Mit Cluster verbinden“ ein, um ihn zu nutzen.',
			'settings.cluster.errors.noCall' => 'kein Operator-Rufzeichen zum Anmelden',
			'settings.cluster.errors.connectFailed' => 'der Knoten konnte nicht erreicht werden',
			'settings.cluster.errors.needsPassword' => 'der Knoten verlangt ein Passwort, und es ist keines gespeichert',
			'settings.cluster.errors.loginFailed' => 'der Knoten hat die Anmeldung nicht akzeptiert',
			'settings.cluster.errors.disconnected' => 'der Knoten hat die Verbindung beendet',
			'settings.cluster.errors.timeout' => 'der Knoten hat nicht geantwortet',
			'settings.cluster.errors.off' => '„Mit Cluster verbinden“ ist aus',
			'settings.spotting.title' => 'Spotting',
			'settings.spotting.respotInterval' => 'Automatischer erneuter Spot alle',
			'settings.spotting.minutes' => ({required Object minutes}) => '${minutes} min',
			'settings.spotting.autoRespotByDefault' => 'Automatischer erneuter Spot als Standard',
			'settings.spotting.autoRespotByDefaultOn' => 'Der automatische erneute Spot wird nach jedem gemeldeten Spot aktiviert',
			'settings.spotting.autoRespotByDefaultOff' => 'Der automatische erneute Spot muss von Hand aktiviert werden',
			'settings.spotting.pulseBeforeRespot' => 'Vor jedem automatischen erneuten Spot pulsieren',
			'settings.spotting.pulseBeforeRespotOn' => ({required Object seconds}) => 'Der Spot-Chip pulsiert in den ${seconds} Sekunden vor jedem erneuten Spot blau',
			'settings.spotting.pulseBeforeRespotOff' => 'Kein Pulsieren vor einem automatischen erneuten Spot',
			'settings.spotting.localSpots' => 'Lokale Spots aktivieren',
			'settings.spotting.localSpotsDescription' => 'Rufzeichen, die du hörst, in der Spots-Liste speichern',
			'settings.spotting.destinations' => 'Ziele',
			'settings.spotting.destinationAll' => 'Alle Spots',
			'settings.spotting.destinationQrvQrt' => 'Nur QRV und QRT',
			'settings.spotting.destinationExceptAuto' => 'Alle außer automatischen erneuten Spots',
			'settings.spotting.destinationNone' => 'Keine Spots senden',
			'settings.radio.title' => 'CAT-Steuerung',
			'settings.radio.loggingAndCat' => 'Logging & CAT',
			'settings.radio.tuningSection' => 'Abstimmung',
			'settings.radio.keyerSection' => 'Keyer',
			'settings.radio.servicesSection' => 'Dienste',
			'settings.radio.stationConfigurationSection' => 'Stationskonfiguration',
			'settings.radio.moreSettings' => 'Weitere Einstellungen zur Stationskonfiguration',
			'settings.radio.units.ms' => 'ms',
			'settings.radio.units.kHz' => 'kHz',
			'settings.radio.units.kHzPerSecond' => 'kHz/s',
			'settings.radio.units.hz' => 'Hz',
			'settings.radio.pttKey.title' => 'PTT per Tastatur steuern',
			'settings.radio.pttKey.modes.off' => 'Nein',
			'settings.radio.pttKey.modes.toggle' => 'Umschalten',
			'settings.radio.pttKey.modes.hold' => 'Halten',
			'settings.radio.pttKey.descriptions.off' => 'Die Tastatur tastet das Funkgerät nicht.',
			'settings.radio.pttKey.descriptions.toggle' => 'In Phone-Modi tastet die PTT-Taste das Funkgerät, und erneutes Drücken schaltet wieder auf Empfang. Nach einer Minute schaltet es von selbst auf Empfang zurück.',
			'settings.radio.pttKey.descriptions.hold' => 'In Phone-Modi sendet das Funkgerät, solange die PTT-Taste gedrückt gehalten wird, höchstens eine Minute lang.',
			'settings.radio.pttKey.key' => 'PTT-Taste',
			'settings.radio.pttKey.pill' => 'TX',
			'settings.radio.pttKey.transmitting' => 'Sendet',
			'settings.radio.smartVfoSnap.title' => 'Intelligentes VFO-Einrasten',
			'settings.radio.smartVfoSnap.descriptionOn' => 'Sobald du nicht mehr am Abstimmknopf drehst, wird die Frequenz auf einen sinnvollen Schritt gerundet. Nur in Phone-Modi.',
			'settings.radio.smartVfoSnap.descriptionOff' => 'Die Frequenz bleibt genau dort, wo du sie eingestellt hast.',
			'settings.radio.snapDebounce.title' => 'VFO-Einrasten: Wartezeit',
			'settings.radio.snapDebounce.description' => 'Wie lange der Abstimmknopf stillstehen muss, bevor die Frequenz gerundet wird. Kürzer wirkt unmittelbar; länger lässt Raum für langsames Drehen.',
			'settings.radio.snapLongMove.title' => 'VFO-Einrasten: Lange Bewegung',
			'settings.radio.snapLongMove.description' => 'Drehst du mindestens so weit, wird die Frequenz auf ein ganzes kHz gerundet, egal wie langsam du zum Schluss gedreht hast.',
			'settings.radio.snapMinMove.title' => 'VFO-Einrasten: Kleinste Bewegung',
			'settings.radio.snapMinMove.description' => 'Drehst du weniger weit, wird die Frequenz nicht gerundet, damit die Feinabstimmung unberührt bleibt.',
			'settings.radio.snapMinSpeed.title' => 'VFO-Einrasten: Langsamste Bewegung',
			'settings.radio.snapMinSpeed.description' => 'Drehst du langsamer am Abstimmknopf, wird die Frequenz nicht gerundet, außer es war eine lange Bewegung.',
			'settings.radio.enterSends.pillOff' => 'ESM Aus',
			'settings.radio.enterSends.pillRun' => 'ESM Run',
			'settings.radio.enterSends.pillSp' => 'ESM S&P',
			'settings.radio.enterSends.field' => 'Enter sendet Nachrichten',
			'settings.radio.enterSends.off' => 'Aus',
			'settings.radio.enterSends.run' => 'Run',
			'settings.radio.enterSends.sp' => 'S&P',
			'settings.radio.enterSends.semantics' => ({required Object state}) => 'Enter sendet Nachrichten: ${state}. Tippe, um zu ändern.',
			'settings.radio.keyerSpeed.title' => 'Keyer-Geschwindigkeit',
			'settings.radio.keyerSpeed.unit' => 'WPM',
			'settings.radio.keyerSpeed.pill' => ({required Object wpm}) => '${wpm} wpm',
			'settings.radio.cwMessages.title' => 'CW-Keyer-Nachrichten',
			'settings.radio.cwMessages.notSupported' => 'Das aktuelle Funkgerät unterstützt keine CW-Tastung',
			'settings.radio.cwMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.cwMessages.messageTitle' => ({required Object n}) => 'Nachricht ${n}',
			'settings.radio.cwMessages.labelField' => 'Beschriftung',
			'settings.radio.cwMessages.labelKey' => ({required Object n}) => 'Beschriftung F${n}',
			'settings.radio.cwMessages.details' => 'Details',
			'settings.radio.cwMessages.empty' => '(leer)',
			'settings.radio.cwMessages.sets' => 'Nachrichtensatz',
			'settings.radio.cwMessages.setDefault' => 'Standard',
			'settings.radio.cwMessages.setPota' => 'POTA',
			'settings.radio.cwMessages.setEsm' => 'ESM-Nachrichten',
			'settings.radio.cwMessages.setSaved' => 'Meine Nachrichten',
			'settings.radio.cwMessages.setsTitle' => 'CW-Nachrichtensätze',
			'settings.radio.cwMessages.manageSets' => 'CW-Sätze verwalten…',
			'settings.radio.cwMessages.fileLabel' => 'Ham2K-CW-Nachrichtensatz',
			'settings.radio.cwMessages.fileStem' => 'CW-Nachrichten',
			'settings.radio.cwMessages.repeat' => 'Nachricht 1 wiederholen',
			'settings.radio.cwMessages.repeatShort' => 'M1 wiederholen',
			'settings.radio.cwMessages.cooldown' => 'Pause vor Wiederholung',
			'settings.radio.cwMessages.cooldownSeconds' => ({required Object n}) => '${n} Sekunden',
			'settings.radio.cwMessages.repeatWait' => 'Wird wiederholt',
			'settings.radio.cwMessages.keyboard' => 'Text zum Senden eingeben',
			'settings.radio.cwMessages.keyboardField' => 'Text zum Senden eingeben',
			'settings.radio.cwMessages.help' => 'Hilfe',
			'settings.radio.cwMessages.helpTitle' => 'CW-Nachrichten schreiben',
			'settings.radio.cwMessages.helpIntro' => 'Nachrichten können Vorlagen mit den folgenden Werten verwenden:',
			'settings.radio.cwMessages.helpOpCall' => 'Dein Rufzeichen',
			'settings.radio.cwMessages.helpQsoCall' => 'Deren Rufzeichen – in einem //-Stapel das Rufzeichen, das geloggt wird',
			'settings.radio.cwMessages.helpQsoFullCall' => 'Deren Rufzeichen, wenn ein gültiges vorliegt; leer bei einem Teilrufzeichen',
			'settings.radio.cwMessages.helpQsoPartial' => 'Ein Teilrufzeichen; leer, wenn ein vollständiges gültiges Rufzeichen vorliegt',
			'settings.radio.cwMessages.helpQsoNextCall' => 'In einem //-Stapel das Rufzeichen, das als Nächstes zum Loggen ausgewählt wird, wenn es ein gültiges vollständiges Rufzeichen ist',
			'settings.radio.cwMessages.helpQsoNextPartial' => 'In einem //-Stapel das nächste Teilrufzeichen nach dem Loggen des aktuellen Kontakts',
			'settings.radio.cwMessages.helpQsoName' => 'Deren Vorname, wie eingegeben, sonst aus der Abfrage',
			'settings.radio.cwMessages.helpQsoState' => 'Deren Staat, wie eingegeben, sonst aus der Abfrage',
			'settings.radio.cwMessages.helpKeyerMsg' => 'Nachricht 1, wie sie gesendet würde, innerhalb einer anderen Nachricht. Gültig für die Nachrichten 1 bis 8',
			'settings.radio.cwMessages.helpQsoRst' => 'Der Rapport, den du sendest',
			'settings.radio.cwMessages.helpQsoSerial' => 'Deine laufende Nummer, in einem Wettbewerb, der eine sendet',
			'settings.radio.cwMessages.helpPad' => 'Füllt mit Nullen auf so viele Stellen auf: 7 wird als 007 gesendet',
			'settings.radio.cwMessages.helpCut' => 'Abgekürzte Zahlen, T für 0 und N für 9: 599 wird als 5NN gesendet',
			'settings.radio.cwMessages.helpCutDigits' => 'Wählt die abzukürzenden Ziffern, in Anführungszeichen – 0 ist T, 1 ist A, 5 ist E, 9 ist N',
			'settings.radio.cwMessages.helpFullExample' => 'Vollständiges Beispiel:',
			'settings.radio.cwMessages.helpExample' => 'Sendet W1AW 5NN TT7',
			'settings.radio.cwMessages.helpEsmIntro' => 'Ist „Enter sendet Nachrichten“ eingeschaltet, sendet Enter Nachrichten über ihre Funktionstaste, wie bei N1MM. Der Satz „ESM-Nachrichten“ beginnt mit diesen:',
			'settings.radio.cwMessages.helpEsmCq' => 'Im Run ruft Enter bei leerem Rufzeichenfeld CQ',
			'settings.radio.cwMessages.helpEsmExchange' => 'Dein Austausch: im Run nach deren Rufzeichen, bei S&P nach deren Antwort',
			'settings.radio.cwMessages.helpEsmThanks' => 'Dank, sobald der Kontakt geloggt ist: qso ist der Kontakt, wie er geloggt wurde, next der nächste in der Reihe',
			'settings.radio.cwMessages.helpEsmMyCall' => 'Bei S&P dein Rufzeichen an die Station, der du antwortest',
			'settings.radio.cwMessages.helpEsmHisCall' => 'Im Run deren Rufzeichen vor deinem Austausch',
			'settings.radio.cwMessages.helpEsmAgain' => 'Fragt nach, wenn nichts von deren Austausch aufgenommen wurde',
			'settings.radio.cwMessages.helpEsmStackThanks' => 'Vorschlag für F3 bei //-Stapeln: bedankt sich, ruft dann die nächste gestapelte Station und sendet deinen Austausch oder fragt bei einem Teilrufzeichen nach (TU KR?); ist nichts mehr übrig, nur TU',
			'settings.radio.keyerControl.label' => 'Keyer',
			'settings.radio.keyerControl.cw' => 'WPM',
			'settings.radio.keyerControl.cwSpeed' => ({required Object wpm}) => '${wpm} WPM',
			'settings.radio.keyerControl.voice' => 'Sprache',
			'settings.radio.voiceMessages.title' => 'Phone-Keyer-Nachrichten',
			'settings.radio.voiceMessages.notSupported' => 'Das aktuelle Funkgerät unterstützt keine Phone-Nachrichten',
			'settings.radio.voiceMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.voiceMessages.message' => ({required Object n}) => 'Nachricht ${n}',
			'settings.radio.voiceMessages.messageTitle' => ({required Object n}) => 'Sprachspeicher ${n}',
			'settings.radio.voiceMessages.labelField' => 'Beschriftung',
			'settings.radio.voiceMessages.labelKey' => ({required Object n}) => 'Beschriftung Sprachspeicher ${n}',
			'settings.radio.voiceMessages.durationSeconds' => ({required Object n}) => '${n} s',
			'settings.radio.voiceMessages.emptyOnRadio' => 'Leer',
			'settings.radio.voiceMessages.notMeasured' => 'Unbekannte Länge',
			'settings.radio.voiceMessages.recordButton' => 'Aufnehmen',
			'settings.radio.voiceMessages.stopButton' => 'Stopp',
			'settings.radio.voiceMessages.repeat' => 'Nachricht 1 wiederholen',
			'settings.radio.voiceMessages.recordHelpTitle' => ({required Object model}) => 'Hinweise zum ${model}:',
			'settings.radio.voiceMessages.namedOnDevice' => ({required Object device}) => 'Diese Speicher liegen im Funkgerät von ${device}. Ihre Namen und Längen gehören zu diesem Gerät.',
			'settings.radio.voiceMessages.namedOnRadio' => 'Im Funkgerät gespeichert, wo es auch dessen andere Clients sehen.',
			'settings.radio.voiceMessages.recordHelpYaesuDvs' => 'Warte auf die [REC]-Anzeige am Funkgerät, halte dann die PTT-Taste gedrückt und sprich deine Nachricht auf. Beende die Aufnahme mit der Stopp-Schaltfläche hier in der App, bevor du die PTT loslässt, um unerwünschte Klickgeräusche zu vermeiden.',
			'settings.radio.voiceMessages.recordHelpFt891' => 'Warte, bis die [REC]-Anzeige mindestens viermal geblinkt hat, halte dann die PTT-Taste gedrückt und sprich deine Nachricht auf. Beende die Aufnahme mit der Stopp-Schaltfläche hier in der App, bevor du die PTT loslässt, um unerwünschte Klickgeräusche zu vermeiden.',
			'settings.radio.voiceMessages.recordHelpK3' => 'Stelle MIC Gain so ein, dass bei Sprachspitzen 5 ALC-Balken erscheinen. Tippe auf REC (niemals PTT), dann auf M1–M4, sprich und tippe zum Beenden auf REC. Halte REC gedrückt, um zwischen den beiden Speicherbänken des Funkgeräts zu wechseln.',
			'settings.radio.voiceMessages.pill' => 'Sprache',
			'settings.radio.voiceMessages.play' => ({required Object n}) => 'Speicher ${n} abspielen',
			'settings.radio.voiceMessages.stop' => 'Stopp',
			'settings.radio.voiceMessages.record' => ({required Object n}) => 'Speicher ${n} aufnehmen',
			'settings.radio.voiceMessages.stopRecording' => 'Aufnahme beenden',
			'settings.radio.voiceMessages.playing' => 'Spiele ab…',
			'settings.radio.voiceMessages.recording' => 'Nehme auf…',
			'settings.radio.voiceMessages.recordingMemory' => ({required Object label}) => 'Nehme ${label} auf',
			'settings.radio.voiceMessages.doubtful' => 'Hat das Funkgerät etwas abgespielt? Es meldete sofort wieder Leerlauf.',
			'settings.radio.voiceMessages.recordOnRadio' => 'Die Speicher musst du direkt am Funkgerät aufnehmen.',
			'settings.radio.voiceMessages.sets' => 'Nachrichtensatz',
			'settings.radio.voiceMessages.soundFilesSet' => 'Audiodateien auf diesem Computer',
			'settings.radio.voiceMessages.openFileButton' => 'Datei öffnen',
			'settings.radio.voiceMessages.deleteSetConfirm' => ({required Object name}) => '${name} und die zugehörigen Aufnahmen löschen? Diese Aktion kann nicht rückgängig gemacht werden.',
			'settings.radio.voiceMessages.setsTitle' => 'Sprachnachrichtensätze',
			'settings.radio.voiceMessages.manageSets' => 'Sprachsätze verwalten…',
			'settings.radio.voiceMessages.fileLabel' => 'Ham2K-Sprachnachrichtensatz',
			'settings.radio.voiceMessages.fileStem' => 'Sprachnachrichten',
			'settings.radio.voiceMessages.output' => 'Audio senden an',
			'settings.radio.voiceMessages.outputFor' => ({required Object radio}) => 'Audio für Funkgerät ${radio} senden an',
			'settings.radio.voiceMessages.input' => 'Aufnehmen von',
			'settings.radio.voiceMessages.outputRadio' => 'Über das Netzwerk ans Funkgerät senden',
			'settings.radio.voiceMessages.inputDefault' => 'Systemstandard',
			'settings.radio.voiceMessages.pickDevice' => 'Audiogerät wählen',
			'settings.radio.voiceMessages.deviceMissing' => ({required Object name}) => '${name} (nicht verbunden)',
			'settings.radio.voiceMessages.lead' => 'PTT-Vorlauf',
			'settings.radio.voiceMessages.tail' => 'PTT-Nachlauf',
			'settings.radio.voiceMessages.millis' => ({required Object n}) => '${n} ms',
			'settings.radio.voiceMessages.listenButton' => 'Anhören',
			'settings.radio.voiceMessages.notRecorded' => 'Nicht aufgenommen',
			'settings.radio.voiceMessages.unplayable' => 'Diese Datei kann nicht abgespielt werden',
			'settings.radio.voiceMessages.problemNoOutput' => 'Wähle das Audiogerät, das das Funkgerät speist, bevor du eine Nachricht abspielst.',
			'settings.radio.voiceMessages.problemOutputMissing' => 'Das Audiogerät, das das Funkgerät speist, ist nicht verbunden.',
			'settings.radio.voiceMessages.problemInputMissing' => 'Das Aufnahmegerät ist nicht verbunden.',
			'settings.radio.voiceMessages.problemDeviceFailed' => 'Das Audiogerät konnte nicht geöffnet werden.',
			'settings.radio.voiceMessages.problemNotRecorded' => 'Für diese Nachricht gibt es noch keine Aufnahme.',
			'settings.radio.voiceMessages.problemRecordingSilent' => 'Das Aufnahmegerät hat keinen Ton aufgenommen, die Nachricht wurde daher nicht verändert. Prüfe den Eingang und ob die App das Mikrofon verwenden darf.',
			'settings.radio.voiceMessages.problemRadioAudioUnavailable' => 'Das Funkgerät nimmt gerade kein Audio von der App an. Dafür ist eine Netzwerkverbindung zum Funkgerät nötig.',
			'settings.radio.voiceMessages.problemSourceRefused' => 'Das Funkgerät hat sein Sendeaudio nicht auf die App umgeschaltet, die Nachricht wurde daher gestoppt. Stelle das Funkgerät so ein, dass es das Audio der App sendet.',
			'settings.radio.voiceMessages.problemCannotKey' => 'Dieses Funkgerät kann nicht über CAT getastet werden, daher kann der Computer keine Nachrichten darüber abspielen.',
			'settings.radio.voiceMessages.problemUnplayable' => 'Die Datei dieser Nachricht ist keine Audiodatei, die die App abspielen kann. Verwende eine WAV-, FLAC- oder MP3-Datei oder nimm die Nachricht neu auf.',
			'settings.radio.voiceMessages.problemRecordingFailed' => 'Die Aufnahme ist vorzeitig abgebrochen, die Nachricht wurde daher nicht verändert. Prüfe, ob das Aufnahmegerät noch verbunden ist und ob auf dem Datenträger noch Platz ist.',
			'settings.radio.voiceMessages.problemFileFailed' => 'Die Aufnahme konnte nicht anstelle der Nachricht gespeichert werden, die Nachricht wurde daher nicht verändert.',
			'settings.radio.voiceMessages.problemWordsMissing' => ({required Object words}) => 'Für diese Nachricht fehlen Wörter, die du noch nicht aufgenommen hast: ${words}.',
			'settings.radio.voiceMessages.problemTemplateFailed' => ({required Object error}) => 'Die Vorlage dieser Nachricht hat ein Problem: ${error}',
			'settings.radio.voiceMessages.problemNoOperation' => 'Nachrichten, die mit deinen Wörtern gesagt werden, laufen in einem Betrieb oder in der Jagd, wo es einen Kontakt gibt, für den sie gesagt werden.',
			'settings.radio.voiceMessages.problemNothingSaid' => 'Diese Nachricht sagt für diesen Kontakt nichts.',
			'settings.radio.voiceMessages.templateField' => 'Mit meinen Wörtern sagen',
			'settings.radio.voiceMessages.templateHelp' => 'Lass das Feld leer, um die Aufnahme abzuspielen. Andernfalls wird die Nachricht mit den Wörtern gesagt, die du aufgenommen hast, für jeden Kontakt ausgefüllt mit diesen Werten:',
			'settings.radio.voiceMessages.help' => 'Hilfe',
			'settings.radio.voiceMessages.helpTitle' => 'Nachrichten mit deinen Wörtern sagen',
			'settings.radio.voiceMessages.helpFullExample' => 'Eine ganze Nachricht:',
			'settings.radio.voiceMessages.helpExample' => 'Deren Rufzeichen, deren Rapport und deine Aufnahme von „QSL?“',
			'settings.radio.voiceMessages.playOnRadio' => 'Über das Funkgerät abspielen',
			'settings.radio.voiceMessages.templateHelpCall' => 'Deren Rufzeichen',
			'settings.radio.voiceMessages.templateHelpReport' => 'Der Rapport, den du ihnen gibst',
			'settings.radio.voiceMessages.templateHelpMessage' => 'Die Aufnahme von Nachricht 2, abgespielt wie aufgenommen',
			'settings.radio.voiceMessages.voiced' => 'Mit deinen Wörtern gesagt',
			'settings.radio.voiceMessages.willSay' => ({required Object words}) => 'Sagt: ${words}',
			'settings.radio.voiceMessages.willSayMissing' => ({required Object words}) => 'Noch nicht aufgenommen: ${words}',
			'settings.radio.voiceMessages.previewNoOperation' => 'Öffne einen Betrieb, um zu sehen, was gesagt wird.',
			'settings.radio.voiceMessages.wordsDescription' => 'Verwende deine eigene Stimme für Rufzeichen, Zahlen und mehr.',
			'settings.radio.voiceWords.title' => 'Wortaufnahmen',
			'settings.radio.voiceWords.callField' => 'Wörter für Operator',
			'settings.radio.voiceWords.intro' => 'Nimm jedes Wort und jede Zahl dreimal auf, zügig hintereinander gesprochen, so wie du es bei einem Rufzeichen sagst. Längere Phrasen werden nur einmal aufgenommen. Nimm weitere Aufnahmen auf, bis zu fünf, dann mischen die Nachrichten sie, sodass sie nie zweimal gleich klingen.',
			'settings.radio.voiceWords.recordAnother' => 'Weitere aufnehmen',
			'settings.radio.voiceWords.reading' => ({required Object n}) => 'Aufnahme ${n}',
			'settings.radio.voiceWords.takeOpening' => ({required Object n}) => 'Erster Take ${n}',
			'settings.radio.voiceWords.takeMiddle' => ({required Object n}) => 'Mittlerer Take ${n}',
			'settings.radio.voiceWords.takeClosing' => ({required Object n}) => 'Letzter Take ${n}',
			'settings.radio.voiceWords.deleteReading' => 'Aufnahme löschen',
			'settings.radio.voiceWords.deleteReadingTitle' => ({required Object word}) => 'Diese Aufnahme von „${word}“ löschen?',
			'settings.radio.voiceWords.recordAll' => 'Alle aufnehmen',
			'settings.radio.voiceWords.deleteAll' => 'Alle löschen',
			'settings.radio.voiceWords.deleteAllTitle' => ({required Object call}) => 'Alle Aufnahmen für ${call} löschen?',
			'settings.radio.voiceWords.recordAllIntro' => 'Lies jeden Satz so vor, wie du es auf dem Band tun würdest, und stoppe dann. Jedes gesprochene Wort wird einzeln wiedergegeben: Übernimm es und geh zum nächsten, oder nimm es noch einmal auf.',
			'settings.radio.voiceWords.recordAllSet' => ({required Object n, required Object missing, required Object total}) => 'Satz ${n}: noch ${missing} von ${total} aufzunehmen',
			'settings.radio.voiceWords.recordAllDone' => 'Jedes Wort hat von jedem Take alle fünf Aufnahmen.',
			'settings.radio.voiceWords.reRecord' => 'Neu aufnehmen (Rücktaste)',
			'settings.radio.voiceWords.acceptNext' => 'Weiter (Leertaste)',
			'settings.radio.voiceWords.recordSpace' => 'Aufnehmen (Leertaste)',
			'settings.radio.voiceWords.stopSpace' => 'Stopp (Leertaste)',
			'settings.radio.voiceWords.skip' => 'Überspringen',
			'settings.radio.voiceWords.splitWordCount' => 'Es konnten nicht alle Wörter darin gefunden werden. Lies es noch einmal vor, etwas deutlicher.',
			'settings.radio.voiceWords.recordingOne' => ({required Object word}) => 'Sag „${word} ${word} ${word}“ und drücke dann auf Stopp.',
			'settings.radio.voiceWords.recordingOnce' => ({required Object words}) => 'Sag „${words}“ und drücke dann auf Stopp.',
			'settings.radio.voiceWords.notRecorded' => 'Nicht aufgenommen',
			'settings.radio.voiceWords.addPhrase' => 'Phrase hinzufügen',
			'settings.radio.voiceWords.phraseField' => 'Phrase, so wie du sie in einer Nachricht schreibst',
			'settings.radio.voiceWords.deletePhrase' => 'Phrase löschen',
			'settings.radio.voiceWords.tryField' => 'Probeweise sagen',
			'settings.radio.voiceWords.pauseLetters' => 'Pause zwischen Buchstaben',
			'settings.radio.voiceWords.pauseWords' => 'Pause zwischen Wörtern',
			'settings.radio.voiceWords.pauseValue' => ({required Object ms}) => '${ms} ms',
			'settings.radio.voiceWords.speed' => 'Geschwindigkeit',
			'settings.radio.voiceWords.speedValue' => ({required Object speed}) => '${speed}×',
			'settings.radio.voiceWords.advancedSettings' => 'Erweiterte Einstellungen',
			'settings.radio.voiceWords.splitSilent' => 'Die Aufnahme ist stumm.',
			'settings.radio.voiceWords.splitNotThreeTakes' => 'Es konnten keine drei Takes gefunden werden. Sag das Wort dreimal direkt hintereinander und versuche es erneut.',
			'settings.radio.voiceWords.splitLineCount' => 'In der Aufnahme konnten nicht alle Wörter gefunden werden. Lies jedes dreimal, mit einer Atempause zwischen den Wörtern.',
			'settings.radio.voiceWords.splitLinesTooClose' => 'Die Wörter konnten nicht auseinandergehalten werden. Lass eine längere Atempause zwischen den Wörtern.',
			'settings.radio.avoidZeroBeat.title' => 'Zero-Beat bei Spots vermeiden',
			'settings.radio.avoidZeroBeat.descriptionOn' => 'Bei verbundenem Funkgerät wird ein paar Hz neben einen CW-Spot abgestimmt, damit nicht alle, die darauf antworten, auf demselben Ton rufen.',
			'settings.radio.avoidZeroBeat.descriptionOff' => 'Es wird genau auf die gespottete Frequenz abgestimmt.',
			'settings.radio.zeroBeatRange.title' => 'Zero-Beat: Ausweichbereich',
			'settings.radio.zeroBeatRange.description' => 'Wie weit neben der gespotteten Frequenz abgestimmt wird, nach beiden Seiten. Der Versatz liegt nie nahe null – das wäre wieder ein Zero-Beat.',
			'settings.help.title' => 'Hilfe & Ressourcen',
			'settings.help.description' => 'Community und Support',
			'settings.help.forums' => 'Ham2K Foren',
			'settings.help.forumsDescription' => 'Hilfe finden, Feedback geben, Ideen diskutieren…',
			'settings.help.chat' => 'Ham2K Chat',
			'settings.help.chatDescription' => 'Der Discord-Server für unsere Online-Community',
			'settings.help.youtube' => 'Ham2K YouTube',
			'settings.help.youtubeDescription' => 'Videos und Live-Streams',
			'settings.help.instagram' => 'Ham2K Instagram',
			'settings.help.instagramDescription' => 'Weil man nie genug Fotos haben kann…',
			'settings.help.bluesky' => 'Ham2K BlueSky',
			'settings.help.blueskyDescription' => 'Folge uns für Neuigkeiten und Updates',
			'settings.help.contact' => 'Kontaktiere uns',
			'settings.help.contactDescription' => 'help@ham2k.com – aber versuche erst die Foren oder den Chat!',
			'settings.exports.title' => 'Exporte & Importe',
			'settings.exports.fileOptions' => 'Datei-Exportoptionen',
			'settings.exports.services' => 'Dienste',
			'settings.exports.serviceAccount' => ({required Object account, required Object identity}) => '${account}: ${identity}',
			'settings.assistants.title' => 'Assistenten',
			'settings.assistants.on' => 'Die Assistenten schauen zu, solange ein Betrieb geöffnet ist',
			'settings.assistants.off' => 'Aus',
			'settings.assistants.connectedApps' => 'Verbundene Apps',
			'settings.assistants.connectedAppsHint' => 'Agenten-Apps auf diesem Computer, etwa Claude oder Gemini, können sich mit deiner Zustimmung über den Befehl halo-mcp mit Ham2K Power Logger verbinden.',
			'settings.assistants.setupCommand' => 'Der Befehl halo-mcp',
			'settings.assistants.setupClaudeCode' => 'Zu Claude Code hinzufügen',
			'settings.assistants.setupOtherApps' => 'Zu einer anderen Agenten-App hinzufügen',
			'settings.assistants.setupOtherAppsDescription' => 'Kopiert den mcpServers-Eintrag, den Claude Desktop, Cursor, Gemini CLI und andere lesen',
			'settings.assistants.setupCopied' => 'In die Zwischenablage kopiert',
			'settings.assistants.setupNoCommand' => 'Dieser Build von Ham2K Power Logger enthält den Befehl halo-mcp nicht.',
			'settings.assistants.setupMoveApp' => 'Ham2K Power Logger läuft von einem temporären Speicherort aus. Verschiebe die App in deinen Programme-Ordner und öffne sie von dort, um eine Agenten-App einzurichten.',
			'settings.assistants.connectedAppsPortInUse' => ({required Object port}) => 'Ein anderes Programm belegt Port ${port}, oder das System reserviert ihn, daher können sich Agenten-Apps nicht verbinden.',
			'settings.assistants.connectedAppsCannotListen' => ({required Object port}) => 'Ham2K Power Logger konnte nicht auf Port ${port} lauschen, daher können sich Agenten-Apps nicht verbinden. Die App versucht es weiter.',
			'settings.assistants.appWatch' => 'Nur zuschauen',
			'settings.assistants.appChange' => 'Zuschauen und Änderungen vornehmen',
			'settings.assistants.appRemove' => 'Entfernen',
			'settings.assistants.appConnected' => ({required Object access}) => '${access} · jetzt verbunden',
			'settings.assistants.appLauncher' => ({required Object name, required Object launcher}) => '${name}, gestartet von ${launcher}',
			'settings.agentLink.title' => ({required Object name}) => '${name} erlauben?',
			'settings.agentLink.body' => ({required Object name}) => '${name} möchte Ham2K Power Logger verwenden.',
			'settings.agentLink.bodyLauncher' => ({required Object name, required Object launcher}) => '${name}, gestartet von ${launcher}, möchte Ham2K Power Logger verwenden.',
			'settings.agentLink.watch' => 'Zuschauen',
			'settings.agentLink.watchDetail' => 'Deine Betriebe und deren QSOs, Spots, das Funkgerät und deine Stationsgeräte lesen, beobachten, was du beim Loggen tust, und Nachrichten anzeigen.',
			'settings.agentLink.change' => 'Änderungen vornehmen',
			'settings.agentLink.changeDetail' => 'Das QSO ausfüllen, Spots markieren, Funkgerät und Stationsgeräte steuern sowie Einstellungen und Layouts ändern.',
			'settings.agentLink.stoppedWaiting' => ({required Object name}) => '${name} wartet nicht mehr. Wenn du die App erlaubst, erhält sie Zugang, sobald sie sich das nächste Mal verbindet.',
			'settings.agentLink.warning' => 'Erlaube nur eine App, die du selbst gestartet hast. Der Name ist die eigene Angabe der App, und was sie darf, kannst du in den Einstellungen unter Verbundene Apps ändern oder entfernen.',
			'settings.agentLink.deny' => 'Nicht erlauben',
			'settings.agentLink.allow' => 'Erlauben',
			'settings.extensionSections.activities' => 'Aktivitäten',
			'settings.extensionSections.hunting' => 'Jagd',
			'settings.extensionSections.contests' => 'Wettbewerbe',
			'settings.extensionSections.lookups' => 'Abfragen',
			'settings.extensionSections.dashboard' => 'Dashboard',
			'settings.map.title' => 'Karten',
			'settings.map.style.title' => 'Kartenstil',
			'settings.map.showCallsigns.title' => 'Rufzeichen anzeigen',
			'settings.map.showCallsigns.description' => 'Jeder Kontakt ist ein Etikett mit seinem Rufzeichen, in der Farbe seines Bands',
			'settings.map.showGrayline.title' => 'Grayline anzeigen',
			'settings.map.showGrayline.description' => 'Schattiert die Nachtseite der Erde, mit der Dämmerung als Farbverlauf',
			'settings.map.movement.title' => 'Kartenbewegungen',
			'settings.map.movement.zoomLine' => 'Auf die Linie des aktuellen QSOs zoomen',
			'settings.map.movement.zoomLocation' => 'Auf den Standort des aktuellen QSOs zoomen',
			'settings.map.movement.centerLine' => 'Auf die Linie des aktuellen QSOs zentrieren',
			'settings.map.movement.centerLocation' => 'Auf den Standort des aktuellen QSOs zentrieren',
			'settings.map.movement.none' => 'Kartenansicht nicht ändern',
			'settings.map.framing.title' => 'Kartenausschnitt',
			'settings.map.framing.allQsos' => 'Ausschnitt an alle QSOs anpassen',
			'settings.map.framing.country' => 'Ausschnitt an unser Land anpassen',
			'settings.map.framing.continent' => 'Ausschnitt an unseren Kontinent anpassen',
			'settings.map.framing.world' => 'Die ganze Welt als Ausschnitt',
			'settings.map.framing.none' => 'Kartenansicht nicht ändern',
			'settings.map.styleOpts.automatic' => 'Automatisch',
			'settings.map.styleOpts.liberty' => 'Liberty',
			'settings.map.styleOpts.bright' => 'Bright',
			'settings.map.styleOpts.positron' => 'Positron',
			'settings.map.styleOpts.voyager' => 'Voyager',
			'settings.map.styleOpts.darkMatter' => 'Dark Matter',
			'settings.integrations.title' => 'Integrationen',
			'settings.linkSenders.title' => 'Links von anderen Apps',
			'settings.linkSenders.unknownSender' => 'Alle anderen Apps',
			'settings.linkSenders.allowed' => 'Erlaubt',
			'settings.linkSenders.denied' => 'Abgelehnt',
			'settings.linkSenders.remove' => 'Entfernen',
			'settings.privacy.title' => 'Datenschutz',
			'settings.privacy.shareAppData.title' => 'App-Nutzungsdaten teilen',
			'settings.privacy.shareAppData.descriptionOn' => 'Nutzungs-, Konfigurations-, Absturz- und Leistungsdaten werden geteilt, um uns bei der Verbesserung der App zu helfen',
			'settings.privacy.shareAppData.descriptionOff' => 'App-Nutzungsdaten bleiben privat.\nDas Ham2K-Team kann Abstürze oder andere Probleme nicht erkennen.',
			'settings.privacy.shareOpData.title' => 'Betriebsdaten teilen',
			'settings.privacy.shareOpData.descriptionOn' => 'Einige Betriebsdaten werden öffentlich und mit anderen Nutzern geteilt',
			'settings.privacy.shareOpData.descriptionOff' => 'Betriebsdaten bleiben privat',
			'settings.privacy.privacyPolicy' => 'Datenschutzerklärung',
			'settings.privacy.termsOfService' => 'Nutzungsbedingungen',
			'settings.operatorCall' => 'Operator-Rufzeichen',
			'settings.sync.title' => 'Cloud-Sync',
			'settings.sync.moreSettings' => 'Weitere Sync-Einstellungen',
			'settings.sync.enable' => 'Sync aktivieren',
			'settings.sync.deviceKey' => 'Geräteschlüssel',
			'settings.peers.title' => 'Andere Geräte',
			'settings.peers.enable' => 'Mit anderen Geräten verbinden',
			'settings.peers.enableDescription' => 'Teilen von Betrieben, Logging, CAT und GPS mit anderen Geräten über das lokale Netzwerk erlauben',
			'settings.peers.bleEnable' => 'Über Bluetooth verbinden',
			'settings.peers.bleDescription' => 'Bluetooth LE verwenden, um auch ohne lokales Netzwerk zu verbinden',
			'settings.peers.thisDevice' => 'Dieses Gerät',
			'settings.peers.deviceName' => 'Name',
			'settings.peers.deviceNameHint' => 'So sehen andere Geräte dieses Gerät',
			'settings.peers.pairedDevices' => 'Verknüpfte Geräte',
			'settings.peers.noPairedDevices' => 'Noch keine Geräte verknüpft. Schalte dies auf einem anderen Gerät in diesem Netzwerk ein, um sie zu verknüpfen.',
			'settings.peers.deviceListProblem' => ({required Object error}) => 'Deine verknüpften Geräte können nicht gelesen werden: ${error}',
			'settings.peers.nearby' => 'In der Nähe',
			'settings.peers.connected' => 'Verbunden',
			'settings.peers.viaBluetooth' => 'über Bluetooth',
			'settings.peers.connecting' => 'Verbinde…',
			'settings.peers.syncing' => 'Synchronisiere…',
			'settings.peers.waitingForThem' => 'Warte auf das andere Gerät',
			'settings.peers.notConnected' => 'Nicht verbunden',
			'settings.peers.wantsToPair' => 'möchte diesen Betrieb teilen',
			'settings.peers.allow' => 'Erlauben',
			'settings.peers.link' => 'Verknüpfen',
			'settings.peers.reject' => 'Ablehnen',
			'settings.peers.forget' => 'Vergessen',
			'settings.peers.forgetTitle' => ({required Object name}) => '${name} vergessen?',
			'settings.peers.forgetBody' => 'Es synchronisiert dann nicht mehr mit diesem Gerät. Du kannst es später wieder erlauben, und bereits geloggte Kontakte bleiben erhalten.',
			'settings.peers.pairTitle' => ({required Object name}) => 'Mit ${name} verknüpfen',
			'settings.peers.pairBody' => 'Dieses Gerät ist in deinem lokalen Netzwerk und möchte sich verbinden.',
			'settings.peers.pairBodyBle' => 'Dieses Gerät ist in der Nähe und möchte sich über Bluetooth LE verbinden.',
			'settings.peers.pairIdLabel' => 'Geräte-ID',
			'settings.peers.pairWarning' => 'Verknüpfe nur Geräte, die du kennst. Jedes Gerät in diesem Netzwerk kann eine Anfrage senden.',
			'settings.peers.pairWarningBle' => 'Verknüpfe nur Geräte, die du kennst. Jedes Gerät in der Nähe kann eine Anfrage senden.',
			'settings.peers.problem' => ({required Object error}) => 'Das lokale Netzwerk kann nicht erreicht werden: ${error}',
			'settings.peers.bleProblem' => ({required Object error}) => 'Bluetooth: ${error}',
			'settings.peers.statusConnected' => ({required Object device}) => 'Verbunden mit ${device}',
			'settings.peers.statusLost' => ({required Object device}) => 'Verbindung zu ${device} verloren',
			'settings.peers.statusLeft' => ({required Object device}) => '${device} hat sich getrennt',
			'settings.peers.contactsSkipped' => ({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '1 Kontakt von ${device} konnte hier nicht gespeichert werden. Er wurde übersprungen, damit der Rest des Logs synchronisiert werden konnte.', other: '${formatted} Kontakte von ${device} konnten hier nicht gespeichert werden. Sie wurden übersprungen, damit der Rest des Logs synchronisiert werden konnte.', ), 
			'settings.peers.statusPerma' => ({required Object connected, required Object linked}) => 'Andere Geräte: ${connected} von ${linked} verbunden',
			'settings.peers.screenEnable' => 'Bildschirme und Fenster teilen',
			'settings.peers.screenDescription' => 'Anderen Geräten erlauben, Bildschirme oder Fenster dieses Computers anzuzeigen',
			'settings.peers.screenSources' => 'Bildschirme und Fenster',
			'settings.peers.screenRefresh' => 'Liste aktualisieren',
			'settings.peers.screenUnsupportedPlatform' => 'Dieses Gerät kann seinen Bildschirm nicht teilen. macOS kann es; jedes Gerät kann einen Bildschirm anzeigen, den ein anderes teilt.',
			'settings.peers.screenUnsupportedVersion' => 'Zum Teilen eines Bildschirms ist macOS 12.3 oder neuer nötig. Dieses Gerät kann trotzdem einen Bildschirm anzeigen, den ein anderes teilt.',
			'settings.peers.screenNeedsPermission' => 'macOS braucht deine Berechtigung zur Bildschirmaufnahme, bevor diese App einen Bildschirm teilen kann.',
			'settings.peers.screenGrantPermission' => 'Berechtigung anfragen',
			'settings.peers.screenRelaunchAfterGranting' => 'Erlaube es in den Systemeinstellungen unter Datenschutz & Sicherheit → Bildschirmaufnahme, beende dann diese App und öffne sie erneut – macOS teilt einer App die Änderung erst beim nächsten Start mit.',
			'settings.peers.screenProblem' => ({required Object error}) => 'Bildschirmfreigabe: ${error}',
			'settings.peers.screenChooseTitle' => 'Wählen, was geteilt wird',
			'settings.peers.screenChooseButton' => 'Wählen, was geteilt wird…',
			'settings.peers.screenTabScreens' => 'Bildschirme',
			'settings.peers.screenTabApps' => 'Apps',
			'settings.peers.screenTabWindows' => 'Fenster',
			'settings.peers.screenTabEmpty' => 'Nichts dieser Art gefunden.',
			'settings.peers.screenSharedSummaryNone' => 'Noch nichts gewählt.',
			'settings.peers.screenThisDevice' => 'Dieses Gerät',
			'settings.peers.screenSharedTo' => ({required Object devices}) => 'Angezeigt auf ${devices}',
			'settings.peers.screenSharedToNobody' => 'Wird nicht angezeigt',
			'settings.peers.screenStopSharing' => ({required Object name}) => 'Teilen von ${name} beenden',
			'settings.developerMode' => 'Entwicklermodus',
			'settings.supporter.isSupporter' => ({required Object call}) => '${call} ist ein Unterstützer von Ham2K',
			'settings.supporter.couldBeSupporter' => ({required Object call}) => '${call} könnte ein Unterstützer von Ham2K sein',
			'settings.supporter.contribute' => 'Unterstützen',
			'settings.supporter.badge' => ({required Object year}) => 'Unterstützerabzeichen ${year}',
			'settings.syncPanel.subscription' => 'Abonnement',
			'settings.syncPanel.subscribe' => 'Abonnieren',
			'settings.syncPanel.subscribeDescription' => 'Der kostenlose Plan synchronisiert deine letzten 7 Tage zwischen zwei Geräten mit begrenzter Geschwindigkeit. Ein Abonnement synchronisiert alle deine Betriebe zwischen all deinen Geräten mit voller Geschwindigkeit.',
			'settings.syncPanel.subscribed' => 'Abonniert',
			'settings.syncPanel.subscribedDescription' => 'Danke für dein Abonnement! Alles wird mit voller Geschwindigkeit zwischen all deinen Geräten synchronisiert. Tippe, um zu verwalten.',
			'settings.syncPanel.purchasePending' => 'Schließe den Kauf in deinem Browser ab. Er erscheint hier, sobald er abgeschlossen ist.',
			'settings.syncPanel.subscriptionRefused' => ({required Object error}) => 'Der Sync-Server hat das Abonnement nicht angenommen: ${error}',
			'settings.syncPanel.purchaseUnavailable' => 'Käufe werden deinem Sync-Konto zugeordnet, und es konnte nicht erreicht werden. Versuche es erneut, sobald du online bist.',
			'settings.syncPanel.manageUnavailable' => 'Die Verwaltungsseite deines Abonnements kann gerade nicht geöffnet werden. Ein auf einem Telefon gekauftes Abonnement wird im App-Store dieses Telefons verwaltet.',
			'settings.syncPanel.configuration' => 'Sync-Konfiguration',
			'settings.syncPanel.enableTitle' => 'Mit Ham2K Log Filer synchronisieren',
			'settings.syncPanel.enabledDescription' => 'Dein Log wird gesichert und zwischen Geräten synchronisiert',
			'settings.syncPanel.disabledDescription' => 'Aus – bleibt nur auf diesem Gerät',
			'settings.syncPanel.syncing' => 'Synchronisiere',
			'settings.syncPanel.account' => 'Konto',
			'settings.syncPanel.refresh' => 'Aktualisieren',
			'settings.syncPanel.switchAccounts' => 'Konto wechseln',
			'settings.syncPanel.switchAccountsDescription' => 'Dieses Gerät per QR-Code oder E-Mail mit einem anderen Konto verknüpfen',
			'settings.syncPanel.connectionRequests' => 'Verbindungsanfragen',
			'settings.syncPanel.connectionRequestsDescription' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Ein Gerät wartet darauf, diesem Konto beizutreten', other: '${n} Geräte warten darauf, diesem Konto beizutreten', ), 
			'settings.syncPanel.accountEmailTitle' => 'Konto-E-Mail',
			'settings.syncPanel.accountEmailSent' => ({required Object email}) => 'Bestätigung an ${email} gesendet. Öffne den Link dort, um die Änderung abzuschließen.',
			'settings.syncPanel.resendConfirmation' => 'Bestätigungs-E-Mail erneut senden',
			'settings.syncPanel.resendConfirmationDescription' => ({required Object email}) => 'Warte auf ${email}',
			'settings.syncPanel.accountEmailResent' => ({required Object email}) => 'Erneut an ${email} gesendet.',
			'settings.syncPanel.deviceLinked' => 'Das andere Gerät ist jetzt mit diesem Konto verknüpft.',
			'settings.syncPanel.checking' => 'Prüfe…',
			'settings.syncPanel.notLinked' => 'Noch nicht verknüpft',
			'settings.syncPanel.linkedAccount' => ({required Object account, required Object id}) => '${account} (#${id})',
			'settings.syncPanel.replaceDialogTitle' => 'Lokale Daten ersetzen?',
			'settings.syncPanel.countOperations' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} Betrieb', other: '${n} Betriebe', ), 
			'settings.syncPanel.countQsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} QSO', other: '${n} QSOs', ), 
			'settings.syncPanel.counts' => 'Synchronisierte Daten',
			'settings.syncPanel.countsLocal' => ({required Object qsos, required Object operations}) => 'Dieses Gerät: ${qsos} · ${operations}',
			'settings.syncPanel.countsPending' => ({required Object items}) => 'Noch hochzuladen: ${items}',
			'settings.syncPanel.countsServer' => ({required Object qsos, required Object operations}) => 'Server: ${qsos} · ${operations}',
			'settings.syncPanel.countsLocalChecking' => 'Dieses Gerät: wird geprüft…',
			'settings.syncPanel.countsServerChecking' => 'Server: wird geprüft…',
			'settings.syncPanel.countsServerUnavailable' => 'Server: nicht verfügbar',
			'settings.syncPanel.replaceDialogBody' => ({required Object operations, required Object qsos}) => 'Dies sichert und löscht ${operations} und ${qsos} von diesem Gerät und lädt stattdessen die Daten des Kontos herunter. Die Sicherung bleibt in der Datenbank dieses Geräts.',
			'settings.syncPanel.replace' => 'Ersetzen',
			'settings.syncPanel.pendingBannerTitle' => 'Neues Konto bei Ham2K Log Filer erkannt',
			'settings.syncPanel.pendingBannerBody' => 'Behalte die vorhandenen Betriebe und QSOs dieses Geräts und führe sie mit dem Konto zusammen, oder ersetze sie durch die Daten des Kontos (in beiden Fällen bleibt eine Sicherung auf diesem Gerät).',
			'settings.syncPanel.combine' => 'Kombinieren',
			'settings.syncPanel.authIssueTitle' => 'Sync kann sich nicht verbinden',
			'settings.syncPanel.authIssueText' => 'Ham2K Log Filer lehnt dieses Gerät immer wieder ab. Prüfe dein Rufzeichen in den Sync-Einstellungen.',
			'settings.syncPanel.stuckTitle' => ({required Object time}) => 'Log seit ${time} nicht gesichert',
			'settings.syncPanel.stuckText' => 'Der Sync schlägt immer wieder fehl. Was du loggst, bleibt auf diesem Gerät, bis er wieder durchkommt.',
			'settings.syncPanel.openSettings' => 'Sync-Einstellungen öffnen',
			'settings.accounts.title' => 'Konten, Dienste & Datenquellen',
			'settings.accounts.none' => 'Keine aktiven Erweiterungen mit Konten',
			'settings.accounts.notConfigured' => 'Nicht konfiguriert',
			'settings.accounts.connected' => 'Verbunden',
			'settings.accounts.cancelLogin' => 'Anmeldung abbrechen',
			'settings.accounts.openInBrowser' => 'Im Browser öffnen',
			'settings.accounts.loggedInAs' => ({required Object identity}) => 'Angemeldet als ${identity}',
			'settings.accounts.pressSaveToKeep' => 'Drücke „Speichern“, damit dieses Konto verbunden bleibt.',
			'settings.accounts.connectedTo' => ({required Object label}) => 'Verbunden mit ${label}',
			'settings.accounts.connect' => 'Verbinden',
			'settings.accounts.signsInAt' => ({required Object host, required Object extension}) => 'Meldet sich bei ${host} an, für ${extension}',
			'settings.accounts.oauthClientRegisteredTo' => ({required Object owner, required Object extension}) => 'Diese Anmeldung ist auf ${owner} registriert, daher kann ${extension} sie nicht verwenden',
			'settings.accounts.oauthAnsweredByAnother' => ({required Object extension}) => 'Ein anderer Dienst hat auf die Anmeldung von ${extension} geantwortet, daher wurde sie abgebrochen',
			'settings.accounts.disconnect' => 'Trennen',
			'settings.accounts.connectedAs' => 'Verbunden als',
			'settings.accounts.test' => 'Testen',
			'settings.accounts.chooseFile' => 'Datei wählen…',
			'settings.accounts.removeFile' => 'Entfernen',
			'settings.accounts.noFileChosen' => 'Keine Datei gewählt',
			'settings.accounts.fileChosen' => 'Datei gewählt',
			'settings.accounts.fileTooLarge' => ({required Object name, required Object size}) => '${name} ist zu groß: Dieses Konto nimmt eine Datei mit bis zu ${size} KB an',
			'settings.accounts.fileTooLargeBytes' => ({required Object name, required Object size}) => '${name} ist zu groß: Dieses Konto nimmt eine Datei mit bis zu ${size} Bytes an',
			'settings.accounts.fileUnreadable' => ({required Object error}) => 'Diese Datei konnte nicht gelesen werden: ${error}',
			'settings.accounts.fileEmpty' => ({required Object name}) => '${name} ist leer',
			'settings.accounts.certificatePassword' => 'Passwort für diese Zertifikatsdatei',
			'settings.accounts.certificateWrongPassword' => ({required Object name}) => 'Das Passwort öffnet ${name} nicht',
			'settings.accounts.certificateNoKey' => ({required Object name}) => '${name} enthält keinen privaten Schlüssel und kann daher nicht signieren. Speichere das Zertifikat erneut, zusammen mit seinem Schlüssel',
			'settings.accounts.certificateNotPkcs12' => ({required Object name}) => '${name} ist keine Zertifikatsdatei (.p12)',
			'settings.accounts.certificateUnsupported' => ({required Object name}) => '${name} enthält ein Zertifikat, mit dem diese App nicht signieren kann',
			'settings.accounts.certificateNotOnDevice' => ({required Object name}) => 'Dieses Gerät hat keinen Schlüssel für ${name}. Wähle die Datei erneut, um von hier aus zu signieren',
			'settings.accounts.saveFailed' => ({required Object error}) => 'Speichern fehlgeschlagen: ${error}',
			'settings.accounts.loginFailed' => ({required Object error}) => 'Anmeldung fehlgeschlagen: ${error}',
			'settings.accounts.lookupFailed' => 'Konten sind gerade nicht verfügbar – versuche es gleich noch einmal',
			'settings.accounts.browserLoginTitle' => 'Schließe die Anmeldung in deinem Webbrowser ab',
			'settings.accounts.relayLoginWaiting' => 'Warte, bis du die Anmeldung abgeschlossen hast – danach geht es automatisch weiter.',
			'settings.accounts.loginNoResponse' => 'Dieses Gerät hat noch keine Rückmeldung von der Anmeldung erhalten. Wenn du im Browser schon fertig bist, brich ab und versuche noch einmal, das Konto zu verbinden.',
			'settings.accounts.relayLoginNotOpened' => 'Ham2K Power Logger konnte deinen Browser nicht automatisch öffnen. Öffne die Anmeldeseite mit der Schaltfläche unten selbst.',
			'settings.accounts.relayLoginUnavailable' => 'Der für diese Anmeldung nötige Sync-Server konnte nicht erreicht werden. Prüfe deine Verbindung und versuche es erneut.',
			'settings.accounts.loginIncompleteResponse' => 'Dieser Anmeldeversuch wurde nicht korrekt abgeschlossen. Bitte versuche noch einmal, das Konto zu verbinden.',
			'settings.accounts.tokenExchangeFailed' => ({required Object status}) => 'der Anmeldedienst hat den Code nicht eingelöst (HTTP ${status})',
			'settings.accounts.tokenExchangeFailedCode' => ({required Object status, required Object code}) => 'der Anmeldedienst hat den Code nicht eingelöst (HTTP ${status}: ${code})',
			'settings.accounts.tokenReplyUnreadable' => 'der Anmeldedienst hat ohne die Tokens geantwortet',
			'settings.accounts.noKeyringTitle' => 'Kontoanmeldungen können nicht gespeichert werden',
			_ => null,
		} ?? switch (path) {
			'settings.accounts.noKeyringText' => 'Ham2K Power Logger erreicht keinen Schlüsselbunddienst auf diesem Computer, daher können Kontoanmeldungen weder gespeichert noch gelesen werden – das Verbinden eines Kontos schlägt fehl, bis das behoben ist. Installiere und starte **gnome-keyring**, **KWallet** oder **KeePassXC** oder entsperre deinen vorhandenen Schlüsselbund und starte dann neu. Logging, Exporte und Datendateien sind nicht betroffen; der Log-Sync bleibt so lange aus.',
			'settings.accounts.noKeyringInline' => 'Anmeldungen können nicht gespeichert werden: Der Schlüsselbund dieses Computers ist nicht erreichbar. Installiere und starte gnome-keyring, KWallet oder KeePassXC oder entsperre deinen vorhandenen.',
			'settings.accounts.noSecureStorageInline' => 'Anmeldungen können nicht gespeichert werden: Der sichere Speicher dieses Computers ist nicht erreichbar.',
			'settings.station.title' => 'Stationskonfiguration & CAT-Steuerung',
			'settings.station.none' => 'Keine Stationsgeräte konfiguriert',
			'settings.station.add' => 'Hinzufügen',
			'settings.station.addTitle' => 'Gerät hinzufügen',
			'settings.station.searchHint' => 'Stationsgeräte suchen',
			'settings.station.noMatches' => 'Kein passendes Gerät',
			'settings.station.detectedEquipment' => 'Erkannte Stationsgeräte',
			'settings.station.discoveryUnavailable' => ({required Object error}) => 'Es kann nicht nach Funkgeräten gelauscht werden: ${error}',
			'settings.station.edit' => 'Gerät bearbeiten',
			'settings.station.name' => 'Name',
			'settings.station.nameDescription' => 'Wie du es nennst – „Linkes Funkgerät“. Optional.',
			'settings.station.transport' => 'Verbindung',
			'settings.station.transportOther' => 'Andere…',
			'settings.station.speExpertNotes' => '- **Schließe zuerst das Term-Programm von SPE.** Der Port der Endstufe nimmt immer nur ein Programm an, und ihre USB- und RS-232-Ports können nicht gleichzeitig verwendet werden.\n- **„Einschalten“ hält die Endstufe eingeschaltet.** Es legt die DTR-Leitung des Ports auf High und hält sie dort, wie es das SPE-eigene Programm tut, und diese Endstufe merkt sich das, sodass jedes Verbinden die Leitung wieder auf High legt. Solange sie auf High liegt, lässt sich die Endstufe nicht mit ihrem eigenen Netzschalter ausschalten. „Ausschalten“ legt die Leitung auf Low und schaltet die Endstufe aus. Auch das Beenden der App oder das Abziehen des Kabels kann sie ausschalten.\n- **Die Endstufe wählt ihr Band selbst** anhand der CAT- oder Banddaten des Funkgeräts, wie sie es auch ohne die App tut. „Band runter“ und „Band hoch“ schalten es nur von Hand weiter.',
			'settings.station.serialTcpNotes' => 'Eine serielle Netzwerkbrücke (ser2net, ein serieller Geräteserver, socat) reicht den seriellen Port des Geräts an einen TCP-Socket weiter, und die App spricht über die Brücke mit ihm wie über ein Kabel. Gib Adresse und Port der Brücke ein, nicht die des Geräts.\n\n- **Nur Raw-Modus.** Eine Brücke im Telnet- oder RFC-2217-Modus fügt dem Datenstrom eigene Bytes hinzu, die das Gerät als Datenmüll liest. Stelle in ser2net den Accepter der Verbindung auf reines `tcp`, ohne `telnet`.\n- **Die Brücke legt die Geschwindigkeit fest**, und sie muss wie bei einem Kabel zur Rate des Geräts passen. Stelle „Geschwindigkeit“ unter „Erweiterte Einstellungen“ auf denselben Wert, damit die App ihr Tempo an diese Leitung anpasst. Eine Leitung, die für das Gerät gehalten werden muss, etwa RTS bei einem Kenwood oder DTR bei einer SPE-Endstufe, muss ebenfalls die Brücke halten: Die App kann sie nicht schalten.\n- **Immer nur ein Client.** Die meisten Brücken nehmen eine Verbindung pro Port an und legen bei jeder weiteren sofort auf. Die Verbindung schlägt dann mit der Begründung der Brücke fehl oder meldet, wenn die Brücke keine nennt, dass vielleicht etwas anderes den Port belegt, etwa ein Logger, WSJT-X oder rigctld an der Station.\n- **Die App wartet nach dem Verbinden eine halbe Sekunde**, bevor sie etwas sendet, während die Brücke den seriellen Port öffnet: Eine Brücke verwirft, was vorher ankommt.',
			'settings.station.serialTcpBaudRateDescription' => 'Die Geschwindigkeit, mit der die Brücke den seriellen Port des Funkgeräts betreibt: die CAT-Rate des Funkgeräts. Festgelegt wird sie durch die Einstellung der Brücke selbst; diese Angabe sagt der App, wie schnell diese Leitung ist.',
			'settings.station.moreBand' => 'Mehr',
			'settings.station.host' => 'Adresse',
			'settings.station.hostDescription' => 'Hostname oder IP-Adresse des Funkgeräts in deinem Netzwerk.',
			'settings.station.port' => 'Port',
			'settings.station.hostRequired' => 'Eine Adresse ist erforderlich',
			'settings.station.portInvalid' => 'Der Port muss zwischen 1 und 65535 liegen',
			'settings.station.listenPort' => 'Auf Port lauschen',
			'settings.station.listenPortDescription' => 'Der Port, an den die App sendet, die das GPS teilt.',
			'settings.station.listeningOn' => ({required Object port}) => 'Lauscht auf Port ${port}',
			'settings.station.connect' => 'Verbinden',
			'settings.station.disconnect' => 'Trennen',
			'settings.station.stopConnecting' => 'Verbinden abbrechen',
			'settings.station.remove' => 'Entfernen',
			'settings.station.removeTitle' => ({required Object name}) => '${name} entfernen?',
			'settings.station.removeMessage' => 'Es wird nur aus der App entfernt. Die Einstellungen des Geräts bleiben unverändert.',
			'settings.station.unknownType' => ({required Object typeKey}) => 'Unbekannter Gerätetyp „${typeKey}“',
			'settings.station.report' => 'Melden',
			'settings.station.reportTitle' => 'Dieses Funkgerät melden',
			'settings.station.reportIntro' => 'Sag uns, welches Funkgerät das wirklich ist und wie es lief. Dein Bericht wird zu einer Karte, die das Ham2K-Team liest, und was du darüber schreibst, wie du es zum Laufen gebracht hast, hilft vielleicht dem nächsten Operator mit demselben Funkgerät.',
			'settings.station.reportManufacturer' => 'Hersteller',
			'settings.station.reportManufacturerDescription' => 'Wer es herstellt – Icom, Yaesu, Kenwood, Elecraft…',
			'settings.station.reportManufacturerRequired' => 'Ein Hersteller ist erforderlich',
			'settings.station.reportModel' => 'Modell',
			'settings.station.reportModelDescription' => 'Das Modell, wie das Funkgerät selbst es nennt – „IC-7300“, „FT-991A“.',
			'settings.station.reportModelRequired' => 'Ein Modell ist erforderlich',
			'settings.station.reportOutcome' => 'Wie lief es?',
			'settings.station.reportOutcomeWorks' => 'Hat gut funktioniert',
			'settings.station.reportOutcomeIssues' => 'Hat funktioniert, mit Problemen',
			'settings.station.reportOutcomeFails' => 'Hat gar nicht funktioniert',
			'settings.station.reportOutcomeRequired' => 'Bitte sag uns, wie es lief',
			'settings.station.reportComments' => 'Kommentare',
			'settings.station.reportCommentsPlaceholder' => 'Was funktioniert hat, was nicht, alles, was dich überrascht hat.',
			'settings.station.reportHints' => 'Tipps zur Fehlerbehebung',
			'settings.station.reportHintsPlaceholder' => 'Möchtest du anderen Nutzern Tipps zur Fehlerbehebung geben?',
			'settings.station.reportSend' => 'Bericht senden',
			'settings.station.reportSending' => 'Sende deinen Bericht…',
			'settings.station.reportSent' => ({required Object ref}) => 'Danke – dein Bericht wurde als ${ref} erfasst.',
			'settings.station.reportSentNoRef' => 'Danke – dein Bericht wurde gesendet.',
			'settings.station.reportFailed' => ({required Object error}) => 'Der Bericht wurde nicht gesendet: ${error}',
			'settings.station.troubleshootingNotes' => 'Hinweise zur Fehlerbehebung',
			'settings.station.mainVfo' => 'Haupt-VFO',
			'settings.station.serialPort' => 'Serieller Port',
			'settings.station.serialPortDescription' => 'Der Port, an dem die CAT-Schnittstelle des Funkgeräts erscheint.',
			'settings.station.serialPortRequired' => 'Wähle einen seriellen Port',
			'settings.station.serialPortOrdinal' => ({required Object n, required Object total}) => 'Port ${n} von ${total}',
			'settings.station.serialPortSuggested' => 'vorgeschlagen',
			'settings.station.serialPortJustNow' => 'Kürzlich verbunden',
			'settings.station.serialPortNoDriver' => 'kein Treiber',
			'settings.station.serialDeviceRequest' => 'USB-Gerät hinzufügen…',
			'settings.station.bleDevice' => 'Bluetooth-LE-Gerät',
			'settings.station.bleDeviceDescription' => 'Die serielle Brücke, über die dein Funkgerät verbunden ist, z.B. ein LiNK500MP im Modus 4 oder ein BLE-Seriell-Adapter.',
			'settings.station.bleScan' => 'Nach Bluetooth-LE-Geräten suchen…',
			'settings.station.bleScanNoneFound' => 'Keine Bluetooth-LE-Geräte gefunden. Prüfe, ob die Brücke eingeschaltet, in der Nähe und in ihrem Bluetooth-LE-Modus ist (Modus 4 beim LiNK500MP).',
			'settings.station.bleScanFailed' => ({required Object reason}) => 'Die Bluetooth-LE-Suche konnte nicht ausgeführt werden: ${reason}',
			'settings.station.bleOff' => 'Bluetooth ist ausgeschaltet.',
			'settings.station.bleDenied' => 'Die Bluetooth-Berechtigung wurde nicht erteilt. Erlaube sie in den Systemeinstellungen und versuche es dann erneut.',
			'settings.station.bleUnsupported' => 'Dieses Gerät hat kein Bluetooth LE.',
			'settings.station.bleStarting' => 'Bluetooth startet noch. Versuche es gleich noch einmal.',
			'settings.station.bleConnectFailed' => 'Das Bluetooth-LE-Gerät ist nicht erreichbar. Prüfe, ob es eingeschaltet, in der Nähe und nicht mit einer anderen App verbunden ist.',
			'settings.station.bleNoSerialService' => ({required Object services}) => 'Dieses Bluetooth-LE-Gerät hat keinen seriellen Dienst, den die App erkennt. Bitte melde es zusammen mit seinen Diensten: ${services}',
			'settings.station.baudRate' => 'Geschwindigkeit (Baud)',
			'settings.station.baudRateDescription' => 'Muss mit dem CAT-Menü des Funkgeräts übereinstimmen. Bei einer Abweichung sendet das Funkgerät Datenmüll zurück und keinen Fehler.',
			'settings.station.serialRtsHigh' => 'RTS hoch halten',
			'settings.station.serialRtsHighDescription' => 'Nur für ein Funkgerät, das vor dem Antworten auf RTS wartet, z.B. ein Yaesu mit eingeschaltetem CAT RTS. Bei einem Digirig, SignaLink und den meisten selbstgebauten Kabeln ist RTS die PTT, und RTS dauerhaft auf High bedeutet Senden.',
			'settings.station.serialDtrHigh' => 'DTR hoch halten',
			'settings.station.serialDtrHighDescription' => 'Nur für eine CAT-Schnittstelle, die ihren Strom aus DTR bezieht, z.B. manche RS-232-Kabel für den FT-817. Bei vielen Kabeln tastet DTR CW oder PTT, und DTR dauerhaft auf High bedeutet Senden.',
			'settings.station.serialUsbDriver' => 'USB-Chip-Treiber',
			'settings.station.serialUsbDriverDescription' => '„Automatisch“ erkennt die meisten Adapter. Wähle den Chip nur bei einem Adapter, für den die Portliste „kein Treiber“ meldet – seine Verpackung oder eine USB-Geräteliste nennt ihn.',
			'settings.station.serialUsbDriverAuto' => 'Automatisch',
			'settings.station.civAddress' => 'CI-V-Adresse des Funkgeräts',
			'settings.station.civAddressDescription' => 'Hexadezimal, wie im CI-V-Menü des Funkgeräts angezeigt. Der IC-705 wird mit A4 ausgeliefert.',
			'settings.station.civAddressInvalid' => 'Eine CI-V-Adresse besteht aus zwei Hex-Ziffern, 01 bis FF',
			'settings.station.flexSliceLabel' => ({required Object letter}) => 'Slice ${letter}',
			'settings.station.flexSliceOnThisApp' => ({required Object letter}) => 'Slice ${letter} in dieser App',
			'settings.station.flexSliceOnApp' => ({required Object letter, required Object app}) => 'Slice ${letter} in ${app}',
			'settings.station.flexSliceOnAppAt' => ({required Object letter, required Object app, required Object station}) => 'Slice ${letter} in ${app} an ${station}',
			'settings.station.flexSliceAt' => ({required Object letter, required Object station}) => 'Slice ${letter} an ${station}',
			'settings.station.flexNewSlice' => 'Neuer Slice',
			'settings.station.flexNewSliceRefused' => 'Das Funkgerät hat keinen neuen Slice geöffnet',
			'settings.station.flexCloseSliceRefused' => 'Das Funkgerät hat den Slice nicht geschlossen',
			'settings.station.flexStationRefused' => 'Das Funkgerät hat diese App als Station abgelehnt',
			'settings.station.flexSliceOtherStation' => ({required Object station}) => 'Nicht getastet: Versuche noch, ${station} zu erreichen, die den Slice steuert',
			'settings.station.audioProblemOutput' => ({required Object name}) => 'Hören hier nicht möglich: Der Ausgang ${name} ist nicht verbunden',
			'settings.station.audioProblemOutputOpen' => 'Hören hier nicht möglich: Der Audioausgang ließ sich nicht öffnen',
			'settings.station.audioProblemRoute' => 'Hören hier nicht möglich: Diese App konnte ihr Audio nicht weiterleiten',
			'settings.station.audioProblemReceiveCard' => ({required Object name}) => 'Hören hier nicht möglich: Die Soundkarte ${name} ist nicht verbunden',
			'settings.station.audioProblemReceiveCardOpen' => 'Hören hier nicht möglich: Die zugehörige Soundkarte ließ sich nicht öffnen',
			'settings.station.audioProblemDaxChannels' => 'Hören hier nicht möglich: Alle DAX-Kanäle des Funkgeräts sind belegt',
			'settings.station.audioProblemStream' => 'Hören hier nicht möglich: Das Funkgerät hat seinen Audio-Stream abgelehnt',
			'settings.station.audioProblemStreamUnanswered' => 'Hören hier nicht möglich: Das Funkgerät hat auf die Anfrage nach seinem Audio nicht geantwortet',
			'settings.station.audioProblemMicrophone' => ({required Object name}) => 'Sprechen hier nicht möglich: Das Mikrofon ${name} ist nicht verbunden',
			'settings.station.audioProblemMicrophoneOpen' => 'Sprechen hier nicht möglich: Das Mikrofon ließ sich nicht öffnen',
			'settings.station.audioProblemTalkStream' => 'Sprechen hier nicht möglich: Das Funkgerät hat den Mikrofon-Stream abgelehnt',
			'settings.station.audioProblemTalkCard' => ({required Object name}) => 'Sprechen hier nicht möglich: Die Soundkarte ${name} ist nicht verbunden',
			'settings.station.audioProblemTalkCardOpen' => 'Sprechen hier nicht möglich: Die zugehörige Soundkarte ließ sich nicht öffnen',
			'settings.station.audioProblemTalkCardRefused' => 'Senden nicht möglich: Das Funkgerät hat das Audio des Computers nicht angenommen',
			'settings.station.audioProblemTalkNotReady' => 'Sprechen hier noch nicht möglich: Das Funkgerät hat den Mikrofon-Stream noch nicht angenommen',
			'settings.station.audioProblemIpv4' => 'Audio kann nicht über diesen Computer laufen: Verbinde dich über eine IPv4-Adresse mit dem Funkgerät',
			'settings.station.audioProblemEngine' => 'Audio kann nicht über diesen Computer laufen: Die Audio-Engine dieser App ließ sich nicht starten',
			'settings.station.flexStationNameComputer' => 'SmartSDR-Name für diesen Computer',
			'settings.station.flexStationNameDevice' => 'SmartSDR-Name für dieses Gerät',
			'settings.station.flexStationNameDescription' => 'Der Name, unter dem SmartSDR und die anderen Stationen des Funkgeräts die Slices dieser App aufführen. Bleibt das Feld leer, ist es der Name dieses Systems.',
			'settings.station.flexCloseSlice' => 'Slice schließen',
			'settings.station.flexSliceInvalid' => 'Wähle einen der Slices des Funkgeräts, A bis H',
			'settings.station.flexSliceMissing' => ({required Object letter}) => 'Slice ${letter} wird auf diesem Funkgerät nicht verwendet – wähle einen anderen Slice oder erstelle ihn in SmartSDR',
			'settings.station.listenToAudio' => 'Audio hören',
			'settings.station.fullDuplex' => 'Full Duplex',
			'settings.station.fullDuplexOn' => 'Die anderen Slices des Funkgeräts empfangen weiter, während es sendet',
			'settings.station.fullDuplexOff' => 'Die anderen Slices des Funkgeräts sind stummgeschaltet, während es sendet',
			'settings.station.fullDuplexRefused' => 'Das Funkgerät hat Full Duplex nicht umgeschaltet',
			'settings.station.audioMixing' => 'Audiomischung',
			'settings.station.audioVolume' => 'Lautstärke',
			'settings.station.audioOutput' => 'Ausgang',
			'settings.station.audioOutputDefault' => 'Standardausgang des Systems',
			'settings.station.audioDevicesUnlisted' => ({required Object name}) => '${name} (Geräte konnten nicht aufgelistet werden)',
			'settings.station.audioOnThisComputer' => 'Auf diesem Computer',
			'settings.station.audioOnThisDevice' => 'Auf diesem Gerät',
			'settings.station.audioOnTheRadio' => 'Am Funkgerät',
			'settings.station.audioThroughCard' => ({required Object name}) => 'Über ${name}',
			'settings.station.audioMixRadioInSet' => ({required Object set, required Object name}) => '${set}: ${name}',
			'settings.station.audioMixRadioChannel' => ({required Object name, required Object channel}) => '${name} ${channel}',
			'settings.station.audioBalanceLeftShort' => 'L',
			'settings.station.audioBalanceRightShort' => 'R',
			'settings.station.audioBalanceOf' => ({required Object name}) => 'Balance von ${name}',
			'settings.station.audioBalanceCentered' => 'Mittig',
			'settings.station.audioBalanceLeft' => ({required Object percent}) => '${percent}% links',
			'settings.station.audioBalanceRight' => ({required Object percent}) => '${percent}% rechts',
			'settings.station.audioMute' => ({required Object name}) => '${name} stummschalten',
			'settings.station.audioUnmute' => ({required Object name}) => 'Stummschaltung von ${name} aufheben',
			'settings.station.audioMixAllMuted' => 'Stummgeschaltet',
			'settings.station.audioMixMuted' => ({required Object names}) => 'Stummgeschaltet: ${names}',
			'settings.station.receiveAudioOutputMissing' => ({required Object name}) => '${name} (nicht verbunden)',
			'settings.station.receiveAudioDelay' => 'Max. Pufferung des Empfangsaudios',
			'settings.station.receiveAudioDelayDescription' => 'Wie weit das Audio hinter dem Funkgerät zurückliegen darf, um ein ausgelastetes Netzwerk zu überbrücken. Kürzer ist unmittelbarer, hat aber häufiger Aussetzer, besonders über WLAN.',
			'settings.station.receiveAudioDelay40' => 'Kurz, bis 40 ms (kabelgebundenes Netzwerk)',
			'settings.station.receiveAudioDelay100' => 'Mittel, bis 100 ms',
			'settings.station.receiveAudioDelay250' => 'Lang, bis 250 ms (WLAN)',
			'settings.station.receiveAudioDelay500' => 'Am längsten, bis 500 ms',
			'settings.station.microphone' => 'Mikrofon',
			'settings.station.microphoneDefault' => 'Standardeingang des Systems',
			'settings.station.channelNotInUse' => 'nicht belegt',
			'settings.station.channelHeldByUnknown' => 'von einem anderen Programm belegt',
			'settings.station.flexNoSlices' => 'Dieses Funkgerät hat keine Slices gemeldet – prüfe, ob SmartSDR läuft und ob dieser Client abonnieren darf',
			'settings.station.spectrumUnsupported' => 'Dieses Funkgerät sendet kein Spektrum über CAT',
			'settings.station.spectrumRequiresBaud' => 'Erfordert CAT mit 115200 bps',
			'settings.station.spectrumNoRadio' => 'Kein Funkgerät verbunden',
			'settings.station.spectrumWaiting' => 'Warte auf das Spektrum des Funkgeräts…',
			'settings.station.spectrumUnavailable' => 'Spektrumanzeige nicht verfügbar',
			'settings.station.spectrumScopeUnavailable' => 'Dieser SDR ist nicht verfügbar',
			'settings.station.spectrumScopeFollows' => ({required Object radio}) => 'Dieser SDR folgt ${radio}',
			'settings.station.spectrumFlexNoSlice' => 'Der Flex hat keinen freien Slice, um das Band dieses Funkgeräts anzuzeigen',
			'settings.station.spectrumFlexNotConnected' => 'Der Flex ist nicht verbunden',
			'settings.station.spectrumFlexRefused' => 'Der Flex hat keinen Slice geöffnet, um das Band dieses Funkgeräts anzuzeigen',
			'settings.station.spectrumFlexSliceDisconnected' => 'Einer der Slices auf dem Flex ist getrennt',
			'settings.station.spectrumFlexOwnSlice' => 'Dieses Funkgerät ist einer der Slices des Flex selbst und hat ein eigenes Scope',
			'settings.station.spectrumNoDaxChannel' => 'Alle DAX-IQ-Kanäle dieses Funkgeräts sind belegt',
			'settings.station.spectrumNoPanadapter' => 'Dieser Slice hat keinen Panadapter auf dem Funkgerät',
			'settings.station.spectrumStreamRefused' => ({required Object code}) => 'Das Funkgerät hat einen DAX-IQ-Stream abgelehnt (Fehler ${code})',
			'settings.station.spectrumNoUdp' => 'Die Spektrumdaten des Funkgeräts können dieses Gerät nicht erreichen',
			'settings.station.spectrumTciNoIq' => 'Vom TCI-Server kommt kein IQ. Thetis sendet es ab Version 2.10.3.13.',
			'settings.station.spectrumK4Unavailable' => 'Das LAN-Spektrum des K4 kann nicht empfangen werden. Neuer Versuch…',
			'settings.station.spectrumK4RemoteUnavailable' => 'Das Remote-Spektrum des K4 kann nicht empfangen werden',
			'settings.station.spectrumScopeRefused' => 'Das Funkgerät hat seine Scope-Befehle abgelehnt',
			'settings.station.spectrumOutOfRange' => 'Das Scope des Funkgeräts ist außerhalb des darstellbaren Bereichs eingestellt',
			'settings.station.spectrumBandUnsupported' => 'Das Scope des Funkgeräts kann auf diesem Band nicht angezeigt werden',
			'settings.station.spectrumCropped' => ({required Object why}) => 'Ausschnitt aus einem breiteren Sweep. ${why}',
			'settings.station.spectrumCroppedCap' => ({required Object max}) => '${max} schmalere Sweeps dieses Funkgeräts laufen bereits',
			'settings.station.spectrumNoSweepToSpare' => 'Das Funkgerät hat keinen weiteren Sweep frei',
			'settings.station.spectrumSweepFailed' => 'Dieser schmalere Sweep funktioniert nicht mehr',
			'settings.station.civScopeAdjust' => 'Bandscope automatisch anpassen',
			'settings.station.civScopeAdjustApp' => 'Diese App passt das Bandscope an',
			'settings.station.civScopeAdjustRadio' => 'Die Bandscope-Einstellungen des Funkgeräts werden unverändert verwendet',
			'settings.station.spectrumSdrNoRadio' => 'Warte auf die Frequenz des verknüpften Funkgeräts…',
			'settings.station.spectrumSdrNotConnected' => 'Der SDR ist nicht verbunden',
			'settings.station.spectrumSdrNoIf' => 'Stelle die ZF-Frequenz des Funkgeräts in den Einstellungen dieses SDR ein',
			'settings.station.spectrumSdrUnreachable' => 'Der SDR kann nicht dorthin abstimmen, wo das Funkgerät ist, oder ein anderes Programm hat ihn woanders abgestimmt',
			'settings.station.spectrumSdrServerClosed' => 'Die Verbindung zum SDR-Server wurde beendet. Er ist möglicherweise belegt, hat keinen Empfänger angeschlossen oder ist nicht erreichbar',
			'settings.station.sdrTuning' => 'Antenneneingang',
			'settings.station.sdrTuningDescription' => 'Woher das Signal des Empfängers kommt. An einer eigenen Antenne stimmt er sich selbst ab und folgt dem Funkgerät; am ZF-Ausgang des Funkgeräts bleibt er auf der ZF.',
			'settings.station.sdrTuningIndependent' => 'Eigene Antenne',
			'settings.station.sdrTuningIfTap' => 'ZF-Ausgang des Funkgeräts',
			'settings.station.sdrIfHz' => 'ZF-Frequenz (Hz)',
			'settings.station.sdrIfHzDescription' => 'Nur für einen ZF-Ausgang: die Frequenz, auf der die Anzeigefrequenz des Funkgeräts in seiner ZF liegt, z.B. 68330000 bei einem FT-817.',
			'settings.station.sdrIfInverted' => 'ZF ist invertiert',
			'settings.station.sdrGainDb' => 'Verstärkung (dB)',
			'settings.station.sdrGainDbDescription' => 'Lass das Feld leer für die automatische Verstärkung des Empfängers.',
			'settings.station.sdrOffsetHz' => 'Frequenzversatz (Hz)',
			'settings.station.sdrOffsetHzDescription' => 'Wird zu jeder Frequenz addiert, die an den Empfänger gesendet wird, für einen Upconverter: 125000000 bei einem Ham It Up.',
			'settings.station.sdrPpm' => 'Frequenzkorrektur (ppm)',
			'settings.station.rtlDirectSampling' => 'Direct Sampling',
			'settings.station.rtlDirectSamplingDescription' => 'Für Kurzwelle mit einem RTL-SDR V3 ohne Upconverter. Ein RTL-SDR V4 erreicht die Kurzwelle auch ohne.',
			'settings.station.rtlDirectSamplingOff' => 'Aus',
			'settings.station.rtlDirectSamplingI' => 'I-Zweig',
			'settings.station.rtlDirectSamplingQ' => 'Q-Zweig',
			'settings.station.rtlTcpNotAServer' => 'Das ist kein rtl_tcp-Server',
			'settings.station.rtlTcpNotes' => 'Die Verbindung geht zu einem **rtl_tcp-Server, den du selbst betreibst**, auf dem Computer, an dem der Dongle steckt.\n\n- **Starte ihn** mit `rtl_tcp -a 0.0.0.0`, damit andere Rechner ihn erreichen können; auf demselben Rechner genügt `rtl_tcp` allein.\n- Der **Port** ist 1234, sofern du den Server nicht mit `-p` gestartet hast.\n- **Nur ein Programm gleichzeitig:** rtl_tcp bedient einen einzigen Client. Die App verbindet sich nur, solange eine Spektrumanzeige zu sehen ist, und gibt den Server ein paar Sekunden nach deren Schließen wieder frei.\n- **Unter Android** stellt die App *SDR driver* denselben Server auf dem Telefon bereit.',
			'settings.station.rspTcpNotes' => 'Die Verbindung geht zu einem **rsp_tcp-Server, den du selbst betreibst**, auf dem Computer, an dem der RSP steckt und auf dem die SDRplay-API installiert ist.\n\n- **Starte ihn** mit `rsp_tcp -a 0.0.0.0`.\n- Der **Port** ist 1234, sofern du den Server nicht mit `-p` gestartet hast.\n- **Nur ein Programm gleichzeitig:** Der Server nimmt einen einzigen Client an. Die App verbindet sich nur, solange eine Spektrumanzeige zu sehen ist.',
			'settings.station.spyServerNoDevice' => 'Am SpyServer ist kein Empfänger angeschlossen',
			'settings.station.spyServerNotAServer' => 'Das ist kein SpyServer oder keine Version, mit der diese App sprechen kann',
			'settings.station.spyServerGarbled' => 'Der Datenstrom des SpyServers konnte nicht gelesen werden',
			'settings.station.spyServerNoSpectrum' => 'Der SpyServer sendet kein Spektrum',
			'settings.station.spyServerGain' => 'Verstärkungsstufe',
			'settings.station.spyServerGainDescription' => 'Von 0 bis zur höchsten Stufe des Empfängers. Lass das Feld leer, um die Verstärkung des Servers beizubehalten. Nur das erste Programm, das mit dem Server verbunden ist, kann sie ändern.',
			'settings.station.sdrUsbSerial' => 'Seriennummer',
			'settings.station.sdrUsbSerialDescription' => 'Welcher Empfänger, wenn mehrere angeschlossen sind. Lass das Feld leer, um den ersten gefundenen zu verwenden.',
			'settings.station.sdrUsbGain' => 'Verstärkungsstufe',
			'settings.station.sdrUsbGainDescription' => 'Von 0 bis 21. Lass das Feld leer für die automatische Verstärkung des Empfängers.',
			'settings.station.sdrUsbOpenFailed' => ({required Object why}) => 'Der Empfänger konnte nicht geöffnet werden: ${why}',
			'settings.station.sdrUsbUnavailable' => 'Dieser Build der App kann keine Empfänger über USB verwenden',
			'settings.station.sdrUsbSdrplayMissing' => 'Die SDRplay-API ist nicht installiert. Installiere die SDRplay-Software für diesen Computer und versuche es dann erneut',
			'settings.station.sdrUsbSdrplayOnMac' => 'Auf einem Mac wird ein SDRplay-Empfänger über rsp_tcp verbunden: Füge ihn als SDRplay im Netzwerk hinzu',
			'settings.station.sdrUsbLost' => 'Der Empfänger liefert keine Daten mehr. Ist er noch angeschlossen?',
			'settings.station.sdrUsbNotes' => 'Hier wird der Empfänger direkt am USB dieses Computers geöffnet, ohne dass dafür andere Software laufen muss.\n\n- **Nur ein Programm kann ihn gleichzeitig verwenden.** Schließe zuerst SDR#, SDR++ oder SpyServer.\n- **Unter Windows** braucht der Empfänger den WinUSB-Treiber, falls er nicht gefunden wird: Installiere ihn mit Zadig oder mit dem Treiber-Installer, der SDR# beiliegt.\n- **Unter Linux** braucht der Empfänger eine udev-Regel, damit er ohne root geöffnet werden kann, zum Beispiel in `/etc/udev/rules.d/52-airspy.rules`:\n  `SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"` für einen Airspy R2 oder Mini und `ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"` für einen Airspy HF+. Zieh ihn danach ab und steck ihn wieder ein.',
			'settings.station.sdrUsbSdrplayNotes' => 'Hier wird ein SDRplay-Empfänger über die **SDRplay-API** geöffnet, die SDRplays eigener Software für Windows und Linux beiliegt: Installiere diese zuerst.\n\n- **Nur ein Programm kann ihn gleichzeitig verwenden.** Schließe zuerst SDRuno, SDRconnect oder SDR++.\n- **Auf einem Mac** verbindest du den Empfänger stattdessen über `rsp_tcp` und fügst ihn als SDRplay im Netzwerk hinzu.\n- Ein RSPduo wird als ein einzelner Empfänger verwendet, mit seinem ersten Tuner.',
			'settings.station.spyServerNotes' => 'Die Verbindung geht zu **Airspys SpyServer**, der auf dem Computer läuft, an dem der Empfänger steckt, oder zu einem öffentlichen.\n\n- Der **Port** ist 5555, sofern in der `spyserver.config` des Servers nichts anderes steht.\n- **Der Server berechnet das Spektrum** und sendet ein paar Dutzend Kilobyte pro Sekunde, es funktioniert also auch über das Internet.\n- **Nur das erste verbundene Programm kann den Empfänger abstimmen.** Solange ein anderes verbunden ist, zeigt die Anzeige nur, worauf der Empfänger bereits abgestimmt ist.\n- **Wenn die Verbindung zustande kommt und sofort wieder abbricht,** ist der Server voll oder hat keinen Empfänger angeschlossen.',
			'settings.station.n3fjpNoRig' => 'In N3FJP ist keine Funkgerät-Schnittstelle eingerichtet, daher folgt dies dem, was in N3FJP eingegeben wird, nicht einem Funkgerät',
			'settings.station.winkeyerKeyPort' => 'Tastausgang',
			'settings.station.winkeyerKeyPortDescription' => 'An welche der beiden Ausgangsbuchsen des Keyers dein Funkgerät angeschlossen ist.',
			'settings.station.winkeyerKeyPortLabel' => ({required Object n}) => 'Port ${n}',
			'settings.station.winkeyerPtt' => 'PTT des Keyers verwenden',
			'settings.station.winkeyerPttDescription' => 'Tastet die PTT-Leitung an derselben Buchse, für eine Endstufe oder ein Funkgerät, das das braucht. Lass es ausgeschaltet bei einem Funkgerät, das über seine Tastbuchse getastet wird.',
			'settings.station.winkeyerNoAnswer' => 'An diesem Port hat kein WinKeyer geantwortet',
			'settings.station.winkeyerStoppedAnswering' => 'Der WinKeyer hat beim Senden nicht mehr geantwortet; die Nachricht wurde verworfen',
			'settings.station.icomControlPort' => 'Steuerport (UDP)',
			'settings.station.icomControlPortDescription' => 'Der Control Port (UDP) des Funkgeräts – 50001, sofern er nicht in dessen Netzwerkeinstellungen geändert oder auf einen anderen Port weitergeleitet wurde.',
			'settings.station.icomSerialPort' => 'Serieller Port (UDP)',
			'settings.station.icomSerialPortDescription' => 'Der Serial Port (UDP) des Funkgeräts – 50002, sofern er nicht in dessen Netzwerkeinstellungen geändert oder auf einen anderen Port weitergeleitet wurde.',
			'settings.station.icomPortsDiffer' => 'Steuerport und serieller Port müssen sich unterscheiden',
			'settings.station.radioUser' => 'Benutzername des Funkgeräts',
			'settings.station.radioPass' => 'Passwort des Funkgeräts',
			'settings.station.radioLoginDescription' => 'Die Anmeldedaten unter Network → Remote am Funkgerät, nicht dein WLAN-Passwort.',
			'settings.station.radioUserRequired' => 'Der Benutzername für die Fernsteuerung des Funkgeräts ist erforderlich',
			'settings.station.connectFailedBridgeClosed' => 'Die Brücke hat die Verbindung sofort wieder getrennt. Möglicherweise belegt ein anderes Programm an der Station den Port des Funkgeräts: ein Logging-Programm, WSJT-X oder rigctld.',
			'settings.station.connectFailedBridgeSaid' => ({required Object said}) => 'Die Brücke hat die Verbindung sofort wieder getrennt und meldete „${said}“.',
			'settings.station.connectFailedBusy' => 'Gerät ist belegt',
			'settings.station.connectFailedDenied' => 'Zugriff verweigert',
			'settings.station.connectFailedDevice' => 'Gerät nicht gefunden',
			'settings.station.connectFailedUnsupported' => 'Kein Treiber erkennt den Chip dieses USB-Adapters. Wenn du weißt, welcher Chip es ist, wähle ihn unter USB-Chip-Treiber in den Erweiterten Einstellungen.',
			'settings.station.connectFailedLines' => 'RTS/DTR konnten nicht wie eingestellt gehalten werden, daher wurde der Port geschlossen. Möglicherweise hat ein anderes Programm den Hardware-Handshake eingeschaltet gelassen – zieh das Kabel ab und steck es wieder ein.',
			'settings.station.connectFailedNetwork' => 'Das Funkgerät kann im Netzwerk nicht gefunden werden. Prüfe seine Adresse und ob es eingeschaltet und erreichbar ist.',
			'settings.station.connectFailedListenPort' => ({required Object port}) => 'Port ${port} auf diesem Gerät ist bereits belegt. Schließe, was sonst darauf lauscht, oder ändere den Port.',
			'settings.station.connectFailedListen' => ({required Object port}) => 'Auf Port ${port} konnte nicht gelauscht werden. Wähle einen Port von 1024 bis 65535.',
			'settings.station.connectFailedListenDetail' => ({required Object port, required Object detail}) => 'Auf Port ${port} konnte nicht gelauscht werden: ${detail}',
			'settings.station.gpsdNoDevice' => 'gpsd hat keinen GPS-Empfänger',
			'settings.station.gpsdSaid' => ({required Object message}) => 'gpsd hat abgelehnt: ${message}',
			'settings.station.gpsWaiting' => 'Warte auf NMEA-Daten',
			'settings.station.connectFailedReplyPort' => ({required Object port}) => 'Port ${port} auf diesem Gerät ist bereits belegt, und dort kommen die Antworten an. Schließe, was sonst darauf lauscht – auch einen weiteren PstRotator-Eintrag – oder ändere den Port.',
			'settings.station.connectFailedTimeout' => 'Das Funkgerät hat nicht rechtzeitig geantwortet. Prüfe, ob es eingeschaltet und erreichbar ist.',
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
			'settings.station.models.yaesuGeneric' => 'Yaesu - Generisch',
			'settings.station.models.icomGeneric' => 'Icom - Generisch',
			'settings.station.models.kenwoodGeneric' => 'Kenwood - Generisch',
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
			'settings.station.models.elecraftGeneric' => 'Elecraft - Generisch',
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
			'settings.station.models.rigctld' => 'Funkgerät über rigctld gesteuert',
			'settings.station.models.rigctldNodeName' => 'Mein Funkgerät (über rigctld)',
			'settings.station.models.flrig' => 'Funkgerät über flrig gesteuert',
			'settings.station.models.flrigNodeName' => 'Mein Funkgerät (über flrig)',
			'settings.station.models.hrd' => 'Funkgerät über Ham Radio Deluxe® gesteuert',
			'settings.station.models.hrdNodeName' => 'Mein Funkgerät (über HRD)',
			'settings.station.models.n3fjp' => 'Funkgerät über N3FJP gesteuert',
			'settings.station.models.n3fjpNodeName' => 'Mein Funkgerät (über N3FJP)',
			'settings.station.models.commander' => 'Funkgerät über DXLab Commander gesteuert',
			'settings.station.models.commanderNodeName' => 'Mein Funkgerät (über Commander)',
			'settings.station.models.antenna' => 'Antenne',
			'settings.station.models.key' => 'Morsetaste',
			'settings.station.models.midiController' => 'MIDI-Controller',
			'settings.station.models.winkeyer' => 'WinKeyer',
			'settings.station.models.nmeaGps' => 'GPS-Empfänger',
			'settings.station.models.gpsd' => 'gpsd',
			'settings.station.models.placeholderRadio' => 'Simuliertes Funkgerät',
			'settings.station.models.placeholderRadioNodeName' => 'Simuliertes Funkgerät',
			'settings.station.models.simulatedRotator' => 'Simulierter Rotor',
			'settings.station.models.simulatedSwitch' => 'Simulierter Antennenumschalter',
			'settings.station.models.antennaGenius' => '4O3A Antenna Genius',
			'settings.station.models.sierraCoax' => 'Sierra Radio CX-1 Koaxumschalter',
			'settings.station.models.gs232a' => 'Yaesu GS-232A Rotorschnittstelle',
			'settings.station.models.pstRotator' => 'PstRotator (UDP-Steuerung)',
			'settings.station.models.buddihex' => 'BuddiHex-Mastrotor (MastWerks)',
			'settings.station.models.rotctld' => 'Hamlib rotctld',
			'settings.station.models.everywareServer' => 'Green Heron Everyware-Server',
			'settings.station.models.everywareRotor' => 'Green Heron Everyware-Rotor',
			'settings.station.models.everywareSwitch' => 'Green Heron Everyware-Umschalter',
			'settings.station.models.everywareDirectional' => 'Green Heron Everyware-Richtungsumschalter',
			'settings.station.models.otrsp' => 'SO2R-Umschalter (OTRSP)',
			'settings.station.models.rigSelectPro' => 'DX Engineering RigSelect Pro',
			'settings.station.models.ycccSo2r' => 'YCCC SO2R Box',
			'settings.station.models.so2rduino' => 'SO2Rduino',
			'settings.station.models.rtlSdr' => 'RTL-SDR',
			'settings.station.models.nesdr' => 'Nooelec NESDR',
			'settings.station.models.sdrplay' => 'SDRplay RSP',
			'settings.station.models.airspy' => 'Airspy R2 / Mini',
			'settings.station.models.airspyHf' => 'Airspy HF+',
			'settings.station.models.spyServer' => 'SpyServer (beliebiger Empfänger)',
			'settings.station.models.speExpert' => 'SPE Expert 1.3K-FA, 1.5K-FA, 2K-FA',
			'settings.station.models.speExpertNode' => 'SPE Expert',
			'settings.station.transports.network' => 'Netzwerk/WLAN',
			'settings.station.transports.networkListen' => 'Netzwerk/WLAN (eingehend)',
			'settings.station.transports.tci' => 'TCI',
			'settings.station.transports.secureNetwork' => 'Sicheres Netzwerk/WLAN',
			'settings.station.transports.usbSerial' => 'USB-Seriell',
			'settings.station.transports.wifi' => 'Netzwerk/WLAN',
			'settings.station.transports.bluetoothSerial' => 'Bluetooth-Seriell',
			'settings.station.transports.bleSerial' => 'Bluetooth LE',
			'settings.station.transports.serialTcp' => 'Seriell über TCP',
			'settings.station.transports.placeholder' => 'Platzhalter',
			'settings.station.transports.usb' => 'USB',
			'settings.station.transports.everywareServer' => 'Über seinen Everyware-Server',
			'settings.station.troubleshootingTitle' => 'Wenn das Funkgerät verbunden ist, aber keine Frequenz angezeigt wird',
			'settings.station.ft891Troubleshooting' => 'Das Funkgerät empfängt Befehle, antwortet aber nicht. Fast immer liegt es an einem dieser Punkte:\n\n- **CAT RTS am Funkgerät aus oder „RTS hoch halten“ an.** Ist **CAT RTS** eingeschaltet (FT-891-Menü **05-08**), bleibt das Funkgerät stumm, solange RTS auf Low liegt – es antwortet vielleicht einmal beim Öffnen des Ports, danach nicht mehr. Wenn du den eigenen USB-Port des Funkgeräts wählst, wird **RTS hoch halten** unter Erweiterte Einstellungen eingeschaltet. Bei einem Digirig, einem SignaLink oder den meisten Eigenbau-Kabeln ist RTS die PTT, und RTS hoch zu halten tastet deinen Sender: Schalte stattdessen CAT RTS am Funkgerät aus.\n- **Die Geschwindigkeit muss stimmen:** Sie muss der CAT RATE des Funkgeräts entsprechen (Menü **05-06**). Passt sie nicht, sendet das Funkgerät Datenmüll oder gar nichts zurück, aber nie eine Fehlermeldung.\n- **Möglicherweise belegt eine andere App den Port**: WSJT-X, fldigi und rigctld halten ihn alle offen.',
			'settings.station.yaesuBinaryTroubleshootingTitle' => 'Wenn das Funkgerät verbunden ist, aber keine Frequenz angezeigt wird',
			'settings.station.yaesuBinaryTroubleshooting' => 'Dieses Funkgerät spricht Yaesus älteres Fünf-Byte-CAT und antwortet überhaupt nicht, wenn etwas nicht stimmt. Fast immer liegt es an einem dieser Punkte:\n\n- **Das Kabel muss die Pegel wandeln.** Die CAT-Buchse auf der Rückseite ist weder RS-232 noch USB; sie braucht ein CT-62 oder einen gleichwertigen Adapter. Ein einfaches Audio- oder Datenkabel funktioniert für CAT nicht.\n- **Die Geschwindigkeit muss stimmen:** Sie muss dem Menü CAT RATE des Funkgeräts entsprechen (**#14** beim FT-817, **#19** beim FT-857 oder FT-897). Passt sie nicht, sendet das Funkgerät nichts zurück, auch nie eine Fehlermeldung.\n- **Lass nie zu, dass irgendetwas RTS oder DTR an diesem Port auf High setzt.** Bei den meisten Kabeln für diese Funkgeräte sind diese Leitungen PTT und Tastung. Die Ausnahme ist eine ältere Schnittstelle, die über DTR gespeist wird: Schalte für diese **DTR hoch halten** unter Erweiterte Einstellungen ein.\n- **Möglicherweise belegt eine andere App den Port**: WSJT-X, fldigi und rigctld halten ihn alle offen.\n\nDieser Treiber wurde nach Yaesus veröffentlichter CAT-Tabelle geschrieben und noch an keinem dieser Funkgeräte ausprobiert. Wenn er nur teilweise funktioniert, ist das eine Meldung wert.',
			'settings.station.tenTecTroubleshootingTitle' => 'Wenn das Funkgerät verbunden ist, aber keine Frequenz angezeigt wird',
			'settings.station.tenTecEagleTroubleshooting' => '- **Der USB-B-Port auf der Rückseite ist die CAT-Verbindung.** Das Funkgerät erscheint als serieller USB-Port; unter Windows braucht es Ten-Tecs USB-to-UART-Treiber, der im Geräte-Manager als „USB to UART (COMx)“ erscheint.\n- **Möglicherweise belegt eine andere App den Port**: WSJT-X, fldigi und rigctld halten ihn alle offen, ebenso Ten-Tecs Firmware-Updater.\n- **Wird die Filterbreite aus der App eingestellt, ist sie dem BW-Knopf entzogen**, bis das Funkgerät aus- und wieder eingeschaltet wird. So funktioniert das Funkgerät nun einmal.\n\nDieser Treiber wurde nach Ten-Tecs Programmer\'s Reference Guide geschrieben. Wenn er nur teilweise funktioniert, ist das eine Meldung wert, zusammen mit der Firmware-Version aus dem Menü des Funkgeräts.',
			'settings.station.tenTecOrionTroubleshooting' => '- **Verwende ein 1:1 durchverbundenes serielles DB-9-Kabel** zur Buchse SERIAL DATA, kein Nullmodemkabel.\n- **Dieser Eintrag hält RTS hoch**, weil der Orion RTS und CTS als Handshake nutzt. Bei einer Schnittstelle, die die PTT über RTS tastet, etwa einem Digirig, schalte „RTS hoch halten“ unter Erweiterte Einstellungen aus, sonst geht das Funkgerät auf Sendung, sobald sich die App verbindet.\n- **CW aus der App braucht den eingeschalteten internen Keyer des Funkgeräts.** Ist er aus, ignoriert das Funkgerät, was die App sendet.\n- **Möglicherweise belegt eine andere App den Port**: WSJT-X, fldigi und rigctld halten ihn alle offen.\n\nDieser Treiber wurde nach Ten-Tecs Programmer\'s Reference Guide geschrieben und noch an keinem Orion ausprobiert. Wenn er nur teilweise funktioniert, ist das eine Meldung wert, zusammen mit der Firmware-Version aus dem Menü des Funkgeräts.',
			'settings.station.tenTecNoCw' => 'Die Firmware dieses Funkgeräts nimmt kein CW von der App an. Ten-Tec hat das mit der Orion-Firmware 1.366 eingeführt.',
			'settings.station.tenTecKeyerOff' => 'Der interne Keyer des Funkgeräts ist aus, daher ignoriert es CW, das die App sendet. Schalte den Keyer im Menü des Funkgeräts ein.',
			'settings.station.guohetecTroubleshootingTitle' => 'Wenn das Funkgerät verbunden ist, aber keine Frequenz angezeigt wird',
			'settings.station.guohetecTroubleshooting' => 'Der Q900 hat zwei CAT-Protokolle, und dieser Eintrag nutzt sein eigenes statt der FT-817-Nachahmung. Wähle hier **Guohetec Q900**, keinen FT-817 – die Nachahmung unterstützt weniger Befehle, und das Funkgerät sagt nicht, welches Protokoll es gerade verwendet.\n\n- **Das USB-C-Kabel ist die CAT-Verbindung** und bindet auch die Soundkarte an. Die Geschwindigkeit spielt dabei keine Rolle; der Port ignoriert, was eingestellt ist.\n- **Lass nie zu, dass irgendetwas RTS oder DTR an diesem Port auf High setzt.** Bei einem seriellen Kabel sind diese Leitungen PTT und Tastung.\n- **Möglicherweise belegt eine andere App den Port**: WSJT-X, fldigi und rigctld halten ihn alle offen.\n- **Ein Funkgerät der zweiten Generation verhält sich anders** als eines der ersten. Halte Menu gedrückt, dann About: HW 2.0 ist die zweite Generation.\n\nDieser Treiber wurde nach dem veröffentlichten Protokoll des Herstellers geschrieben und noch an keinem dieser Funkgeräte ausprobiert. Wenn er nur teilweise funktioniert, ist das eine Meldung wert.',
			'settings.station.thetisTroubleshootingTitle' => 'Wenn das Funkgerät keine Verbindung bekommt oder verbunden ist, aber nicht folgt',
			'settings.station.thetisTroubleshooting' => 'Die Verbindung geht zu **Thetis**, dem Programm, das das Funkgerät betreibt, nicht zum Funkgerät selbst: Ein ANAN hat kein eigenes CAT.\n\n- **Der CAT-Server von Thetis muss laufen.** Setze in Thetis unter Setup → Serial/Network/Midi CAT → Network den Haken bei **Server Running**. Das ist nicht der TCI-Server, der etwas anderes ist.\n- Der **Port** ist 13013, sofern du ihn dort nicht geändert hast.\n- **Von einem anderen Computer aus** muss der Server von Thetis auf seiner Netzwerkadresse statt auf 127.0.0.1 lauschen, und seine Firewall muss den Port durchlassen.\n- **Nennleistung** ist, was bei voller Ansteuerung herauskommt: 100 W bei den meisten ANANs, 200 W beim 8000DLE, 10 W beim 10E. Die App stellt die Leistung als Anteil davon ein.\n- **CW-Nachrichten gehen über den CWX-Keyer von Thetis hinaus.** Falls eine nicht gesendet wird, öffne das CWX-Fenster in Thetis und versuche es erneut.\n\nDieser Eintrag wurde nach der veröffentlichten CAT-Referenz von Thetis geschrieben und noch an keinem Funkgerät ausprobiert. Wenn er nur teilweise funktioniert, ist das eine Meldung wert.',
			'settings.station.tciTroubleshootingTitle' => 'Wenn das Funkgerät keine Verbindung bekommt oder verbunden ist, aber nicht folgt',
			'settings.station.thetisTciTroubleshooting' => 'Die Verbindung geht über **TCI** zu **Thetis**, dem Programm, das das Funkgerät betreibt, nicht zum Funkgerät selbst: Ein ANAN hat kein eigenes CAT. Der **TCI-Server** von Thetis muss laufen; er wird im Setup von Thetis eingerichtet, getrennt vom TCP/IP-CAT-Server. Das Bandscope braucht Thetis 2.10.3.13 oder neuer.',
			'settings.station.expertSdrTciTroubleshooting' => 'Die Verbindung geht über **TCI** zu **ExpertSDR3**, dem Programm, das das Funkgerät betreibt. Der **TCI-Server** von ExpertSDR3 muss in dessen Einstellungen eingeschaltet sein.',
			'settings.station.tciTroubleshooting' => '- Der **Port** ist 50001, sofern du ihn dort nicht geändert hast. ExpertSDR2 verwendete 40001.\n- **Von einem anderen Computer aus** muss der Server auf seiner Netzwerkadresse statt auf 127.0.0.1 lauschen, und seine Firewall muss den Port durchlassen.\n- **Nennleistung** ist, was bei voller Ansteuerung herauskommt. Die App stellt die Leistung als Anteil davon ein.\n\nDieser Eintrag wurde nach der TCI-Spezifikation geschrieben und noch an keinem Funkgerät ausprobiert. Wenn er nur teilweise funktioniert, ist das eine Meldung wert.',
			'settings.station.yaesuTroubleshootingTitle' => 'Wenn das Funkgerät verbunden ist, aber keine Frequenz angezeigt wird',
			'settings.station.yaesuTroubleshooting' => 'Das Funkgerät empfängt Befehle, antwortet aber nicht. Fast immer liegt es an einem dieser Punkte:\n\n- **CAT RTS muss am Funkgerät auf OFF stehen.** Ist es eingeschaltet, wartet das Funkgerät auf eine Handshake-Leitung, die die App auf Low hält. Bei einem Digirig, SignaLink oder den meisten Selbstbaukabeln ist dieselbe Leitung die PTT, sie auf High zu legen würde also deinen Sender tasten. Am eigenen USB-Port des Funkgeräts ist **RTS hoch halten** unter Erweiterte Einstellungen die Alternative. Wo diese Einstellung zu finden ist, hängt vom Modell ab (Menü **05-08** beim FT-891).\n- **Die Geschwindigkeit muss übereinstimmen** mit dem Menü CAT RATE des Funkgeräts. Bei einer Abweichung sendet das Funkgerät Datenmüll oder gar nichts zurück, aber nie einen Fehler.\n- **Eine andere App belegt vielleicht den Port**: WSJT-X, fldigi und rigctld halten ihn alle offen.\n- **Die Modi folgen der Tabelle des FT-891.** Die meisten Yaesu-Funkgeräte stimmen damit überein, aber bei einem Funkgerät, das seine Modi anders nummeriert, wird für diese der falsche Modus angezeigt und gesetzt. Die Frequenz ist davon nicht betroffen.',
			'settings.station.ftdx3000Troubleshooting' => '**Menü 037 CAT SELECT muss auf USB stehen**, damit CAT über den USB-Port des Funkgeräts läuft; steht es auf RS232C, liegt CAT an der Buchse auf der Rückseite.\n\nDieser Eintrag wurde anhand veröffentlichter CAT-Dokumentation geschrieben und nicht an einem FTDX3000 getestet. Wenn er nur halb funktioniert, ist das eine Meldung wert.',
			'settings.station.yaesuRs232Troubleshooting' => 'Das Funkgerät empfängt Befehle, antwortet aber nicht. Fast immer liegt es an einem dieser Punkte:\n\n- **Die CAT-Buchse ist RS-232.** Sie braucht einen USB-Seriell-Adapter und ein 1:1 durchverbundenes DB-9-Kabel – ein Nullmodemkabel vertauscht die Leitungen, und beim Funkgerät kommt nie etwas an.\n- **CAT RTS muss am Funkgerät auf OFF stehen.** Ist es eingeschaltet, wartet das Funkgerät auf eine Handshake-Leitung, die die App auf Low hält, sofern nicht **RTS hoch halten** unter Erweiterte Einstellungen eingeschaltet ist.\n- **Die Geschwindigkeit muss übereinstimmen** mit dem Menü CAT RATE des Funkgeräts. Bei einer Abweichung sendet das Funkgerät Datenmüll oder gar nichts zurück, aber nie einen Fehler.\n- **Eine andere App belegt vielleicht den Port**: WSJT-X, fldigi und rigctld halten ihn alle offen.\n\nDieser Eintrag wurde anhand veröffentlichter CAT-Dokumentation geschrieben und nicht an einem dieser Funkgeräte getestet. Wenn er nur halb funktioniert, ist das eine Meldung wert.',
			'settings.station.yaesuUsbTroubleshooting' => 'Das Funkgerät empfängt Befehle, antwortet aber nicht. Fast immer liegt es an einem dieser Punkte:\n\n- **Verwende den ersten der beiden USB-Ports des Funkgeräts.** CAT liegt normalerweise auf dem ersten (unter Windows der COM-Port **Enhanced**); der zweite (**Standard**) ist für PTT und Tastung. Die Port-Auswahl zeigt auf den ersten, wo immer sie die beiden unterscheiden kann.\n- **CAT RTS am Funkgerät aus oder „RTS hoch halten“ ein.** Ist das Menü **CAT RTS** des Funkgeräts eingeschaltet, bleibt es stumm, solange RTS auf Low liegt – es antwortet vielleicht einmal beim Öffnen des Ports, danach nicht mehr. Wenn du den eigenen USB-Port des Funkgeräts wählst, wird **RTS hoch halten** unter Erweiterte Einstellungen eingeschaltet. Bei einem Digirig, SignaLink oder den meisten Selbstbaukabeln ist RTS die PTT, und es auf High zu halten tastet deinen Sender: Schalte stattdessen CAT RTS am Funkgerät aus.\n- **Die Geschwindigkeit muss übereinstimmen** mit dem Menü CAT RATE des Funkgeräts. Bei einer Abweichung sendet das Funkgerät Datenmüll oder gar nichts zurück, aber nie einen Fehler.\n- **Eine andere App belegt vielleicht den Port**: WSJT-X, fldigi und rigctld halten ihn alle offen.',
			'settings.station.k4SerialNotes' => 'Schließe die hintere USB-B-Buchse (PC) des K4 an. Für CAT funktioniert sowohl USB-PC1 als auch USB-PC2; wähle einen freien Port und verwende die Geschwindigkeit, die am Funkgerät unter Serial USB-PCn: Baud Rate eingestellt ist. Diese App trägt 38400 vorab ein; ändere den Wert bei Bedarf. Eine andere Anwendung muss den anderen Port oder Ethernet verwenden.\n\nDiese Verbindung steuert das Funkgerät und seine Keyer; sie überträgt kein Audio an diese App.',
			'settings.station.k4TcpNotes' => 'Verbinde die Ethernet-Buchse des K4 mit deinem lokalen Netzwerk. Gib seinen Hostnamen oder seine IP-Adresse und den CAT-Port 9200 ein. Diese App nutzt denselben Host auf dem festen Port 9201, wenn ein Panadapter oder Wasserfall sichtbar ist; eine Änderung des CAT-Ports ändert den Spektrum-Port nicht.\n\nDas Spektrum zeigt den Hauptempfänger. Zoom, Referenzanpassung und Geschwindigkeit wirken sich nur auf die Anzeige dieser App aus. Audio-Streaming wird nicht unterstützt.',
			'settings.station.k4PowerTimeout' => 'Die Leistung des K4 wurde nicht geändert, weil das Funkgerät seinen Leistungsbereich nicht bestätigt hat. Versuche es erneut.',
			'settings.station.k4RemoteNotes' => 'Aktiviere den Fernzugriff an deinem K4 und gib sein Netzwerkpasswort ein. Main und Sub teilen sich eine verschlüsselte Verbindung für Funkgerät-Steuerung und Spektrum. Der Standardport ist 9204; gib deinen weitergeleiteten Port ein, wenn du dich aus der Ferne verbindest.\n\nAudiowiedergabe und Mikrofon-Streaming werden nicht unterstützt.',
			'settings.station.k4ReceiverMain' => 'Main',
			'settings.station.k4ReceiverSub' => 'Sub',
			'settings.station.k4SubReceiverOff' => 'Der Sub-Empfänger des K4 ist aus',
			'settings.station.k4RemotePasswordRequired' => 'Gib das Netzwerkpasswort des K4 ein, um eine sichere Verbindung herzustellen.',
			'settings.station.k4RemoteHandshakeFailed' => 'Der K4 konnte keine sichere Verbindung aufbauen. Prüfe sein Netzwerkpasswort und die Einstellungen für den Fernzugriff.',
			'settings.station.k4RemoteUnreachable' => 'Die sichere Verbindung des K4 konnte nicht erreicht werden. Prüfe Adresse, Port und die Einstellungen für den Fernzugriff.',
			'settings.station.k4PowerRange' => 'Die Leistung des K4 muss 0,1–110 W betragen oder 0,0001–0,01 W, wenn der Milliwatt-Ausgang für Transverter aktiv ist.',
			'settings.station.k3CwVoxOff' => 'VOX ist für CW aus, daher gibt das Funkgerät nur den Mithörton aus. Tippe am Funkgerät auf VOX, um auf Sendung zu gehen.',
			'settings.station.elecraftTroubleshootingTitle' => 'Wenn das Funkgerät verbunden ist, aber keine Frequenz angezeigt wird',
			'settings.station.elecraftTroubleshooting' => 'Elecraft-Funkgeräte sprechen Kenwood-CAT, und sowohl ein KX2 als auch ein KX3 wurden so betrieben – VFO in beide Richtungen, Moduswechsel und CW-Zero-Beat funktionieren alle.\n\nWenn das Funkgerät nicht antwortet, liegt es fast immer an einem dieser Punkte:\n\n- **Die Geschwindigkeit muss übereinstimmen** mit der Rate, die im Menü des Funkgeräts unter **RS232** eingestellt ist. Ab Werk sind es 38400. Bei einer Abweichung sendet das Funkgerät Datenmüll oder gar nichts zurück, aber nie einen Fehler.\n- **Eine andere App belegt vielleicht den Port**: WSJT-X, fldigi und rigctld halten ihn alle offen.\n\n**Wenn die Frequenz stimmt, aber der Modus falsch ist**, sag uns Bescheid. Die Einträge für KX2 und KX3 lesen den Modus an einer Stelle der Statusantwort des Funkgeräts, die wir anhand der Geräte festgelegt haben, die wir gesehen haben, und von einer Firmware, die ihn woanders ablegt, erfahren wir nur durch eine Meldung.\n\nZum K3 gibt es bisher weder gute noch schlechte Meldungen, sag uns also bitte, was passiert, wenn du einen betreibst. Der K4 hat einen eigenen Eintrag.',
			'settings.station.lab599TroubleshootingTitle' => 'Wenn das Funkgerät verbunden ist, aber keine Frequenz angezeigt wird',
			'settings.station.lab599Troubleshooting' => 'Die TX-500-Reihe spricht Kenwood-CAT. Frequenz und Modus wurden über einen LiNK500MP erprobt; Leistung und Messwerte sind nach der CAT-Referenz von Lab599 geschrieben, melde also bitte in jedem Fall, was passiert.\n\n- **Die Geschwindigkeit muss übereinstimmen** mit der CAT-Einstellung des Funkgeräts, 9600, sofern du sie nicht geändert hast. Bei einer Abweichung sendet das Funkgerät Datenmüll oder gar nichts zurück, aber nie einen Fehler.\n- **Wähle das CAT-Protokoll am Funkgerät.** TS-2000 deckt Frequenz, Modus und Leistung ab. Mit LAB599 kann die App das Funkgerät außerdem auf DIG schalten, erkennen, wenn es in DIG sendet, und seine Versorgungsspannung auslesen.\n- **Über einen LiNK500MP** hältst du den VFO-Knopf etwa drei Sekunden gedrückt, um die CAT-Steuerung an die Schnittstelle zu übergeben.\n- **Stelle den Modus des LiNK500MP passend zur Verbindung ein**: Modus 3 für Bluetooth, Modus 4 für Bluetooth LE. In jedem anderen Modus findet ihn eine Bluetooth-LE-Suche nicht.\n- **Über Bluetooth** koppelt sich der LiNK500MP als zwei serielle Ports, und nur einer davon überträgt CAT. Bleibt das Funkgerät stumm, wähle den anderen.',
			'settings.station.lab599TroubleshootingIos' => 'Die TX-500-Reihe spricht Kenwood-CAT. Frequenz und Modus wurden über einen LiNK500MP erprobt; Leistung und Messwerte sind nach der CAT-Referenz von Lab599 geschrieben, melde also bitte in jedem Fall, was passiert.\n\n- **Stelle den LiNK500MP auf Modus 4**, seinen Bluetooth-LE-Modus, bevor du nach ihm suchst. In jedem anderen Modus kann ein iPhone oder iPad ihn nicht finden.\n- **Übergib die CAT-Steuerung an den LiNK500MP**: Halte den VFO-Knopf des Funkgeräts etwa drei Sekunden gedrückt.\n- **Wähle das CAT-Protokoll am Funkgerät.** TS-2000 deckt Frequenz, Modus und Leistung ab. Mit LAB599 kann die App das Funkgerät außerdem auf DIG schalten, erkennen, wenn es in DIG sendet, und seine Versorgungsspannung auslesen.',
			'settings.station.rgoTroubleshootingTitle' => 'Wenn das Funkgerät verbunden ist, aber keine Frequenz angezeigt wird',
			'settings.station.rgoTroubleshooting' => 'Der RGO ONE spricht Kenwood-CAT über seinen USB-Port, ab Firmware 1.11 (Menü 37 zeigt deine an). Frequenz, Modus, Senden, Leistung, S-Meter und CW-Tastung wurden alle am Funkgerät erprobt.\n\n- **Verwende den USB-Port.** Er erscheint als serieller Port und antwortet bei jeder Geschwindigkeit: Menü 22 legt nur die Geschwindigkeit des hinteren TTL-CAT-Ports fest.\n- **Lass „RTS hoch halten“ und „DTR hoch halten“ aus** (unter Erweiterte Einstellungen). Sind die Menüs 32 und 33 eingeschaltet, tastet das Funkgerät CW über DTR und sendet über RTS.\n- **Eine andere App belegt vielleicht den Port**: WSJT-X, fldigi und rigctld halten ihn alle offen.',
			'settings.station.kenwoodTroubleshootingTitle' => 'Wenn das Funkgerät verbunden ist, aber keine Frequenz angezeigt wird',
			'settings.station.kenwoodTroubleshooting' => 'Dieser Treiber ist mit Kenwoods TS-590SG und TS-480, dem QMX und dem QCX-mini von QRP Labs sowie Elecrafts KX2 und KX3 erprobt. Der Rest der Reihe ist anhand veröffentlichter CAT-Referenzen geschrieben, melde also bitte in jedem Fall, was passiert.\n\nWenn das Funkgerät nicht antwortet, liegt es fast immer an einem dieser Punkte:\n\n- **Die Geschwindigkeit muss übereinstimmen** mit dem CAT-Menü des Funkgeräts. Bei einer Abweichung sendet das Funkgerät Datenmüll oder gar nichts zurück, aber nie einen Fehler.\n- **Eine andere App belegt vielleicht den Port**: WSJT-X, fldigi und rigctld halten ihn alle offen.\n- **Manche Funkgeräte brauchen aktiviertes CAT** im Menü, bevor sie überhaupt antworten.\n- **Kenwood-Funkgeräte warten auf RTS**: Ihr CAT-Port nutzt es als Handshake, daher muss „RTS hoch halten“ (unter Erweiterte Einstellungen) eingeschaltet sein. Bei einer Verbindung, die eingerichtet wurde, bevor das der Standard war, kann es ausgeschaltet sein. Bei einem Digirig oder einem anderen Kabel, das die PTT über RTS tastet, schalte es aus, sonst sendet das Funkgerät.\n\n**Mehrere SDR-Frontends sprechen dasselbe Protokoll**, daher lohnt es sich, diesen Eintrag auch für sie auszuprobieren; Elecraft-Funkgeräte sind separat unter Elecraft aufgeführt. Wenn die Frequenz stimmt, aber der Modus falsch ist oder fehlt, ist das der eine Teil, der sich innerhalb der Reihe unterscheidet – die App ermittelt ihn aus dem Funkgerät und fragt ersatzweise direkt nach, der Modus kann also einfach etwas nachhinken.',
			'settings.station.statusConnected' => 'Verbunden',
			'settings.station.statusLost' => 'Getrennt',
			'settings.station.notConfigured' => 'Nicht konfiguriert',
			'settings.station.currentConfiguration' => 'Aktuelle Konfiguration',
			'settings.station.so2rRadioName' => ({required Object radio, required Object name}) => '${radio}: ${name}',
			'settings.station.so2rQueueMessages' => 'Nachrichten einreihen statt unterbrechen',
			'settings.station.so2rQueueMessagesDescription' => 'Bei zwei Funkgeräten wartet eine Nachricht für das eine, solange das andere sendet, statt es zu unterbrechen.',
			'settings.station.so2rSwitch' => 'SO2R-Umschalter',
			'settings.station.so2rSwitchBuiltIn' => ({required Object radio}) => 'In ${radio} eingebaut',
			'settings.station.so2rSwitchComputer' => 'Dieser Computer',
			'settings.station.so2rSwitchSettings' => 'Einstellungen für SO2R-Umschalter',
			'settings.station.so2rStereo' => 'Stereo: Funkgerät A links, Funkgerät B rechts',
			'settings.station.so2rListenWhileTransmitting' => 'Beim Senden das andere Funkgerät hören',
			'settings.station.noRadioBSelected' => 'Kein Funkgerät B ausgewählt',
			'settings.station.radioMode' => 'Modus des Funkgeräts',
			'settings.station.keyerNotSupported' => 'Vom aktuellen Funkgerät nicht unterstützt',
			'settings.station.catControlPreferences' => 'Einstellungen für CAT-Steuerung',
			'settings.station.chooseTransceiver' => 'Transceiver wählen',
			'settings.station.configurationSection' => 'Weitere Details',
			'settings.station.noTransceiverSelected' => 'Kein Transceiver ausgewählt',
			'settings.station.makeMainVfo' => ({required Object name}) => '${name} für den Haupt-VFO verwenden',
			'settings.station.sectionTransceivers' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, zero: 'Keine Transceiver', one: '${count} Transceiver', other: '${count} Transceiver', ), 
			'settings.station.sectionAntennas' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} Antenne', other: '${count} Antennen', ), 
			'settings.station.sectionOtherEquipment' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} weiteres Gerät', other: '${count} weitere Geräte', ), 
			'settings.station.equipmentInventory' => 'Inventar der Stationsgeräte',
			'settings.station.equipmentInUse' => 'Funkgerät-Steuerungen',
			'settings.station.noTransceiver' => 'Keiner',
			'settings.station.peerRadioNotAvailable' => 'Nicht verfügbar',
			'settings.station.peerRadioOnDevice' => ({required Object device}) => 'An ${device}',
			'settings.station.peerRadioElsewhereTitle' => ({required Object radio}) => '${radio} ist an einem anderen Gerät',
			'settings.station.peerRadioElsewhereMessage' => ({required Object device}) => 'Dieses Funkgerät ist mit ${device} verbunden. Seine Verbindung und Einstellungen werden dort konfiguriert.',
			'settings.station.antennaInUse' => 'Verwendete Antenne',
			'settings.station.loggedKey' => 'Verwendete Morsetaste',
			'settings.station.chooseLocationSource' => 'Standortquelle wählen',
			'settings.station.locationFromThis' => ({required Object name}) => 'Standort von ${name} übernehmen',
			'settings.station.systemLocation.windows' => 'Windows-Ortungsdienste',
			'settings.station.systemLocation.macos' => 'macOS-Ortungsdienste',
			'settings.station.systemLocation.linux' => 'Linux-Ortungsdienste',
			'settings.station.systemLocation.browser' => 'Browser-Standort',
			'settings.station.systemLocation.device' => 'Gerätestandort',
			'settings.station.scopeInUse' => 'Spektrum von',
			'settings.station.scopeRadiosOwn' => 'Das eigene Scope des Funkgeräts',
			'settings.station.split' => 'Split',
			'settings.station.splitSwap' => 'A/B tauschen',
			'settings.station.splitCopy' => 'A nach B kopieren',
			'settings.station.splitMode' => 'Modus',
			'settings.station.splitNormal' => 'Normal',
			'settings.station.splitNormalDetail' => 'Normal (RX auf A, TX und Abstimmung auf B)',
			'settings.station.splitRunning' => 'Running',
			'settings.station.splitRunningDetail' => 'Running (RX und Abstimmung auf A, TX auf B)',
			'settings.station.secondReceiver' => 'Zweiter Empfänger',
			'settings.station.secondReceiverFollows' => 'Zweiter Empfänger folgt',
			'settings.station.secondReceiverFollowsNothing' => 'Nichts, wird separat abgestimmt',
			'settings.station.secondReceiverFollowsReceive' => 'Der Empfangsfrequenz',
			'settings.station.secondReceiverFollowsTransmit' => 'Der Sendefrequenz',
			'settings.station.keyInUse' => 'CW-Tastung',
			'settings.station.phoneKeying' => 'Phone-Tastung',
			'settings.station.phoneKeyingNone' => 'Keine',
			'settings.station.phoneKeyingRadio' => ({required Object radio}) => 'Speicher in ${radio}',
			'settings.station.phoneKeyingComputer' => 'Audio auf diesem Computer',
			'settings.station.phoneKeyingComputerWords' => 'Audio und Wörter auf diesem Computer',
			'settings.station.phoneKeyingOff' => 'Phone-Tastung ist aus',
			'settings.station.computerVoiceSettings' => 'Computer-Audio',
			'settings.station.cwKeyingOptions' => 'Optionen für CW-Tastung',
			'settings.station.noneSelected' => 'Keine',
			'settings.station.moreSettings' => 'Weitere Einstellungen',
			'settings.station.icomCivTroubleshootingTitle' => 'Wenn für dasselbe Funkgerät zwei serielle Ports erscheinen',
			'settings.station.icomCivTroubleshooting' => 'Mehrere Icom-Funkgeräte, darunter der IC-705, stellen **zwei** serielle USB-Ports gleichzeitig bereit (Icom nennt sie Port A und Port B), beide standardmäßig auf CI-V eingestellt. Weder diese App noch dein Betriebssystem kann sie darüber hinaus unterscheiden: Dieselbe USB-Vendor-/Product-ID erscheint einfach zweimal, hier manchmal mit dem Zusatz `#2` gekennzeichnet. **Port A ist meist der richtige** – normalerweise der erste, den dein Betriebssystem oder Browser auflistet, und wo diese App die beiden Ports unterscheiden kann, kennzeichnet sie ihn als empfohlen. Wenn Befehle rausgehen und das Funkgerät nie antwortet, probiere als Nächstes den anderen Port.',
			'settings.station.civAddressTroubleshootingTitle' => 'Wenn das Funkgerät nie antwortet',
			'settings.station.civAddressTroubleshooting' => '- **Die CI-V-Adresse muss übereinstimmen** mit dem Menü des Funkgeräts. Dieser Eintrag ist mit der Adresse vorbelegt, mit der das Modell ausgeliefert wird, aber gerade bei einem Funkgerät an einem gemeinsamen CI-V-Bus wird sie geändert. Ein an die falsche Adresse gesendeter Frame wird stillschweigend ignoriert, was genau wie ein totes Kabel aussieht.\n- **Die Geschwindigkeit muss übereinstimmen** mit CI-V BAUD RATE des Funkgeräts (bei USB: CI-V USB Baud Rate). Stelle am Funkgerät denselben Wert ein, der hier angezeigt wird, **nicht Auto**. Mit Auto verbinden sich manche Funkgeräte, darunter der IC-7300, und antworten nach etwa einer Minute nicht mehr.\n- **Eine andere App belegt vielleicht den Port**: WSJT-X, fldigi und rigctld halten ihn alle offen.',
			'settings.station.civAddressFixedSpeedTroubleshooting' => ({required Object speed}) => '- **Die CI-V-Adresse muss übereinstimmen** mit dem Menü des Funkgeräts. Dieser Eintrag ist mit der Adresse vorbelegt, mit der das Modell ausgeliefert wird, aber gerade bei einem Funkgerät an einem gemeinsamen CI-V-Bus wird sie geändert. Ein an die falsche Adresse gesendeter Frame wird stillschweigend ignoriert, was genau wie ein totes Kabel aussieht.\n${speed}\n- **Eine andere App belegt vielleicht den Port**: WSJT-X, fldigi und rigctld halten ihn alle offen.',
			'settings.station.icomUsbSpeedFollows' => '- **Hier ist keine Geschwindigkeit einzustellen.** Über USB arbeitet dieses Funkgerät mit der Geschwindigkeit, die der Computer verwendet, und dieser Eintrag verwendet immer 115200, die Geschwindigkeit, die das Scope braucht.',
			'settings.station.ic7610UsbSpeed' => '- **Stelle CI-V USB Baud Rate auf 115200**, die Geschwindigkeit, die dieser Eintrag immer verwendet, weil das Scope sie braucht – **nicht Auto**. Ein Funkgerät, das auf eine andere Geschwindigkeit eingestellt ist, bleibt stumm.',
			'settings.station.civTransceiveTitle' => 'Wenn die App dem Funkgerät nur langsam folgt',
			'settings.station.civTransceive' => 'Wenn die App mehrere Sekunden braucht, um eine am Funkgerät vorgenommene Frequenz- oder Modusänderung anzuzeigen, schalte am Funkgerät die Einstellung **CI-V Transceive** ein (bei den meisten aktuellen Modellen unter SET > Connectors > CI-V). Ist sie eingeschaltet, meldet das Funkgerät jede Änderung in dem Moment, in dem sie passiert. Ist sie ausgeschaltet, sieht die App eine Änderung erst bei ihrer nächsten Abfrage, alle paar Sekunden.',
			'settings.station.ic7300Mk2Note' => '\n- Der **IC-7300 MK2** wird mit der Adresse `B6` ausgeliefert, nicht mit der hier vorbelegten `94` – wähle stattdessen den Eintrag IC-7300 MK2.',
			'settings.station.ic705PortNote' => '\n- Der **IC-705** stellt zwei serielle USB-Ports bereit, die beide nach dem Funkgerät benannt sind. CI-V liegt auf dem **ersten** davon, auf den die Port-Auswahl zeigt, wo immer sie die beiden unterscheiden kann.',
			'settings.station.ic7760PortNote' => '\n- Der **IC-7760** spricht CI-V auf **Port A** der beiden seriellen USB-Ports, die er bereitstellt.',
			'settings.station.x6100PortNote' => '\n- Der **X6100** spricht CI-V auf seinem **DEV**-Port – dem zweiten der beiden seriellen Ports, die er bereitstellt, und dem, auf den die Port-Auswahl zeigt.',
			'settings.station.rigctldTroubleshootingTitle' => 'Wenn die App sich nicht verbinden kann',
			'settings.station.rigctldTroubleshooting' => 'Diese Verbindung geht zu einem **rigctld-Daemon, den du selbst ausführst**, nicht direkt zum Funkgerät – das Backend von Hamlib spricht mit dem Funkgerät und unterstützt Hunderte von Modellen.\n\n- **Der Daemon muss bereits laufen**, z.B. `rigctld -m 1035 -r /dev/ttyUSB0`. Die Modellnummer deines Funkgeräts findest du mit `rigctl -l`.\n- **Für den Zugriff von einem anderen Rechner** startest du ihn mit `-T 0.0.0.0`: Standardmäßig nimmt rigctld nur Verbindungen von dem Rechner an, auf dem er läuft.\n- **Der Port** ist 4532, sofern du den Daemon nicht mit `-t` gestartet hast.\n- Fehlt nach dem Verbinden die Frequenz, kann meist der Daemon selbst das Funkgerät nicht erreichen. Teste das mit `rigctl -m 2 f` auf dem Rechner des Daemons.',
			'settings.station.flrigTroubleshootingTitle' => 'Wenn die App sich nicht verbinden kann',
			'settings.station.flrigTroubleshooting' => 'Die Verbindung geht zu einem **flrig-Programm, das du selbst betreibst**, nicht direkt zum Funkgerät – flrig spricht mit dem Funkgerät und unterstützt die meisten Hersteller und Modelle.\n\n- **flrig muss bereits laufen**, mit konfiguriertem und verbundenem Transceiver.\n- **Port** ist 12345, sofern du ihn nicht in der flrig-Konfiguration geändert hast (Config → Setup → Server).\n- **Von einem anderen Rechner aus**: Stelle sicher, dass der flrig-Server erreichbar ist. Er lauscht auf allen Schnittstellen, aber deine Firewall sieht das vielleicht anders.\n- Fehlt nach dem Verbinden die Frequenz, erreicht meist flrig selbst das Funkgerät nicht. Prüfe, ob die Anzeige von flrig dem Abstimmknopf folgt.',
			'settings.station.hrdTroubleshootingTitle' => 'Wenn die App sich nicht verbinden kann',
			'settings.station.hrdTroubleshooting' => 'Die Verbindung geht zu **Rig Control von Ham Radio Deluxe auf deinem Computer**, nicht direkt zum Funkgerät – HRD spricht mit dem Funkgerät.\n\n- **Rig Control muss bereits laufen** und mit dem Funkgerät verbunden sein.\n- **Sein IP-Server muss aktiviert sein.** Nur darüber spricht Rig Control mit anderen Programmen.\n- **Port** ist 7809, sofern du ihn nicht in den Einstellungen des IP-Servers geändert hast.\n- **Von einem anderen Rechner aus**: Stelle sicher, dass deine Firewall die Verbindung durchlässt.\n\nDieser Eintrag wurde anhand veröffentlichter Beschreibungen des HRD-Protokolls geschrieben und nicht mit HRD getestet. Wenn er nur halb funktioniert, ist das eine Meldung wert.',
			'settings.station.n3fjpTroubleshootingTitle' => 'Wenn die App sich nicht verbinden kann',
			'settings.station.n3fjpTroubleshooting' => 'Die Verbindung geht zu **einem N3FJP-Logprogramm auf deinem Computer**, nicht direkt zum Funkgerät – N3FJP spricht mit dem Funkgerät.\n\n- **Die API des Programms muss eingeschaltet sein**: Settings → Application Program Interface, dort **TCP API Enabled** ankreuzen.\n- **Port** ist 1100, sofern du ihn dort nicht geändert hast.\n- **In N3FJP muss eine Funkgerät-Schnittstelle eingerichtet sein**, damit es dem Funkgerät folgen oder es abstimmen kann. Ohne sie meldet es nur, was in sein Eingabefenster getippt wird.\n- N3FJP meldet nur Band, Modus und Frequenz: keine Leistung, keinen Sendestatus.\n\nDieser Eintrag wurde anhand der veröffentlichten API von N3FJP geschrieben und nicht mit N3FJP getestet. Wenn er nur halb funktioniert, ist das eine Meldung wert.',
			'settings.station.commanderTroubleshootingTitle' => 'Wenn die App sich nicht verbinden kann',
			'settings.station.commanderTroubleshooting' => 'Die Verbindung geht zu **DXLab Commander auf deinem Computer**, nicht direkt zum Funkgerät – Commander spricht mit dem Funkgerät.\n\n- **Commander muss bereits laufen** und mit dem Funkgerät verbunden sein.\n- **Sein Netzwerkdienst muss eingeschaltet sein**: die Schaltfläche **Net Serv** im Radio-Panel des Configuration-Fensters von Commander.\n- **Port** ist 52002, der dritte Port des Blocks, der am **Base Port** von Net Serv beginnt (52000, sofern du ihn nicht geändert hast).\n- **Von einem anderen Rechner aus**: Stelle sicher, dass deine Firewall die Verbindung durchlässt.\n\nDieser Eintrag wurde anhand der veröffentlichten TCP-Nachrichten von Commander geschrieben und nicht mit Commander getestet. Wenn er nur halb funktioniert, ist das eine Meldung wert.',
			'settings.station.ic705TroubleshootingTitle' => 'Wenn das Funkgerät nie antwortet',
			'settings.station.ic705Troubleshooting' => 'Das Funkgerät hat nur eine **einzige** Fernsteuerungssitzung. Wird die Anmeldung ignoriert, ist sie fast immer schon anderweitig belegt.\n\n- **Schließe alle anderen Clients.** Ist wfview oder RS-BA1 mit demselben Funkgerät verbunden, belegt es diese eine Sitzung, und die Anmeldung hier wird so lange einfach ignoriert.\n- **Prüfe die Netzwerkeinstellungen des Funkgeräts.** WLAN muss eingeschaltet sein, das Funkgerät muss im selben Netzwerk sein, und seine Fernsteuerungsfunktion (Network) muss aktiviert sein.\n- **Die Ports müssen passen**: zu Control Port und Serial Port (UDP) des Funkgeräts oder zu den Ports, die dorthin weitergeleitet werden. Bei einem falschen Port kommt keine Antwort, genau wie bei einem ausgeschalteten Funkgerät.\n- **Schalte das WLAN des Funkgeräts aus und wieder ein**, wenn es weiter hängt. Das löst zuverlässig eine Sitzung, die am Funkgerät hängen geblieben ist.\n\nEin **falsches Passwort wird ausdrücklich abgelehnt** und nicht einfach ignoriert. Wenn du hier gelandet bist und keine Meldung „abgelehnt“ bekommen hast, liegt es nicht am Passwort.',
			'settings.station.icomLanTroubleshooting' => 'Das Funkgerät hat nur eine **einzige** Fernsteuerungssitzung. Wird die Anmeldung ignoriert, ist sie fast immer schon anderweitig belegt.\n\n- **Schließe alle anderen Clients.** Ist wfview, RS-BA1 oder Icoms Remote Utility mit demselben Funkgerät verbunden, belegt es diese eine Sitzung, und die Anmeldung hier wird so lange einfach ignoriert.\n- **Prüfe die Netzwerkeinstellungen des Funkgeräts.** Sein LAN-Port muss mit demselben Netzwerk verbunden sein wie dieses Gerät, **Network Control** muss eingeschaltet sein, und Benutzername und Passwort müssen am Funkgerät als Netzwerkbenutzer eingerichtet sein.\n- **Die Ports müssen passen**: zu Control Port und Serial Port (UDP) des Funkgeräts oder zu den Ports, die dorthin weitergeleitet werden. Bei einem falschen Port kommt keine Antwort, genau wie bei einem ausgeschalteten Funkgerät.\n- **Wenn es sich verbindet, aber nie antwortet**, muss die CI-V-Adresse hier mit dem Menü CI-V ADDRESS des Funkgeräts übereinstimmen. Dieser Eintrag ist mit der Werksadresse des Modells vorbelegt.\n- **Schalte das Funkgerät aus und wieder ein**, wenn es weiter hängt.',
			'settings.station.statusStale' => 'Reagiert nicht',
			_ => null,
		} ?? switch (path) {
			'settings.station.statusDisconnected' => 'Nicht verbunden',
			'settings.station.statusConnecting' => 'Verbinde…',
			'settings.station.statusDisconnecting' => 'Trenne…',
			'settings.station.statusError' => 'Verbindung fehlgeschlagen',
			'settings.station.currentRadioSettings' => 'Aktuelle Funkgerät-Einstellungen',
			'settings.station.antennaBands' => 'Bänder',
			'settings.station.antennaType' => 'Antennentyp',
			'settings.station.antennaTypeRequired' => 'Wähle einen Antennentyp',
			'settings.station.antennaTypes.dipole' => 'Dipol',
			'settings.station.antennaTypes.vertical' => 'Vertikal',
			'settings.station.antennaTypes.yagiBeam' => 'Yagi / Beam',
			'settings.station.antennaTypes.loop' => 'Loop',
			'settings.station.antennaTypes.longWire' => 'Langdraht / EFHW',
			'settings.station.antennaTypes.otherType' => 'Andere',
			'settings.station.keyType' => 'Morsetastentyp',
			'settings.station.keyTypeRequired' => 'Wähle einen Morsetastentyp',
			'settings.station.keyTypes.straight' => 'Handtaste',
			'settings.station.keyTypes.sideswiper' => 'Sideswiper',
			'settings.station.keyTypes.bug' => 'Bug (mechanischer Halbautomat)',
			'settings.station.keyTypes.fullyAutomatic' => 'Vollautomatischer Keyer',
			'settings.station.keyTypes.singlePaddle' => 'Einhebel-Paddle',
			'settings.station.keyTypes.dualPaddle' => 'Zweihebel-Paddle',
			'settings.station.keyTypes.computerDriven' => 'Computergesteuert',
			'settings.station.keyTypes.otherType' => 'Andere',
			'settings.station.softwareIntermediaries' => 'Zwischengeschaltete Software',
			'settings.station.otherBrands' => 'Andere Marken',
			'settings.station.otherEquipment' => 'Weitere Stationsgeräte (Antennen, Morsetasten usw.)',
			'settings.station.developmentTools' => 'Entwicklerwerkzeuge',
			'settings.station.newAntenna' => 'Neue Antenne',
			'settings.station.newKey' => 'Neue Morsetaste',
			'settings.station.newKeyer' => 'WinKeyer (K1EL oder kompatibel)',
			'settings.station.newMidiController' => 'MIDI-Controller',
			'settings.station.newGpsReceiver' => 'GPS-Empfänger (USB, seriell oder Netzwerk)',
			'settings.station.newGpsd' => 'gpsd (GPS-Daemon)',
			'settings.station.midi.name' => 'Name',
			'settings.station.midi.device' => 'Gerät',
			'settings.station.midi.deviceNone' => 'Wähle ein Gerät',
			'settings.station.midi.deviceMissing' => ({required Object name}) => '${name} (nicht verbunden)',
			'settings.station.midi.statusConnected' => 'Verbunden',
			'settings.station.midi.statusWaiting' => 'Nicht verbunden – schließe es an oder schalte es ein',
			'settings.station.midi.statusNoDevice' => 'Wähle, welches Gerät dieser Controller ist',
			'settings.station.midi.statusUnavailable' => 'MIDI ist auf diesem Gerät nicht verfügbar',
			'settings.station.midi.statusFailed' => ({required Object message}) => 'Konnte nicht geöffnet werden: ${message}',
			'settings.station.midi.lastMessage' => 'Letzte Nachricht',
			'settings.station.midi.lastNone' => 'Bewege ein Bedienelement, um zu sehen, was es sendet',
			'settings.station.midi.notMapped' => 'nicht zugeordnet',
			'settings.station.midi.shortcut' => ({required Object command}) => 'Tastenkürzel ${command}',
			'settings.station.midi.sectionRadioA' => 'Funkgerät A',
			'settings.station.midi.sectionRadioB' => 'Funkgerät B',
			'settings.station.midi.radioBNeedsSo2r' => 'Die Bedienelemente für Funkgerät B wirken nur, solange SO2R eingeschaltet ist.',
			'settings.station.midi.sectionKeying' => 'Nachrichten',
			'settings.station.midi.learn' => 'Lernen',
			'settings.station.midi.learning' => 'Bewege ein Bedienelement…',
			'settings.station.midi.clear' => 'Löschen',
			'settings.station.midi.unmapped' => '—',
			'settings.station.midi.needsButton' => 'Braucht einen Taster oder ein Pad – probiere ein anderes',
			'settings.station.midi.needsEncoder' => 'Braucht einen Drehregler, der CC sendet – probiere einen anderen',
			'settings.station.midi.needsFader' => 'Braucht einen Dreh- oder Schieberegler – probiere einen anderen',
			'settings.station.midi.coding' => 'Kodierung',
			'settings.station.midi.codings.relative' => 'Relativ (automatisch)',
			'settings.station.midi.codings.twos' => 'Relativ (Zweierkomplement)',
			'settings.station.midi.codings.offset64' => 'Relativ (Offset 64)',
			'settings.station.midi.codings.sign' => 'Relativ (Vorzeichenbit)',
			'settings.station.midi.codings.absolute' => 'Absoluter Drehregler',
			'settings.station.midi.step' => 'Schrittweite',
			'settings.station.midi.stepCw' => 'CW-Schrittweite',
			'settings.station.midi.pttHold' => 'Halten',
			'settings.station.midi.pttToggle' => 'Umschalten',
			'settings.station.midi.pttMode' => 'PTT-Modus',
			'settings.station.midi.settingsFor' => ({required Object target}) => 'Einstellungen für ${target}',
			'settings.station.midi.control.cc' => ({required Object number, required Object channel}) => 'CC ${number} · Kan. ${channel}',
			'settings.station.midi.control.note' => ({required Object number, required Object channel}) => 'Note ${number} · Kan. ${channel}',
			'settings.station.midi.control.pb' => ({required Object channel}) => 'Pitchbend · Kan. ${channel}',
			'settings.station.midi.targets.vfoCoarse' => 'VFO grob',
			'settings.station.midi.targets.vfoFine' => 'VFO fein',
			'settings.station.midi.targets.ptt' => 'PTT',
			'settings.station.midi.targets.power' => 'Leistung',
			'settings.station.midi.targets.wpm' => 'Keyer-Geschwindigkeit',
			'settings.station.midi.targets.bandUp' => 'Band hoch',
			'settings.station.midi.targets.bandDown' => 'Band runter',
			'settings.station.midi.targets.modeNext' => 'Nächster Modus',
			'settings.station.midi.targets.passbandLow' => 'Untere Passband-Grenze',
			'settings.station.midi.targets.passbandHigh' => 'Obere Passband-Grenze',
			'settings.station.midi.targets.afGain' => 'AF Gain',
			'settings.station.midi.targets.rfGain' => 'RF Gain',
			'settings.station.midi.targets.mute' => 'Stummschalten',
			'settings.station.midi.targets.message' => ({required Object n}) => 'Nachricht ${n}',
			'settings.station.midi.targets.stop' => 'Senden stoppen',
			'settings.station.midi.ignored.noRadio' => 'kein Funkgerät',
			'settings.station.midi.ignored.so2rOff' => 'SO2R ist aus',
			'settings.station.midi.ignored.dataMode' => 'in einem Digital-Modus wird nicht abgestimmt',
			'settings.station.midi.ignored.noPtt' => 'dieses Funkgerät hat keine PTT, die die App tasten kann',
			'settings.station.midi.ignored.notPhone' => 'PTT tastet nur in Phone-Modi',
			'settings.station.midi.ignored.keyedElsewhere' => 'bereits von anderswo getastet – nicht angerührt',
			'settings.station.midi.ignored.unsupported' => 'das Funkgerät meldet es nicht',
			'settings.station.midi.ignored.noMovement' => 'keine Bewegung',
			'settings.station.midi.ignored.muteNeedsAf' => 'dieses Funkgerät schaltet über AF Gain stumm – bewege zuerst einmal das Bedienelement für AF Gain',
			'settings.station.keyViaRadio' => ({required Object radio}) => 'CAT-Keyer in ${radio}',
			'settings.station.keyOnDevice' => ({required Object device}) => 'Morsetaste an ${device}',
			'settings.station.trackStationInfo' => 'Stationsinfo für jedes QSO erfassen',
			'settings.station.includeStationInfoInAdif' => 'In ADIF-Exporte aufnehmen',
			'settings.station.whatToTrack' => 'Was erfassen?',
			'settings.station.trackFieldRig' => 'Transceiver',
			'settings.station.trackFieldPower' => 'Leistung',
			'settings.station.watts' => 'Watt',
			'settings.station.trackFieldAntenna' => 'Antenne',
			'settings.station.trackFieldKey' => 'Morsetaste',
			'settings.station.placeholderConnectDelay' => 'Verbindungsverzögerung (ms)',
			'settings.station.placeholderConnectDelayDescription' => 'Wie lange der simulierte Handshake dauert. Leer oder 0 verbindet sofort.',
			'settings.station.placeholderDropAfter' => 'Trennen nach (Sekunden)',
			'settings.station.placeholderDropAfterDescription' => 'Schließt die Verbindung von selbst, um das Wiederverbinden zu testen. Leer oder 0 trennt nie.',
			'settings.station.placeholderFailConnect' => 'Verbindung immer fehlschlagen lassen',
			'settings.station.placeholderConnectFailure' => 'Dieses Gerät wurde angewiesen, die Verbindung abzulehnen',
			'settings.station.placeholderFreq' => 'Frequenz (kHz)',
			'settings.station.placeholderFreqDescription' => 'Wo dieses Funkgerät startet. Danach meldet es zurück, worauf die App es abstimmt.',
			'settings.station.placeholderMode' => 'Modus',
			'settings.station.placeholderModeDescription' => 'Der Modus, in dem dieses Funkgerät startet, z.B. USB, CW, FT8.',
			'settings.station.placeholderPower' => 'Leistung (Watt)',
			'settings.station.placeholderPurpose' => 'Verwende dieses Funkgerät, um im Log festzuhalten, welches Gerät du benutzt',
			'settings.station.placeholderReplyDelay' => 'Antwortverzögerung (ms)',
			'settings.station.placeholderReplyDelayDescription' => 'Wie lange dieses Funkgerät braucht, um eine Änderung zurückzumelden. Leer oder 0 antwortet sofort.',
			'settings.station.cwKeyerField' => 'CAT-CW-Keyer',
			'settings.station.cwKeyerFieldDescription' => 'Ob dieses Funkgerät CW aus Text über CAT tastet. Aus bei einem Funkgerät, das die App nicht kennt.',
			'settings.station.voiceMemories' => 'Sprachspeicher',
			'settings.station.voiceMemoriesDescription' => 'Wie viele Sprachspeicher das Funkgerät über CAT abspielt. 0 für keine.',
			'settings.station.voiceMemoriesInvalid' => 'Eine ganze Zahl, 0 oder mehr',
			'settings.station.provides' => 'Bietet',
			'settings.station.providesScope' => 'Bandscope',
			'settings.station.providesKeyer' => 'CW-Keyer',
			'settings.station.providesVoice' => 'Voice-Keyer',
			'settings.station.providesSwitch' => 'Antennenumschalter',
			'settings.station.providesRotator' => 'Rotor',
			'settings.station.providesAudioMixer' => 'Audio-Mixer',
			'settings.station.providesSo2rController' => 'SO2R-Controller',
			'settings.station.providesAntenna' => 'Antenne',
			'settings.station.providesKey' => 'Morsetaste',
			'settings.station.yaesuMeterCapture' => 'Messwerte aufzeichnen',
			'settings.station.yaesuBinaryMeterCaptureDescription' => 'Liest beim Senden das Instrument für die Ausgangsleistung und das High-SWR-Flag des Funkgeräts aus und schreibt die Rohwerte ins Log. Dient zum Erstellen der Skala, die Yaesu nicht veröffentlicht – die Werte werden nicht als Instrumente angezeigt.',
			'settings.station.kenwoodMeterCaptureDescription' => 'Liest beim Empfangen das S-Meter des Funkgeräts und beim Senden seine Instrumente für Leistung, SWR, COMP und ALC aus und schreibt die Rohwerte ins Log. Dient zum Erstellen der Skalen, die Kenwood nicht veröffentlicht.',
			'settings.station.yaesuMeterCaptureDescription' => 'Liest beim Senden die PO-, SWR- und ALC-Instrumente des Funkgeräts aus und schreibt die Rohwerte ins Log. Dient zum Erstellen der Skala, die Yaesu nicht veröffentlicht – die Werte werden nicht als Instrumente angezeigt.',
			'settings.station.telemetryInterval' => 'Intervall für Messwerte (ms)',
			'settings.station.telemetryIntervalDescription' => 'Wie oft die Instrumente des Funkgeräts beim Senden ausgelesen werden. Lass das Feld leer für das schnellste Intervall, das diese Verbindung schafft, bis zu 200 ms.',
			'settings.station.telemetryIntervalInvalid' => ({required Object min, required Object max}) => 'Eine ganze Zahl in Millisekunden, ${min} bis ${max}',
			'settings.station.pollInterval' => 'Abfrageintervall im Leerlauf (ms)',
			'settings.station.pollIntervalDescription' => ({required Object fallback}) => 'Wie oft das Funkgerät nach Frequenz und Modus gefragt wird, solange sich keines davon ändert. Lass das Feld leer für ${fallback} ms.',
			'settings.station.pollIntervalInvalid' => ({required Object min, required Object max}) => 'Eine ganze Zahl in Millisekunden, ${min} bis ${max}',
			'settings.station.ratedPower' => 'Nennleistung (W)',
			'settings.station.ratedPowerDescription' => 'Was dieses Funkgerät bei voller Ansteuerung abgibt. Sein SDR-Programm stellt die Leistung als Anteil davon ein. Lass das Feld leer für 100 W.',
			'settings.station.ratedPowerInvalid' => ({required Object max}) => 'Eine ganze Zahl in Watt, 1 bis ${max}',
			'settings.station.advancedSettings' => 'Erweiterte Einstellungen',
			'settings.station.placeholderSwr' => 'SWR-Wert',
			'settings.station.placeholderSwrDescription' => 'Was dieses Funkgerät beim Senden auf seinem SWR-Instrument meldet. Über 1,8 warnt das Panel.',
			'settings.station.placeholderSwrInvalid' => 'Eine Zahl, 1 oder mehr',
			'settings.station.keyerNone' => 'Keiner',
			'settings.station.cwDialect' => 'CW-Tastungsdialekt',
			'settings.station.cwDialectDescription' => 'Welche Form des KY-Befehls dieses Funkgerät erwartet. „Keiner“ bedeutet keine CW-Tastung über CAT.',
			'settings.station.cwDialectKenwood' => 'Kenwood (KY, auf 24 aufgefüllt)',
			'settings.station.cwDialectElecraft' => 'Elecraft (KY-Text)',
			'settings.station.voiceDialect' => 'Voice-Keyer-Dialekt',
			'settings.station.voiceDialectDescription' => 'Wie dieses Funkgerät seine Sprachspeicher über CAT abspielt. „Keiner“ bedeutet keine Sprachspeicher über CAT. Mit Dialekt, aber ohne Anzahl gilt die Standardanzahl des Dialekts.',
			'settings.station.voiceDialectPb' => 'Kenwood (PB, wie TS-590)',
			'settings.station.voiceDialectK4' => 'Elecraft K4 (PB und DA)',
			'settings.station.voiceDialectKx' => 'Elecraft KX2/KX3 (Tastendrücke)',
			'settings.station.voiceDialectK3' => 'Elecraft K3/K3S mit KDVR3 (Tastendrücke)',
			'settings.station.placeholderDiagnostic' => 'Simuliert',
			'settings.station.placeholderWholeNumberInvalid' => 'Muss eine ganze Zahl sein, 0 oder mehr',
			'settings.station.placeholderFreqInvalid' => 'Muss eine Frequenz in kHz sein, größer als null',
			'settings.station.placeholderModeInvalid' => 'Muss ein Modusname sein, z.B. USB, CW, FT8',
			'settings.station.simulatedSwitchAntennas' => 'Antennen',
			'settings.station.simulatedSwitchRadios' => 'Funkgeräte-Ports',
			'settings.station.simulatedSwitchCountInvalid' => ({required Object min, required Object max}) => 'Eine ganze Zahl, ${min} bis ${max}',
			'settings.station.switchLayout' => 'Anordnung',
			'settings.station.switchLayoutDescription' => 'An welcher Seite des Umschalters deine Funkgeräte angeschlossen sind.',
			'settings.station.switchLayoutRequired' => 'Wähle, wie der Umschalter verkabelt ist',
			'settings.station.switchCommandRefused' => ({required Object command, required Object code}) => 'Der Umschalter hat „${command}“ abgelehnt (Fehler ${code})',
			'settings.station.switchBusyTransmitting' => 'Dieser Port sendet – Antenne nicht umgeschaltet',
			'settings.station.switchNoAntenna' => 'Keine',
			'settings.station.switchLayoutSides' => ({required Object antennas, required Object radios}) => '${antennas} Antennen, ${radios} Funkgeräte',
			'settings.station.switchLayoutSidesOneRadio' => ({required Object antennas}) => '${antennas} Antennen, 1 Funkgerät',
			'settings.station.switchLayoutSidesOneAntenna' => ({required Object radios}) => '1 Antenne, ${radios} Funkgeräte',
			'settings.station.switchCommonPort' => 'Gemeinsam',
			'settings.station.dcnAddress' => 'Geräteadresse',
			'settings.station.dcnAddressDescription' => 'Die an den DIP-Schaltern des Moduls eingestellte Adresse. Ein Koax-Relaismodul ist ab Werk auf 2 eingestellt.',
			'settings.station.dcnAddressRequired' => 'Muss eine Geräteadresse von 1 bis 99 sein',
			'settings.station.switchPortLabel' => ({required Object port}) => 'Port ${port}',
			'settings.station.switchPortAutoHint' => 'folgt den Banddaten',
			'settings.station.switchPortTransmittingHint' => 'sendet – jetzt nicht umschaltbar',
			'settings.station.switchCurrentStateHeader' => 'Aktueller Zustand',
			'settings.station.switchCurrentStateDescription' => 'An welcher Antenne jeder Funkgeräte-Port gerade hängt. Änderungen wirken sofort.',
			'settings.station.switchWiringHeader' => 'Verkabelung',
			'settings.station.switchWiringDescription' => 'Benenne jeden Antennen-Port so, wie du ihn kennst, und wähle, welche deiner Antennen daran hängt.',
			'settings.station.switchPortNamePlaceholder' => 'Dein Name dafür',
			'settings.station.switchPortAntenna' => 'Antenne',
			'settings.station.switchPortInhibitedHint' => 'Senden gesperrt',
			'settings.station.rotatorAxes' => 'Achsen',
			'settings.station.rotatorAxesDescription' => 'Ob der Rotor nur im Azimut dreht oder auch in der Elevation (ein G-5500 oder ähnlich).',
			'settings.station.rotatorAxesAzimuth' => 'Nur Azimut',
			'settings.station.rotatorAxesAzimuthElevation' => 'Azimut und Elevation',
			'settings.station.rotatorAzimuthOffset' => 'Azimut-Offset',
			'settings.station.rotatorAzimuthOffsetDescription' => 'Grad, die zum Messwert des Steuergeräts addiert werden, wenn dessen Null nicht geografisch Nord ist. Drehungen werden entsprechend korrigiert.',
			'settings.station.rotatorElevationOffset' => 'Elevations-Offset',
			'settings.station.rotatorAzimuthMin' => 'Kleinster Azimut',
			'settings.station.rotatorAzimuthMax' => 'Größter Azimut',
			'settings.station.rotatorAzimuthMaxDescription' => 'In den Gradwerten des Steuergeräts selbst. Über 360 bei einem Rotor mit Überlappung, der dann den kürzeren Weg nimmt.',
			'settings.station.rotatorElevationMin' => 'Kleinste Elevation',
			'settings.station.rotatorElevationMax' => 'Größte Elevation',
			'settings.station.rotatorElevationMaxDescription' => 'In den Gradwerten des Steuergeräts selbst. Über 90 bei einem Rotor, der über Kopf dreht.',
			'settings.station.rotatorDegreesInvalid' => ({required Object min, required Object max}) => 'Ganze Grad, ${min} bis ${max}',
			'settings.station.rotatorLimitsInvalid' => 'Die untere Grenze muss unter der oberen liegen',
			'settings.station.rotatorPollInterval' => 'Abfrageintervall (ms)',
			'settings.station.rotatorPollIntervalDescription' => ({required Object fallback}) => 'Wie oft der Rotor gefragt wird, wohin er zeigt. Lass das Feld leer für ${fallback} ms.',
			'settings.station.rotatorAxesRequired' => 'Wähle, um welche Achsen der Rotor dreht',
			'settings.station.rotatorRefused' => 'Das Steuergerät hat einen Befehl abgelehnt. Prüfe, ob es auf GS-232-Modus eingestellt ist.',
			'settings.station.buddihexStuck' => 'Der Mast ist stehen geblieben, bevor er die zuletzt angefahrene Richtung erreicht hat. Prüfe, ob etwas im Weg ist, und drehe ihn dann um mehr als 5° aus seiner jetzigen Stellung, um diese Meldung zu löschen.',
			'settings.station.buddihexCompassMissing' => 'Das Steuergerät des Rotors findet seinen Kompass nicht. Prüfe die Verkabelung des Kompasses zur Steuerplatine.',
			'settings.station.buddihexCompassNotReady' => 'Der Kompass des Rotors ist noch nicht bereit. Schalte das Steuergerät aus und wieder ein, wenn das nicht von selbst verschwindet.',
			'settings.station.buddihexCompassCalibration' => 'Der Kompass des Rotors hat beim Start des Steuergeräts seine Kalibrierungsprüfung nicht bestanden. Schalte das Steuergerät aus und wieder ein, um ihn erneut zu prüfen.',
			'settings.station.buddihexFault' => 'Das Steuergerät des Rotors meldet einen Fehler an seinem Kompass.',
			'settings.station.buddihexTroubleshooting' => 'Das Steuergerät des BuddiHex-Rotors antwortet über WLAN auf UDP-Port 4210:\n\n- **In seinem eigenen WLAN**, das es aufspannt, bis es eingerichtet ist (es heißt ESP- und sechs Buchstaben und Ziffern), hat es die Adresse 192.168.4.1. Verbinde dieses Gerät zuerst mit diesem Netzwerk.\n- **In deinem WLAN**, sobald du es auf der Webseite des Steuergeräts eingetragen hast, verwendest du die Adresse, die dein Router ihm gegeben hat: In dessen Geräteliste heißt das Steuergerät ESP- und dieselben sechs Buchstaben und Ziffern.\n- **Kalibriere seine Richtung nach jedem Einschalten**: Richte die Antenne auf geografisch Nord aus und drücke dann Calibrate North auf der Webseite des Steuergeräts. Beim Ausschalten vergisst es die Kalibrierung, und bis zur nächsten meldet es die magnetische Richtung des Kompasses.\n- **Auf einem Mac, iPhone oder iPad** braucht Ham2K Power Logger Zugriff auf das lokale Netzwerk (Einstellungen → Datenschutz & Sicherheit → Lokales Netzwerk).',
			'settings.station.rotctldRefused' => ({required Object code}) => 'rotctld hat den Befehl abgelehnt (Hamlib-Fehler ${code}).',
			'settings.station.rotctldReadFailed' => ({required Object code}) => 'rotctld konnte nicht auslesen, wohin der Rotor zeigt (Hamlib-Fehler ${code}).',
			'settings.station.rotctldPastLimits' => ({required Object code}) => 'rotctld hat diese Richtung abgelehnt, weil sie außerhalb der Grenzen des Rotors liegt (Hamlib-Fehler ${code}). Prüfe die Grenzen, mit denen rotctld gestartet wurde.',
			'settings.station.rotctldTimedOut' => ({required Object code}) => 'rotctld hat keine Antwort vom Rotor bekommen (Hamlib-Fehler ${code}). Prüfe die Verbindung des Rotors zu dem Computer, auf dem rotctld läuft.',
			'settings.station.rotctldUnreadable' => 'Auf diesem Port antwortet etwas, aber nicht so, wie rotctld es tut. Prüfe Host und Port.',
			'settings.station.rotctldTroubleshooting' => 'Die Verbindung geht zu einem **rotctld-Daemon, den du selbst betreibst**, nicht direkt zum Rotor – das Hamlib-Backend spricht mit dem Steuergerät und unterstützt die meisten davon.\n\n- **Der Daemon muss bereits laufen**, z.B. `rotctld -m 601 -r /dev/ttyUSB0` für einen GS-232A. Die Modellnummer deines Steuergeräts findest du mit `rotctl -l`.\n- **Von einem anderen Rechner aus**: Gib Port 4533 in der Firewall jenes Rechners frei. rotctld lauscht auf allen Adressen, sofern es nicht mit `-T` gestartet wurde.\n- **Port** ist 4533, sofern du den Daemon nicht mit `-t` gestartet hast.\n- **PstRotator** antwortet ebenfalls, wenn dort **Gpredict** als Tracker ausgewählt und Tracking eingeschaltet ist.\n- Gedreht wird nur bis zu den Grenzen, die rotctld durchsetzt und selbst meldet – lege sie beim Start mit `-C min_az=…,max_az=…` fest. Die Offsets hier sind für ein Steuergerät, dessen Null nicht geografisch Nord ist.',
			'settings.station.connectionRouted' => ({required Object port, required Object antenna}) => '${port}: ${antenna}',
			'settings.station.connectionDevices' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} Gerät', other: '${count} Geräte', ), 
			'settings.station.gpsFix' => ({required Object grid, required Object satellites}) => '${grid} · ${satellites}',
			'settings.station.gpsSearching' => 'Suche nach Satelliten',
			'settings.station.gpsSearchingWith' => ({required Object satellites}) => 'Suche · ${satellites}',
			'settings.station.gpsSatellites' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} Satellit', other: '${count} Satelliten', ), 
			'settings.station.everywareUser' => 'Benutzer',
			'settings.station.everywareUserDescription' => 'Nur, wenn der Server eine Anmeldung verlangt. Sonst lass das Feld leer.',
			'settings.station.everywarePassword' => 'Passwort',
			'settings.station.everywareNeedsLogin' => 'Dieser Server verlangt Benutzer und Passwort.',
			'settings.station.everywareLoginRefused' => 'Der Server hat diesen Benutzer und dieses Passwort abgelehnt.',
			'settings.station.everywareServerOffline' => 'Verbinde zuerst den zugehörigen Everyware-Server.',
			'settings.station.everywareRotorUnreachable' => 'Der Server kann das Steuergerät dieses Rotors nicht erreichen.',
			'settings.station.everywareDeviceGone' => 'Der Server hat dieses Gerät nicht mehr.',
			'settings.station.everywareNoDirectionOpen' => 'Jede Richtung ist durch einen anderen Umschalter gesperrt.',
			'settings.station.everywarePositionLocked' => ({required Object position}) => '${position} ist durch einen anderen Umschalter gesperrt.',
			'settings.station.everywareDevicesHeader' => 'Geräte',
			'settings.station.everywareDevicesDescription' => 'Jedes eingeschaltete Gerät wird zu einem eigenen Stationsgerät, in dieser Liste und in jedem Panel. Ausschalten entfernt es wieder.',
			'settings.station.everywareDevicesDisconnected' => 'Verbinde dich, um die Rotoren und Umschalter dieses Servers zu sehen.',
			'settings.station.everywareDevicesLastSeen' => 'Nicht verbunden: Diese Geräte hatte der Server bei der letzten Verbindung.',
			'settings.station.everywareKindRotor' => 'Rotor',
			'settings.station.everywareKindSwitch' => 'Umschalter',
			'settings.station.everywareKindMap' => 'Richtungsumschalter',
			'settings.station.everywareKindBand' => 'Bandumschalter',
			'settings.station.everywareKindBank' => 'Ein/Aus-Schalterbank, noch nicht unterstützt',
			'settings.station.everywareKindStack' => 'Stack, noch nicht unterstützt',
			'settings.station.everywareFollowHeader' => 'Automatische Umschaltung',
			'settings.station.everywareFollowRadio' => 'Folgt',
			'settings.station.everywareFollowRadioA' => 'Funkgerät A',
			'settings.station.everywareFollowRadioB' => 'Funkgerät B (SO2R)',
			'settings.station.everywareFollowBand' => 'Dem Band des Funkgeräts folgen',
			'settings.station.everywareFollowBandDescription' => 'Wählt die Position, die die Frequenz des Hauptfunkgeräts abdeckt, sobald diese sich ändert. Andere, die die Station mitbenutzen, sehen die Umschaltung ebenfalls.',
			'settings.station.everywareFollowBearing' => 'Auf die gerade gearbeitete Station ausrichten',
			'settings.station.everywareFollowBearingDescription' => 'Wählt die Richtung, die der Station im Rufzeichenfeld am nächsten liegt, sobald diese sich ändert. Andere, die die Station mitbenutzen, sehen die Umschaltung ebenfalls.',
			'settings.station.everywareTroubleshooting' => 'Hier wird eine Verbindung zu einem **GH-Everyware-Server** hergestellt, dem Programm, das die Green-Heron-Rotoren und -Umschalter einer Station über das Netzwerk freigibt.\n\n- **Port** ist 17220, sofern der Server nicht auf einem anderen eingerichtet wurde. Von außerhalb des Stationsnetzwerks muss der Router diesen Port an den Computer des Servers weiterleiten.\n- **Benutzer und Passwort** nur, wenn am Server die Benutzerauthentifizierung eingeschaltet ist. Lass sonst beide leer.\n- **Der Server nimmt nur eine begrenzte Zahl von Clients an**, vier, sofern nicht anders eingestellt. Wenn er voll ist, schließe einen anderen Client und verbinde erneut.\n- Sobald die Verbindung steht, hake unter **Geräte** die Rotoren und Umschalter an, die du haben möchtest. Jeder wird zu einem eigenen Gerät, in dieser Liste und in jedem Panel.\n- **Andere Operatoren können die Station mitbenutzen.** Wenn du hier einen Rotor drehst oder eine Antenne umschaltest, gilt das für alle.',
			'settings.station.pstRotatorTroubleshooting' => 'PstRotator antwortet erst, wenn es dafür eingerichtet ist, und bleibt sonst völlig stumm:\n\n- **Schalte UDP Control ein**, im Setup-Menü von PstRotator.\n- **Stelle denselben Port ein**: Communication → UDP Control Port, 12000, sofern nicht geändert. PstRotator antwortet auf dem nächsthöheren Port (12001), der auf diesem Gerät frei sein muss.\n- **Verbinde PstRotator mit seinem Steuergerät.** Vorher antwortet es über UDP gar nicht.\n- **Gib es in der Firewall frei**, auf dem PC, auf dem PstRotator läuft, und auf diesem Gerät, das auf die Antworten lauscht.\n- **Auf einem Mac, iPhone oder iPad** braucht Ham2K Power Logger Zugriff auf das lokale Netzwerk (Einstellungen → Datenschutz & Sicherheit → Lokales Netzwerk).',
			'settings.station.rotatorCurrentStateHeader' => ({required Object position}) => 'Aktueller Zustand: ${position}',
			'settings.station.rotatorDisconnected' => 'nicht verbunden',
			'settings.station.rotatorAzimuthReading' => ({required Object degrees}) => '${degrees}° Azimut',
			'settings.station.rotatorAzimuthReadingShort' => ({required Object degrees}) => '${degrees}° Az',
			'settings.station.rotatorElevationReading' => ({required Object degrees}) => '${degrees}° Elevation',
			'settings.station.rotatorElevationReadingShort' => ({required Object degrees}) => '${degrees}° El',
			'settings.station.rotatorNoReading' => 'Warte, bis das Steuergerät seine Position meldet…',
			'settings.station.rotatorNotResponding' => 'antwortet nicht',
			'settings.station.rotatorHeldAtLimit' => ({required Object heading}) => 'Drehe auf ${heading}, so weit es die Grenzen dieses Rotors erlauben',
			'settings.station.rotatorTargetAzimuth' => 'Auf Azimut drehen',
			'settings.station.rotatorTargetAzimuthShort' => 'Auf Az drehen',
			'settings.station.rotatorTargetElevation' => 'Auf Elevation drehen',
			'settings.station.rotatorTargetElevationShort' => 'Auf El drehen',
			'settings.station.rotatorAzimuthInvalid' => 'Muss zwischen 0 und 360 liegen',
			'settings.station.rotatorElevationInvalid' => 'Muss zwischen 0 und 180 liegen',
			'settings.station.rotatorTurn' => 'Drehen',
			'settings.station.rotatorStop' => 'Stopp',
			'settings.station.amplifierDisconnected' => 'Nicht verbunden',
			'settings.station.amplifierOperate' => 'Operate',
			'settings.station.amplifierStandby' => 'Standby',
			'settings.station.amplifierAntenna' => ({required Object port}) => 'Ant ${port}',
			'settings.station.amplifierLevelLow' => 'Niedrig',
			'settings.station.amplifierLevelMid' => 'Mittel',
			'settings.station.amplifierLevelHigh' => 'Hoch',
			'settings.station.amplifierOnAir' => ({required Object watts, required Object swr}) => '${watts} W, SWR ${swr}',
			'settings.station.amplifierTemperature' => ({required Object degrees}) => '${degrees}°',
			'settings.station.amplifierNoBand' => 'kein Band',
			'settings.station.amplifierAlarmLine' => ({required Object alarm}) => 'Alarm: ${alarm}',
			'settings.station.amplifierModelLine' => ({required Object model, required Object reading}) => '${model}: ${reading}',
			'settings.station.amplifierOff' => 'Aus oder antwortet nicht',
			'settings.station.amplifierWaiting' => 'Warte auf Meldung der Endstufe…',
			'settings.station.amplifierHeldOn' => 'Wird von diesem Computer eingeschaltet gehalten. Solange das so ist, kann ihr eigener Netzschalter sie nicht ausschalten: Verwende „Ausschalten“.',
			'settings.station.amplifierKeyOperate' => 'Operate',
			'settings.station.amplifierKeyStandby' => 'Standby',
			'settings.station.amplifierKeyTune' => 'Abstimmen',
			'settings.station.amplifierKeyAntenna' => 'Antenne',
			'settings.station.amplifierKeyInput' => 'Eingang',
			'settings.station.amplifierKeyLevel' => 'Leistungsstufe',
			'settings.station.amplifierKeyBandDown' => 'Band runter',
			'settings.station.amplifierKeyBandUp' => 'Band hoch',
			'settings.station.amplifierPowerOn' => 'Einschalten',
			'settings.station.amplifierPowerOff' => 'Ausschalten',
			'settings.station.amplifierPowerUnsupported' => 'Über diese Verbindung lässt sich die Endstufe nicht einschalten. Dafür wird die DTR-Leitung am eigenen Port der Endstufe gebraucht, an einem Computer.',
			'settings.station.amplifierPowerFailed' => 'Der Port hat seine DTR-Leitung nicht umgeschaltet.',
			'settings.station.amplifierPowerDisconnected' => 'Nicht verbunden, daher wurde nichts an die Endstufe gesendet.',
			'settings.station.amplifierWarnings.amplifierAlarm' => 'Endstufenalarm',
			'settings.station.amplifierWarnings.noAntenna' => 'Keine Antenne ausgewählt',
			'settings.station.amplifierWarnings.antennaSwr' => 'Hohes SWR an der Antenne',
			'settings.station.amplifierWarnings.noBand' => 'Kein gültiges Band',
			'settings.station.amplifierWarnings.powerLimit' => 'Leistungsgrenze überschritten',
			'settings.station.amplifierWarnings.overheating' => 'Überhitzung',
			'settings.station.amplifierWarnings.tunerUnavailable' => 'Tuner nicht verfügbar',
			'settings.station.amplifierWarnings.tuningWithoutPower' => 'Abstimmung ohne Leistung',
			'settings.station.amplifierWarnings.tunerBypassed' => 'Tuner überbrückt',
			'settings.station.amplifierWarnings.heldByRemote' => 'Aus der Ferne eingeschaltet gehalten',
			'settings.station.amplifierWarnings.combinerOverheating' => 'Combiner überhitzt',
			'settings.station.amplifierWarnings.combinerFault' => 'Combiner-Fehler',
			'settings.station.amplifierWarnings.generic' => 'Warnung',
			'settings.station.amplifierAlarms.swr' => 'SWR über dem Grenzwert',
			'settings.station.amplifierAlarms.protection' => 'Schutzschaltung ausgelöst',
			'settings.station.amplifierAlarms.overdrive' => 'Eingang übersteuert',
			'settings.station.amplifierAlarms.overheating' => 'Überhitzung',
			'settings.station.amplifierAlarms.combinerFault' => 'Combiner-Fehler',
			'settings.station.amplifierAlarms.generic' => 'Ausgelöst',
			'settings.station.configUnreadable' => 'Die gespeicherten Einstellungen dieses Funkgeräts konnten nicht gelesen werden. Öffne seine Einstellungen und gib sie erneut ein, oder entferne es und füge es wieder hinzu.',
			'settings.station.serialUnavailableHere' => 'Serielle Ports sind auf iPhone und iPad nicht verfügbar. Verbinde dieses Funkgerät über Bluetooth oder das Netzwerk.',
			'settings.station.transportUnavailableHere' => 'Die Verbindungsart dieses Funkgeräts ist auf diesem Gerät nicht verfügbar.',
			'settings.station.autoConnectHeld' => 'Diese App hat beim letzten Verbinden mit diesem Funkgerät nicht mehr reagiert, daher hat sie sich diesmal nicht von selbst verbunden. Drücke „Verbinden“, um es erneut zu versuchen.',
			'settings.offlineData.title' => 'Offline-Daten',
			'settings.offlineData.noFiles' => 'Keine Datendateien',
			'settings.offlineData.noFilesDescription' => 'Aktiviere Aktivitäts- oder Abfrage-Erweiterungen, um ihre Offline-Daten hier herunterzuladen.',
			'settings.offlineData.refresh' => 'Aktualisieren',
			'settings.offlineData.refreshing' => 'Aktualisiere…',
			'settings.offlineData.updateAll' => 'Alle aktualisieren',
			'settings.offlineData.updatingAll' => 'Aktualisiere alle Datendateien…',
			'settings.offlineData.neverDownloaded' => 'Nie heruntergeladen',
			'settings.offlineData.updatedJustNow' => 'Gerade eben aktualisiert',
			'settings.offlineData.updatedDaysAgo' => ({required Object days}) => 'Vor ${days} Tg. aktualisiert',
			'settings.offlineData.updatedDaysHoursAgo' => ({required Object days, required Object hours}) => 'Vor ${days} Tg. ${hours} Std. aktualisiert',
			'settings.offlineData.updatedHoursAgo' => ({required Object hours}) => 'Vor ${hours} Std. aktualisiert',
			'settings.offlineData.updatedHoursMinutesAgo' => ({required Object hours, required Object minutes}) => 'Vor ${hours} Std. ${minutes} Min. aktualisiert',
			'settings.offlineData.updatedMinutesAgo' => ({required Object minutes}) => 'Vor ${minutes} Min. aktualisiert',
			'settings.offlineData.lastDownloadRefused' => ({required Object imported, required Object existing}) => 'Der letzte Download enthielt nur ${imported} von ${existing} Einträgen und wurde nicht verwendet. Aktualisiere, um ihn trotzdem zu übernehmen.',
			'settings.offlineData.extensionsSection' => 'Erweiterungen',
			'settings.profiles.notSet' => 'Nicht gesetzt',
			'settings.profiles.personalInfo' => 'Persönliche Daten',
			'settings.profiles.personalInfoNote' => 'Kann in erzeugte Logs aufgenommen werden, wenn es für Einreichungen relevant ist',
			'settings.profiles.name' => 'Name',
			'settings.profiles.email' => 'E-Mail',
			'settings.profiles.club' => 'Club',
			'settings.profiles.arrlSection' => 'ARRL-Sektion',
			'settings.profiles.racSection' => 'RAC-Sektion',
			'settings.profiles.section' => 'Sektion',
			'settings.search.clear' => 'Löschen',
			'settings.search.hint' => 'Einstellungen durchsuchen',
			'settings.developer.developerModeDescription' => 'Aktiviert Entwicklerwarnungen, Debug-Logs und Werkzeuge.',
			'settings.developer.experiments' => 'Experimente',
			'settings.developer.showIdleMetrics' => 'Leerlaufwerte anzeigen',
			'settings.developer.showIdleMetricsDescription' => 'Zeigt in der Statusleiste an, wie viel Leerlauf die Erweiterungs-Engine in der letzten Sekunde hatte. Tippe darauf, um die Mittelwerte über 10 und 60 Sekunden zu sehen.',
			'settings.developer.idleMetricsReadout' => ({required Object percent}) => '${percent}% Leerlauf',
			'settings.developer.idleMetricsAverages' => 'Leerlauf Ø:',
			'settings.developer.idleMetricsWindow' => ({required Object seconds, required Object percent}) => '${seconds}s ${percent}%',
			'settings.developer.experimentsEnabled' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} aktiviert', other: '${count} aktiviert', ), 
			'settings.developer.patchTrack' => 'Code-Push-Zweig',
			'settings.developer.patchTrackDescription' => 'Welchem Over-the-Air-Code-Push-Ring dieses Gerät folgt. Wagemutigere Ringe erhalten Korrekturen früher, dafür weniger getestet. Code-Pushes werden beim nächsten Neustart angewendet.',
			'settings.developer.trackStable' => 'Stabil',
			'settings.developer.trackUnstable' => 'Instabil',
			'settings.developer.trackBleeding' => 'Experimentell',
			'settings.developer.checkingTrack' => ({required Object track}) => 'Überprüfe „${track}“ auf einen Code-Push…',
			'settings.developer.patchDownloaded' => 'Code-Push heruntergeladen – starte die App neu, um ihn anzuwenden.',
			'settings.developer.noNewPatch' => ({required Object track}) => 'Kein neuer Code-Push auf „${track}“.',
			'settings.developer.noPatchInstalled' => 'Kein Code-Push installiert – das Release-Binary läuft.',
			'settings.developer.runningPatch' => ({required Object patch}) => 'Code-Push #${patch} läuft.',
			'settings.developer.deepLinks' => 'Deep-Links',
			'settings.developer.registerUrlSchemes' => 'URL-Schemata registrieren',
			'settings.developer.registerUrlSchemesDescription' => 'Lässt com.ham2k://-Links diese Kopie der App öffnen',
			'settings.developer.registerUrlSchemesDone' => 'Diese Kopie öffnet jetzt com.ham2k://-Links',
			'settings.developer.registerUrlSchemesFailed' => ({required Object error}) => 'URL-Schemata konnten nicht registriert werden: ${error}',
			'settings.developer.diagnostics' => 'Diagnose',
			'settings.developer.importExport' => 'Import / Export',
			'settings.developer.systemInformation' => 'Systeminformationen',
			'settings.developer.appVersion' => 'App-Version',
			'settings.developer.dataFolder' => 'Datenordner',
			'settings.developer.worktree' => 'Worktree',
			'settings.developer.launchedAt' => 'Gestartet',
			'settings.developer.loading' => '(lädt…)',
			'settings.developer.panelLoadFailed' => 'Dieses Einstellungspanel konnte nicht geladen werden.',
			'settings.developer.extDevServer' => 'Erweiterungs-Dev-Server',
			'settings.developer.extensionSettings' => 'Erweiterungseinstellungen',
			'settings.developer.extDevServerDescription' => 'Lädt Erweiterungen von einem Dev-Server in deinem Netzwerk und lädt sie neu, sobald du speicherst.',
			'settings.developer.extDevServerAddress' => 'Serveradresse',
			'settings.developer.extDevServerHint' => '192.168.1.20:8787',
			'settings.developer.extDevServerConnect' => 'Verbinden',
			'settings.developer.extDevServerDisconnect' => 'Trennen',
			'settings.developer.extDevServerConnecting' => 'Verbinde…',
			'settings.developer.extDevServerConnected' => ({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Stellt ${count} Erweiterung bereit: ${keys}', other: 'Stellt ${count} Erweiterungen bereit: ${keys}', ), 
			'settings.developer.extDevServerDisconnected' => 'Nicht verbunden',
			'settings.developer.extDevServerLastReload' => ({required Object key, required Object time}) => 'Zuletzt neu geladen: ${key} um ${time}',
			'settings.developer.extDevServerBuildErrors' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} Erweiterung lässt sich nicht bauen', other: '${count} Erweiterungen lassen sich nicht bauen', ), 
			'settings.developer.extDevServerRefused' => ({required Object reasons}) => 'Nicht vom Server geladen: ${reasons}',
			'settings.developer.extDevLink' => 'Entwicklerwerkzeuge auf diesem Computer',
			'settings.developer.extDevLinkListening' => ({required Object port}) => 'h2kext-dev, im Ordner einer Erweiterung ausgeführt, fragt hier an, sie zu laden (Port ${port}).',
			'settings.developer.extDevLinkStarting' => 'Bereite das Lauschen auf Entwicklerwerkzeuge vor…',
			'settings.developer.extDevLinkUnavailable' => ({required Object ports}) => 'Entwicklerwerkzeuge können diese App nicht erreichen: Die Ports ${ports} sind alle belegt.',
			'settings.developer.extDevLinkPortTaken' => ({required Object port}) => 'Entwicklerwerkzeuge können diese App nicht erreichen: Port ${port} ist belegt.',
			'settings.developer.extDevLinkFailed' => ({required Object error}) => 'Entwicklerwerkzeuge können diese App nicht erreichen: ${error}',
			'settings.developer.extDevLinkConnection' => ({required Object tool, required Object keys}) => '${tool}: ${keys}',
			'settings.developer.extDevLinkTitle' => ({required Object tool}) => 'Erweiterung aus ${tool} ausführen?',
			'settings.developer.extDevLinkBody' => ({required Object tool, required Object keys, required Object dir}) => '${tool} möchte ${keys} aus ${dir} laden und beim Speichern neu laden.',
			'settings.developer.extDevLinkWarning' => 'Sie läuft, bis die App beendet wird, und darf alles, was eine installierte Erweiterung darf. Erlaube das nur, wenn du es selbst gestartet hast.',
			'settings.developer.extDevLinkAllow' => 'Erlauben',
			'settings.developer.extDevLinkDeny' => 'Nicht erlauben',
			'settings.developer.catalog' => 'Erweiterungskatalog',
			'settings.developer.catalogSearchTracks' => 'Zweige für die Katalogsuche',
			'settings.developer.catalogSearchStable' => 'Nur Stabil',
			'settings.developer.catalogSearchUnstable' => 'Instabil oder besser',
			'settings.developer.catalogSearchBleeding' => 'Experimentell oder besser',
			'settings.about.notices' => 'Hinweise & Nachrichten',
			'settings.about.noticesDescription' => 'Ankündigungen und Statusmeldungen',
			'settings.about.releaseNotes' => 'Versionshinweise',
			'settings.about.copiedVersion' => 'Versionsdetails in die Zwischenablage kopiert',
			'settings.about.credits' => 'Danksagungen',
			'settings.about.creditsDescription' => 'Die Leute, die diese App machen',
			'settings.credits.title' => 'Danksagungen',
			'settings.credits.createdBy' => ({required Object callsign}) => 'Erstellt von ${callsign}',
			'settings.credits.openSource' => ({required Object app}) => '${app} ist Open Source',
			'settings.credits.checkOutCode' => 'Schau dir den Quellcode auf GitHub an und trage bei!',
			'settings.credits.teamPoLo' => 'Team PoLo',
			'settings.credits.creator' => 'Urheber & Hauptentwickler',
			'settings.credits.developer' => 'Entwickler',
			'settings.credits.leadSupport' => 'Leiter Support & Dokumentation',
			'settings.credits.moreContributors' => 'Weitere Mitwirkende',
			'settings.credits.codeContributor' => ({required Object contributions}) => 'Code-Mitwirkende: ${contributions}',
			'settings.credits.documentation' => 'Dokumentation',
			'settings.panels.settings' => 'App-Einstellungen',
			'settings.panels.settingsDescription' => 'Richte die App so ein, wie du sie haben willst',
			'settings.panels.commonSettings' => 'Allgemeine Einstellungen',
			'settings.panels.syncDescription' => 'Sichere deine Logs und synchronisiere sie zwischen deinen Geräten',
			'settings.panels.accountsDescription' => 'Anmeldeinformationen für Dienste, Offline-Daten und mehr',
			'settings.panels.extensions' => 'Erweiterungen & Funktionen',
			'settings.panels.extensionsDescription' => 'Aktivitäten, Wettbewerbe, Dashboard-Panels und weitere Funktionen',
			'settings.panels.profilesDescription' => 'Operator-Rufzeichen und Stationsprofil',
			'settings.panels.stationProfiles' => 'Stationsprofile',
			'settings.panels.developerSettings' => 'Entwicklereinstellungen',
			'settings.panels.developerSettingsDescription' => 'Debugging- und Entwicklungswerkzeuge',
			'settings.panels.about' => 'Über',
			'settings.panels.aboutDescription' => 'Version, Danksagungen und rechtliche Informationen',
			'settings.panels.unavailableTitle' => 'Einige Einstellungen sind nicht verfügbar',
			'settings.panels.unavailableText' => 'Die Laufzeitumgebung für Erweiterungen konnte nicht gestartet werden, daher fehlen die von Erweiterungen beigesteuerten Einstellungen.',
			'settings.panels.station' => 'Stationskonfiguration',
			'settings.panels.stationDescription' => 'CAT-Steuerung und weitere Optionen',
			'settings.panels.peers' => 'Andere Geräte',
			'settings.panels.peersDescription' => 'Verbinde dich mit anderen Geräten in der Nähe',
			'settings.showMoreSettings' => 'Weitere Einstellungen anzeigen',
			'settings.gridPrecision' => 'Grid-Genauigkeit',
			'settings.gridPrecisionOpts.six' => '6 Stellen (FN31pr)',
			'settings.gridPrecisionOpts.eight' => '8 Stellen (FN31pr55)',
			'settings.gridPrecisionDescription.six' => '6 Stellen',
			'settings.gridPrecisionDescription.eight' => '8 Stellen',
			'settings.systemLists.currentRadio' => 'Aktuelles Funkgerät',
			'settings.systemLists.radioForPosition' => ({required Object position}) => 'Funkgerät für Position ${position}',
			'settings.systemLists.currentRadioPhrase' => 'das konfigurierte Hauptfunkgerät',
			'settings.systemLists.radioForPositionPhrase' => ({required Object position}) => 'das für Position ${position} gewählte Funkgerät',
			'commands.enableSyncFirst' => 'Aktiviere zuerst die Synchronisierung in den Einstellungen.',
			'commands.fullResyncStarted' => 'Vollständige Neusynchronisierung gestartet – lokale Daten wurden vorher gesichert.',
			'commands.noDataFilesMatched' => ({required Object target}) => 'Keine Datendateien passen zu „${target}“.',
			'commands.reloadFailed' => ({required Object error}) => 'Neuladen fehlgeschlagen: ${error}',
			'commands.reloadingAll' => 'Lade alle Datendateien neu…',
			'commands.reloadingTarget' => ({required Object target}) => 'Lade Datendateien für ${target} neu…',
			'commands.updatingAllDataFiles' => 'Überprüfe alle Datendateien auf Updates…',
			'commands.updatingDataFiles' => ({required Object names}) => 'Überprüfe ${names} auf Updates…',
			'commands.updateDataFilesFailed' => ({required Object error}) => 'Update fehlgeschlagen: ${error}',
			'commands.appUpdatesNotChecked' => 'Dieser Build sucht nicht nach Updates',
			'commands.appUpToDate' => 'Die App ist aktuell',
			'commands.appUpdateCheckFailed' => 'Nach App-Updates konnte nicht gesucht werden',
			'commands.appUpdateNotOpened' => 'Ein Update ist verfügbar, aber seine Store-Seite ließ sich nicht öffnen',
			'commands.noCatalogExtensions' => 'Keine Erweiterungen aus dem Katalog installiert',
			'commands.extensionCheckFailed' => 'Der Erweiterungskatalog konnte nicht erreicht werden',
			'commands.extensionCheckUnderWay' => 'Der Erweiterungskatalog wird bereits überprüft – versuche es gleich noch einmal',
			'commands.extensionsUpToDate' => 'Erweiterungen sind aktuell',
			'commands.extensionsReplaced' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Eine installierte Erweiterung wurde ersetzt – siehe ihren Hinweis', other: '${count} installierte Erweiterungen wurden ersetzt – siehe ihre Hinweise', ), 
			'commands.extensionUpdatesFound' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} Erweiterungs-Update gefunden', other: '${count} Erweiterungs-Updates gefunden', ), 
			'commands.unknownExperiment' => ({required Object token}) => 'Unbekanntes Experiment „${token}“',
			'commands.experimentEnabled' => ({required Object name}) => '${name} aktiviert',
			'commands.experimentDisabled' => ({required Object name}) => '${name} deaktiviert',
			'commands.sentryTestSent' => 'Test-Fehlerbericht an Sentry gesendet',
			'commands.idleMetricsEnabled' => 'Leerlaufwerte in der Statusleiste aktiviert',
			'commands.idleMetricsDisabled' => 'Leerlaufwerte deaktiviert',
			'commands.sentryTestLocalOnly' => 'Sentry ist in diesem Build deaktiviert – Testfehler nur lokal protokolliert',
			'commands.noOperationOpen' => 'Dieser Befehl braucht einen geöffneten Betrieb',
			'commands.notInChasing' => 'Die Jagd loggt außerhalb jedes Betriebs, daher hat dieser Befehl nichts zu ändern',
			'commands.operatorNotInChasing' => 'Die Jagd loggt außerhalb jedes Betriebs: Leg den Operator unter Jagdstation fest',
			'commands.unknownSegmentKind' => ({required Object kind}) => 'Unklar, wie „${kind}“ markiert werden soll',
			'commands.goUnavailable' => ({required Object place}) => '${place} ist in dieser App nicht eingeschaltet',
			'commands.goUnknown' => ({required Object to}) => 'Unklar, wie man zu „${to}“ kommt',
			'commands.goBlocked' => 'Schließe zuerst den offenen Dialog',
			'commands.operationAlreadyStarted' => 'Dieser Betrieb hat bereits eine Startmarkierung',
			'commands.couldNotOpenLocation' => 'Pause hinzugefügt, aber der Standortbildschirm konnte nicht geöffnet werden',
			'commands.noTestOperations' => 'Keine Testbetriebe zum endgültigen Löschen',
			'commands.purgeTestsUnavailable' => 'PURGETESTS muss einen Bestätigungsdialog anzeigen, der hier nicht verfügbar ist',
			'commands.syncAllUnavailable' => 'SYNCALL muss einen Bestätigungsdialog anzeigen, der hier nicht verfügbar ist',
			'commands.testOperationsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} Testbetrieb endgültig gelöscht', other: '${count} Testbetriebe endgültig gelöscht', ), 
			'commands.purgeTestsSomeFailed' => ({required Object purged, required Object total}) => '${purged} von ${total} Testbetrieben endgültig gelöscht – der Rest ist fehlgeschlagen; versuche PURGETESTS erneut',
			'commands.testContactsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} Testkontakt ohne Betrieb endgültig gelöscht', other: '${count} Testkontakte ohne Betrieb endgültig gelöscht', ), 
			'commands.purgeTestsContactsFailed' => 'Die Testbetriebe wurden endgültig gelöscht, aber bei den Testkontakten ohne Betrieb ist es fehlgeschlagen; versuche PURGETESTS erneut',
			'commands.purgeTestsNothingToDo' => 'Es wurde nichts endgültig gelöscht',
			'commands.receivedPurgesSomeFailed' => ({required Object removed, required Object total}) => '${removed} von ${total} Testbetrieben entfernt – der Rest ist fehlgeschlagen; versuche „Prüfen“ erneut',
			'commands.receivedPurgesFailed' => 'Diese Testbetriebe konnten nicht entfernt werden – versuche „Prüfen“ erneut',
			'commands.receivedPurgesPending' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} Testbetrieb wurde auf einem anderen Gerät entfernt', other: '${count} Testbetriebe wurden auf einem anderen Gerät entfernt', ), 
			'commands.receivedPurgesReview' => 'Prüfen',
			'commands.settingOn' => 'Ein',
			_ => null,
		} ?? switch (path) {
			'commands.settingOff' => 'Aus',
			'commands.settingEmpty' => '(leer)',
			'commands.settingSecretSet' => '(gesetzt)',
			'commands.settingSecretUnset' => '(nicht gesetzt)',
			'commands.settingSelectedCount' => ({required Object count}) => '${count} ausgewählt',
			'commands.settingExpectsOnOff' => 'on oder off',
			'commands.settingExpectsOneOf' => ({required Object choices}) => 'eines von: ${choices}',
			'commands.settingExpectsNumber' => 'eine Zahl',
			'commands.settingVanished' => ({required Object label}) => '„${label}“ ist nicht mehr verfügbar',
			'commands.noCwKeyer' => 'Kein verbundenes Funkgerät kann CW tasten',
			'commands.noKeyer' => 'Kein verbundenes Funkgerät kann CW tasten oder Sprachspeicher abspielen',
			'commands.keyerNeedsOperation' => 'Öffne einen Betrieb, um den CW-Keyer zu verwenden',
			'commands.esmExperimentOff' => '„Enter sendet Nachrichten“ ist aus – schalte es mit EXP ESM ein',
			'commands.cwSending' => ({required Object text}) => 'Sende CW: ${text}',
			'commands.cwMessageError' => ({required Object n, required Object error}) => 'CW-Nachricht F${n}: ${error}',
			'commands.cwMessageNotRendered' => ({required Object n}) => 'CW-Nachricht F${n} wurde nicht gesendet: Die Erweiterungen sind nicht bereit',
			'commands.voiceMessageError' => ({required Object n, required Object error}) => 'Phone-Nachricht M${n}: ${error}',
			'commands.voiceMessageNotRendered' => 'die Erweiterungen sind nicht bereit',
			'commands.so2rRadioCannotKey' => ({required Object radio}) => 'Nichts gesendet: Funkgerät ${radio} kann das nicht tasten',
			'commands.opStyleUnknown' => ({required Object opStyle}) => 'Kein Betriebsstil: ${opStyle}',
			'commands.opStyleTrackingOff' => 'Run/S&P-Verfolgung ist aus – schalte sie unter Einstellungen › Logging ein',
			'commands.opStyleNeedsOperation' => 'Öffne einen Betrieb, um Run oder S&P festzulegen',
			'commands.so2rNoRadioB' => 'Nichts gesendet: Wähle in der Stationskonfiguration ein Funkgerät B, um aus diesem Satz zu tasten',
			'commands.swapExperimentOff' => 'SO2R ist aus – schalte es mit EXP SO2R ein',
			'commands.swapNeedsOperation' => 'Öffne einen Betrieb, um die Funkgeräte zu tauschen',
			'commands.swapNoRadioB' => 'Nichts getauscht: Wähle in der Stationskonfiguration ein Funkgerät B',
			'commands.swapEditing' => 'Nichts getauscht: Schließe zuerst die Bearbeitung des Kontakts ab',
			'commands.swapOnAir' => ({required Object radio}) => 'Nichts getauscht: Funkgerät ${radio} ist auf Sendung',
			'commands.swapKeyerBusy' => ({required Object radio}) => 'Nichts getauscht: Bei Funkgerät ${radio} laufen oder warten noch Nachrichten',
			'commands.swapLocked' => 'Nichts getauscht: Dieser Betrieb nimmt gerade keine Änderungen an',
			'commands.swapDone' => 'Funkgeräte A und B getauscht',
			'commands.swapNotConnected' => ({required Object radio}) => 'Getauscht, aber Funkgerät ${radio} ist nicht verbunden und wurde nicht verstellt',
			'commands.swapNoneConnected' => 'Getauscht, aber keines der Funkgeräte ist verbunden, daher wurde keines verstellt',
			'commands.swapSplitDone' => 'A und B getauscht',
			'commands.swapSplitOnAir' => 'Nichts getauscht: Das Funkgerät ist auf Sendung',
			'commands.swapNothing' => 'Nichts zu tauschen: Split ist aus',
			'commands.settingNotStored' => ({required Object label}) => '„${label}“ hat diesen Wert nicht angenommen',
			'commandDialog.hint' => 'Rufzeichen suchen oder Befehl eingeben',
			'commandDialog.noResults' => ({required Object text}) => 'Nichts passt zu „${text}“',
			'commandDialog.sectionCommands' => 'Befehle',
			'commandDialog.sectionGoTo' => 'Gehe zu',
			'commandDialog.sectionOperations' => 'Betriebe',
			'commandDialog.goHome' => 'Start',
			'commandDialog.goSettings' => 'Einstellungen',
			'commandDialog.goNewOperation' => 'Neuer Betrieb',
			'commandDialog.sectionSuggestions' => 'Ausprobieren',
			'commandDialog.lookingUp' => 'Schlage Rufzeichen nach…',
			'commandDialog.blockedByPane' => 'Befehle können nicht verwendet werden, solange ein Panel oder Dialog geöffnet ist',
			'sets.newFolder' => 'Neuer Ordner',
			'sets.deleteFolder' => 'Ordner löschen',
			'sets.deleteFolderConfirm' => ({required Object name}) => 'Ordner ${name} löschen? Sein Inhalt rückt eine Ebene nach oben.',
			'sets.rename' => 'Umbenennen',
			'sets.duplicate' => 'Duplizieren',
			'sets.duplicateName' => ({required Object name}) => '${name} Kopie',
			'sets.duplicateFailed' => ({required Object name, required Object error}) => '${name} konnte nicht dupliziert werden: ${error}',
			'sets.moveTo' => 'Verschieben nach…',
			'sets.moveTitle' => ({required Object name}) => '${name} verschieben nach',
			'sets.topLevel' => 'Oberste Ebene',
			'sets.export' => 'Exportieren…',
			'sets.import' => 'Import…',
			'sets.delete' => 'Löschen…',
			'sets.deleteSet' => 'Satz löschen',
			'sets.deleteConfirm' => ({required Object name}) => '${name} löschen? Diese Aktion kann nicht rückgängig gemacht werden.',
			'sets.deleteFailed' => ({required Object name, required Object error}) => '${name} konnte nicht gelöscht werden: ${error}',
			'sets.inUse' => 'In Verwendung',
			'sets.actions' => ({required Object name}) => 'Aktionen für ${name}',
			'sets.empty' => 'Leerer Ordner',
			'sets.exported' => ({required Object location}) => 'Unter ${location} gespeichert',
			'sets.exportedNamed' => ({required Object names}) => '${names} gespeichert',
			'sets.exportFailed' => ({required Object error}) => 'Konnte nicht exportiert werden: ${error}',
			'sets.importPickerFailed' => ({required Object error}) => 'Die Datei konnte nicht geöffnet werden: ${error}',
			'sets.importFailed' => ({required Object filename, required Object error}) => '${filename} konnte nicht importiert werden: ${error}',
			'sets.imported' => ({required Object name}) => '${name} importiert',
			'sets.importUnreadable' => ({required Object filename, required Object problem}) => '${filename} ist kein Satz, den diese App lesen kann: ${problem}',
			'sets.problemUnreadable' => 'es ist keine Satzdatei',
			'sets.problemWrongKind' => 'es enthält eine andere Art von Satz',
			'sets.problemNewerVersion' => 'es wurde von einer neueren Version der App geschrieben',
			'sets.problemMalformed' => 'Teile davon sind beschädigt',
			'sets.extensionsFolder' => 'Erweiterungen',
			'sets.offeredLocked' => ({required Object name, required Object extension, required Object manage}) => '${name} stammt aus der Erweiterung ${extension}.\nUm Änderungen vorzunehmen, dupliziere es unter ${manage} und verwende die Kopie.',
			'sets.importedWithProblems' => ({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${name} importiert, mit ${n} Problem', other: '${name} importiert, mit ${n} Problemen', ), 
			'sets.problems' => 'Probleme…',
			'sets.problemsTitle' => ({required Object name}) => 'Probleme in ${name}',
			'sets.problemCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${n} Problem', other: '${n} Probleme', ), 
			'themes.label' => 'Farbdesign',
			'themes.title' => 'Designs',
			'themes.manage' => 'Designs verwalten…',
			'themes.builtIn' => 'Ham2K',
			'themes.starterName' => 'Mein Design',
			'themes.fileLabel' => 'Ham2K-Design',
			'themes.fileStem' => 'Design',
			'themes.missing' => 'Dieses Design ist nicht auf diesem Gerät',
			'themes.modeFixed.light' => 'Dieses Design ist immer im Hellmodus',
			'themes.modeFixed.dark' => 'Dieses Design ist immer im Dunkelmodus',
			'themes.replaceTitle' => 'Design ersetzen',
			'themes.replaceText' => ({required Object name}) => 'Du hast ${name} bereits. Durch diese Datei ersetzen oder beide behalten?',
			'themes.replace' => 'Ersetzen',
			'themes.keepBoth' => 'Beide behalten',
			'themes.allLayouts' => 'Farbdesign für alle Layouts',
			'themes.overrideOption' => 'Überschreibung…',
			'themes.overrideEdit' => 'Überschreibung bearbeiten…',
			'themes.overrideTitle' => ({required Object name}) => 'Design-Überschreibung für ${name}',
			'themes.overrideColors' => 'Farben',
			'themes.overrideColorsHelp' => 'Lege Farben fest und passe sie an wie in einer Designdatei, zusätzlich zum oben gewählten Design und Modus.',
			'themes.overrideUnreadable' => 'Aus diesem Text lässt sich keine Überschreibung lesen.',
			'keyboardShortcuts.title' => 'Tastenkürzel',
			'keyboardShortcuts.description' => 'Tastenbelegung anpassen',
			'keyboardShortcuts.search' => 'Befehle und Tasten suchen',
			'keyboardShortcuts.sets.label' => 'Tastenkürzelsatz',
			'keyboardShortcuts.sets.title' => 'Tastenkürzelsätze',
			'keyboardShortcuts.sets.manage' => 'Tastenkürzelsätze verwalten…',
			'keyboardShortcuts.sets.appDefaults' => 'App-Standard',
			'keyboardShortcuts.sets.carriedName' => 'Meine Tastenkürzel',
			'keyboardShortcuts.sets.appDefaultsLocked' => '„App-Standard“ enthält die eigenen Tasten der App. Um sie zu ändern, dupliziere „App-Standard“ unter „Tastenkürzelsätze verwalten…“ und verwende die Kopie.',
			'keyboardShortcuts.sets.fileLabel' => 'Ham2K-Tastenkürzel',
			'keyboardShortcuts.sets.fileStem' => 'Tastenkürzel',
			'keyboardShortcuts.resetAll' => 'Alle zurücksetzen',
			'keyboardShortcuts.resetAllTitle' => 'Alle Tastenkürzel zurücksetzen?',
			'keyboardShortcuts.resetAllBody' => 'Jeder Befehl erhält wieder seine Standardtasten, und die Tasten, die eingetippten Befehlen zugewiesen sind, werden entfernt.',
			'keyboardShortcuts.resetAllKeepsMidi' => 'Befehle behalten die ihnen zugewiesenen MIDI-Bedienelemente.',
			'keyboardShortcuts.reset' => 'Zurücksetzen',
			'keyboardShortcuts.noKey' => 'Keine Taste',
			'keyboardShortcuts.changed' => 'Geändert',
			'keyboardShortcuts.conflict' => ({required Object keys, required Object commands}) => '${keys} ist auch ${commands} zugewiesen',
			'keyboardShortcuts.groupApp' => 'App',
			'keyboardShortcuts.groupKeying' => 'Tastung',
			'keyboardShortcuts.groupStation' => 'Station',
			'keyboardShortcuts.groupLogging' => 'Logging',
			'keyboardShortcuts.groupCommands' => 'Befehle',
			'keyboardShortcuts.groupFixed' => 'Feste Tasten',
			'keyboardShortcuts.contextApp' => 'Überall',
			'keyboardShortcuts.contextLogView' => 'Ansichten Betrieb, Jagd und Logs',
			'keyboardShortcuts.contextOperation' => 'Betriebsansicht, beim Tasten eines CAT-Funkgeräts',
			'keyboardShortcuts.contextLogging' => 'Im Logging-Panel',
			'keyboardShortcuts.contextStation' => 'Ansichten Betrieb und Jagd',
			'keyboardShortcuts.addCommand' => 'Befehl hinzufügen…',
			'keyboardShortcuts.unknownCommand' => ({required Object command}) => 'Unbekannter Befehl: ${command}',
			'keyboardShortcuts.command.commandDialog' => 'Befehlsdialog öffnen',
			'keyboardShortcuts.command.toggleTheme' => 'Zwischen Hell und Dunkel wechseln',
			'keyboardShortcuts.command.toggleLanguage' => 'Zwischen Englisch und Spanisch wechseln',
			'keyboardShortcuts.command.fontScaleUp' => 'Größerer Text',
			'keyboardShortcuts.command.fontScaleDown' => 'Kleinerer Text',
			'keyboardShortcuts.command.fontScaleReset' => 'Normale Textgröße',
			'keyboardShortcuts.command.densityLooser' => 'Luftigeres Layout',
			'keyboardShortcuts.command.densityDenser' => 'Dichteres Layout',
			'keyboardShortcuts.command.densityAuto' => 'Automatische Layout-Dichte',
			'keyboardShortcuts.command.find' => 'Im Log suchen',
			'keyboardShortcuts.command.keyerMessage' => ({required Object n}) => 'Nachricht ${n} senden',
			'keyboardShortcuts.command.keyboardMode' => 'Tastaturmodus ein oder aus',
			'keyboardShortcuts.command.stopKeying' => 'Senden stoppen',
			'keyboardShortcuts.command.toggleStyle' => 'Zwischen Run und S&P wechseln',
			'keyboardShortcuts.command.ptt' => 'PTT tasten',
			'keyboardShortcuts.command.so2rStereo' => 'SO2R: beide Funkgeräte hören oder nur das mit dem Fokus',
			'keyboardShortcuts.command.wipe' => 'Aktuelle Kontakteingabe leeren',
			'keyboardShortcuts.command.nextSuggestion' => 'Nächstes vorgeschlagenes Rufzeichen',
			'keyboardShortcuts.command.previousSuggestion' => 'Vorheriges vorgeschlagenes Rufzeichen',
			'keyboardShortcuts.command.vfoFineUp' => 'VFO einen Feinschritt nach oben',
			'keyboardShortcuts.command.vfoFineDown' => 'VFO einen Feinschritt nach unten',
			'keyboardShortcuts.command.vfoCoarseUp' => 'VFO einen Grobschritt nach oben',
			'keyboardShortcuts.command.vfoCoarseDown' => 'VFO einen Grobschritt nach unten',
			'keyboardShortcuts.command.spotsNext' => 'Nächster Spot bandaufwärts',
			'keyboardShortcuts.command.spotsPrevious' => 'Nächster Spot bandabwärts',
			'keyboardShortcuts.command.spotsNextMult' => 'Nächster neuer Multiplikator bandaufwärts',
			'keyboardShortcuts.command.spotsPreviousMult' => 'Nächster neuer Multiplikator bandabwärts',
			'keyboardShortcuts.fixed.callsign' => 'Rufzeichen eingeben',
			'keyboardShortcuts.fixed.escape' => 'Senden stoppen, einen Schritt zurück oder schließen',
			'keyboardShortcuts.fixed.enter' => 'Kontakt loggen',
			'keyboardShortcuts.fixed.space' => 'Nächstes Feld',
			'keyboardShortcuts.fixed.tab' => 'Nächstes oder vorheriges Feld',
			'keyboardShortcuts.fixed.arrows' => 'Zwischen Feldern, Steuerungen und dem Log wechseln',
			'keyboardShortcuts.fixed.walk' => 'Im Log blättern oder zu seinem Anfang oder Ende springen',
			'keyboardShortcuts.fixed.undo' => 'Ein Leeren oder Löschen zurücknehmen',
			'keyboardShortcuts.editor.addShortcut' => 'Tastenkürzel hinzufügen',
			'keyboardShortcuts.editor.listening' => 'Drücke die Tasten für das Tastenkürzel…',
			'keyboardShortcuts.editor.listeningHint' => 'Esc beendet die Erfassung',
			'keyboardShortcuts.editor.addMidi' => 'MIDI-Bedienelement hinzufügen',
			'keyboardShortcuts.editor.listeningMidi' => 'Drücke eine Taste an deinem MIDI-Controller…',
			'keyboardShortcuts.editor.midiNoController' => 'Kein MIDI-Controller verbunden. Füge einen in der Stationskonfiguration hinzu.',
			'keyboardShortcuts.editor.midiMappedInController' => ({required Object controller}) => 'Dieses Bedienelement ist in den eigenen Einstellungen von ${controller} belegt, und die haben Vorrang vor einem Tastenkürzel.',
			'keyboardShortcuts.editor.midiAlready' => 'Dieses Bedienelement ist hier schon vorhanden.',
			'keyboardShortcuts.editor.midiMoves' => ({required Object command}) => 'Bisher löste es ${command} aus; beim Speichern wird es hierher verschoben.',
			'keyboardShortcuts.editor.midiCap' => ({required Object control}) => 'MIDI ${control}',
			'keyboardShortcuts.editor.add' => 'Hinzufügen',
			'keyboardShortcuts.editor.refusedFixed' => ({required Object keys}) => '${keys} gehört zu den Logging-Feldern oder einem Dialog und kann nicht geändert werden.',
			'keyboardShortcuts.editor.refusedCallsign' => ({required Object keys}) => 'Mit ${keys} werden Rufzeichen eingegeben. Halte dabei Cmd, Strg oder Alt gedrückt.',
			'keyboardShortcuts.editor.reserved' => ({required Object keys}) => 'Das System fängt ${keys} möglicherweise ab, bevor die App es sieht.',
			'keyboardShortcuts.editor.callField' => ({required Object keys}) => '${keys} wird auch im Rufzeichenfeld eingegeben, für die Zeitbefehle und Band-Tags. Ist es zugewiesen, hat dort das Tastenkürzel Vorrang.',
			'keyboardShortcuts.editor.already' => ({required Object keys}) => '${keys} ist bereits eine der Tasten dieses Befehls.',
			'keyboardShortcuts.editor.takeIt' => ({required Object keys, required Object command}) => '${keys} von „${command}“ übernehmen',
			'keyboardShortcuts.editor.resetDefault' => 'Auf Standard zurücksetzen',
			'keyboardShortcuts.editor.remove' => 'Entfernen',
			'keyboardShortcuts.editor.commandLabel' => 'Befehl',
			'keyboardShortcuts.editor.commandHint' => 'Gib einen beliebigen gültigen Befehl ein oder mehrere Befehle, getrennt durch „;“',
			'keyboardShortcuts.editor.removeCommand' => 'Befehl entfernen',
			'keyboardShortcuts.editor.commandUnknown' => ({required Object text}) => 'Kein Befehl lautet „${text}“',
			'keyboardShortcuts.editor.noShortcuts' => 'Noch keine Taste',
			'keyboardShortcuts.file.importTitle' => 'Tastenkürzel importieren',
			'keyboardShortcuts.file.writtenOn' => ({required Object platform}) => 'Unter ${platform} geschrieben.',
			'keyboardShortcuts.file.writtenOnUnknown' => 'Die Datei gibt nicht an, auf welcher Tastatur sie geschrieben wurde.',
			'keyboardShortcuts.file.translate' => 'Welcher Taste auf dieser Tastatur soll jede dieser Tasten entsprechen?',
			'keyboardShortcuts.file.leaveOut' => 'Diese Tastenkürzel weglassen',
			'keyboardShortcuts.file.unknown' => ({required Object commands}) => 'In dieser Version unbekannt, daher weggelassen: ${commands}',
			'keyboardShortcuts.file.unreadableChords' => ({required Object chords}) => 'Keine Tastenkürzel, daher weggelassen: ${chords}',
			'keyboardShortcuts.file.refusedChords' => ({required Object chords}) => 'Tasten, die die App für sich reserviert, daher weggelassen: ${chords}',
			'keyboardShortcuts.file.conflicts' => ({required Object keys}) => 'Nach dem Import mehr als einem Befehl zugewiesen: ${keys}',
			'keyboardShortcuts.file.importAction' => 'Import',
			'keyboardShortcuts.modifier.cmd' => '⌘ Command',
			'keyboardShortcuts.modifier.ctrl' => 'Strg',
			'keyboardShortcuts.modifier.meta' => 'Windows / Super',
			'keyboardShortcuts.platform.macos' => 'macOS',
			'keyboardShortcuts.platform.ios' => 'iPadOS',
			'keyboardShortcuts.platform.windows' => 'Windows',
			'keyboardShortcuts.platform.linux' => 'Linux',
			'keyboardShortcuts.platform.android' => 'Android',
			'expiredBuild.title' => 'Dieser Build ist abgelaufen',
			'expiredBuild.body' => 'Bitte besuche ham2k.com und hole dir eine neuere Version.',
			'expiredBuild.visit' => 'ham2k.com besuchen',
			'expiredBuild.dismiss' => 'Trotzdem fortfahren',
			'staleness.codePushFloorTitle' => 'Ein wichtiges Update wartet',
			'staleness.codePushFloorBody' => 'Diese Version enthält eine Fehlerbehebung, die du noch nicht hast.',
			'staleness.restartToApply' => 'Starte die App neu, um es anzuwenden.',
			'staleness.quitAndReopen' => 'Beende die App und öffne sie erneut, um es anzuwenden.',
			'staleness.reopenToApply' => 'Schließe die App und öffne sie erneut, um es anzuwenden.',
			'staleness.ignoreForNow' => 'Vorerst ignorieren',
			'spotting.noQsoYet' => 'Noch kein QSO zum Spotten geloggt.',
			'spotting.setFrequencyFirst' => 'Stelle zuerst eine Frequenz ein.',
			'spotting.nothingToSpot' => 'Kein Spot zu melden – keine Erweiterung bietet hier Spotting an.',
			'spotting.noSuchSource' => ({required Object source, required Object sources}) => 'Keine Spot-Quelle passt zu „${source}“ – installiert: ${sources}.',
			'spotting.sourceNotOffered' => ({required Object source, required Object sources}) => '„${source}“ spottet hier nicht – zur Auswahl: ${sources}.',
			'spotting.selfSpotTo' => ({required Object sources}) => 'Selbstspot bei ${sources}?',
			'spotting.selfSpotToWithComment' => ({required Object sources, required Object comment}) => 'Selbstspot bei ${sources} mit „${comment}“?',
			'spotting.selfSpottingTo' => ({required Object sources}) => 'Selbstspot bei ${sources}…',
			'spotting.selfSpottingToComment' => ({required Object sources, required Object comment}) => 'Selbstspot bei ${sources}: ${comment}',
			'spotting.spotLastTo' => ({required Object sources}) => 'Letztes geloggtes QSO bei ${sources} spotten?',
			'spotting.spotLastToWithComment' => ({required Object sources, required Object comment}) => 'Letztes geloggtes QSO bei ${sources} mit „${comment}“ spotten?',
			'spotting.spottingLastTo' => ({required Object sources}) => 'Spotte letztes QSO bei ${sources}…',
			'spotting.spottingLastToComment' => ({required Object sources, required Object comment}) => 'Spotte letztes QSO bei ${sources}: ${comment}',
			'spotting.spotCallTo' => ({required Object call, required Object sources}) => '${call} bei ${sources} spotten?',
			'spotting.spotCallToWithComment' => ({required Object call, required Object sources, required Object comment}) => '${call} bei ${sources} mit „${comment}“ spotten?',
			'spotting.spottingCallTo' => ({required Object call, required Object sources}) => 'Spotte ${call} bei ${sources}…',
			'spotting.spottingCallToComment' => ({required Object call, required Object sources, required Object comment}) => 'Spotte ${call} bei ${sources}: ${comment}',
			'spotting.incompleteCall' => 'Ein unvollständiges Rufzeichen kann nicht gespottet werden – vervollständige es zuerst.',
			'spotting.notACall' => ({required Object call}) => '${call} kann nicht gespottet werden – das ist kein Rufzeichen.',
			'spotting.needsLiveTime' => 'Spots werden nur zur Live-Zeit gemeldet.',
			'spotting.spotFailed' => ({required Object source, required Object message}) => '${source} fehlgeschlagen: ${message}',
			'spotting.unknownError' => 'unbekannter Fehler',
			'spotting.notSent' => 'Spot nicht gesendet.',
			'spotting.allSkipped' => 'Spot nicht gesendet: Jede Spot-Quelle hat ihn übersprungen.',
			'spotting.notRefreshedOffline' => 'Keine Verbindung – Spots wurden nicht aktualisiert',
			'spotting.noDestination' => 'Spot nicht gesendet: Kein Ziel nimmt ihn an – siehe Ziele in den Spotting-Einstellungen.',
			'spotting.noAutoDestination' => 'Kein Ziel nimmt automatische erneute Spots an – siehe Ziele in den Spotting-Einstellungen.',
			'dataFiles.downloading' => 'Lade herunter…',
			'dataFiles.upToDate' => 'Bereits auf dem neuesten Stand',
			'dataFiles.downloadFailedTitle' => ({required Object name}) => '${name} konnte nicht heruntergeladen werden',
			'dataFiles.downloadFailedWebHint' => 'Das könnte ein Netzwerkproblem sein, oder der Host dieses Links unterstützt keine direkten Downloads aus einem Webbrowser. Versuche es mit der Desktop- oder Mobil-App oder mit einem anderen Speicherort für die Datei.',
			'dataFiles.downloadTimedOut' => 'Der Server hat zu lange für die Antwort gebraucht. Versuche es später erneut.',
			'dataFiles.downloadServerError' => ({required Object host, required Object status}) => '${host} hat mit einem Fehler geantwortet (HTTP ${status}). Versuche es später erneut.',
			'dataFiles.downloadNotAvailable' => ({required Object host, required Object status}) => '${host} konnte diese Datei nicht bereitstellen (HTTP ${status}). Prüfe, ob ihre Adresse noch stimmt.',
			'dataFiles.downloadRefused' => ({required Object host}) => '${host} ist keine Adresse, von der diese Erweiterung herunterladen darf.',
			'dataFiles.downloadNotADatabase' => ({required Object host}) => '${host} hat mit etwas anderem als der Datei geantwortet – oft ist das die Anmeldeseite eines WLANs. Versuche es erneut, sobald du online bist.',
			'dataFiles.n1mmHistoryNoMatch' => ({required Object stem}) => 'N1MM hat keine Call-History-Datei für ${stem}.',
			'dataFiles.n1mmHistoryUnavailable' => ({required Object stem}) => 'Der Download der N1MM-Call-History für ${stem} hat nicht funktioniert. Versuche es später erneut.',
			'dataFiles.processingFailedTitle' => ({required Object name}) => '${name} konnte nicht verarbeitet werden',
			'dataFiles.importTooSmall' => ({required Object imported, required Object existing}) => 'Der Download enthielt nur ${imported} der ${existing} Einträge auf diesem Gerät, daher wurden die fehlenden behalten. Eine Aktualisierung unter Einstellungen › Offline-Daten übernimmt ihn trotzdem.',
			'dataFiles.importedRecords' => ({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} Eintrag für ${label} importiert.', other: '${count} Einträge für ${label} importiert.', ), 
			'dataFiles.importedData' => ({required Object label}) => 'Daten für ${label} importiert.',
			'dataFiles.cleanedUpTitle' => 'Erweiterungsdaten bereinigt',
			'dataFiles.removedData' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Daten für ${count} Datendatei von nicht mehr installierten Erweiterungen entfernt.', other: 'Daten für ${count} Datendateien von nicht mehr installierten Erweiterungen entfernt.', ), 
			'dataFiles.recordsProgress' => ({required Object end, required Object total}) => '${end} / ${total} Einträge',
			'dataFiles.recordsSoFar' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} Eintrag', other: '${count} Einträge', ), 
			'dataFiles.definitionUnavailable' => 'Die Quelle der Datei hat keine Definition geliefert – ihre Erweiterung startet vielleicht gerade neu oder ist falsch konfiguriert. Versuche es gleich noch einmal.',
			'updates.updateAvailable' => 'Update verfügbar',
			'updates.newVersionAvailable' => ({required Object version}) => 'Eine neue Version (${version}) ist verfügbar.',
			'updates.getIt' => 'Holen',
			'updates.ok' => 'OK',
			'updates.updateReady' => 'Update bereit',
			'updates.restartToApply' => 'Ein Update wurde heruntergeladen. Starte neu, um es anzuwenden.',
			'updates.appliesNextLaunch' => 'Ein Update wurde heruntergeladen. Es wird beim nächsten Öffnen der App angewendet.',
			'updates.restartNow' => 'Jetzt neu starten',
			'updates.reloadToUpdate' => 'Eine neuere Version dieser Seite ist verfügbar. Lade die Seite neu, um sie zu erhalten.',
			'updates.reloadNow' => 'Jetzt neu laden',
			'updates.checkForUpdates' => 'Suche nach Updates',
			'updates.checkingForUpdates' => 'Überprüfe auf Updates…',
			'updates.upToDate' => 'Auf dem neuesten Stand',
			'updates.checkFailed' => 'Es konnte nicht nach Updates gesucht werden',
			'updates.automaticChecks' => 'Automatisch suchen',
			'updates.automaticChecksDescription' => 'Sucht im Hintergrund nach neuen Versionen, ab dem nächsten Start der App',
			'extensionService.runtimeNotReady' => 'Laufzeitumgebung für Erweiterungen nicht bereit.',
			'extensionService.testFailed' => ({required Object error}) => 'Test fehlgeschlagen: ${error}',
			'extensionService.connectedAs' => ({required Object identity}) => 'Verbunden als ${identity}',
			'extensionService.invalidFieldConfiguration' => 'Ungültige Feldkonfiguration',
			'extensionService.invalidValue' => 'Ungültiger Wert',
			'extensionService.validationError' => ({required Object error}) => 'Validierungsfehler: ${error}',
			'extensionService.actionFailed' => ({required Object error}) => 'Aktion fehlgeschlagen: ${error}',
			'extensionService.commandFailed' => 'Der Befehl konnte nicht ausgeführt werden',
			'extensionService.commandMayNotChangeSettings' => ({required Object name}) => '${name} darf keine Einstellungen ändern: Das wurde bei der Installation nicht angefragt',
			'extensionService.commandMayNotControlRadio' => ({required Object name}) => '${name} darf das Funkgerät nicht steuern: Das wurde bei der Installation nicht angefragt',
			'extensionService.commandDeveloperOnly' => ({required Object name}) => '${name} darf das nicht ausführen: Das ist einer der eigenen Entwicklerbefehle der App',
			'extensionService.changedSetting' => ({required Object name, required Object setting, required Object value}) => '${name} hat ${setting} auf ${value} gesetzt',
			'extensionService.switchedLayout' => ({required Object name, required Object layout}) => '${name} hat zum Layout ${layout} gewechselt',
			'extensionService.addedLayout' => ({required Object name, required Object layout}) => '${name} hat das Layout ${layout} hinzugefügt',
			'extensionService.changedLayout' => ({required Object name, required Object layout}) => '${name} hat das Layout ${layout} geändert',
			'extensionService.removedLayout' => ({required Object name, required Object layout}) => '${name} hat das Layout ${layout} entfernt',
			'extensionService.changedTheme' => ({required Object name}) => '${name} hat die Farben geändert',
			'extensionService.restoredTheme' => ({required Object name}) => '${name} hat deine Farben wiederhergestellt',
			'extensionService.settingChangeFailed' => ({required Object name}) => '${name} konnte eine Einstellung nicht ändern',
			'extensionService.layoutChangeFailed' => ({required Object name}) => '${name} konnte die Layouts nicht ändern',
			'extensionService.themeChangeFailed' => ({required Object name}) => '${name} konnte die Farben nicht ändern',
			'extensionService.commandDescribeBy' => ({required Object describe, required Object extension}) => '${describe} · ${extension}',
			'extensionService.reportUnavailable' => 'Berichte können gerade nicht gesendet werden',
			'extensionService.stashUnavailable' => 'Ham2K File Stash ist gerade nicht erreichbar',
			'extensionService.activitySearchSourcesFailed' => ({required Object names}) => 'Keine Antwort von ${names} auf die Aktivitätssuche, daher fehlen möglicherweise einige Ergebnisse.',
			'extensionService.activitySearchSomeSourcesFailed' => 'Einige Aktivitäts-Erweiterungen haben auf die Suche nicht geantwortet, daher fehlen möglicherweise einige Ergebnisse.',
			'extensionService.timersSuspendedBudget' => ({required Object name}) => '${name} hat zu viel Zeit in den eigenen Timern verbraucht. Sie bleiben angehalten, bis die Erweiterungen neu starten.',
			'extensionService.timersSuspendedFailures' => ({required Object name}) => 'Die Timer von ${name} sind wiederholt fehlgeschlagen. Sie bleiben angehalten, bis die Erweiterungen neu starten.',
			'extensionService.timersSuspendedInterrupted' => ({required Object name}) => '${name} ist in einem Timer hängen geblieben. Die Timer dieser Erweiterung bleiben angehalten, bis die Erweiterungen neu starten.',
			'gpsFollower.noPermissionTitle' => 'Live-GPS-Standort ist pausiert',
			'gpsFollower.noPermission' => 'Der Standort dieses Geräts kann nicht ermittelt werden. Erlaube den Standortzugriff, damit der Betriebsort live bleibt.',
			'operationLocationScreen.title' => 'Betriebsort',
			'operationLocationScreen.selectedLocation' => 'Ausgewählter Ort',
			'operationLocationScreen.gridSquare' => 'Maidenhead Grid Square Locator',
			'operationLocationScreen.gridInvalid' => 'Benötigt 4, 6, 8 oder 10 Zeichen, z.B. FN31pr',
			'operationLocationScreen.suggestedLocations' => 'Vorgeschlagene Orte',
			'operationLocationScreen.deviceGps' => 'Geräte-GPS',
			'operationLocationScreen.peerGps' => ({required Object device}) => 'GPS von ${device}',
			'operationLocationScreen.receiverGps' => ({required Object receiver}) => 'GPS von ${receiver}',
			'operationLocationScreen.liveGps' => 'Live-GPS-Standort',
			'operationLocationScreen.liveGpsNow' => ({required Object grid}) => 'Jetzt ${grid} – wird alle 5 Minuten aktualisiert',
			'operationLocationScreen.locating' => 'Ermittle Standort…',
			'operationLocationScreen.gpsUnavailable' => 'Standort nicht verfügbar',
			'operationLocationScreen.permissionDenied' => 'Standortberechtigung verweigert',
			'operationLocationScreen.permissionBlocked' => 'Standortberechtigung blockiert',
			'operationLocationScreen.moreDetails' => 'Weitere Details',
			'operationLocationScreen.stateOrProvince' => 'Bundesland oder Provinz (optional)',
			'operationLocationScreen.controlsUnavailableTitle' => 'Aktivitätssteuerungen nicht verfügbar',
			'operationLocationScreen.controlsUnavailableReason' => 'Diese Referenzen sind weiterhin nutzbar; nur ihre Aktivitäten waren nicht erreichbar.',
			'operationLocationScreen.controlsUnavailableRetry' => 'Erneut versuchen',
			'operationLocationScreen.county' => 'Landkreis (optional)',
			'versionLabel.version' => ({required Object version}) => 'Version ${version}',
			'versionLabel.patch' => ({required Object patch}) => 'Patch ${patch}',
			'versionLabel.build' => ({required Object build}) => 'Build ${build}',
			'notices.emptyHistory' => 'Noch keine Hinweise',
			'notices.webStorageInMemory' => 'Dieser Browser konnte keinen dauerhaften Speicher bereitstellen – das Log liegt nur im Arbeitsspeicher und geht VERLOREN, wenn dieser Tab geschlossen wird. Verwende eine aktuelle Version von Chrome, Firefox, Safari oder Edge.',
			'notices.webStorageUnreliable' => 'Dieser Browser verwendet einen Ersatzspeicher, der mit mehreren Tabs nicht sicher ist – lass nur einen einzigen Tab offen und lass den Sync eingeschaltet.',
			'notices.logFromNewerBuildTitle' => 'Dieses Log braucht eine neuere Version',
			'notices.logFromNewerBuild' => ({required Object storage, required Object understood, required Object location}) => 'Dein Log wurde von einer neueren Version dieser App geschrieben (Speicherversion ${storage}; diese hier versteht ${understood}), daher kann es nicht geöffnet werden, und neue Kontakte werden nicht gespeichert. Installiere wieder die neuere Version – oder, falls du diesen Build ausführen wolltest, lass ihn einen anderen Datenordner verwenden. Das Log liegt in ${location}',
			'notices.logFromNewerBuildNoLocation' => ({required Object storage, required Object understood}) => 'Dein Log wurde von einer neueren Version dieser App geschrieben (Speicherversion ${storage}; diese hier versteht ${understood}), daher kann es nicht geöffnet werden, und neue Kontakte werden nicht gespeichert. Öffne dieses Log stattdessen mit der neueren Version.',
			'notices.uncleanQuit' => 'Diese App wurde beim letzten Mal geschlossen, bevor sie fertig gespeichert hatte, daher fehlen möglicherweise deine letzten Änderungen.',
			'notices.unfinishedImportTitle' => 'Ein Import wurde nicht abgeschlossen',
			'notices.unfinishedImport' => ({required Object filename, required Object total}) => 'Diese App wurde geschlossen, bevor der Import von ${filename} abgeschlossen war, daher fehlen möglicherweise einige der ${total} Kontakte. Importiere die Datei erneut, um den Rest hinzuzufügen: Die Kontakte, die schon im Log sind, werden erkannt und nicht doppelt hinzugefügt.',
			'notices.quitDuringImportTitle' => 'Ein Import läuft noch',
			'notices.quitDuringImport' => ({required Object filename, required Object written, required Object total}) => '${filename} wird noch importiert (${written} von ${total} Kontakten). Wenn du die App jetzt beendest, bricht der Import an dieser Stelle ab.',
			'notices.quitDuringImportKeep' => 'Weiter importieren',
			'notices.quitDuringImportQuit' => 'Trotzdem beenden',
			'notices.preferencesRestoredTitle' => 'Einstellungen aus einer Sicherung wiederhergestellt',
			'notices.preferencesRestored' => 'Die Einstellungsdatei konnte nicht gelesen werden, daher hat die App die letzte intakte Kopie wiederhergestellt. Was du in deiner letzten Sitzung geändert hast, musst du möglicherweise erneut einstellen. Die unlesbare Datei liegt weiterhin daneben, unter dem Namen shared_preferences.corrupt-….json.',
			'notices.preferencesResetTitle' => 'Einstellungen zurückgesetzt',
			'notices.preferencesReset' => 'Die Einstellungsdatei konnte nicht gelesen werden, und es gab keine Sicherung, auf die zurückgegriffen werden konnte, daher ist die App mit ihren Standardwerten gestartet. Die unlesbare Datei liegt weiterhin im Datenordner der App, unter dem Namen shared_preferences.corrupt-….json.',
			'notices.autoConnectHeldTitle' => ({required Object name}) => '${name} wurde nicht automatisch verbunden',
			'notices.autoConnectHeld' => ({required Object name}) => 'Diese App hat beim letzten Verbindungsaufbau zu ${name} nicht mehr reagiert, daher hat sie es diesmal gelassen, statt das erneut zu riskieren. Prüfe, ob das Funkgerät eingeschaltet und das Kabel eingesteckt ist, und drücke dann in den Einstellungen bei diesem Funkgerät auf Verbinden.',
			'notices.keychainMoveTitle' => 'Einige Passwörter konnten nicht verschoben werden',
			'notices.keychainMove' => 'Ham2K Power Logger bewahrt Passwörter und Anmeldungen jetzt unter eigenem Namen im Schlüsselbund auf, aber einige von deinen konnten noch nicht dorthin verschoben werden. Bis du dich entscheidest, werden sie weiter dort verwendet, wo sie sind. Wähle „Erneut versuchen“ für einen neuen Versuch – macOS fragt dich möglicherweise nach dem Passwort deines Schlüsselbunds „Anmeldung“ – oder fahre ohne sie fort und gib sie dort, wo sie gebraucht werden, erneut ein.',
			'notices.keychainMoveRetry' => 'Erneut versuchen',
			'notices.keychainMoveContinue' => 'Ohne sie fortfahren',
			'notices.syncAccountReplacedTitle' => 'Dieser Mac synchronisiert mit einem neuen Konto',
			'notices.so2rSplit' => ({required Object radio}) => 'Funkgerät ${radio} arbeitet unter SO2R im Split.',
			'notices.so2rSplitEnd' => 'Split beenden',
			'notices.syncAccountReplaced' => ({required Object account, required Object previous}) => 'Die App konnte die Sync-Identität dieses Macs nicht mitnehmen, als sie ihre Passwörter im Schlüsselbund verschoben hat, daher hat der Sync-Server ihm ein neues Konto (#${account}) zugewiesen, und dein Log wird jetzt dorthin synchronisiert. Um stattdessen mit deinem bisherigen Konto (#${previous}) zu synchronisieren, verknüpfe diesen Mac in den Sync-Einstellungen erneut damit.',
			'syncAccount.anonymous' => ({required Object id}) => 'Anonymes Konto (#${id})',
			'syncAccount.pendingConfirmation' => ({required Object email}) => '${email} (Bestätigung ausstehend)',
			'syncAccount.pendingConfirmationWithId' => ({required Object email, required Object id}) => '${email} (Bestätigung ausstehend - #${id})',
			'deepLink.needsAnOperation' => 'Starte zuerst einen Betrieb und sende diesen Kontakt dann erneut',
			'deepLink.waitingInOperation' => 'Dieser Kontakt wartet im Betrieb hinter diesem Bildschirm',
			'deepLink.waitingInChasing' => 'Dieser Kontakt wartet in der Jagd, hinter diesem Bildschirm',
			'deepLink.unknownActivities' => ({required Object refs}) => 'Dieses Gerät hat keine Aktivität für ${refs}, daher wurden diese Referenzen weggelassen',
			'deepLink.activitiesUnavailable' => ({required Object refs}) => 'Deine Aktivitäten waren nicht erreichbar, daher wurde ${refs} weggelassen – versuche es noch einmal mit dem Link',
			'deepLink.askTitle' => ({required Object sender}) => 'Link von ${sender}',
			'deepLink.askTitleUnknown' => 'Link von einer anderen App',
			'deepLink.askTune' => ({required Object where}) => 'Funkgerät auf ${where} abstimmen?',
			'deepLink.askQso' => ({required Object calls}) => 'Felder für einen Kontakt mit ${calls} ausfüllen?',
			'deepLink.askQsoTuned' => ({required Object calls, required Object where}) => 'Felder für einen Kontakt mit ${calls} ausfüllen und Funkgerät auf ${where} abstimmen?',
			'deepLink.askOperation' => ({required Object refs}) => 'Betrieb für ${refs} öffnen und bei Bedarf einen neuen starten?',
			'deepLink.askJoin' => 'Beitritt zum geteilten Betrieb anfragen, zu dem dieser Link gehört?',
			'deepLink.askRemember' => ({required Object sender}) => 'Bei Links von ${sender} nicht mehr fragen',
			'deepLink.askRememberUnknown' => 'Bei Links von anderen Apps nicht mehr fragen',
			'deepLink.allow' => 'Erlauben',
			'deepLink.deny' => 'Ablehnen',
			'confirmDevice.title' => 'Gerät bestätigen',
			'confirmDevice.codePrompt' => 'Gib den Code ein, der auf dem Gerät angezeigt wird, das diesem Konto beitreten möchte.',
			'confirmDevice.code' => 'Code',
			'confirmDevice.lookUp' => 'Nachschlagen',
			'confirmDevice.codeNotFound' => 'Keine Anfrage passt zu diesem Code. Codes laufen nach 10 Minuten ab – lass dir vom anderen Gerät einen neuen anzeigen.',
			'confirmDevice.linkExpired' => 'Dieser Link ist abgelaufen. Lass das andere Gerät einen neuen QR-Code anzeigen.',
			'confirmDevice.areYouSure' => ({required Object device}) => 'Soll ${device} mit diesem Konto verknüpft werden?',
			'confirmDevice.unnamedDevice' => 'ein unbenanntes Gerät',
			'confirmDevice.grantWarning' => 'Es kann dann jeden Betrieb und jedes QSO in diesem Konto lesen und ändern.',
			'confirmDevice.needsSyncTitle' => 'Dieses Gerät synchronisiert noch nicht',
			'confirmDevice.needsSyncText' => 'Schalte den Sync mit Ham2K Log Filer ein und verknüpfe dieses Gerät mit einem Konto, bevor es ein weiteres Gerät aufnehmen kann.',
			'confirmDevice.malformedRequest' => 'Der Sync-Server hat eine Anfrage gesendet, die diese App nicht lesen konnte. Lass es das andere Gerät erneut versuchen.',
			'confirmDevice.linkIt' => 'Gerät verknüpfen',
			'switchAccounts.noAccountDetails' => 'Noch keine Kontodetails',
			'switchAccounts.currentAccount' => 'Aktuelles Konto',
			'switchAccounts.otherAccounts' => 'Andere Konten',
			'switchAccounts.linkToAnother' => 'Mit einem anderen Konto verknüpfen',
			'switchAccounts.linkWithSibling' => 'Mit anderer Ham2K-App verknüpfen',
			'switchAccounts.linkWithPolo' => 'Mit Konto der älteren Version verknüpfen',
			'switchAccounts.linkWithSiblingDescription' => 'Du hast eine weitere Ham2K-App installiert. Verknüpfe mit dem Konto, das dort verwendet wird.',
			'switchAccounts.siblingPrompt' => ({required Object app}) => 'Bestätige die Anfrage in ${app} und komm dann hierher zurück.',
			'switchAccounts.openSiblingAgain' => ({required Object app}) => '${app} erneut öffnen',
			'switchAccounts.siblingNoGrant' => 'Hat nicht geklappt? Öffne sie erneut oder geh zurück und verknüpfe auf andere Weise.',
			'switchAccounts.siblingOpenFailed' => ({required Object app}) => '${app} konnte nicht geöffnet werden.',
			'switchAccounts.siblingLinkRenewed' => ({required Object app}) => 'Der Link ist abgelaufen, und ein neuer ist bereit – öffne ${app} erneut.',
			'switchAccounts.tryAgain' => 'Erneut versuchen',
			'switchAccounts.linkWithQr' => 'Mit QR-Code verknüpfen',
			'switchAccounts.linkWithQrDescription' => 'Scanne ihn mit einem Gerät, das das Konto bereits verwendet',
			'switchAccounts.linkWithEmail' => 'Mit E-Mail-Adresse verknüpfen',
			'switchAccounts.linkWithEmailDescription' => 'Bestätige mit einem Code oder einem E-Mail-Link',
			'switchAccounts.enterEmailPrompt' => 'Gib die E-Mail-Adresse des Kontos ein, das dieses Gerät verwenden soll.',
			'switchAccounts.emailAddress' => 'E-Mail-Adresse',
			'switchAccounts.linkAccount' => 'Konto verknüpfen',
			'switchAccounts.copiedCode' => 'Code in die Zwischenablage kopiert',
			'switchAccounts.copyCode' => 'Code kopieren',
			'switchAccounts.codePrompt' => ({required Object email}) => 'Öffne die Ham2K-App auf einem Gerät, das bereits mit ${email} verknüpft ist, und gib diesen Code ein, um die Anfrage zu bestätigen:',
			'switchAccounts.waitingForConfirmation' => 'Warte auf Bestätigung…',
			'switchAccounts.sendEmailInstead' => 'Stattdessen eine Bestätigungs-E-Mail senden',
			'switchAccounts.emailSent' => ({required Object email}) => 'Eine E-Mail wurde an ${email} gesendet. Öffne sie und bestätige die Anfrage, um dieses Gerät zu verknüpfen.',
			'switchAccounts.resendEmail' => 'E-Mail erneut senden',
			'switchAccounts.qrPrompt' => 'Scanne diesen QR-Code mit einem Gerät, das bereits mit dem gewünschten Konto verknüpft ist – zum Beispiel mit einer Ham2K-App auf deinem Handy.',
			'switchAccounts.serverUnreachable' => 'Der Sync-Server konnte nicht erreicht werden. Versuche es später erneut.',
			'switchAccounts.emailRequired' => 'Gib zum Verknüpfen eine E-Mail-Adresse ein.',
			'switchAccounts.noAccountForEmail' => ({required Object email}) => 'Kein Konto für ${email} gefunden.',
			'switchAccounts.serverRejected' => ({required Object error}) => 'Der Sync-Server hat die Anfrage abgelehnt: ${error}',
			'switchAccounts.noLinkCode' => 'Der Sync-Server hat keinen Verknüpfungscode zurückgegeben. Versuche es später erneut.',
			'switchAccounts.noConfirmationCode' => 'Der Sync-Server hat keinen Bestätigungscode gesendet. Versuche es später erneut.',
			'switchAccounts.switchNotAccepted' => 'Dieses Konto hat den Wechsel nicht angenommen. Versuche stattdessen, es mit einer E-Mail-Adresse zu verknüpfen.',
			'switchAccounts.requestFailed' => 'Bei der Kommunikation mit dem Sync-Server ist etwas schiefgelaufen. Versuche es später erneut.',
			'switchAccounts.qsoCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} QSO', other: '${count} QSOs', ), 
			'switchAccounts.operationCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} Betrieb', other: '${count} Betriebe', ), 
			'qsonImport.title' => 'QSON-Betrieb importieren',
			'qsonImport.description' => 'Neuen Betrieb aus einer QSON-Datei erstellen, wie sie der Entwicklermodus hier oder in PoLo exportiert.',
			'qsonImport.importing' => ({required Object filename}) => 'Importiere ${filename}…',
			'qsonImport.failed' => ({required Object filename, required Object error}) => '${filename} konnte nicht importiert werden: ${error}',
			'qsonImport.pickerFailed' => ({required Object error}) => 'Es konnte keine Datei zum Importieren geöffnet werden: ${error}',
			'qsonImport.notUtf8' => ({required Object filename}) => '${filename} ist kein UTF-8-Text, also keine QSON-Datei',
			'qsonImport.notJson' => ({required Object filename}) => '${filename} ist keine JSON-Datei, also keine QSON-Datei',
			'qsonImport.notOperation' => ({required Object filename}) => '${filename} enthält keinen QSON-Betrieb',
			'qsonImport.busy' => 'Ein Import läuft bereits. Warte, bis er fertig ist, bevor du einen weiteren startest.',
			'adifImport.title' => 'QSOs aus ADIF importieren',
			'adifImport.reading' => ({required Object filename}) => 'Lese ${filename}…',
			'adifImport.comparing' => ({required Object filename}) => 'Vergleiche ${filename} mit früheren Importen…',
			'adifImport.totalInFile' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} Eintrag', other: '${formatted} Einträge', ), 
			'adifImport.totalInFileUnique' => ({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${total} Einträge, ${unique} eindeutiges QSO', other: '${total} Einträge, ${unique} eindeutige QSOs', ), 
			'adifImport.alreadyLogged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} bereits in deinem Log', other: '${formatted} bereits in deinem Log', ), 
			'adifImport.importedBefore' => ({required Object date}) => 'Diese Datei wurde bereits am ${date} importiert',
			'adifImport.downloadCopy' => 'Herunterladen',
			'adifImport.copyUnavailable' => ({required Object filename}) => 'Die Kopie von ${filename} konnte nicht heruntergeladen werden.',
			'adifImport.noCopyKept' => ({required Object filename}) => 'Es wird keine Kopie von ${filename} aufbewahrt.',
			'adifImport.copySaved' => ({required Object location}) => 'Unter ${location} gespeichert',
			'adifImport.copySavedNamed' => ({required Object names}) => '${names} gespeichert',
			'adifImport.deletedSkipped' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} aus deinem Log gelöscht, daher nicht erneut importiert', other: '${formatted} aus deinem Log gelöscht, daher nicht erneut importiert', ), 
			'adifImport.stationCallTitle' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Bei ${count} QSO fehlt die Angabe, mit welchem Rufzeichen es geführt wurde', other: 'Bei ${formatted} QSOs fehlt die Angabe, mit welchem Rufzeichen sie geführt wurden', ), 
			'adifImport.stationCallLabel' => 'Importieren als',
			'adifImport.stationCallConfirm' => 'Fortfahren',
			'adifImport.willImport' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} wird importiert', other: '${formatted} werden importiert', ), 
			'adifImport.newContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} neuer Kontakt', other: '${formatted} neue Kontakte', ), 
			'adifImport.merging' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} wird mit einem vorhandenen Kontakt zusammengeführt', other: '${formatted} werden mit vorhandenen Kontakten zusammengeführt', ), 
			'adifImport.showChanges' => 'Änderungen anzeigen',
			'adifImport.hideChanges' => 'Änderungen ausblenden',
			'adifImport.replacedValue' => ({required Object field, required Object was, required Object now}) => '${field}: ${was} → ${now}',
			'adifImport.emptyValue' => '(leer)',
			'adifImport.filledFields' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} leeres Feld ausgefüllt', other: '${formatted} leere Felder ausgefüllt', ), 
			'adifImport.moreContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'und ${count} weiterer Kontakt', other: 'und ${formatted} weitere Kontakte', ), 
			'adifImport.noReplacements' => 'Nichts in deinem Log wird ersetzt',
			'adifImport.unusable' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} kann nicht importiert werden (kein Rufzeichen)', other: '${formatted} können nicht importiert werden (kein Rufzeichen)', ), 
			'adifImport.flagged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} sollte genauer geprüft werden', other: '${formatted} sollten genauer geprüft werden', ), 
			'adifImport.missingRefs' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Referenzen und Bestätigungen konnten für ${count} Kontakt nicht gelesen werden', other: 'Referenzen und Bestätigungen konnten für ${formatted} Kontakte nicht gelesen werden', ), 
			'adifImport.partialRefs' => ({required num count, required Object programs, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Referenzen oder Bestätigungen von ${programs} sind für ${count} Kontakt möglicherweise unvollständig', other: 'Referenzen oder Bestätigungen von ${programs} sind für ${formatted} Kontakte möglicherweise unvollständig', ), 
			'adifImport.stackingTypesUnknown' => 'Zusammengeführte Kontakte können eine Referenz verlieren – die Aktivitäten konnten nicht angeben, welche Typen sich kombinieren lassen. Brich ab und versuche es erneut, um das zu vermeiden.',
			'adifImport.nothingToImport' => 'Nichts in dieser Datei kann importiert werden',
			'adifImport.confirm' => 'Import',
			'adifImport.importing' => ({required Object filename}) => 'Importiere ${filename}…',
			'adifImport.imported' => ({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} Kontakt aus ${filename} importiert', other: '${formatted} Kontakte aus ${filename} importiert', ), 
			'adifImport.failed' => ({required Object filename, required Object error}) => '${filename} konnte nicht importiert werden: ${error}',
			'adifImport.notAdif' => ({required Object filename}) => '${filename} sieht nicht wie eine ADIF-Datei aus',
			'adifImport.needsManage' => 'Nur der Eigentümer oder ein Verwalter dieses geteilten Betriebs kann Dateien dorthin importieren',
			'adifImport.needsAccountManage' => 'Nur der Eigentümer oder ein Verwalter dieses Kontos kann Dateien dorthin importieren',
			'adifImport.stationWarning' => ({required Object calls, required Object station}) => 'Warnung: Diese ADIF-Datei enthält QSOs von ${calls}, sie werden aber als ${station} importiert, wenn du fortfährst.',
			'adifImport.stationCallJoin' => ' und ',
			'adifImport.noDate' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} hat kein Datum und kann nicht importiert werden', other: '${formatted} haben kein Datum und können nicht importiert werden', ), 
			'adifImport.activationFound' => ({required Object refs}) => 'Diese Datei enthält eine Aktivierung von ${refs}.',
			'adifImport.addActivation' => 'Zu diesem Betrieb hinzufügen',
			'adifImport.recordFailed' => ({required Object filename}) => 'Der Vermerk über den Import von ${filename} konnte nicht gespeichert werden, daher wird bei einem erneuten Import nicht angezeigt, dass die Datei schon einmal importiert wurde.',
			'adifImport.shortfall' => ({required Object written, required Object planned}) => 'Nur ${written} von ${planned} konnten übernommen werden – das Log hat sich geändert, während du dich entschieden hast.',
			'adifImport.busy' => 'Ein Import läuft bereits. Warte, bis er fertig ist, bevor du einen weiteren startest.',
			'adifImport.tooMany' => ({required Object filename, required Object limit}) => '${filename} enthält mehr als ${limit} QSOs, das Maximum, das ein Betrieb auf einmal importieren kann.',
			'adifImport.tooManyDeveloper' => ({required Object filename, required Object limit}) => '${filename} enthält mehr als ${limit} QSOs. Der ADIF-Import in einen Betrieb ist dafür gedacht, ein paar QSOs hinzuzufügen, nicht ein großes Log einzulesen – nutze dafür die Logs-Ansicht. Im Entwicklermodus kannst du die Datei trotzdem importieren, wenn du dir sicher bist.',
			'adifImport.importAnyway' => 'Trotzdem importieren',
			'offline.statusOffline' => 'Internet: OFFLINE',
			'offline.statusOnline' => 'Internet: verbunden',
			'offline.noRoute' => 'Überhaupt keine Netzwerkverbindung.',
			'offline.unreachable' => 'Das Netzwerk steht, aber kein Server antwortet – oft ein Zeichen für eine Anmeldeseite, die in einem Browser wartet.',
			'offline.reachable' => 'Alle Dienste antworten wie erwartet.',
			'offline.whatStops' => 'Abfragen, Spots und Datendateien sind pausiert. Logging und Sync mit Geräten in der Nähe nicht.',
			'offline.servicesTitle' => 'Dienste',
			'offline.noServices' => 'Noch hat sich kein Dienst gemeldet.',
			'offline.lastSuccess' => ({required Object when}) => 'Zuletzt vor ${when} geantwortet',
			'offline.neverSucceeded' => 'Hat noch nicht geantwortet',
			'offline.nextAttempt' => ({required Object when}) => 'Nächster Versuch in ${when}',
			'offline.nextAttemptNow' => 'Nächster Versuch fällig',
			'offline.retry' => 'Jetzt erneut versuchen',
			'offline.retrying' => 'Versuche…',
			'offline.retryReached' => 'Wieder online.',
			_ => null,
		} ?? switch (path) {
			'offline.retryUnreachable' => 'Immer noch keine Antwort.',
			'offline.retryNotAttempted' => 'Gerade nichts zu senden.',
			'offline.retryThrottled' => 'Gerade erst versucht – einen Moment Geduld.',
			'offline.retryDisabled' => 'Sync ist ausgeschaltet, daher gibt es nichts, womit geprüft werden kann.',
			'offline.syncService' => 'Ham2K LoFi Sync',
			'offline.retryInFlight' => 'Versuche es bereits – einen Moment.',
			'exportSettings.defaultsDescription' => 'Grundeinstellungen für alle Exporte, mit getrennten Dateinamen- und Titelvorlagen für Referenzaktivitäten und andere Aktivitäten. Jede Exportart kann eigene Standardwerte oder benutzerdefinierte Einstellungen mitbringen.',
			'exportSettings.referenceActivities' => 'Referenzaktivitäten',
			'exportSettings.otherActivities' => 'Andere Aktivitäten',
			'exportSettings.adifFields' => 'ADIF-Felder',
			'exportSettings.loadFailed' => 'Exporteinstellungen konnten nicht geladen werden.',
			'exportSettings.retry' => 'Erneut versuchen',
			'exportSettings.compactFileNamesDescriptionOn' => 'Kompakte Dateinamen werden verwendet, z.B. N0CALL@US-1234-20260715.adi.',
			'exportSettings.compactFileNamesDescriptionOff' => 'Beschreibende Dateinamen werden verwendet, z.B. 2026-07-15 N0CALL at US-1234.adi.',
			'exportSettings.includePrivateDataDescriptionOn' => 'Namen, Adressen, E-Mails, Notizen und genaue Standorte werden in ADIF-Dateien aufgenommen.',
			'exportSettings.includePrivateDataDescriptionOff' => 'Namen, Adressen, E-Mails und Notizen werden weggelassen; Standorte werden auf 6-stellige Grids begrenzt.',
			'exportSettings.includeLookupDataDescriptionOn' => 'Informationen von Rufzeichen-Nachschlagediensten werden aufgenommen.',
			'exportSettings.includeLookupDataDescriptionOff' => 'Informationen von Rufzeichen-Nachschlagediensten werden weggelassen; manuell eingegebene Werte bleiben erhalten.',
			'exportSettings.customTemplatesDescriptionOn' => 'Deine eigenen Vorlagen sind aktiv und können unten bearbeitet werden.',
			'exportSettings.customTemplatesDescriptionOff' => 'Standardvorlagen sind aktiv. Deine eigenen Vorlagen bleiben für später erhalten.',
			'exportSettings.type' => 'Exportart',
			'exportSettings.defaults' => 'Standardwerte',
			'exportSettings.includeLookupData' => 'Abfragedaten einbeziehen',
			'exportSettings.customTemplates' => 'Eigene Vorlagen',
			'exportSettings.filenameTemplate' => 'Dateiname-Vorlage',
			'exportSettings.compactFilenameTemplate' => 'Vorlage für kompakten Dateinamen',
			'exportSettings.titleTemplate' => 'Titel-Vorlage',
			'exportSettings.adifNotesTemplate' => 'ADIF QSO Notizen',
			'exportSettings.adifCommentTemplate' => 'ADIF QSO Kommentare',
			'exportSettings.adifQslMessageTemplate' => 'ADIF QSL Nachricht',
			'exportSettings.shared' => 'Die Einstellungen gelten für jede Erweiterung, die diese Exportart verwendet.',
			'templateEditor.previewLabel' => 'Vorschau:',
			'templateEditor.reset' => 'Zurücksetzen',
			'templateEditor.docs' => 'Doku zu Vorlagen',
			'templateEditor.preview' => 'Beispielvorschau',
			'templateEditor.reference' => 'Vorlagenreferenz',
			'templateEditor.attributes' => 'Verfügbare Attribute',
			'templateEditor.filters' => 'Filter',
			'templateEditor.flowControl' => 'Ablaufsteuerung',
			'templateEditor.unavailable' => 'Die Vorschau ist erst verfügbar, wenn die Erweiterungen bereit sind.',
			'templateEditor.empty' => '(leere Ausgabe)',
			'fileOpen.dropHint' => 'Lege deine Datei hier ab',
			'fileOpen.chooseTitle' => ({required Object filename}) => '${filename} öffnen',
			'fileOpen.cannotOpen' => ({required Object filename}) => '${filename} kann nicht geöffnet werden',
			'fileOpen.cannotOpenDetail' => 'Wir erkennen den Inhalt dieser Datei nicht',
			'fileOpen.installExtension' => 'Erweiterung installieren',
			'fileOpen.importKeyboardShortcuts' => 'Als Tastenkürzelsatz importieren',
			'fileOpen.importCwMessages' => 'Als CW-Nachrichtensatz importieren',
			'fileOpen.importVoiceMessages' => 'Als Sprachnachrichtensatz importieren',
			'fileOpen.importTheme' => 'Als Design importieren',
			'fileOpen.importIntoLogs' => 'In Logs importieren',
			'fileOpen.importInto' => ({required Object name}) => 'In ${name} importieren',
			'fileOpen.importAsOperation' => 'Als neuen Betrieb importieren',
			'fileOpen.importLayoutInto' => ({required Object view}) => 'Als Layout für ${view} importieren',
			'fileOpen.importChaseClaims' => 'In Jagd importieren',
			'sharedOperations.joined' => 'Du bist einem geteilten Betrieb beigetreten',
			'sharedOperations.joinedFor' => ({required Object owner}) => 'Du bist einem geteilten Betrieb von ${owner} beigetreten',
			'sharedOperations.asked' => 'Du hast den Beitritt angefragt. Der Eigentümer oder ein Verwalter entscheidet',
			'sharedOperations.askedTo' => ({required Object title, required Object owner}) => 'Du hast den Beitritt zu ${title} angefragt. ${owner} oder ein Verwalter entscheidet',
			'sharedOperations.unknownCode' => 'Kein geteilter Betrieb hat diesen Beitrittscode',
			'sharedOperations.removed' => 'Dieses Gerät wurde aus diesem Betrieb entfernt',
			'sharedOperations.rateLimited' => 'Zu viele Versuche. Versuche es später erneut',
			'sharedOperations.rateLimitedFor' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Zu viele Versuche. Versuche es in ${count} Minute erneut', other: 'Zu viele Versuche. Versuche es in ${count} Minuten erneut', ), 
			'sharedOperations.ownOperation' => 'Das ist einer deiner eigenen Betriebe',
			'sharedOperations.unexpected' => 'Beitritt fehlgeschlagen: Die Antwort wurde nicht verstanden',
			'sharedOperations.noAccount' => 'Schalte Sync in den Einstellungen ein, um einem geteilten Betrieb beizutreten',
			'sharedOperations.failed' => ({required Object error}) => 'Beitritt fehlgeschlagen: ${error}',
			'sharedOperations.unavailable' => 'Der Sync-Server konnte für den Beitritt nicht erreicht werden',
			'sharedOperations.noNearby' => 'Kein Gerät in der Nähe hat diesen Beitrittscode, und der Sync-Server ist nicht erreichbar',
			'sharedOperations.request' => ({required Object call}) => '${call} möchte beitreten',
			'sharedOperations.requestTo' => ({required Object call, required Object title}) => '${call} möchte ${title} beitreten',
			'sharedOperations.requestOpen' => 'Öffnen',
			'sharedOperations.joinedTo' => ({required Object title}) => 'Du bist ${title} beigetreten',
			'sharedOperations.declinedFor' => ({required Object owner}) => 'Deine Anfrage, dem geteilten Betrieb von ${owner} beizutreten, wurde abgelehnt',
			'sharedOperations.declined' => 'Deine Anfrage, einem geteilten Betrieb beizutreten, wurde abgelehnt',
			'sharedOperations.recoverFrom' => ({required Object title, required Object device}) => '${title} von ${device} wiederherstellen?',
			'sharedOperations.recoverAnyFrom' => ({required Object device}) => 'Deinen geteilten Betrieb von ${device} wiederherstellen?',
			'sharedOperations.recover' => 'Wiederherstellen',
			'sharedOperations.recoverLater' => 'Nicht jetzt',
			'sharedOperations.proposed.kept' => ({required Object title}) => 'Mitglieder haben ${title} aufbewahrt, während deine Geräte abwesend waren',
			'sharedOperations.proposed.keptAny' => 'Mitglieder haben einen deiner geteilten Betriebe aufbewahrt, während deine Geräte abwesend waren',
			'sharedOperations.proposed.review' => 'Prüfen',
			'sharedOperations.proposed.title' => 'Was Mitglieder aufbewahrt haben',
			'sharedOperations.proposed.body' => 'Während deine Geräte abwesend waren, haben die Geräte von Mitgliedern diesen geteilten Betrieb aufbewahrt. Nimm ihn an, um ihn mit allem, was sie aufbewahrt haben, zu deinen Logs hinzuzufügen.',
			'sharedOperations.proposed.station' => ({required Object call}) => 'Station: ${call}',
			'sharedOperations.proposed.qsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${count} Kontakt', other: '${count} Kontakte', ), 
			'sharedOperations.proposed.members' => ({required Object calls}) => 'Aufbewahrt von ${calls}',
			'sharedOperations.proposed.accept' => 'Annehmen',
			'sharedOperations.proposed.unreadable' => 'Was Mitglieder aufbewahrt haben, konnte nicht gelesen werden. Versuche es später erneut',
			'sharedOperations.proposed.gone' => 'Für diesen Betrieb wartet nichts mehr',
			'sharedOperations.proposed.notTaken' => 'Dieser Betrieb konnte nicht zu deinen Logs hinzugefügt werden',
			'sharedOperations.proposed.noRecord' => 'Mitglieder haben Kontakte aufbewahrt, aber nicht den Betrieb selbst. Versuche es erneut, sobald sie synchronisiert haben',
			'sharedOperations.ended.offer' => ({required Object title}) => '${title} ist beendet. Eine Kopie in deinen Logs behalten?',
			'sharedOperations.ended.offerAny' => 'Ein geteilter Betrieb ist beendet. Eine Kopie in deinen Logs behalten?',
			'sharedOperations.ended.keep' => 'Kopie behalten',
			'sharedOperations.ended.noThanks' => 'Nein danke',
			'sharedOperations.ended.notKept' => ({required Object title}) => 'Als Kopie konnte ${title} nicht behalten werden. Erneut versuchen?',
			'sharedOperations.ended.untitled' => 'ein geteilter Betrieb',
			'sharedOperations.ended.purgedEnded' => ({required Object title}) => 'Das Teilen ist beendet, daher wurde ${title} von diesem Gerät entfernt',
			'sharedOperations.ended.purgedRemoved' => ({required Object title}) => 'Du wurdest als Mitglied entfernt, daher wurde ${title} von diesem Gerät entfernt',
			'sharedOperations.ended.purgedLeft' => ({required Object title}) => 'Du hast den Betrieb verlassen, daher wurde ${title} von diesem Gerät entfernt',
			'sharedOperations.noAnswer' => 'Das Gerät in der Nähe mit diesem Beitrittscode hat nicht geantwortet. Versuche es erneut',
			'sharedOperations.refused.title' => 'Änderung nicht gespeichert',
			'sharedOperations.refused.sharingEnded' => 'Dieser geteilte Betrieb ist beendet. Du kannst ihn noch lesen, aber nicht mehr ändern',
			'sharedOperations.refused.notAdmitted' => 'Dieses Gerät nimmt derzeit nicht an diesem geteilten Betrieb teil und kann ihn daher nicht ändern',
			'sharedOperations.refused.noMaker' => 'Sync muss eingeschaltet und mit deinem Konto verbunden sein, um in diesem geteilten Betrieb zu loggen',
			'sharedOperations.refused.viewOnly' => 'Du kannst diesen geteilten Betrieb ansehen, aber nicht darin loggen',
			'sharedOperations.refused.notOwnContact' => 'In diesem geteilten Betrieb kannst du nur die Kontakte ändern, die dieses Gerät geloggt hat',
			'sharedOperations.refused.needsManage' => 'Nur der Eigentümer oder ein Verwalter dieses geteilten Betriebs kann das ändern',
			'sharedOperations.refused.needsOwner' => 'Nur der Eigentümer dieses geteilten Betriebs kann das ändern',
			'diagInfo.title' => 'Diagnoseinformationen',
			'diagInfo.gathering' => 'Sammle Diagnoseinformationen…',
			'diagInfo.copy' => 'Kopieren',
			'diagInfo.copied' => 'Diagnoseinformationen in die Zwischenablage kopiert',
			'diagInfo.send' => 'An Server senden',
			'diagInfo.sent' => 'Gesendet. Vielen Dank!',
			'diagInfo.notSent' => 'Dieser Build kann keine Berichte senden. Kopiere stattdessen den Text und schick ihn uns',
			'diagInfo.sendFailed' => 'Der Bericht konnte nicht gesendet werden. Kopiere stattdessen den Text und schick ihn uns',
			'diagInfo.offline' => 'Du bist offline. Kopiere stattdessen den Text und schick ihn uns',
			'diagInfo.copyFailed' => 'Der Text konnte nicht kopiert werden. Wähle ihn stattdessen aus und kopiere ihn',
			'wrapped.title' => ({required Object year}) => '${year} Wrapped',
			'wrapped.close' => 'Wrapped schließen',
			'wrapped.previous' => 'Vorherige Folie',
			'wrapped.next' => 'Nächste Folie',
			'wrapped.shareMessage' => ({required Object year}) => 'Mein ${year} auf den Bändern, mit Ham2K Power Logger #Ham2KWrapped',
			'wrapped.fileName' => ({required Object year, required Object slide}) => 'wrapped-${year}-${slide}',
			'wrapped.shareFailed' => 'Die Folie konnte nicht geteilt werden. Versuche es erneut.',
			'wrapped.saveFailed' => ({required Object error}) => 'Die Folie konnte nicht gespeichert werden: ${error}',
			'wrapped.copyFailed' => 'Die Zwischenablage hat das Bild nicht angenommen. Versuche es erneut.',
			'wrapped.footer.whose' => ({required Object call}) => '${call}\'s',
			'wrapped.intro.kicker' => 'Dein',
			'wrapped.intro.onTheAir' => 'auf den Bändern',
			'wrapped.intro.counting' => ({required Object percent}) => 'Stimme ab… ${percent}%',
			'wrapped.intro.error' => 'Dein Log konnte nicht gelesen werden',
			'wrapped.intro.notEnough' => ({required Object count, required Object year}) => 'Wrapped braucht ${count} QSOs im Jahr ${year}',
			'wrapped.intro.swipe' => 'Wische nach oben, um dein Jahr auszupacken!',
			'wrapped.intro.swipeDesktop' => 'Scrolle nach unten, um dein Jahr auszupacken!',
			'wrapped.totals.kicker' => 'Dieses Jahr stehen in deinem Log',
			'wrapped.totals.qsos' => 'QSOs',
			'wrapped.totals.operations' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'in ${fmtCount} Betrieb', other: 'in ${fmtCount} Betrieben', ), 
			'wrapped.totals.days' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'an ${fmtCount} Tag', other: 'an ${fmtCount} verschiedenen Tagen', ), 
			'wrapped.totals.hours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'über eine Stunde auf den Bändern', other: 'über ${fmtCount} Stunden auf den Bändern', ), 
			'wrapped.totals.minutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'über eine Minute auf den Bändern', other: 'über ${fmtCount} Minuten auf den Bändern', ), 
			'wrapped.totals.everyMinutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${fmtCount} Minute', other: '${fmtCount} Minuten', ), 
			'wrapped.totals.everyHours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${fmtCount} Stunde', other: '${fmtCount} Stunden', ), 
			'wrapped.totals.every' => ({required Object every}) => 'Das ist ein QSO alle ${every},',
			'wrapped.totals.allYear' => 'das ganze Jahr über.',
			'wrapped.bandsModes.kicker' => 'Zu Hause warst du auf',
			'wrapped.bandsModes.busiest' => ({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${freq} · ${fmtCount} QSO', other: '${freq} · ${fmtCount} QSOs', ), 
			'wrapped.bandsModes.cwLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Mit ${fmtCount} CW-QSO bist du', other: 'Mit ${fmtCount} CW-QSOs bist du', ), 
			'wrapped.bandsModes.phoneLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Mit ${fmtCount} Phone-QSO bist du', other: 'Mit ${fmtCount} Phone-QSOs bist du', ), 
			'wrapped.bandsModes.dataLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Mit ${fmtCount} Digital-QSO bist du', other: 'Mit ${fmtCount} Digital-QSOs bist du', ), 
			'wrapped.bandsModes.cwPersona' => 'ein CW-Kenner',
			'wrapped.bandsModes.phonePersona' => 'eine Stimme im Äther',
			'wrapped.bandsModes.dataPersona' => 'ein Digital-Flüsterer',
			'wrapped.activations.kicker' => 'Draußen aktiviert hast du',
			'wrapped.activations.countLine' => ({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'in ${fmtCount} vollständiger ${program}-Aktivierung', other: 'in ${fmtCount} vollständigen ${program}-Aktivierungen', ), 
			'wrapped.activations.favorite' => 'Dein Lieblingsplatz',
			'wrapped.activations.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${fmtCount} Aktivierung', other: '${fmtCount} Aktivierungen', ), 
			'wrapped.hunting.kicker' => 'Vom anderen Ende aus gejagt hast du',
			'wrapped.hunting.countLine' => ({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'in ${fmtCount} ${program}-QSO', other: 'in ${fmtCount} ${program}-QSOs', ), 
			'wrapped.hunting.favorite' => 'Darauf kamst du immer wieder zurück',
			'wrapped.hunting.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${fmtCount} QSO', other: '${fmtCount} QSOs', ), 
			'wrapped.programRefs' => ({required Object program, required Object unit}) => '${program}-${unit}',
			'wrapped.programs.pota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Park', other: 'Parks', ), 
			'wrapped.programs.sota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Gipfel', other: 'Gipfel', ), 
			'wrapped.programs.wwff' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Naturschutzgebiet', other: 'Naturschutzgebiete', ), 
			'wrapped.programs.gma' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Gipfel', other: 'Gipfel', ), 
			'wrapped.programs.wwbota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Bunker', other: 'Bunker', ), 
			'wrapped.programs.blha' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Leuchtturm', other: 'Leuchttürme', ), 
			'wrapped.programs.ela' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Leuchtturm', other: 'Leuchttürme', ), 
			'wrapped.programs.bca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Burg', other: 'Burgen', ), 
			'wrapped.programs.eca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Burg', other: 'Burgen', ), 
			'wrapped.programs.wca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Burg', other: 'Burgen', ), 
			'wrapped.programs.llota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'See', other: 'Seen', ), 
			'wrapped.programs.siota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Silo', other: 'Silos', ), 
			'wrapped.programs.tota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Turm', other: 'Türme', ), 
			'wrapped.programs.mota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Mühle', other: 'Mühlen', ), 
			'wrapped.programs.zlota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Ort', other: 'Orte', ), 
			'wrapped.programs.pga' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Gmina', other: 'Gminas', ), 
			'wrapped.programs.generic' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Referenz', other: 'Referenzen', ), 
			'wrapped.people.kicker' => 'Gearbeitet hast du',
			'wrapped.people.stations' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'verschiedene Station', other: 'verschiedene Stationen', ), 
			'wrapped.people.once' => ({required Object fmtCount}) => '${fmtCount} davon nur einmal',
			'wrapped.people.bestie' => 'Dein bester Freund auf den Bändern',
			'wrapped.people.together' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${fmtCount} gemeinsames QSO', other: '${fmtCount} gemeinsame QSOs', ), 
			'wrapped.people.regulars' => 'Ebenfalls auf deiner Kurzwahl',
			'wrapped.people.qsos' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: '${fmtCount} QSO', other: '${fmtCount} QSOs', ), 
			'wrapped.dxcc.kicker' => 'Deine Signale erreichten',
			'wrapped.dxcc.entities' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'DXCC-Entität', other: 'DXCC-Entitäten', ), 
			'wrapped.dxcc.continents' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'auf ${fmtCount} Kontinent', other: 'auf ${fmtCount} Kontinenten', ), 
			'wrapped.dxcc.newToLog' => ({required Object fmtCount}) => '${fmtCount} neu in deinem Log',
			'wrapped.dxcc.andMore' => ({required Object fmtCount}) => 'und ${fmtCount} mehr',
			'wrapped.dxcc.mostWorked' => 'Am häufigsten gearbeitet',
			'wrapped.map.kicker' => 'Wo deine QSOs gelandet sind',
			'wrapped.map.gridSquares' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Grid', other: 'Grids', ), 
			'wrapped.map.fields' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'in ${fmtCount} Maidenhead-Großfeld', other: 'in ${fmtCount} Maidenhead-Großfeldern', ), 
			'wrapped.map.ours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'und du hast aus ${fmtCount} Grid gefunkt', other: 'und du hast aus ${fmtCount} Grids gefunkt', ), 
			'wrapped.distance.kicker' => 'Deine Signale reisten',
			'wrapped.distance.km' => 'Kilometer',
			'wrapped.distance.miles' => 'Meilen',
			'wrapped.distance.moon' => ({required Object fmtCount}) => 'Das sind ${fmtCount} Reisen zum Mond',
			'wrapped.distance.laps' => ({required Object fmtCount}) => 'Das sind ${fmtCount} Runden um die Erde',
			'wrapped.distance.partLap' => ({required Object percent}) => 'Das sind ${percent}% einer Erdumrundung',
			'wrapped.distance.longest' => 'Dein weitestes QSO erreichte',
			'wrapped.time.kicker' => 'Deine Betriebszeiten verraten',
			'wrapped.time.nightOwl' => 'Nachteule',
			'wrapped.time.nightOwlLine' => 'Nach Einbruch der Dunkelheit sind die Bänder besser',
			'wrapped.time.earlyBird' => 'Frühschicht',
			'wrapped.time.earlyBirdLine' => 'Schon vor dem Frühstück auf den Bändern',
			'wrapped.time.lunchBreak' => 'Mittagspausen-Operator',
			'wrapped.time.lunchBreakLine' => 'Pausenbrot in der einen Hand, Mikrofon in der anderen',
			'wrapped.time.weekendWarrior' => 'Wochenendkrieger',
			'wrapped.time.weekendWarriorLine' => 'Samstag und Sonntag gehören dem Funk',
			'wrapped.time.anytime' => 'Rund-um-die-Uhr-Operator',
			'wrapped.time.anytimeLine' => 'Jede Stunde ist eine gute Stunde zum Funken',
			'wrapped.time.bestHour' => ({required num count, required Object fmtCount, required Object date, required Object time}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Beste Stunde: ${fmtCount} QSO, ${date} um ${time}', other: 'Beste Stunde: ${fmtCount} QSOs, ${date} um ${time}', ), 
			'wrapped.time.busiestDay' => ({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('de'))(count, one: 'Stärkster Tag: ${date}, ${fmtCount} QSO', other: 'Stärkster Tag: ${date}, ${fmtCount} QSOs', ), 
			'wrapped.endings.kicker' => 'Deine gearbeiteten Rufzeichen enden auf',
			'wrapped.endings.kickerAll' => 'Rufzeichen mit jedem Endbuchstaben,',
			'wrapped.endings.aToZ' => 'A bis Z',
			'wrapped.endings.ofLetters' => ({required Object total}) => 'von ${total} Buchstaben',
			'wrapped.endings.all' => 'Jeder einzelne.',
			'wrapped.endings.missing' => ({required Object letters}) => 'Es fehlen noch: ${letters}',
			'wrapped.endings.missingCount' => ({required Object fmtCount}) => 'Noch ${fmtCount} Buchstaben zu finden',
			'wrapped.endings.nextYear' => 'Etwas zum Jagen fürs nächste Jahr',
			'wrapped.support.weWantTo' => 'Wir sagen',
			'wrapped.support.thankYou' => 'Danke',
			'wrapped.support.trusting' => 'dafür, dass du Ham2K all diese QSOs anvertraut hast!',
			'wrapped.support.isSupporter' => ({required Object year}) => 'und danke, dass du ${year} Unterstützer bist!',
			'wrapped.support.moreHelp' => 'Aber wir können immer mehr Hilfe gebrauchen, um dieses Projekt am Laufen zu halten.',
			'wrapped.support.isSubscriber' => 'und danke, dass du Abonnent bist!',
			'wrapped.support.badgeToo' => ({required Object year}) => 'Möchtest du auch das Abzeichen für ${year}?',
			'wrapped.support.lastChance' => ({required Object year}) => 'Das ist deine letzte Chance auf das Abzeichen für ${year}',
			'wrapped.support.openSource' => 'Diese App ist kostenlos und Open Source.',
			'wrapped.support.relyOnYou' => 'Wir sind auf die Unterstützung von Nutzern wie dir angewiesen, um dieses Projekt am Laufen zu halten!',
			'wrapped.support.sharingHelps' => 'Heute nicht? Auch das Teilen deines Wrapped hilft.',
			'wrapped.support.become' => ({required Object year}) => 'Unterstützer ${year} werden',
			'wrapped.support.contributeMore' => 'Mehr beitragen',
			'wrapped.notice.title' => 'Zeit für einen Rückblick',
			'wrapped.notice.text' => ({required Object year}) => 'auf dein ${year}',
			'wrapped.notice.go' => 'Los geht\'s!',
			'wrapped.settingsRow.title' => ({required Object year}) => '${year} Wrapped',
			'wrapped.settingsRow.description' => 'Dein Jahr im Amateurfunk!',
			_ => null,
		};
	}
}
