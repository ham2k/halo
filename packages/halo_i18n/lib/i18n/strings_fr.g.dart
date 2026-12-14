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
class TranslationsFr extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsFr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.fr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <fr>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsFr _root = this; // ignore: unused_field

	@override 
	TranslationsFr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsFr(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$fr common = _Translations$common$fr._(_root);
	@override late final _Translations$onboarding$fr onboarding = _Translations$onboarding$fr._(_root);
	@override late final _Translations$startScreen$fr startScreen = _Translations$startScreen$fr._(_root);
	@override late final _Translations$testerOverlay$fr testerOverlay = _Translations$testerOverlay$fr._(_root);
	@override late final _Translations$extensionsPanel$fr extensionsPanel = _Translations$extensionsPanel$fr._(_root);
	@override late final _Translations$home$fr home = _Translations$home$fr._(_root);
	@override late final _Translations$chase$fr chase = _Translations$chase$fr._(_root);
	@override late final _Translations$dialogs$fr dialogs = _Translations$dialogs$fr._(_root);
	@override late final _Translations$operation$fr operation = _Translations$operation$fr._(_root);
	@override late final _Translations$map$fr map = _Translations$map$fr._(_root);
	@override late final _Translations$mapsView$fr mapsView = _Translations$mapsView$fr._(_root);
	@override late final _Translations$activitiesView$fr activitiesView = _Translations$activitiesView$fr._(_root);
	@override late final _Translations$loggingControls$fr loggingControls = _Translations$loggingControls$fr._(_root);
	@override late final _Translations$formChrome$fr formChrome = _Translations$formChrome$fr._(_root);
	@override late final _Translations$qsoEditForm$fr qsoEditForm = _Translations$qsoEditForm$fr._(_root);
	@override late final _Translations$qsoList$fr qsoList = _Translations$qsoList$fr._(_root);
	@override late final _Translations$loggingPanel$fr loggingPanel = _Translations$loggingPanel$fr._(_root);
	@override late final _Translations$fyi$fr fyi = _Translations$fyi$fr._(_root);
	@override late final _Translations$callInfo$fr callInfo = _Translations$callInfo$fr._(_root);
	@override late final _Translations$settings$fr settings = _Translations$settings$fr._(_root);
	@override late final _Translations$commands$fr commands = _Translations$commands$fr._(_root);
	@override late final _Translations$commandDialog$fr commandDialog = _Translations$commandDialog$fr._(_root);
	@override late final _Translations$sets$fr sets = _Translations$sets$fr._(_root);
	@override late final _Translations$themes$fr themes = _Translations$themes$fr._(_root);
	@override late final _Translations$keyboardShortcuts$fr keyboardShortcuts = _Translations$keyboardShortcuts$fr._(_root);
	@override late final _Translations$expiredBuild$fr expiredBuild = _Translations$expiredBuild$fr._(_root);
	@override late final _Translations$staleness$fr staleness = _Translations$staleness$fr._(_root);
	@override late final _Translations$spotting$fr spotting = _Translations$spotting$fr._(_root);
	@override late final _Translations$dataFiles$fr dataFiles = _Translations$dataFiles$fr._(_root);
	@override late final _Translations$updates$fr updates = _Translations$updates$fr._(_root);
	@override late final _Translations$extensionService$fr extensionService = _Translations$extensionService$fr._(_root);
	@override late final _Translations$gpsFollower$fr gpsFollower = _Translations$gpsFollower$fr._(_root);
	@override late final _Translations$operationLocationScreen$fr operationLocationScreen = _Translations$operationLocationScreen$fr._(_root);
	@override late final _Translations$versionLabel$fr versionLabel = _Translations$versionLabel$fr._(_root);
	@override late final _Translations$notices$fr notices = _Translations$notices$fr._(_root);
	@override late final _Translations$syncAccount$fr syncAccount = _Translations$syncAccount$fr._(_root);
	@override late final _Translations$deepLink$fr deepLink = _Translations$deepLink$fr._(_root);
	@override late final _Translations$confirmDevice$fr confirmDevice = _Translations$confirmDevice$fr._(_root);
	@override late final _Translations$switchAccounts$fr switchAccounts = _Translations$switchAccounts$fr._(_root);
	@override late final _Translations$qsonImport$fr qsonImport = _Translations$qsonImport$fr._(_root);
	@override late final _Translations$adifImport$fr adifImport = _Translations$adifImport$fr._(_root);
	@override late final _Translations$offline$fr offline = _Translations$offline$fr._(_root);
	@override late final _Translations$exportSettings$fr exportSettings = _Translations$exportSettings$fr._(_root);
	@override late final _Translations$templateEditor$fr templateEditor = _Translations$templateEditor$fr._(_root);
	@override late final _Translations$fileOpen$fr fileOpen = _Translations$fileOpen$fr._(_root);
	@override late final _Translations$sharedOperations$fr sharedOperations = _Translations$sharedOperations$fr._(_root);
	@override late final _Translations$diagInfo$fr diagInfo = _Translations$diagInfo$fr._(_root);
	@override late final _Translations$wrapped$fr wrapped = _Translations$wrapped$fr._(_root);
}

// Path: common
class _Translations$common$fr extends Translations$common$en {
	_Translations$common$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get save => 'Enregistrer';
	@override String get ok => 'OK';
	@override String get cancel => 'Annuler';
	@override String get delete => 'Supprimer';
	@override String get create => 'Créer';
	@override String get error => 'Erreur';
	@override String get close => 'Fermer';
	@override String get done => 'Terminé';
	@override String get revert => 'Rétablir';
	@override String get callsign => 'Indicatif';
	@override String get clear => 'Effacer';
	@override String get dismiss => 'Ignorer';
	@override String get copyDetails => 'Copier les détails';
	@override String get expand => 'Développer';
	@override String get collapse => 'Réduire';
	@override late final _Translations$common$list$fr list = _Translations$common$list$fr._(_root);
}

// Path: onboarding
class _Translations$onboarding$fr extends Translations$onboarding$en {
	_Translations$onboarding$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get welcomeHeading => 'Bienvenue dans Ham2K Power Logger !';
	@override String get welcomeBody => 'Nous avons quelques questions pour mieux nous adapter à vos besoins.';
	@override String get skip => 'Passer';
	@override String get kContinue => 'Continuer';
	@override String get back => 'Retour';
	@override String get next => 'Suivant';
	@override String get done => 'Terminé';
	@override String get callsignTitle => 'Quel est votre indicatif ?';
	@override String get callsignBody => 'Il vous faut une licence de radioamateur pour que cette application vous soit utile';
	@override String get callsignLabel => 'Indicatif de l\'opérateur';
	@override String get alreadyHaveAccount => 'Vous avez déjà un compte ?';
	@override String get foundSiblingTitle => 'Lier un compte existant ?';
	@override String foundSiblingBody({required Object app}) => 'Nous avons trouvé ${app} sur cet appareil. Liez cette application au même compte pour retrouver votre indicatif et vos journaux.';
	@override String get foundPoloBody => 'Nous avons trouvé une ancienne version de Ham2K Portable Logger sur cet appareil. Liez cette application au même compte pour retrouver votre indicatif et vos journaux.';
	@override String get foundSiblingsBody => 'Nous avons trouvé d\'autres applications Ham2K sur cet appareil. Liez cette application à l\'un de leurs comptes pour retrouver votre indicatif et vos journaux.';
	@override String linkWithApp({required Object app}) => 'Lier avec ${app}';
	@override String get linkWithPolo => 'Lier avec le compte de l\'ancienne version';
	@override String get setUpFresh => 'Repartir de zéro';
	@override String get activitiesTitle => 'Activités favorites';
	@override String get activitiesBody => 'Ces programmes d\'activation populaires vous intéressent-ils ?';
	@override String get activitiesFooter => '(Vous trouverez plus d\'options dans les Paramètres)';
	@override String get activityPota => 'Parks On The Air';
	@override String get activitySota => 'Summits On The Air';
	@override String get activityWwff => 'World Wide Flora & Fauna';
	@override String get syncTitle => 'Synchronisation cloud';
	@override String get syncBody => 'Ham2K Log Filer conserve une sauvegarde de vos journaux dans le cloud et les synchronise entre tous les appareils où vous utilisez des applications Ham2K.';
	@override String get syncPricing => 'C\'est gratuit ! Mais un abonnement payant la rendra plus rapide.';
	@override String get syncLabel => 'Activer la synchronisation cloud';
	@override String get syncOffWarning => 'ATTENTION : cela augmente le risque de perdre des données d\'opération, par exemple si votre appareil plante ou est perdu.';
	@override String get notNow => 'Pas maintenant';
	@override String get consentTitle => 'Données et confidentialité';
	@override String get consentUsageBody => 'Pour nous aider à améliorer l\'application, nous aimerions collecter des données de performance, de plantage et d\'utilisation.';
	@override String get consentUsageLabel => 'Partager les données d\'utilisation de l\'application';
	@override String get consentOperationBody => 'Certaines fonctionnalités peuvent impliquer le partage de vos données d\'opération avec d\'autres utilisateurs. Vous pouvez désactiver ce partage à tout moment.';
	@override String get consentOperationLabel => 'Partager les données d\'opération';
	@override String get finishingSetupTitle => 'Finalisation de la configuration…';
	@override String get finishingSetup => 'Téléchargement des données de référence…';
}

// Path: startScreen
class _Translations$startScreen$fr extends Translations$startScreen$en {
	_Translations$startScreen$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get credits => 'par KI2D et amis';
}

// Path: testerOverlay
class _Translations$testerOverlay$fr extends Translations$testerOverlay$en {
	_Translations$testerOverlay$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get tape => 'ATTENTION : TRAVAUX EN COURS';
	@override String get warningTitle => 'Cette application est en chantier';
	@override String get warningBody => 'La plupart des fonctionnalités ont des surfaces irrégulières et il y a des risques de chute un peu partout. Veuillez vérifier régulièrement les mises à jour.';
	@override String whatsNew({required Object build}) => 'Nouveautés du build ${build}';
	@override String get thanks => 'Merci de mettre votre journal en danger pour nous aider à améliorer cette application !';
}

// Path: extensionsPanel
class _Translations$extensionsPanel$fr extends Translations$extensionsPanel$en {
	_Translations$extensionsPanel$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get categoryActivity => 'Activités';
	@override String get categoryAward => 'Diplômes';
	@override String get categoryContest => 'Concours';
	@override String get categoryLookup => 'Recherches d\'indicatifs';
	@override String get categorySpots => 'Sources de spots';
	@override String get categoryDashboard => 'Panneaux du tableau de bord';
	@override String get categoryIntegration => 'Intégrations';
	@override String get categoryOther => 'Autres extensions';
	@override String get searchHint => 'Rechercher des extensions';
	@override String get applying => 'Activation des modifications d\'extensions, cela peut prendre un moment…';
	@override String get noMatches => 'Aucune extension ne correspond à votre recherche';
	@override String get installFromFile => 'Installer depuis un fichier…';
	@override String installVersion({required Object version}) => 'Version ${version}';
	@override String screenshotLabel({required Object n, required Object count}) => 'Capture d\'écran ${n} sur ${count}';
	@override String get aboutSection => 'À propos de cette extension';
	@override String moreScreenshots({required Object count}) => '+${count}';
	@override String get previousScreenshot => 'Capture d\'écran précédente';
	@override String get nextScreenshot => 'Capture d\'écran suivante';
	@override String get screenshotUnavailable => 'Capture d\'écran indisponible';
	@override String get canReach => 'Cette extension peut contacter';
	@override String canHoldConnection({required Object host}) => '${host}, via une connexion permanente';
	@override String get canHoldLocalConnection => 'Les appareils de votre réseau local, via une connexion permanente';
	@override String canHearProgram({required Object program}) => '${program} sur votre réseau local, pour écouter ce qu\'il envoie';
	@override String canSendProgram({required Object program}) => '${program} sur votre réseau local, pour lui envoyer des messages';
	@override String canHearAndSendProgram({required Object program}) => '${program} sur votre réseau local, pour écouter ce qu\'il envoie et lui envoyer des messages';
	@override String get canUseLocation => 'Votre emplacement';
	@override String get canReadRadio => 'Votre radio, vos commutateurs d\'antennes et vos rotors, pour lire leurs réglages';
	@override String get canControlRadio => 'Votre radio, vos commutateurs d\'antennes et vos rotors, pour les piloter et pour émettre — réglage de la fréquence, puissance, CW, mémoires vocales, PTT, antennes et azimuts';
	@override String get canCommandRadioRaw => 'Votre radio, pour lui envoyer n\'importe quelle commande dans son propre protocole — y compris celles qui émettent ou modifient ses réglages';
	@override String get canReadCluster => 'Le cluster DX, connecté sous votre indicatif, pour lire ce qu\'il envoie';
	@override String get canSpotCluster => 'Le cluster DX, connecté sous votre indicatif, pour publier des spots en votre nom';
	@override String get canCommandCluster => 'Le cluster DX, connecté sous votre indicatif, pour lui envoyer n\'importe quelle commande en votre nom';
	@override String get canSetUserAgent => 'S\'identifier auprès des serveurs sous son propre nom';
	@override String get canChangeSettings => 'Vos paramètres, pour modifier n\'importe lequel d\'entre eux, via ses commandes ou de sa propre initiative ; via ses commandes, le mode développeur et les expériences aussi';
	@override String get canControlLayouts => 'Vos dispositions, pour passer de l\'une à l\'autre, amener un panneau au premier plan et ajouter ses propres dispositions';
	@override String get canControlTheme => 'Les couleurs de l\'application, pour remplacer les vôtres par les siennes dans une vue, une disposition ou un panneau, tant qu\'elle est en cours d\'exécution';
	@override String get canDownloadAnyUrl => 'Des fichiers de données depuis n\'importe quelle adresse web, par exemple une adresse que vous lui indiquez';
	@override String get canChangeDraft => 'Le contact en cours de saisie, pour modifier n\'importe lequel de ses champs, indicatif compris, pendant que vous tapez';
	@override String get canCapture => 'Vos QSOs capturés, pour ajouter les contacts enregistrés par d\'autres programmes, qui rejoignent l\'opération qui les reçoit, et pour les modifier ou les supprimer comme le font ces programmes';
	@override String get noCapabilities => 'Elle ne demande rien en dehors de l\'application.';
	@override String get sandboxNote => 'Les extensions s\'exécutent dans un bac à sable : aucun accès à vos fichiers, et aucun accès réseau au-delà de ce qui est listé ici.';
	@override String get installAction => 'Installer';
	@override String get updateAction => 'Mettre à jour';
	@override String get installFailed => 'Impossible d\'installer cette extension';
	@override String get uninstallAction => 'Supprimer';
	@override String uninstallTitle({required Object name}) => 'Supprimer ${name} ?';
	@override String get uninstallBody => 'Cette extension et ses paramètres seront supprimés. Vos journaux resteront intacts.';
	@override String installedMessage({required Object name}) => '${name} installée';
	@override String get installDownloading => 'Téléchargement…';
	@override String get installWaiting => 'En attente d\'installation…';
	@override String get installInstalling => 'Installation…';
	@override String get installAwaitingApproval => 'En attente de votre approbation…';
	@override String installAlreadyRunning({required Object name}) => '${name} est déjà en cours d\'installation.';
	@override String updatedTo({required Object version}) => 'Mise à jour vers ${version}';
	@override String installIncomplete({required Object name}) => 'L\'installation de ${name} n\'a pas abouti. Il faudra peut-être la réinstaller.';
	@override String uninstallFailed({required Object name}) => 'Impossible de supprimer ${name}';
	@override String installedFrom({required Object source}) => 'Téléchargée depuis ${source}';
	@override String secretsTitle({required Object name}) => 'Identifiants enregistrés pour ${name}';
	@override String secretsQuestion({required Object name, required Object source, required Object installedSource}) => 'Vous installez ${name} depuis ${source}, mais la version que vous avez a été installée depuis ${installedSource}. Voulez-vous lui donner accès aux identifiants et mots de passe que vous avez enregistrés pour cette version ?';
	@override String get secretsAllow => 'Autoriser';
	@override String get secretsRemove => 'Les supprimer';
	@override String get sourceHam2k => 'le catalogue Ham2K';
	@override String get sourceFile => 'un fichier';
	@override String secretsNotRemoved({required Object name}) => 'Les identifiants enregistrés pour ${name} n\'ont pas tous pu être supprimés, elle n\'a donc pas été installée. La version que vous avez reste inchangée.';
	@override String secretsNotCarried({required Object name}) => 'Les identifiants enregistrés n\'ont pas tous pu être copiés vers ${name}, elle n\'a donc pas été installée. L\'extension qu\'elle remplace reste inchangée.';
	@override String installSourceUnknown({required Object name}) => 'Impossible de déterminer d\'où vient la version installée de ${name}, elle n\'a donc pas été mise à jour.';
	@override String downloadFailed({required Object source, required Object status}) => '${source} a renvoyé ${status} pour cette extension.';
	@override String get downloadTooLarge => 'Ce téléchargement est bien trop volumineux pour être une extension.';
	@override String get downloadNotSecure => 'Ce téléchargement a été redirigé vers une adresse non sécurisée.';
	@override String get catalogLoading => 'Chargement du catalogue…';
	@override String get catalogUnreachable => 'Catalogue injoignable';
	@override String get builtIn => 'Intégrée';
	@override String get updateAvailableBadge => 'Mise à jour disponible';
	@override String get updatesAvailableTitle => 'Mises à jour d\'extensions';
	@override String updateAvailableFor({required Object name}) => 'Une mise à jour est disponible pour ${name}.';
	@override String updatesAvailable({required Object names, required Object count}) => '${names} et ${count} de plus doivent être mises à jour.';
	@override String updatesAvailableFor({required Object names}) => '${names} doivent être mises à jour.';
	@override String get pendingUpdatesSection => 'Mises à jour en attente';
	@override String get updateAllAction => 'Tout mettre à jour';
	@override String get updatesUnderWay => 'Ces mises à jour sont déjà en cours.';
	@override String get updatesNothingLeft => 'Vos extensions sont à jour.';
	@override String get updatesNoticeAction => 'Plus d\'infos';
	@override String updateAllTitle({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Mettre à jour ${count} extension ?',
		other: 'Mettre à jour ${count} extensions ?',
	);
	@override String get upgradeDoneTitle => 'Vos extensions sont prêtes';
	@override String get upgradeDoneBody => 'Elles proviennent désormais du catalogue d\'extensions Ham2K, et peuvent donc être mises à jour sans attendre une nouvelle version de l\'application.';
	@override String upgradeDoneUnserved({required Object names}) => 'Non mises à niveau : ${names}.';
	@override String upgradeDoneRefused({required Object names}) => 'N\'ont pas pu s\'exécuter : ${names}.';
	@override String get upgradeDoneRefusedHint => 'Elles sont toujours installées et signalées dans Paramètres › Extensions — les mettre à jour à cet endroit les fera revenir.';
	@override String get upgradeDoneUnservedHint => 'Le catalogue n\'a pas de remplaçant direct pour celles-ci, cherchez-y donc des extensions qui couvrent ce que vous utilisiez.';
	@override String get retiredQp => 'QSO Parties';
	@override String get retiredStateparks => 'Événements des parcs d\'État';
	@override String upgradeDoneMissing({required Object count}) => '${count} de vos extensions ne sont pas encore arrivées. Elles seront téléchargées la prochaine fois que le catalogue d\'extensions sera joignable.';
	@override String get runtimeDeadBody => 'Vos extensions n\'ont pas démarré. Redémarrer l\'application devrait les faire revenir.';
	@override String get refusedTitle => 'Certaines extensions n\'ont pas pu s\'exécuter';
	@override String get upgradeBusyTitle => 'Configuration toujours en cours';
	@override String get upgradeRuntimeDeadTitle => 'Vos extensions ne s\'exécutent pas';
	@override String get restoreTitle => 'Il manque certaines de vos extensions';
	@override String get restoreBody => 'Ces extensions que vous avez installées ne sont pas sur cet appareil. Nous pouvons les télécharger de nouveau depuis le catalogue d\'extensions Ham2K :';
	@override String get restoreFromFile => 'Installées depuis un fichier. Réinstallez-les depuis leurs fichiers, ou oubliez-les :';
	@override String get restoreOtherCatalog => 'Installées depuis un autre catalogue d\'extensions, elles ne sont donc pas disponibles ici :';
	@override String get restoreForget => 'Oublier';
	@override String get restoreInstall => 'Installer';
	@override String get restoreLater => 'Plus tard';
	@override String get restoreInstalling => 'Installation de vos extensions…';
	@override String get restoreDoneTitle => 'Vos extensions sont de retour';
	@override String restoreDoneBody({required Object names}) => 'Réinstallées : ${names}.';
	@override String get restorePartialTitle => 'Certaines extensions n\'ont pas pu être installées';
	@override String restoreFailed({required Object names}) => 'Impossible d\'installer : ${names}. Nous vous les proposerons de nouveau à la prochaine ouverture de l\'application.';
	@override String get restoreBusyBody => 'L\'application est encore en train de configurer vos extensions. Nous vous proposerons celles-ci de nouveau à la prochaine ouverture de l\'application.';
	@override String get restoreRuntimeDeadBody => 'Nous les avons réinstallées, mais vos extensions n\'ont pas démarré. Redémarrer l\'application devrait les faire revenir.';
	@override String revokedTitle({required Object name}) => '${name} a été retirée';
	@override String get revokedBody => 'Le catalogue a retiré cette version, elle a donc été désactivée.';
	@override String forceDisabledTitle({required Object name}) => '${name} a été désactivée';
	@override String get forceDisabledBody => 'Ham2K a désactivé cette extension pour le moment.';
	@override String replacedTitle({required Object name}) => '${name} a été remplacée';
	@override String replacedBody({required Object replacement}) => '${replacement} prend sa place. Vous pouvez effectuer le changement dans Extensions.';
	@override String replacedBy({required Object name}) => 'Remplacée par ${name}';
	@override String replacedByInstalled({required Object name}) => 'Remplacée par ${name}, que vous avez déjà';
	@override String get replaceAction => 'Remplacer';
	@override String replaceInstalledBody({required Object replacement}) => 'Ses paramètres sont transférés vers ${replacement}, que vous avez déjà. Vos journaux resteront intacts.';
	@override String get downloadHashMismatch => 'Ce téléchargement n\'est pas l\'extension décrite par le catalogue.';
	@override String catalogVersionUnknown({required Object version, required Object key}) => 'Le catalogue n\'a pas de version ${version} de ${key}.';
	@override String get catalogLinkUnknown => 'Ce lien de catalogue ne désigne aucune version d\'extension.';
	@override String catalogNoRelease({required Object key}) => 'Le catalogue n\'a aucune version de ${key} sur cette piste.';
	@override String get installFromLink => 'Installer depuis un lien';
	@override String get unstableReleaseWarning => 'Il s\'agit d\'une version instable, que son éditeur ne considère pas comme terminée. Elle peut mal fonctionner, et elle continuera de recevoir des mises à jour instables.';
	@override String get assistantWarning => 'Il s\'agit d\'un assistant : il observe tout ce que vous faites pendant que vous opérez et agit en conséquence sans qu\'on le lui demande. Les assistants ont un accès direct aux paramètres de l\'application, peuvent contrôler vos dispositions et peuvent vous interrompre pendant une opération. N\'en installez un que s\'il provient d\'une source en laquelle vous avez vraiment confiance.';
	@override String get bleedingReleaseWarning => 'Il s\'agit d\'une version à la pointe : un travail en cours qui peut cesser de fonctionner ou perdre ses paramètres. Elle continuera de recevoir des mises à jour à la pointe.';
	@override String get channelUnstable => 'Instable';
	@override String get channelBleeding => 'À la pointe';
	@override String get followsUnstable => 'Reçoit les versions instables et stables';
	@override String get followsBleeding => 'Reçoit les versions à la pointe, instables et stables';
	@override String get followStableAction => 'Suivre uniquement les versions stables';
	@override String get revokedBadge => 'Retirée';
	@override String get forceDisabledBadge => 'Désactivée par Ham2K';
	@override String get refusedBadge => 'Non chargée';
	@override String get downloadNotHttps => 'Ce téléchargement n\'utilise pas une connexion sécurisée.';
	@override String downloadUnreachable({required Object source}) => 'Impossible de joindre ${source} pour cette extension.';
	@override String get detailsAction => 'Détails';
	@override String get installedFromFile => 'Installée depuis un fichier';
	@override String get detailsWhatItDoes => 'Prend en charge';
	@override String get installedPreloaded => 'Préinstallée';
	@override String get hookAccount => 'Connexion au compte';
	@override String get hookCallNotes => 'Notes d\'indicatif';
	@override String get hookDataFile => 'Données hors ligne';
	@override String get hookExport => 'Export';
	@override String get hookLookup => 'Recherches d\'indicatifs';
	@override String get hookScoring => 'Calcul du score';
	@override String get hookSpots => 'Spots';
	@override String hookHunting({required Object program}) => 'Chasse ${program}';
	@override String hookActivating({required Object program}) => 'Activation ${program}';
	@override String get suggestedSection => 'Suggérées';
	@override String moreAvailableSection({required Object count}) => 'Autres disponibles (${count})';
}

// Path: home
class _Translations$home$fr extends Translations$home$en {
	_Translations$home$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get newOperation => 'Nouvelle opération';
	@override String get stationCallsign => 'Indicatif de la station';
	@override String get titleOptional => 'Titre (optionnel)';
	@override String get emptyList => 'Pas encore d\'opérations. Créez-en une pour commencer la saisie.';
	@override String get quickLookup => 'Recherche rapide';
	@override late final _Translations$home$nav$fr nav = _Translations$home$nav$fr._(_root);
	@override late final _Translations$home$panels$fr panels = _Translations$home$panels$fr._(_root);
	@override String get toggleNav => 'Afficher ou masquer les libellés de navigation';
	@override late final _Translations$home$logs$fr logs = _Translations$home$logs$fr._(_root);
}

// Path: chase
class _Translations$chase$fr extends Translations$chase$en {
	_Translations$chase$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get operatorPrefix => 'op';
	@override String get chasing => 'chasse';
	@override String goalsTwo({required Object first, required Object second}) => '${first} et ${second}';
	@override String goalsMore({required Object first, required Object second}) => '${first}, ${second} et d\'autres';
	@override late final _Translations$chase$station$fr station = _Translations$chase$station$fr._(_root);
	@override late final _Translations$chase$periodInline$fr periodInline = _Translations$chase$periodInline$fr._(_root);
	@override late final _Translations$chase$periodStats$fr periodStats = _Translations$chase$periodStats$fr._(_root);
	@override late final _Translations$chase$period$fr period = _Translations$chase$period$fr._(_root);
	@override late final _Translations$chase$goals$fr goals = _Translations$chase$goals$fr._(_root);
	@override late final _Translations$chase$panels$fr panels = _Translations$chase$panels$fr._(_root);
	@override late final _Translations$chase$claims$fr claims = _Translations$chase$claims$fr._(_root);
	@override late final _Translations$chase$notice$fr notice = _Translations$chase$notice$fr._(_root);
	@override late final _Translations$chase$alerts$fr alerts = _Translations$chase$alerts$fr._(_root);
	@override String get checklists => 'Progression de la chasse';
	@override late final _Translations$chase$imports$fr imports = _Translations$chase$imports$fr._(_root);
}

// Path: dialogs
class _Translations$dialogs$fr extends Translations$dialogs$en {
	_Translations$dialogs$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get operationDetails => 'Détails de l\'opération';
	@override String get activities => 'Activités';
	@override String get stationCallsign => 'Indicatif de la station';
	@override String get advanced => 'Avancé';
	@override String get operatingPosition => 'Position d\'opération (multi-station)';
	@override String get stationOwnerCall => 'Indicatif du propriétaire de la station';
	@override String get assistance => 'Assistance';
	@override String get assistanceDescription => 'Utiliser les services de spotting et d\'autres sources d\'information';
	@override String get selfSpotting => 'Auto-spotting';
	@override String get selfSpottingDescription => 'Autoriser les fonctionnalités qui communiquent vos propres infos de fréquence';
	@override String disabledByRules({required Object rules}) => 'Désactivé pour respecter le règlement ${rules}';
	@override late final _Translations$dialogs$lookupDespiteAssistance$fr lookupDespiteAssistance = _Translations$dialogs$lookupDespiteAssistance$fr._(_root);
	@override String get notes => 'Notes';
	@override String get deleteOperationTitle => 'Supprimer l\'opération';
	@override String get purgeTestsTitle => 'Purger les opérations de test';
	@override String get purgeTestsBody => 'Cela supprime définitivement ces opérations de test et leurs QSOs. Cette action ne peut pas être annulée.';
	@override String purgeTestsLooseQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Plus ${count} contact de test qui n\'appartient à aucune opération.',
		other: 'Plus ${count} contacts de test qui n\'appartiennent à aucune opération.',
	);
	@override String get purgeTestsAction => 'Purger';
	@override String get syncAllTitle => 'Remplacer le journal de cet appareil ?';
	@override String syncAllBody({required Object qsos}) => 'SYNCALL sauvegarde et efface ${qsos} de cet appareil, puis télécharge de nouveau le journal du compte depuis le serveur. La sauvegarde reste dans la base de données de cet appareil.';
	@override String syncAllUnsynced({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${n} QSO n\'a pas encore été synchronisé — le serveur ne l\'a jamais reçu, et il NE reviendra PAS.',
		other: '${n} QSOs n\'ont pas encore été synchronisés — le serveur ne les a jamais reçus, et ils NE reviendront PAS.',
	);
	@override String get syncAllAction => 'Effacer et resynchroniser';
	@override String get receivedPurgesTitle => 'Opérations de test supprimées ailleurs';
	@override String get receivedPurgesBody => 'Elles ont été supprimées en tant qu\'opérations de test sur un autre appareil. Les supprimer ici aussi ? Cela les supprime définitivement, ainsi que leurs QSOs, et ne peut pas être annulé.';
	@override String get receivedPurgesAction => 'Supprimer';
	@override late final _Translations$dialogs$callChange$fr callChange = _Translations$dialogs$callChange$fr._(_root);
}

// Path: operation
class _Translations$operation$fr extends Translations$operation$en {
	_Translations$operation$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get deletedReadOnly => 'Cette opération est supprimée. Restaurez-la pour enregistrer des QSOs ou faire des modifications.';
	@override late final _Translations$operation$tabs$fr tabs = _Translations$operation$tabs$fr._(_root);
	@override late final _Translations$operation$positions$fr positions = _Translations$operation$positions$fr._(_root);
	@override String get deleteOperation => 'Supprimer l\'opération';
	@override String get loggingControlsStale => 'Les champs d\'activité ne sont peut-être pas à jour — rouvrez l\'opération pour les rafraîchir';
	@override String get scoringQsos => 'Calcul du score des QSOs';
	@override String get vfoKeysNoFrequency => 'Aucune fréquence de départ — entrez-en une, ou connectez une radio';
	@override String get spotKeysNoneUp => 'Aucun autre spot plus haut dans la bande';
	@override String get spotKeysNoneDown => 'Aucun autre spot plus bas dans la bande';
	@override String get spotKeysNoMultUp => 'Aucun autre nouveau multiplicateur plus haut dans la bande';
	@override String get spotKeysNoMultDown => 'Aucun autre nouveau multiplicateur plus bas dans la bande';
	@override String get spotKeysWrappedUp => 'Retour au bas de la bande';
	@override String get spotKeysWrappedDown => 'Retour en haut de la bande';
	@override String get generalOperation => 'Opération générale';
	@override late final _Translations$operation$lifecycle$fr lifecycle = _Translations$operation$lifecycle$fr._(_root);
	@override String titleFor({required Object value}) => 'pour ${value}';
	@override String titleAt({required Object value}) => 'à ${value}';
	@override String segmentNow({required Object description}) => 'Maintenant ${description}';
	@override String get testOperationSuffix => 'Test';
	@override late final _Translations$operation$menu$fr menu = _Translations$operation$menu$fr._(_root);
	@override late final _Translations$operation$layout$fr layout = _Translations$operation$layout$fr._(_root);
	@override late final _Translations$operation$export$fr export = _Translations$operation$export$fr._(_root);
	@override late final _Translations$operation$spots$fr spots = _Translations$operation$spots$fr._(_root);
	@override late final _Translations$operation$import$fr import = _Translations$operation$import$fr._(_root);
}

// Path: map
class _Translations$map$fr extends Translations$map$en {
	_Translations$map$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$map$outlineIssue$fr outlineIssue = _Translations$map$outlineIssue$fr._(_root);
	@override String get outlinesDisclaimer => 'Les contours sont donnés à titre indicatif. Faites vos propres recherches !';
	@override String outlinesCredit({required Object sources}) => 'Contours : ${sources}';
	@override String boundariesCredit({required Object sources}) => 'Limites : ${sources}';
	@override String facilitiesCredit({required Object sources}) => 'Équipements : ${sources}';
	@override String get fullCredits => 'Crédits complets des données';
	@override String get fewerCredits => 'Moins de crédits';
	@override String get emptyState => 'Pas encore d\'emplacements de QSO.\nLes QSOs avec une grille, un État ou un pays apparaîtront ici.';
	@override String get unavailable => 'La carte n\'est pas disponible pour le moment.';
	@override String qthPopupTitle({required Object grid}) => 'QTH : ${grid}';
	@override String distanceKm({required Object distance}) => '${distance} km';
	@override String distanceMiles({required Object distance}) => '${distance} mi';
	@override String get flat => 'Plane';
	@override String get globe => 'Globe';
	@override String get zoomIn => 'Zoom avant';
	@override String get zoomOut => 'Zoom arrière';
	@override String get resetNorth => 'Remettre le nord en haut';
	@override late final _Translations$map$postcard$fr postcard = _Translations$map$postcard$fr._(_root);
}

// Path: mapsView
class _Translations$mapsView$fr extends Translations$mapsView$en {
	_Translations$mapsView$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cartes';
	@override String get searchHint => 'Rechercher des parcs, des sommets et plus';
	@override String get activities => 'Activités';
	@override String get layers => 'Calques';
	@override String get baseMap => 'Fond de carte';
	@override String get satellite => 'Satellite (Esri)';
	@override String get facilities => 'Équipements des parcs';
	@override String get boundaries => 'Limites';
	@override String get currentLocation => 'Emplacement actuel';
	@override String noMatches({required Object text}) => 'Rien ne correspond à « ${text} »';
	@override String picksAt({required num count, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} référence à ${where}',
		other: '${count} références à ${where}',
	);
	@override String get startOperation => 'Commencer une opération avec ces références';
}

// Path: activitiesView
class _Translations$activitiesView$fr extends Translations$activitiesView$en {
	_Translations$activitiesView$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Activités';
	@override String get activitiesCountZero => 'Aucune activité sélectionnée';
	@override String get activitiesCountOne => '1 activité';
	@override String activitiesCountOther({required Object count}) => '${count} activités';
	@override String get empty => 'Pas encore d\'activités — utilisez Suggestions et recherche ci-dessous pour en ajouter une';
	@override String get removeActivity => 'Retirer';
	@override String openReferenceLink({required Object name}) => 'Ouvrir ${name}';
	@override String get editActivity => 'Modifier l\'activité';
	@override String get chooseLocation => 'Choisissez dans lequel de ses emplacements vous vous trouvez';
	@override String changeLocation({required Object location}) => 'Emplacement : ${location}. Changer d\'emplacement';
	@override String pickedLocation({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${location} (sur ${count} emplacement)',
		other: '${location} (sur ${count} emplacements)',
	);
	@override String get manageExtensions => 'Gérer les extensions';
	@override String get manage => 'Gérer';
	@override String activitiesTitle1({required Object first}) => 'Types d\'activités : ${first}';
	@override String activitiesTitle2({required Object first, required Object second}) => 'Types d\'activités : ${first} et ${second}';
	@override String activitiesTitleMore({required Object first, required Object second, required Object more}) => 'Types d\'activités : ${first}, ${second} et ${more} de plus';
	@override String get reference => 'Référence';
	@override String get invalidReference => 'Invalide';
	@override String get duplicateReference => 'Déjà ajoutée';
	@override late final _Translations$activitiesView$gpsOrReference$fr gpsOrReference = _Translations$activitiesView$gpsOrReference$fr._(_root);
	@override String get searchHint => 'Rechercher par nom, référence ou autre…';
	@override String get noSuggestions => 'Aucun résultat';
	@override String get noSuggestionsHint => 'Recherchez par nom ou numéro de référence ci-dessus';
	@override String get noSuggestionsExample => '(par exemple « sentier » ou « 4556 »)';
	@override String get allOptions => 'Types d\'activités';
	@override String get determiningLocation => 'Détermination de l\'emplacement actuel…\nEn attente du GPS pour trouver les références à proximité';
	@override String get locationUnavailableTitle => 'Données de localisation indisponibles';
	@override String get locationDeniedTitle => 'Autorisation de localisation refusée';
	@override String get locationBlockedTitle => 'Autorisation de localisation bloquée';
	@override String get noNearbyReason => 'Impossible de déterminer les références à proximité';
	@override String locationManualHint({required Object icon}) => 'Appuyez sur ${icon} pour entrer votre emplacement manuellement,\nou recherchez simplement des références par nom';
	@override String get locationGrantAction => 'Autoriser l\'accès à la localisation';
	@override String get locationSettingsAction => 'Ouvrir les paramètres';
	@override String get locationSettingsUnavailable => 'Autorisez l\'accès à la localisation dans les paramètres de votre système';
	@override String get locationGrantRefused => 'Toujours pas de localisation — le système a de nouveau refusé';
	@override String get searchUnavailableTitle => 'Recherche d\'activités indisponible';
	@override String get searchUnavailableReason => 'Une extension d\'activité n\'a pas pu répondre à la recherche. Réessayez dans un instant.';
	@override String get emptySheet => 'Utilisez les suggestions et la recherche ci-dessous pour en ajouter une';
	@override String get exports => 'Exports';
	@override String get exportLogs => 'Exporter les journaux';
	@override String get tools => 'Outils';
	@override String get toolsTitle => 'Outils de l\'opération';
	@override String get operationDetails => 'Détails de l\'opération';
	@override String get share => 'Partager';
	@override String get shareOperation => 'Partager l\'opération…';
	@override String get sharingOperation => 'Partage…';
	@override String get sharedOperation => 'Opération partagée';
	@override String get operatorTitle => 'Opérateur';
	@override String get joinCode => 'Code d\'invitation';
	@override String get joinCodeHint => 'D\'autres peuvent rejoindre cette opération avec ce code';
	@override String get joinCodeNotSynced => 'Pas encore synchronisé';
	@override String get joinCodeWaiting => 'Le code arrive une fois cet appareil synchronisé.';
	@override String get newJoinCode => 'Nouveau code';
	@override String get copyJoinCode => 'Copier le code';
	@override String get copiedJoinCode => 'Code d\'invitation copié';
	@override String get sharingAutoAdmit => 'Accepter toutes les nouvelles demandes comme « lecteur »';
	@override String get sharingAutoAdmitOn => 'Toute personne ayant le code d\'invitation est ajoutée comme « lecteur », sans confirmation';
	@override String get sharingAutoAdmitOff => 'Chaque membre doit être approuvé manuellement';
	@override String get shareFailed => 'Impossible de partager cette opération';
	@override String get sharingRequests => 'Demandes';
	@override String get sharingMembers => 'Membres';
	@override String get sharingRemoved => 'Retirés';
	@override String sharingDevice({required Object id}) => 'Appareil n° ${id}';
	@override String sharingDeviceNamed({required Object id, required Object name}) => 'Appareil n° ${id} - ${name}';
	@override String get sharingViewer => 'Lecteur';
	@override String get sharingLogger => 'Logueur';
	@override String get sharingEditor => 'Éditeur';
	@override String get sharingManager => 'Gestionnaire';
	@override String get sharingDecline => 'Refuser';
	@override String get sharingRemove => 'Retirer';
	@override String get sharingLetBackIn => 'Réadmettre';
	@override String get sharingRefusedTitle => 'Membre inchangé';
	@override String get sharingRefusedText => 'Une autre décision concernant ce membre est arrivée en premier.';
	@override String get archive => 'Archiver';
	@override String get deleteOperation => 'Supprimer l\'opération';
	@override String get undeleteOperation => 'Restaurer l\'opération';
	@override String get alreadySelected => 'Déjà sélectionnée';
	@override String get selected => 'Sélectionnée';
	@override String pickPosition({required Object index, required Object count}) => '${index} sur ${count}';
	@override String get previousPick => 'Résultat précédent';
	@override String get nextPick => 'Résultat suivant';
	@override String get retiredReference => 'Obsolète';
	@override String enableExtension({required Object name}) => 'Activer ${name}';
	@override String get enableExtensionHint => 'Cette extension correspond à votre recherche, mais elle n\'est pas activée';
	@override String get enableExtensionForRefHint => 'Cette extension gère l\'une des références de cette opération, mais elle n\'est pas activée';
	@override String extensionNotRunning({required Object name}) => '${name} n\'est pas en cours d\'exécution';
	@override String get extensionNotRunningHint => 'Cette extension a été désactivée, ouvrez les paramètres des extensions pour plus d\'infos';
	@override String installExtension({required Object name}) => 'Installer ${name}';
	@override String get installExtensionHint => 'Cette extension correspond à votre recherche, mais elle n\'est pas installée';
	@override String get onlyCatalogMatches => 'Aucun résultat\nCertaines extensions du catalogue pourraient avoir des résultats.\nInstallez-les dans Types d\'activités ci-dessous.';
	@override String get setupUnavailable => 'Impossible de charger la configuration de cette activité — réessayez depuis Gérer';
	@override String get controlsUnavailableTitle => 'Contrôles d\'activité indisponibles';
	@override String get controlsUnavailableReason => 'Vos références sont intactes, mais leur modification est indisponible pour le moment.';
	@override String get controlsUnavailableRetry => 'Réessayer';
	@override String get onlyDisabledMatches => 'Aucun résultat\nCertaines extensions disponibles pourraient avoir des résultats.\nActivez-les dans Types d\'activités ci-dessous.';
	@override String get onlyNotRunningMatches => 'Aucun résultat\nCertaines extensions qui pourraient avoir des résultats ne sont pas en cours d\'exécution.\nConsultez Types d\'activités ci-dessous.';
	@override String get mapToggle => 'Carte';
	@override String get searchToggle => 'Recherche';
	@override String get addToOperation => 'Ajouter à l\'opération';
	@override String get addToOperationShort => 'Ajouter à l\'op.';
	@override String get mapEmptyState => 'Aucun résultat à afficher sur la carte';
	@override String get mapEmptyStateHint => 'Revenez à la liste, ou lancez une autre recherche';
	@override String get integrations => 'Intégrations';
}

// Path: loggingControls
class _Translations$loggingControls$fr extends Translations$loggingControls$en {
	_Translations$loggingControls$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get timeUtc => 'Heure (UTC)';
	@override String get timeInvalid => 'Heure invalide : entrez-la sous la forme 0802 ou 08:02';
	@override String get dateInvalid => 'Date invalide : entrez-la sous la forme 2026-12-12 ou 20261212';
	@override String get date => 'Date';
	@override String get now => 'Maintenant';
	@override String get manualTimeSettings => 'Heure manuelle';
	@override String get manualTimeIncrement => 'Incrément par QSO';
	@override String get manualTimeIncrementNone => 'Aucun';
	@override String manualTimeIncrementMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} minute',
		other: '${count} minutes',
	);
	@override String get frequency => 'Fréquence';
	@override String get mode => 'Mode';
	@override String get theirCall => 'Leur indicatif';
	@override String get noteField => 'Note';
	@override String get todoField => 'À faire';
	@override String get sent => 'Envoyé';
	@override String get rcvd => 'Reçu';
	@override String get more => 'Plus';
	@override String get revert => 'Rétablir';
	@override String get undoDelete => 'Annuler la suppression';
	@override String get restore => 'Restaurer';
	@override String get wipe => 'Effacer';
	@override String get undo => 'Annuler';
	@override String get pendingDeleteTapWarning => 'Appuyez encore une fois sur la corbeille pour supprimer ce QSO';
	@override String get pendingDeleteClickWarning => 'Cliquez encore une fois sur la corbeille pour supprimer ce QSO';
	@override String get deletedQsoWarning => 'QSO supprimé';
	@override String pendingDeleteEventTapWarning({required Object kind}) => 'Appuyez encore une fois sur la corbeille pour supprimer : ${kind}';
	@override String pendingDeleteEventClickWarning({required Object kind}) => 'Cliquez encore une fois sur la corbeille pour supprimer : ${kind}';
	@override String deletedEventWarning({required Object kind}) => 'Supprimé : ${kind}';
	@override String get timeControl => 'Heure';
	@override String get radioControl => 'Radio';
	@override String get powerControl => 'Puissance';
	@override String get notesControl => 'Notes';
	@override String get operatorControl => 'Opérateur';
	@override String get operatorField => 'Opérateur';
	@override String stationCallsOnAir({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} indicatif',
		other: '${count} indicatifs',
	);
	@override String get editStationCalls => 'Modifier la liste';
	@override String get stationCallsTitle => 'Indicatifs de la station';
	@override String get stationCallsHint => 'Les indicatifs ajoutés ici comptent à partir du prochain contact. Un indicatif retiré ici conserve les contacts déjà enregistrés sous celui-ci.';
	@override String get stationCallsAdd => 'Ajouter un indicatif';
	@override String get stationCallsAddButton => 'Ajouter';
	@override String stationCallsRemove({required Object call}) => 'Retirer ${call}';
	@override String stationSaveFailed({required Object error}) => 'Impossible de changer l\'opérateur ou les indicatifs de la station : ${error}';
	@override String get power => 'Puissance';
	@override String get powerUnit => 'W';
	@override String get controlSettings => 'Contrôles de saisie';
	@override String get spottingControl => 'Spotting';
	@override String get spottingSelfControl => 'Auto-spotting';
	@override String spotSelfAt({required Object freq}) => 'S\'auto-spotter à ${freq}';
	@override String spotOtherAt({required Object call, required Object freq}) => 'Spotter ${call} à ${freq}';
	@override String spotTooLate({required Object call}) => 'Trop tard pour spotter ${call}';
	@override String get spotNoFreq => 'Définir d\'abord une fréquence à spotter';
	@override String get selfSpotDisabled => 'Auto-spotting désactivé';
	@override String get spotComment => 'Commentaire';
	@override String get spottingAutoControl => 'Re-spot automatique';
	@override String spotAutoEvery({required Object minutes}) => 'Re-spotter toutes les ${minutes} min';
	@override String spotAutoNext({required Object time}) => 'Auto dans ${time}. Arrêter ?';
	@override String spotAutoInMinutes({required Object minutes}) => 'Auto dans ${minutes} min';
	@override String spotAutoInSeconds({required Object seconds}) => 'Auto dans ${seconds} s';
	@override String spotAutoInCount({required Object seconds}) => 'Auto dans ${seconds}';
	@override String get spotAutoNotStarted => 'Re-spot automatique non démarré : le spot n\'est pas passé';
	@override String get spotAutoMoved => 'Re-spot automatique non démarré : la fréquence a changé pendant le spotting';
	@override String get spotAutoStopped => 'Re-spot automatique arrêté';
	@override String get spotAutoLeftFreq => 'Re-spot automatique arrêté : la fréquence a changé';
	@override String get spotAutoNoFreq => 'Re-spot automatique arrêté : la radio n\'indique aucune fréquence';
	@override String get spotBusy => 'Un autre spot est encore en cours d\'envoi';
	@override String get bandOrFreqRequired => 'Réglez une fréquence ou une bande avant d\'enregistrer';
	@override String get modeRequired => 'Choisissez un mode avant d\'enregistrer';
	@override String get localSpotNeedsFrequency => 'Un spot local nécessite une fréquence';
	@override String get localSpotNeedsLiveTime => 'Les spots locaux ne sont créés qu\'à l\'heure réelle';
	@override String get localSpotsOff => 'Les spots locaux sont désactivés dans Paramètres › Spotting';
	@override String incompleteExchange({required Object fields}) => 'Remplissez ${fields}, ou mettez un ? là où vous n\'avez pas copié';
	@override String incompleteExchangeShift({required Object fields}) => 'Remplissez ${fields}, ou mettez un ? là où vous n\'avez pas copié. Maj+Entrée l\'enregistre tel quel';
	@override String get missingBand => 'Aucune bande';
	@override String get missingMode => 'Aucun mode';
	@override String saveFailed({required Object error}) => 'Impossible d\'enregistrer : ${error}';
	@override String deleteFailed({required Object error}) => 'Impossible de supprimer : ${error}';
	@override String slideNotLogged({required Object call, required Object reason}) => '${call} non enregistré. ${reason}';
	@override String slideNotLoggedPlain({required Object call}) => '${call} non enregistré';
	@override String get slideNoCall => 'Spot non enregistré : il n\'a pas d\'indicatif';
	@override String get slideEditOpen => 'Un contact est en cours de modification';
	@override String get slideEntryInProgress => 'Une saisie est en cours dans le panneau de saisie';
	@override late final _Translations$loggingControls$info$fr info = _Translations$loggingControls$info$fr._(_root);
}

// Path: formChrome
class _Translations$formChrome$fr extends Translations$formChrome$en {
	_Translations$formChrome$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get untitled => '(sans titre)';
	@override String get showMore => 'Afficher plus';
	@override String get showAll => 'Tout afficher';
	@override String get showFewer => 'Afficher moins';
	@override String get defaults => 'Défauts';
	@override String get search => 'Rechercher';
	@override String get clear => 'Effacer';
	@override String get openPage => 'Ouvrir la page';
	@override String get connected => 'Connecté';
	@override String get notConnected => 'Non connecté';
	@override String get manage => 'Gérer';
	@override String get connect => 'Connecter';
	@override String get formTitle => 'Formulaire';
	@override String addItem({required Object label}) => 'Ajouter ${label}';
	@override String editItem({required Object label}) => 'Modifier ${label}';
	@override String multiselectStatus({required Object shown, required Object total, required Object selected}) => 'Affichage de ${shown} sur ${total} (${selected} sélectionnés)';
	@override String validationError({required Object error}) => 'Erreur de validation : ${error}';
	@override String transformationError({required Object error}) => 'Erreur de transformation : ${error}';
	@override String get notANumber => 'Nombre invalide';
	@override String actionError({required Object error}) => 'Erreur : ${error}';
	@override String get removeItem => 'Supprimer';
	@override String deleteItemTitle({required Object name}) => 'Supprimer ${name} ?';
	@override String get storageUnavailable => 'Identifiants indisponibles';
	@override String get notSaved => 'Non enregistré : cette modification n\'a pas pu être conservée';
}

// Path: qsoEditForm
class _Translations$qsoEditForm$fr extends Translations$qsoEditForm$en {
	_Translations$qsoEditForm$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Modifier QSO';
	@override String get operatorCall => 'Opérateur';
	@override String get position => 'Position';
	@override String get ourGrid => 'Notre grille';
	@override String get theirName => 'Nom';
	@override String get theirGrid => 'Grille';
	@override String get theirState => 'État';
	@override String get band => 'Bande';
	@override String get notes => 'Notes';
	@override String get sectionQso => 'QSO';
	@override String get sectionTheir => 'Leurs infos';
	@override String get sectionOur => 'Nos infos';
	@override String get sectionNotes => 'Notes';
	@override String get theirCity => 'Ville';
	@override String get theirCounty => 'Comté';
	@override String get theirEntity => 'Entité';
	@override String get theirCqZone => 'Zone CQ';
	@override String get theirItuZone => 'Zone ITU';
	@override String get theirArrlSection => 'Section ARRL';
	@override String get theirLat => 'Latitude';
	@override String get theirLon => 'Longitude';
	@override String get theirPower => 'Leur puissance';
}

// Path: qsoList
class _Translations$qsoList$fr extends Translations$qsoList$en {
	_Translations$qsoList$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get empty => 'Pas encore de QSOs — contactez quelqu\'un !';
	@override String get bandOrModeWarning => 'Veuillez vérifier que votre bande et votre mode sont corrects';
	@override String get today => 'Aujourd\'hui';
	@override String get yesterday => 'Hier';
	@override String get tomorrow => 'Demain';
	@override late final _Translations$qsoList$find$fr find = _Translations$qsoList$find$fr._(_root);
}

// Path: loggingPanel
class _Translations$loggingPanel$fr extends Translations$loggingPanel$en {
	_Translations$loggingPanel$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get stats => 'Statistiques de l\'opération';
	@override String get scoring => 'Score';
	@override String get duplicates => 'Doublons';
}

// Path: fyi
class _Translations$fyi$fr extends Translations$fyi$en {
	_Translations$fyi$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String swrAlert({required Object swr}) => 'ROS élevé ${swr}';
	@override String swrWarning({required Object swr}) => 'ROS ${swr}';
	@override String respotIn({required Object seconds}) => 'Re-spot dans ${seconds} s';
	@override String spottedBy({required Object spotter}) => 'Spotté par ${spotter}';
	@override String spottedByOn({required Object spotter, required Object freq}) => 'Spotté par ${spotter} sur ${freq}';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
}

// Path: callInfo
class _Translations$callInfo$fr extends Translations$callInfo$en {
	_Translations$callInfo$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get qrz => 'QRZ';
	@override String get showImage => 'Afficher l\'image';
	@override String loadPhotoFrom({required Object host}) => 'Charger la photo depuis ${host}';
	@override String get imageUnavailable => 'Photo indisponible';
	@override String get photo => 'Photo';
	@override String get notes => 'Notes';
	@override String distanceTo({required Object distance}) => '${distance} vers';
	@override String distanceBearingTo({required Object distance, required Object bearing}) => '${distance} (${bearing}°) vers';
	@override String distanceBearingsTo({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) vers';
	@override String distanceAway({required Object distance}) => '${distance} de distance';
	@override String distanceBearingAway({required Object distance, required Object bearing}) => '${distance} (${bearing}°) de distance';
	@override String distanceBearingsAway({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) de distance';
	@override String get awayPortable => 'Portable';
	@override String get awayMobile => 'Mobile';
	@override String get awayMaritimeMobile => 'Maritime mobile';
	@override String get awayAeronauticalMobile => 'Aéronautique mobile';
	@override String get awayParachuteMobile => 'Parachute mobile';
	@override String withAway({required Object place, required Object away}) => '${place} (${away})';
	@override String get thisOpCountOne => '1 QSO dans cette opération';
	@override String thisOpCountOther({required Object count}) => '${count} QSOs dans cette opération';
	@override String get otherOpsCountOne => '1 QSO dans d\'autres opérations';
	@override String otherOpsCountOther({required Object count}) => '${count} QSOs dans d\'autres opérations';
	@override String andMore({required Object count}) => '… et ${count} de plus';
	@override String withCall({required Object call}) => 'avec ${call}';
	@override String fromOperation({required Object where}) => 'depuis ${where}';
	@override late final _Translations$callInfo$history$fr history = _Translations$callInfo$history$fr._(_root);
}

// Path: settings
class _Translations$settings$fr extends Translations$settings$en {
	_Translations$settings$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Paramètres';
	@override String get language => 'Langue';
	@override String languageSystem({required Object language}) => 'Suivre les paramètres du système (${language})';
	@override late final _Translations$settings$theme$fr theme = _Translations$settings$theme$fr._(_root);
	@override late final _Translations$settings$themeDescription$fr themeDescription = _Translations$settings$themeDescription$fr._(_root);
	@override String get fontScale => 'Échelle de police';
	@override late final _Translations$settings$fontScaleOpts$fr fontScaleOpts = _Translations$settings$fontScaleOpts$fr._(_root);
	@override late final _Translations$settings$keepDeviceAwake$fr keepDeviceAwake = _Translations$settings$keepDeviceAwake$fr._(_root);
	@override String get layoutDensity => 'Densité de la disposition';
	@override late final _Translations$settings$layoutDensityOpts$fr layoutDensityOpts = _Translations$settings$layoutDensityOpts$fr._(_root);
	@override String layoutDensityClamped({required Object effective}) => 'la fenêtre n\'est pas assez haute, réglage utilisé : ${effective}';
	@override String get layoutDensityAtLimit => 'limite atteinte';
	@override String get distanceUnits => 'Unités de distance';
	@override late final _Translations$settings$distanceUnitsOpts$fr distanceUnitsOpts = _Translations$settings$distanceUnitsOpts$fr._(_root);
	@override String get userInterface => 'Interface utilisateur';
	@override late final _Translations$settings$logging$fr logging = _Translations$settings$logging$fr._(_root);
	@override late final _Translations$settings$catServer$fr catServer = _Translations$settings$catServer$fr._(_root);
	@override late final _Translations$settings$cluster$fr cluster = _Translations$settings$cluster$fr._(_root);
	@override late final _Translations$settings$spotting$fr spotting = _Translations$settings$spotting$fr._(_root);
	@override late final _Translations$settings$radio$fr radio = _Translations$settings$radio$fr._(_root);
	@override late final _Translations$settings$help$fr help = _Translations$settings$help$fr._(_root);
	@override late final _Translations$settings$exports$fr exports = _Translations$settings$exports$fr._(_root);
	@override late final _Translations$settings$assistants$fr assistants = _Translations$settings$assistants$fr._(_root);
	@override late final _Translations$settings$agentLink$fr agentLink = _Translations$settings$agentLink$fr._(_root);
	@override late final _Translations$settings$extensionSections$fr extensionSections = _Translations$settings$extensionSections$fr._(_root);
	@override late final _Translations$settings$map$fr map = _Translations$settings$map$fr._(_root);
	@override late final _Translations$settings$integrations$fr integrations = _Translations$settings$integrations$fr._(_root);
	@override late final _Translations$settings$linkSenders$fr linkSenders = _Translations$settings$linkSenders$fr._(_root);
	@override late final _Translations$settings$privacy$fr privacy = _Translations$settings$privacy$fr._(_root);
	@override String get operatorCall => 'Indicatif de l\'opérateur';
	@override late final _Translations$settings$sync$fr sync = _Translations$settings$sync$fr._(_root);
	@override late final _Translations$settings$peers$fr peers = _Translations$settings$peers$fr._(_root);
	@override String get developerMode => 'Mode développeur';
	@override late final _Translations$settings$supporter$fr supporter = _Translations$settings$supporter$fr._(_root);
	@override late final _Translations$settings$syncPanel$fr syncPanel = _Translations$settings$syncPanel$fr._(_root);
	@override late final _Translations$settings$accounts$fr accounts = _Translations$settings$accounts$fr._(_root);
	@override late final _Translations$settings$station$fr station = _Translations$settings$station$fr._(_root);
	@override late final _Translations$settings$offlineData$fr offlineData = _Translations$settings$offlineData$fr._(_root);
	@override late final _Translations$settings$profiles$fr profiles = _Translations$settings$profiles$fr._(_root);
	@override late final _Translations$settings$search$fr search = _Translations$settings$search$fr._(_root);
	@override late final _Translations$settings$developer$fr developer = _Translations$settings$developer$fr._(_root);
	@override late final _Translations$settings$about$fr about = _Translations$settings$about$fr._(_root);
	@override late final _Translations$settings$credits$fr credits = _Translations$settings$credits$fr._(_root);
	@override late final _Translations$settings$panels$fr panels = _Translations$settings$panels$fr._(_root);
	@override String get showMoreSettings => 'Afficher plus de paramètres';
	@override String get gridPrecision => 'Précision de la grille';
	@override late final _Translations$settings$gridPrecisionOpts$fr gridPrecisionOpts = _Translations$settings$gridPrecisionOpts$fr._(_root);
	@override late final _Translations$settings$gridPrecisionDescription$fr gridPrecisionDescription = _Translations$settings$gridPrecisionDescription$fr._(_root);
	@override late final _Translations$settings$systemLists$fr systemLists = _Translations$settings$systemLists$fr._(_root);
}

// Path: commands
class _Translations$commands$fr extends Translations$commands$en {
	_Translations$commands$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get enableSyncFirst => 'Activez d\'abord la synchronisation dans les Paramètres.';
	@override String get fullResyncStarted => 'Resynchronisation complète commencée — les données locales ont d\'abord été sauvegardées.';
	@override String noDataFilesMatched({required Object target}) => 'Aucun fichier de données ne correspond à « ${target} ».';
	@override String reloadFailed({required Object error}) => 'Échec du rechargement : ${error}';
	@override String get reloadingAll => 'Rechargement de tous les fichiers de données…';
	@override String reloadingTarget({required Object target}) => 'Rechargement des fichiers de données ${target}…';
	@override String get updatingAllDataFiles => 'Recherche de mises à jour pour tous les fichiers de données…';
	@override String updatingDataFiles({required Object names}) => 'Recherche de mises à jour pour ${names}…';
	@override String updateDataFilesFailed({required Object error}) => 'Échec de la mise à jour : ${error}';
	@override String get appUpdatesNotChecked => 'Ce build ne recherche pas les mises à jour';
	@override String get appUpToDate => 'L\'application est à jour';
	@override String get appUpdateCheckFailed => 'Impossible de rechercher les mises à jour de l\'application';
	@override String get appUpdateNotOpened => 'Une mise à jour est disponible, mais sa page dans la boutique ne s\'est pas ouverte';
	@override String get noCatalogExtensions => 'Aucune extension installée depuis le catalogue';
	@override String get extensionCheckFailed => 'Impossible de joindre le catalogue d\'extensions';
	@override String get extensionCheckUnderWay => 'Vérification du catalogue d\'extensions déjà en cours — réessayez dans un instant';
	@override String get extensionsUpToDate => 'Les extensions sont à jour';
	@override String extensionsReplaced({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Une extension installée a été remplacée — voir sa notification',
		other: '${count} extensions installées ont été remplacées — voir leurs notifications',
	);
	@override String extensionUpdatesFound({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} mise à jour d\'extension trouvée',
		other: '${count} mises à jour d\'extensions trouvées',
	);
	@override String unknownExperiment({required Object token}) => 'Expérience inconnue « ${token} »';
	@override String experimentEnabled({required Object name}) => '${name} activée';
	@override String experimentDisabled({required Object name}) => '${name} désactivée';
	@override String get sentryTestSent => 'Signalement d\'erreur de test envoyé à Sentry';
	@override String get idleMetricsEnabled => 'Mesures d\'inactivité activées dans la barre d\'état';
	@override String get idleMetricsDisabled => 'Mesures d\'inactivité désactivées';
	@override String get sentryTestLocalOnly => 'Sentry est désactivé dans ce build — erreur de test consignée localement uniquement';
	@override String get noOperationOpen => 'Cette commande nécessite une opération ouverte';
	@override String get notInChasing => 'Chasse enregistre hors de toute opération, cette commande n\'a donc rien à modifier';
	@override String get operatorNotInChasing => 'Chasse enregistre hors de toute opération : définissez son opérateur dans Station de chasse';
	@override String unknownSegmentKind({required Object kind}) => 'Impossible de marquer un « ${kind} »';
	@override String goUnavailable({required Object place}) => '${place} n\'est pas activé dans cette application';
	@override String goUnknown({required Object to}) => 'Impossible d\'aller à « ${to} »';
	@override String get goBlocked => 'Fermez d\'abord la boîte de dialogue ouverte';
	@override String get operationAlreadyStarted => 'Cette opération a déjà un marqueur de début';
	@override String get couldNotOpenLocation => 'Pause ajoutée, mais impossible d\'ouvrir l\'écran d\'emplacement';
	@override String get noTestOperations => 'Aucune opération de test à purger';
	@override String get purgeTestsUnavailable => 'PURGETESTS doit afficher une boîte de dialogue de confirmation, qui n\'est pas disponible ici';
	@override String get syncAllUnavailable => 'SYNCALL doit afficher une boîte de dialogue de confirmation, qui n\'est pas disponible ici';
	@override String testOperationsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} opération de test purgée',
		other: '${count} opérations de test purgées',
	);
	@override String purgeTestsSomeFailed({required Object purged, required Object total}) => '${purged} opérations de test purgées sur ${total} — les autres ont échoué ; réessayez PURGETESTS';
	@override String testContactsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} contact de test sans opération purgé',
		other: '${count} contacts de test sans opération purgés',
	);
	@override String get purgeTestsContactsFailed => 'Opérations de test purgées, mais la purge des contacts de test sans opération a échoué ; réessayez PURGETESTS';
	@override String get purgeTestsNothingToDo => 'Rien n\'a été purgé';
	@override String receivedPurgesSomeFailed({required Object removed, required Object total}) => '${removed} opérations de test supprimées sur ${total} — les autres ont échoué ; réessayez Examiner';
	@override String get receivedPurgesFailed => 'Impossible de supprimer ces opérations de test — réessayez Examiner';
	@override String receivedPurgesPending({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} opération de test a été supprimée sur un autre appareil',
		other: '${count} opérations de test ont été supprimées sur un autre appareil',
	);
	@override String get receivedPurgesReview => 'Examiner';
	@override String get settingOn => 'Activé';
	@override String get settingOff => 'Désactivé';
	@override String get settingEmpty => '(vide)';
	@override String get settingSecretSet => '(défini)';
	@override String get settingSecretUnset => '(non défini)';
	@override String settingSelectedCount({required Object count}) => '${count} sélectionné(s)';
	@override String get settingExpectsOnOff => 'on ou off';
	@override String settingExpectsOneOf({required Object choices}) => 'une valeur parmi : ${choices}';
	@override String get settingExpectsNumber => 'un nombre';
	@override String settingVanished({required Object label}) => '« ${label} » n\'est plus disponible';
	@override String get noCwKeyer => 'Aucune radio connectée ne peut manipuler en CW';
	@override String get noKeyer => 'Aucune radio connectée ne peut manipuler en CW ni lire des mémoires vocales';
	@override String get keyerNeedsOperation => 'Ouvrez une opération pour utiliser le keyer CW';
	@override String get esmExperimentOff => 'Entrée envoie les messages est désactivé — activez-le avec EXP ESM';
	@override String cwSending({required Object text}) => 'Envoi CW : ${text}';
	@override String cwMessageError({required Object n, required Object error}) => 'Message CW F${n} : ${error}';
	@override String cwMessageNotRendered({required Object n}) => 'Le message CW F${n} n\'a pas été envoyé : les extensions ne sont pas prêtes';
	@override String voiceMessageError({required Object n, required Object error}) => 'Message phonie M${n} : ${error}';
	@override String get voiceMessageNotRendered => 'les extensions ne sont pas prêtes';
	@override String so2rRadioCannotKey({required Object radio}) => 'Rien envoyé : la Radio ${radio} ne peut pas envoyer cela';
	@override String opStyleUnknown({required Object opStyle}) => 'Ce n\'est pas un style d\'opération : ${opStyle}';
	@override String get opStyleTrackingOff => 'Le suivi Run/S&P est désactivé — activez-le dans Paramètres › Saisie';
	@override String get opStyleNeedsOperation => 'Ouvrez une opération pour choisir Run ou S&P';
	@override String get so2rNoRadioB => 'Rien envoyé : choisissez une Radio B dans Configuration de la station pour envoyer depuis ce jeu';
	@override String get swapExperimentOff => 'SO2R est désactivé — activez-le avec EXP SO2R';
	@override String get swapNeedsOperation => 'Ouvrez une opération pour permuter les radios';
	@override String get swapNoRadioB => 'Rien permuté : choisissez une Radio B dans Configuration de la station';
	@override String get swapEditing => 'Rien permuté : terminez d\'abord la modification du contact';
	@override String swapOnAir({required Object radio}) => 'Rien permuté : la Radio ${radio} est en émission';
	@override String swapKeyerBusy({required Object radio}) => 'Rien permuté : la Radio ${radio} a des messages en cours ou en attente';
	@override String get swapLocked => 'Rien permuté : cette opération n\'accepte pas de modifications pour le moment';
	@override String get swapDone => 'Radios A et B permutées';
	@override String swapNotConnected({required Object radio}) => 'Permutées, mais la Radio ${radio} n\'est pas connectée et n\'a pas bougé';
	@override String get swapNoneConnected => 'Permutées, mais aucune des deux radios n\'est connectée, donc aucune n\'a bougé';
	@override String get swapSplitDone => 'A et B permutés';
	@override String get swapSplitOnAir => 'Rien permuté : la radio est en émission';
	@override String get swapNothing => 'Rien à permuter : le split est désactivé';
	@override String settingNotStored({required Object label}) => '« ${label} » n\'a pas accepté cette valeur';
}

// Path: commandDialog
class _Translations$commandDialog$fr extends Translations$commandDialog$en {
	_Translations$commandDialog$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Rechercher des indicatifs ou taper une commande';
	@override String noResults({required Object text}) => 'Rien ne correspond à « ${text} »';
	@override String get sectionCommands => 'Commandes';
	@override String get sectionGoTo => 'Aller à';
	@override String get sectionOperations => 'Opérations';
	@override String get goHome => 'Accueil';
	@override String get goSettings => 'Paramètres';
	@override String get goNewOperation => 'Nouvelle opération';
	@override String get sectionSuggestions => 'À essayer';
	@override String get lookingUp => 'Recherche de l\'indicatif…';
	@override String get blockedByPane => 'Impossible d\'utiliser les commandes lorsqu\'un panneau ou une boîte de dialogue est ouvert';
}

// Path: sets
class _Translations$sets$fr extends Translations$sets$en {
	_Translations$sets$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get newFolder => 'Nouveau dossier';
	@override String get deleteFolder => 'Supprimer le dossier';
	@override String deleteFolderConfirm({required Object name}) => 'Supprimer le dossier ${name} ? Son contenu remonte d\'un niveau.';
	@override String get rename => 'Renommer';
	@override String get duplicate => 'Dupliquer';
	@override String duplicateName({required Object name}) => 'Copie de ${name}';
	@override String duplicateFailed({required Object name, required Object error}) => 'Impossible de dupliquer ${name} : ${error}';
	@override String get moveTo => 'Déplacer vers…';
	@override String moveTitle({required Object name}) => 'Déplacer ${name} vers';
	@override String get topLevel => 'Premier niveau';
	@override String get export => 'Exporter…';
	@override String get import => 'Importer…';
	@override String get delete => 'Supprimer…';
	@override String get deleteSet => 'Supprimer le jeu';
	@override String deleteConfirm({required Object name}) => 'Supprimer ${name} ? Cette action ne peut pas être annulée.';
	@override String deleteFailed({required Object name, required Object error}) => 'Impossible de supprimer ${name} : ${error}';
	@override String get inUse => 'En cours d\'utilisation';
	@override String actions({required Object name}) => 'Actions pour ${name}';
	@override String get empty => 'Dossier vide';
	@override String exported({required Object location}) => 'Enregistré dans ${location}';
	@override String exportedNamed({required Object names}) => 'Enregistré : ${names}';
	@override String exportFailed({required Object error}) => 'Impossible d\'exporter : ${error}';
	@override String importPickerFailed({required Object error}) => 'Impossible d\'ouvrir le fichier : ${error}';
	@override String importFailed({required Object filename, required Object error}) => 'Impossible d\'importer ${filename} : ${error}';
	@override String imported({required Object name}) => '${name} importé';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename} n\'est pas un jeu que cette application peut lire : ${problem}';
	@override String get problemUnreadable => 'ce n\'est pas un fichier de jeu';
	@override String get problemWrongKind => 'il contient un autre type de jeu';
	@override String get problemNewerVersion => 'il a été écrit par une version plus récente de l\'application';
	@override String get problemMalformed => 'certaines parties sont endommagées';
	@override String get extensionsFolder => 'Extensions';
	@override String offeredLocked({required Object name, required Object extension, required Object manage}) => '${name} provient de l\'extension ${extension}.\nPour le modifier, dupliquez-le dans ${manage} et utilisez la copie.';
	@override String importedWithProblems({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${name} importé, avec ${n} problème',
		other: '${name} importé, avec ${n} problèmes',
	);
	@override String get problems => 'Problèmes…';
	@override String problemsTitle({required Object name}) => 'Problèmes dans ${name}';
	@override String problemCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${n} problème',
		other: '${n} problèmes',
	);
}

// Path: themes
class _Translations$themes$fr extends Translations$themes$en {
	_Translations$themes$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get label => 'Thème de couleurs';
	@override String get title => 'Thèmes';
	@override String get manage => 'Gérer les thèmes…';
	@override String get builtIn => 'Ham2K';
	@override String get starterName => 'Mon thème';
	@override String get fileLabel => 'Thème Ham2K';
	@override String get fileStem => 'Thème';
	@override String get missing => 'Ce thème n\'est pas sur cet appareil';
	@override late final _Translations$themes$modeFixed$fr modeFixed = _Translations$themes$modeFixed$fr._(_root);
	@override String get replaceTitle => 'Remplacer le thème';
	@override String replaceText({required Object name}) => 'Vous avez déjà ${name}. Le remplacer par ce fichier, ou garder les deux ?';
	@override String get replace => 'Remplacer';
	@override String get keepBoth => 'Garder les deux';
	@override String get allLayouts => 'Thème de couleurs pour toutes les dispositions';
	@override String get overrideOption => 'Surcharge…';
	@override String get overrideEdit => 'Modifier la surcharge…';
	@override String overrideTitle({required Object name}) => 'Surcharge du thème pour ${name}';
	@override String get overrideColors => 'Couleurs';
	@override String get overrideColorsHelp => 'Définissez des couleurs et ajustez-les comme le fait un fichier de thème, par-dessus le thème et le mode choisis ci-dessus.';
	@override String get overrideUnreadable => 'Ce texte ne permet pas de lire une surcharge.';
}

// Path: keyboardShortcuts
class _Translations$keyboardShortcuts$fr extends Translations$keyboardShortcuts$en {
	_Translations$keyboardShortcuts$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Raccourcis clavier';
	@override String get description => 'Personnaliser les touches';
	@override String get search => 'Rechercher des commandes et des touches';
	@override late final _Translations$keyboardShortcuts$sets$fr sets = _Translations$keyboardShortcuts$sets$fr._(_root);
	@override String get resetAll => 'Tout réinitialiser';
	@override String get resetAllTitle => 'Réinitialiser tous les raccourcis ?';
	@override String get resetAllBody => 'Chaque commande retrouve ses touches par défaut, et les touches associées à des commandes tapées sont supprimées.';
	@override String get resetAllKeepsMidi => 'Les commandes conservent les contrôles MIDI qui leur sont associés.';
	@override String get reset => 'Réinitialiser';
	@override String get noKey => 'Aucune touche';
	@override String get changed => 'Modifié';
	@override String conflict({required Object keys, required Object commands}) => '${keys} est aussi associé à ${commands}';
	@override String get groupApp => 'Application';
	@override String get groupKeying => 'Manipulation';
	@override String get groupStation => 'Station';
	@override String get groupLogging => 'Saisie';
	@override String get groupCommands => 'Commandes';
	@override String get groupFixed => 'Touches fixes';
	@override String get contextApp => 'Partout';
	@override String get contextLogView => 'Vues Opération, Chasse et Journaux';
	@override String get contextOperation => 'Vue Opération, en manipulant une radio CAT';
	@override String get contextLogging => 'Dans le panneau de saisie';
	@override String get contextStation => 'Vues Opération et Chasse';
	@override String get addCommand => 'Ajouter une commande…';
	@override String unknownCommand({required Object command}) => 'Commande inconnue : ${command}';
	@override late final _Translations$keyboardShortcuts$command$fr command = _Translations$keyboardShortcuts$command$fr._(_root);
	@override late final _Translations$keyboardShortcuts$fixed$fr fixed = _Translations$keyboardShortcuts$fixed$fr._(_root);
	@override late final _Translations$keyboardShortcuts$editor$fr editor = _Translations$keyboardShortcuts$editor$fr._(_root);
	@override late final _Translations$keyboardShortcuts$file$fr file = _Translations$keyboardShortcuts$file$fr._(_root);
	@override late final _Translations$keyboardShortcuts$modifier$fr modifier = _Translations$keyboardShortcuts$modifier$fr._(_root);
	@override late final _Translations$keyboardShortcuts$platform$fr platform = _Translations$keyboardShortcuts$platform$fr._(_root);
}

// Path: expiredBuild
class _Translations$expiredBuild$fr extends Translations$expiredBuild$en {
	_Translations$expiredBuild$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ce build a expiré';
	@override String get body => 'Veuillez vous rendre sur ham2k.com pour obtenir une version plus récente.';
	@override String get visit => 'Aller sur ham2k.com';
	@override String get dismiss => 'Continuer quand même';
}

// Path: staleness
class _Translations$staleness$fr extends Translations$staleness$en {
	_Translations$staleness$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get codePushFloorTitle => 'Une mise à jour importante vous attend';
	@override String get codePushFloorBody => 'Cette version contient un correctif que vous n\'avez pas encore.';
	@override String get restartToApply => 'Redémarrez l\'application pour l\'appliquer.';
	@override String get quitAndReopen => 'Quittez l\'application et rouvrez-la pour l\'appliquer.';
	@override String get reopenToApply => 'Fermez l\'application et rouvrez-la pour l\'appliquer.';
	@override String get ignoreForNow => 'Ignorer pour l\'instant';
}

// Path: spotting
class _Translations$spotting$fr extends Translations$spotting$en {
	_Translations$spotting$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get noQsoYet => 'Pas encore de QSO enregistré à spotter.';
	@override String get setFrequencyFirst => 'Définissez d\'abord une fréquence.';
	@override String get nothingToSpot => 'Rien à spotter — aucune extension ne propose le spotting ici.';
	@override String noSuchSource({required Object source, required Object sources}) => 'Aucune source de spots ne correspond à « ${source} » — installées : ${sources}.';
	@override String sourceNotOffered({required Object source, required Object sources}) => '« ${source} » ne propose pas le spotting ici — disponibles : ${sources}.';
	@override String selfSpotTo({required Object sources}) => 'S\'auto-spotter sur ${sources} ?';
	@override String selfSpotToWithComment({required Object sources, required Object comment}) => 'S\'auto-spotter sur ${sources} avec « ${comment} » ?';
	@override String selfSpottingTo({required Object sources}) => 'Auto-spotting sur ${sources}…';
	@override String selfSpottingToComment({required Object sources, required Object comment}) => 'Auto-spotting sur ${sources} : ${comment}';
	@override String spotLastTo({required Object sources}) => 'Spotter sur ${sources} le dernier QSO enregistré ?';
	@override String spotLastToWithComment({required Object sources, required Object comment}) => 'Spotter sur ${sources} le dernier QSO enregistré, avec « ${comment} » ?';
	@override String spottingLastTo({required Object sources}) => 'Spotting du dernier QSO sur ${sources}…';
	@override String spottingLastToComment({required Object sources, required Object comment}) => 'Spotting du dernier QSO sur ${sources} : ${comment}';
	@override String spotCallTo({required Object call, required Object sources}) => 'Spotter ${call} sur ${sources} ?';
	@override String spotCallToWithComment({required Object call, required Object sources, required Object comment}) => 'Spotter ${call} sur ${sources} avec « ${comment} » ?';
	@override String spottingCallTo({required Object call, required Object sources}) => 'Spotting de ${call} sur ${sources}…';
	@override String spottingCallToComment({required Object call, required Object sources, required Object comment}) => 'Spotting de ${call} sur ${sources} : ${comment}';
	@override String get incompleteCall => 'Impossible de spotter un indicatif incomplet — terminez d\'abord l\'indicatif.';
	@override String notACall({required Object call}) => 'Impossible de spotter ${call} — ce n\'est pas un indicatif.';
	@override String get needsLiveTime => 'Les spots ne se font qu\'à l\'heure réelle.';
	@override String spotFailed({required Object source, required Object message}) => 'Échec de ${source} : ${message}';
	@override String get unknownError => 'erreur inconnue';
	@override String get notSent => 'Spot non envoyé.';
	@override String get allSkipped => 'Spot non envoyé : toutes les sources de spots l\'ont ignoré.';
	@override String get notRefreshedOffline => 'Pas de connexion — les spots n\'ont pas été rafraîchis';
	@override String get noDestination => 'Spot non envoyé : aucune destination ne l\'accepte — voyez Destinations dans les paramètres de spotting.';
	@override String get noAutoDestination => 'Aucune destination n\'accepte les re-spots automatiques — voyez Destinations dans les paramètres de spotting.';
}

// Path: dataFiles
class _Translations$dataFiles$fr extends Translations$dataFiles$en {
	_Translations$dataFiles$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get downloading => 'Téléchargement…';
	@override String get upToDate => 'Déjà à jour';
	@override String downloadFailedTitle({required Object name}) => 'Impossible de télécharger ${name}';
	@override String get downloadFailedWebHint => 'Il peut s\'agir d\'un problème de réseau, ou l\'hébergeur de ce lien ne permet peut-être pas le téléchargement direct depuis un navigateur web. Essayez l\'application pour ordinateur ou pour mobile, ou un autre hébergement.';
	@override String get downloadTimedOut => 'Le serveur a mis trop de temps à répondre. Veuillez réessayer plus tard.';
	@override String downloadServerError({required Object host, required Object status}) => '${host} a répondu par une erreur (HTTP ${status}). Veuillez réessayer plus tard.';
	@override String downloadNotAvailable({required Object host, required Object status}) => '${host} n\'a pas pu fournir ce fichier (HTTP ${status}). Vérifiez que son adresse est toujours correcte.';
	@override String downloadRefused({required Object host}) => '${host} n\'est pas une adresse depuis laquelle cette extension peut télécharger.';
	@override String downloadNotADatabase({required Object host}) => '${host} a répondu par autre chose que le fichier — souvent la page de connexion d\'un réseau Wi-Fi. Veuillez réessayer une fois en ligne.';
	@override String n1mmHistoryNoMatch({required Object stem}) => 'N1MM n\'a pas de fichier d\'historique d\'indicatifs pour ${stem}.';
	@override String n1mmHistoryUnavailable({required Object stem}) => 'Le téléchargement de l\'historique d\'indicatifs N1MM pour ${stem} n\'a pas fonctionné. Veuillez réessayer plus tard.';
	@override String processingFailedTitle({required Object name}) => 'Impossible de traiter ${name}';
	@override String importTooSmall({required Object imported, required Object existing}) => 'Le téléchargement ne contenait que ${imported} des ${existing} enregistrements présents sur cet appareil, ceux qu\'il omettait ont donc été conservés. Le rafraîchir dans Paramètres › Données hors ligne l\'accepte quand même.';
	@override String importedRecords({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} enregistrement importé pour ${label}.',
		other: '${count} enregistrements importés pour ${label}.',
	);
	@override String importedData({required Object label}) => 'Données importées pour ${label}.';
	@override String get cleanedUpTitle => 'Données d\'extensions nettoyées';
	@override String removedData({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Données supprimées pour ${count} fichier de données d\'extensions qui ne sont plus installées.',
		other: 'Données supprimées pour ${count} fichiers de données d\'extensions qui ne sont plus installées.',
	);
	@override String recordsProgress({required Object end, required Object total}) => '${end} / ${total} enregistrements';
	@override String recordsSoFar({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} enregistrement',
		other: '${count} enregistrements',
	);
	@override String get definitionUnavailable => 'La source du fichier n\'a pas fourni de définition — son extension est peut-être en cours de redémarrage ou mal configurée. Veuillez réessayer dans un instant.';
}

// Path: updates
class _Translations$updates$fr extends Translations$updates$en {
	_Translations$updates$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get updateAvailable => 'Mise à jour disponible';
	@override String newVersionAvailable({required Object version}) => 'Une nouvelle version (${version}) est disponible.';
	@override String get getIt => 'L\'obtenir';
	@override String get ok => 'OK';
	@override String get updateReady => 'Mise à jour prête';
	@override String get restartToApply => 'Une mise à jour a été téléchargée. Redémarrez pour l\'appliquer.';
	@override String get appliesNextLaunch => 'Une mise à jour a été téléchargée. Elle s\'appliquera à la prochaine ouverture de l\'application.';
	@override String get restartNow => 'Redémarrer maintenant';
	@override String get reloadToUpdate => 'Une version plus récente de cette page est disponible. Rechargez pour l\'obtenir.';
	@override String get reloadNow => 'Recharger maintenant';
	@override String get checkForUpdates => 'Vérifier les mises à jour';
	@override String get checkingForUpdates => 'Recherche de mises à jour…';
	@override String get upToDate => 'À jour';
	@override String get checkFailed => 'Impossible de vérifier les mises à jour';
	@override String get automaticChecks => 'Vérifier automatiquement';
	@override String get automaticChecksDescription => 'Recherche des nouvelles versions en arrière-plan, à partir du prochain démarrage de l\'application';
}

// Path: extensionService
class _Translations$extensionService$fr extends Translations$extensionService$en {
	_Translations$extensionService$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get runtimeNotReady => 'Le moteur d\'extensions n\'est pas prêt.';
	@override String testFailed({required Object error}) => 'Échec du test : ${error}';
	@override String connectedAs({required Object identity}) => 'Connecté en tant que ${identity}';
	@override String get invalidFieldConfiguration => 'Configuration de champ invalide';
	@override String get invalidValue => 'Valeur invalide';
	@override String validationError({required Object error}) => 'Erreur de validation : ${error}';
	@override String actionFailed({required Object error}) => 'Échec de l\'action : ${error}';
	@override String get commandFailed => 'L\'exécution de la commande a échoué';
	@override String commandMayNotChangeSettings({required Object name}) => '${name} ne peut pas modifier les paramètres : cela n\'a pas été demandé à l\'installation';
	@override String commandMayNotControlRadio({required Object name}) => '${name} ne peut pas piloter la radio : cela n\'a pas été demandé à l\'installation';
	@override String commandDeveloperOnly({required Object name}) => '${name} ne peut pas exécuter cela : c\'est l\'une des commandes développeur propres à l\'application';
	@override String changedSetting({required Object name, required Object setting, required Object value}) => '${name} a réglé ${setting} sur ${value}';
	@override String switchedLayout({required Object name, required Object layout}) => '${name} a basculé sur la disposition ${layout}';
	@override String addedLayout({required Object name, required Object layout}) => '${name} a ajouté la disposition ${layout}';
	@override String changedLayout({required Object name, required Object layout}) => '${name} a modifié la disposition ${layout}';
	@override String removedLayout({required Object name, required Object layout}) => '${name} a supprimé la disposition ${layout}';
	@override String changedTheme({required Object name}) => '${name} a modifié les couleurs';
	@override String restoredTheme({required Object name}) => '${name} a rétabli vos couleurs';
	@override String settingChangeFailed({required Object name}) => '${name} n\'a pas pu modifier un paramètre';
	@override String layoutChangeFailed({required Object name}) => '${name} n\'a pas pu modifier les dispositions';
	@override String themeChangeFailed({required Object name}) => '${name} n\'a pas pu modifier les couleurs';
	@override String commandDescribeBy({required Object describe, required Object extension}) => '${describe} · ${extension}';
	@override String get reportUnavailable => 'Impossible d\'envoyer des signalements pour le moment';
	@override String get stashUnavailable => 'Impossible de joindre Ham2K File Stash pour le moment';
	@override String activitySearchSourcesFailed({required Object names}) => 'Pas de réponse de ${names} à la recherche d\'activités, certains résultats peuvent donc manquer.';
	@override String get activitySearchSomeSourcesFailed => 'Certaines extensions d\'activité n\'ont pas répondu à la recherche, certains résultats peuvent donc manquer.';
	@override String timersSuspendedBudget({required Object name}) => '${name} a passé trop de temps dans ses minuteries. Elles sont arrêtées jusqu\'au redémarrage des extensions.';
	@override String timersSuspendedFailures({required Object name}) => 'Les minuteries de ${name} n\'ont cessé d\'échouer. Elles sont arrêtées jusqu\'au redémarrage des extensions.';
	@override String timersSuspendedInterrupted({required Object name}) => 'Une minuterie de ${name} s\'est bloquée. Ses minuteries sont arrêtées jusqu\'au redémarrage des extensions.';
}

// Path: gpsFollower
class _Translations$gpsFollower$fr extends Translations$gpsFollower$en {
	_Translations$gpsFollower$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get noPermissionTitle => 'L\'emplacement GPS en direct est en pause';
	@override String get noPermission => 'Impossible de déterminer l\'emplacement de cet appareil. Autorisez l\'accès à la localisation pour que l\'emplacement de l\'opération continue d\'être suivi en direct.';
}

// Path: operationLocationScreen
class _Translations$operationLocationScreen$fr extends Translations$operationLocationScreen$en {
	_Translations$operationLocationScreen$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Emplacement de l\'opération';
	@override String get selectedLocation => 'Emplacement sélectionné';
	@override String get gridSquare => 'Carré Locator Maidenhead';
	@override String get gridInvalid => 'Il faut 4, 6, 8 ou 10 caractères, comme FN31pr';
	@override String get suggestedLocations => 'Emplacements suggérés';
	@override String get deviceGps => 'GPS de l\'appareil';
	@override String peerGps({required Object device}) => 'GPS de ${device}';
	@override String receiverGps({required Object receiver}) => 'GPS de ${receiver}';
	@override String get liveGps => 'Emplacement GPS en direct';
	@override String liveGpsNow({required Object grid}) => '${grid} actuellement — mise à jour toutes les 5 minutes';
	@override String get locating => 'Localisation…';
	@override String get gpsUnavailable => 'Emplacement indisponible';
	@override String get permissionDenied => 'Autorisation de localisation refusée';
	@override String get permissionBlocked => 'Autorisation de localisation bloquée';
	@override String get moreDetails => 'Plus de détails';
	@override String get stateOrProvince => 'État ou Province (facultatif)';
	@override String get controlsUnavailableTitle => 'Contrôles d\'activité indisponibles';
	@override String get controlsUnavailableReason => 'Ces références restent utilisables ; leurs activités n\'ont simplement pas pu être jointes.';
	@override String get controlsUnavailableRetry => 'Réessayer';
	@override String get county => 'Comté (facultatif)';
}

// Path: versionLabel
class _Translations$versionLabel$fr extends Translations$versionLabel$en {
	_Translations$versionLabel$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String version({required Object version}) => 'Version ${version}';
	@override String patch({required Object patch}) => 'Correctif ${patch}';
	@override String build({required Object build}) => 'build ${build}';
}

// Path: notices
class _Translations$notices$fr extends Translations$notices$en {
	_Translations$notices$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get emptyHistory => 'Pas encore de notifications';
	@override String get webStorageInMemory => 'Ce navigateur n\'a pas pu fournir de stockage persistant — le journal n\'existe qu\'en mémoire et sera PERDU à la fermeture de cet onglet. Utilisez une version récente de Chrome, Firefox, Safari ou Edge.';
	@override String get webStorageUnreliable => 'Ce navigateur utilise un stockage de secours qui n\'est pas sûr avec plusieurs onglets — gardez un seul onglet ouvert, et laissez la synchronisation activée.';
	@override String get logFromNewerBuildTitle => 'Ce journal nécessite une version plus récente';
	@override String logFromNewerBuild({required Object storage, required Object understood, required Object location}) => 'Votre journal a été écrit par une version plus récente de cette application (version de stockage ${storage} ; celle-ci comprend ${understood}), il ne peut donc pas être ouvert, et les nouveaux contacts ne seront pas enregistrés. Réinstallez la version plus récente — ou, si vous vouliez bien exécuter ce build, faites-le pointer vers un autre dossier de données. Le journal se trouve dans ${location}';
	@override String logFromNewerBuildNoLocation({required Object storage, required Object understood}) => 'Votre journal a été écrit par une version plus récente de cette application (version de stockage ${storage} ; celle-ci comprend ${understood}), il ne peut donc pas être ouvert, et les nouveaux contacts ne seront pas enregistrés. Ouvrez plutôt ce journal avec cette version plus récente.';
	@override String get uncleanQuit => 'Cette application s\'est fermée avant d\'avoir fini d\'enregistrer la dernière fois, vos modifications les plus récentes peuvent donc manquer.';
	@override String get unfinishedImportTitle => 'Une importation ne s\'est pas terminée';
	@override String unfinishedImport({required Object filename, required Object total}) => 'Cette application s\'est fermée avant d\'avoir fini d\'importer ${filename}, certains de ses ${total} contacts peuvent donc manquer. Importez à nouveau le fichier pour ajouter le reste : les contacts déjà présents dans le journal sont reconnus, pas ajoutés en double.';
	@override String get quitDuringImportTitle => 'Une importation est encore en cours';
	@override String quitDuringImport({required Object filename, required Object written, required Object total}) => '${filename} est encore en cours d\'importation (${written} contacts sur ${total}). Quitter maintenant arrête l\'importation à ce point.';
	@override String get quitDuringImportKeep => 'Poursuivre l\'importation';
	@override String get quitDuringImportQuit => 'Quitter quand même';
	@override String get preferencesRestoredTitle => 'Paramètres restaurés depuis une sauvegarde';
	@override String get preferencesRestored => 'Le fichier de paramètres n\'a pas pu être lu, l\'application a donc restauré sa dernière copie valide. Ce que vous avez modifié lors de votre session précédente devra peut-être être réglé à nouveau. Le fichier illisible est conservé à côté, sous le nom shared_preferences.corrupt-….json.';
	@override String get preferencesResetTitle => 'Paramètres réinitialisés';
	@override String get preferencesReset => 'Le fichier de paramètres n\'a pas pu être lu et aucune sauvegarde n\'était disponible, l\'application a donc démarré avec ses valeurs par défaut. Le fichier illisible est conservé dans le dossier de données de l\'application, sous le nom shared_preferences.corrupt-….json.';
	@override String autoConnectHeldTitle({required Object name}) => 'Pas de connexion automatique à ${name}';
	@override String autoConnectHeld({required Object name}) => 'Cette application a cessé de répondre la dernière fois qu\'elle a commencé à se connecter à ${name}, elle n\'y a donc pas touché cette fois plutôt que de risquer de recommencer. Vérifiez que la radio est allumée et que son câble est branché, puis appuyez sur Connecter pour cette radio dans les Paramètres.';
	@override String get keychainMoveTitle => 'Certains mots de passe n\'ont pas pu être déplacés';
	@override String get keychainMove => 'Ham2K Power Logger conserve désormais ses mots de passe et ses identifiants dans le trousseau sous son propre nom, mais certains des vôtres n\'ont pas encore pu y être déplacés. Tant que vous n\'avez pas choisi, l\'application continue de les utiliser là où ils sont. Réessayez pour tenter à nouveau — macOS peut demander le mot de passe de votre trousseau de session — ou continuez sans eux et entrez-les à nouveau là où c\'est nécessaire.';
	@override String get keychainMoveRetry => 'Réessayer';
	@override String get keychainMoveContinue => 'Continuer sans eux';
	@override String get syncAccountReplacedTitle => 'Ce Mac se synchronise avec un nouveau compte';
	@override String so2rSplit({required Object radio}) => 'La radio ${radio} fonctionne en split en SO2R.';
	@override String get so2rSplitEnd => 'Arrêter le split';
	@override String syncAccountReplaced({required Object account, required Object previous}) => 'L\'application n\'a pas pu conserver l\'identité de synchronisation de ce Mac lorsqu\'elle a déplacé ses mots de passe dans le trousseau, le serveur de synchronisation lui a donc attribué un nouveau compte (#${account}) et votre journal s\'y synchronise désormais. Pour synchroniser plutôt avec votre compte précédent (#${previous}), liez à nouveau ce Mac à celui-ci dans les paramètres de synchronisation.';
}

// Path: syncAccount
class _Translations$syncAccount$fr extends Translations$syncAccount$en {
	_Translations$syncAccount$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String anonymous({required Object id}) => 'Compte anonyme (#${id})';
	@override String pendingConfirmation({required Object email}) => '${email} (confirmation en attente)';
	@override String pendingConfirmationWithId({required Object email, required Object id}) => '${email} (confirmation en attente - #${id})';
}

// Path: deepLink
class _Translations$deepLink$fr extends Translations$deepLink$en {
	_Translations$deepLink$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get needsAnOperation => 'Commencez d\'abord une opération, puis envoyez à nouveau ce contact';
	@override String get waitingInOperation => 'Ce contact attend dans l\'opération derrière cet écran';
	@override String get waitingInChasing => 'Ce contact attend dans Chasse, derrière cet écran';
	@override String unknownActivities({required Object refs}) => 'Cet appareil n\'a aucune activité pour ${refs}, ces références ont donc été laissées de côté';
	@override String activitiesUnavailable({required Object refs}) => 'Impossible de joindre vos activités, ${refs} a donc été laissé de côté — réessayez ce lien';
	@override String askTitle({required Object sender}) => 'Lien de ${sender}';
	@override String get askTitleUnknown => 'Lien d\'une autre application';
	@override String askTune({required Object where}) => 'Régler la radio sur ${where} ?';
	@override String askQso({required Object calls}) => 'Remplir un contact avec ${calls} ?';
	@override String askQsoTuned({required Object calls, required Object where}) => 'Remplir un contact avec ${calls} et régler la radio sur ${where} ?';
	@override String askOperation({required Object refs}) => 'Ouvrir l\'opération pour ${refs}, ou en commencer une si nécessaire ?';
	@override String get askJoin => 'Demander à rejoindre l\'opération partagée à laquelle ce lien renvoie ?';
	@override String askRemember({required Object sender}) => 'Ne plus demander pour les liens de ${sender}';
	@override String get askRememberUnknown => 'Ne plus demander pour les liens de toute autre application';
	@override String get allow => 'Autoriser';
	@override String get deny => 'Refuser';
}

// Path: confirmDevice
class _Translations$confirmDevice$fr extends Translations$confirmDevice$en {
	_Translations$confirmDevice$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Confirmer un appareil';
	@override String get codePrompt => 'Entrez le code affiché sur l\'appareil qui veut rejoindre ce compte.';
	@override String get code => 'Code';
	@override String get lookUp => 'Rechercher';
	@override String get codeNotFound => 'Aucune demande ne correspond à ce code. Les codes expirent au bout de 10 minutes — demandez-en un nouveau à l\'autre appareil.';
	@override String get linkExpired => 'Ce lien a expiré. Demandez à l\'autre appareil d\'afficher un nouveau code QR.';
	@override String areYouSure({required Object device}) => 'Lier ${device} à ce compte ?';
	@override String get unnamedDevice => 'un appareil sans nom';
	@override String get grantWarning => 'Il pourra lire et modifier toutes les opérations et tous les QSOs de ce compte.';
	@override String get needsSyncTitle => 'Cet appareil ne se synchronise pas encore';
	@override String get needsSyncText => 'Activez la synchronisation Ham2K Log Filer et liez cet appareil à un compte avant qu\'il puisse en admettre un autre.';
	@override String get malformedRequest => 'Le serveur de synchronisation a envoyé une demande que cette application n\'a pas pu lire. Demandez à l\'autre appareil de réessayer.';
	@override String get linkIt => 'Lier l\'appareil';
}

// Path: switchAccounts
class _Translations$switchAccounts$fr extends Translations$switchAccounts$en {
	_Translations$switchAccounts$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get noAccountDetails => 'Pas encore de détails du compte';
	@override String get currentAccount => 'Compte actuel';
	@override String get otherAccounts => 'Autres comptes';
	@override String get linkToAnother => 'Lier à un autre compte';
	@override String get linkWithSibling => 'Lier avec une autre application Ham2K';
	@override String get linkWithPolo => 'Lier avec le compte de l\'ancienne version';
	@override String get linkWithSiblingDescription => 'Vous avez une autre application Ham2K installée. Liez cet appareil au compte qu\'elle utilise.';
	@override String siblingPrompt({required Object app}) => 'Approuvez la demande dans ${app}, puis revenez ici.';
	@override String openSiblingAgain({required Object app}) => 'Rouvrir ${app}';
	@override String get siblingNoGrant => 'Cela n\'a pas fonctionné ? Rouvrez-la, ou revenez en arrière et liez d\'une autre façon.';
	@override String siblingOpenFailed({required Object app}) => 'Impossible d\'ouvrir ${app}.';
	@override String siblingLinkRenewed({required Object app}) => 'Le lien a expiré et un nouveau est prêt — rouvrez ${app}.';
	@override String get tryAgain => 'Réessayer';
	@override String get linkWithQr => 'Lier avec un code QR';
	@override String get linkWithQrDescription => 'Scannez-le depuis un appareil qui utilise déjà le compte';
	@override String get linkWithEmail => 'Lier avec une adresse e-mail';
	@override String get linkWithEmailDescription => 'Confirmez avec un code ou un lien reçu par e-mail';
	@override String get enterEmailPrompt => 'Entrez l\'adresse e-mail du compte que cet appareil doit utiliser.';
	@override String get emailAddress => 'Adresse e-mail';
	@override String get linkAccount => 'Lier le compte';
	@override String get copiedCode => 'Code copié dans le presse-papiers';
	@override String get copyCode => 'Copier le code';
	@override String codePrompt({required Object email}) => 'Ouvrez l\'application Ham2K sur un appareil déjà lié avec ${email} et entrez ce code pour approuver la demande :';
	@override String get waitingForConfirmation => 'En attente de confirmation…';
	@override String get sendEmailInstead => 'Envoyer plutôt un e-mail de confirmation';
	@override String emailSent({required Object email}) => 'Un e-mail a été envoyé à ${email}. Ouvrez-le et confirmez la demande pour lier cet appareil.';
	@override String get resendEmail => 'Renvoyer l\'e-mail';
	@override String get qrPrompt => 'Scannez ce code QR depuis un appareil déjà lié au compte souhaité — par exemple avec une application Ham2K sur votre téléphone.';
	@override String get serverUnreachable => 'Impossible de joindre le serveur de synchronisation. Veuillez réessayer plus tard.';
	@override String get emailRequired => 'Entrez une adresse e-mail à lier.';
	@override String noAccountForEmail({required Object email}) => 'Aucun compte trouvé pour ${email}.';
	@override String serverRejected({required Object error}) => 'Le serveur de synchronisation a refusé la demande : ${error}';
	@override String get noLinkCode => 'Le serveur de synchronisation n\'a pas renvoyé de code de liaison. Veuillez réessayer plus tard.';
	@override String get noConfirmationCode => 'Le serveur de synchronisation n\'a pas envoyé de code de confirmation. Veuillez réessayer plus tard.';
	@override String get switchNotAccepted => 'Ce compte n\'a pas accepté le changement. Essayez plutôt de le lier avec une adresse e-mail.';
	@override String get requestFailed => 'Quelque chose s\'est mal passé lors de l\'échange avec le serveur de synchronisation. Veuillez réessayer plus tard.';
	@override String qsoCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} QSO',
		other: '${count} QSOs',
	);
	@override String operationCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} opération',
		other: '${count} opérations',
	);
}

// Path: qsonImport
class _Translations$qsonImport$fr extends Translations$qsonImport$en {
	_Translations$qsonImport$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Importer une opération QSON';
	@override String get description => 'Créer une nouvelle opération à partir d\'un fichier QSON, tel que le mode développeur en exporte ici ou dans PoLo.';
	@override String importing({required Object filename}) => 'Importation de ${filename}…';
	@override String failed({required Object filename, required Object error}) => 'Impossible d\'importer ${filename} : ${error}';
	@override String pickerFailed({required Object error}) => 'Impossible d\'ouvrir un fichier à importer : ${error}';
	@override String notUtf8({required Object filename}) => '${filename} n\'est pas du texte UTF-8, ce n\'est donc pas un fichier QSON';
	@override String notJson({required Object filename}) => '${filename} n\'est pas un fichier JSON, ce n\'est donc pas un fichier QSON';
	@override String notOperation({required Object filename}) => '${filename} ne contient pas d\'opération QSON';
	@override String get busy => 'Une importation est déjà en cours. Attendez qu\'elle se termine avant d\'en commencer une autre.';
}

// Path: adifImport
class _Translations$adifImport$fr extends Translations$adifImport$en {
	_Translations$adifImport$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Importer des QSOs depuis ADIF';
	@override String reading({required Object filename}) => 'Lecture de ${filename}…';
	@override String comparing({required Object filename}) => 'Comparaison de ${filename} avec les imports précédents…';
	@override String totalInFile({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} enregistrement',
		other: '${formatted} enregistrements',
	);
	@override String totalInFileUnique({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${total} enregistrements, ${unique} QSO unique',
		other: '${total} enregistrements, ${unique} QSOs uniques',
	);
	@override String alreadyLogged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} déjà dans votre journal',
		other: '${formatted} déjà dans votre journal',
	);
	@override String importedBefore({required Object date}) => 'Ce fichier a déjà été importé le ${date}';
	@override String get downloadCopy => 'Le télécharger';
	@override String copyUnavailable({required Object filename}) => 'Impossible de télécharger la copie de ${filename}.';
	@override String noCopyKept({required Object filename}) => 'Aucune copie de ${filename} n\'est conservée.';
	@override String copySaved({required Object location}) => 'Enregistré dans ${location}';
	@override String copySavedNamed({required Object names}) => 'Enregistré : ${names}';
	@override String deletedSkipped({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} supprimé de votre journal, donc pas réimporté',
		other: '${formatted} supprimés de votre journal, donc pas réimportés',
	);
	@override String stationCallTitle({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} QSO n\'indique pas avec quel indicatif il a été fait',
		other: '${formatted} QSOs n\'indiquent pas avec quel indicatif ils ont été faits',
	);
	@override String get stationCallLabel => 'Les importer comme';
	@override String get stationCallConfirm => 'Continuer';
	@override String willImport({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} sera importé',
		other: '${formatted} seront importés',
	);
	@override String newContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} nouveau contact',
		other: '${formatted} nouveaux contacts',
	);
	@override String merging({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} sera fusionné avec un contact existant',
		other: '${formatted} seront fusionnés avec des contacts existants',
	);
	@override String get showChanges => 'Afficher les modifications';
	@override String get hideChanges => 'Masquer les modifications';
	@override String replacedValue({required Object field, required Object was, required Object now}) => '${field} : ${was} → ${now}';
	@override String get emptyValue => '(vide)';
	@override String filledFields({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} champ vide rempli',
		other: '${formatted} champs vides remplis',
	);
	@override String moreContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'et ${count} contact de plus',
		other: 'et ${formatted} contacts de plus',
	);
	@override String get noReplacements => 'Rien n\'est remplacé dans votre journal';
	@override String unusable({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} ne peut pas être importé (aucun indicatif)',
		other: '${formatted} ne peuvent pas être importés (aucun indicatif)',
	);
	@override String flagged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} est à regarder de plus près',
		other: '${formatted} sont à regarder de plus près',
	);
	@override String missingRefs({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Les références et les confirmations n\'ont pas pu être lues pour ${count} contact',
		other: 'Les références et les confirmations n\'ont pas pu être lues pour ${formatted} contacts',
	);
	@override String partialRefs({required num count, required Object programs, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Les références ou les confirmations de ${programs} peuvent être incomplètes pour ${count} contact',
		other: 'Les références ou les confirmations de ${programs} peuvent être incomplètes pour ${formatted} contacts',
	);
	@override String get stackingTypesUnknown => 'Les contacts fusionnés risquent de perdre une référence — les activités n\'ont pas pu indiquer quels types se cumulent. Annulez et réessayez pour éviter cela.';
	@override String get nothingToImport => 'Rien dans ce fichier ne peut être importé';
	@override String get confirm => 'Importer';
	@override String importing({required Object filename}) => 'Importation de ${filename}…';
	@override String imported({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} contact importé depuis ${filename}',
		other: '${formatted} contacts importés depuis ${filename}',
	);
	@override String failed({required Object filename, required Object error}) => 'Impossible d\'importer ${filename} : ${error}';
	@override String notAdif({required Object filename}) => '${filename} ne ressemble pas à un fichier ADIF';
	@override String get needsManage => 'Seul le propriétaire ou un gestionnaire de cette opération partagée peut y importer des fichiers';
	@override String get needsAccountManage => 'Seul le propriétaire ou un gestionnaire de ce compte peut y importer des fichiers';
	@override String stationWarning({required Object calls, required Object station}) => 'Attention : cet ADIF contient des QSOs de ${calls}, mais ils seront importés comme ${station} si vous continuez.';
	@override String get stationCallJoin => ' et ';
	@override String noDate({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} n\'a pas de date et ne peut pas être importé',
		other: '${formatted} n\'ont pas de date et ne peuvent pas être importés',
	);
	@override String activationFound({required Object refs}) => 'Ce fichier contient une activation de ${refs}.';
	@override String get addActivation => 'L\'ajouter à cette opération';
	@override String recordFailed({required Object filename}) => 'La trace de l\'importation de ${filename} n\'a pas pu être enregistrée, une nouvelle importation n\'indiquera donc pas qu\'il a déjà été importé.';
	@override String shortfall({required Object written, required Object planned}) => 'Seuls ${written} sur ${planned} ont pu être appliqués — le journal a changé pendant que vous décidiez.';
	@override String get busy => 'Une importation est déjà en cours. Attendez qu\'elle se termine avant d\'en commencer une autre.';
	@override String tooMany({required Object filename, required Object limit}) => '${filename} contient plus de ${limit} QSOs, le maximum qu\'une opération peut importer à la fois.';
	@override String tooManyDeveloper({required Object filename, required Object limit}) => '${filename} contient plus de ${limit} QSOs. Importer un ADIF dans une opération sert à ajouter quelques QSOs, pas à faire entrer un gros journal — utilisez la vue Journaux pour cela. Le mode développeur vous permet de l\'importer quand même, si vous êtes sûr.';
	@override String get importAnyway => 'Importer quand même';
}

// Path: offline
class _Translations$offline$fr extends Translations$offline$en {
	_Translations$offline$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get statusOffline => 'Internet : HORS LIGNE';
	@override String get statusOnline => 'Internet : connecté';
	@override String get noRoute => 'Aucune connexion réseau du tout.';
	@override String get unreachable => 'Le réseau fonctionne, mais aucun serveur ne répond — souvent le signe d\'une page de connexion en attente dans un navigateur.';
	@override String get reachable => 'Tous les services répondent normalement.';
	@override String get whatStops => 'Les recherches, les spots et les fichiers de données sont en pause. La saisie et la synchronisation à proximité ne le sont pas.';
	@override String get servicesTitle => 'Services';
	@override String get noServices => 'Aucun service ne s\'est encore manifesté.';
	@override String lastSuccess({required Object when}) => 'Dernière réponse il y a ${when}';
	@override String get neverSucceeded => 'N\'a pas encore répondu';
	@override String nextAttempt({required Object when}) => 'Prochaine tentative dans ${when}';
	@override String get nextAttemptNow => 'Prochaine tentative imminente';
	@override String get retry => 'Réessayer maintenant';
	@override String get retrying => 'Tentative…';
	@override String get retryReached => 'De nouveau en ligne.';
	@override String get retryUnreachable => 'Toujours aucune réponse.';
	@override String get retryNotAttempted => 'Rien à envoyer pour le moment.';
	@override String get retryThrottled => 'Tentative effectuée à l\'instant — patientez un peu.';
	@override String get retryDisabled => 'La synchronisation est désactivée, il n\'y a donc rien pour tester la connexion.';
	@override String get syncService => 'Synchronisation Ham2K LoFi';
	@override String get retryInFlight => 'Tentative déjà en cours — patientez.';
}

// Path: exportSettings
class _Translations$exportSettings$fr extends Translations$exportSettings$en {
	_Translations$exportSettings$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get defaultsDescription => 'Paramètres de base pour tous les exports, avec des modèles de nom de fichier et de titre distincts pour les activités de référence et les autres activités. Chaque type d\'export peut fournir ses propres valeurs par défaut ou des paramètres personnalisés.';
	@override String get referenceActivities => 'Activités de référence';
	@override String get otherActivities => 'Autres activités';
	@override String get adifFields => 'Champs ADIF';
	@override String get loadFailed => 'Impossible de charger les paramètres d\'export.';
	@override String get retry => 'Réessayer';
	@override String get compactFileNamesDescriptionOn => 'Noms de fichiers compacts, comme N0CALL@US-1234-20260715.adi.';
	@override String get compactFileNamesDescriptionOff => 'Noms de fichiers descriptifs, comme 2026-07-15 N0CALL at US-1234.adi.';
	@override String get includePrivateDataDescriptionOn => 'Inclusion des noms, adresses, e-mails, notes et emplacements précis dans les fichiers ADIF.';
	@override String get includePrivateDataDescriptionOff => 'Exclusion des noms, adresses, e-mails et notes ; limitation des emplacements à des grilles à six caractères.';
	@override String get includeLookupDataDescriptionOn => 'Inclusion des informations provenant des services de recherche d\'indicatifs.';
	@override String get includeLookupDataDescriptionOff => 'Exclusion des informations provenant des services de recherche d\'indicatifs ; conservation des valeurs entrées manuellement.';
	@override String get customTemplatesDescriptionOn => 'Vos modèles personnalisés sont actifs et peuvent être modifiés ci-dessous.';
	@override String get customTemplatesDescriptionOff => 'Les modèles par défaut sont actifs. Vos modèles personnalisés sont conservés pour plus tard.';
	@override String get type => 'Type d\'export';
	@override String get defaults => 'Défauts';
	@override String get includeLookupData => 'Inclure les données de recherche';
	@override String get customTemplates => 'Modèles personnalisés';
	@override String get filenameTemplate => 'Modèle de nom de fichier';
	@override String get compactFilenameTemplate => 'Modèle de nom de fichier compact';
	@override String get titleTemplate => 'Modèle de titre';
	@override String get adifNotesTemplate => 'Notes QSO ADIF';
	@override String get adifCommentTemplate => 'Commentaires QSO ADIF';
	@override String get adifQslMessageTemplate => 'Message QSL ADIF';
	@override String get shared => 'Les paramètres s\'appliquent à toutes les extensions utilisant ce type d\'export.';
}

// Path: templateEditor
class _Translations$templateEditor$fr extends Translations$templateEditor$en {
	_Translations$templateEditor$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get previewLabel => 'Aperçu :';
	@override String get reset => 'Réinitialiser';
	@override String get docs => 'Documentation des modèles';
	@override String get preview => 'Aperçu d\'exemple';
	@override String get reference => 'Référence des modèles';
	@override String get attributes => 'Attributs disponibles';
	@override String get filters => 'Filtres';
	@override String get flowControl => 'Contrôle de flux';
	@override String get unavailable => 'L\'aperçu est indisponible tant que les extensions ne sont pas prêtes.';
	@override String get empty => '(sortie vide)';
}

// Path: fileOpen
class _Translations$fileOpen$fr extends Translations$fileOpen$en {
	_Translations$fileOpen$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get dropHint => 'Déposez votre fichier ici';
	@override String chooseTitle({required Object filename}) => 'Ouvrir ${filename}';
	@override String cannotOpen({required Object filename}) => 'Impossible d\'ouvrir ${filename}';
	@override String get cannotOpenDetail => 'Nous ne reconnaissons pas le contenu de ce fichier';
	@override String get installExtension => 'Installer l\'extension';
	@override String get importKeyboardShortcuts => 'Importer comme jeu de raccourcis clavier';
	@override String get importCwMessages => 'Importer comme jeu de messages CW';
	@override String get importVoiceMessages => 'Importer comme jeu de messages vocaux';
	@override String get importTheme => 'Importer comme thème';
	@override String get importIntoLogs => 'Importer dans Journaux';
	@override String importInto({required Object name}) => 'Importer dans ${name}';
	@override String get importAsOperation => 'Importer comme nouvelle opération';
	@override String importLayoutInto({required Object view}) => 'Importer comme disposition pour ${view}';
	@override String get importChaseClaims => 'Importer dans Chasse';
}

// Path: sharedOperations
class _Translations$sharedOperations$fr extends Translations$sharedOperations$en {
	_Translations$sharedOperations$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get joined => 'Vous avez rejoint une opération partagée';
	@override String joinedFor({required Object owner}) => 'Vous avez rejoint une opération partagée de ${owner}';
	@override String get asked => 'Vous avez demandé à rejoindre l\'opération. Le propriétaire ou un gestionnaire décidera';
	@override String askedTo({required Object title, required Object owner}) => 'Vous avez demandé à rejoindre ${title}. ${owner} ou un gestionnaire décidera';
	@override String get unknownCode => 'Aucune opération partagée n\'a ce code d\'invitation';
	@override String get removed => 'Cet appareil a été retiré de cette opération';
	@override String get rateLimited => 'Trop de tentatives. Veuillez réessayer plus tard';
	@override String rateLimitedFor({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Trop de tentatives. Veuillez réessayer dans ${count} minute',
		other: 'Trop de tentatives. Veuillez réessayer dans ${count} minutes',
	);
	@override String get ownOperation => 'C\'est l\'une de vos opérations';
	@override String get unexpected => 'Impossible de rejoindre l\'opération : la réponse n\'a pas été comprise';
	@override String get noAccount => 'Activez la synchronisation dans les Paramètres pour rejoindre une opération partagée';
	@override String failed({required Object error}) => 'Impossible de rejoindre l\'opération : ${error}';
	@override String get unavailable => 'Impossible de joindre le serveur de synchronisation pour rejoindre l\'opération';
	@override String get noNearby => 'Aucun appareil à proximité n\'a ce code d\'invitation, et le serveur de synchronisation est injoignable';
	@override String request({required Object call}) => '${call} demande à rejoindre l\'opération';
	@override String requestTo({required Object call, required Object title}) => '${call} demande à rejoindre ${title}';
	@override String get requestOpen => 'Ouvrir';
	@override String joinedTo({required Object title}) => 'Vous avez rejoint ${title}';
	@override String declinedFor({required Object owner}) => 'Votre demande pour rejoindre l\'opération partagée de ${owner} a été refusée';
	@override String get declined => 'Votre demande pour rejoindre une opération partagée a été refusée';
	@override String recoverFrom({required Object title, required Object device}) => 'Récupérer ${title} depuis ${device} ?';
	@override String recoverAnyFrom({required Object device}) => 'Récupérer votre opération partagée depuis ${device} ?';
	@override String get recover => 'Récupérer';
	@override String get recoverLater => 'Pas maintenant';
	@override late final _Translations$sharedOperations$proposed$fr proposed = _Translations$sharedOperations$proposed$fr._(_root);
	@override late final _Translations$sharedOperations$ended$fr ended = _Translations$sharedOperations$ended$fr._(_root);
	@override String get noAnswer => 'L\'appareil à proximité ayant ce code d\'invitation n\'a pas répondu. Réessayez';
	@override late final _Translations$sharedOperations$refused$fr refused = _Translations$sharedOperations$refused$fr._(_root);
}

// Path: diagInfo
class _Translations$diagInfo$fr extends Translations$diagInfo$en {
	_Translations$diagInfo$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Informations de diagnostic';
	@override String get gathering => 'Collecte des informations de diagnostic…';
	@override String get copy => 'Copier';
	@override String get copied => 'Informations de diagnostic copiées dans le presse-papiers';
	@override String get send => 'Envoyer au serveur';
	@override String get sent => 'Envoyé. Merci !';
	@override String get notSent => 'Ce build ne peut pas envoyer de signalements. Copiez plutôt le texte et envoyez-le-nous';
	@override String get sendFailed => 'Impossible de l\'envoyer. Copiez plutôt le texte et envoyez-le-nous';
	@override String get offline => 'Vous êtes hors ligne. Copiez plutôt le texte et envoyez-le-nous';
	@override String get copyFailed => 'Impossible de copier. Sélectionnez plutôt le texte et copiez-le';
}

// Path: wrapped
class _Translations$wrapped$fr extends Translations$wrapped$en {
	_Translations$wrapped$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => 'Wrapped ${year}';
	@override String get close => 'Fermer Wrapped';
	@override String get previous => 'Diapositive précédente';
	@override String get next => 'Diapositive suivante';
	@override String shareMessage({required Object year}) => 'Mon année ${year} sur l\'air, avec Ham2K Power Logger #Ham2KWrapped';
	@override String fileName({required Object year, required Object slide}) => 'wrapped-${year}-${slide}';
	@override String get shareFailed => 'Impossible de partager la diapositive. Réessayez.';
	@override String saveFailed({required Object error}) => 'Impossible d\'enregistrer la diapositive : ${error}';
	@override String get copyFailed => 'Le presse-papiers n\'a pas accepté l\'image. Réessayez.';
	@override late final _Translations$wrapped$footer$fr footer = _Translations$wrapped$footer$fr._(_root);
	@override late final _Translations$wrapped$intro$fr intro = _Translations$wrapped$intro$fr._(_root);
	@override late final _Translations$wrapped$totals$fr totals = _Translations$wrapped$totals$fr._(_root);
	@override late final _Translations$wrapped$bandsModes$fr bandsModes = _Translations$wrapped$bandsModes$fr._(_root);
	@override late final _Translations$wrapped$activations$fr activations = _Translations$wrapped$activations$fr._(_root);
	@override late final _Translations$wrapped$hunting$fr hunting = _Translations$wrapped$hunting$fr._(_root);
	@override String programRefs({required Object unit, required Object program}) => '${unit} ${program}';
	@override late final _Translations$wrapped$programs$fr programs = _Translations$wrapped$programs$fr._(_root);
	@override late final _Translations$wrapped$people$fr people = _Translations$wrapped$people$fr._(_root);
	@override late final _Translations$wrapped$dxcc$fr dxcc = _Translations$wrapped$dxcc$fr._(_root);
	@override late final _Translations$wrapped$map$fr map = _Translations$wrapped$map$fr._(_root);
	@override late final _Translations$wrapped$distance$fr distance = _Translations$wrapped$distance$fr._(_root);
	@override late final _Translations$wrapped$time$fr time = _Translations$wrapped$time$fr._(_root);
	@override late final _Translations$wrapped$endings$fr endings = _Translations$wrapped$endings$fr._(_root);
	@override late final _Translations$wrapped$support$fr support = _Translations$wrapped$support$fr._(_root);
	@override late final _Translations$wrapped$notice$fr notice = _Translations$wrapped$notice$fr._(_root);
	@override late final _Translations$wrapped$settingsRow$fr settingsRow = _Translations$wrapped$settingsRow$fr._(_root);
}

// Path: common.list
class _Translations$common$list$fr extends Translations$common$list$en {
	_Translations$common$list$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String pair({required Object first, required Object second}) => '${first} et ${second}';
	@override String more({required Object first, required Object rest}) => '${first}, ${rest}';
}

// Path: home.nav
class _Translations$home$nav$fr extends Translations$home$nav$en {
	_Translations$home$nav$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get operations => 'Opérations';
	@override String get chase => 'Chasse';
	@override String get logs => 'Journaux';
	@override String get maps => 'Cartes';
	@override String get settings => 'Paramètres';
}

// Path: home.panels
class _Translations$home$panels$fr extends Translations$home$panels$en {
	_Translations$home$panels$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get operations => 'Liste d\'opérations';
	@override String get operationsDescription => 'Vos opérations, les plus récentes en premier.';
	@override String get version => 'Version actuelle';
	@override String get versionDescription => 'Le logo Ham2K, le nom de cette application et le build que vous utilisez.';
}

// Path: home.logs
class _Translations$home$logs$fr extends Translations$home$logs$en {
	_Translations$home$logs$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Journaux';
	@override String get titleFor => 'Journaux pour';
	@override String get emptyCallsigns => 'Pas encore de QSOs enregistrés';
	@override String emptyQsos({required Object call}) => 'Aucun QSO pour ${call}';
	@override String get mapNoSelection => 'Sélectionnez un QSO pour le voir sur la carte';
	@override String get searchHint => 'Rechercher un indicatif ou un nom';
	@override String get noSearchMatches => 'Aucun QSO ne correspond à votre recherche';
	@override String get readFailed => 'Impossible de lire ce journal';
	@override String get refreshFailed => 'Impossible de rafraîchir ce journal, il est donc affiché tel qu\'à sa dernière lecture';
	@override String get exportStale => 'Impossible de rafraîchir ce journal, et un export omettrait ce qui a changé depuis';
	@override late final _Translations$home$logs$unreadable$fr unreadable = _Translations$home$logs$unreadable$fr._(_root);
	@override String get titleAll => 'Tous les journaux';
	@override String get allCallsigns => 'Tous les indicatifs';
	@override String get noOperation => 'Hors opération';
	@override String get unsavedTitle => 'Modifications non enregistrées';
	@override String get unsavedBody => 'Ce QSO contient des modifications que vous n\'avez pas enregistrées.';
	@override String get pendingDeleteBody => 'Ce QSO est marqué pour suppression.';
	@override String get editGone => 'Non enregistré : ce QSO ne fait plus partie de ce journal.';
	@override String get discard => 'Abandonner';
	@override late final _Translations$home$logs$sheet$fr sheet = _Translations$home$logs$sheet$fr._(_root);
	@override late final _Translations$home$logs$groupBy$fr groupBy = _Translations$home$logs$groupBy$fr._(_root);
	@override late final _Translations$home$logs$period$fr period = _Translations$home$logs$period$fr._(_root);
	@override late final _Translations$home$logs$periodTitle$fr periodTitle = _Translations$home$logs$periodTitle$fr._(_root);
	@override late final _Translations$home$logs$columns$fr columns = _Translations$home$logs$columns$fr._(_root);
	@override late final _Translations$home$logs$imports$fr imports = _Translations$home$logs$imports$fr._(_root);
	@override late final _Translations$home$logs$qsl$fr qsl = _Translations$home$logs$qsl$fr._(_root);
	@override late final _Translations$home$logs$panels$fr panels = _Translations$home$logs$panels$fr._(_root);
	@override late final _Translations$home$logs$import$fr import = _Translations$home$logs$import$fr._(_root);
	@override late final _Translations$home$logs$review$fr review = _Translations$home$logs$review$fr._(_root);
}

// Path: chase.station
class _Translations$chase$station$fr extends Translations$chase$station$en {
	_Translations$chase$station$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Station de chasse';
	@override String get stationLabel => 'Station : ';
	@override String get operatorLabel => 'Op : ';
	@override String get noLocation => 'Aucun emplacement';
}

// Path: chase.periodInline
class _Translations$chase$periodInline$fr extends Translations$chase$periodInline$en {
	_Translations$chase$periodInline$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get today => 'aujourd\'hui';
	@override String get thisWeek => 'cette semaine';
	@override String get last14Days => 'dans les 14 derniers jours';
	@override String get thisMonth => 'ce mois-ci';
}

// Path: chase.periodStats
class _Translations$chase$periodStats$fr extends Translations$chase$periodStats$en {
	_Translations$chase$periodStats$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get today => 'Statistiques du jour';
	@override String get thisWeek => 'Statistiques de la semaine';
	@override String get last14Days => 'Statistiques des 14 derniers jours';
	@override String get thisMonth => 'Statistiques du mois';
}

// Path: chase.period
class _Translations$chase$period$fr extends Translations$chase$period$en {
	_Translations$chase$period$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get today => 'Aujourd\'hui';
	@override String get thisWeek => 'Cette semaine';
	@override String get last14Days => '14 derniers jours';
	@override String get thisMonth => 'Ce mois-ci';
}

// Path: chase.goals
class _Translations$chase$goals$fr extends Translations$chase$goals$en {
	_Translations$chase$goals$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Objectifs de chasse';
	@override String remove({required Object name}) => 'Arrêter de chasser ${name}';
	@override String get extensionsTitle => 'Autres programmes de chasse';
	@override String setSetting({required Object label}) => 'Définir ${label}';
	@override String settingTitle({required Object program, required Object label}) => '${program} : ${label}';
	@override String invalidGrid({required Object grid}) => '${grid} n\'est pas une grille valide';
}

// Path: chase.panels
class _Translations$chase$panels$fr extends Translations$chase$panels$en {
	_Translations$chase$panels$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get logging => 'QSOs';
	@override String get loggingDescription => 'Les contrôles de saisie au-dessus des QSOs chassés sur la période.';
	@override String get info => 'Infos';
	@override String get infoDescription => 'L\'indicatif en cours de saisie, ou les statistiques de la période.';
	@override String get spots => 'Spots';
	@override String get spotsDescription => 'Les stations spottées sur l\'air, prêtes à être chassées.';
	@override String get map => 'Carte';
	@override String get mapDescription => 'Les QSOs de la période et la station en cours de saisie.';
}

// Path: chase.claims
class _Translations$chase$claims$fr extends Translations$chase$claims$en {
	_Translations$chase$claims$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get checking => 'Vérification des QSOs pour la chasse';
	@override String rebuilding({required Object program}) => 'Vérification du journal pour ${program}';
	@override String progress({required Object done, required Object total}) => '${done} sur ${total} QSOs';
}

// Path: chase.notice
class _Translations$chase$notice$fr extends Translations$chase$notice$en {
	_Translations$chase$notice$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String newRef({required Object program}) => 'Nouveau ${program}';
	@override String newRefGuess({required Object program}) => 'Probablement nouveau ${program}';
	@override String newBand({required Object program}) => 'Nouvelle bande ${program}';
	@override String newBandGuess({required Object program}) => 'Probablement nouvelle bande ${program}';
	@override String newMode({required Object program}) => 'Nouveau mode ${program}';
	@override String newModeGuess({required Object program}) => 'Probablement nouveau mode ${program}';
	@override String unconfirmed({required Object program}) => '${program} non confirmé';
	@override String programGuess({required Object notice}) => 'Probablement ${notice}';
}

// Path: chase.alerts
class _Translations$chase$alerts$fr extends Translations$chase$alerts$en {
	_Translations$chase$alerts$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Alertes';
	@override String get newRef => 'Nouvelle référence';
	@override String get newBand => 'Nouvelle bande';
	@override String get newMode => 'Nouveau mode';
	@override String get unconfirmed => 'Non confirmé';
}

// Path: chase.imports
class _Translations$chase$imports$fr extends Translations$chase$imports$en {
	_Translations$chase$imports$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String importFrom({required Object label}) => 'Importer ${label}';
	@override String pickTitle({required Object file}) => 'Importer ${file} en tant que';
	@override String done({required Object count, required Object program, required Object file}) => '${count} entrées ${program} importées depuis ${file}';
	@override String doneSkipped({required Object count, required Object program, required Object file, required Object skipped}) => '${count} entrées ${program} importées depuis ${file}, ${skipped} illisibles ignorées';
	@override String nothing({required Object file, required Object program}) => '${file} ne contient rien que ${program} puisse importer';
	@override String failed({required Object program, required Object file}) => '${program} n\'a pas pu lire ${file}';
	@override String unreadable({required Object program, required Object skipped, required Object file}) => '${program} n\'a pu lire aucun des ${skipped} enregistrements de ${file}';
	@override String noProgram({required Object file}) => 'Aucun programme de chasse n\'importe ${file}';
}

// Path: dialogs.lookupDespiteAssistance
class _Translations$dialogs$lookupDespiteAssistance$fr extends Translations$dialogs$lookupDespiteAssistance$en {
	_Translations$dialogs$lookupDespiteAssistance$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Rechercher en ligne ?';
	@override String get body => 'L\'assistance est désactivée pour cette opération. La recherche de tous les QSOs utilisera des services en ligne comme QRZ, pour cette fois uniquement.';
	@override String bodyRules({required Object rules}) => 'L\'assistance est désactivée pour cette opération afin de respecter le règlement ${rules}. La recherche de tous les QSOs utilisera des services en ligne comme QRZ, pour cette fois uniquement.';
	@override String get action => 'Rechercher en ligne';
}

// Path: dialogs.callChange
class _Translations$dialogs$callChange$fr extends Translations$dialogs$callChange$en {
	_Translations$dialogs$callChange$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String invalidCallsign({required Object call}) => 'Indicatif invalide : ${call}';
	@override String invalidCallsigns({required Object calls}) => 'Indicatifs invalides : ${calls}';
	@override String operatorSoFar({required Object previous, required Object typed}) => '${previous} a opéré jusqu\'à présent. ${typed} sera enregistré pour les nouveaux contacts.';
	@override String operatorNoneSoFar({required Object typed}) => 'Aucun opérateur enregistré jusqu\'à présent. ${typed} sera enregistré pour les nouveaux contacts.';
	@override String operatorSeveral({required Object calls, required Object typed}) => 'Cette opération contient déjà des contacts faits par ${calls}. ${typed} ne sera enregistré que pour les nouveaux.';
	@override String operatorRestamp({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Enregistrer aussi ${typed} comme opérateur du contact déjà saisi',
		other: 'Enregistrer aussi ${typed} comme opérateur des ${count} contacts déjà saisis',
	);
	@override String get operatorSeveralStations => 'Lorsque plusieurs stations sont utilisées sur l\'air, les opérateurs distincts ne sont pas pris en charge';
	@override String get contactsUnreadable => 'Les contacts de cette opération n\'ont pas pu être lus, changer un indicatif ici ne proposera donc pas de les mettre à jour';
	@override String restampFailed({required Object error}) => 'Les contacts déjà saisis n\'ont pas pu être mis à jour, aucune modification n\'a donc été effectuée : ${error}';
	@override String restampShortfall({required Object written, required Object planned}) => '${written} contacts sur ${planned} ont été mis à jour — les autres ne font plus partie de cette opération';
}

// Path: operation.tabs
class _Translations$operation$tabs$fr extends Translations$operation$tabs$en {
	_Translations$operation$tabs$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String qsos({required Object count}) => '${count} QSOs';
	@override String get info => 'INFOS';
	@override String get spots => 'SPOTS';
	@override String get map => 'CARTE';
	@override String get qsosPlain => 'QSOs';
	@override String get clock => 'Horloge';
	@override String get weather => 'Météo';
	@override String get website => 'Site web';
	@override String get remoteScreen => 'Écran distant';
	@override String get solar => 'Solaire';
	@override String get radio => 'Radio';
	@override String get summaries => 'Résumés de l\'opération';
}

// Path: operation.positions
class _Translations$operation$positions$fr extends Translations$operation$positions$en {
	_Translations$operation$positions$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get nobodyYet => 'Aucune autre position d\'opération ne partage encore cette opération.';
	@override String positionLabel({required Object number}) => 'Pos : ${number}';
	@override String operatorLabel({required Object call}) => 'Op : ${call}';
	@override String get unnamedPosition => 'Une autre position';
	@override String get thisDevice => 'Notre position d\'opération';
	@override String get nameIn => ' à ';
	@override String get panelTitle => 'Positions';
	@override String get panelDescription => 'Ce que chaque position d\'opération partageant cette opération enregistre en ce moment.';
}

// Path: operation.lifecycle
class _Translations$operation$lifecycle$fr extends Translations$operation$lifecycle$en {
	_Translations$operation$lifecycle$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get paused => 'En pause';
	@override String pausedFor({required Object time}) => 'Pause de ${time}';
	@override String get completed => 'Opération terminée';
	@override String get start => 'Marquer le début';
	@override String get pause => 'Pause';
	@override String get continueOperation => 'Continuer';
	@override String get restart => 'Redémarrer';
	@override String get exports => 'Exports';
	@override String get end => 'Terminer l\'opération';
	@override String get moveFailed => 'Impossible de changer l\'état de l\'opération';
	@override String get started => 'Commencée';
	@override String get restarted => 'Redémarrée';
	@override String restartedAfter({required Object name, required Object time}) => '${name} après ${time}';
	@override String get finished => 'Terminée';
	@override String finishedWith({required Object name, required Object qsos, required Object time}) => '${name}, avec ${qsos} en ${time}';
	@override String lastExportAgo({required Object time}) => 'Dernier export\n${time}';
	@override String lastExportOn({required Object date}) => 'Dernier export le\n${date}';
	@override String get justNow => 'à l\'instant';
	@override String minutesAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'il y a ${count} minute',
		other: 'il y a ${count} minutes',
	);
	@override String hoursAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'il y a ${count} heure',
		other: 'il y a ${count} heures',
	);
}

// Path: operation.menu
class _Translations$operation$menu$fr extends Translations$operation$menu$en {
	_Translations$operation$menu$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get showRstFields => 'Afficher les champs RST';
	@override String get showStateField => 'Afficher le champ État';
	@override String get showGridField => 'Afficher le champ Grille';
	@override String get showOptionalFields => 'Afficher les champs de saisie optionnels';
	@override String get includeOurExchange => 'Inclure notre échange dans les champs de saisie';
	@override String get showDeletedQsos => 'Afficher les QSOs supprimés';
	@override String get showDeletedOps => 'Afficher les opérations supprimées';
	@override String get showQsoNumbers => 'Afficher les numéros de QSO';
	@override String get lookupAllQsos => 'Rechercher tous les QSOs';
	@override String get loggingSettingsTitle => 'Paramètres de saisie';
	@override String get actionsSection => 'Actions';
}

// Path: operation.layout
class _Translations$operation$layout$fr extends Translations$operation$layout$en {
	_Translations$operation$layout$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ajouter un panneau';
	@override String get availableSection => 'Panneaux disponibles';
	@override String panelSettings({required Object panel}) => 'Paramètres de ${panel}';
	@override String get panelSettingsAction => 'Paramètres du panneau';
	@override String get panelImportFile => 'Importer depuis un fichier…';
	@override String get panelExportFile => 'Exporter vers un fichier…';
	@override String panelFileSaved({required Object location}) => 'Enregistré dans ${location}';
	@override String panelFileFailed({required Object error}) => 'Impossible d\'enregistrer le fichier : ${error}';
	@override String panelFileUnreadable({required Object error}) => 'Impossible de lire ce fichier : ${error}';
	@override String panelImportFailed({required Object panel}) => '${panel} n\'a pas pu prendre en charge ce fichier';
	@override String panelMenuFailed({required Object panel, required Object entry}) => '${panel} n\'a pas pu exécuter ${entry}';
	@override String panelSettingsFailed({required Object panel}) => '${panel} n\'a pas pu conserver ses paramètres';
	@override String get viewName => 'Vue d\'opération';
	@override String get viewOptions => 'Options de disposition de la vue';
	@override String get viewTitleBuiltIn => 'Cette vue est intégrée à l\'application, tout comme son nom';
	@override String get resetOptions => 'Rétablir les valeurs par défaut';
	@override String get removePane => 'Retirer';
	@override String resetPaneConfirm({required Object panel}) => 'Rétablir les valeurs par défaut de ${panel} ?';
	@override String get resetPaneConfirmBody => 'Son titre, son en-tête et sa taille reviennent aux valeurs par défaut. Le reste de la disposition ne change pas.';
	@override String get resetViewConfirm => 'Rétablir la disposition par défaut de cette vue ?';
	@override String get resetViewConfirmBody => 'Les panneaux reprennent leur agencement par défaut, et les options de la vue et de chaque panneau reviennent aux valeurs par défaut.';
	@override String paneOptionsTitle({required Object panel}) => 'Paramètres de disposition de ${panel}';
	@override String get paneTitle => 'Titre';
	@override String get paneShowHeader => 'Afficher l\'en-tête';
	@override String get paneShowHeaderTabset => 'Toujours affiché tant que ce volet partage un groupe — c\'est l\'en-tête qui permet d\'accéder aux autres';
	@override String get paneInherit => 'Comme l\'application';
	@override String get searchHint => 'Rechercher des panneaux';
	@override String get noPanelsMatch => 'Aucun panneau ne correspond à votre recherche.';
	@override String get nothingToAdd => 'Cette vue contient déjà tous les panneaux possibles';
	@override String addPanel({required Object panel}) => 'Ajouter ${panel}';
	@override String showPreview({required Object panel}) => 'Aperçu de ${panel}';
	@override String missingExtension({required Object name}) => 'Extension « ${name} » manquante';
	@override String get missingExtensionEnable => 'Activer';
	@override String get missingExtensionInstall => 'Installer…';
	@override String get missingExtensionWontRun => 'Cette version ne peut pas s\'exécuter. Mettez-la à jour dans Paramètres › Extensions.';
	@override String get missingExtensionUnavailable => 'Non disponible dans cette application';
	@override String get missingExtensionNotInCatalog => 'Absente du catalogue';
	@override String get missingExtensionCatalogUnreachable => 'Impossible de joindre le catalogue. Réessayez';
	@override String get missingExtensionFailed => 'Cela n\'a pas fonctionné. Réessayez';
	@override String get previewUnavailable => 'L\'image d\'aperçu de ce panneau n\'a pas pu être affichée.';
	@override String get nestedPaneTitle => 'Plus';
	@override late final _Translations$operation$layout$layouts$fr layouts = _Translations$operation$layout$layouts$fr._(_root);
	@override String get editLayout => 'Modifier la disposition';
	@override String get editingLayout => 'Modification de la disposition';
	@override String get editingLayoutShort => 'Modification';
	@override String get revertLayout => 'Abandonner les modifications de la disposition';
	@override String get done => 'Terminé';
	@override String get layoutUnreadableTitle => 'Impossible de lire la disposition';
	@override String get layoutUnreadableBody => 'Votre disposition enregistrée n\'a pas pu être lue, l\'agencement par défaut est donc affiché à la place. Il ne remplacera votre original que si vous choisissez de le conserver.';
	@override String get layoutUnreadableAction => 'Utiliser cette disposition';
	@override String panelRenderFailed({required Object panel}) => 'Impossible d\'afficher ${panel}';
	@override String panelOverCharacters({required Object panel, required Object max}) => 'Impossible d\'afficher ${panel} : le panneau a envoyé plus de ${max} caractères';
	@override String panelOverElements({required Object panel, required Object max}) => 'Impossible d\'afficher ${panel} : son illustration contient plus de ${max} éléments';
	@override String panelOverDepth({required Object panel, required Object max}) => 'Impossible d\'afficher ${panel} : son illustration est imbriquée sur plus de ${max} niveaux';
	@override String panelNotArtwork({required Object panel}) => 'Impossible d\'afficher ${panel} : son illustration n\'est pas autonome';
	@override String panelOverLayers({required Object panel, required Object max}) => 'Impossible d\'afficher ${panel} : sa scène contient plus de ${max} couches';
	@override String panelOverControls({required Object panel, required Object max}) => 'Impossible d\'afficher ${panel} : sa scène contient plus de ${max} contrôles';
	@override String panelOverItems({required Object panel, required Object max}) => 'Impossible d\'afficher ${panel} : une partie de sa scène contient plus de ${max} entrées';
	@override String panelOverStringLength({required Object panel, required Object max}) => 'Impossible d\'afficher ${panel} : une chaîne de la scène dépasse ${max} caractères';
	@override String panelOverLayoutDepth({required Object panel, required Object max}) => 'Impossible d\'afficher ${panel} : sa disposition est imbriquée sur plus de ${max} niveaux';
	@override String get panelRenderRetry => 'Réessayer';
	@override String get panelActionFailed => 'L\'action de ce panneau a échoué. Réessayez.';
	@override late final _Translations$operation$layout$panels$fr panels = _Translations$operation$layout$panels$fr._(_root);
	@override String get htmlPanelUnsupported => 'Ce panneau nécessite une vue web, que cette plateforme ne fournit pas';
	@override String get htmlPanelUnsupportedOnWeb => 'Ce panneau nécessite un bac à sable que la version web ne peut pas fournir';
}

// Path: operation.export
class _Translations$operation$export$fr extends Translations$operation$export$en {
	_Translations$operation$export$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Exports de l\'opération';
	@override String titleWithCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Exports de l\'opération : ${n} QSO',
		other: 'Exports de l\'opération : ${n} QSOs',
	);
	@override String get logTitle => 'Exports du journal';
	@override String get chaseTitle => 'Exports de chasse';
	@override String get filesTitle => 'Exports de fichiers';
	@override String get cloudSync => 'Synchronisation cloud Ham2K';
	@override String get syncNow => 'Synchroniser maintenant';
	@override String get syncOff => 'La synchronisation est désactivée';
	@override String syncFailed({required Object error}) => 'Échec de la synchronisation : ${error}';
	@override String get syncNotRun => 'La synchronisation n\'a pas été lancée. Vérifiez Synchronisation cloud Ham2K dans les Paramètres.';
	@override String get syncedOperation => 'L\'opération est synchronisée';
	@override String get unsyncedOperation => 'L\'opération a des modifications non synchronisées';
	@override String qsosInOperation({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${n} QSO dans cette opération',
		other: '${n} QSOs dans cette opération',
	);
	@override String qsosToExport({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${n} QSO à exporter',
		other: '${n} QSOs à exporter',
	);
	@override String get progressTitle => 'Exportation';
	@override String progressCount({required num count, required Object done, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${done} sur ${n} QSO',
		other: '${done} sur ${n} QSOs',
	);
	@override String qsosSynced({required Object total}) => 'Les ${total} QSOs sont synchronisés';
	@override String qsosPending({required Object pending, required Object total}) => '${pending} QSOs sur ${total} en attente de synchronisation';
	@override String eventsSynced({required Object total}) => '${total} marqueurs d\'événement synchronisés';
	@override String eventsPending({required Object pending, required Object total}) => '${pending} marqueurs d\'événement sur ${total} en attente';
	@override String get loading => 'Chargement des options d\'export…';
	@override String get noOptions => 'Aucun format d\'export disponible (le moteur d\'extensions est encore en cours de démarrage ?)';
	@override String get nothingLogged => 'Rien à exporter pour l\'instant — cette opération n\'a aucun QSO.';
	@override String get share => 'Partager';
	@override String saveFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Enregistrer ${n} fichier',
		other: 'Enregistrer ${n} fichiers',
	);
	@override String shareFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Partager ${n} fichier',
		other: 'Partager ${n} fichiers',
	);
	@override String exportFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Exporter ${n} fichier',
		other: 'Exporter ${n} fichiers',
	);
	@override String downloadFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Télécharger ${n} fichier',
		other: 'Télécharger ${n} fichiers',
	);
	@override String saveCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Enregistrer ${n} fichier fusionné',
		other: 'Enregistrer ${n} fichiers fusionnés',
	);
	@override String saveAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Enregistrer ${n} fichier',
		other: 'Enregistrer les ${n} fichiers',
	);
	@override String shareCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Partager ${n} fichier fusionné',
		other: 'Partager ${n} fichiers fusionnés',
	);
	@override String shareAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Partager ${n} fichier',
		other: 'Partager les ${n} fichiers',
	);
	@override String exportCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Exporter ${n} fichier fusionné',
		other: 'Exporter ${n} fichiers fusionnés',
	);
	@override String exportAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Exporter ${n} fichier',
		other: 'Exporter les ${n} fichiers',
	);
	@override String downloadCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Télécharger ${n} fichier fusionné',
		other: 'Télécharger ${n} fichiers fusionnés',
	);
	@override String downloadAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Télécharger ${n} fichier',
		other: 'Télécharger les ${n} fichiers',
	);
	@override String saveOne({required Object name}) => 'Enregistrer ${name}';
	@override String shareOne({required Object name}) => 'Partager ${name}';
	@override String exportOne({required Object name}) => 'Exporter ${name}';
	@override String downloadOne({required Object name}) => 'Télécharger ${name}';
	@override String stashFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Stocker ${n} fichier',
		other: 'Stocker ${n} fichiers',
	);
	@override String stashCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Stocker ${n} fichier fusionné',
		other: 'Stocker ${n} fichiers fusionnés',
	);
	@override String stashAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Stocker ${n} fichier',
		other: 'Stocker les ${n} fichiers',
	);
	@override String get settingsButton => 'Paramètres d\'export';
	@override String get settingsTitle => 'Paramètres d\'export';
	@override late final _Translations$operation$export$compactFileNames$fr compactFileNames = _Translations$operation$export$compactFileNames$fr._(_root);
	@override late final _Translations$operation$export$includePrivateData$fr includePrivateData = _Translations$operation$export$includePrivateData$fr._(_root);
	@override String get resultTitle => 'Export terminé';
	@override String get resultFailedTitle => 'Échec de l\'export';
	@override String get resultPartialTitle => 'Export incomplet';
	@override String get replaceTitle => 'Remplacer les fichiers existants ?';
	@override String replace({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${names} est déjà dans ce dossier. Le remplacer ?',
		other: '${count} de ces fichiers sont déjà dans ce dossier : ${names}. Les remplacer ?',
	);
	@override String get replaceConfirm => 'Remplacer';
	@override String notGenerated({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Impossible de créer ce fichier :',
		other: 'Impossible de créer ces fichiers :',
	);
	@override String saveSuccess({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${n} fichier exporté vers ${path}',
		other: '${n} fichiers exportés vers ${path}',
	);
	@override String saveSuccessNamed({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${n} fichier exporté : ${path}',
		other: '${n} fichiers exportés : ${path}',
	);
	@override String shareSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${n} fichier partagé',
		other: '${n} fichiers partagés',
	);
	@override String downloadSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${n} fichier téléchargé',
		other: '${n} fichiers téléchargés',
	);
	@override String exportFailed({required Object error}) => 'Échec de l\'export : ${error}';
	@override late final _Translations$operation$export$stash$fr stash = _Translations$operation$export$stash$fr._(_root);
	@override late final _Translations$operation$export$push$fr push = _Translations$operation$export$push$fr._(_root);
}

// Path: operation.spots
class _Translations$operation$spots$fr extends Translations$operation$spots$en {
	_Translations$operation$spots$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get empty => 'Aucun spot ne correspond à vos filtres';
	@override String get disabledNoLocal => 'Spots désactivés pour cette opération, aucune entrée manuelle';
	@override String get disabledLocalOff => 'Spots désactivés pour cette opération, activez Spots locaux dans Paramètres › Spotting';
	@override String error({required Object error}) => 'Échec du chargement des spots : ${error}';
	@override String get unknownBand => 'Autre';
	@override String get auto => 'Automatique';
	@override String autoValue({required Object value}) => 'Automatique (actuellement ${value})';
	@override String valueAuto({required Object value}) => '${value} (auto)';
	@override String get any => 'Tous';
	@override String get allBands => 'Toutes les bandes';
	@override String get allModes => 'Tous les modes';
	@override String get phoneAndCw => 'Phonie et CW';
	@override String spotsCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} spot',
		other: '${count} spots',
	);
	@override String spotsCountFiltered({required Object count, required Object total}) => 'Affichage de ${count} spots sur ${total}';
	@override String pendingUpdates({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Rafraîchissez pour voir ${count} mise à jour',
		other: 'Rafraîchissez pour voir ${count} mises à jour',
	);
	@override String ageMinutes({required Object minutes}) => '${minutes} minutes';
	@override String get callsOfNote => 'Notes sur les indicatifs';
	@override String get yourSpots => 'Vos spots';
	@override String get picks => 'Sélection des assistants';
	@override String hiddenByAssistants({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} spot masqué par ${names}',
		other: '${count} spots masqués par ${names}',
	);
	@override String get showHidden => 'Afficher';
	@override String get hideHidden => 'Masquer';
	@override String get allSpots => 'Tous les spots';
	@override late final _Translations$operation$spots$continents$fr continents = _Translations$operation$spots$continents$fr._(_root);
	@override late final _Translations$operation$spots$filters$fr filters = _Translations$operation$spots$filters$fr._(_root);
	@override String get unavailableTitle => 'Spots indisponibles';
	@override String unavailableText({required Object sources}) => 'Aucune réponse de ${sources}.';
	@override String get failedTitle => 'Erreur de source de spots';
	@override String failedText({required Object sources}) => 'Erreur renvoyée par ${sources}.';
	@override String get slideLogIt => 'Enregistrer';
	@override String get slideIgnore => 'Ignorer';
	@override String get slideRestore => 'Restaurer';
	@override late final _Translations$operation$spots$logConflict$fr logConflict = _Translations$operation$spots$logConflict$fr._(_root);
}

// Path: operation.import
class _Translations$operation$import$fr extends Translations$operation$import$en {
	_Translations$operation$import$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get integrationsTitle => 'Intégrations';
	@override String integrationSettingsButton({required Object title}) => 'Paramètres de ${title}';
	@override String get manageIntegrationExtensions => 'Gérer vos extensions d\'intégration…';
	@override String get importAdifAction => 'Importer des QSOs depuis ADIF';
	@override String get protocolStatusReceiving => 'Réception de données';
	@override String get protocolStatusNoData => 'Aucune donnée reçue récemment';
	@override String protocolBindError({required Object error}) => 'Impossible de démarrer l\'écoute : ${error}';
	@override String get protocolPortShared => 'Port utilisé par une autre application';
	@override String captureFailed({required Object error}) => 'Les QSOs entrants n\'ont pas pu être enregistrés, nouvelle tentative en cours : ${error}';
	@override String listenFor({required Object program}) => 'Écouter ${program}';
	@override String listenerOffer({required Object program}) => 'Installez son extension pour capturer les QSOs enregistrés par ${program}';
	@override String get heardSectionTitle => 'Écoute des QSOs';
	@override String get senderThisComputer => 'Cet ordinateur';
	@override String get senderNetwork => 'Le réseau';
	@override String get senderNothingHeard => 'Rien pour l\'instant';
	@override String senderComputer({required Object name, required Object address}) => '${name} (${address})';
	@override String get thisDeviceNoAddress => '(cet ordinateur n\'est sur aucun réseau)';
	@override String senderApps({required Object apps, required Object address}) => '${apps} sur ${address}';
	@override String senderAppsThisComputer({required Object apps}) => '${apps} sur cet ordinateur';
	@override String senderAppsNetwork({required Object apps}) => '${apps} sur le réseau';
	@override String senderAdded({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} QSO ajouté',
		other: '${count} QSOs ajoutés',
	);
	@override String senderWaiting({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} QSO en attente',
		other: '${count} QSOs en attente',
	);
	@override String get senderAddToOperation => 'Ajouter à l\'opération';
	@override String get senderAddToChasing => 'Ajouter à la chasse';
	@override String get senderStopAdding => 'Arrêter l\'ajout';
	@override String stationMismatch({required Object call}) => 'Enregistré sous ${call}, qui n\'est pas la station de cette opération';
	@override String stationMismatchChasing({required Object call}) => 'Enregistré sous ${call}, qui n\'est pas la station de chasse';
	@override String get discardAction => 'Abandonner';
	@override String waitingStatus({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} nouveau QSO depuis ${programs}',
		other: '${count} nouveaux QSOs depuis ${programs}',
	);
	@override String get gapDialogTitle => 'Inclure les captures précédentes ?';
	@override String gapDialogBody({required Object count}) => '${count} QSOs de plus ont été capturés plus tôt, avant une interruption des données. Les inclure aussi ?';
	@override String get gapDialogRecentOnly => 'Seulement les récents';
	@override String gapDialogIncludeAll({required Object count}) => 'Inclure les ${count}';
}

// Path: map.outlineIssue
class _Translations$map$outlineIssue$fr extends Translations$map$outlineIssue$en {
	_Translations$map$outlineIssue$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get link => 'Un problème ?';
	@override String get title => 'Signaler un problème de contour';
	@override String get reference => 'Quel contour';
	@override String get severity => 'Quelle gravité ?';
	@override String get minor => 'Détail mineur';
	@override String get major => 'Problème important';
	@override String get explanation => 'Qu\'est-ce qui ne va pas ?';
	@override String get explanationHint => 'Ce qui est faux dans le contour, et où';
	@override String get send => 'Envoyer';
	@override String get sending => 'Envoi de votre signalement — merci';
	@override String get copy => 'Copier le signalement';
	@override String get notSent => 'Impossible d\'envoyer le signalement';
	@override String get copied => 'Signalement copié';
	@override String get notCopied => 'Impossible de copier le signalement';
}

// Path: map.postcard
class _Translations$map$postcard$fr extends Translations$map$postcard$en {
	_Translations$map$postcard$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get button => 'Carte postale de l\'opération';
	@override String title({required Object title}) => 'Carte postale pour ${title}';
	@override String get portrait => 'Portrait';
	@override String get landscape => 'Paysage';
	@override String get square => 'Carré';
	@override String get save => 'Enregistrer…';
	@override String get download => 'Télécharger';
	@override String get share => 'Partager';
	@override String get copy => 'Copier';
	@override String get copied => 'Copié dans le presse-papiers';
	@override String saved({required Object path}) => 'Enregistré dans ${path}';
	@override String downloaded({required Object name}) => '${name} téléchargé';
	@override String savedMany({required Object count, required Object path}) => '${count} images enregistrées dans ${path}';
	@override String savedFiles({required Object names}) => 'Enregistré : ${names}';
	@override String savePartial({required Object error, required Object names}) => '${error} — déjà enregistré : ${names}';
	@override String savePartialFirst({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${error} — la première page avait déjà été enregistrée',
		other: '${error} — les ${count} premières pages avaient déjà été enregistrées',
	);
	@override String get saveToPhotos => 'Enregistrer dans Photos';
	@override String get saveToGallery => 'Enregistrer dans la galerie';
	@override String get saveToFiles => 'Enregistrer dans Fichiers…';
	@override String get savedToPhotos => 'Enregistré dans Photos';
	@override String savedManyToPhotos({required Object count}) => '${count} images enregistrées dans Photos';
	@override String get savedToGallery => 'Enregistré dans la galerie';
	@override String savedManyToGallery({required Object count}) => '${count} images enregistrées dans la galerie';
	@override String get photosDenied => 'L\'accès à Photos est désactivé pour cette application — autorisez « Ajouter des photos uniquement » dans Réglages';
	@override String get photosRestricted => 'L\'ajout à Photos est restreint sur cet appareil, par Temps d\'écran ou un profil d\'appareil';
	@override String downloadedMany({required Object count}) => 'Téléchargement de ${count} images — autorisez-les si le navigateur le demande';
	@override String get mapLeftOut => 'La carte ne s\'est pas chargée, elle a donc été omise';
	@override String withMapLeftOut({required Object outcome}) => '${outcome} — la carte ne s\'est pas chargée, elle a donc été omise';
	@override String continued({required Object title}) => '${title} (suite)';
	@override String get previousPage => 'Page précédente';
	@override String get nextPage => 'Page suivante';
	@override String pageOf({required Object page, required Object count}) => 'Page ${page} sur ${count}';
	@override String bandQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} QSO',
		other: '${count} QSOs',
	);
	@override String get options => 'Options de la carte postale';
	@override String get bandLegend => 'Afficher la légende des bandes';
	@override String get grayline => 'Afficher la ligne grise';
	@override String get sectionsAndOrder => 'Sections du résumé et ordre';
	@override String get sectionDays => 'Chaque jour';
	@override String get reset => 'Réinitialiser';
	@override String failed({required Object error}) => 'Impossible de créer la carte postale : ${error}';
	@override String get mapNotReady => 'La carte n\'a pas fini de se charger. Vérifiez la connexion et réessayez.';
	@override String saveFailed({required Object error}) => 'Impossible d\'enregistrer la carte postale : ${error}';
	@override String get copyFailed => 'Le presse-papiers n\'a pas accepté l\'image. Réessayez.';
	@override String get shareFailed => 'Impossible de partager la carte postale. Réessayez.';
	@override String get fileName => 'carte-postale';
}

// Path: activitiesView.gpsOrReference
class _Translations$activitiesView$gpsOrReference$fr extends Translations$activitiesView$gpsOrReference$en {
	_Translations$activitiesView$gpsOrReference$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Quel emplacement devons-nous utiliser ?';
	@override String body({required Object distance, required Object ref}) => 'Votre emplacement GPS est à ${distance} de ${ref}';
	@override String refBody({required Object ref, required Object distance, required Object other}) => '${ref} est à ${distance} de ${other}';
	@override String get gps => 'Emplacement GPS';
	@override String get currentGps => 'Emplacement GPS actuel';
	@override String get liveGps => 'Emplacement GPS en direct';
	@override String liveGpsNow({required Object grid}) => '${grid} actuellement — mise à jour toutes les 5 minutes';
	@override String get liveGpsFailed => 'Impossible de changer l\'emplacement GPS en direct';
}

// Path: loggingControls.info
class _Translations$loggingControls$info$fr extends Translations$loggingControls$info$en {
	_Translations$loggingControls$info$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get noQsos => 'Pas encore de QSOs… Allez faire de la radio !';
	@override String get qsoCountOne => '1 QSO';
	@override String qsoCountOther({required Object count}) => '${count} QSOs';
	@override String qsosInTime({required Object count, required Object time}) => '${count} en ${time}';
	@override String ratePerHour({required Object rate}) => '${rate} QSO/h';
	@override String rateWithSplit({required Object rate, required Object paused, required Object active}) => '${rate} (${paused} en pause, ${active} en activité)';
	@override String ratePerDay({required Object rate}) => '${rate} QSO/jour';
	@override String sinceLast({required Object time}) => '${time} depuis le dernier';
	@override String ratePer10({required Object rate}) => '${rate} Q/h pour les 10 derniers';
	@override String ratePer100({required Object rate}) => '${rate} Q/h pour les 100 derniers';
	@override String distanceTo({required Object distance}) => '${distance} vers';
	@override String distanceBearingTo({required Object distance, required Object bearing}) => '${distance} (${bearing}°) vers';
	@override String distanceBearingsTo({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) vers';
	@override String distanceAway({required Object distance}) => '${distance} de distance';
	@override String distanceBearingAway({required Object distance, required Object bearing}) => '${distance} (${bearing}°) de distance';
	@override String distanceBearingsAway({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) de distance';
	@override String noticeFromScorer({required Object scorer, required Object notice}) => '${scorer} : ${notice}';
	@override String get noticeDupe => 'Doublon !';
	@override String get noticeNewBand => 'Nouvelle bande';
	@override String get noticeNewMode => 'Nouveau mode';
	@override String get noticeNewDXCC => 'Nouveau DXCC';
	@override String get noticeNewState => 'Nouvel État';
	@override String get noticeNewProvince => 'Nouvelle province';
	@override String get noticeNewDay => 'Nouveau jour';
	@override String get noticeNewRef => 'Nouvelle ref';
	@override String get noticeNewMult => 'Nouveau multiplicateur';
	@override String get noticeNewZone => 'Nouvelle zone';
	@override String get noticeInvalidMode => 'Mauvais mode';
	@override String get noticeInvalidBand => 'Mauvaise bande';
	@override String get noticeInvalidCategory => 'Non contactable';
	@override String get noticeOverTime => 'Hors période';
	@override String get noticeWorkedBefore => 'Déjà contacté';
	@override String get noticeNewPark => 'Nouveau parc';
	@override String get noticeNewSection => 'Nouvelle section';
	@override String get noticeBonusStation => 'Station bonus !';
	@override String get noticeMissingExchange => 'Aucun échange';
	@override String get noticeInvalidExchange => 'Échange invalide';
	@override String get noticeUnknownEvent => 'Événement inconnu';
	@override String get noticeIncompleteCall => 'Indicatif incomplet — non compté';
	@override String get noticeOurGrid => 'Définir notre grille';
	@override String get noticeRareCounty => 'Comté rare !';
	@override String get noticeOurLocation => 'Définir notre comté';
	@override String get noticeShortGrid => 'Grille trop courte';
}

// Path: qsoList.find
class _Translations$qsoList$find$fr extends Translations$qsoList$find$en {
	_Translations$qsoList$find$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String menuItem({required Object shortcut}) => 'Rechercher dans le journal (${shortcut})';
	@override String get menuItemNoShortcut => 'Rechercher dans le journal';
	@override String get hint => 'Numéro de QSO ou indicatif';
	@override String get noMatches => 'Aucun résultat';
	@override String get noOperationQsos => 'Aucun QSO dans cette opération';
	@override String get noPeriodQsos => 'Aucun QSO sur cette période';
	@override String get outsideQsosOne => '1 QSO hors de cette opération';
	@override String outsideQsosOther({required Object count}) => '${count} QSOs hors de cette opération';
	@override String get pastQsosOne => '1 QSO antérieur';
	@override String pastQsosOther({required Object count}) => '${count} QSOs antérieurs';
}

// Path: callInfo.history
class _Translations$callInfo$history$fr extends Translations$callInfo$history$en {
	_Translations$callInfo$history$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String last7days({required Object n}) => '${n} dans les 7 derniers jours';
	@override String today({required Object n}) => '${n} aujourd\'hui';
	@override String qsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${n} QSO',
		other: '${n} QSOs',
	);
}

// Path: settings.theme
class _Translations$settings$theme$fr extends Translations$settings$theme$en {
	_Translations$settings$theme$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Thème';
	@override String get system => 'Suivre les paramètres du système';
	@override String get light => 'Clair';
	@override String get dark => 'Sombre';
}

// Path: settings.themeDescription
class _Translations$settings$themeDescription$fr extends Translations$settings$themeDescription$en {
	_Translations$settings$themeDescription$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get system => 'Utilisation des paramètres du système';
	@override String get light => 'Toujours en mode clair';
	@override String get dark => 'Toujours en mode sombre';
}

// Path: settings.fontScaleOpts
class _Translations$settings$fontScaleOpts$fr extends Translations$settings$fontScaleOpts$en {
	_Translations$settings$fontScaleOpts$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get smallestMinusMinus => 'Le plus petit--';
	@override String get smallestMinus => 'Le plus petit-';
	@override String get smallest => 'Le plus petit';
	@override String get smaller => 'Plus petit';
	@override String get normal => 'Normal';
	@override String get larger => 'Plus grand';
	@override String get largest => 'Le plus grand';
	@override String get largestPlus => 'Le plus grand+';
	@override String get largestPlusPlus => 'Le plus grand++';
}

// Path: settings.keepDeviceAwake
class _Translations$settings$keepDeviceAwake$fr extends Translations$settings$keepDeviceAwake$en {
	_Translations$settings$keepDeviceAwake$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Garder l\'appareil allumé';
	@override String get descriptionOn => 'Maintien de l\'appareil allumé tant que vous êtes sur l\'écran de saisie ou qu\'une synchronisation est en cours';
	@override String get descriptionOff => 'Mise en veille comme d\'habitude';
}

// Path: settings.layoutDensityOpts
class _Translations$settings$layoutDensityOpts$fr extends Translations$settings$layoutDensityOpts$en {
	_Translations$settings$layoutDensityOpts$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get auto => 'Automatique';
	@override String get densest => 'Le plus dense';
	@override String get dense => 'Dense';
	@override String get normal => 'Normal';
	@override String get sparse => 'Aéré';
	@override String get sparsest => 'Le plus aéré';
}

// Path: settings.distanceUnitsOpts
class _Translations$settings$distanceUnitsOpts$fr extends Translations$settings$distanceUnitsOpts$en {
	_Translations$settings$distanceUnitsOpts$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get kilometers => 'Kilomètres';
	@override String get miles => 'Miles';
}

// Path: settings.logging
class _Translations$settings$logging$fr extends Translations$settings$logging$en {
	_Translations$settings$logging$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Saisie';
	@override late final _Translations$settings$logging$leftieMode$fr leftieMode = _Translations$settings$logging$leftieMode$fr._(_root);
	@override late final _Translations$settings$logging$countryFlags$fr countryFlags = _Translations$settings$logging$countryFlags$fr._(_root);
	@override late final _Translations$settings$logging$countryFlagsDescription$fr countryFlagsDescription = _Translations$settings$logging$countryFlagsDescription$fr._(_root);
	@override late final _Translations$settings$logging$suggestDefaultOperator$fr suggestDefaultOperator = _Translations$settings$logging$suggestDefaultOperator$fr._(_root);
	@override late final _Translations$settings$logging$showBearing$fr showBearing = _Translations$settings$logging$showBearing$fr._(_root);
	@override late final _Translations$settings$logging$showReverseBearing$fr showReverseBearing = _Translations$settings$logging$showReverseBearing$fr._(_root);
	@override late final _Translations$settings$logging$swapLoggingFields$fr swapLoggingFields = _Translations$settings$logging$swapLoggingFields$fr._(_root);
	@override late final _Translations$settings$logging$swapLoggingFieldsDescription$fr swapLoggingFieldsDescription = _Translations$settings$logging$swapLoggingFieldsDescription$fr._(_root);
	@override late final _Translations$settings$logging$trackOpStyle$fr trackOpStyle = _Translations$settings$logging$trackOpStyle$fr._(_root);
	@override late final _Translations$settings$logging$trackOpStyleDescription$fr trackOpStyleDescription = _Translations$settings$logging$trackOpStyleDescription$fr._(_root);
	@override late final _Translations$settings$logging$alwaysShowStyle$fr alwaysShowStyle = _Translations$settings$logging$alwaysShowStyle$fr._(_root);
	@override late final _Translations$settings$logging$autoAdvanceFields$fr autoAdvanceFields = _Translations$settings$logging$autoAdvanceFields$fr._(_root);
	@override late final _Translations$settings$logging$defaultReport$fr defaultReport = _Translations$settings$logging$defaultReport$fr._(_root);
	@override late final _Translations$settings$logging$defaultReportCW$fr defaultReportCW = _Translations$settings$logging$defaultReportCW$fr._(_root);
	@override String invalidReport({required Object example}) => 'Report incomplet : donnez-le en chiffres, par exemple ${example}';
	@override late final _Translations$settings$logging$defaultReportFT8$fr defaultReportFT8 = _Translations$settings$logging$defaultReportFT8$fr._(_root);
	@override late final _Translations$settings$logging$numbersRow$fr numbersRow = _Translations$settings$logging$numbersRow$fr._(_root);
	@override late final _Translations$settings$logging$numbersRowExtra$fr numbersRowExtra = _Translations$settings$logging$numbersRowExtra$fr._(_root);
	@override late final _Translations$settings$logging$numbersRowVibrate$fr numbersRowVibrate = _Translations$settings$logging$numbersRowVibrate$fr._(_root);
	@override String get bands => 'Bandes préférées';
	@override String get modes => 'Modes préférés';
}

// Path: settings.catServer
class _Translations$settings$catServer$fr extends Translations$settings$catServer$en {
	_Translations$settings$catServer$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Serveur CAT';
	@override String get description => 'Autoriser d\'autres applications (WSJT-X, logiciels de journalisation, etc.) à piloter la radio via Ham2K Power Logger.';
	@override String get protocol => 'Protocole';
	@override late final _Translations$settings$catServer$protocolOpts$fr protocolOpts = _Translations$settings$catServer$protocolOpts$fr._(_root);
	@override String get port => 'Port';
	@override String get openAccess => 'Accès ouvert';
	@override String get openAccessOn => 'N\'importe quel ordinateur du réseau local peut se connecter.';
	@override String get openAccessOff => 'Seules les applications de cet ordinateur peuvent se connecter.';
	@override String get allowTransmit => 'Autoriser les applications à émettre';
	@override String allowTransmitOn({required Object minutes}) => 'Les applications peuvent passer la radio en émission par le PTT, jusqu\'à ${minutes} minutes à la fois.';
	@override String allowTransmitOnNetwork({required Object minutes}) => 'Les applications de n\'importe quel ordinateur du réseau local peuvent passer la radio en émission par le PTT, jusqu\'à ${minutes} minutes à la fois.';
	@override String get allowTransmitOff => 'Les applications ne peuvent pas passer la radio en émission. Utilisez le VOX ou leur propre configuration PTT.';
	@override String get allowTransmitUnsupported => 'La radio du VFO principal ne peut pas être passée en émission depuis Ham2K Power Logger, les applications ne peuvent donc pas émettre par son intermédiaire.';
	@override String get off => 'Désactivé.';
	@override String starting({required Object protocol}) => '${protocol}, démarrage…';
	@override String listening({required Object protocol, required Object port, required Object clients}) => '${protocol} sur le port ${port}. Clients connectés : ${clients}.';
	@override String listeningNoRadio({required Object protocol, required Object port}) => '${protocol} sur le port ${port}, mais aucune radio du VFO principal n\'est connectée.';
	@override String failed({required Object protocol, required Object port, required Object error}) => '${protocol} ne peut pas écouter sur le port ${port} : ${error}';
	@override String portInUse({required Object protocol, required Object port}) => '${protocol} ne peut pas écouter sur le port ${port} : un autre programme l\'utilise, souvent ${protocol} lui-même. Fermez ce programme ou choisissez un autre port.';
	@override String portDenied({required Object protocol, required Object port}) => '${protocol} ne peut pas écouter sur le port ${port} : cet ordinateur ne l\'autorise pas. Choisissez un port supérieur à 1024.';
	@override String stopped({required Object protocol, required Object port}) => '${protocol} a cessé d\'écouter sur le port ${port}. Nouvelle tentative…';
}

// Path: settings.cluster
class _Translations$settings$cluster$fr extends Translations$settings$cluster$en {
	_Translations$settings$cluster$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cluster DX';
	@override String get description => 'Le serveur où les extensions publient et lisent les spots, connectées sous l\'indicatif de l\'opérateur.';
	@override String get connect => 'Se connecter au cluster';
	@override String get connectOn => 'Les extensions se connectent au cluster quand elles en ont besoin';
	@override String get connectOff => 'Rien ne se connecte au cluster';
	@override String get nodeFilters => 'Définir des filtres sur le cluster';
	@override String get nodeFiltersOn => 'Les extensions restreignent ce que le cluster vous envoie, y compris pour vos autres programmes de cluster';
	@override String get nodeFiltersOff => 'Le cluster envoie tout ce que ses filtres pour votre indicatif laissent passer';
	@override String get console => 'Afficher la console';
	@override String get consoleDescription => 'Ce que le cluster envoie, et un endroit pour taper des commandes';
	@override String get consoleTitle => 'Console du cluster';
	@override String get consoleConnect => 'Connecter';
	@override String get consoleDisconnect => 'Déconnecter';
	@override String get consoleCommand => 'Commande';
	@override String get consoleEmpty => 'Rien pour l\'instant. Connectez-vous, ou attendez qu\'une extension utilise le cluster.';
	@override String consoleRetry({required Object command}) => 'Nouvel envoi : ${command}';
	@override String consoleGaveUp({required Object command, required Object reason}) => 'Non envoyé : ${command} (${reason})';
	@override String get server => 'Serveur du cluster';
	@override String get selectServer => 'Sélectionner un serveur';
	@override String get serverOther => 'Autre';
	@override String serverOtherIncomplete({required Object node}) => 'Aucun hôte entré pour l\'instant, les spots sont donc envoyés à ${node}';
	@override String get customHost => 'Serveur';
	@override String get customPort => 'Port';
	@override String get password => 'Mot de passe';
	@override String get passwordDescription => 'Seulement si nécessaire';
	@override String passwordStored({required Object node}) => 'Mot de passe enregistré pour ${node}';
	@override String get scrollback => 'Lignes conservées';
	@override String scrollbackOpt({required Object count}) => '${count} lignes';
	@override String get connection => 'Connexion';
	@override String get statusIdle => 'Non connecté. Se connecte quand une extension en a besoin. Appuyez pour tester.';
	@override String statusConnecting({required Object node}) => 'Connexion à ${node}…';
	@override String statusConnected({required Object node, required Object call}) => 'Connecté à ${node} en tant que ${call}.';
	@override String statusFailed({required Object node, required Object reason}) => 'Impossible de se connecter à ${node} : ${reason}';
	@override String get statusUnsupported => 'Non disponible dans la version web.';
	@override String get statusOff => 'Désactivé. Activez l\'option Se connecter au cluster pour l\'utiliser.';
	@override late final _Translations$settings$cluster$errors$fr errors = _Translations$settings$cluster$errors$fr._(_root);
}

// Path: settings.spotting
class _Translations$settings$spotting$fr extends Translations$settings$spotting$en {
	_Translations$settings$spotting$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Spotting';
	@override String get respotInterval => 'Re-spot automatique toutes les';
	@override String minutes({required Object minutes}) => '${minutes} min';
	@override String get autoRespotByDefault => 'Re-spot automatique par défaut';
	@override String get autoRespotByDefaultOn => 'Activation du re-spot automatique après chaque spot publié';
	@override String get autoRespotByDefaultOff => 'Le re-spot automatique doit être activé manuellement';
	@override String get pulseBeforeRespot => 'Pulsation avant chaque re-spot automatique';
	@override String pulseBeforeRespotOn({required Object seconds}) => 'La pastille Spotting pulse en bleu pendant les ${seconds} secondes précédant chaque re-spot';
	@override String get pulseBeforeRespotOff => 'Pas de pulsation avant un re-spot automatique';
	@override String get localSpots => 'Activer les spots locaux';
	@override String get localSpotsDescription => 'Enregistre les indicatifs que vous entendez dans la liste des spots';
	@override String get destinations => 'Destinations';
	@override String get destinationAll => 'Tous les spots';
	@override String get destinationQrvQrt => 'Uniquement QRV et QRT';
	@override String get destinationExceptAuto => 'Tous sauf les re-spots automatiques';
	@override String get destinationNone => 'Ne pas envoyer de spots';
}

// Path: settings.radio
class _Translations$settings$radio$fr extends Translations$settings$radio$en {
	_Translations$settings$radio$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pilotage CAT';
	@override String get loggingAndCat => 'Saisie et CAT';
	@override String get tuningSection => 'Réglage de la fréquence';
	@override String get keyerSection => 'Keyer';
	@override String get servicesSection => 'Services';
	@override String get stationConfigurationSection => 'Configuration de la station';
	@override String get moreSettings => 'Plus de paramètres de configuration de la station';
	@override late final _Translations$settings$radio$units$fr units = _Translations$settings$radio$units$fr._(_root);
	@override late final _Translations$settings$radio$pttKey$fr pttKey = _Translations$settings$radio$pttKey$fr._(_root);
	@override late final _Translations$settings$radio$smartVfoSnap$fr smartVfoSnap = _Translations$settings$radio$smartVfoSnap$fr._(_root);
	@override late final _Translations$settings$radio$snapDebounce$fr snapDebounce = _Translations$settings$radio$snapDebounce$fr._(_root);
	@override late final _Translations$settings$radio$snapLongMove$fr snapLongMove = _Translations$settings$radio$snapLongMove$fr._(_root);
	@override late final _Translations$settings$radio$snapMinMove$fr snapMinMove = _Translations$settings$radio$snapMinMove$fr._(_root);
	@override late final _Translations$settings$radio$snapMinSpeed$fr snapMinSpeed = _Translations$settings$radio$snapMinSpeed$fr._(_root);
	@override late final _Translations$settings$radio$enterSends$fr enterSends = _Translations$settings$radio$enterSends$fr._(_root);
	@override late final _Translations$settings$radio$keyerSpeed$fr keyerSpeed = _Translations$settings$radio$keyerSpeed$fr._(_root);
	@override late final _Translations$settings$radio$cwMessages$fr cwMessages = _Translations$settings$radio$cwMessages$fr._(_root);
	@override late final _Translations$settings$radio$keyerControl$fr keyerControl = _Translations$settings$radio$keyerControl$fr._(_root);
	@override late final _Translations$settings$radio$voiceMessages$fr voiceMessages = _Translations$settings$radio$voiceMessages$fr._(_root);
	@override late final _Translations$settings$radio$voiceWords$fr voiceWords = _Translations$settings$radio$voiceWords$fr._(_root);
	@override late final _Translations$settings$radio$avoidZeroBeat$fr avoidZeroBeat = _Translations$settings$radio$avoidZeroBeat$fr._(_root);
	@override late final _Translations$settings$radio$zeroBeatRange$fr zeroBeatRange = _Translations$settings$radio$zeroBeatRange$fr._(_root);
}

// Path: settings.help
class _Translations$settings$help$fr extends Translations$settings$help$en {
	_Translations$settings$help$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Aide et ressources';
	@override String get description => 'Communauté et assistance';
	@override String get forums => 'Forums Ham2K';
	@override String get forumsDescription => 'Trouvez de l\'aide, donnez un avis, discutez d\'idées…';
	@override String get chat => 'Chat Ham2K';
	@override String get chatDescription => 'Le serveur Discord pour notre communauté en ligne';
	@override String get youtube => 'Ham2K YouTube';
	@override String get youtubeDescription => 'Vidéos et diffusions en direct';
	@override String get instagram => 'Ham2K Instagram';
	@override String get instagramDescription => 'Parce qu\'on ne peut pas avoir trop de photos…';
	@override String get bluesky => 'Ham2K BlueSky';
	@override String get blueskyDescription => 'Suivez-nous pour des nouvelles et des mises à jour';
	@override String get contact => 'Contactez-nous';
	@override String get contactDescription => 'help@ham2k.com — mais essayez d\'abord les forums ou le chat !';
}

// Path: settings.exports
class _Translations$settings$exports$fr extends Translations$settings$exports$en {
	_Translations$settings$exports$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Exports et imports';
	@override String get fileOptions => 'Options d\'export de fichiers';
	@override String get services => 'Services';
	@override String serviceAccount({required Object account, required Object identity}) => '${account} : ${identity}';
}

// Path: settings.assistants
class _Translations$settings$assistants$fr extends Translations$settings$assistants$en {
	_Translations$settings$assistants$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Assistants';
	@override String get on => 'Observation tant qu\'une opération est ouverte';
	@override String get off => 'Désactivé';
	@override String get connectedApps => 'Applications connectées';
	@override String get connectedAppsHint => 'Les applications d\'agent sur cet ordinateur, comme Claude ou Gemini, peuvent se connecter à Ham2K Power Logger via la commande halo-mcp, avec votre accord.';
	@override String get setupCommand => 'La commande halo-mcp';
	@override String get setupClaudeCode => 'Ajouter à Claude Code';
	@override String get setupOtherApps => 'Ajouter à une autre application d\'agent';
	@override String get setupOtherAppsDescription => 'Copie l\'entrée mcpServers que lisent Claude Desktop, Cursor, Gemini CLI et d\'autres';
	@override String get setupCopied => 'Copié dans le presse-papiers';
	@override String get setupNoCommand => 'Ce build de Ham2K Power Logger n\'inclut pas la commande halo-mcp.';
	@override String get setupMoveApp => 'Ham2K Power Logger s\'exécute depuis un emplacement temporaire. Déplacez-le dans votre dossier Applications et ouvrez-le de là pour configurer une application d\'agent.';
	@override String connectedAppsPortInUse({required Object port}) => 'Un autre programme occupe le port ${port}, ou le système le réserve, les applications d\'agent ne peuvent donc pas se connecter.';
	@override String connectedAppsCannotListen({required Object port}) => 'Ham2K Power Logger n\'a pas pu écouter sur le port ${port}, les applications d\'agent ne peuvent donc pas se connecter. Il continue d\'essayer.';
	@override String get appWatch => 'Observer seulement';
	@override String get appChange => 'Observer et modifier';
	@override String get appRemove => 'Supprimer';
	@override String appConnected({required Object access}) => '${access} · connectée en ce moment';
	@override String appLauncher({required Object name, required Object launcher}) => '${name}, lancée par ${launcher}';
}

// Path: settings.agentLink
class _Translations$settings$agentLink$fr extends Translations$settings$agentLink$en {
	_Translations$settings$agentLink$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String title({required Object name}) => 'Autoriser ${name} ?';
	@override String body({required Object name}) => '${name} demande à utiliser Ham2K Power Logger.';
	@override String bodyLauncher({required Object name, required Object launcher}) => '${name}, lancée par ${launcher}, demande à utiliser Ham2K Power Logger.';
	@override String get watch => 'Observer';
	@override String get watchDetail => 'Lire vos opérations et leurs QSOs, les spots, la radio et votre matériel, observer ce que vous faites pendant la saisie, et afficher des messages.';
	@override String get change => 'Modifier';
	@override String get changeDetail => 'Remplir le QSO, marquer des spots, piloter la radio et le matériel, et modifier les paramètres et les dispositions.';
	@override String stoppedWaiting({required Object name}) => '${name} a cessé d\'attendre. Si vous l\'autorisez, l\'accès lui sera ouvert à sa prochaine connexion.';
	@override String get warning => 'N\'autorisez qu\'une application que vous avez lancée vous-même. Le nom est celui que l\'application se donne, et vous pouvez modifier ou supprimer ce qu\'elle a le droit de faire dans les Paramètres, sous Applications connectées.';
	@override String get deny => 'Ne pas autoriser';
	@override String get allow => 'Autoriser';
}

// Path: settings.extensionSections
class _Translations$settings$extensionSections$fr extends Translations$settings$extensionSections$en {
	_Translations$settings$extensionSections$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get activities => 'Activités';
	@override String get hunting => 'Chasse';
	@override String get contests => 'Concours';
	@override String get lookups => 'Recherches';
	@override String get dashboard => 'Tableau de bord';
}

// Path: settings.map
class _Translations$settings$map$fr extends Translations$settings$map$en {
	_Translations$settings$map$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cartes';
	@override late final _Translations$settings$map$style$fr style = _Translations$settings$map$style$fr._(_root);
	@override late final _Translations$settings$map$showCallsigns$fr showCallsigns = _Translations$settings$map$showCallsigns$fr._(_root);
	@override late final _Translations$settings$map$showGrayline$fr showGrayline = _Translations$settings$map$showGrayline$fr._(_root);
	@override late final _Translations$settings$map$movement$fr movement = _Translations$settings$map$movement$fr._(_root);
	@override late final _Translations$settings$map$framing$fr framing = _Translations$settings$map$framing$fr._(_root);
	@override late final _Translations$settings$map$styleOpts$fr styleOpts = _Translations$settings$map$styleOpts$fr._(_root);
}

// Path: settings.integrations
class _Translations$settings$integrations$fr extends Translations$settings$integrations$en {
	_Translations$settings$integrations$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Intégrations';
}

// Path: settings.linkSenders
class _Translations$settings$linkSenders$fr extends Translations$settings$linkSenders$en {
	_Translations$settings$linkSenders$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Liens provenant d\'autres applications';
	@override String get unknownSender => 'Toutes les autres applications';
	@override String get allowed => 'Autorisé';
	@override String get denied => 'Refusé';
	@override String get remove => 'Supprimer';
}

// Path: settings.privacy
class _Translations$settings$privacy$fr extends Translations$settings$privacy$en {
	_Translations$settings$privacy$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Confidentialité';
	@override late final _Translations$settings$privacy$shareAppData$fr shareAppData = _Translations$settings$privacy$shareAppData$fr._(_root);
	@override late final _Translations$settings$privacy$shareOpData$fr shareOpData = _Translations$settings$privacy$shareOpData$fr._(_root);
	@override String get privacyPolicy => 'Politique de confidentialité';
	@override String get termsOfService => 'Conditions d\'utilisation';
}

// Path: settings.sync
class _Translations$settings$sync$fr extends Translations$settings$sync$en {
	_Translations$settings$sync$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Synchronisation cloud';
	@override String get moreSettings => 'Plus de paramètres de synchronisation';
	@override String get enable => 'Activer la synchronisation';
	@override String get deviceKey => 'Clé de l\'appareil';
}

// Path: settings.peers
class _Translations$settings$peers$fr extends Translations$settings$peers$en {
	_Translations$settings$peers$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Autres appareils';
	@override String get enable => 'Se connecter à d\'autres appareils';
	@override String get enableDescription => 'Autorise le partage des opérations, de la saisie, du CAT et du GPS avec d\'autres appareils sur le réseau local';
	@override String get bleEnable => 'Se connecter en Bluetooth';
	@override String get bleDescription => 'Utilise le Bluetooth LE pour se connecter même sans réseau local';
	@override String get thisDevice => 'Cet appareil';
	@override String get deviceName => 'Nom';
	@override String get deviceNameHint => 'Comment les autres appareils voient cet appareil';
	@override String get pairedDevices => 'Appareils liés';
	@override String get noPairedDevices => 'Pas encore d\'appareil lié. Activez cette option sur un autre appareil de ce réseau pour les lier.';
	@override String deviceListProblem({required Object error}) => 'Impossible de lire vos appareils liés : ${error}';
	@override String get nearby => 'À proximité';
	@override String get connected => 'Connecté';
	@override String get viaBluetooth => 'via Bluetooth';
	@override String get connecting => 'Connexion…';
	@override String get syncing => 'Synchronisation…';
	@override String get waitingForThem => 'En attente de l\'autre appareil';
	@override String get notConnected => 'Non connecté';
	@override String get wantsToPair => 'veut partager cette opération';
	@override String get allow => 'Autoriser';
	@override String get link => 'Lier';
	@override String get reject => 'Refuser';
	@override String get forget => 'Oublier';
	@override String forgetTitle({required Object name}) => 'Oublier ${name} ?';
	@override String get forgetBody => 'Il cessera de se synchroniser avec cet appareil. Vous pourrez l\'autoriser à nouveau plus tard, et les contacts déjà enregistrés sont conservés.';
	@override String pairTitle({required Object name}) => 'Liaison avec ${name}';
	@override String get pairBody => 'Cet appareil est sur votre réseau local et veut se connecter.';
	@override String get pairBodyBle => 'Cet appareil est à proximité et veut se connecter en Bluetooth LE.';
	@override String get pairIdLabel => 'ID de l\'appareil';
	@override String get pairWarning => 'Ne liez que des appareils que vous reconnaissez. N\'importe quel appareil de ce réseau peut envoyer une demande.';
	@override String get pairWarningBle => 'Ne liez que des appareils que vous reconnaissez. N\'importe quel appareil à proximité peut envoyer une demande.';
	@override String problem({required Object error}) => 'Impossible d\'accéder au réseau local : ${error}';
	@override String bleProblem({required Object error}) => 'Bluetooth : ${error}';
	@override String statusConnected({required Object device}) => 'Connecté à ${device}';
	@override String statusLost({required Object device}) => 'Connexion perdue avec ${device}';
	@override String statusLeft({required Object device}) => '${device} est parti';
	@override String contactsSkipped({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '1 contact de ${device} n\'a pas pu être enregistré ici. Il a été ignoré pour que le reste du journal puisse se synchroniser.',
		other: '${formatted} contacts de ${device} n\'ont pas pu être enregistrés ici. Ils ont été ignorés pour que le reste du journal puisse se synchroniser.',
	);
	@override String statusPerma({required Object connected, required Object linked}) => 'Autres appareils : ${connected} sur ${linked} connectés';
	@override String get screenEnable => 'Partager les écrans et les fenêtres';
	@override String get screenDescription => 'Autorise d\'autres appareils à afficher des écrans ou des fenêtres de cet ordinateur';
	@override String get screenSources => 'Écrans et fenêtres';
	@override String get screenRefresh => 'Rafraîchir la liste';
	@override String get screenUnsupportedPlatform => 'Cet appareil ne peut pas partager son écran. macOS le peut ; tout appareil peut afficher un écran partagé par un autre.';
	@override String get screenUnsupportedVersion => 'Le partage d\'écran nécessite macOS 12.3 ou une version ultérieure. Cet appareil peut tout de même afficher un écran partagé par un autre.';
	@override String get screenNeedsPermission => 'macOS a besoin de votre autorisation pour enregistrer l\'écran avant que cette application puisse en partager un.';
	@override String get screenGrantPermission => 'Demander l\'autorisation';
	@override String get screenRelaunchAfterGranting => 'Autorisez-la dans Réglages Système, sous Confidentialité et sécurité → Enregistrement de l\'écran, puis quittez et rouvrez cette application — macOS ne signale le changement à une application qu\'à son prochain lancement.';
	@override String screenProblem({required Object error}) => 'Partage d\'écran : ${error}';
	@override String get screenChooseTitle => 'Choisir les éléments à partager';
	@override String get screenChooseButton => 'Choisir les éléments à partager…';
	@override String get screenTabScreens => 'Écrans';
	@override String get screenTabApps => 'Applications';
	@override String get screenTabWindows => 'Fenêtres';
	@override String get screenTabEmpty => 'Rien de ce type n\'a été trouvé.';
	@override String get screenSharedSummaryNone => 'Rien de choisi pour l\'instant.';
	@override String get screenThisDevice => 'Cet appareil';
	@override String screenSharedTo({required Object devices}) => 'Affiché sur ${devices}';
	@override String get screenSharedToNobody => 'Non affiché';
	@override String screenStopSharing({required Object name}) => 'Arrêter de partager ${name}';
}

// Path: settings.supporter
class _Translations$settings$supporter$fr extends Translations$settings$supporter$en {
	_Translations$settings$supporter$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String isSupporter({required Object call}) => '${call} est un supporter de Ham2K';
	@override String couldBeSupporter({required Object call}) => '${call} pourrait être un supporter de Ham2K';
	@override String get contribute => 'Contribuer';
	@override String badge({required Object year}) => 'Badge supporter ${year}';
}

// Path: settings.syncPanel
class _Translations$settings$syncPanel$fr extends Translations$settings$syncPanel$en {
	_Translations$settings$syncPanel$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get subscription => 'Abonnement';
	@override String get subscribe => 'S\'abonner';
	@override String get subscribeDescription => 'Le plan gratuit synchronise vos 7 derniers jours entre deux appareils à vitesse limitée. Un abonnement synchronise toutes vos opérations entre tous vos appareils à pleine vitesse.';
	@override String get subscribed => 'Abonné';
	@override String get subscribedDescription => 'Merci pour votre abonnement ! Tout est synchronisé à pleine vitesse entre tous vos appareils. Appuyez pour gérer.';
	@override String get purchasePending => 'Terminez l\'achat dans votre navigateur. Il apparaîtra ici une fois finalisé.';
	@override String subscriptionRefused({required Object error}) => 'Le serveur de synchronisation n\'a pas accepté l\'abonnement : ${error}';
	@override String get purchaseUnavailable => 'Les achats sont rattachés à votre compte de synchronisation, et il n\'a pas pu être joint. Réessayez une fois en ligne.';
	@override String get manageUnavailable => 'La page de gestion de votre abonnement ne peut pas être ouverte pour le moment. Un abonnement acheté sur un téléphone se gère dans la boutique d\'applications de ce téléphone.';
	@override String get configuration => 'Configuration de la synchronisation';
	@override String get enableTitle => 'Synchroniser avec Ham2K Log Filer';
	@override String get enabledDescription => 'Sauvegarde et synchronisation de votre journal entre vos appareils';
	@override String get disabledDescription => 'Désactivé — les données restent uniquement sur cet appareil';
	@override String get syncing => 'Synchronisation';
	@override String get account => 'Compte';
	@override String get refresh => 'Rafraîchir';
	@override String get switchAccounts => 'Changer de compte';
	@override String get switchAccountsDescription => 'Lier cet appareil à un autre compte avec un code QR ou un e-mail';
	@override String get connectionRequests => 'Demandes de connexion';
	@override String connectionRequestsDescription({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Un appareil attend de rejoindre ce compte',
		other: '${n} appareils attendent de rejoindre ce compte',
	);
	@override String get accountEmailTitle => 'E-mail du compte';
	@override String accountEmailSent({required Object email}) => 'Confirmation envoyée à ${email}. Ouvrez le lien reçu pour terminer la modification.';
	@override String get resendConfirmation => 'Renvoyer l\'e-mail de confirmation';
	@override String resendConfirmationDescription({required Object email}) => 'En attente de ${email}';
	@override String accountEmailResent({required Object email}) => 'Renvoyé à ${email}.';
	@override String get deviceLinked => 'L\'autre appareil est maintenant lié à ce compte.';
	@override String get checking => 'Vérification…';
	@override String get notLinked => 'Pas encore lié';
	@override String linkedAccount({required Object account, required Object id}) => '${account} (#${id})';
	@override String get replaceDialogTitle => 'Remplacer les données locales ?';
	@override String countOperations({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${n} opération',
		other: '${n} opérations',
	);
	@override String countQsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${n} QSO',
		other: '${n} QSOs',
	);
	@override String get counts => 'Données synchronisées';
	@override String countsLocal({required Object qsos, required Object operations}) => 'Cet appareil : ${qsos} · ${operations}';
	@override String countsPending({required Object items}) => 'En attente de téléversement : ${items}';
	@override String countsServer({required Object qsos, required Object operations}) => 'Serveur : ${qsos} · ${operations}';
	@override String get countsLocalChecking => 'Cet appareil : vérification…';
	@override String get countsServerChecking => 'Serveur : vérification…';
	@override String get countsServerUnavailable => 'Serveur : indisponible';
	@override String replaceDialogBody({required Object operations, required Object qsos}) => 'Cela sauvegarde puis efface ${operations} et ${qsos} de cet appareil, puis télécharge les données du compte à la place. La sauvegarde reste dans la base de données de cet appareil.';
	@override String get replace => 'Remplacer';
	@override String get pendingBannerTitle => 'Nouveau compte Ham2K Log Filer détecté';
	@override String get pendingBannerBody => 'Conservez les opérations et les QSOs existants de cet appareil et fusionnez-les dans le compte, ou remplacez-les par les données du compte (une sauvegarde reste sur cet appareil dans les deux cas).';
	@override String get combine => 'Fusionner';
	@override String get authIssueTitle => 'La synchronisation ne peut pas se connecter';
	@override String get authIssueText => 'Ham2K Log Filer continue de refuser cet appareil. Vérifiez votre indicatif dans les paramètres de synchronisation.';
	@override String stuckTitle({required Object time}) => 'Journal non sauvegardé depuis ${time}';
	@override String get stuckText => 'La synchronisation échoue sans cesse. Ce que vous enregistrez reste sur cet appareil jusqu\'à ce qu\'elle aboutisse.';
	@override String get openSettings => 'Ouvrir les paramètres de synchronisation';
}

// Path: settings.accounts
class _Translations$settings$accounts$fr extends Translations$settings$accounts$en {
	_Translations$settings$accounts$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Comptes, services et sources de données';
	@override String get none => 'Aucune extension active avec un compte';
	@override String get notConfigured => 'Non configuré';
	@override String get connected => 'Connecté';
	@override String get cancelLogin => 'Annuler la connexion';
	@override String get openInBrowser => 'Ouvrir dans le navigateur';
	@override String loggedInAs({required Object identity}) => 'Connecté en tant que ${identity}';
	@override String get pressSaveToKeep => 'Appuyez sur Enregistrer pour garder ce compte connecté.';
	@override String connectedTo({required Object label}) => 'Connecté à ${label}';
	@override String get connect => 'Connecter';
	@override String signsInAt({required Object host, required Object extension}) => 'Se connecte sur ${host}, pour ${extension}';
	@override String oauthClientRegisteredTo({required Object owner, required Object extension}) => 'Cette connexion est enregistrée au nom de ${owner}, ${extension} ne peut donc pas l\'utiliser';
	@override String oauthAnsweredByAnother({required Object extension}) => 'Un autre service a répondu à la connexion de ${extension}, elle a donc été interrompue';
	@override String get disconnect => 'Déconnecter';
	@override String get connectedAs => 'Connecté en tant que';
	@override String get test => 'Tester';
	@override String get chooseFile => 'Choisir un fichier…';
	@override String get removeFile => 'Supprimer';
	@override String get noFileChosen => 'Aucun fichier choisi';
	@override String get fileChosen => 'Fichier choisi';
	@override String fileTooLarge({required Object name, required Object size}) => '${name} est trop volumineux : ce compte accepte un fichier de ${size} Ko au maximum';
	@override String fileTooLargeBytes({required Object name, required Object size}) => '${name} est trop volumineux : ce compte accepte un fichier de ${size} octets au maximum';
	@override String fileUnreadable({required Object error}) => 'Impossible de lire ce fichier : ${error}';
	@override String fileEmpty({required Object name}) => '${name} est vide';
	@override String get certificatePassword => 'Mot de passe de ce fichier de certificat';
	@override String certificateWrongPassword({required Object name}) => 'Le mot de passe n\'ouvre pas ${name}';
	@override String certificateNoKey({required Object name}) => '${name} ne contient pas de clé privée et ne peut donc pas signer. Enregistrez à nouveau le certificat, avec sa clé';
	@override String certificateNotPkcs12({required Object name}) => '${name} n\'est pas un fichier de certificat (.p12)';
	@override String certificateUnsupported({required Object name}) => '${name} contient un certificat avec lequel cette application ne peut pas signer';
	@override String certificateNotOnDevice({required Object name}) => 'Cet appareil ne contient pas de clé pour ${name}. Choisissez à nouveau le fichier pour signer depuis cet appareil';
	@override String saveFailed({required Object error}) => 'Échec de l\'enregistrement : ${error}';
	@override String loginFailed({required Object error}) => 'Échec de la connexion : ${error}';
	@override String get lookupFailed => 'Les comptes sont indisponibles pour le moment — réessayez dans un instant';
	@override String get browserLoginTitle => 'Terminez la connexion dans votre navigateur web';
	@override String get relayLoginWaiting => 'En attente de la fin de votre connexion — la suite se fera automatiquement dès que ce sera fait.';
	@override String get loginNoResponse => 'Le service de connexion n\'a pas encore répondu à cet appareil. Si vous avez déjà terminé dans votre navigateur, annulez et essayez de vous connecter à nouveau.';
	@override String get relayLoginNotOpened => 'Ham2K Power Logger n\'a pas pu ouvrir votre navigateur automatiquement. Utilisez le bouton ci-dessous pour ouvrir vous-même la page de connexion.';
	@override String get relayLoginUnavailable => 'Impossible de joindre le serveur de synchronisation nécessaire pour terminer cette connexion. Vérifiez votre connexion et réessayez.';
	@override String get loginIncompleteResponse => 'Cette tentative de connexion n\'a pas abouti correctement. Veuillez essayer de vous connecter à nouveau.';
	@override String tokenExchangeFailed({required Object status}) => 'le service de connexion a refusé d\'échanger le code (HTTP ${status})';
	@override String tokenExchangeFailedCode({required Object status, required Object code}) => 'le service de connexion a refusé d\'échanger le code (HTTP ${status} : ${code})';
	@override String get tokenReplyUnreadable => 'le service de connexion a répondu sans les jetons';
	@override String get noKeyringTitle => 'Les identifiants de compte ne peuvent pas être enregistrés';
	@override String get noKeyringText => 'Ham2K Power Logger ne peut pas joindre de service de trousseau de clés sur cet ordinateur, les identifiants de compte ne peuvent donc être ni stockés ni lus — la connexion d\'un compte échouera tant que ce ne sera pas réglé. Installez et démarrez **gnome-keyring**, **KWallet** ou **KeePassXC**, ou déverrouillez le trousseau que vous avez déjà, puis redémarrez. La saisie, les exports et les fichiers de données ne sont pas affectés ; la synchronisation du journal reste désactivée en attendant.';
	@override String get noKeyringInline => 'Les identifiants ne peuvent pas être enregistrés : le trousseau de clés de cet ordinateur est injoignable. Installez et démarrez gnome-keyring, KWallet ou KeePassXC, ou déverrouillez celui que vous avez.';
	@override String get noSecureStorageInline => 'Les identifiants ne peuvent pas être enregistrés : le stockage sécurisé de cet ordinateur est injoignable.';
}

// Path: settings.station
class _Translations$settings$station$fr extends Translations$settings$station$en {
	_Translations$settings$station$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Configuration de la station et pilotage CAT';
	@override String get none => 'Aucun matériel configuré';
	@override String get add => 'Ajouter';
	@override String get addTitle => 'Ajouter du matériel';
	@override String get searchHint => 'Rechercher du matériel';
	@override String get noMatches => 'Aucun matériel ne correspond';
	@override String get detectedEquipment => 'Matériel détecté';
	@override String discoveryUnavailable({required Object error}) => 'Impossible de détecter les radios : ${error}';
	@override String get edit => 'Modifier le matériel';
	@override String get name => 'Nom';
	@override String get nameDescription => 'Le nom que vous lui donnez — « Radio de gauche ». Optionnel.';
	@override String get transport => 'Connexion';
	@override String get transportOther => 'Autre…';
	@override String get speExpertNotes => '- **Fermez d\'abord le programme Term de SPE.** Le port de l\'amplificateur n\'accepte qu\'un programme à la fois, et ses ports USB et RS-232 ne peuvent pas être utilisés en même temps.\n- **Allumer maintient l\'amplificateur allumé.** Cette commande lève la ligne DTR du port et la maintient levée, comme le fait le programme de SPE, et cet amplificateur s\'en souvient, si bien que chaque connexion la lève à nouveau. Tant qu\'elle est levée, l\'interrupteur de l\'amplificateur ne peut pas l\'éteindre. Éteindre l\'abaisse et éteint l\'amplificateur. Quitter l\'application ou débrancher le câble peut aussi l\'éteindre.\n- **L\'amplificateur choisit lui-même sa bande** à partir du CAT ou des données de bande de la radio, comme il le fait sans l\'application. Bande inférieure et Bande supérieure ne font que la changer pas à pas, à la main.';
	@override String get serialTcpNotes => 'Une passerelle série réseau (ser2net, un serveur de ports série, socat) relie le port série du matériel à un socket TCP, et l\'application lui parle à travers la passerelle comme à travers un câble. Entrez l\'adresse et le port de la passerelle, pas ceux du matériel.\n\n- **Mode brut uniquement.** Une passerelle en mode telnet ou RFC 2217 ajoute ses propres octets au flux, et le matériel n\'y voit que des données incohérentes. Dans ser2net, donnez à la connexion un accepter `tcp` simple, sans `telnet`.\n- **C\'est la passerelle qui fixe la vitesse**, et elle doit correspondre à celle du matériel, comme avec un câble. Réglez Vitesse sur la même valeur dans les Paramètres avancés, afin que l\'application cale sa cadence sur cette ligne. Une ligne que le matériel a besoin de voir maintenue, comme RTS sur un Kenwood ou DTR sur un amplificateur SPE, doit elle aussi être maintenue par la passerelle : l\'application ne peut pas agir dessus.\n- **Un seul client à la fois.** La plupart des passerelles acceptent une seule connexion par port et coupent aussitôt toute autre. La connexion échoue alors avec le motif donné par la passerelle ou, si elle n\'en donne pas, indique qu\'autre chose occupe peut-être le port, comme un logiciel de journalisation, WSJT-X ou rigctld à la station.\n- **L\'application attend une demi-seconde après la connexion** avant d\'envoyer quoi que ce soit, le temps que la passerelle ouvre le port série : une passerelle rejette ce qui arrive avant.';
	@override String get serialTcpBaudRateDescription => 'La vitesse à laquelle la passerelle fait fonctionner le port série de la radio : la vitesse CAT de la radio. C\'est le réglage de la passerelle qui la fixe ; ceci indique à l\'application la vitesse de cette ligne.';
	@override String get moreBand => 'Plus';
	@override String get host => 'Adresse';
	@override String get hostDescription => 'Le nom d\'hôte ou l\'adresse IP de la radio sur votre réseau.';
	@override String get port => 'Port';
	@override String get hostRequired => 'Une adresse est requise';
	@override String get portInvalid => 'Le port doit être compris entre 1 et 65535';
	@override String get listenPort => 'Écouter sur le port';
	@override String get listenPortDescription => 'Le port vers lequel l\'application qui partage le GPS est réglée pour envoyer.';
	@override String listeningOn({required Object port}) => 'Écoute sur le port ${port}';
	@override String get connect => 'Connecter';
	@override String get disconnect => 'Déconnecter';
	@override String get stopConnecting => 'Arrêter la connexion';
	@override String get remove => 'Supprimer';
	@override String removeTitle({required Object name}) => 'Supprimer ${name} ?';
	@override String get removeMessage => 'Cela le supprime seulement de l\'application. Les réglages du matériel restent inchangés.';
	@override String unknownType({required Object typeKey}) => 'Type de matériel non reconnu « ${typeKey} »';
	@override String get report => 'Signaler';
	@override String get reportTitle => 'Signaler cette radio';
	@override String get reportIntro => 'Dites-nous de quelle radio il s\'agit vraiment et comment cela s\'est passé. Votre signalement devient une fiche lue par l\'équipe Ham2K, et ce que vous écrivez sur sa mise en route pourra aider le prochain opérateur qui aura le même poste.';
	@override String get reportManufacturer => 'Fabricant';
	@override String get reportManufacturerDescription => 'Qui la fabrique — Icom, Yaesu, Kenwood, Elecraft…';
	@override String get reportManufacturerRequired => 'Un fabricant est requis';
	@override String get reportModel => 'Modèle';
	@override String get reportModelDescription => 'Le modèle, tel que la radio elle-même le nomme — « IC-7300 », « FT-991A ».';
	@override String get reportModelRequired => 'Un modèle est requis';
	@override String get reportOutcome => 'Comment cela s\'est-il passé ?';
	@override String get reportOutcomeWorks => 'A bien fonctionné';
	@override String get reportOutcomeIssues => 'A fonctionné, avec des problèmes';
	@override String get reportOutcomeFails => 'N\'a pas fonctionné du tout';
	@override String get reportOutcomeRequired => 'Veuillez nous dire comment cela s\'est passé';
	@override String get reportComments => 'Commentaires';
	@override String get reportCommentsPlaceholder => 'Ce qui a fonctionné, ce qui n\'a pas fonctionné, ce qui vous a surpris.';
	@override String get reportHints => 'Conseils de dépannage';
	@override String get reportHintsPlaceholder => 'Vous souhaitez suggérer des conseils de dépannage aux autres utilisateurs ?';
	@override String get reportSend => 'Envoyer le signalement';
	@override String get reportSending => 'Envoi de votre signalement…';
	@override String reportSent({required Object ref}) => 'Merci — votre signalement a été enregistré sous ${ref}.';
	@override String get reportSentNoRef => 'Merci — votre signalement a été envoyé.';
	@override String reportFailed({required Object error}) => 'Le signalement n\'a pas été envoyé : ${error}';
	@override String get troubleshootingNotes => 'Notes de dépannage';
	@override String get mainVfo => 'VFO principal';
	@override String get serialPort => 'Port série';
	@override String get serialPortDescription => 'Le port sur lequel apparaît l\'interface CAT de la radio.';
	@override String get serialPortRequired => 'Choisissez un port série';
	@override String serialPortOrdinal({required Object n, required Object total}) => 'port ${n} sur ${total}';
	@override String get serialPortSuggested => 'suggéré';
	@override String get serialPortJustNow => 'Connecté récemment';
	@override String get serialPortNoDriver => 'sans pilote';
	@override String get serialDeviceRequest => 'Ajouter un appareil USB…';
	@override String get bleDevice => 'Appareil Bluetooth LE';
	@override String get bleDeviceDescription => 'La passerelle série par laquelle votre radio est connectée, comme un LiNK500MP en Mode 4 ou un adaptateur série BLE.';
	@override String get bleScan => 'Rechercher des appareils Bluetooth LE…';
	@override String get bleScanNoneFound => 'Aucun appareil Bluetooth LE trouvé. Vérifiez que la passerelle est allumée, à proximité et dans son mode Bluetooth LE (Mode 4 sur un LiNK500MP).';
	@override String bleScanFailed({required Object reason}) => 'La recherche Bluetooth LE n\'a pas pu être lancée : ${reason}';
	@override String get bleOff => 'Le Bluetooth est désactivé.';
	@override String get bleDenied => 'L\'autorisation Bluetooth n\'a pas été accordée. Autorisez-la dans les paramètres du système, puis réessayez.';
	@override String get bleUnsupported => 'Cet appareil n\'a pas de Bluetooth LE.';
	@override String get bleStarting => 'Le Bluetooth est encore en cours de démarrage. Réessayez dans un instant.';
	@override String get bleConnectFailed => 'Impossible de joindre l\'appareil Bluetooth LE. Vérifiez qu\'il est allumé, à proximité et qu\'il n\'est pas connecté à une autre application.';
	@override String bleNoSerialService({required Object services}) => 'Cet appareil Bluetooth LE n\'a aucun service série que l\'application reconnaît. Veuillez le signaler avec ses services : ${services}';
	@override String get baudRate => 'Vitesse (bauds)';
	@override String get baudRateDescription => 'Doit correspondre au menu CAT de la radio. Sinon, la radio renvoie des données incohérentes, sans aucune erreur.';
	@override String get serialRtsHigh => 'Maintenir RTS haut';
	@override String get serialRtsHighDescription => 'Uniquement pour une radio qui attend RTS avant de répondre, comme un Yaesu avec CAT RTS activé. Sur un Digirig, un SignaLink et la plupart des câbles faits maison, RTS sert de PTT, et le maintenir à l\'état haut fait passer en émission.';
	@override String get serialDtrHigh => 'Maintenir DTR haut';
	@override String get serialDtrHighDescription => 'Uniquement pour une interface CAT qui tire son alimentation de DTR, comme certains câbles RS-232 pour le FT-817. Sur de nombreux câbles, DTR manipule la CW ou commande le PTT, et le maintenir à l\'état haut fait passer en émission.';
	@override String get serialUsbDriver => 'Pilote de la puce USB';
	@override String get serialUsbDriverDescription => 'Automatique reconnaît la plupart des adaptateurs. Ne choisissez la puce que pour un adaptateur indiqué sans pilote dans la liste des ports — son emballage ou une liste d\'appareils USB la nomme.';
	@override String get serialUsbDriverAuto => 'Automatique';
	@override String get civAddress => 'Adresse CI-V de la radio';
	@override String get civAddressDescription => 'En hexadécimal, telle qu\'affichée dans le menu CI-V de la radio. L\'IC-705 est livré avec A4.';
	@override String get civAddressInvalid => 'Une adresse CI-V comporte deux chiffres hexadécimaux, de 01 à FF';
	@override String flexSliceLabel({required Object letter}) => 'Slice ${letter}';
	@override String flexSliceOnThisApp({required Object letter}) => 'Slice ${letter} dans cette application';
	@override String flexSliceOnApp({required Object letter, required Object app}) => 'Slice ${letter} dans ${app}';
	@override String flexSliceOnAppAt({required Object letter, required Object app, required Object station}) => 'Slice ${letter} dans ${app} sur ${station}';
	@override String flexSliceAt({required Object letter, required Object station}) => 'Slice ${letter} sur ${station}';
	@override String get flexNewSlice => 'Nouvelle slice';
	@override String get flexNewSliceRefused => 'La radio n\'a pas ouvert de nouvelle slice';
	@override String get flexCloseSliceRefused => 'La radio n\'a pas fermé la slice';
	@override String get flexStationRefused => 'La radio a refusé cette application comme station';
	@override String flexSliceOtherStation({required Object station}) => 'Pas passé en émission : tentative de joindre ${station}, qui contrôle la slice, toujours en cours';
	@override String audioProblemOutput({required Object name}) => 'Impossible d\'écouter ici : la sortie ${name} n\'est pas connectée';
	@override String get audioProblemOutputOpen => 'Impossible d\'écouter ici : la sortie audio n\'a pas pu être ouverte';
	@override String get audioProblemRoute => 'Impossible d\'écouter ici : cette application n\'a pas pu acheminer son audio';
	@override String audioProblemReceiveCard({required Object name}) => 'Impossible d\'écouter ici : la carte son ${name} n\'est pas connectée';
	@override String get audioProblemReceiveCardOpen => 'Impossible d\'écouter ici : sa carte son n\'a pas pu être ouverte';
	@override String get audioProblemDaxChannels => 'Impossible d\'écouter ici : tous les canaux DAX de la radio sont pris';
	@override String get audioProblemStream => 'Impossible d\'écouter ici : la radio a refusé son flux audio';
	@override String get audioProblemStreamUnanswered => 'Impossible d\'écouter ici : la radio n\'a pas répondu à la demande de son audio';
	@override String audioProblemMicrophone({required Object name}) => 'Impossible de parler ici : le micro ${name} n\'est pas connecté';
	@override String get audioProblemMicrophoneOpen => 'Impossible de parler ici : le micro n\'a pas pu être ouvert';
	@override String get audioProblemTalkStream => 'Impossible de parler ici : la radio a refusé le flux du micro';
	@override String audioProblemTalkCard({required Object name}) => 'Impossible de parler ici : la carte son ${name} n\'est pas connectée';
	@override String get audioProblemTalkCardOpen => 'Impossible de parler ici : sa carte son n\'a pas pu être ouverte';
	@override String get audioProblemTalkCardRefused => 'Impossible d\'émettre : la radio n\'a pas accepté l\'audio de l\'ordinateur';
	@override String get audioProblemTalkNotReady => 'Impossible de parler ici pour l\'instant : la radio n\'a pas encore pris le flux du micro';
	@override String get audioProblemIpv4 => 'L\'audio ne peut pas passer par cet ordinateur : joignez la radio par une adresse IPv4';
	@override String get audioProblemEngine => 'L\'audio ne peut pas passer par cet ordinateur : le moteur audio de cette application n\'a pas pu démarrer';
	@override String get flexStationNameComputer => 'Nom SmartSDR de cet ordinateur';
	@override String get flexStationNameDevice => 'Nom SmartSDR de cet appareil';
	@override String get flexStationNameDescription => 'Le nom sous lequel SmartSDR et les autres stations de la radio listent les slices de cette application. Laissé vide, c\'est le nom de ce système.';
	@override String get flexCloseSlice => 'Fermer la slice';
	@override String get flexSliceInvalid => 'Choisissez l\'une des slices de la radio, de A à H';
	@override String flexSliceMissing({required Object letter}) => 'La slice ${letter} n\'est pas utilisée sur cette radio — choisissez une autre slice, ou créez-la dans SmartSDR';
	@override String get listenToAudio => 'Écouter l\'audio';
	@override String get fullDuplex => 'Full Duplex';
	@override String get fullDuplexOn => 'Les autres slices de la radio continuent de recevoir pendant qu\'elle émet';
	@override String get fullDuplexOff => 'Les autres slices de la radio sont muettes pendant qu\'elle émet';
	@override String get fullDuplexRefused => 'La radio a refusé de changer le Full Duplex';
	@override String get audioMixing => 'Mixage audio';
	@override String get audioVolume => 'Volume';
	@override String get audioOutput => 'Sortie';
	@override String get audioOutputDefault => 'La sortie par défaut du système';
	@override String audioDevicesUnlisted({required Object name}) => '${name} (impossible de lister les périphériques audio)';
	@override String get audioOnThisComputer => 'Sur cet ordinateur';
	@override String get audioOnThisDevice => 'Sur cet appareil';
	@override String get audioOnTheRadio => 'Sur la radio';
	@override String audioThroughCard({required Object name}) => 'Via ${name}';
	@override String audioMixRadioInSet({required Object set, required Object name}) => '${set} : ${name}';
	@override String audioMixRadioChannel({required Object name, required Object channel}) => '${name} ${channel}';
	@override String get audioBalanceLeftShort => 'G';
	@override String get audioBalanceRightShort => 'D';
	@override String audioBalanceOf({required Object name}) => 'Balance de ${name}';
	@override String get audioBalanceCentered => 'Centrée';
	@override String audioBalanceLeft({required Object percent}) => '${percent}% à gauche';
	@override String audioBalanceRight({required Object percent}) => '${percent}% à droite';
	@override String audioMute({required Object name}) => 'Couper le son de ${name}';
	@override String audioUnmute({required Object name}) => 'Réactiver le son de ${name}';
	@override String get audioMixAllMuted => 'Son coupé';
	@override String audioMixMuted({required Object names}) => 'Son coupé : ${names}';
	@override String receiveAudioOutputMissing({required Object name}) => '${name} (non connecté)';
	@override String get receiveAudioDelay => 'Tampon max. de l\'audio en réception';
	@override String get receiveAudioDelayDescription => 'Le retard que l\'audio peut prendre sur la radio pour absorber les à-coups d\'un réseau chargé. Plus il est court, plus l\'écoute est immédiate, mais les coupures sont plus fréquentes, surtout en Wi-Fi.';
	@override String get receiveAudioDelay40 => 'Court, jusqu\'à 40 ms (réseau filaire)';
	@override String get receiveAudioDelay100 => 'Moyen, jusqu\'à 100 ms';
	@override String get receiveAudioDelay250 => 'Long, jusqu\'à 250 ms (Wi-Fi)';
	@override String get receiveAudioDelay500 => 'Le plus long, jusqu\'à 500 ms';
	@override String get microphone => 'Micro';
	@override String get microphoneDefault => 'L\'entrée par défaut du système';
	@override String get channelNotInUse => 'non utilisé';
	@override String get channelHeldByUnknown => 'utilisé par un autre programme';
	@override String get flexNoSlices => 'Cette radio n\'a signalé aucune slice — vérifiez que SmartSDR est en cours d\'exécution et que ce client est autorisé à s\'abonner';
	@override String get spectrumUnsupported => 'Cette radio n\'envoie pas de spectre par CAT';
	@override String get spectrumRequiresBaud => 'Nécessite le CAT à 115200 bps';
	@override String get spectrumNoRadio => 'Aucune radio connectée';
	@override String get spectrumWaiting => 'En attente du spectre de la radio…';
	@override String get spectrumUnavailable => 'L\'affichage du spectre n\'est pas disponible';
	@override String get spectrumScopeUnavailable => 'Ce SDR n\'est pas disponible';
	@override String spectrumScopeFollows({required Object radio}) => 'Ce SDR suit ${radio}';
	@override String get spectrumFlexNoSlice => 'Le Flex n\'a aucune slice libre pour afficher la bande de cette radio';
	@override String get spectrumFlexNotConnected => 'Le Flex n\'est pas connecté';
	@override String get spectrumFlexRefused => 'Le Flex a refusé d\'ouvrir une slice pour afficher la bande de cette radio';
	@override String get spectrumFlexSliceDisconnected => 'L\'une des slices du Flex est déconnectée';
	@override String get spectrumFlexOwnSlice => 'Cette radio est l\'une des slices du Flex, avec son propre scope';
	@override String get spectrumNoDaxChannel => 'Tous les canaux DAX IQ de cette radio sont utilisés';
	@override String get spectrumNoPanadapter => 'Cette slice n\'a pas de panadapter sur la radio';
	@override String spectrumStreamRefused({required Object code}) => 'La radio a refusé un flux DAX IQ (erreur ${code})';
	@override String get spectrumNoUdp => 'Les données de spectre de la radio ne peuvent pas parvenir à cet appareil';
	@override String get spectrumTciNoIq => 'Aucun signal IQ n\'arrive du serveur TCI. Thetis l\'envoie à partir de la version 2.10.3.13.';
	@override String get spectrumK4Unavailable => 'Impossible de recevoir le spectre LAN du K4. Nouvelle tentative…';
	@override String get spectrumK4RemoteUnavailable => 'Impossible de recevoir le spectre distant du K4';
	@override String get spectrumScopeRefused => 'La radio a refusé les commandes de son scope';
	@override String get spectrumOutOfRange => 'Le scope de la radio est réglé hors de la plage qu\'il peut afficher';
	@override String get spectrumBandUnsupported => 'Le scope de la radio ne peut pas être affiché sur cette bande';
	@override String spectrumCropped({required Object why}) => 'Extrait d\'un balayage plus large. ${why}';
	@override String spectrumCroppedCap({required Object max}) => '${max} balayages plus étroits de cette radio sont déjà en cours';
	@override String get spectrumNoSweepToSpare => 'La radio n\'a pas d\'autre balayage disponible';
	@override String get spectrumSweepFailed => 'Ce balayage plus étroit a cessé de fonctionner';
	@override String get civScopeAdjust => 'Ajuster automatiquement le scope';
	@override String get civScopeAdjustApp => 'Laisser cette application ajuster le scope';
	@override String get civScopeAdjustRadio => 'Utiliser tels quels les réglages de scope de la radio';
	@override String get spectrumSdrNoRadio => 'En attente de la fréquence de la radio liée…';
	@override String get spectrumSdrNotConnected => 'Le SDR n\'est pas connecté';
	@override String get spectrumSdrNoIf => 'Réglez la fréquence FI de la radio dans les paramètres de ce SDR';
	@override String get spectrumSdrUnreachable => 'Le SDR ne peut pas se régler sur la fréquence de la radio, ou un autre programme l\'a réglé ailleurs';
	@override String get spectrumSdrServerClosed => 'La connexion au serveur SDR s\'est terminée. Il est peut-être occupé, sans récepteur connecté, ou hors d\'atteinte';
	@override String get sdrTuning => 'Entrée antenne';
	@override String get sdrTuningDescription => 'D\'où vient le signal du récepteur. Sur sa propre antenne, il se règle lui-même pour suivre la radio ; sur la sortie FI de la radio, il reste sur la FI.';
	@override String get sdrTuningIndependent => 'Sa propre antenne';
	@override String get sdrTuningIfTap => 'La sortie FI de la radio';
	@override String get sdrIfHz => 'Fréquence FI (Hz)';
	@override String get sdrIfHzDescription => 'Pour une sortie FI uniquement : la fréquence, sur sa FI, qui correspond à celle affichée par la radio, par exemple 68330000 sur un FT-817.';
	@override String get sdrIfInverted => 'FI inversée';
	@override String get sdrGainDb => 'Gain (dB)';
	@override String get sdrGainDbDescription => 'Laissez vide pour le gain automatique du récepteur.';
	@override String get sdrOffsetHz => 'Décalage de fréquence (Hz)';
	@override String get sdrOffsetHzDescription => 'Ajouté à chaque fréquence envoyée au récepteur, pour un convertisseur élévateur : 125000000 pour un Ham It Up.';
	@override String get sdrPpm => 'Correction de fréquence (ppm)';
	@override String get rtlDirectSampling => 'Échantillonnage direct';
	@override String get rtlDirectSamplingDescription => 'Pour la HF sur un RTL-SDR V3 sans convertisseur élévateur. Un RTL-SDR V4 reçoit la HF sans cela.';
	@override String get rtlDirectSamplingOff => 'Désactivé';
	@override String get rtlDirectSamplingI => 'Branche I';
	@override String get rtlDirectSamplingQ => 'Branche Q';
	@override String get rtlTcpNotAServer => 'Ce n\'est pas un serveur rtl_tcp';
	@override String get rtlTcpNotes => 'L\'application se connecte à un **serveur rtl_tcp que vous exécutez vous-même** sur l\'ordinateur auquel la clé est branchée.\n\n- **Démarrez-le** avec `rtl_tcp -a 0.0.0.0` pour que les autres machines puissent le joindre ; sur la même machine, `rtl_tcp` seul suffit.\n- **Le port** est 1234 sauf si vous l\'avez démarré avec `-p`.\n- **Un programme à la fois :** rtl_tcp ne sert qu\'un seul client. L\'application ne se connecte que tant qu\'un affichage du spectre est visible, et libère le serveur quelques secondes après sa fermeture.\n- **Sur Android**, l\'application *SDR driver* exécute le même serveur sur le téléphone.';
	@override String get rspTcpNotes => 'L\'application se connecte à un **serveur rsp_tcp que vous exécutez vous-même** sur l\'ordinateur auquel le RSP est branché, avec l\'API SDRplay installée sur celui-ci.\n\n- **Démarrez-le** avec `rsp_tcp -a 0.0.0.0`.\n- **Le port** est 1234 sauf si vous l\'avez démarré avec `-p`.\n- **Un programme à la fois :** le serveur n\'accepte qu\'un seul client. L\'application ne se connecte que tant qu\'un affichage du spectre est visible.';
	@override String get spyServerNoDevice => 'Le SpyServer n\'a aucun récepteur connecté';
	@override String get spyServerNotAServer => 'Ce n\'est pas un SpyServer, ou pas une version avec laquelle cette application peut communiquer';
	@override String get spyServerGarbled => 'Impossible de lire le flux du SpyServer';
	@override String get spyServerNoSpectrum => 'Le SpyServer n\'envoie pas de spectre';
	@override String get spyServerGain => 'Niveau de gain';
	@override String get spyServerGainDescription => 'De 0 au niveau le plus élevé du récepteur. Laissez vide pour conserver le gain propre au serveur. Seul le premier programme connecté au serveur peut le modifier.';
	@override String get sdrUsbSerial => 'Numéro de série';
	@override String get sdrUsbSerialDescription => 'Le récepteur à utiliser lorsque plusieurs sont branchés. Laissez vide pour utiliser le premier trouvé.';
	@override String get sdrUsbGain => 'Niveau de gain';
	@override String get sdrUsbGainDescription => 'De 0 à 21. Laissez vide pour le gain automatique du récepteur.';
	@override String sdrUsbOpenFailed({required Object why}) => 'Impossible d\'ouvrir le récepteur : ${why}';
	@override String get sdrUsbUnavailable => 'Ce build de l\'application ne peut pas utiliser de récepteurs en USB';
	@override String get sdrUsbSdrplayMissing => 'L\'API SDRplay n\'est pas installée. Installez le logiciel SDRplay pour cet ordinateur, puis réessayez';
	@override String get sdrUsbSdrplayOnMac => 'Sur un Mac, un récepteur SDRplay se connecte via rsp_tcp : ajoutez-le comme SDRplay sur le réseau';
	@override String get sdrUsbLost => 'Le récepteur s\'est arrêté. Est-il toujours branché ?';
	@override String get sdrUsbNotes => 'L\'application ouvre le récepteur directement sur l\'USB de cet ordinateur, sans passer par un autre logiciel.\n\n- **Un seul programme peut l\'utiliser à la fois.** Fermez d\'abord SDR#, SDR++ ou SpyServer.\n- **Sous Windows**, s\'il est introuvable, le récepteur a besoin du pilote WinUSB : installez-le avec Zadig, ou avec l\'installateur de pilotes fourni avec SDR#.\n- **Sous Linux**, le récepteur a besoin d\'une règle udev pour être ouvert sans root, par exemple dans `/etc/udev/rules.d/52-airspy.rules` :\n  `SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"` pour un Airspy R2 ou Mini, et `ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"` pour un Airspy HF+. Débranchez-le ensuite, puis rebranchez-le.';
	@override String get sdrUsbSdrplayNotes => 'L\'application ouvre un récepteur SDRplay via **l\'API SDRplay**, fournie avec le logiciel de SDRplay pour Windows et Linux : installez-le d\'abord.\n\n- **Un seul programme peut l\'utiliser à la fois.** Fermez d\'abord SDRuno, SDRconnect ou SDR++.\n- **Sur un Mac**, connectez plutôt le récepteur via `rsp_tcp`, et ajoutez-le comme SDRplay sur le réseau.\n- Un RSPduo est utilisé comme un seul récepteur, sur son premier tuner.';
	@override String get spyServerNotes => 'L\'application se connecte au **SpyServer d\'Airspy**, exécuté sur l\'ordinateur auquel le récepteur est branché, ou à un serveur public.\n\n- **Le port** est 5555 sauf indication contraire dans le fichier `spyserver.config` du serveur.\n- **Le serveur calcule le spectre** et envoie quelques dizaines de kilooctets par seconde, il fonctionne donc aussi par Internet.\n- **Seul le premier programme connecté peut régler le récepteur.** Tant qu\'un autre est connecté, l\'affichage ne montre que ce sur quoi le récepteur est déjà réglé.\n- **Si la connexion s\'établit puis tombe aussitôt,** le serveur est complet ou n\'a aucun récepteur connecté.';
	@override String get n3fjpNoRig => 'N3FJP n\'a aucune interface radio configurée, cette entrée suit donc ce qui est saisi dans N3FJP et non une radio';
	@override String get winkeyerKeyPort => 'Sortie de manipulation';
	@override String get winkeyerKeyPortDescription => 'Celle des deux prises de sortie du keyer à laquelle votre radio est branchée.';
	@override String winkeyerKeyPortLabel({required Object n}) => 'Port ${n}';
	@override String get winkeyerPtt => 'Utiliser le PTT du keyer';
	@override String get winkeyerPttDescription => 'Commande la ligne PTT sur la même prise, pour un amplificateur ou une radio qui en a besoin. Laissez désactivé pour une radio manipulée par sa prise manipulateur.';
	@override String get winkeyerNoAnswer => 'Aucun WinKeyer n\'a répondu sur ce port';
	@override String get winkeyerStoppedAnswering => 'Le WinKeyer a cessé de répondre pendant l\'envoi ; le message a été abandonné';
	@override String get icomControlPort => 'Port de contrôle (UDP)';
	@override String get icomControlPortDescription => 'Le Control Port (UDP) de la radio — 50001 sauf s\'il a été modifié dans ses réglages réseau, ou redirigé vers un autre.';
	@override String get icomSerialPort => 'Port série (UDP)';
	@override String get icomSerialPortDescription => 'Le Serial Port (UDP) de la radio — 50002 sauf s\'il a été modifié dans ses réglages réseau, ou redirigé vers un autre.';
	@override String get icomPortsDiffer => 'Les ports de contrôle et série doivent être différents';
	@override String get radioUser => 'Identifiant de la radio';
	@override String get radioPass => 'Mot de passe de la radio';
	@override String get radioLoginDescription => 'Les identifiants Network → Remote de la radio, pas votre mot de passe Wi-Fi.';
	@override String get radioUserRequired => 'L\'identifiant de pilotage à distance de la radio est requis';
	@override String get connectFailedBridgeClosed => 'La passerelle a coupé la connexion aussitôt. Un autre programme de la station occupe peut-être le port de la radio : un logiciel de journalisation, WSJT-X ou rigctld.';
	@override String connectFailedBridgeSaid({required Object said}) => 'La passerelle a coupé la connexion aussitôt, en répondant « ${said} ».';
	@override String get connectFailedBusy => 'Appareil déjà utilisé';
	@override String get connectFailedDenied => 'Accès refusé';
	@override String get connectFailedDevice => 'Appareil introuvable';
	@override String get connectFailedUnsupported => 'Aucun pilote ne reconnaît la puce de cet adaptateur USB. Si vous savez de quelle puce il s\'agit, choisissez-la sous Pilote de la puce USB dans les Paramètres avancés.';
	@override String get connectFailedLines => 'RTS/DTR n\'ont pas pu être maintenus dans l\'état réglé, le port a donc été fermé. Un autre programme a peut-être laissé le contrôle de flux matériel activé — débranchez puis rebranchez le câble.';
	@override String get connectFailedNetwork => 'Impossible de trouver la radio sur le réseau. Vérifiez son adresse, et qu\'elle est allumée et joignable.';
	@override String connectFailedListenPort({required Object port}) => 'Le port ${port} de cet appareil est déjà utilisé. Fermez ce qui écoute dessus, ou changez de port.';
	@override String connectFailedListen({required Object port}) => 'Impossible d\'écouter sur le port ${port}. Choisissez un port entre 1024 et 65535.';
	@override String connectFailedListenDetail({required Object port, required Object detail}) => 'Impossible d\'écouter sur le port ${port} : ${detail}';
	@override String get gpsdNoDevice => 'gpsd n\'a aucun récepteur GPS';
	@override String gpsdSaid({required Object message}) => 'gpsd a refusé : ${message}';
	@override String get gpsWaiting => 'En attente de données NMEA';
	@override String connectFailedReplyPort({required Object port}) => 'Le port ${port} de cet appareil est déjà utilisé, et c\'est là qu\'arrivent les réponses. Fermez ce qui écoute dessus — y compris un autre nœud PstRotator — ou changez de port.';
	@override String get connectFailedTimeout => 'La radio n\'a pas répondu à temps. Vérifiez qu\'elle est allumée et joignable.';
	@override late final _Translations$settings$station$models$fr models = _Translations$settings$station$models$fr._(_root);
	@override late final _Translations$settings$station$transports$fr transports = _Translations$settings$station$transports$fr._(_root);
	@override String get troubleshootingTitle => 'Si la radio se connecte mais n\'affiche aucune fréquence';
	@override String get ft891Troubleshooting => 'La radio reçoit les commandes mais ne répond pas. C\'est presque toujours l\'une de ces causes :\n\n- **CAT RTS désactivé sur la radio, ou Maintenir RTS haut activé.** Avec **CAT RTS** activé (menu **05-08** du FT-891), la radio reste muette tant que RTS est bas — elle peut répondre une fois à l\'ouverture du port, puis plus rien. Choisir le port USB de la radio elle-même active **Maintenir RTS haut** dans les Paramètres avancés. Sur un Digirig, un SignaLink ou la plupart des câbles faits maison, RTS est le PTT, et le maintenir haut fait passer votre émetteur en émission : désactivez plutôt CAT RTS sur la radio.\n- **La vitesse doit correspondre** au CAT RATE de la radio (menu **05-06**). En cas de différence, la radio renvoie des données incohérentes ou rien du tout, et jamais d\'erreur.\n- **Une autre application occupe peut-être le port** : WSJT-X, fldigi et rigctld le gardent tous ouvert.';
	@override String get yaesuBinaryTroubleshootingTitle => 'Si la radio se connecte mais n\'affiche aucune fréquence';
	@override String get yaesuBinaryTroubleshooting => 'Cette radio utilise l\'ancien CAT Yaesu à cinq octets, et elle ne répond pas du tout dès que quelque chose ne va pas. C\'est presque toujours l\'une de ces causes :\n\n- **Le câble doit convertir les niveaux.** La prise CAT à l\'arrière n\'est ni du RS-232 ni de l\'USB ; elle nécessite un CT-62 ou un adaptateur équivalent. Un simple câble audio ou de données ne fonctionnera pas pour le CAT.\n- **La vitesse doit correspondre** au menu CAT RATE de la radio (**#14** sur un FT-817, **#19** sur un FT-857 ou FT-897). En cas de différence, la radio ne renvoie rien, et jamais d\'erreur.\n- **Ne laissez jamais rien mettre RTS ou DTR à l\'état haut sur ce port.** Sur la plupart des câbles pour ces radios, ces lignes servent au PTT et à la manipulation. Une ancienne interface alimentée par DTR fait exception : activez **Maintenir DTR haut** dans les Paramètres avancés pour celle-ci.\n- **Une autre application occupe peut-être le port** : WSJT-X, fldigi et rigctld le gardent tous ouvert.\n\nCe pilote a été écrit d\'après le tableau CAT publié par Yaesu et n\'a pas été testé sur l\'une de ces radios. S\'il ne fonctionne qu\'à moitié, cela vaut la peine de le signaler.';
	@override String get tenTecTroubleshootingTitle => 'Si la radio se connecte mais n\'affiche aucune fréquence';
	@override String get tenTecEagleTroubleshooting => '- **Le port USB-B à l\'arrière est la liaison CAT.** La radio apparaît comme un port série USB ; sous Windows, il lui faut le pilote USB vers UART de Ten-Tec, qui apparaît dans le Gestionnaire de périphériques sous « USB to UART (COMx) ».\n- **Une autre application occupe peut-être le port** : WSJT-X, fldigi et rigctld le gardent tous ouvert, tout comme l\'utilitaire de mise à jour du firmware de Ten-Tec.\n- **Régler la largeur du filtre depuis l\'application la retire au bouton BW** jusqu\'à ce que la radio soit éteinte puis rallumée. C\'est le fonctionnement normal de la radio.\n\nCe pilote a été écrit d\'après le guide de référence du programmeur de Ten-Tec. S\'il ne fonctionne qu\'à moitié, cela vaut la peine de le signaler, avec la version du firmware indiquée dans le menu de la radio.';
	@override String get tenTecOrionTroubleshooting => '- **Utilisez un câble série DB-9 droit** vers le port SERIAL DATA, pas un câble null-modem.\n- **Cette entrée maintient RTS haut**, car l\'Orion utilise RTS et CTS pour son contrôle de flux. Sur une interface qui commande le PTT par RTS, comme un Digirig, désactivez Maintenir RTS haut dans les Paramètres avancés, sinon la radio passe en émission dès que l\'application se connecte.\n- **La CW depuis l\'application nécessite que le keyer interne de la radio soit activé.** S\'il est désactivé, la radio ignore ce que l\'application envoie.\n- **Une autre application occupe peut-être le port** : WSJT-X, fldigi et rigctld le gardent tous ouvert.\n\nCe pilote a été écrit d\'après le guide de référence du programmeur de Ten-Tec et n\'a pas été testé sur un Orion. S\'il ne fonctionne qu\'à moitié, cela vaut la peine de le signaler, avec la version du firmware indiquée dans le menu de la radio.';
	@override String get tenTecNoCw => 'Le firmware de cette radio n\'accepte pas la CW depuis l\'application. Ten-Tec l\'a ajoutée dans le firmware 1.366 de l\'Orion.';
	@override String get tenTecKeyerOff => 'Le keyer interne de la radio est désactivé, elle ignore donc la CW envoyée depuis l\'application. Activez le keyer dans le menu de la radio.';
	@override String get guohetecTroubleshootingTitle => 'Si la radio se connecte mais n\'affiche aucune fréquence';
	@override String get guohetecTroubleshooting => 'Le Q900 a deux protocoles CAT, et cette entrée utilise son protocole natif plutôt que l\'imitation du FT-817. Choisissez ici **Guohetec Q900**, pas un FT-817 — l\'imitation prend en charge moins de commandes, et la radio n\'indique pas lequel elle utilise.\n\n- **Le câble USB-C est la liaison CAT**, et il relie aussi la carte son. La vitesse n\'y a aucune importance ; le port ignore la valeur réglée.\n- **Ne laissez jamais rien mettre RTS ou DTR à l\'état haut sur ce port.** Sur un câble série, ces lignes servent au PTT et à la manipulation.\n- **Une autre application occupe peut-être le port** : WSJT-X, fldigi et rigctld le gardent tous ouvert.\n- **Une radio de deuxième génération se comporte différemment** d\'une radio de première génération. Appui long sur Menu, puis About : HW 2.0 correspond à la deuxième génération.\n\nCe pilote a été écrit d\'après le protocole publié par le fabricant et n\'a pas été testé sur l\'une de ces radios. S\'il ne fonctionne qu\'à moitié, cela vaut la peine de le signaler.';
	@override String get thetisTroubleshootingTitle => 'Si la radio ne se connecte pas, ou se connecte mais ne suit pas';
	@override String get thetisTroubleshooting => 'L\'application se connecte à **Thetis**, le logiciel qui pilote la radio, et non à la radio elle-même : un ANAN n\'a pas de CAT propre.\n\n- **Le serveur CAT de Thetis doit être en cours d\'exécution.** Dans Thetis, Setup → Serial/Network/Midi CAT → Network, cochez **Server Running**. Ce n\'est pas le serveur TCI, qui est autre chose.\n- **Le port** est 13013 sauf si vous l\'y avez modifié.\n- **Depuis un autre ordinateur**, le serveur de Thetis doit écouter sur son adresse réseau plutôt que sur 127.0.0.1, et son pare-feu doit laisser passer le port.\n- **La puissance nominale** est celle délivrée à pleine excitation : 100 W sur la plupart des ANAN, 200 W sur le 8000DLE, 10 W sur le 10E. L\'application règle la puissance en proportion de celle-ci.\n- **Les messages CW partent par le keyer CWX de Thetis.** Si l\'un d\'eux ne part pas, ouvrez la fenêtre CWX dans Thetis et réessayez.\n\nCette entrée a été écrite d\'après la référence CAT publiée de Thetis et n\'a pas été testée sur une radio. Si elle ne fonctionne qu\'à moitié, cela vaut la peine de le signaler.';
	@override String get tciTroubleshootingTitle => 'Si la radio ne se connecte pas, ou se connecte mais ne suit pas';
	@override String get thetisTciTroubleshooting => 'L\'application se connecte à **Thetis**, le logiciel qui pilote la radio, par **TCI**, et non à la radio elle-même : un ANAN n\'a pas de CAT propre. Le **serveur TCI** de Thetis doit être en cours d\'exécution ; il se configure dans le Setup de Thetis, séparément de son serveur CAT TCP/IP. Le scope de bande nécessite Thetis 2.10.3.13 ou une version ultérieure.';
	@override String get expertSdrTciTroubleshooting => 'L\'application se connecte à **ExpertSDR3**, le logiciel qui pilote la radio, par **TCI**. Le **serveur TCI** d\'ExpertSDR3 doit être activé dans ses paramètres.';
	@override String get tciTroubleshooting => '- **Le port** est 50001 sauf si vous l\'y avez modifié. ExpertSDR2 utilisait 40001.\n- **Depuis un autre ordinateur**, le serveur doit écouter sur son adresse réseau plutôt que sur 127.0.0.1, et son pare-feu doit laisser passer le port.\n- **La puissance nominale** est celle délivrée à pleine excitation. L\'application règle la puissance en proportion de celle-ci.\n\nCette entrée a été écrite d\'après la spécification TCI et n\'a pas été testée sur une radio. Si elle ne fonctionne qu\'à moitié, cela vaut la peine de le signaler.';
	@override String get yaesuTroubleshootingTitle => 'Si la radio se connecte mais n\'affiche aucune fréquence';
	@override String get yaesuTroubleshooting => 'La radio reçoit les commandes mais ne répond pas. C\'est presque toujours l\'une de ces causes :\n\n- **CAT RTS doit être sur OFF sur la radio.** S\'il est activé, la radio attend une ligne de handshake que l\'application garde à l\'état bas. Sur un Digirig, un SignaLink ou la plupart des câbles faits maison, cette même ligne est le PTT : la passer à l\'état haut ferait passer votre émetteur en émission. Sur le port USB de la radio elle-même, **Maintenir RTS haut** dans les Paramètres avancés est l\'alternative. L\'emplacement de ce réglage varie selon le modèle (menu **05-08** sur un FT-891).\n- **La vitesse doit correspondre** au menu CAT RATE de la radio. En cas de différence, la radio renvoie des données incohérentes ou rien du tout, et jamais d\'erreur.\n- **Une autre application occupe peut-être le port** : WSJT-X, fldigi et rigctld le gardent tous ouvert.\n- **Les modes suivent la table du FT-891.** La majeure partie de la gamme Yaesu y correspond, mais une radio qui numérote ses modes différemment affichera et réglera le mauvais mode pour ceux-là. La fréquence n\'est pas concernée.';
	@override String get ftdx3000Troubleshooting => '**Le menu 037 CAT SELECT doit être sur USB** pour le CAT via le port USB de la radio ; réglé sur RS232C, le CAT passe par la prise à l\'arrière.\n\nCette entrée a été écrite d\'après la documentation CAT publiée et n\'a pas été testée sur un FTDX3000. Si elle ne fonctionne qu\'à moitié, cela vaut la peine de le signaler.';
	@override String get yaesuRs232Troubleshooting => 'La radio reçoit les commandes mais ne répond pas. C\'est presque toujours l\'une de ces causes :\n\n- **La prise CAT est en RS-232.** Il lui faut un adaptateur USB-série et un câble DB-9 droit — un câble null-modem croise les lignes, et la radio ne reçoit jamais rien.\n- **CAT RTS doit être sur OFF sur la radio.** S\'il est activé, la radio attend une ligne de handshake que l\'application garde à l\'état bas, sauf si **Maintenir RTS haut** est activé dans les Paramètres avancés.\n- **La vitesse doit correspondre** au menu CAT RATE de la radio. En cas de différence, la radio renvoie des données incohérentes ou rien du tout, et jamais d\'erreur.\n- **Une autre application occupe peut-être le port** : WSJT-X, fldigi et rigctld le gardent tous ouvert.\n\nCette entrée a été écrite d\'après la documentation CAT publiée et n\'a pas été testée sur l\'une de ces radios. Si elle ne fonctionne qu\'à moitié, cela vaut la peine de le signaler.';
	@override String get yaesuUsbTroubleshooting => 'La radio reçoit les commandes mais ne répond pas. C\'est presque toujours l\'une de ces causes :\n\n- **Utilisez le premier des deux ports USB de la radio.** Le CAT est normalement sur le premier (le port COM **Enhanced** sous Windows) ; le second (**Standard**) sert au PTT et à la manipulation. Le sélecteur pointe sur le premier chaque fois qu\'il peut distinguer les deux.\n- **CAT RTS sur OFF sur la radio, ou Maintenir RTS haut activé.** Quand le menu **CAT RTS** de la radio est activé, elle reste muette tant que RTS est à l\'état bas — elle peut répondre une fois à l\'ouverture du port, puis plus rien. Choisir le port USB de la radio elle-même active **Maintenir RTS haut** dans les Paramètres avancés. Sur un Digirig, un SignaLink ou la plupart des câbles faits maison, RTS est le PTT, et le maintenir haut fait passer votre émetteur en émission : désactivez plutôt CAT RTS sur la radio.\n- **La vitesse doit correspondre** au menu CAT RATE de la radio. En cas de différence, la radio renvoie des données incohérentes ou rien du tout, et jamais d\'erreur.\n- **Une autre application occupe peut-être le port** : WSJT-X, fldigi et rigctld le gardent tous ouvert.';
	@override String get k4SerialNotes => 'Branchez la prise USB-B (PC) à l\'arrière du K4. USB-PC1 comme USB-PC2 conviennent pour le CAT ; choisissez un port inutilisé et reprenez la valeur de son réglage Serial USB-PCn: Baud Rate sur la radio. Cette application préremplit 38400 ; changez cette valeur si nécessaire. Une autre application devra utiliser l\'autre port ou l\'Ethernet.\n\nCette connexion pilote la radio et ses keyers ; elle n\'envoie pas d\'audio à cette application.';
	@override String get k4TcpNotes => 'Reliez la prise Ethernet du K4 à votre réseau local. Entrez son nom d\'hôte ou son adresse IP et le port CAT 9200. Cette application utilise le même hôte sur le port fixe 9201 quand un panadapter ou un waterfall est visible ; changer le port CAT ne change pas le port du spectre.\n\nLe spectre montre le récepteur principal. Ses contrôles de zoom, de réglage de référence et de vitesse n\'agissent que sur l\'affichage de cette application. La diffusion audio n\'est pas prise en charge.';
	@override String get k4PowerTimeout => 'La puissance du K4 n\'a pas été changée, car la radio n\'a pas confirmé sa plage de puissance de sortie. Veuillez réessayer.';
	@override String get k4RemoteNotes => 'Activez l\'accès à distance sur votre K4 et entrez son mot de passe réseau. Main et Sub partagent une seule connexion chiffrée pour le pilotage de la radio et le spectre. Le port par défaut est 9204 ; entrez votre port redirigé si vous vous connectez à distance.\n\nLa lecture audio et la diffusion du micro ne sont pas prises en charge.';
	@override String get k4ReceiverMain => 'Main';
	@override String get k4ReceiverSub => 'Sub';
	@override String get k4SubReceiverOff => 'Le récepteur Sub du K4 est désactivé';
	@override String get k4RemotePasswordRequired => 'Entrez le mot de passe réseau du K4 pour vous connecter de façon sécurisée.';
	@override String get k4RemoteHandshakeFailed => 'Le K4 n\'a pas pu établir de connexion sécurisée. Vérifiez son mot de passe réseau et ses réglages d\'accès à distance.';
	@override String get k4RemoteUnreachable => 'Impossible de joindre la connexion sécurisée du K4. Vérifiez son adresse, son port et ses réglages d\'accès à distance.';
	@override String get k4PowerRange => 'La puissance du K4 doit être de 0,1 à 110 W, ou de 0,0001 à 0,01 W quand la sortie milliwatt du transverter est active.';
	@override String get k3CwVoxOff => 'Le VOX est désactivé en CW : la radio ne produit que le sidetone. Appuyez sur VOX sur la radio pour passer sur l\'air.';
	@override String get elecraftTroubleshootingTitle => 'Si la radio se connecte mais n\'affiche aucune fréquence';
	@override String get elecraftTroubleshooting => 'Les radios Elecraft parlent le CAT Kenwood, et un KX2 comme un KX3 ont été utilisés ainsi — VFO dans les deux sens, changement de mode et battement nul CW, tout fonctionne.\n\nSi la radio ne répond pas, c\'est presque toujours l\'une de ces causes :\n\n- **La vitesse doit correspondre** à celle réglée sous **RS232** dans le menu de la radio. Ces radios sont livrées réglées sur 38400. En cas de différence, la radio renvoie des données incohérentes ou rien du tout, et jamais d\'erreur.\n- **Une autre application occupe peut-être le port** : WSJT-X, fldigi et rigctld le gardent tous ouvert.\n\n**Si la fréquence est correcte mais pas le mode**, dites-le-nous. Les entrées KX2 et KX3 lisent le mode à une position de la réponse d\'état de la radio que nous avons déterminée d\'après les radios que nous avons vues, et seul un signalement peut nous apprendre qu\'un firmware le place ailleurs.\n\nNous n\'avons aucun retour sur le K3, ni dans un sens ni dans l\'autre : dites-nous ce qui se passe si vous en utilisez un. Le K4 a sa propre entrée.';
	@override String get lab599TroubleshootingTitle => 'Si la radio se connecte mais n\'affiche aucune fréquence';
	@override String get lab599Troubleshooting => 'La gamme TX-500 parle le CAT Kenwood. La fréquence et le mode ont été testés à travers un LiNK500MP ; la puissance et les indicateurs sont écrits d\'après la référence CAT de Lab599, alors merci de nous signaler ce qui se passe, que cela fonctionne ou non.\n\n- **La vitesse doit correspondre** au réglage CAT de la radio, 9600 sauf si vous l\'avez changé. En cas de différence, la radio renvoie des données incohérentes ou rien du tout, et jamais d\'erreur.\n- **Choisissez le protocole CAT sur la radio.** TS-2000 couvre la fréquence, le mode et la puissance. LAB599 permet en plus à l\'application de passer la radio en DIG, de la voir émettre en DIG et de lire sa tension d\'alimentation.\n- **À travers un LiNK500MP**, maintenez le bouton VFO appuyé environ trois secondes pour confier le pilotage CAT à l\'interface.\n- **Réglez le mode du LiNK500MP selon la connexion** : Mode 3 pour le Bluetooth, Mode 4 pour le Bluetooth LE. Dans tout autre mode, une recherche Bluetooth LE ne le trouve pas.\n- **En Bluetooth**, le LiNK500MP s\'appaire sous la forme de deux ports série, dont un seul transporte le CAT. Si la radio reste muette, choisissez l\'autre.';
	@override String get lab599TroubleshootingIos => 'La gamme TX-500 parle le CAT Kenwood. La fréquence et le mode ont été testés à travers un LiNK500MP ; la puissance et les indicateurs sont écrits d\'après la référence CAT de Lab599, alors merci de nous signaler ce qui se passe, que cela fonctionne ou non.\n\n- **Réglez le LiNK500MP sur le Mode 4**, son mode Bluetooth LE, avant de le rechercher. Dans tout autre mode, un iPhone ou un iPad ne peut pas le trouver.\n- **Confiez le pilotage CAT au LiNK500MP** : maintenez le bouton VFO de la radio appuyé environ trois secondes.\n- **Choisissez le protocole CAT sur la radio.** TS-2000 couvre la fréquence, le mode et la puissance. LAB599 permet en plus à l\'application de passer la radio en DIG, de la voir émettre en DIG et de lire sa tension d\'alimentation.';
	@override String get rgoTroubleshootingTitle => 'Si la radio se connecte mais n\'affiche aucune fréquence';
	@override String get rgoTroubleshooting => 'Le RGO ONE parle le CAT Kenwood sur son port USB, à partir du firmware 1.11 (le menu 37 affiche le vôtre). La fréquence, le mode, l\'émission, la puissance, le S-mètre et la manipulation CW ont tous été testés sur la radio.\n\n- **Utilisez le port USB.** Il apparaît comme un port série et répond à n\'importe quelle vitesse : le menu 22 ne règle que la vitesse du port CAT TTL arrière.\n- **Laissez Maintenir RTS haut et Maintenir DTR haut désactivés** (dans les Paramètres avancés). Avec les menus 32 et 33 activés, la radio manipule la CW par DTR et émet par RTS.\n- **Une autre application occupe peut-être le port** : WSJT-X, fldigi et rigctld le gardent tous ouvert.';
	@override String get kenwoodTroubleshootingTitle => 'Si la radio se connecte mais n\'affiche aucune fréquence';
	@override String get kenwoodTroubleshooting => 'Ce pilote a fait ses preuves avec les TS-590SG et TS-480 de Kenwood, les QMX et QCX-mini de QRP Labs, et les KX2 et KX3 d\'Elecraft. Le reste de la gamme est écrit d\'après les références CAT publiées, alors merci de nous signaler ce qui se passe, que cela fonctionne ou non.\n\nSi la radio ne répond pas, c\'est presque toujours l\'une de ces causes :\n\n- **La vitesse doit correspondre** au menu CAT de la radio. En cas de différence, la radio renvoie des données incohérentes ou rien du tout, et jamais d\'erreur.\n- **Une autre application occupe peut-être le port** : WSJT-X, fldigi et rigctld le gardent tous ouvert.\n- **Sur certaines radios, le CAT doit être activé** dans le menu avant qu\'elles ne répondent.\n- **Les radios Kenwood attendent RTS** : leur port CAT l\'utilise comme handshake, donc Maintenir RTS haut (dans les Paramètres avancés) doit être activé. Une connexion configurée avant qu\'il ne soit activé par défaut peut l\'avoir désactivé. Sur un Digirig ou un autre câble qui commande le PTT par RTS, désactivez-le, sinon la radio passe en émission.\n\n**Plusieurs interfaces SDR parlent ce même protocole**, cette entrée vaut donc la peine d\'être essayée pour elles aussi ; les radios Elecraft sont listées séparément, sous Elecraft. Si la fréquence est correcte mais que le mode est faux ou absent, c\'est la seule partie qui diffère d\'un modèle à l\'autre — l\'application le déduit de la radio et, à défaut, le demande directement, le mode peut donc simplement arriver avec un peu de retard.';
	@override String get statusConnected => 'Connecté';
	@override String get statusLost => 'Déconnecté';
	@override String get notConfigured => 'Non configuré';
	@override String get currentConfiguration => 'Configuration actuelle';
	@override String so2rRadioName({required Object radio, required Object name}) => '${radio} : ${name}';
	@override String get so2rQueueMessages => 'Messages mis en file d\'attente au lieu d\'interrompre';
	@override String get so2rQueueMessagesDescription => 'Avec deux radios, un message destiné à l\'une attend tant que l\'autre émet, au lieu de l\'interrompre.';
	@override String get so2rSwitch => 'Commutateur SO2R';
	@override String so2rSwitchBuiltIn({required Object radio}) => 'Intégré à ${radio}';
	@override String get so2rSwitchComputer => 'Cet ordinateur';
	@override String get so2rSwitchSettings => 'Paramètres du commutateur SO2R';
	@override String get so2rStereo => 'Stéréo : Radio A à gauche, Radio B à droite';
	@override String get so2rListenWhileTransmitting => 'Écouter l\'autre radio pendant l\'émission';
	@override String get noRadioBSelected => 'Aucune Radio B sélectionnée';
	@override String get radioMode => 'Mode de la radio';
	@override String get keyerNotSupported => 'Non pris en charge par la radio actuelle';
	@override String get catControlPreferences => 'Préférences de pilotage CAT';
	@override String get chooseTransceiver => 'Choisir le transceiver';
	@override String get configurationSection => 'Plus de détails';
	@override String get noTransceiverSelected => 'Aucun transceiver sélectionné';
	@override String makeMainVfo({required Object name}) => 'Utiliser ${name} pour le VFO principal';
	@override String sectionTransceivers({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		zero: 'Aucun transceiver',
		one: '${count} transceiver',
		other: '${count} transceivers',
	);
	@override String sectionAntennas({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} antenne',
		other: '${count} antennes',
	);
	@override String sectionOtherEquipment({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} autre appareil',
		other: '${count} autres appareils',
	);
	@override String get equipmentInventory => 'Inventaire du matériel';
	@override String get equipmentInUse => 'Contrôles radio';
	@override String get noTransceiver => 'Aucun';
	@override String get peerRadioNotAvailable => 'Non disponible';
	@override String peerRadioOnDevice({required Object device}) => 'Sur ${device}';
	@override String peerRadioElsewhereTitle({required Object radio}) => '${radio} est sur un autre appareil';
	@override String peerRadioElsewhereMessage({required Object device}) => 'Cette radio est connectée à ${device}. Sa connexion et ses paramètres se configurent sur cet autre appareil.';
	@override String get antennaInUse => 'Antenne utilisée';
	@override String get loggedKey => 'Manipulateur utilisé';
	@override String get chooseLocationSource => 'Choisir d\'où provient l\'emplacement';
	@override String locationFromThis({required Object name}) => 'Obtenir l\'emplacement via ${name}';
	@override late final _Translations$settings$station$systemLocation$fr systemLocation = _Translations$settings$station$systemLocation$fr._(_root);
	@override String get scopeInUse => 'Source du spectre';
	@override String get scopeRadiosOwn => 'Le scope de la radio';
	@override String get split => 'Split';
	@override String get splitSwap => 'Permuter A/B';
	@override String get splitCopy => 'Copier A vers B';
	@override String get splitMode => 'Mode';
	@override String get splitNormal => 'Normal';
	@override String get splitNormalDetail => 'Normal (RX sur A, TX et réglage sur B)';
	@override String get splitRunning => 'Run';
	@override String get splitRunningDetail => 'Run (RX et réglage sur A, TX sur B)';
	@override String get secondReceiver => 'Second récepteur';
	@override String get secondReceiverFollows => 'Le second récepteur suit';
	@override String get secondReceiverFollowsNothing => 'Rien, il se règle séparément';
	@override String get secondReceiverFollowsReceive => 'La fréquence de réception';
	@override String get secondReceiverFollowsTransmit => 'La fréquence d\'émission';
	@override String get keyInUse => 'Manipulation CW';
	@override String get phoneKeying => 'Keyer vocal';
	@override String get phoneKeyingNone => 'Aucun';
	@override String phoneKeyingRadio({required Object radio}) => 'Mémoires de ${radio}';
	@override String get phoneKeyingComputer => 'Audio sur cet ordinateur';
	@override String get phoneKeyingComputerWords => 'Audio et mots sur cet ordinateur';
	@override String get phoneKeyingOff => 'Le keyer vocal est désactivé';
	@override String get computerVoiceSettings => 'Audio de l\'ordinateur';
	@override String get cwKeyingOptions => 'Options de manipulation CW';
	@override String get noneSelected => 'Aucun';
	@override String get moreSettings => 'Plus de paramètres';
	@override String get icomCivTroubleshootingTitle => 'Si deux ports série apparaissent pour la même radio';
	@override String get icomCivTroubleshooting => 'Plusieurs radios Icom, dont l\'IC-705, présentent **deux** ports série USB à la fois (Icom les appelle Port A et Port B), tous deux réglés en CI-V par défaut. Ni cette application ni votre système d\'exploitation ne peuvent les distinguer autrement : le même identifiant fabricant/produit USB apparaît simplement deux fois, parfois marqué ici d\'un suffixe `#2`. **Le Port A est généralement le bon** — normalement le premier que liste votre système ou votre navigateur, et quand cette application peut distinguer les deux ports, elle marque celui-là comme suggéré. Si les commandes partent et que la radio ne répond jamais, essayez ensuite l\'autre port.';
	@override String get civAddressTroubleshootingTitle => 'Si la radio ne répond jamais';
	@override String get civAddressTroubleshooting => '- **L\'adresse CI-V doit correspondre** au menu de la radio. Cette entrée préremplit l\'adresse d\'usine du modèle, mais une radio qui partage un bus CI-V est justement le cas où on la change. Une trame envoyée à la mauvaise adresse est ignorée en silence, ce qui ressemble à s\'y méprendre à un câble hors service.\n- **La vitesse doit correspondre** au CI-V BAUD RATE de la radio (en USB, CI-V USB Baud Rate). Réglez la radio sur la même valeur que celle affichée ici, **pas sur Auto**. En Auto, certaines radios, dont l\'IC-7300, se connectent puis cessent de répondre au bout d\'une minute environ.\n- **Une autre application occupe peut-être le port** : WSJT-X, fldigi et rigctld le gardent tous ouvert.';
	@override String civAddressFixedSpeedTroubleshooting({required Object speed}) => '- **L\'adresse CI-V doit correspondre** au menu de la radio. Cette entrée préremplit l\'adresse d\'usine du modèle, mais une radio qui partage un bus CI-V est justement le cas où on la change. Une trame envoyée à la mauvaise adresse est ignorée en silence, ce qui ressemble à s\'y méprendre à un câble hors service.\n${speed}\n- **Une autre application occupe peut-être le port** : WSJT-X, fldigi et rigctld le gardent tous ouvert.';
	@override String get icomUsbSpeedFollows => '- **Il n\'y a pas de vitesse à régler.** En USB, cette radio parle à la vitesse qu\'utilise l\'ordinateur, et cette entrée utilise toujours 115200, la vitesse dont le scope a besoin.';
	@override String get ic7610UsbSpeed => '- **Réglez CI-V USB Baud Rate sur 115200**, la vitesse que cette entrée utilise toujours, car le scope en a besoin — **pas sur Auto**. Une radio réglée sur toute autre vitesse ne répond que par le silence.';
	@override String get civTransceiveTitle => 'Si l\'application tarde à suivre la radio';
	@override String get civTransceive => 'Si l\'application met plusieurs secondes à afficher un changement de fréquence ou de mode fait sur la radio, activez le réglage **CI-V Transceive** de la radio (sur la plupart des modèles actuels, sous SET > Connectors > CI-V). Quand il est activé, la radio signale chaque changement à l\'instant où il se produit. Quand il est désactivé, l\'application ne voit un changement qu\'à sa prochaine interrogation, toutes les quelques secondes.';
	@override String get ic7300Mk2Note => '\n- L\'**IC-7300 MK2** est livré avec l\'adresse `B6`, et non la `94` préremplie ici — choisissez plutôt l\'entrée IC-7300 MK2.';
	@override String get ic705PortNote => '\n- L\'**IC-705** présente deux ports série USB, tous deux nommés d\'après la radio. Le CI-V est sur le **premier**, vers lequel le sélecteur pointe chaque fois qu\'il peut distinguer les deux.';
	@override String get ic7760PortNote => '\n- L\'**IC-7760** parle le CI-V sur le **Port A** des deux ports série USB qu\'il présente.';
	@override String get x6100PortNote => '\n- Le **X6100** parle le CI-V sur son port **DEV** — le second des deux ports série qu\'il présente, et celui vers lequel pointe le sélecteur.';
	@override String get rigctldTroubleshootingTitle => 'Si l\'application ne peut pas se connecter';
	@override String get rigctldTroubleshooting => 'Cette entrée se connecte à un **démon rigctld que vous exécutez vous-même**, et non directement à la radio — le backend de Hamlib dialogue avec la radio et prend en charge des centaines de modèles.\n\n- **Le démon doit déjà être en cours d\'exécution**, par exemple `rigctld -m 1035 -r /dev/ttyUSB0`. Trouvez le numéro de modèle de votre radio avec `rigctl -l`.\n- **Depuis une autre machine**, lancez-le avec `-T 0.0.0.0` : par défaut, rigctld n\'accepte que les connexions venant de la machine sur laquelle il s\'exécute.\n- **Le port** est 4532, sauf si vous avez lancé le démon avec `-t`.\n- Une fois la connexion établie, une fréquence absente signifie généralement que le démon lui-même ne parvient pas à joindre la radio. Testez-le avec `rigctl -m 2 f` sur la machine du démon.';
	@override String get flrigTroubleshootingTitle => 'Si l\'application ne peut pas se connecter';
	@override String get flrigTroubleshooting => 'La connexion se fait avec un **programme flrig que vous exécutez vous-même**, et non directement avec la radio — flrig communique avec la radio et prend en charge la plupart des marques et modèles.\n\n- **flrig doit déjà être en cours d\'exécution**, avec son transceiver configuré et connecté.\n- **Le port** est 12345, sauf si vous l\'avez changé dans la configuration de flrig (Config → Setup → Server).\n- **Depuis une autre machine**, assurez-vous que le serveur de flrig est joignable. Il écoute sur toutes les interfaces, mais votre pare-feu n\'est peut-être pas du même avis.\n- Une fois connecté, une fréquence absente signifie généralement que flrig lui-même n\'arrive pas à joindre la radio. Vérifiez que l\'affichage de flrig suit bien le VFO de la radio.';
	@override String get hrdTroubleshootingTitle => 'Si l\'application ne peut pas se connecter';
	@override String get hrdTroubleshooting => 'La connexion se fait avec **Rig Control de Ham Radio Deluxe, en cours d\'exécution sur votre ordinateur**, et non directement avec la radio — HRD communique avec la radio.\n\n- **Rig Control doit déjà être en cours d\'exécution** et connecté à la radio.\n- **Son serveur IP doit être activé.** Rig Control ne communique avec les autres programmes que par son intermédiaire.\n- **Le port** est 7809, sauf si vous l\'avez changé dans les paramètres du serveur IP.\n- **Depuis une autre machine**, assurez-vous que votre pare-feu laisse passer la connexion.\n\nCette entrée a été écrite d\'après les descriptions publiées du protocole de HRD et n\'a pas été testée avec HRD. Si elle ne fonctionne qu\'à moitié, cela vaut la peine de le signaler.';
	@override String get n3fjpTroubleshootingTitle => 'Si l\'application ne peut pas se connecter';
	@override String get n3fjpTroubleshooting => 'La connexion se fait avec **un logiciel de journalisation N3FJP en cours d\'exécution sur votre ordinateur**, et non directement avec la radio — N3FJP communique avec la radio.\n\n- **L\'API du programme doit être activée** : Settings → Application Program Interface, cochez **TCP API Enabled**.\n- **Le port** est 1100, sauf si vous l\'avez changé à cet endroit.\n- **N3FJP doit avoir une interface radio configurée** pour suivre ou régler la radio. Sans elle, il n\'indique que ce qui est tapé dans sa fenêtre de saisie.\n- N3FJP n\'indique que la bande, le mode et la fréquence : ni puissance, ni état d\'émission.\n\nCette entrée a été écrite d\'après l\'API publiée de N3FJP et n\'a pas été testée avec N3FJP. Si elle ne fonctionne qu\'à moitié, cela vaut la peine de le signaler.';
	@override String get commanderTroubleshootingTitle => 'Si l\'application ne peut pas se connecter';
	@override String get commanderTroubleshooting => 'La connexion se fait avec **DXLab Commander, en cours d\'exécution sur votre ordinateur**, et non directement avec la radio — Commander communique avec la radio.\n\n- **Commander doit déjà être en cours d\'exécution** et connecté à la radio.\n- **Son service réseau doit être activé** : le bouton **Net Serv** dans le panneau Radio de la fenêtre Configuration de Commander.\n- **Le port** est 52002, le troisième port du bloc qui commence au **Base Port** de Net Serv (52000, sauf si vous l\'avez changé).\n- **Depuis une autre machine**, assurez-vous que votre pare-feu laisse passer la connexion.\n\nCette entrée a été écrite d\'après les messages TCP publiés de Commander et n\'a pas été testée avec Commander. Si elle ne fonctionne qu\'à moitié, cela vaut la peine de le signaler.';
	@override String get ic705TroubleshootingTitle => 'Si la radio ne répond jamais';
	@override String get ic705Troubleshooting => 'La radio n\'a qu\'**une seule** session de pilotage à distance. Quand la demande de connexion est ignorée, c\'est presque toujours que quelque chose d\'autre l\'utilise.\n\n- **Fermez tout autre client.** wfview ou RS-BA1 connecté à la même radio occupe cette unique session, et la demande de connexion faite ici est simplement ignorée pendant ce temps.\n- **Vérifiez les paramètres réseau de la radio.** Le WLAN doit être activé, la radio doit être sur le même réseau, et sa fonction de pilotage à distance (Network) doit être activée.\n- **Les ports doivent correspondre** au Control Port et au Serial Port (UDP) de la radio, ou aux ports redirigés vers eux. Un mauvais port n\'obtient que le silence, comme une radio éteinte.\n- **Éteignez puis rallumez le WLAN de la radio** si cela reste bloqué. Cela libère de façon fiable une session bloquée sur la radio.\n\nUn **mauvais mot de passe est refusé explicitement**, il ne se heurte pas au silence. Si vous êtes arrivé ici plutôt que sur un message « refusé », le mot de passe n\'est pas en cause.';
	@override String get icomLanTroubleshooting => 'La radio n\'a qu\'**une seule** session de pilotage à distance. Quand la demande de connexion est ignorée, c\'est presque toujours que quelque chose d\'autre l\'utilise.\n\n- **Fermez tout autre client.** wfview, RS-BA1 ou Remote Utility d\'Icom connecté à la même radio occupe cette unique session, et la demande de connexion faite ici est simplement ignorée pendant ce temps.\n- **Vérifiez les paramètres réseau de la radio.** Son port LAN doit être relié au même réseau que cet appareil, son **Network Control** doit être activé, et l\'identifiant et le mot de passe doivent être configurés comme utilisateur réseau sur la radio.\n- **Les ports doivent correspondre** au Control Port et au Serial Port (UDP) de la radio, ou aux ports redirigés vers eux. Un mauvais port n\'obtient que le silence, comme une radio éteinte.\n- **Si elle se connecte mais ne répond jamais**, l\'adresse CI-V indiquée ici doit correspondre au menu CI-V ADDRESS de la radio. Cette entrée préremplit l\'adresse d\'origine du modèle.\n- **Éteignez puis rallumez la radio** si cela reste bloqué.';
	@override String get statusStale => 'Ne répond pas';
	@override String get statusDisconnected => 'Non connecté';
	@override String get statusConnecting => 'Connexion…';
	@override String get statusDisconnecting => 'Déconnexion…';
	@override String get statusError => 'Échec de la connexion';
	@override String get currentRadioSettings => 'Réglages actuels de la radio';
	@override String get antennaBands => 'Bandes';
	@override String get antennaType => 'Type d\'antenne';
	@override String get antennaTypeRequired => 'Choisissez un type d\'antenne';
	@override late final _Translations$settings$station$antennaTypes$fr antennaTypes = _Translations$settings$station$antennaTypes$fr._(_root);
	@override String get keyType => 'Type de manipulateur';
	@override String get keyTypeRequired => 'Choisissez un type de manipulateur';
	@override late final _Translations$settings$station$keyTypes$fr keyTypes = _Translations$settings$station$keyTypes$fr._(_root);
	@override String get softwareIntermediaries => 'Logiciels intermédiaires';
	@override String get otherBrands => 'Autres marques';
	@override String get otherEquipment => 'Autre matériel (antennes, manipulateurs, etc.)';
	@override String get developmentTools => 'Outils de développement';
	@override String get newAntenna => 'Nouvelle antenne';
	@override String get newKey => 'Nouveau manipulateur';
	@override String get newKeyer => 'WinKeyer (K1EL ou compatible)';
	@override String get newMidiController => 'Contrôleur MIDI';
	@override String get newGpsReceiver => 'Récepteur GPS (USB, série ou réseau)';
	@override String get newGpsd => 'gpsd (démon GPS)';
	@override late final _Translations$settings$station$midi$fr midi = _Translations$settings$station$midi$fr._(_root);
	@override String keyViaRadio({required Object radio}) => 'Keyer CAT dans ${radio}';
	@override String keyOnDevice({required Object device}) => 'Manipulateur sur ${device}';
	@override String get trackStationInfo => 'Enregistrer les infos de station pour chaque QSO';
	@override String get includeStationInfoInAdif => 'Inclure dans les exports ADIF';
	@override String get whatToTrack => 'Que faut-il enregistrer ?';
	@override String get trackFieldRig => 'Transceiver';
	@override String get trackFieldPower => 'Puissance';
	@override String get watts => 'Watts';
	@override String get trackFieldAntenna => 'Antenne';
	@override String get trackFieldKey => 'Manipulateur CW';
	@override String get placeholderConnectDelay => 'Délai de connexion (ms)';
	@override String get placeholderConnectDelayDescription => 'Durée de l\'établissement simulé de la connexion. Vide ou 0 : connexion instantanée.';
	@override String get placeholderDropAfter => 'Couper après (secondes)';
	@override String get placeholderDropAfterDescription => 'Ferme la connexion toute seule, pour tester la reconnexion. Vide ou 0 : jamais de coupure.';
	@override String get placeholderFailConnect => 'Toujours échouer à la connexion';
	@override String get placeholderConnectFailure => 'Ce matériel a reçu l\'ordre de refuser la connexion';
	@override String get placeholderFreq => 'Fréquence (kHz)';
	@override String get placeholderFreqDescription => 'Fréquence de départ de cette radio. Elle renvoie ensuite la fréquence sur laquelle l\'application la règle.';
	@override String get placeholderMode => 'Mode';
	@override String get placeholderModeDescription => 'Le mode de départ de cette radio, par exemple USB, CW, FT8.';
	@override String get placeholderPower => 'Puissance (watts)';
	@override String get placeholderPurpose => 'Utilisez cette radio pour noter dans le journal quel poste vous utilisez';
	@override String get placeholderReplyDelay => 'Délai de réponse (ms)';
	@override String get placeholderReplyDelayDescription => 'Temps que met cette radio à renvoyer un changement. Vide ou 0 : réponse immédiate.';
	@override String get cwKeyerField => 'Keyer CW par CAT';
	@override String get cwKeyerFieldDescription => 'Indique si cette radio manipule la CW à partir de texte via CAT. Désactivé pour un poste que l\'application ne connaît pas.';
	@override String get voiceMemories => 'Mémoires vocales';
	@override String get voiceMemoriesDescription => 'Nombre de mémoires vocales que la radio lit via CAT. 0 pour aucune.';
	@override String get voiceMemoriesInvalid => 'Un nombre entier, 0 ou plus';
	@override String get provides => 'Fournit';
	@override String get providesScope => 'Scope de bande';
	@override String get providesKeyer => 'Keyer CW';
	@override String get providesVoice => 'Keyer vocal';
	@override String get providesSwitch => 'Commutateur d\'antennes';
	@override String get providesRotator => 'Rotor';
	@override String get providesAudioMixer => 'Mélangeur audio';
	@override String get providesSo2rController => 'Contrôleur SO2R';
	@override String get providesAntenna => 'Antenne';
	@override String get providesKey => 'Manipulateur CW';
	@override String get yaesuMeterCapture => 'Capturer les mesures des indicateurs';
	@override String get yaesuBinaryMeterCaptureDescription => 'Lit l\'indicateur de puissance de sortie et l\'alerte de ROS élevé de la radio pendant l\'émission, et écrit les valeurs brutes dans le journal de débogage. Sert à établir l\'échelle que Yaesu ne publie pas — les valeurs ne sont pas affichées sous forme d\'indicateurs.';
	@override String get kenwoodMeterCaptureDescription => 'Lit le S-mètre de la radio en réception et ses indicateurs de puissance, ROS, COMP et ALC en émission, et écrit les valeurs brutes dans le journal de débogage. Sert à établir les échelles que Kenwood ne publie pas.';
	@override String get yaesuMeterCaptureDescription => 'Lit les indicateurs PO, ROS et ALC de la radio pendant l\'émission, et écrit les valeurs brutes dans le journal de débogage. Sert à établir l\'échelle que Yaesu ne publie pas — les valeurs ne sont pas affichées sous forme d\'indicateurs.';
	@override String get telemetryInterval => 'Intervalle de lecture des indicateurs (ms)';
	@override String get telemetryIntervalDescription => 'Intervalle entre deux lectures des indicateurs de la radio pendant l\'émission. Laissez vide pour la cadence la plus rapide que cette connexion supporte, jusqu\'à 200 ms.';
	@override String telemetryIntervalInvalid({required Object min, required Object max}) => 'Un nombre entier de millisecondes, de ${min} à ${max}';
	@override String get pollInterval => 'Intervalle d\'interrogation au repos (ms)';
	@override String pollIntervalDescription({required Object fallback}) => 'Intervalle auquel demander à la radio sa fréquence et son mode quand aucun des deux ne change. Laissez vide pour ${fallback} ms.';
	@override String pollIntervalInvalid({required Object min, required Object max}) => 'Un nombre entier de millisecondes, de ${min} à ${max}';
	@override String get ratedPower => 'Puissance nominale (W)';
	@override String get ratedPowerDescription => 'Ce que cette radio délivre à pleine excitation. Son logiciel SDR règle la puissance en proportion de cette valeur. Laissez vide pour 100 W.';
	@override String ratedPowerInvalid({required Object max}) => 'Un nombre entier de watts, de 1 à ${max}';
	@override String get advancedSettings => 'Paramètres avancés';
	@override String get placeholderSwr => 'Valeur de ROS';
	@override String get placeholderSwrDescription => 'Ce que cette radio indique sur son ROS-mètre pendant l\'émission. Au-dessus de 1,8, le panneau avertit.';
	@override String get placeholderSwrInvalid => 'Un nombre, 1 ou plus';
	@override String get keyerNone => 'Aucun';
	@override String get cwDialect => 'Dialecte de manipulation CW';
	@override String get cwDialectDescription => 'La forme de la commande KY que cette radio accepte. Aucun signifie pas de manipulation CW via CAT.';
	@override String get cwDialectKenwood => 'Kenwood (KY, complété à 24)';
	@override String get cwDialectElecraft => 'Elecraft (KY texte)';
	@override String get voiceDialect => 'Dialecte du keyer vocal';
	@override String get voiceDialectDescription => 'La façon dont cette radio lit ses mémoires vocales via CAT. Aucun signifie pas de mémoires vocales via CAT. Avec un dialecte et sans nombre, le nombre par défaut du dialecte s\'applique.';
	@override String get voiceDialectPb => 'Kenwood (PB, style TS-590)';
	@override String get voiceDialectK4 => 'Elecraft K4 (PB et DA)';
	@override String get voiceDialectKx => 'Elecraft KX2/KX3 (appuis de touches)';
	@override String get voiceDialectK3 => 'Elecraft K3/K3S avec KDVR3 (appuis de touches)';
	@override String get placeholderDiagnostic => 'Simulé';
	@override String get placeholderWholeNumberInvalid => 'Doit être un nombre entier, 0 ou plus';
	@override String get placeholderFreqInvalid => 'Doit être une fréquence en kHz, supérieure à zéro';
	@override String get placeholderModeInvalid => 'Doit être un nom de mode, par exemple USB, CW, FT8';
	@override String get simulatedSwitchAntennas => 'Antennes';
	@override String get simulatedSwitchRadios => 'Ports radio';
	@override String simulatedSwitchCountInvalid({required Object min, required Object max}) => 'Un nombre entier, de ${min} à ${max}';
	@override String get switchLayout => 'Disposition';
	@override String get switchLayoutDescription => 'Le côté du commutateur sur lequel vos radios sont branchées.';
	@override String get switchLayoutRequired => 'Choisissez le câblage du commutateur';
	@override String switchCommandRefused({required Object command, required Object code}) => 'Le commutateur a refusé « ${command} » (erreur ${code})';
	@override String get switchBusyTransmitting => 'Ce port est en émission — antenne inchangée';
	@override String get switchNoAntenna => 'Aucune';
	@override String switchLayoutSides({required Object antennas, required Object radios}) => '${antennas} antennes, ${radios} radios';
	@override String switchLayoutSidesOneRadio({required Object antennas}) => '${antennas} antennes, 1 radio';
	@override String switchLayoutSidesOneAntenna({required Object radios}) => '1 antenne, ${radios} radios';
	@override String get switchCommonPort => 'Commun';
	@override String get dcnAddress => 'Adresse de l\'appareil';
	@override String get dcnAddressDescription => 'L\'adresse réglée sur les interrupteurs DIP du module. Un module relais coaxial sort d\'usine réglé sur 2.';
	@override String get dcnAddressRequired => 'Doit être une adresse d\'appareil de 1 à 99';
	@override String switchPortLabel({required Object port}) => 'Port ${port}';
	@override String get switchPortAutoHint => 'suit les données de bande';
	@override String get switchPortTransmittingHint => 'en émission — changement impossible pour l\'instant';
	@override String get switchCurrentStateHeader => 'État actuel';
	@override String get switchCurrentStateDescription => 'L\'antenne sur laquelle se trouve chaque port radio en ce moment. Les changements prennent effet immédiatement.';
	@override String get switchWiringHeader => 'Câblage';
	@override String get switchWiringDescription => 'Nommez chaque port d\'antenne comme vous l\'appelez, et choisissez laquelle de vos antennes y est branchée.';
	@override String get switchPortNamePlaceholder => 'Le nom que vous lui donnez';
	@override String get switchPortAntenna => 'Antenne';
	@override String get switchPortInhibitedHint => 'émission inhibée';
	@override String get rotatorAxes => 'Axes';
	@override String get rotatorAxesDescription => 'Indique si le rotor tourne en azimut seulement, ou aussi en élévation (un G-5500 ou similaire).';
	@override String get rotatorAxesAzimuth => 'Azimut seulement';
	@override String get rotatorAxesAzimuthElevation => 'Azimut et élévation';
	@override String get rotatorAzimuthOffset => 'Décalage d\'azimut';
	@override String get rotatorAzimuthOffsetDescription => 'Degrés à ajouter à ce que lit le contrôleur, quand son zéro n\'est pas le nord géographique. Les rotations sont corrigées en conséquence.';
	@override String get rotatorElevationOffset => 'Décalage d\'élévation';
	@override String get rotatorAzimuthMin => 'Azimut minimal';
	@override String get rotatorAzimuthMax => 'Azimut maximal';
	@override String get rotatorAzimuthMaxDescription => 'En degrés propres au contrôleur. Au-delà de 360 pour un rotor avec recouvrement, qui prend alors la rotation la plus courte.';
	@override String get rotatorElevationMin => 'Élévation minimale';
	@override String get rotatorElevationMax => 'Élévation maximale';
	@override String get rotatorElevationMaxDescription => 'En degrés propres au contrôleur. Au-delà de 90 pour un rotor qui bascule.';
	@override String rotatorDegreesInvalid({required Object min, required Object max}) => 'Degrés entiers, de ${min} à ${max}';
	@override String get rotatorLimitsInvalid => 'La limite basse doit être inférieure à la limite haute';
	@override String get rotatorPollInterval => 'Intervalle d\'interrogation (ms)';
	@override String rotatorPollIntervalDescription({required Object fallback}) => 'Intervalle auquel demander au rotor où il pointe. Laissez vide pour ${fallback} ms.';
	@override String get rotatorAxesRequired => 'Choisissez les axes sur lesquels le rotor tourne';
	@override String get rotatorRefused => 'Le contrôleur a refusé une commande. Vérifiez qu\'il est réglé en mode GS-232.';
	@override String get buddihexStuck => 'Le mât s\'est arrêté avant d\'atteindre la dernière position demandée. Vérifiez que rien ne le gêne, puis tournez-le de plus de 5° par rapport à sa position actuelle pour effacer cette alerte.';
	@override String get buddihexCompassMissing => 'Le contrôleur du rotor ne trouve pas sa boussole. Vérifiez le câblage de la boussole vers la carte du contrôleur.';
	@override String get buddihexCompassNotReady => 'La boussole du rotor n\'est pas encore prête. Éteignez puis rallumez le contrôleur si cela persiste.';
	@override String get buddihexCompassCalibration => 'La boussole du rotor a échoué à sa vérification d\'étalonnage au démarrage du contrôleur. Éteignez puis rallumez le contrôleur pour la vérifier à nouveau.';
	@override String get buddihexFault => 'Le contrôleur du rotor signale un défaut de sa boussole.';
	@override String get buddihexTroubleshooting => 'Le contrôleur du rotor BuddiHex répond en Wi-Fi, sur le port UDP 4210 :\n\n- **Sur son propre réseau Wi-Fi**, celui qu\'il crée tant qu\'il n\'est pas configuré (nommé ESP- suivi de six lettres et chiffres), son adresse est 192.168.4.1. Rejoignez d\'abord ce réseau sur cet appareil.\n- **Sur votre Wi-Fi**, une fois que vous l\'avez saisi sur la page web du contrôleur, utilisez l\'adresse que votre routeur lui a attribuée : sa liste d\'appareils désigne le contrôleur par ESP- et les mêmes six lettres et chiffres.\n- **Étalonnez son azimut après chaque mise sous tension** : pointez l\'antenne vers le nord géographique, puis appuyez sur Calibrate North sur la page web du contrôleur. Il oublie l\'étalonnage quand il est éteint, et indique jusque-là l\'azimut magnétique de la boussole.\n- **Sur un Mac, un iPhone ou un iPad**, Ham2K Power Logger a besoin de l\'accès au réseau local (Réglages → Confidentialité et sécurité → Réseau local).';
	@override String rotctldRefused({required Object code}) => 'rotctld a refusé la commande (erreur Hamlib ${code}).';
	@override String rotctldReadFailed({required Object code}) => 'rotctld n\'a pas pu lire où pointe le rotor (erreur Hamlib ${code}).';
	@override String rotctldPastLimits({required Object code}) => 'rotctld a refusé cet azimut, car il dépasse les limites du rotor (erreur Hamlib ${code}). Vérifiez les limites avec lesquelles rotctld a été lancé.';
	@override String rotctldTimedOut({required Object code}) => 'rotctld n\'a reçu aucune réponse du rotor (erreur Hamlib ${code}). Vérifiez la connexion du rotor à l\'ordinateur qui exécute rotctld.';
	@override String get rotctldUnreadable => 'Quelque chose répond sur ce port, mais pas comme le fait rotctld. Vérifiez l\'hôte et le port.';
	@override String get rotctldTroubleshooting => 'La connexion se fait avec un **démon rotctld que vous exécutez vous-même**, et non directement avec le rotor — le backend de Hamlib communique avec le contrôleur et prend en charge la plupart d\'entre eux.\n\n- **Le démon doit déjà être en cours d\'exécution**, par exemple `rotctld -m 601 -r /dev/ttyUSB0` pour un GS-232A. Trouvez le numéro de modèle de votre contrôleur avec `rotctl -l`.\n- **Depuis une autre machine**, autorisez le port 4533 dans le pare-feu de cette machine. rotctld écoute sur toutes les adresses, sauf s\'il est lancé avec `-T`.\n- **Le port** est 4533, sauf si vous avez lancé le démon avec `-t`.\n- **PstRotator** répond aussi, avec **Gpredict** sélectionné comme tracker et Tracking activé.\n- Les rotations ne vont pas au-delà des limites imposées par rotctld, qu\'il indique lui-même — définissez-les avec `-C min_az=…,max_az=…` au démarrage. Les décalages réglés ici servent pour un contrôleur dont le zéro n\'est pas le nord géographique.';
	@override String connectionRouted({required Object port, required Object antenna}) => '${port} : ${antenna}';
	@override String connectionDevices({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} appareil',
		other: '${count} appareils',
	);
	@override String gpsFix({required Object grid, required Object satellites}) => '${grid} · ${satellites}';
	@override String get gpsSearching => 'Recherche de satellites';
	@override String gpsSearchingWith({required Object satellites}) => 'Recherche · ${satellites}';
	@override String gpsSatellites({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} satellite',
		other: '${count} satellites',
	);
	@override String get everywareUser => 'Utilisateur';
	@override String get everywareUserDescription => 'Seulement si le serveur demande des identifiants. Sinon, laissez ce champ vide.';
	@override String get everywarePassword => 'Mot de passe';
	@override String get everywareNeedsLogin => 'Ce serveur demande un utilisateur et un mot de passe.';
	@override String get everywareLoginRefused => 'Le serveur a refusé cet utilisateur et ce mot de passe.';
	@override String get everywareServerOffline => 'Connectez d\'abord son serveur Everyware.';
	@override String get everywareRotorUnreachable => 'Le serveur n\'arrive pas à joindre le contrôleur de ce rotor.';
	@override String get everywareDeviceGone => 'Le serveur n\'a plus cet appareil.';
	@override String get everywareNoDirectionOpen => 'Toutes les directions sont verrouillées par un autre commutateur.';
	@override String everywarePositionLocked({required Object position}) => 'La position ${position} est verrouillée par un autre commutateur.';
	@override String get everywareDevicesHeader => 'Appareils';
	@override String get everywareDevicesDescription => 'Chaque appareil activé devient un matériel à part entière, dans cette liste et dans tous les panneaux. Le désactiver le retire.';
	@override String get everywareDevicesDisconnected => 'Connectez-vous pour voir les rotors et les commutateurs de ce serveur.';
	@override String get everywareDevicesLastSeen => 'Non connecté : voici ce que le serveur avait lors de la dernière connexion.';
	@override String get everywareKindRotor => 'Rotor';
	@override String get everywareKindSwitch => 'Commutateur';
	@override String get everywareKindMap => 'Commutateur directionnel';
	@override String get everywareKindBand => 'Commutateur de bandes';
	@override String get everywareKindBank => 'Banc de commutateurs marche/arrêt, pas encore pris en charge';
	@override String get everywareKindStack => 'Stack, pas encore pris en charge';
	@override String get everywareFollowHeader => 'Commutation automatique';
	@override String get everywareFollowRadio => 'Radio suivie';
	@override String get everywareFollowRadioA => 'Radio A';
	@override String get everywareFollowRadioB => 'Radio B (SO2R)';
	@override String get everywareFollowBand => 'Suivre la bande de la radio';
	@override String get everywareFollowBandDescription => 'Choisit la position couvrant la fréquence de la radio principale chaque fois qu\'elle change. Les autres personnes qui partagent la station voient aussi la commutation.';
	@override String get everywareFollowBearing => 'Pointer vers la station en cours de contact';
	@override String get everywareFollowBearingDescription => 'Choisit la direction la plus proche de la station du champ indicatif chaque fois qu\'elle change. Les autres personnes qui partagent la station voient aussi la commutation.';
	@override String get everywareTroubleshooting => 'Ceci se connecte à un **serveur GH Everyware**, le programme qui partage sur le réseau les rotors et commutateurs Green Heron d\'une station.\n\n- **Le port** est 17220, sauf si le serveur a été configuré sur un autre. Depuis l\'extérieur du réseau de la station, le routeur doit rediriger ce port vers l\'ordinateur du serveur.\n- **Utilisateur et mot de passe** uniquement lorsque l\'authentification des utilisateurs est activée sur le serveur. Sinon, laissez les deux vides.\n- **Le serveur accepte un nombre limité de clients**, quatre sauf réglage contraire. Lorsqu\'il est plein, fermez un autre client et reconnectez-vous.\n- Une fois connecté, cochez les rotors et commutateurs voulus sous **Appareils**. Chacun devient un matériel à part entière, dans cette liste et dans chaque panneau.\n- **D\'autres opérateurs peuvent partager la station.** Tourner un rotor ou commuter une antenne ici le fait pour tout le monde.';
	@override String get pstRotatorTroubleshooting => 'PstRotator ne répond qu\'une fois configuré pour cela, et reste totalement muet sinon :\n\n- **Activez UDP Control** dans le menu Setup de PstRotator.\n- **Faites correspondre le port** : Communication → UDP Control Port, 12000 sauf modification. PstRotator répond sur le port suivant (12001), qui doit être libre sur cet appareil.\n- **Connectez PstRotator à son contrôleur.** Tant que ce n\'est pas fait, il ne répond rien en UDP.\n- **Autorisez-le dans le pare-feu** du PC qui exécute PstRotator, et sur cet appareil, qui écoute les réponses.\n- **Sur un Mac, un iPhone ou un iPad**, Ham2K Power Logger a besoin de l\'accès au réseau local (Réglages → Confidentialité et sécurité → Réseau local).';
	@override String rotatorCurrentStateHeader({required Object position}) => 'État actuel : ${position}';
	@override String get rotatorDisconnected => 'déconnecté';
	@override String rotatorAzimuthReading({required Object degrees}) => '${degrees}° d\'azimut';
	@override String rotatorAzimuthReadingShort({required Object degrees}) => '${degrees}° az';
	@override String rotatorElevationReading({required Object degrees}) => '${degrees}° d\'élévation';
	@override String rotatorElevationReadingShort({required Object degrees}) => '${degrees}° él';
	@override String get rotatorNoReading => 'En attente de la position transmise par le contrôleur…';
	@override String get rotatorNotResponding => 'ne répond pas';
	@override String rotatorHeldAtLimit({required Object heading}) => 'Rotation vers ${heading}, aussi loin que le permettent les limites de ce rotor';
	@override String get rotatorTargetAzimuth => 'Tourner vers l\'azimut';
	@override String get rotatorTargetAzimuthShort => 'Tourner vers az';
	@override String get rotatorTargetElevation => 'Tourner vers l\'élévation';
	@override String get rotatorTargetElevationShort => 'Tourner vers él';
	@override String get rotatorAzimuthInvalid => 'Doit être entre 0 et 360';
	@override String get rotatorElevationInvalid => 'Doit être entre 0 et 180';
	@override String get rotatorTurn => 'Tourner';
	@override String get rotatorStop => 'Arrêter';
	@override String get amplifierDisconnected => 'Déconnecté';
	@override String get amplifierOperate => 'En service';
	@override String get amplifierStandby => 'En veille';
	@override String amplifierAntenna({required Object port}) => 'Ant ${port}';
	@override String get amplifierLevelLow => 'Bas';
	@override String get amplifierLevelMid => 'Moyen';
	@override String get amplifierLevelHigh => 'Haut';
	@override String amplifierOnAir({required Object watts, required Object swr}) => '${watts} W, ROS ${swr}';
	@override String amplifierTemperature({required Object degrees}) => '${degrees}°';
	@override String get amplifierNoBand => 'aucune bande';
	@override String amplifierAlarmLine({required Object alarm}) => 'Alarme : ${alarm}';
	@override String amplifierModelLine({required Object model, required Object reading}) => '${model} : ${reading}';
	@override String get amplifierOff => 'Éteint, ou ne répond pas';
	@override String get amplifierWaiting => 'En attente des données de l\'amplificateur…';
	@override String get amplifierHeldOn => 'Maintenu allumé par cet ordinateur. Son propre interrupteur ne peut pas l\'éteindre tant que cela dure : utilisez Éteindre.';
	@override String get amplifierKeyOperate => 'En service';
	@override String get amplifierKeyStandby => 'En veille';
	@override String get amplifierKeyTune => 'Accorder';
	@override String get amplifierKeyAntenna => 'Antenne';
	@override String get amplifierKeyInput => 'Entrée';
	@override String get amplifierKeyLevel => 'Niveau de puissance';
	@override String get amplifierKeyBandDown => 'Bande inférieure';
	@override String get amplifierKeyBandUp => 'Bande supérieure';
	@override String get amplifierPowerOn => 'Allumer';
	@override String get amplifierPowerOff => 'Éteindre';
	@override String get amplifierPowerUnsupported => 'Cette connexion ne peut pas allumer l\'amplificateur. Il faut pour cela la ligne DTR du port propre à l\'amplificateur, sur un ordinateur.';
	@override String get amplifierPowerFailed => 'Le port a refusé de changer sa ligne DTR.';
	@override String get amplifierPowerDisconnected => 'Non connecté, donc rien n\'a été envoyé à l\'amplificateur.';
	@override late final _Translations$settings$station$amplifierWarnings$fr amplifierWarnings = _Translations$settings$station$amplifierWarnings$fr._(_root);
	@override late final _Translations$settings$station$amplifierAlarms$fr amplifierAlarms = _Translations$settings$station$amplifierAlarms$fr._(_root);
	@override String get configUnreadable => 'Les paramètres enregistrés de cette radio n\'ont pas pu être lus. Ouvrez ses paramètres et entrez-les à nouveau, ou supprimez-la puis ajoutez-la de nouveau.';
	@override String get serialUnavailableHere => 'Les ports série ne sont pas disponibles sur iPhone ou iPad. Connectez cette radio en Bluetooth ou par le réseau.';
	@override String get transportUnavailableHere => 'La connexion de cette radio n\'est pas disponible sur cet appareil.';
	@override String get autoConnectHeld => 'Cette application a cessé de répondre la dernière fois qu\'elle s\'est connectée à cette radio ; elle ne s\'est donc pas connectée d\'elle-même cette fois. Appuyez sur Connecter pour réessayer.';
}

// Path: settings.offlineData
class _Translations$settings$offlineData$fr extends Translations$settings$offlineData$en {
	_Translations$settings$offlineData$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Données hors ligne';
	@override String get noFiles => 'Aucun fichier de données';
	@override String get noFilesDescription => 'Activez des extensions d\'activité ou de recherche pour télécharger ici leurs données hors ligne.';
	@override String get refresh => 'Rafraîchir';
	@override String get refreshing => 'Rafraîchissement…';
	@override String get updateAll => 'Tout mettre à jour';
	@override String get updatingAll => 'Mise à jour de tous les fichiers de données…';
	@override String get neverDownloaded => 'Jamais téléchargé';
	@override String get updatedJustNow => 'Mis à jour à l\'instant';
	@override String updatedDaysAgo({required Object days}) => 'Mis à jour il y a ${days}j';
	@override String updatedDaysHoursAgo({required Object days, required Object hours}) => 'Mis à jour il y a ${days}j ${hours}h';
	@override String updatedHoursAgo({required Object hours}) => 'Mis à jour il y a ${hours}h';
	@override String updatedHoursMinutesAgo({required Object hours, required Object minutes}) => 'Mis à jour il y a ${hours}h ${minutes}min';
	@override String updatedMinutesAgo({required Object minutes}) => 'Mis à jour il y a ${minutes} min';
	@override String lastDownloadRefused({required Object imported, required Object existing}) => 'Le dernier téléchargement ne contenait que ${imported} enregistrements sur ${existing} et n\'a pas été utilisé. Rafraîchissez pour l\'accepter.';
	@override String get extensionsSection => 'Extensions';
}

// Path: settings.profiles
class _Translations$settings$profiles$fr extends Translations$settings$profiles$en {
	_Translations$settings$profiles$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get notSet => 'Non défini';
	@override String get personalInfo => 'Infos personnelles';
	@override String get personalInfoNote => 'Ces infos peuvent être incluses dans les journaux générés lorsque c\'est utile pour les soumissions';
	@override String get name => 'Nom';
	@override String get email => 'E-mail';
	@override String get club => 'Club';
	@override String get arrlSection => 'Section ARRL';
	@override String get racSection => 'Section RAC';
	@override String get section => 'Section';
}

// Path: settings.search
class _Translations$settings$search$fr extends Translations$settings$search$en {
	_Translations$settings$search$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get clear => 'Effacer';
	@override String get hint => 'Rechercher dans les préférences';
}

// Path: settings.developer
class _Translations$settings$developer$fr extends Translations$settings$developer$en {
	_Translations$settings$developer$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get developerModeDescription => 'Activer les avertissements développeur, les journaux de débogage et les outils.';
	@override String get experiments => 'Expériences';
	@override String get showIdleMetrics => 'Afficher les mesures d\'inactivité';
	@override String get showIdleMetricsDescription => 'Afficher dans la barre d\'état le taux d\'inactivité du moteur d\'extensions sur la dernière seconde. Appuyez dessus pour les moyennes sur 10 et 60 secondes.';
	@override String idleMetricsReadout({required Object percent}) => '${percent}% inactif';
	@override String get idleMetricsAverages => 'Moy. inactivité :';
	@override String idleMetricsWindow({required Object seconds, required Object percent}) => '${seconds}s ${percent}%';
	@override String experimentsEnabled({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} activée',
		other: '${count} activées',
	);
	@override String get patchTrack => 'Piste des correctifs';
	@override String get patchTrackDescription => 'L\'anneau de correctifs à distance que suit cet appareil. Les anneaux plus aventureux reçoivent les corrections plus tôt, mais moins testées. Les correctifs s\'appliquent au prochain redémarrage.';
	@override String get trackStable => 'Stable';
	@override String get trackUnstable => 'Instable';
	@override String get trackBleeding => 'À la pointe';
	@override String checkingTrack({required Object track}) => 'Recherche d\'un correctif sur « ${track} »…';
	@override String get patchDownloaded => 'Correctif téléchargé — redémarrez l\'application pour l\'appliquer.';
	@override String noNewPatch({required Object track}) => 'Aucun nouveau correctif sur « ${track} ».';
	@override String get noPatchInstalled => 'Aucun correctif installé — exécution du binaire de la version publiée.';
	@override String runningPatch({required Object patch}) => 'Correctif n°${patch} en cours d\'exécution.';
	@override String get deepLinks => 'Liens profonds';
	@override String get registerUrlSchemes => 'Enregistrer les schémas d\'URL';
	@override String get registerUrlSchemesDescription => 'Permettre aux liens com.ham2k:// d\'ouvrir cette copie de l\'application';
	@override String get registerUrlSchemesDone => 'Cette copie ouvre maintenant les liens com.ham2k://';
	@override String registerUrlSchemesFailed({required Object error}) => 'Impossible d\'enregistrer : ${error}';
	@override String get diagnostics => 'Diagnostics';
	@override String get importExport => 'Import / Export';
	@override String get systemInformation => 'Informations sur le système';
	@override String get appVersion => 'Version de l\'application';
	@override String get dataFolder => 'Dossier de données';
	@override String get worktree => 'Worktree';
	@override String get launchedAt => 'Démarrage';
	@override String get loading => '(chargement…)';
	@override String get panelLoadFailed => 'Impossible de charger ce panneau de paramètres.';
	@override String get extDevServer => 'Serveur de développement d\'extensions';
	@override String get extensionSettings => 'Paramètres des extensions';
	@override String get extDevServerDescription => 'Charger les extensions depuis un serveur de développement sur votre réseau, et les recharger à chaque enregistrement.';
	@override String get extDevServerAddress => 'Adresse du serveur';
	@override String get extDevServerHint => '192.168.1.20:8787';
	@override String get extDevServerConnect => 'Connecter';
	@override String get extDevServerDisconnect => 'Déconnecter';
	@override String get extDevServerConnecting => 'Connexion…';
	@override String extDevServerConnected({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} extension servie : ${keys}',
		other: '${count} extensions servies : ${keys}',
	);
	@override String get extDevServerDisconnected => 'Non connecté';
	@override String extDevServerLastReload({required Object key, required Object time}) => 'Dernier rechargement : ${key} à ${time}';
	@override String extDevServerBuildErrors({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} extension ne compile pas',
		other: '${count} extensions ne compilent pas',
	);
	@override String extDevServerRefused({required Object reasons}) => 'Non chargé depuis le serveur : ${reasons}';
	@override String get extDevLink => 'Outils de développement sur cet ordinateur';
	@override String extDevLinkListening({required Object port}) => 'h2kext-dev, exécuté dans le dossier d\'une extension, demande ici à la charger (port ${port}).';
	@override String get extDevLinkStarting => 'Préparation de l\'écoute des outils de développement…';
	@override String extDevLinkUnavailable({required Object ports}) => 'Les outils de développement ne peuvent pas joindre cette application : les ports ${ports} sont tous occupés.';
	@override String extDevLinkPortTaken({required Object port}) => 'Les outils de développement ne peuvent pas joindre cette application : le port ${port} est occupé.';
	@override String extDevLinkFailed({required Object error}) => 'Les outils de développement ne peuvent pas joindre cette application : ${error}';
	@override String extDevLinkConnection({required Object tool, required Object keys}) => '${tool} : ${keys}';
	@override String extDevLinkTitle({required Object tool}) => 'Exécuter une extension depuis ${tool} ?';
	@override String extDevLinkBody({required Object tool, required Object keys, required Object dir}) => '${tool} demande à charger ${keys} depuis ${dir}, avec rechargement à chaque enregistrement.';
	@override String get extDevLinkWarning => 'L\'extension s\'exécute jusqu\'à la fermeture de l\'application, avec tout ce qu\'une extension installée peut faire. Ne l\'autorisez que si vous l\'avez lancé vous-même.';
	@override String get extDevLinkAllow => 'Autoriser';
	@override String get extDevLinkDeny => 'Ne pas autoriser';
	@override String get catalog => 'Catalogue d\'extensions';
	@override String get catalogSearchTracks => 'Pistes de recherche du catalogue';
	@override String get catalogSearchStable => 'Stable uniquement';
	@override String get catalogSearchUnstable => 'Instable ou mieux';
	@override String get catalogSearchBleeding => 'À la pointe ou mieux';
}

// Path: settings.about
class _Translations$settings$about$fr extends Translations$settings$about$en {
	_Translations$settings$about$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get notices => 'Notifications et messages';
	@override String get noticesDescription => 'Annonces et messages d\'état';
	@override String get releaseNotes => 'Notes de version';
	@override String get copiedVersion => 'Détails de la version copiés dans le presse-papiers';
	@override String get credits => 'Crédits';
	@override String get creditsDescription => 'Les personnes qui font cette application';
}

// Path: settings.credits
class _Translations$settings$credits$fr extends Translations$settings$credits$en {
	_Translations$settings$credits$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Crédits';
	@override String createdBy({required Object callsign}) => 'Créé par ${callsign}';
	@override String openSource({required Object app}) => '${app} est Open Source';
	@override String get checkOutCode => 'Consultez le code et contribuez sur GitHub !';
	@override String get teamPoLo => 'Équipe PoLo';
	@override String get creator => 'Créateur & Développeur Principal';
	@override String get developer => 'Développeur';
	@override String get leadSupport => 'Support principal et documentation';
	@override String get moreContributors => 'Plus de contributeurs';
	@override String codeContributor({required Object contributions}) => 'Contributeur de code : ${contributions}';
	@override String get documentation => 'Documentation';
}

// Path: settings.panels
class _Translations$settings$panels$fr extends Translations$settings$panels$en {
	_Translations$settings$panels$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get settings => 'Préférences de l\'application';
	@override String get settingsDescription => 'Faites fonctionner l\'application comme vous le souhaitez';
	@override String get commonSettings => 'Préférences courantes';
	@override String get syncDescription => 'Sauvegardez et synchronisez vos journaux entre vos appareils';
	@override String get accountsDescription => 'Identifiants de services, données hors ligne, et plus encore';
	@override String get extensions => 'Extensions et fonctionnalités';
	@override String get extensionsDescription => 'Activités, concours, panneaux du tableau de bord et autres fonctionnalités';
	@override String get profilesDescription => 'Indicatif de l\'opérateur et profil de la station';
	@override String get stationProfiles => 'Profils de station';
	@override String get developerSettings => 'Paramètres développeur';
	@override String get developerSettingsDescription => 'Outils de débogage et de développement';
	@override String get about => 'À propos';
	@override String get aboutDescription => 'Version, crédits et informations légales';
	@override String get unavailableTitle => 'Certains paramètres sont indisponibles';
	@override String get unavailableText => 'Le moteur d\'extensions n\'a pas pu démarrer : les paramètres fournis par les extensions sont donc absents.';
	@override String get station => 'Configuration de la station';
	@override String get stationDescription => 'Pilotage CAT et autres options';
	@override String get peers => 'Autres appareils';
	@override String get peersDescription => 'Se connecter à d\'autres appareils à proximité';
}

// Path: settings.gridPrecisionOpts
class _Translations$settings$gridPrecisionOpts$fr extends Translations$settings$gridPrecisionOpts$en {
	_Translations$settings$gridPrecisionOpts$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get six => '6 chiffres (FN31pr)';
	@override String get eight => '8 chiffres (FN31pr55)';
}

// Path: settings.gridPrecisionDescription
class _Translations$settings$gridPrecisionDescription$fr extends Translations$settings$gridPrecisionDescription$en {
	_Translations$settings$gridPrecisionDescription$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get six => '6 chiffres';
	@override String get eight => '8 chiffres';
}

// Path: settings.systemLists
class _Translations$settings$systemLists$fr extends Translations$settings$systemLists$en {
	_Translations$settings$systemLists$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get currentRadio => 'Radio actuelle';
	@override String radioForPosition({required Object position}) => 'Radio de la position ${position}';
	@override String get currentRadioPhrase => 'la radio principale configurée';
	@override String radioForPositionPhrase({required Object position}) => 'la radio sélectionnée pour la position ${position}';
}

// Path: themes.modeFixed
class _Translations$themes$modeFixed$fr extends Translations$themes$modeFixed$en {
	_Translations$themes$modeFixed$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get light => 'Ce thème est toujours en mode clair';
	@override String get dark => 'Ce thème est toujours en mode sombre';
}

// Path: keyboardShortcuts.sets
class _Translations$keyboardShortcuts$sets$fr extends Translations$keyboardShortcuts$sets$en {
	_Translations$keyboardShortcuts$sets$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get label => 'Jeu de raccourcis';
	@override String get title => 'Jeux de raccourcis clavier';
	@override String get manage => 'Gérer les jeux de raccourcis…';
	@override String get appDefaults => 'Raccourcis par défaut';
	@override String get carriedName => 'Mes raccourcis';
	@override String get appDefaultsLocked => 'Les Raccourcis par défaut sont les touches propres à l\'application. Pour les modifier, dupliquez Raccourcis par défaut dans Gérer les jeux de raccourcis… et utilisez la copie.';
	@override String get fileLabel => 'Raccourcis clavier Ham2K';
	@override String get fileStem => 'Raccourcis clavier';
}

// Path: keyboardShortcuts.command
class _Translations$keyboardShortcuts$command$fr extends Translations$keyboardShortcuts$command$en {
	_Translations$keyboardShortcuts$command$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get commandDialog => 'Ouvrir la boîte de dialogue de commandes';
	@override String get toggleTheme => 'Basculer entre clair et sombre';
	@override String get toggleLanguage => 'Basculer entre anglais et espagnol';
	@override String get fontScaleUp => 'Texte plus grand';
	@override String get fontScaleDown => 'Texte plus petit';
	@override String get fontScaleReset => 'Taille de texte normale';
	@override String get densityLooser => 'Disposition plus aérée';
	@override String get densityDenser => 'Disposition plus dense';
	@override String get densityAuto => 'Densité de disposition automatique';
	@override String get find => 'Rechercher dans le journal';
	@override String keyerMessage({required Object n}) => 'Envoyer le message ${n}';
	@override String get keyboardMode => 'Activer ou désactiver le mode clavier';
	@override String get stopKeying => 'Arrêter l\'envoi';
	@override String get toggleStyle => 'Basculer entre Run et S&P';
	@override String get ptt => 'Passer en émission (PTT)';
	@override String get so2rStereo => 'SO2R : écouter les deux radios, ou seulement celle qui a le focus';
	@override String get wipe => 'Effacer le contact en cours de saisie';
	@override String get nextSuggestion => 'Indicatif suggéré suivant';
	@override String get previousSuggestion => 'Indicatif suggéré précédent';
	@override String get vfoFineUp => 'Monter le VFO d\'un pas fin';
	@override String get vfoFineDown => 'Descendre le VFO d\'un pas fin';
	@override String get vfoCoarseUp => 'Monter le VFO d\'un pas large';
	@override String get vfoCoarseDown => 'Descendre le VFO d\'un pas large';
	@override String get spotsNext => 'Spot suivant en montant dans la bande';
	@override String get spotsPrevious => 'Spot suivant en descendant dans la bande';
	@override String get spotsNextMult => 'Nouveau multiplicateur suivant en montant dans la bande';
	@override String get spotsPreviousMult => 'Nouveau multiplicateur suivant en descendant dans la bande';
}

// Path: keyboardShortcuts.fixed
class _Translations$keyboardShortcuts$fixed$fr extends Translations$keyboardShortcuts$fixed$en {
	_Translations$keyboardShortcuts$fixed$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get callsign => 'Saisie des indicatifs';
	@override String get escape => 'Arrêter l\'envoi, revenir d\'une étape, ou fermer';
	@override String get enter => 'Enregistrer le contact';
	@override String get space => 'Champ suivant';
	@override String get tab => 'Champ suivant ou précédent';
	@override String get arrows => 'Se déplacer entre les champs, les contrôles et le journal';
	@override String get walk => 'Parcourir le journal page par page, ou aller à ses extrémités';
	@override String get undo => 'Annuler un effacement ou une suppression';
}

// Path: keyboardShortcuts.editor
class _Translations$keyboardShortcuts$editor$fr extends Translations$keyboardShortcuts$editor$en {
	_Translations$keyboardShortcuts$editor$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get addShortcut => 'Ajouter un raccourci';
	@override String get listening => 'Appuyez sur les touches du raccourci…';
	@override String get listeningHint => 'Échap arrête l\'écoute';
	@override String get addMidi => 'Ajouter un contrôle MIDI';
	@override String get listeningMidi => 'Appuyez sur un bouton de votre contrôleur MIDI…';
	@override String get midiNoController => 'Aucun contrôleur MIDI n\'est connecté. Ajoutez-en un dans Configuration de la station.';
	@override String midiMappedInController({required Object controller}) => 'Ce contrôle est assigné dans les paramètres propres à ${controller}, qui l\'emportent sur un raccourci.';
	@override String get midiAlready => 'Ce contrôle est déjà ici.';
	@override String midiMoves({required Object command}) => 'Il déclenchait ${command} ; l\'enregistrement le déplace ici.';
	@override String midiCap({required Object control}) => 'MIDI ${control}';
	@override String get add => 'Ajouter';
	@override String refusedFixed({required Object keys}) => '${keys} appartient aux champs de saisie ou à une boîte de dialogue, et ne peut pas être modifié.';
	@override String refusedCallsign({required Object keys}) => '${keys} sert à taper les indicatifs. Maintenez Cmd, Ctrl ou Alt en même temps.';
	@override String reserved({required Object keys}) => 'Le système peut intercepter ${keys} avant que l\'application ne le voie.';
	@override String callField({required Object keys}) => '${keys} se tape aussi dans le champ indicatif, pour les commandes d\'heure et les balises de bande. Une fois associé, le raccourci l\'emporte dans ce champ.';
	@override String already({required Object keys}) => '${keys} est déjà l\'une des touches de cette commande.';
	@override String takeIt({required Object keys, required Object command}) => 'Prendre ${keys} à « ${command} »';
	@override String get resetDefault => 'Réinitialiser à la valeur par défaut';
	@override String get remove => 'Supprimer';
	@override String get commandLabel => 'Commande';
	@override String get commandHint => 'Entrez une commande valide, ou plusieurs commandes séparées par « ; »';
	@override String get removeCommand => 'Supprimer la commande';
	@override String commandUnknown({required Object text}) => 'Aucune commande ne reconnaît « ${text} »';
	@override String get noShortcuts => 'Pas encore de touche';
}

// Path: keyboardShortcuts.file
class _Translations$keyboardShortcuts$file$fr extends Translations$keyboardShortcuts$file$en {
	_Translations$keyboardShortcuts$file$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get importTitle => 'Importer des raccourcis';
	@override String writtenOn({required Object platform}) => 'Écrit sur ${platform}.';
	@override String get writtenOnUnknown => 'Le fichier n\'indique pas sur quel clavier il a été écrit.';
	@override String get translate => 'À quoi doit correspondre chacune de ces touches sur ce clavier ?';
	@override String get leaveOut => 'Laisser ces raccourcis de côté';
	@override String unknown({required Object commands}) => 'Inconnues dans cette version, donc laissées de côté : ${commands}';
	@override String unreadableChords({required Object chords}) => 'Ce ne sont pas des raccourcis, donc laissés de côté : ${chords}';
	@override String refusedChords({required Object chords}) => 'Touches que l\'application garde pour elle, donc laissées de côté : ${chords}';
	@override String conflicts({required Object keys}) => 'Associées à plusieurs commandes après l\'import : ${keys}';
	@override String get importAction => 'Importer';
}

// Path: keyboardShortcuts.modifier
class _Translations$keyboardShortcuts$modifier$fr extends Translations$keyboardShortcuts$modifier$en {
	_Translations$keyboardShortcuts$modifier$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get cmd => '⌘ Commande';
	@override String get ctrl => 'Ctrl';
	@override String get meta => 'Windows / Super';
}

// Path: keyboardShortcuts.platform
class _Translations$keyboardShortcuts$platform$fr extends Translations$keyboardShortcuts$platform$en {
	_Translations$keyboardShortcuts$platform$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get macos => 'macOS';
	@override String get ios => 'iPadOS';
	@override String get windows => 'Windows';
	@override String get linux => 'Linux';
	@override String get android => 'Android';
}

// Path: sharedOperations.proposed
class _Translations$sharedOperations$proposed$fr extends Translations$sharedOperations$proposed$en {
	_Translations$sharedOperations$proposed$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String kept({required Object title}) => 'Des membres ont conservé ${title} pendant l\'absence de vos appareils';
	@override String get keptAny => 'Des membres ont conservé l\'une de vos opérations partagées pendant l\'absence de vos appareils';
	@override String get review => 'Examiner';
	@override String get title => 'Ce que les membres ont conservé';
	@override String get body => 'Pendant l\'absence de vos appareils, les appareils des membres ont conservé cette opération partagée. Acceptez pour l\'ajouter à vos journaux avec tout ce qu\'ils ont conservé.';
	@override String station({required Object call}) => 'Station : ${call}';
	@override String qsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${count} contact',
		other: '${count} contacts',
	);
	@override String members({required Object calls}) => 'Conservée par ${calls}';
	@override String get accept => 'Accepter';
	@override String get unreadable => 'Impossible de lire ce que les membres ont conservé. Veuillez réessayer plus tard';
	@override String get gone => 'Plus rien n\'est en attente pour cette opération';
	@override String get notTaken => 'Impossible d\'ajouter cette opération à vos journaux';
	@override String get noRecord => 'Les membres ont conservé des contacts, mais pas l\'opération elle-même. Réessayez une fois qu\'ils auront synchronisé';
}

// Path: sharedOperations.ended
class _Translations$sharedOperations$ended$fr extends Translations$sharedOperations$ended$en {
	_Translations$sharedOperations$ended$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String offer({required Object title}) => '${title} a pris fin. Conserver une copie dans vos journaux ?';
	@override String get offerAny => 'Une opération partagée a pris fin. Conserver une copie dans vos journaux ?';
	@override String get keep => 'Conserver une copie';
	@override String get noThanks => 'Non merci';
	@override String notKept({required Object title}) => 'Impossible de conserver ${title} en copie. Réessayer ?';
	@override String get untitled => 'une opération partagée';
	@override String purgedEnded({required Object title}) => 'Cet appareil a supprimé ${title} : son partage a pris fin';
	@override String purgedRemoved({required Object title}) => 'Cet appareil a supprimé ${title} : vous en avez été retiré';
	@override String purgedLeft({required Object title}) => 'Cet appareil a supprimé ${title} : vous l\'avez quittée';
}

// Path: sharedOperations.refused
class _Translations$sharedOperations$refused$fr extends Translations$sharedOperations$refused$en {
	_Translations$sharedOperations$refused$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Modification non enregistrée';
	@override String get sharingEnded => 'Cette opération partagée a pris fin. Vous pouvez encore la consulter, mais plus la modifier';
	@override String get notAdmitted => 'Cet appareil ne participe pas à cette opération partagée pour le moment, il ne peut donc pas la modifier';
	@override String get noMaker => 'La synchronisation doit être activée et connectée à votre compte pour enregistrer des contacts dans cette opération partagée';
	@override String get viewOnly => 'Vous pouvez consulter cette opération partagée, mais pas y enregistrer de contacts';
	@override String get notOwnContact => 'Dans cette opération partagée, vous ne pouvez modifier que les contacts enregistrés par cet appareil';
	@override String get needsManage => 'Seul le propriétaire ou un gestionnaire de cette opération partagée peut modifier cela';
	@override String get needsOwner => 'Seul le propriétaire de cette opération partagée peut modifier cela';
}

// Path: wrapped.footer
class _Translations$wrapped$footer$fr extends Translations$wrapped$footer$en {
	_Translations$wrapped$footer$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String whose({required Object call}) => '${call} —';
}

// Path: wrapped.intro
class _Translations$wrapped$intro$fr extends Translations$wrapped$intro$en {
	_Translations$wrapped$intro$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Votre année';
	@override String get onTheAir => 'sur l\'air';
	@override String counting({required Object percent}) => 'Réglage… ${percent}%';
	@override String get error => 'Impossible de lire votre journal';
	@override String notEnough({required Object count, required Object year}) => 'Wrapped a besoin de ${count} QSOs en ${year}';
	@override String get swipe => 'Balayez vers le haut pour déballer votre année !';
	@override String get swipeDesktop => 'Faites défiler vers le bas pour déballer votre année !';
}

// Path: wrapped.totals
class _Translations$wrapped$totals$fr extends Translations$wrapped$totals$en {
	_Translations$wrapped$totals$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Cette année, vous avez enregistré';
	@override String get qsos => 'QSOs';
	@override String operations({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'en ${fmtCount} opération',
		other: 'en ${fmtCount} opérations',
	);
	@override String days({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'sur ${fmtCount} jour',
		other: 'sur ${fmtCount} jours différents',
	);
	@override String hours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'en une heure sur l\'air',
		other: 'en ${fmtCount} heures sur l\'air',
	);
	@override String minutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'en une minute sur l\'air',
		other: 'en ${fmtCount} minutes sur l\'air',
	);
	@override String everyMinutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${fmtCount} minute',
		other: '${fmtCount} minutes',
	);
	@override String everyHours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${fmtCount} heure',
		other: '${fmtCount} heures',
	);
	@override String every({required Object every}) => 'Soit ${every} entre deux QSOs,';
	@override String get allYear => 'tout au long de l\'année.';
}

// Path: wrapped.bandsModes
class _Translations$wrapped$bandsModes$fr extends Translations$wrapped$bandsModes$en {
	_Translations$wrapped$bandsModes$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Votre port d\'attache sur le cadran était';
	@override String busiest({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${freq} · ${fmtCount} QSO',
		other: '${freq} · ${fmtCount} QSOs',
	);
	@override String cwLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${fmtCount} QSO en CW fait de vous',
		other: '${fmtCount} QSOs en CW font de vous',
	);
	@override String phoneLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${fmtCount} QSO en phonie fait de vous',
		other: '${fmtCount} QSOs en phonie font de vous',
	);
	@override String dataLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${fmtCount} QSO en numérique fait de vous',
		other: '${fmtCount} QSOs en numérique font de vous',
	);
	@override String get cwPersona => 'un fin connaisseur de la CW';
	@override String get phonePersona => 'une voix des ondes';
	@override String get dataPersona => 'un chuchoteur du numérique';
}

// Path: wrapped.activations
class _Translations$wrapped$activations$fr extends Translations$wrapped$activations$en {
	_Translations$wrapped$activations$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Vous êtes sorti activer';
	@override String countLine({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'en ${fmtCount} activation ${program} complète',
		other: 'en ${fmtCount} activations ${program} complètes',
	);
	@override String get favorite => 'Votre endroit préféré';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${fmtCount} activation',
		other: '${fmtCount} activations',
	);
}

// Path: wrapped.hunting
class _Translations$wrapped$hunting$fr extends Translations$wrapped$hunting$en {
	_Translations$wrapped$hunting$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'De l\'autre côté, vous avez chassé';
	@override String countLine({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'en ${fmtCount} QSO ${program}',
		other: 'en ${fmtCount} QSOs ${program}',
	);
	@override String get favorite => 'Là où vous reveniez sans cesse';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${fmtCount} QSO',
		other: '${fmtCount} QSOs',
	);
}

// Path: wrapped.programs
class _Translations$wrapped$programs$fr extends Translations$wrapped$programs$en {
	_Translations$wrapped$programs$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String pota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'parc',
		other: 'parcs',
	);
	@override String sota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'sommet',
		other: 'sommets',
	);
	@override String wwff({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'réserve naturelle',
		other: 'réserves naturelles',
	);
	@override String gma({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'sommet',
		other: 'sommets',
	);
	@override String wwbota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'bunker',
		other: 'bunkers',
	);
	@override String blha({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'phare',
		other: 'phares',
	);
	@override String ela({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'phare',
		other: 'phares',
	);
	@override String bca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'château',
		other: 'châteaux',
	);
	@override String eca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'château',
		other: 'châteaux',
	);
	@override String wca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'château',
		other: 'châteaux',
	);
	@override String llota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'lac',
		other: 'lacs',
	);
	@override String siota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'silo',
		other: 'silos',
	);
	@override String tota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'tour',
		other: 'tours',
	);
	@override String mota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'moulin',
		other: 'moulins',
	);
	@override String zlota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'lieu',
		other: 'lieux',
	);
	@override String pga({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'gmina',
		other: 'gminas',
	);
	@override String generic({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'référence',
		other: 'références',
	);
}

// Path: wrapped.people
class _Translations$wrapped$people$fr extends Translations$wrapped$people$en {
	_Translations$wrapped$people$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Vous avez contacté';
	@override String stations({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'station différente',
		other: 'stations différentes',
	);
	@override String once({required Object fmtCount}) => 'dont ${fmtCount} une seule fois';
	@override String get bestie => 'Votre meilleur ami sur l\'air';
	@override String together({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${fmtCount} QSO ensemble',
		other: '${fmtCount} QSOs ensemble',
	);
	@override String get regulars => 'Aussi parmi vos habitués';
	@override String qsos({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${fmtCount} QSO',
		other: '${fmtCount} QSOs',
	);
}

// Path: wrapped.dxcc
class _Translations$wrapped$dxcc$fr extends Translations$wrapped$dxcc$en {
	_Translations$wrapped$dxcc$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Vos signaux ont atteint';
	@override String entities({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'entité DXCC',
		other: 'entités DXCC',
	);
	@override String continents({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'sur ${fmtCount} continent',
		other: 'sur ${fmtCount} continents',
	);
	@override String newToLog({required Object fmtCount}) => 'Nouveautés dans votre journal : ${fmtCount}';
	@override String andMore({required Object fmtCount}) => 'et ${fmtCount} de plus';
	@override String get mostWorked => 'Les plus contactées';
}

// Path: wrapped.map
class _Translations$wrapped$map$fr extends Translations$wrapped$map$en {
	_Translations$wrapped$map$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Là où vos QSOs ont atterri';
	@override String gridSquares({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'carré de grille',
		other: 'carrés de grille',
	);
	@override String fields({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'dans ${fmtCount} champ Maidenhead',
		other: 'dans ${fmtCount} champs Maidenhead',
	);
	@override String ours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'et vous avez opéré depuis ${fmtCount} carré de grille',
		other: 'et vous avez opéré depuis ${fmtCount} carrés de grille',
	);
}

// Path: wrapped.distance
class _Translations$wrapped$distance$fr extends Translations$wrapped$distance$en {
	_Translations$wrapped$distance$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Vos signaux ont parcouru';
	@override String get km => 'kilomètres';
	@override String get miles => 'miles';
	@override String moon({required Object fmtCount}) => 'Soit ${fmtCount} fois le trajet jusqu\'à la Lune';
	@override String laps({required Object fmtCount}) => 'Soit ${fmtCount} fois le tour de la Terre';
	@override String partLap({required Object percent}) => 'Soit ${percent} % du tour de la Terre';
	@override String get longest => 'Votre QSO le plus lointain a atteint';
}

// Path: wrapped.time
class _Translations$wrapped$time$fr extends Translations$wrapped$time$en {
	_Translations$wrapped$time$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Vos horaires d\'opération disent';
	@override String get nightOwl => 'Oiseau de nuit';
	@override String get nightOwlLine => 'Les bandes sont meilleures à la nuit tombée';
	@override String get earlyBird => 'Patrouille de l\'aube';
	@override String get earlyBirdLine => 'Sur l\'air avant le petit-déjeuner';
	@override String get lunchBreak => 'Opérateur de la pause déjeuner';
	@override String get lunchBreakLine => 'Un sandwich dans une main, le micro dans l\'autre';
	@override String get weekendWarrior => 'Guerrier du week-end';
	@override String get weekendWarriorLine => 'Les samedis et les dimanches appartiennent à la radio';
	@override String get anytime => 'Opérateur à toute heure';
	@override String get anytimeLine => 'Toutes les heures sont bonnes pour la radio';
	@override String bestHour({required num count, required Object fmtCount, required Object date, required Object time}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Meilleure heure : ${fmtCount} QSO, le ${date} à ${time}',
		other: 'Meilleure heure : ${fmtCount} QSOs, le ${date} à ${time}',
	);
	@override String busiestDay({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Journée la plus chargée : ${date}, ${fmtCount} QSO',
		other: 'Journée la plus chargée : ${date}, ${fmtCount} QSOs',
	);
}

// Path: wrapped.endings
class _Translations$wrapped$endings$fr extends Translations$wrapped$endings$en {
	_Translations$wrapped$endings$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Vous avez contacté des indicatifs se terminant par';
	@override String get kickerAll => 'Des indicatifs se terminant par chaque lettre,';
	@override String get aToZ => 'de A à Z';
	@override String ofLetters({required Object total}) => 'des ${total} lettres';
	@override String get all => 'Toutes sans exception.';
	@override String missing({required Object letters}) => 'Encore manquantes : ${letters}';
	@override String missingCount({required Object fmtCount}) => 'Lettres restant à trouver : ${fmtCount}';
	@override String get nextYear => 'De quoi chasser l\'an prochain';
}

// Path: wrapped.support
class _Translations$wrapped$support$fr extends Translations$wrapped$support$en {
	_Translations$wrapped$support$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get weWantTo => 'Nous tenons à vous dire';
	@override String get thankYou => 'Merci';
	@override String get trusting => 'd\'avoir confié tous ces QSOs à Ham2K !';
	@override String isSupporter({required Object year}) => 'et merci d\'être un supporter ${year} !';
	@override String get moreHelp => 'Mais toute aide supplémentaire reste la bienvenue pour faire vivre ce projet.';
	@override String get isSubscriber => 'et merci d\'être abonné !';
	@override String badgeToo({required Object year}) => 'Vous voulez aussi le badge ${year} ?';
	@override String lastChance({required Object year}) => 'C\'est votre dernière chance d\'obtenir le badge ${year}';
	@override String get openSource => 'Cette application est gratuite et Open Source.';
	@override String get relyOnYou => 'Nous comptons sur le soutien d\'utilisateurs comme vous pour faire vivre ce projet !';
	@override String get sharingHelps => 'Pas aujourd\'hui ? Partager votre Wrapped nous aide aussi.';
	@override String become({required Object year}) => 'Devenir supporter ${year}';
	@override String get contributeMore => 'Contribuer davantage';
}

// Path: wrapped.notice
class _Translations$wrapped$notice$fr extends Translations$wrapped$notice$en {
	_Translations$wrapped$notice$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'C\'est l\'heure du bilan';
	@override String text({required Object year}) => 'de votre année ${year}';
	@override String get go => 'C\'est parti !';
}

// Path: wrapped.settingsRow
class _Translations$wrapped$settingsRow$fr extends Translations$wrapped$settingsRow$en {
	_Translations$wrapped$settingsRow$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => 'Wrapped ${year}';
	@override String get description => 'Votre année de radioamateur !';
}

// Path: home.logs.unreadable
class _Translations$home$logs$unreadable$fr extends Translations$home$logs$unreadable$en {
	_Translations$home$logs$unreadable$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String banner({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${n} QSO de ce journal n\'a pas pu être lu',
		other: '${n} QSOs de ce journal n\'ont pas pu être lus',
	);
	@override String exportRefused({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${n} QSO de ce journal n\'a pas pu être lu, et un export l\'omettrait',
		other: '${n} QSOs de ce journal n\'ont pas pu être lus, et un export les omettrait',
	);
	@override String get details => 'Détails…';
	@override String get title => 'QSOs illisibles';
	@override String get intro => 'Ces QSOs sont enregistrés sur cet appareil, mais leurs données sont endommagées, le journal les omet donc. Copiez les détails pour les joindre à une demande d\'assistance.';
	@override String notJson({required Object detail}) => 'JSON invalide : ${detail}';
	@override String notAnObject({required Object detail}) => 'Pas un enregistrement de QSO : les données sont du JSON ${detail}';
	@override String operation({required Object title}) => 'Opération : ${title}';
	@override String get unknownOperation => 'Opération introuvable sur cet appareil';
	@override String get operationLookupFailed => 'Impossible de rechercher l\'opération';
	@override String storedData({required Object count}) => 'Données enregistrées (${count} caractères)';
	@override String get copied => 'Détails copiés dans le presse-papiers';
	@override String get notCopied => 'Impossible de copier les détails';
}

// Path: home.logs.sheet
class _Translations$home$logs$sheet$fr extends Translations$home$logs$sheet$en {
	_Translations$home$logs$sheet$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get callsigns => 'Indicatifs de station';
	@override String get groupBy => 'Grouper par';
	@override String get period => 'Période';
}

// Path: home.logs.groupBy
class _Translations$home$logs$groupBy$fr extends Translations$home$logs$groupBy$en {
	_Translations$home$logs$groupBy$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get none => 'Sans regroupement';
	@override String get date => 'Date';
	@override String get dx => 'DX';
	@override String get unknownContinent => 'Continent inconnu';
	@override String get unknownEntity => 'Entité inconnue';
	@override String get unknownDate => 'Sans date';
}

// Path: home.logs.period
class _Translations$home$logs$period$fr extends Translations$home$logs$period$en {
	_Translations$home$logs$period$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get thisMonth => 'Ce mois-ci';
	@override String get last3Months => '3 derniers mois';
	@override String get thisYear => 'Cette année';
	@override String get lastYear => 'L\'année dernière';
	@override String get allTime => 'Depuis toujours';
	@override String get custom => 'Période personnalisée';
}

// Path: home.logs.periodTitle
class _Translations$home$logs$periodTitle$fr extends Translations$home$logs$periodTitle$en {
	_Translations$home$logs$periodTitle$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String inSpan({required Object span}) => 'en ${span}';
	@override String get custom => 'Période personnalisée';
}

// Path: home.logs.columns
class _Translations$home$logs$columns$fr extends Translations$home$logs$columns$en {
	_Translations$home$logs$columns$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get date => 'Date';
	@override String get time => 'Heure';
	@override String get freq => 'Fréquence';
	@override String get mode => 'Mode';
	@override String get call => 'Indicatif';
	@override String get name => 'Nom';
	@override String get station => 'Station';
	@override String get band => 'Bande';
	@override String get sent => 'Envoyé';
	@override String get rcvd => 'Reçu';
	@override String get grid => 'Grille';
	@override String get state => 'État';
	@override String get country => 'Pays';
	@override String get refs => 'Refs';
	@override String get qsl => 'QSL';
}

// Path: home.logs.imports
class _Translations$home$logs$imports$fr extends Translations$home$logs$imports$en {
	_Translations$home$logs$imports$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Imports';
	@override String get adif => 'Importer un fichier ADIF…';
	@override String get adifDescription => 'Ajouter les contacts d\'un fichier ADIF à vos journaux';
	@override String get pullSection => 'Récupérer depuis des services';
	@override String pullFrom({required Object service, required Object destination}) => '${service} · ${destination}';
	@override String lastPulled({required Object date}) => 'Dernière récupération : ${date}';
	@override String get neverPulled => 'Jamais récupéré : la première récupération rapporte tout';
	@override String get pullEverything => 'Tout récupérer';
	@override String pulling({required Object service}) => 'Récupération depuis ${service}…';
	@override String pullFailed({required Object service, required Object error}) => 'Impossible de récupérer depuis ${service} : ${error}';
	@override String get pullsUnavailable => 'Les services sont indisponibles pour le moment';
}

// Path: home.logs.qsl
class _Translations$home$logs$qsl$fr extends Translations$home$logs$qsl$en {
	_Translations$home$logs$qsl$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get lotw => 'LoTW';
	@override String get card => 'Carte QSL';
	@override String get qrz => 'QRZ.com';
	@override String get eqsl => 'eQSL';
	@override String get clublog => 'Club Log';
}

// Path: home.logs.panels
class _Translations$home$logs$panels$fr extends Translations$home$logs$panels$en {
	_Translations$home$logs$panels$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get qsos => 'Journal des QSOs';
	@override String get qsosDescription => 'Les QSOs de l\'indicatif sélectionné, toutes opérations confondues.';
	@override String get info => 'Infos';
	@override String get infoDescription => 'Le nombre total de QSOs, ou la recherche d\'indicatif du QSO sélectionné.';
	@override String get map => 'Carte';
	@override String get mapDescription => 'L\'emplacement du QSO sélectionné.';
}

// Path: home.logs.import
class _Translations$home$logs$import$fr extends Translations$home$logs$import$en {
	_Translations$home$logs$import$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String fileCallsigns({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Indicatif : ${calls}',
		other: 'Indicatifs : ${calls}',
	);
	@override String get noStationCall => 'Aucun indicatif de station';
	@override String date({required Object date}) => 'Date : ${date}';
	@override String dateRange({required Object range}) => 'Période : ${range}';
	@override String get skippedOne => '1 enregistrement n\'a pas pu être lu';
	@override String skippedOther({required Object count}) => '${count} enregistrements n\'ont pas pu être lus';
	@override String get readingTitle => 'Lecture du fichier ADIF…';
	@override String get parsingTitle => 'Analyse des enregistrements…';
	@override String get comparingTitle => 'Comparaison avec les imports précédents…';
	@override String get checkingTitle => 'Recherche de doublons…';
	@override String get importingTitle => 'Importation des QSOs…';
	@override String readingDetail({required Object kb}) => '${kb} Ko';
	@override String checkingDetail({required Object done, required Object total}) => '${done} sur ${total} vérifiés';
	@override String parsingDetail({required Object done, required Object total}) => '${done} sur ${total} Ko';
	@override String comparingDetail({required Object done, required Object total}) => '${done} sur ${total} comparés';
	@override String importingDetail({required Object imported, required Object total}) => '${imported} importés sur ${total}';
}

// Path: home.logs.review
class _Translations$home$logs$review$fr extends Translations$home$logs$review$en {
	_Translations$home$logs$review$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get sheet => 'Lots à revoir';
	@override String get title => 'À revoir';
	@override String get column => 'Problème';
	@override String count({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${n} QSO à revoir',
		other: '${n} QSOs à revoir',
	);
	@override String get pin => 'Garder pour plus tard';
	@override String get unpin => 'Ne plus garder';
	@override String get dismissAll => 'Tout ignorer';
	@override String get close => 'Retour au journal';
	@override String get dismiss => 'Ignorer';
	@override String get restore => 'Restaurer';
	@override String get edited => 'Modifié depuis';
	@override String get empty => 'Plus rien à revoir ici';
	@override String get gone => 'Ce lot à revoir n\'existe plus';
}

// Path: operation.layout.layouts
class _Translations$operation$layout$layouts$fr extends Translations$operation$layout$layouts$en {
	_Translations$operation$layout$layouts$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get defaultName => 'Par défaut';
	@override String untitledName({required Object number}) => 'Disposition ${number}';
	@override String switcherLabel({required Object name}) => 'Disposition : ${name}';
	@override String get menuNew => 'Nouvelle…';
	@override String get menuExport => 'Exporter…';
	@override String get menuImport => 'Importer…';
	@override String get menuTitle => 'Dispositions';
	@override String get newTitle => 'Nouvelle disposition';
	@override String get editTitle => 'Modifier la disposition';
	@override String get edit => 'Modifier';
	@override String get duplicateCurrent => 'Dupliquer la disposition actuelle';
	@override String get startFromDefault => 'Partir de la disposition par défaut';
	@override String get nameLabel => 'Nom';
	@override String get descriptionLabel => 'Description';
	@override String get create => 'Créer';
	@override String leaveEditTitle({required Object name}) => 'Enregistrer les modifications de « ${name} » ?';
	@override String get leaveEditBody => 'Cette disposition contient des modifications que vous n\'avez pas enregistrées.';
	@override String get discard => 'Abandonner';
	@override String get deleteTitle => 'Supprimer cette disposition ?';
	@override String deleteBody({required Object name}) => 'Êtes-vous sûr de vouloir supprimer la disposition « ${name} » ?';
	@override String get exportTitle => 'Exporter la disposition';
	@override String get exportPick => 'Panneaux à exporter';
	@override String get tabSet => 'Groupe d\'onglets';
	@override String get exportAction => 'Exporter';
	@override String exported({required Object location}) => 'Disposition enregistrée dans ${location}';
	@override String exportFailed({required Object error}) => 'Impossible d\'exporter la disposition : ${error}';
	@override String get importTitle => 'Importer une disposition';
	@override String importFromOtherView({required Object view}) => 'Conçue pour la vue ${view} : les panneaux propres à cette vue sont laissés de côté.';
	@override String get viewHome => 'Accueil';
	@override String get viewOperation => 'Opération';
	@override String get viewLogs => 'Journaux';
	@override String get viewChase => 'Chasse';
	@override String get importAsNew => 'Comme nouvelle disposition';
	@override String get importReplace => 'À la place de cette disposition';
	@override String get importAdd => 'En ajout à cette disposition';
	@override String get importAddHint => 'Les panneaux sont placés dans une nouvelle colonne à droite.';
	@override String get importPick => 'Panneaux à importer';
	@override String get importReplaceSettings => 'Remplacer les paramètres des panneaux déjà configurés ici';
	@override String get importAction => 'Importer';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename} n\'est pas une disposition que cette application peut lire : ${problem}';
	@override String problemNotYaml({required Object line}) => 'le texte n\'est pas du YAML valide (ligne ${line})';
	@override String get problemNotLayoutFile => 'ce n\'est pas un fichier de disposition Ham2K';
	@override String get problemNewerVersion => 'il a été écrit par une version plus récente de l\'application';
	@override String get problemNoArrangement => 'il ne contient aucun agencement';
	@override String get problemMalformed => 'une partie ne respecte pas le format de disposition';
	@override String get problemTooLarge => 'il est trop volumineux';
	@override String importPickerFailed({required Object error}) => 'Impossible d\'ouvrir le fichier : ${error}';
	@override String importFailed({required Object error}) => 'Impossible d\'importer la disposition : ${error}';
	@override String duplicateFailed({required Object error}) => 'Impossible de copier la disposition : ${error}';
	@override String get importNothing => 'Aucun panneau choisi, rien n\'a donc été importé.';
	@override String importSkipped({required Object panels}) => 'Laissés de côté : ${panels}';
	@override String importKeptPinned({required Object panels}) => '${panels} conservé : l\'agencement pour petit écran ne peut pas s\'en passer.';
	@override String get notOffered => 'Non disponible dans cette vue';
	@override String get alreadyPlaced => 'Déjà dans cette disposition';
	@override String needsExtension({required Object name}) => 'Nécessite ${name}';
	@override String get listRecoveredTitle => 'Impossible de lire les noms des dispositions';
	@override String get listRecoveredBody => 'La liste des dispositions de cette vue n\'a pas pu être lue. Toutes les dispositions sont encore là, numérotées à la place de leur nom.';
}

// Path: operation.layout.panels
class _Translations$operation$layout$panels$fr extends Translations$operation$layout$panels$en {
	_Translations$operation$layout$panels$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get loggingDescription => 'Le journal et les champs de saisie';
	@override String get infoDescription => 'Ce que nous savons de la station contactée';
	@override String get infoTheme => 'Thème';
	@override String get infoThemeApp => 'Automatique';
	@override String get infoThemeGray => 'Gris';
	@override String get infoThemeMuted => 'Atténué';
	@override String get infoThemeContrast => 'Contraste';
	@override String get infoThemeTeal => 'Bleu canard';
	@override String get infoChecklistStyle => 'Style de la liste de contrôle';
	@override String get infoHighlightPending => 'Mettre en évidence les éléments en attente';
	@override String get infoHighlightWorked => 'Mettre en évidence les éléments contactés';
	@override String get spotsDescription => 'Les spots des clusters et des programmes d\'activité';
	@override String get mapDescription => 'Où se trouvent les contacts';
	@override String get summariesDescription => 'Les statistiques et scores de l\'opération, dans les sections et l\'ordre de votre choix';
	@override String get summariesSections => 'Sections et ordre';
	@override String get summariesDays => 'Chaque jour';
	@override String get summariesReset => 'Réinitialiser la liste';
	@override String get summariesAllHidden => 'Toutes les sections sont masquées. Choisissez celles à afficher dans les paramètres de ce panneau.';
	@override String get clockDescription => 'Un cadran d\'horloge, dans n\'importe quel fuseau horaire';
	@override String get clockFace => 'Cadran';
	@override String get clockFaceLcd => 'LCD';
	@override String get clockFaceAnalog => 'Analogique';
	@override String get clockZone => 'Fuseau horaire';
	@override String get clockZoneUtc => 'UTC';
	@override String get clockZoneDevice => 'Cet appareil';
	@override String get clockShowSeconds => 'Afficher les secondes';
	@override String get weatherDescription => 'Les conditions actuelles et celles des huit prochaines heures, là où vous opérez';
	@override String get weatherUseOperationLocation => 'Utiliser l\'emplacement de l\'opération';
	@override String get weatherLocation => 'Emplacement';
	@override String get weatherLocationDescription => 'Une grille (FN31pr) ou lat,lon. Ignoré tant que « Utiliser l\'emplacement de l\'opération » est coché.';
	@override String get weatherNoLocation => 'Aucun emplacement défini. Donnez un emplacement à ce panneau dans ses paramètres, ou placez-le dans une opération qui en a un.';
	@override String weatherBadLocation({required Object location}) => 'Impossible de lire l\'emplacement ${location}. Utilisez une grille comme FN31pr, ou 42.36,-71.06.';
	@override String get weatherUnreachable => 'Impossible de joindre Open-Meteo — pas de réseau ? Nouvel essai sous peu.';
	@override String get weatherUnreadable => 'Open-Meteo a répondu, mais sans rien de lisible. Nouvel essai sous peu.';
	@override String weatherGusts({required Object speed}) => 'rafales ${speed}';
	@override String get panelAgeNow => 'à l\'instant';
	@override String panelAgeMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'il y a ${count} min',
		other: 'il y a ${count} min',
	);
	@override String panelAgeHours({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'il y a ${count} h',
		other: 'il y a ${count} h',
	);
	@override late final _Translations$operation$layout$panels$weatherConditions$fr weatherConditions = _Translations$operation$layout$panels$weatherConditions$fr._(_root);
	@override String get websiteDescription => 'Une page web de votre choix, dans un volet';
	@override String get websiteUrl => 'Adresse';
	@override String get websiteRefresh => 'Rafraîchissement';
	@override String get websiteRefreshNever => 'Jamais';
	@override String get websiteRefresh1 => 'Toutes les minutes';
	@override String get websiteRefresh5 => 'Toutes les 5 minutes';
	@override String get websiteRefresh15 => 'Toutes les 15 minutes';
	@override String get websiteTitle => 'Nom du panneau';
	@override String get websiteRefreshNow => 'Rafraîchir maintenant';
	@override String get websiteNoUrl => 'Pas encore d\'adresse. Ouvrez les paramètres de ce panneau pour choisir une page.';
	@override String get websiteBadUrl => 'Cela ne ressemble pas à une adresse web. Elle doit commencer par https://';
	@override String get websiteNotHttps => 'Seules les adresses https:// peuvent être affichées ici.';
	@override String get websiteUnsupported => 'Les pages web ne peuvent pas être affichées dans un panneau sur ce système.';
	@override String get websiteOpenExternally => 'Ouvrir dans le navigateur';
	@override String websiteLoadFailed({required Object reason}) => 'Impossible de charger la page : ${reason}';
	@override String websiteBack({required Object site}) => 'Retour à ${site}';
	@override String get remoteScreenDescription => 'Un écran, une application ou une fenêtre partagés par un autre de vos appareils.';
	@override String get remoteScreenTarget => 'Écran';
	@override String get remoteScreenChoose => 'Choisir un écran…';
	@override String get remoteScreenPickerTitle => 'Écrans partagés';
	@override String get remoteScreenPickerEmpty => 'Aucun de vos appareils ne partage d\'écran. Activez Partager les écrans et les fenêtres dans Paramètres → Autres appareils, sur l\'appareil que vous voulez voir.';
	@override String get remoteScreenUnset => 'Aucun écran choisi. Ouvrez les paramètres de ce panneau pour en choisir un parmi ceux que partagent vos autres appareils.';
	@override String get remoteScreenConnecting => 'Connexion…';
	@override String get remoteScreenPeerAway => 'L\'autre appareil n\'est pas connecté pour le moment.';
	@override String get remoteScreenNotOffered => 'L\'autre appareil a cessé de partager cet écran.';
	@override String get remoteScreenNoListener => 'L\'autre appareil ne peut pas accepter de connexions — vérifiez son pare-feu.';
	@override String get remoteScreenNoLan => 'Les écrans ne sont partagés que sur le réseau local, pas en Bluetooth.';
	@override String get remoteScreenRefused => 'L\'autre appareil a refusé de partager cet écran.';
	@override String get remoteScreenAdjust => 'Ajuster la vue';
	@override String get remoteScreenDetail => 'Détail';
	@override String get remoteScreenDetailStandard => 'Standard';
	@override String get remoteScreenDetailHigh => 'Élevé';
	@override String get remoteScreenDetailMaximum => 'Maximum';
	@override String get remoteScreenAdjustDone => 'OK';
	@override String get remoteScreenZoomIn => 'Zoom avant';
	@override String get remoteScreenZoomOut => 'Zoom arrière';
	@override String get remoteScreenStopped => 'Cet écran ou cette fenêtre n\'est plus affiché.';
	@override String get remoteScreenCaptureFailed => 'L\'autre appareil n\'a pas pu capturer cet écran — il lui faut peut-être l\'autorisation d\'enregistrement de l\'écran.';
	@override String get remoteScreenNoAnswer => 'L\'autre appareil n\'a pas répondu. Le partage d\'écran n\'y est peut-être pas activé.';
	@override String get remoteScreenNoMedia => 'Impossible d\'ouvrir une connexion pour l\'image. Vérifiez le pare-feu de cet appareil.';
	@override String get remoteScreenWrongAddress => 'L\'autre appareil a refusé la connexion pour l\'image parce qu\'elle provenait d\'une autre adresse réseau. Si cet appareil est sur plusieurs réseaux, n\'en utilisez qu\'un seul.';
	@override String get solarDescription => 'Conditions solaires et géomagnétiques, avec la propagation bande par bande';
	@override String get solarUnreachable => 'Impossible de joindre hamqsl.com — pas de réseau ? Nouvel essai sous peu.';
	@override String get solarUnreadable => 'hamqsl.com a répondu, mais sans relevé exploitable. Nouvel essai sous peu.';
	@override String get solarAIndex => 'A';
	@override String get solarKIndex => 'Kp';
	@override String get solarBandDay => 'Jour';
	@override String get solarBandNight => 'Nuit';
	@override String get solarBandGood => 'Bonne';
	@override String get solarBandFair => 'Moyenne';
	@override String get solarBandPoor => 'Mauvaise';
	@override String solarSources({required Object primary, required Object secondary}) => 'Sources : ${primary}, ${secondary}';
	@override String get remoteScreenDegraded => 'La connexion peine — des images sont sautées.';
	@override String get remoteScreenStalled => 'Les images ne passent plus — cette connexion est peut-être trop lente.';
	@override String get radioDescription => 'La face avant d\'une radio — fréquence, mode et puissance, sous pilotage CAT';
	@override String get radioStyle => 'Style';
	@override String get radioStyleLcd => 'LCD';
	@override String get radioStyleModern => 'Moderne';
	@override String get radioRadio => 'Radio';
	@override String radioAutoNamed({required Object name}) => 'VFO A — ${name}';
	@override String get radioAutoNone => 'VFO A — aucune radio désignée';
	@override String get radioNoRadio => 'Aucune radio à afficher. Choisissez-en une dans les paramètres de ce panneau, ou ajoutez-en une dans Configuration de la station.';
	@override String get radioNotConfigured => 'Cette radio n\'est pas encore configurée. Choisissez son port ou son adresse dans Configuration de la station.';
	@override String get radioNoFrequency => '—';
	@override String get radioOff => 'Radio non connectée';
	@override String get radioWatts => 'W';
	@override String get radioConnect => 'Connecter cette radio';
	@override String get radioDisconnect => 'Déconnecter cette radio';
	@override String get radioStopConnecting => 'Arrêter la connexion de cette radio';
	@override String get radioStale => 'AUCUNE DONNÉE';
	@override String get radioTransmitting => 'TX';
	@override String get radioSwr => 'ROS';
	@override String get radioAlc => 'ALC';
	@override String get radioComp => 'COMP';
	@override String get radioVolts => 'V';
	@override String get radioSwrHigh => 'ROS élevé';
	@override String get rotatorNoRotator => 'Aucun rotor à afficher. Choisissez-en un dans les paramètres de ce panneau, ou ajoutez-en un dans Configuration de la station.';
	@override String get rotatorNoLocation => 'Aucun emplacement sur lequel centrer la carte. Définissez-en un dans les paramètres de ce panneau.';
	@override String get rotatorDisconnected => 'déconnecté';
	@override String get rotatorNoReading => '—';
	@override String get rotatorNotResponding => 'ne répond pas';
	@override String get rotatorResetView => 'Réafficher toute la carte';
	@override String get mapResetView => 'Revenir à la vue propre au panneau';
	@override String rotatorElevation({required Object degrees}) => '${degrees}° él';
	@override String get rotatorNorth => 'N';
	@override String get rotatorEast => 'E';
	@override String get rotatorSouth => 'S';
	@override String get rotatorWest => 'O';
}

// Path: operation.export.compactFileNames
class _Translations$operation$export$compactFileNames$fr extends Translations$operation$export$compactFileNames$en {
	_Translations$operation$export$compactFileNames$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Utiliser des noms de fichiers compacts';
	@override String get descriptionOn => 'Noms courts conçus pour les outils de téléversement, comme N0CALL@US-1234-20260727.adi';
	@override String get descriptionOff => 'Noms lisibles, comme 2026-07-27 N0CALL at US-1234.adi';
}

// Path: operation.export.includePrivateData
class _Translations$operation$export$includePrivateData$fr extends Translations$operation$export$includePrivateData$en {
	_Translations$operation$export$includePrivateData$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Inclure les infos privées';
	@override String get descriptionOn => 'Les noms, adresses, e-mails, grilles et notes sont inclus';
	@override String get descriptionOff => 'Les noms, adresses, e-mails, grilles et notes sont laissés de côté';
	@override String get note => 'L\'export ADIF complet inclut toujours tout';
}

// Path: operation.export.stash
class _Translations$operation$export$stash$fr extends Translations$operation$export$stash$en {
	_Translations$operation$export$stash$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get needsEmailTitle => 'Ajoutez d\'abord une adresse e-mail';
	@override String get needsEmailBody => 'Ham2K File Stash envoie vos fichiers à l\'adresse e-mail de votre compte LoFi, et c\'est avec elle que vous vous connectez sur stash.ham2k.net. Votre compte n\'a pas encore d\'adresse confirmée — ajoutez-la dans Paramètres › Synchronisation cloud.';
	@override String get openSyncSettings => 'Ouvrir Synchronisation cloud';
	@override String get replaceTitle => 'Le dépôt récent sera remplacé';
	@override String replaceBody({required Object name}) => 'Vous avez envoyé « ${name} » il y a moins de 6 heures et il n\'a pas encore été téléchargé. Les comptes gratuits ne conservent qu\'un seul dépôt à la fois, un nouvel envoi le remplacera donc.';
	@override String get replaceConfirm => 'Envoyer quand même';
	@override String get failedTitle => 'Impossible d\'envoyer vers Ham2K File Stash';
	@override String get sentTitle => 'Envoyé vers Ham2K File Stash';
	@override String retrieve({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Vous pouvez récupérer ce fichier en vous rendant sur **[stash.ham2k.net](https://stash.ham2k.net)** depuis n\'importe quel navigateur.',
		other: 'Vous pouvez récupérer ces fichiers en vous rendant sur **[stash.ham2k.net](https://stash.ham2k.net)** depuis n\'importe quel navigateur.',
	);
	@override String get mayHaveArrived => 'Aucune réponse du dépôt — le fichier est peut-être arrivé quand même. Vérifiez stash.ham2k.net avant de l\'envoyer à nouveau';
	@override String get notSent => 'non envoyé';
	@override String notArrived({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: 'Ce fichier n\'est pas arrivé :',
		other: 'Ces ${n} fichiers ne sont pas arrivés :',
	);
	@override String get emailOffer => 'Ou, pour plus de commodité, nous pouvons vous envoyer un e-mail avec un lien direct.';
	@override String get emailMe => 'M’envoyer un lien par e-mail';
	@override String get emailSent => 'Nous vous avons envoyé un lien de téléchargement par e-mail.';
	@override String emailFailed({required Object error}) => 'Impossible d\'envoyer l\'e-mail : ${error}';
	@override String get freeTier => 'Les comptes gratuits ne peuvent conserver qu’un seul dépôt à la fois. Les abonnés peuvent en conserver autant qu’ils le souhaitent.';
	@override String sentStatus({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${n} fichier envoyé vers Ham2K File Stash (stash.ham2k.net)',
		other: '${n} fichiers envoyés vers Ham2K File Stash (stash.ham2k.net)',
	);
}

// Path: operation.export.push
class _Translations$operation$export$push$fr extends Translations$operation$export$push$en {
	_Translations$operation$export$push$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Synchronisation et envoi vers les services';
	@override String get pushOnlyTitle => 'Envoi vers les services';
	@override String toSend({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${n} QSO à envoyer',
		other: '${n} QSOs à envoyer',
	);
	@override String toDelete({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${n} à supprimer',
		other: '${n} à supprimer',
	);
	@override String toSendTo({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${n} QSO à envoyer vers ${destination}',
		other: '${n} QSOs à envoyer vers ${destination}',
	);
	@override String allSent({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${n} QSO envoyé',
		other: 'Les ${n} QSOs ont été envoyés',
	);
	@override String allSentTo({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${n} QSO envoyé vers ${destination}',
		other: 'Les ${n} QSOs ont été envoyés vers ${destination}',
	);
	@override String sentSoFar({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${n} QSO envoyé',
		other: '${n} QSOs envoyés',
	);
	@override String get nothingToSend => 'Rien à envoyer';
	@override String get done => 'Terminé';
	@override String pending({required Object count}) => '${count} en attente';
	@override String completed({required Object count}) => '${count} terminés';
	@override String get button => 'Envoyer';
	@override String buttonFor({required Object name}) => 'Envoyer : ${name}';
	@override String progress({required Object done, required Object total}) => 'Envoi de ${done} sur ${total}…';
	@override String failed({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count,
		one: '${n} échec : ${error}',
		other: '${n} échecs, le premier : ${error}',
	);
	@override String pushFailed({required Object error}) => 'Échec de l\'envoi : ${error}';
	@override String get timedOut => 'Le service a mis trop de temps à répondre, l\'envoi s\'est donc arrêté. Relancez l\'envoi pour terminer.';
	@override String loadFailed({required Object error}) => 'Impossible de vérifier les services : ${error}';
	@override String get checkFailed => 'Impossible de vérifier';
	@override String get review => 'Examiner';
	@override String reviewFor({required Object name}) => 'Examiner les QSOs que ${name} n\'a pas acceptés';
	@override String get reviewNotKept => 'Pour des raisons inattendues, la liste des erreurs et autres problèmes à examiner n\'a pas pu être préparée. Relancez l\'envoi pour réessayer.';
}

// Path: operation.spots.continents
class _Translations$operation$spots$continents$fr extends Translations$operation$spots$continents$en {
	_Translations$operation$spots$continents$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get af => 'Afrique';
	@override String get as => 'Asie';
	@override String get eu => 'Europe';
	@override String get na => 'Amérique du Nord';
	@override String get oc => 'Océanie';
	@override String get sa => 'Amérique du Sud';
	@override String get an => 'Antarctique';
}

// Path: operation.spots.filters
class _Translations$operation$spots$filters$fr extends Translations$operation$spots$filters$en {
	_Translations$operation$spots$filters$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Filtrer les spots';
	@override String get band => 'Bande';
	@override String get mode => 'Mode';
	@override String get age => 'Âge';
	@override String get sources => 'Sources';
	@override String get continent => 'Continent';
	@override String get sorting => 'Tri';
	@override String get sortByTime => 'Par heure du spot';
	@override String get sortByFrequency => 'Par fréquence';
	@override String get sortByWanted => 'Les plus recherchés';
	@override String get groupByBand => 'Grouper par bande';
	@override String get groupCallsWithNotes => 'Grouper les indicatifs avec notes';
	@override String get alertingOnly => 'Seulement les spots avec alertes';
	@override String get sourceNoReply => 'Aucune réponse';
	@override String get sourceError => 'Erreur';
	@override String get sourceLocal => 'Saisis ici';
}

// Path: operation.spots.logConflict
class _Translations$operation$spots$logConflict$fr extends Translations$operation$spots$logConflict$en {
	_Translations$operation$spots$logConflict$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Le panneau de saisie est occupé';
	@override String get editingBody => 'Vous modifiez un contact enregistré. Enregistrer ce spot à la place, ou revenir terminer la modification ?';
	@override String get composingBody => 'Vous avez commencé à entrer un contact. Enregistrer ce spot à la place, ou revenir terminer votre saisie ?';
	@override String get goBack => 'Revenir';
	@override String get clearAndLog => 'Effacer et enregistrer le spot';
}

// Path: settings.logging.leftieMode
class _Translations$settings$logging$leftieMode$fr extends Translations$settings$logging$leftieMode$en {
	_Translations$settings$logging$leftieMode$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mode gaucher';
	@override String get descriptionOn => 'Utilisation de la disposition pour gaucher';
	@override String get descriptionOff => 'Utilisation de la disposition pour droitier';
}

// Path: settings.logging.countryFlags
class _Translations$settings$logging$countryFlags$fr extends Translations$settings$logging$countryFlags$en {
	_Translations$settings$logging$countryFlags$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Drapeaux des pays';
	@override String get dx => 'Afficher uniquement pour les contacts DX';
	@override String get all => 'Afficher les drapeaux pour tous les contacts';
	@override String get none => 'N\'afficher aucun drapeau';
}

// Path: settings.logging.countryFlagsDescription
class _Translations$settings$logging$countryFlagsDescription$fr extends Translations$settings$logging$countryFlagsDescription$en {
	_Translations$settings$logging$countryFlagsDescription$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get dx => 'Affichage des drapeaux uniquement pour les contacts DX';
	@override String get all => 'Affichage des drapeaux pour tous les contacts';
	@override String get none => 'Aucun drapeau affiché';
}

// Path: settings.logging.suggestDefaultOperator
class _Translations$settings$logging$suggestDefaultOperator$fr extends Translations$settings$logging$suggestDefaultOperator$en {
	_Translations$settings$logging$suggestDefaultOperator$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Suggérer l\'opérateur';
	@override String get descriptionOn => 'Proposition de votre indicatif comme opérateur lorsqu\'une opération utilise un autre indicatif de station';
	@override String get descriptionOff => 'Opérateur laissé vide tant que vous ne le renseignez pas';
}

// Path: settings.logging.showBearing
class _Translations$settings$logging$showBearing$fr extends Translations$settings$logging$showBearing$en {
	_Translations$settings$logging$showBearing$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Afficher l\'azimut';
	@override String get descriptionOn => 'Affichage de l\'azimut estimé vers la station';
	@override String get descriptionOff => 'Aucune information d\'azimut affichée';
}

// Path: settings.logging.showReverseBearing
class _Translations$settings$logging$showReverseBearing$fr extends Translations$settings$logging$showReverseBearing$en {
	_Translations$settings$logging$showReverseBearing$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Afficher aussi l\'azimut inverse';
	@override String get descriptionOn => 'Affichage aussi de l\'azimut depuis la station, comme « 45° / 225° »';
	@override String get descriptionOff => 'Affichage uniquement de l\'azimut vers la station';
}

// Path: settings.logging.swapLoggingFields
class _Translations$settings$logging$swapLoggingFields$fr extends Translations$settings$logging$swapLoggingFields$en {
	_Translations$settings$logging$swapLoggingFields$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Inverser les champs de saisie';
	@override String get oursFirst => 'Les nôtres d\'abord';
	@override String get theirsFirst => 'Les leurs d\'abord';
	@override String get byStyle => 'Selon Run / S&P';
}

// Path: settings.logging.swapLoggingFieldsDescription
class _Translations$settings$logging$swapLoggingFieldsDescription$fr extends Translations$settings$logging$swapLoggingFieldsDescription$en {
	_Translations$settings$logging$swapLoggingFieldsDescription$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get oursFirst => 'Affichage de nos champs toujours en premier';
	@override String get theirsFirst => 'Affichage de leurs champs toujours en premier';
	@override String get byStyle => 'Leurs champs en premier en S&P';
}

// Path: settings.logging.trackOpStyle
class _Translations$settings$logging$trackOpStyle$fr extends Translations$settings$logging$trackOpStyle$en {
	_Translations$settings$logging$trackOpStyle$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Suivre les styles d\'opération Run / S&P';
	@override String get never => 'Jamais';
	@override String get keyer => 'Lors de l\'utilisation d\'un keyer';
	@override String get always => 'Toujours';
}

// Path: settings.logging.trackOpStyleDescription
class _Translations$settings$logging$trackOpStyleDescription$fr extends Translations$settings$logging$trackOpStyleDescription$en {
	_Translations$settings$logging$trackOpStyleDescription$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get never => 'Pas de suivi de votre style d\'opération, Run ou S&P';
	@override String get keyer => 'Suivi dès que vous envoyez un message avec le keyer, ou que vous choisissez vous-même Run ou S&P, dans une opération';
	@override String get always => 'Suivi de votre style d\'opération, Run ou S&P, et enregistrement sur chaque contact';
}

// Path: settings.logging.alwaysShowStyle
class _Translations$settings$logging$alwaysShowStyle$fr extends Translations$settings$logging$alwaysShowStyle$en {
	_Translations$settings$logging$alwaysShowStyle$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Toujours afficher l\'indicateur Run/S&P';
	@override String get descriptionOn => 'Affichage en Run comme en S&P';
	@override String get descriptionOff => 'Affichage uniquement en Run';
}

// Path: settings.logging.autoAdvanceFields
class _Translations$settings$logging$autoAdvanceFields$fr extends Translations$settings$logging$autoAdvanceFields$en {
	_Translations$settings$logging$autoAdvanceFields$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Passage automatique au champ suivant';
	@override String get description => 'Passage au champ suivant dès que la valeur complète est entrée, pour certains champs seulement (marqués d\'un *)';
}

// Path: settings.logging.defaultReport
class _Translations$settings$logging$defaultReport$fr extends Translations$settings$logging$defaultReport$en {
	_Translations$settings$logging$defaultReport$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Report par défaut — Phonie';
	@override String get description => 'Utilisé quand Envoyé ou Reçu est laissé vide en SSB, FM ou AM';
}

// Path: settings.logging.defaultReportCW
class _Translations$settings$logging$defaultReportCW$fr extends Translations$settings$logging$defaultReportCW$en {
	_Translations$settings$logging$defaultReportCW$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Report par défaut — CW et numérique';
	@override String get description => 'Utilisé quand Envoyé ou Reçu est laissé vide en CW, RTTY et autres modes numériques';
}

// Path: settings.logging.defaultReportFT8
class _Translations$settings$logging$defaultReportFT8$fr extends Translations$settings$logging$defaultReportFT8$en {
	_Translations$settings$logging$defaultReportFT8$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Report par défaut — FT8 et modes à signaux faibles';
	@override String get description => 'Utilisé quand Envoyé ou Reçu est laissé vide en FT8, FT4, JS8, Q65 et dans les modes JT';
}

// Path: settings.logging.numbersRow
class _Translations$settings$logging$numbersRow$fr extends Translations$settings$logging$numbersRow$en {
	_Translations$settings$logging$numbersRow$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ligne des chiffres';
	@override String get description => 'Affiche une ligne de touches numériques au-dessus du clavier pendant la saisie';
}

// Path: settings.logging.numbersRowExtra
class _Translations$settings$logging$numbersRowExtra$fr extends Translations$settings$logging$numbersRowExtra$en {
	_Translations$settings$logging$numbersRowExtra$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Touche barre oblique et point';
	@override String get description => 'Ajoute une touche contextuelle : « / » pour les indicatifs, « . » pour les nombres';
}

// Path: settings.logging.numbersRowVibrate
class _Translations$settings$logging$numbersRowVibrate$fr extends Translations$settings$logging$numbersRowVibrate$en {
	_Translations$settings$logging$numbersRowVibrate$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vibrer lors de l\'appui sur une touche';
	@override String get description => 'Retour haptique quand vous appuyez sur une touche numérique';
}

// Path: settings.catServer.protocolOpts
class _Translations$settings$catServer$protocolOpts$fr extends Translations$settings$catServer$protocolOpts$en {
	_Translations$settings$catServer$protocolOpts$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get off => 'Désactivé';
	@override String get rigctld => 'Hamlib rigctld';
	@override String get flrig => 'flrig';
	@override String get hrd => 'Ham Radio Deluxe®';
	@override String get n3fjp => 'N3FJP';
}

// Path: settings.cluster.errors
class _Translations$settings$cluster$errors$fr extends Translations$settings$cluster$errors$en {
	_Translations$settings$cluster$errors$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get noCall => 'aucun indicatif d\'opérateur pour se connecter';
	@override String get connectFailed => 'le nœud est injoignable';
	@override String get needsPassword => 'le nœud demande un mot de passe, et aucun n\'est enregistré';
	@override String get loginFailed => 'le nœud a refusé l\'identification';
	@override String get disconnected => 'le nœud a fermé la connexion';
	@override String get timeout => 'le nœud n\'a pas répondu';
	@override String get off => 'l\'option Se connecter au cluster est désactivée';
}

// Path: settings.radio.units
class _Translations$settings$radio$units$fr extends Translations$settings$radio$units$en {
	_Translations$settings$radio$units$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get ms => 'ms';
	@override String get kHz => 'kHz';
	@override String get kHzPerSecond => 'kHz/s';
	@override String get hz => 'Hz';
}

// Path: settings.radio.pttKey
class _Translations$settings$radio$pttKey$fr extends Translations$settings$radio$pttKey$en {
	_Translations$settings$radio$pttKey$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Piloter le PTT au clavier';
	@override late final _Translations$settings$radio$pttKey$modes$fr modes = _Translations$settings$radio$pttKey$modes$fr._(_root);
	@override late final _Translations$settings$radio$pttKey$descriptions$fr descriptions = _Translations$settings$radio$pttKey$descriptions$fr._(_root);
	@override String get key => 'Touche PTT';
	@override String get pill => 'TX';
	@override String get transmitting => 'En émission';
}

// Path: settings.radio.smartVfoSnap
class _Translations$settings$radio$smartVfoSnap$fr extends Translations$settings$radio$smartVfoSnap$en {
	_Translations$settings$radio$smartVfoSnap$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Arrondi intelligent du VFO';
	@override String get descriptionOn => 'Arrondi de la fréquence à un pas pratique dès que vous arrêtez de tourner le bouton du VFO. Modes Phonie uniquement.';
	@override String get descriptionOff => 'Maintien de la fréquence exactement là où vous l\'avez réglée.';
}

// Path: settings.radio.snapDebounce
class _Translations$settings$radio$snapDebounce$fr extends Translations$settings$radio$snapDebounce$en {
	_Translations$settings$radio$snapDebounce$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Arrondi intelligent : délai de stabilisation';
	@override String get description => 'Durée pendant laquelle le bouton du VFO doit rester immobile avant que la fréquence soit arrondie. Une durée courte paraît immédiate ; une durée longue laisse le temps d\'un mouvement lent.';
}

// Path: settings.radio.snapLongMove
class _Translations$settings$radio$snapLongMove$fr extends Translations$settings$radio$snapLongMove$en {
	_Translations$settings$radio$snapLongMove$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Arrondi intelligent : grand déplacement';
	@override String get description => 'À partir de ce déplacement, la fréquence est arrondie au kHz entier, même si vous avez terminé très lentement.';
}

// Path: settings.radio.snapMinMove
class _Translations$settings$radio$snapMinMove$fr extends Translations$settings$radio$snapMinMove$en {
	_Translations$settings$radio$snapMinMove$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Arrondi intelligent : déplacement minimal';
	@override String get description => 'En dessous de ce déplacement, la fréquence n\'est pas arrondie, afin de ne pas toucher au réglage fin.';
}

// Path: settings.radio.snapMinSpeed
class _Translations$settings$radio$snapMinSpeed$fr extends Translations$settings$radio$snapMinSpeed$en {
	_Translations$settings$radio$snapMinSpeed$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Arrondi intelligent : vitesse minimale';
	@override String get description => 'Si vous tournez le bouton du VFO plus lentement que cela, la fréquence n\'est pas arrondie, sauf en cas de grand déplacement.';
}

// Path: settings.radio.enterSends
class _Translations$settings$radio$enterSends$fr extends Translations$settings$radio$enterSends$en {
	_Translations$settings$radio$enterSends$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get pillOff => 'ESM désactivé';
	@override String get pillRun => 'ESM Run';
	@override String get pillSp => 'ESM S&P';
	@override String get field => 'Entrée envoie les messages';
	@override String get off => 'Désactivé';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
	@override String semantics({required Object state}) => 'Entrée envoie les messages : ${state}. Appuyez pour changer.';
}

// Path: settings.radio.keyerSpeed
class _Translations$settings$radio$keyerSpeed$fr extends Translations$settings$radio$keyerSpeed$en {
	_Translations$settings$radio$keyerSpeed$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vitesse du keyer';
	@override String get unit => 'WPM';
	@override String pill({required Object wpm}) => '${wpm} wpm';
}

// Path: settings.radio.cwMessages
class _Translations$settings$radio$cwMessages$fr extends Translations$settings$radio$cwMessages$en {
	_Translations$settings$radio$cwMessages$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Messages du keyer CW';
	@override String get notSupported => 'La radio actuelle ne prend pas en charge la manipulation CW';
	@override String key({required Object n}) => 'M${n}';
	@override String messageTitle({required Object n}) => 'Message ${n}';
	@override String get labelField => 'Libellé';
	@override String labelKey({required Object n}) => 'Libellé de F${n}';
	@override String get details => 'Détails';
	@override String get empty => '(vide)';
	@override String get sets => 'Jeu de messages';
	@override String get setDefault => 'Par défaut';
	@override String get setPota => 'POTA';
	@override String get setEsm => 'Messages ESM';
	@override String get setSaved => 'Mes messages';
	@override String get setsTitle => 'Jeux de messages CW';
	@override String get manageSets => 'Gérer les jeux CW…';
	@override String get fileLabel => 'Jeu de messages CW Ham2K';
	@override String get fileStem => 'Messages CW';
	@override String get repeat => 'Répéter le message 1';
	@override String get repeatShort => 'Répéter M1';
	@override String get cooldown => 'Délai avant répétition';
	@override String cooldownSeconds({required Object n}) => '${n} secondes';
	@override String get repeatWait => 'Répétition';
	@override String get keyboard => 'Taper pour envoyer';
	@override String get keyboardField => 'Taper pour envoyer';
	@override String get help => 'Aide';
	@override String get helpTitle => 'Rédiger des messages CW';
	@override String get helpIntro => 'Les messages peuvent utiliser des modèles avec les valeurs suivantes :';
	@override String get helpOpCall => 'Votre indicatif';
	@override String get helpQsoCall => 'Leur indicatif — dans une pile //, l\'indicatif qui sera enregistré';
	@override String get helpQsoFullCall => 'Leur indicatif, s\'il est valide ; vide pour un indicatif partiel';
	@override String get helpQsoPartial => 'Un indicatif partiel ; vide s\'il y a un indicatif complet et valide';
	@override String get helpQsoNextCall => 'Dans une pile //, l\'indicatif qui sera sélectionné ensuite pour être enregistré, s\'il est complet et valide';
	@override String get helpQsoNextPartial => 'Dans une pile //, l\'indicatif partiel suivant, une fois le contact en cours enregistré';
	@override String get helpQsoName => 'Leur prénom, tel qu\'entré, sinon issu de la recherche';
	@override String get helpQsoState => 'Leur État, tel qu\'entré, sinon issu de la recherche';
	@override String get helpKeyerMsg => 'Le message 1 tel qu\'il serait envoyé, à l\'intérieur d\'un autre message. Valable pour les messages 1 à 8';
	@override String get helpQsoRst => 'Le report que vous envoyez';
	@override String get helpQsoSerial => 'Votre numéro de série, dans un concours qui en envoie un';
	@override String get helpPad => 'Complète avec des zéros jusqu\'à ce nombre de chiffres : 7 est envoyé 007';
	@override String get helpCut => 'Chiffres abrégés, T pour 0 et N pour 9 : 599 est envoyé 5NN';
	@override String get helpCutDigits => 'Choisit les chiffres à abréger, entre guillemets — 0 devient T, 1 devient A, 5 devient E, 9 devient N';
	@override String get helpFullExample => 'Exemple complet :';
	@override String get helpExample => 'Envoie W1AW 5NN TT7';
	@override String get helpEsmIntro => 'Quand l\'option Entrée envoie les messages est activée, la touche Entrée envoie les messages selon leur touche de fonction, comme le fait N1MM. Le jeu Messages ESM commence avec ceux-ci :';
	@override String get helpEsmCq => 'En Run, Entrée avec le champ de l\'indicatif vide lance un appel CQ';
	@override String get helpEsmExchange => 'Votre échange : après leur indicatif en Run, après leur réponse en S&P';
	@override String get helpEsmThanks => 'Remerciements, une fois le contact enregistré : qso est le contact tel qu\'enregistré, next le suivant';
	@override String get helpEsmMyCall => 'En S&P, votre indicatif, envoyé à la station à laquelle vous répondez';
	@override String get helpEsmHisCall => 'En Run, leur indicatif avant votre échange';
	@override String get helpEsmAgain => 'Redemande quand rien de leur échange n\'a été copié';
	@override String get helpEsmStackThanks => 'F3 suggéré pour les piles // : il remercie, puis appelle la station suivante de la pile et envoie votre échange, ou redemande un indicatif partiel (TU KR?) ; s\'il ne reste rien, juste TU';
}

// Path: settings.radio.keyerControl
class _Translations$settings$radio$keyerControl$fr extends Translations$settings$radio$keyerControl$en {
	_Translations$settings$radio$keyerControl$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get label => 'Keyer';
	@override String get cw => 'WPM';
	@override String cwSpeed({required Object wpm}) => '${wpm} WPM';
	@override String get voice => 'Voix';
}

// Path: settings.radio.voiceMessages
class _Translations$settings$radio$voiceMessages$fr extends Translations$settings$radio$voiceMessages$en {
	_Translations$settings$radio$voiceMessages$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Messages du keyer vocal';
	@override String get notSupported => 'La radio actuelle ne prend pas en charge les messages vocaux';
	@override String key({required Object n}) => 'M${n}';
	@override String message({required Object n}) => 'Message ${n}';
	@override String messageTitle({required Object n}) => 'Mémoire vocale ${n}';
	@override String get labelField => 'Libellé';
	@override String labelKey({required Object n}) => 'Libellé de la mémoire vocale ${n}';
	@override String durationSeconds({required Object n}) => '${n} s';
	@override String get emptyOnRadio => 'Vide';
	@override String get notMeasured => 'Durée inconnue';
	@override String get recordButton => 'Enregistrer';
	@override String get stopButton => 'Arrêter';
	@override String get repeat => 'Répéter le message 1';
	@override String recordHelpTitle({required Object model}) => 'Notes pour ${model} :';
	@override String namedOnDevice({required Object device}) => 'Ces mémoires sont dans la radio de ${device}. Leurs noms et leurs durées appartiennent à cet appareil.';
	@override String get namedOnRadio => 'Enregistré dans la radio, où ses autres clients le voient aussi.';
	@override String get recordHelpYaesuDvs => 'Attendez l\'indicateur [REC] sur la radio, puis maintenez le bouton PTT appuyé et enregistrez votre message. Terminez en appuyant sur le bouton ARRÊTER ici, dans l\'application, avant de relâcher le PTT, pour éviter les clics indésirables.';
	@override String get recordHelpFt891 => 'Attendez que l\'indicateur [REC] clignote au moins quatre fois, puis maintenez le bouton PTT appuyé et enregistrez votre message. Terminez en appuyant sur le bouton ARRÊTER ici, dans l\'application, avant de relâcher le PTT, pour éviter les clics indésirables.';
	@override String get recordHelpK3 => 'Réglez le gain MIC pour obtenir 5 barres d\'ALC sur les pointes de voix. Appuyez sur REC (jamais sur PTT), puis sur M1–M4, parlez, et appuyez sur REC pour arrêter. Maintenez REC appuyé pour passer d\'une banque de la radio à l\'autre.';
	@override String get pill => 'Voix';
	@override String play({required Object n}) => 'Lire la mémoire ${n}';
	@override String get stop => 'Arrêter';
	@override String record({required Object n}) => 'Enregistrer la mémoire ${n}';
	@override String get stopRecording => 'Arrêter l\'enregistrement';
	@override String get playing => 'Lecture…';
	@override String get recording => 'Enregistrement…';
	@override String recordingMemory({required Object label}) => 'Enregistrement de ${label}';
	@override String get doubtful => 'La radio l\'a-t-elle bien lu ? Elle s\'est aussitôt déclarée au repos.';
	@override String get recordOnRadio => 'Vous devez enregistrer les mémoires sur la radio elle-même.';
	@override String get sets => 'Jeu de messages';
	@override String get soundFilesSet => 'Fichiers audio sur cet ordinateur';
	@override String get openFileButton => 'Ouvrir un fichier';
	@override String deleteSetConfirm({required Object name}) => 'Supprimer ${name} et ses enregistrements ? Cette action ne peut pas être annulée.';
	@override String get setsTitle => 'Jeux de messages vocaux';
	@override String get manageSets => 'Gérer les jeux vocaux…';
	@override String get fileLabel => 'Jeu de messages vocaux Ham2K';
	@override String get fileStem => 'Messages vocaux';
	@override String get output => 'Envoyer l\'audio vers';
	@override String outputFor({required Object radio}) => 'Envoyer l\'audio de la radio ${radio} vers';
	@override String get input => 'Enregistrer depuis';
	@override String get outputRadio => 'Envoyer à la radio par le réseau';
	@override String get inputDefault => 'Par défaut du système';
	@override String get pickDevice => 'Choisir un périphérique audio';
	@override String deviceMissing({required Object name}) => '${name} (non connecté)';
	@override String get lead => 'Délai après passage en émission';
	@override String get tail => 'Délai avant retour en réception';
	@override String millis({required Object n}) => '${n} ms';
	@override String get listenButton => 'Écouter';
	@override String get notRecorded => 'Non enregistré';
	@override String get unplayable => 'Impossible de lire ce fichier';
	@override String get problemNoOutput => 'Choisissez le périphérique audio qui alimente la radio avant de lire un message.';
	@override String get problemOutputMissing => 'Le périphérique audio qui alimente la radio n\'est pas connecté.';
	@override String get problemInputMissing => 'Le périphérique d\'enregistrement n\'est pas connecté.';
	@override String get problemDeviceFailed => 'Impossible d\'ouvrir le périphérique audio.';
	@override String get problemNotRecorded => 'Ce message n\'a pas encore d\'enregistrement.';
	@override String get problemRecordingSilent => 'Le périphérique d\'enregistrement n\'a capté aucun son, le message a donc été laissé tel quel. Vérifiez l\'entrée, et que l\'application est autorisée à utiliser le micro.';
	@override String get problemRadioAudioUnavailable => 'La radio n\'accepte pas l\'audio de l\'application pour le moment. Il faut une connexion réseau avec la radio.';
	@override String get problemSourceRefused => 'La radio n\'a pas voulu basculer son audio d\'émission vers l\'application, le message s\'est donc arrêté. Réglez la radio pour qu\'elle émette l\'audio de l\'application.';
	@override String get problemCannotKey => 'Cette radio ne peut pas être passée en émission par CAT, l\'ordinateur ne peut donc pas lui envoyer de messages.';
	@override String get problemUnplayable => 'Le fichier de ce message n\'est pas un fichier audio que l\'application peut lire. Utilisez un fichier WAV, FLAC ou MP3, ou enregistrez-le à nouveau.';
	@override String get problemRecordingFailed => 'L\'enregistrement a été interrompu, le message a donc été laissé tel quel. Vérifiez que le périphérique d\'enregistrement est toujours connecté et qu\'il reste de la place sur le disque.';
	@override String get problemFileFailed => 'L\'enregistrement n\'a pas pu être écrit à la place du message, le message a donc été laissé tel quel.';
	@override String problemWordsMissing({required Object words}) => 'Ce message a besoin de mots que vous n\'avez pas enregistrés : ${words}.';
	@override String problemTemplateFailed({required Object error}) => 'Le modèle de ce message a un problème : ${error}';
	@override String get problemNoOperation => 'Les messages dits avec vos mots se lisent dans une opération ou dans Chasse, là où il y a un contact pour qui les dire.';
	@override String get problemNothingSaid => 'Ce message ne dit rien pour ce contact.';
	@override String get templateField => 'Dire avec mes mots';
	@override String get templateHelp => 'Laissez vide pour lire l\'enregistrement. Sinon, le message est dit avec les mots que vous avez enregistrés, complétés pour chaque contact, à l\'aide de ces valeurs :';
	@override String get help => 'Aide';
	@override String get helpTitle => 'Dire les messages avec vos mots';
	@override String get helpFullExample => 'Un message complet :';
	@override String get helpExample => 'Leur indicatif, leur report, et votre enregistrement de « QSL? »';
	@override String get playOnRadio => 'Lire sur la radio';
	@override String get templateHelpCall => 'Leur indicatif';
	@override String get templateHelpReport => 'Le report que vous leur donnez';
	@override String get templateHelpMessage => 'L\'enregistrement du message 2, lu tel quel';
	@override String get voiced => 'Dit avec vos mots';
	@override String willSay({required Object words}) => 'Dit : ${words}';
	@override String willSayMissing({required Object words}) => 'Pas encore enregistré : ${words}';
	@override String get previewNoOperation => 'Ouvrez une opération pour voir ce qu\'il dira.';
	@override String get wordsDescription => 'Utilisez votre propre voix pour les indicatifs, les chiffres et plus encore.';
}

// Path: settings.radio.voiceWords
class _Translations$settings$radio$voiceWords$fr extends Translations$settings$radio$voiceWords$en {
	_Translations$settings$radio$voiceWords$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Enregistrements de mots';
	@override String get callField => 'Mots pour l\'opérateur';
	@override String get intro => 'Enregistrez chaque mot ou chiffre trois fois, en les enchaînant rapidement, comme vous le dites dans un indicatif. Les expressions plus longues ne sont enregistrées qu\'une fois. Ajoutez d\'autres enregistrements, jusqu\'à cinq, et les messages les mélangent, de sorte qu\'ils ne sonnent jamais deux fois pareil.';
	@override String get recordAnother => 'En enregistrer un autre';
	@override String reading({required Object n}) => 'Enregistrement ${n}';
	@override String takeOpening({required Object n}) => 'Première prise ${n}';
	@override String takeMiddle({required Object n}) => 'Prise du milieu ${n}';
	@override String takeClosing({required Object n}) => 'Dernière prise ${n}';
	@override String get deleteReading => 'Supprimer l\'enregistrement';
	@override String deleteReadingTitle({required Object word}) => 'Supprimer cet enregistrement de « ${word} » ?';
	@override String get recordAll => 'Tout enregistrer';
	@override String get deleteAll => 'Tout supprimer';
	@override String deleteAllTitle({required Object call}) => 'Supprimer tous les enregistrements pour ${call} ?';
	@override String get recordAllIntro => 'Lisez chacun comme vous le feriez sur l\'air, puis arrêtez. Chaque mot que vous avez dit est rejoué séparément : acceptez-le et passez au suivant, ou enregistrez-le à nouveau.';
	@override String recordAllSet({required Object n, required Object missing, required Object total}) => 'Série ${n} : ${missing} sur ${total} restant à enregistrer';
	@override String get recordAllDone => 'Chaque mot a ses cinq enregistrements de chaque prise.';
	@override String get reRecord => 'Réenregistrer (Retour arrière)';
	@override String get acceptNext => 'Suivant (Espace)';
	@override String get recordSpace => 'Enregistrer (Espace)';
	@override String get stopSpace => 'Arrêter (Espace)';
	@override String get skip => 'Passer';
	@override String get splitWordCount => 'Impossible d\'y trouver chaque mot. Relisez-le, un peu plus distinctement.';
	@override String recordingOne({required Object word}) => 'Dites « ${word} ${word} ${word} », puis appuyez sur Arrêter.';
	@override String recordingOnce({required Object words}) => 'Dites « ${words} », puis appuyez sur Arrêter.';
	@override String get notRecorded => 'Non enregistré';
	@override String get addPhrase => 'Ajouter une expression';
	@override String get phraseField => 'Expression, telle que vous l\'écrivez dans un message';
	@override String get deletePhrase => 'Supprimer l\'expression';
	@override String get tryField => 'Essayer de dire';
	@override String get pauseLetters => 'Pause entre les lettres';
	@override String get pauseWords => 'Pause entre les mots';
	@override String pauseValue({required Object ms}) => '${ms} ms';
	@override String get speed => 'Vitesse';
	@override String speedValue({required Object speed}) => '${speed}×';
	@override String get advancedSettings => 'Paramètres avancés';
	@override String get splitSilent => 'L\'enregistrement est silencieux.';
	@override String get splitNotThreeTakes => 'Impossible de trouver trois prises. Dites le mot trois fois, en enchaînant, et réessayez.';
	@override String get splitLineCount => 'Impossible de trouver chaque mot dans la lecture. Lisez chacun trois fois, en respirant entre les mots.';
	@override String get splitLinesTooClose => 'Impossible de distinguer les mots. Laissez une respiration plus longue entre les mots.';
}

// Path: settings.radio.avoidZeroBeat
class _Translations$settings$radio$avoidZeroBeat$fr extends Translations$settings$radio$avoidZeroBeat$en {
	_Translations$settings$radio$avoidZeroBeat$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Éviter le battement nul sur les spots';
	@override String get descriptionOn => 'Avec une radio connectée, réglage à quelques Hz d\'écart d\'un spot CW, pour que tous ceux qui y répondent n\'appellent pas sur la même note.';
	@override String get descriptionOff => 'Réglage exactement sur la fréquence spottée.';
}

// Path: settings.radio.zeroBeatRange
class _Translations$settings$radio$zeroBeatRange$fr extends Translations$settings$radio$zeroBeatRange$en {
	_Translations$settings$radio$zeroBeatRange$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Battement nul : plage d\'évitement';
	@override String get description => 'À quelle distance de la fréquence spottée se placer, d\'un côté ou de l\'autre. Le décalage n\'est jamais proche de zéro — ce serait de nouveau un battement nul.';
}

// Path: settings.map.style
class _Translations$settings$map$style$fr extends Translations$settings$map$style$en {
	_Translations$settings$map$style$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Style de carte';
}

// Path: settings.map.showCallsigns
class _Translations$settings$map$showCallsigns$fr extends Translations$settings$map$showCallsigns$en {
	_Translations$settings$map$showCallsigns$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Afficher les indicatifs';
	@override String get description => 'Chaque contact est une pastille avec son indicatif, dans la couleur de sa bande';
}

// Path: settings.map.showGrayline
class _Translations$settings$map$showGrayline$fr extends Translations$settings$map$showGrayline$en {
	_Translations$settings$map$showGrayline$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Afficher la ligne grise';
	@override String get description => 'Ombre le côté nuit de la Terre, avec le crépuscule en dégradé';
}

// Path: settings.map.movement
class _Translations$settings$map$movement$fr extends Translations$settings$map$movement$en {
	_Translations$settings$map$movement$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mouvements de la carte';
	@override String get zoomLine => 'Zoomer sur la ligne du QSO en cours';
	@override String get zoomLocation => 'Zoomer sur l\'emplacement du QSO en cours';
	@override String get centerLine => 'Centrer sur la ligne du QSO en cours';
	@override String get centerLocation => 'Centrer sur l\'emplacement du QSO en cours';
	@override String get none => 'Ne pas changer la vue de la carte';
}

// Path: settings.map.framing
class _Translations$settings$map$framing$fr extends Translations$settings$map$framing$en {
	_Translations$settings$map$framing$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cadrage de la carte';
	@override String get allQsos => 'Cadrer pour afficher tous les QSOs';
	@override String get country => 'Cadrer sur notre pays';
	@override String get continent => 'Cadrer sur notre continent';
	@override String get world => 'Cadrer sur le monde entier';
	@override String get none => 'Ne pas changer la vue de la carte';
}

// Path: settings.map.styleOpts
class _Translations$settings$map$styleOpts$fr extends Translations$settings$map$styleOpts$en {
	_Translations$settings$map$styleOpts$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get automatic => 'Automatique';
	@override String get liberty => 'Liberty';
	@override String get bright => 'Bright';
	@override String get positron => 'Positron';
	@override String get voyager => 'Voyager';
	@override String get darkMatter => 'Dark Matter';
}

// Path: settings.privacy.shareAppData
class _Translations$settings$privacy$shareAppData$fr extends Translations$settings$privacy$shareAppData$en {
	_Translations$settings$privacy$shareAppData$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Partager les données d\'utilisation de l\'application';
	@override String get descriptionOn => 'Partage des données d\'utilisation, de configuration, de plantage et de performance pour nous aider à améliorer l\'application';
	@override String get descriptionOff => 'Données d\'utilisation de l\'application gardées privées.\nL\'équipe Ham2K ne pourra pas détecter les plantages ni d\'autres problèmes.';
}

// Path: settings.privacy.shareOpData
class _Translations$settings$privacy$shareOpData$fr extends Translations$settings$privacy$shareOpData$en {
	_Translations$settings$privacy$shareOpData$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Partager les données d\'opération';
	@override String get descriptionOn => 'Partage public de certaines données d\'opération et avec d\'autres utilisateurs';
	@override String get descriptionOff => 'Données d\'opération gardées privées';
}

// Path: settings.station.models
class _Translations$settings$station$models$fr extends Translations$settings$station$models$en {
	_Translations$settings$station$models$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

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
	@override String get yaesuGeneric => 'Yaesu - Générique';
	@override String get icomGeneric => 'Icom - Générique';
	@override String get kenwoodGeneric => 'Kenwood - Générique';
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
	@override String get elecraftGeneric => 'Elecraft - Générique';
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
	@override String get rigctld => 'Radio pilotée via rigctld';
	@override String get rigctldNodeName => 'Ma radio (via rigctld)';
	@override String get flrig => 'Radio pilotée via flrig';
	@override String get flrigNodeName => 'Ma radio (via flrig)';
	@override String get hrd => 'Radio pilotée via Ham Radio Deluxe®';
	@override String get hrdNodeName => 'Ma radio (via HRD)';
	@override String get n3fjp => 'Radio pilotée via N3FJP';
	@override String get n3fjpNodeName => 'Ma radio (via N3FJP)';
	@override String get commander => 'Radio pilotée via DXLab Commander';
	@override String get commanderNodeName => 'Ma radio (via Commander)';
	@override String get antenna => 'Antenne';
	@override String get key => 'Manipulateur CW';
	@override String get midiController => 'Contrôleur MIDI';
	@override String get winkeyer => 'WinKeyer';
	@override String get nmeaGps => 'Récepteur GPS';
	@override String get gpsd => 'gpsd';
	@override String get placeholderRadio => 'Radio simulée';
	@override String get placeholderRadioNodeName => 'Radio simulée';
	@override String get simulatedRotator => 'Rotor simulé';
	@override String get simulatedSwitch => 'Commutateur d\'antennes simulé';
	@override String get antennaGenius => '4O3A Antenna Genius';
	@override String get sierraCoax => 'Commutateur coaxial Sierra Radio CX-1';
	@override String get gs232a => 'Interface de rotor Yaesu GS-232A';
	@override String get pstRotator => 'PstRotator (pilotage UDP)';
	@override String get buddihex => 'Rotor de mât BuddiHex (MastWerks)';
	@override String get rotctld => 'Hamlib rotctld';
	@override String get everywareServer => 'Serveur Green Heron Everyware';
	@override String get everywareRotor => 'Rotor Green Heron Everyware';
	@override String get everywareSwitch => 'Commutateur Green Heron Everyware';
	@override String get everywareDirectional => 'Commutateur directionnel Green Heron Everyware';
	@override String get otrsp => 'Commutateur SO2R (OTRSP)';
	@override String get rigSelectPro => 'DX Engineering RigSelect Pro';
	@override String get ycccSo2r => 'YCCC SO2R Box';
	@override String get so2rduino => 'SO2Rduino';
	@override String get rtlSdr => 'RTL-SDR';
	@override String get nesdr => 'Nooelec NESDR';
	@override String get sdrplay => 'SDRplay RSP';
	@override String get airspy => 'Airspy R2 / Mini';
	@override String get airspyHf => 'Airspy HF+';
	@override String get spyServer => 'SpyServer (tout récepteur)';
	@override String get speExpert => 'SPE Expert 1.3K-FA, 1.5K-FA, 2K-FA';
	@override String get speExpertNode => 'SPE Expert';
}

// Path: settings.station.transports
class _Translations$settings$station$transports$fr extends Translations$settings$station$transports$en {
	_Translations$settings$station$transports$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get network => 'Réseau/Wi-Fi';
	@override String get networkListen => 'Réseau/Wi-Fi (entrant)';
	@override String get tci => 'TCI';
	@override String get secureNetwork => 'Réseau/Wi-Fi sécurisé';
	@override String get usbSerial => 'Série USB';
	@override String get wifi => 'Réseau/Wi-Fi';
	@override String get bluetoothSerial => 'Série Bluetooth';
	@override String get bleSerial => 'Bluetooth LE';
	@override String get serialTcp => 'Série sur TCP';
	@override String get placeholder => 'Factice';
	@override String get usb => 'USB';
	@override String get everywareServer => 'Via son serveur Everyware';
}

// Path: settings.station.systemLocation
class _Translations$settings$station$systemLocation$fr extends Translations$settings$station$systemLocation$en {
	_Translations$settings$station$systemLocation$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get windows => 'Service de localisation de Windows';
	@override String get macos => 'Service de localisation de macOS';
	@override String get linux => 'Service de localisation de Linux';
	@override String get browser => 'Localisation du navigateur';
	@override String get device => 'Localisation de l\'appareil';
}

// Path: settings.station.antennaTypes
class _Translations$settings$station$antennaTypes$fr extends Translations$settings$station$antennaTypes$en {
	_Translations$settings$station$antennaTypes$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get dipole => 'Dipôle';
	@override String get vertical => 'Verticale';
	@override String get yagiBeam => 'Yagi / Beam';
	@override String get loop => 'Boucle';
	@override String get longWire => 'Long fil / EFHW';
	@override String get otherType => 'Autre';
}

// Path: settings.station.keyTypes
class _Translations$settings$station$keyTypes$fr extends Translations$settings$station$keyTypes$en {
	_Translations$settings$station$keyTypes$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get straight => 'Pioche';
	@override String get sideswiper => 'Sideswiper';
	@override String get bug => 'Bug (semi-automatique mécanique)';
	@override String get fullyAutomatic => 'Keyer entièrement automatique';
	@override String get singlePaddle => 'Simple palette';
	@override String get dualPaddle => 'Double palette';
	@override String get computerDriven => 'Piloté par ordinateur';
	@override String get otherType => 'Autre';
}

// Path: settings.station.midi
class _Translations$settings$station$midi$fr extends Translations$settings$station$midi$en {
	_Translations$settings$station$midi$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get name => 'Nom';
	@override String get device => 'Appareil';
	@override String get deviceNone => 'Choisissez un appareil';
	@override String deviceMissing({required Object name}) => '${name} (non connecté)';
	@override String get statusConnected => 'Connecté';
	@override String get statusWaiting => 'Non connecté — branchez-le ou allumez-le';
	@override String get statusNoDevice => 'Choisissez l\'appareil qui correspond à ce contrôleur';
	@override String get statusUnavailable => 'Le MIDI n\'est pas disponible sur cet appareil';
	@override String statusFailed({required Object message}) => 'Impossible de l\'ouvrir : ${message}';
	@override String get lastMessage => 'Dernier message';
	@override String get lastNone => 'Bougez un contrôle pour voir ce qu\'il envoie';
	@override String get notMapped => 'non assigné';
	@override String shortcut({required Object command}) => 'raccourci ${command}';
	@override String get sectionRadioA => 'Radio A';
	@override String get sectionRadioB => 'Radio B';
	@override String get radioBNeedsSo2r => 'Les contrôles de la radio B n\'agissent que lorsque SO2R est activé.';
	@override String get sectionKeying => 'Messages';
	@override String get learn => 'Apprendre';
	@override String get learning => 'Bougez un contrôle…';
	@override String get clear => 'Effacer';
	@override String get unmapped => '—';
	@override String get needsButton => 'Il faut un bouton ou un pad — essayez-en un autre';
	@override String get needsEncoder => 'Il faut un bouton rotatif qui envoie des CC — essayez-en un autre';
	@override String get needsFader => 'Il faut un bouton rotatif ou un curseur — essayez-en un autre';
	@override String get coding => 'Codage';
	@override late final _Translations$settings$station$midi$codings$fr codings = _Translations$settings$station$midi$codings$fr._(_root);
	@override String get step => 'Pas';
	@override String get stepCw => 'Pas en CW';
	@override String get pttHold => 'Maintien';
	@override String get pttToggle => 'Bascule';
	@override String get pttMode => 'Mode PTT';
	@override String settingsFor({required Object target}) => 'Paramètres : ${target}';
	@override late final _Translations$settings$station$midi$control$fr control = _Translations$settings$station$midi$control$fr._(_root);
	@override late final _Translations$settings$station$midi$targets$fr targets = _Translations$settings$station$midi$targets$fr._(_root);
	@override late final _Translations$settings$station$midi$ignored$fr ignored = _Translations$settings$station$midi$ignored$fr._(_root);
}

// Path: settings.station.amplifierWarnings
class _Translations$settings$station$amplifierWarnings$fr extends Translations$settings$station$amplifierWarnings$en {
	_Translations$settings$station$amplifierWarnings$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get amplifierAlarm => 'Alarme de l\'amplificateur';
	@override String get noAntenna => 'Aucune antenne sélectionnée';
	@override String get antennaSwr => 'ROS d\'antenne élevé';
	@override String get noBand => 'Aucune bande valide';
	@override String get powerLimit => 'Limite de puissance dépassée';
	@override String get overheating => 'Surchauffe';
	@override String get tunerUnavailable => 'Boîte d\'accord indisponible';
	@override String get tuningWithoutPower => 'Accord sans puissance';
	@override String get tunerBypassed => 'Boîte d\'accord en bypass';
	@override String get heldByRemote => 'Maintenu allumé à distance';
	@override String get combinerOverheating => 'Surchauffe du combineur';
	@override String get combinerFault => 'Défaut du combineur';
	@override String get generic => 'Attention';
}

// Path: settings.station.amplifierAlarms
class _Translations$settings$station$amplifierAlarms$fr extends Translations$settings$station$amplifierAlarms$en {
	_Translations$settings$station$amplifierAlarms$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get swr => 'ROS au-delà de la limite';
	@override String get protection => 'Protection déclenchée';
	@override String get overdrive => 'Surexcitation en entrée';
	@override String get overheating => 'Surchauffe';
	@override String get combinerFault => 'Défaut du combineur';
	@override String get generic => 'Déclenchée';
}

// Path: operation.layout.panels.weatherConditions
class _Translations$operation$layout$panels$weatherConditions$fr extends Translations$operation$layout$panels$weatherConditions$en {
	_Translations$operation$layout$panels$weatherConditions$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get unknown => 'Inconnu';
	@override String get sunny => 'Ensoleillé';
	@override String get clear => 'Dégagé';
	@override String get mainlySunny => 'Plutôt ensoleillé';
	@override String get mainlyClear => 'Plutôt dégagé';
	@override String get partlyCloudy => 'Partiellement nuageux';
	@override String get cloudy => 'Nuageux';
	@override String get foggy => 'Brouillard';
	@override String get rimeFog => 'Brouillard givrant';
	@override String get lightDrizzle => 'Bruine légère';
	@override String get drizzle => 'Bruine';
	@override String get heavyDrizzle => 'Bruine forte';
	@override String get lightFreezingDrizzle => 'Bruine verglaçante légère';
	@override String get freezingDrizzle => 'Bruine verglaçante';
	@override String get lightRain => 'Pluie légère';
	@override String get rain => 'Pluie';
	@override String get heavyRain => 'Pluie forte';
	@override String get lightFreezingRain => 'Pluie verglaçante légère';
	@override String get freezingRain => 'Pluie verglaçante';
	@override String get lightSnow => 'Neige légère';
	@override String get snow => 'Neige';
	@override String get heavySnow => 'Neige forte';
	@override String get snowGrains => 'Neige en grains';
	@override String get lightShowers => 'Averses légères';
	@override String get showers => 'Averses';
	@override String get heavyShowers => 'Averses fortes';
	@override String get lightSnowShowers => 'Averses de neige légères';
	@override String get snowShowers => 'Averses de neige';
	@override String get thunderstorm => 'Orage';
	@override String get lightThunderstormsWithHail => 'Orages faibles avec grêle';
	@override String get thunderstormWithHail => 'Orage avec grêle';
}

// Path: settings.radio.pttKey.modes
class _Translations$settings$radio$pttKey$modes$fr extends Translations$settings$radio$pttKey$modes$en {
	_Translations$settings$radio$pttKey$modes$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get off => 'Non';
	@override String get toggle => 'Bascule';
	@override String get hold => 'Maintien';
}

// Path: settings.radio.pttKey.descriptions
class _Translations$settings$radio$pttKey$descriptions$fr extends Translations$settings$radio$pttKey$descriptions$en {
	_Translations$settings$radio$pttKey$descriptions$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get off => 'Le clavier ne passe pas la radio en émission.';
	@override String get toggle => 'Dans les modes Phonie, la touche PTT passe la radio en émission et un nouvel appui la repasse en réception. Elle repasse d\'elle-même en réception après une minute.';
	@override String get hold => 'Dans les modes Phonie, la radio émet tant que la touche PTT est maintenue appuyée, pendant une minute au maximum.';
}

// Path: settings.station.midi.codings
class _Translations$settings$station$midi$codings$fr extends Translations$settings$station$midi$codings$en {
	_Translations$settings$station$midi$codings$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get relative => 'Relatif (auto)';
	@override String get twos => 'Relatif (complément à deux)';
	@override String get offset64 => 'Relatif (décalage 64)';
	@override String get sign => 'Relatif (bit de signe)';
	@override String get absolute => 'Bouton rotatif absolu';
}

// Path: settings.station.midi.control
class _Translations$settings$station$midi$control$fr extends Translations$settings$station$midi$control$en {
	_Translations$settings$station$midi$control$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String cc({required Object number, required Object channel}) => 'CC ${number} · canal ${channel}';
	@override String note({required Object number, required Object channel}) => 'Note ${number} · canal ${channel}';
	@override String pb({required Object channel}) => 'Pitch bend · canal ${channel}';
}

// Path: settings.station.midi.targets
class _Translations$settings$station$midi$targets$fr extends Translations$settings$station$midi$targets$en {
	_Translations$settings$station$midi$targets$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get vfoCoarse => 'VFO grossier';
	@override String get vfoFine => 'VFO fin';
	@override String get ptt => 'PTT';
	@override String get power => 'Puissance';
	@override String get wpm => 'Vitesse du keyer';
	@override String get bandUp => 'Bande supérieure';
	@override String get bandDown => 'Bande inférieure';
	@override String get modeNext => 'Mode suivant';
	@override String get passbandLow => 'Limite basse de la bande passante';
	@override String get passbandHigh => 'Limite haute de la bande passante';
	@override String get afGain => 'Gain AF';
	@override String get rfGain => 'Gain RF';
	@override String get mute => 'Couper le son';
	@override String message({required Object n}) => 'Message ${n}';
	@override String get stop => 'Arrêter l\'émission';
}

// Path: settings.station.midi.ignored
class _Translations$settings$station$midi$ignored$fr extends Translations$settings$station$midi$ignored$en {
	_Translations$settings$station$midi$ignored$fr._(TranslationsFr root) : this._root = root, super.internal(root);

	final TranslationsFr _root; // ignore: unused_field

	// Translations
	@override String get noRadio => 'aucune radio';
	@override String get so2rOff => 'SO2R est désactivé';
	@override String get dataMode => 'pas de réglage de fréquence en mode Numérique';
	@override String get noPtt => 'cette radio n\'a pas de PTT que l\'application puisse commander';
	@override String get notPhone => 'le PTT ne passe en émission qu\'en modes Phonie';
	@override String get keyedElsewhere => 'déjà en émission depuis ailleurs — laissé tel quel';
	@override String get unsupported => 'la radio ne l\'indique pas';
	@override String get noMovement => 'aucun mouvement';
	@override String get muteNeedsAf => 'cette radio coupe le son par son gain AF — bougez d\'abord une fois le contrôle Gain AF';
}

/// The flat map containing all translations for locale <fr>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsFr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.save' => 'Enregistrer',
			'common.ok' => 'OK',
			'common.cancel' => 'Annuler',
			'common.delete' => 'Supprimer',
			'common.create' => 'Créer',
			'common.error' => 'Erreur',
			'common.close' => 'Fermer',
			'common.done' => 'Terminé',
			'common.revert' => 'Rétablir',
			'common.callsign' => 'Indicatif',
			'common.clear' => 'Effacer',
			'common.dismiss' => 'Ignorer',
			'common.copyDetails' => 'Copier les détails',
			'common.expand' => 'Développer',
			'common.collapse' => 'Réduire',
			'common.list.pair' => ({required Object first, required Object second}) => '${first} et ${second}',
			'common.list.more' => ({required Object first, required Object rest}) => '${first}, ${rest}',
			'onboarding.welcomeHeading' => 'Bienvenue dans Ham2K Power Logger !',
			'onboarding.welcomeBody' => 'Nous avons quelques questions pour mieux nous adapter à vos besoins.',
			'onboarding.skip' => 'Passer',
			'onboarding.kContinue' => 'Continuer',
			'onboarding.back' => 'Retour',
			'onboarding.next' => 'Suivant',
			'onboarding.done' => 'Terminé',
			'onboarding.callsignTitle' => 'Quel est votre indicatif ?',
			'onboarding.callsignBody' => 'Il vous faut une licence de radioamateur pour que cette application vous soit utile',
			'onboarding.callsignLabel' => 'Indicatif de l\'opérateur',
			'onboarding.alreadyHaveAccount' => 'Vous avez déjà un compte ?',
			'onboarding.foundSiblingTitle' => 'Lier un compte existant ?',
			'onboarding.foundSiblingBody' => ({required Object app}) => 'Nous avons trouvé ${app} sur cet appareil. Liez cette application au même compte pour retrouver votre indicatif et vos journaux.',
			'onboarding.foundPoloBody' => 'Nous avons trouvé une ancienne version de Ham2K Portable Logger sur cet appareil. Liez cette application au même compte pour retrouver votre indicatif et vos journaux.',
			'onboarding.foundSiblingsBody' => 'Nous avons trouvé d\'autres applications Ham2K sur cet appareil. Liez cette application à l\'un de leurs comptes pour retrouver votre indicatif et vos journaux.',
			'onboarding.linkWithApp' => ({required Object app}) => 'Lier avec ${app}',
			'onboarding.linkWithPolo' => 'Lier avec le compte de l\'ancienne version',
			'onboarding.setUpFresh' => 'Repartir de zéro',
			'onboarding.activitiesTitle' => 'Activités favorites',
			'onboarding.activitiesBody' => 'Ces programmes d\'activation populaires vous intéressent-ils ?',
			'onboarding.activitiesFooter' => '(Vous trouverez plus d\'options dans les Paramètres)',
			'onboarding.activityPota' => 'Parks On The Air',
			'onboarding.activitySota' => 'Summits On The Air',
			'onboarding.activityWwff' => 'World Wide Flora & Fauna',
			'onboarding.syncTitle' => 'Synchronisation cloud',
			'onboarding.syncBody' => 'Ham2K Log Filer conserve une sauvegarde de vos journaux dans le cloud et les synchronise entre tous les appareils où vous utilisez des applications Ham2K.',
			'onboarding.syncPricing' => 'C\'est gratuit ! Mais un abonnement payant la rendra plus rapide.',
			'onboarding.syncLabel' => 'Activer la synchronisation cloud',
			'onboarding.syncOffWarning' => 'ATTENTION : cela augmente le risque de perdre des données d\'opération, par exemple si votre appareil plante ou est perdu.',
			'onboarding.notNow' => 'Pas maintenant',
			'onboarding.consentTitle' => 'Données et confidentialité',
			'onboarding.consentUsageBody' => 'Pour nous aider à améliorer l\'application, nous aimerions collecter des données de performance, de plantage et d\'utilisation.',
			'onboarding.consentUsageLabel' => 'Partager les données d\'utilisation de l\'application',
			'onboarding.consentOperationBody' => 'Certaines fonctionnalités peuvent impliquer le partage de vos données d\'opération avec d\'autres utilisateurs. Vous pouvez désactiver ce partage à tout moment.',
			'onboarding.consentOperationLabel' => 'Partager les données d\'opération',
			'onboarding.finishingSetupTitle' => 'Finalisation de la configuration…',
			'onboarding.finishingSetup' => 'Téléchargement des données de référence…',
			'startScreen.credits' => 'par KI2D et amis',
			'testerOverlay.tape' => 'ATTENTION : TRAVAUX EN COURS',
			'testerOverlay.warningTitle' => 'Cette application est en chantier',
			'testerOverlay.warningBody' => 'La plupart des fonctionnalités ont des surfaces irrégulières et il y a des risques de chute un peu partout. Veuillez vérifier régulièrement les mises à jour.',
			'testerOverlay.whatsNew' => ({required Object build}) => 'Nouveautés du build ${build}',
			'testerOverlay.thanks' => 'Merci de mettre votre journal en danger pour nous aider à améliorer cette application !',
			'extensionsPanel.categoryActivity' => 'Activités',
			'extensionsPanel.categoryAward' => 'Diplômes',
			'extensionsPanel.categoryContest' => 'Concours',
			'extensionsPanel.categoryLookup' => 'Recherches d\'indicatifs',
			'extensionsPanel.categorySpots' => 'Sources de spots',
			'extensionsPanel.categoryDashboard' => 'Panneaux du tableau de bord',
			'extensionsPanel.categoryIntegration' => 'Intégrations',
			'extensionsPanel.categoryOther' => 'Autres extensions',
			'extensionsPanel.searchHint' => 'Rechercher des extensions',
			'extensionsPanel.applying' => 'Activation des modifications d\'extensions, cela peut prendre un moment…',
			'extensionsPanel.noMatches' => 'Aucune extension ne correspond à votre recherche',
			'extensionsPanel.installFromFile' => 'Installer depuis un fichier…',
			'extensionsPanel.installVersion' => ({required Object version}) => 'Version ${version}',
			'extensionsPanel.screenshotLabel' => ({required Object n, required Object count}) => 'Capture d\'écran ${n} sur ${count}',
			'extensionsPanel.aboutSection' => 'À propos de cette extension',
			'extensionsPanel.moreScreenshots' => ({required Object count}) => '+${count}',
			'extensionsPanel.previousScreenshot' => 'Capture d\'écran précédente',
			'extensionsPanel.nextScreenshot' => 'Capture d\'écran suivante',
			'extensionsPanel.screenshotUnavailable' => 'Capture d\'écran indisponible',
			'extensionsPanel.canReach' => 'Cette extension peut contacter',
			'extensionsPanel.canHoldConnection' => ({required Object host}) => '${host}, via une connexion permanente',
			'extensionsPanel.canHoldLocalConnection' => 'Les appareils de votre réseau local, via une connexion permanente',
			'extensionsPanel.canHearProgram' => ({required Object program}) => '${program} sur votre réseau local, pour écouter ce qu\'il envoie',
			'extensionsPanel.canSendProgram' => ({required Object program}) => '${program} sur votre réseau local, pour lui envoyer des messages',
			'extensionsPanel.canHearAndSendProgram' => ({required Object program}) => '${program} sur votre réseau local, pour écouter ce qu\'il envoie et lui envoyer des messages',
			'extensionsPanel.canUseLocation' => 'Votre emplacement',
			'extensionsPanel.canReadRadio' => 'Votre radio, vos commutateurs d\'antennes et vos rotors, pour lire leurs réglages',
			'extensionsPanel.canControlRadio' => 'Votre radio, vos commutateurs d\'antennes et vos rotors, pour les piloter et pour émettre — réglage de la fréquence, puissance, CW, mémoires vocales, PTT, antennes et azimuts',
			'extensionsPanel.canCommandRadioRaw' => 'Votre radio, pour lui envoyer n\'importe quelle commande dans son propre protocole — y compris celles qui émettent ou modifient ses réglages',
			'extensionsPanel.canReadCluster' => 'Le cluster DX, connecté sous votre indicatif, pour lire ce qu\'il envoie',
			'extensionsPanel.canSpotCluster' => 'Le cluster DX, connecté sous votre indicatif, pour publier des spots en votre nom',
			'extensionsPanel.canCommandCluster' => 'Le cluster DX, connecté sous votre indicatif, pour lui envoyer n\'importe quelle commande en votre nom',
			'extensionsPanel.canSetUserAgent' => 'S\'identifier auprès des serveurs sous son propre nom',
			'extensionsPanel.canChangeSettings' => 'Vos paramètres, pour modifier n\'importe lequel d\'entre eux, via ses commandes ou de sa propre initiative ; via ses commandes, le mode développeur et les expériences aussi',
			'extensionsPanel.canControlLayouts' => 'Vos dispositions, pour passer de l\'une à l\'autre, amener un panneau au premier plan et ajouter ses propres dispositions',
			'extensionsPanel.canControlTheme' => 'Les couleurs de l\'application, pour remplacer les vôtres par les siennes dans une vue, une disposition ou un panneau, tant qu\'elle est en cours d\'exécution',
			'extensionsPanel.canDownloadAnyUrl' => 'Des fichiers de données depuis n\'importe quelle adresse web, par exemple une adresse que vous lui indiquez',
			'extensionsPanel.canChangeDraft' => 'Le contact en cours de saisie, pour modifier n\'importe lequel de ses champs, indicatif compris, pendant que vous tapez',
			'extensionsPanel.canCapture' => 'Vos QSOs capturés, pour ajouter les contacts enregistrés par d\'autres programmes, qui rejoignent l\'opération qui les reçoit, et pour les modifier ou les supprimer comme le font ces programmes',
			'extensionsPanel.noCapabilities' => 'Elle ne demande rien en dehors de l\'application.',
			'extensionsPanel.sandboxNote' => 'Les extensions s\'exécutent dans un bac à sable : aucun accès à vos fichiers, et aucun accès réseau au-delà de ce qui est listé ici.',
			'extensionsPanel.installAction' => 'Installer',
			'extensionsPanel.updateAction' => 'Mettre à jour',
			'extensionsPanel.installFailed' => 'Impossible d\'installer cette extension',
			'extensionsPanel.uninstallAction' => 'Supprimer',
			'extensionsPanel.uninstallTitle' => ({required Object name}) => 'Supprimer ${name} ?',
			'extensionsPanel.uninstallBody' => 'Cette extension et ses paramètres seront supprimés. Vos journaux resteront intacts.',
			'extensionsPanel.installedMessage' => ({required Object name}) => '${name} installée',
			'extensionsPanel.installDownloading' => 'Téléchargement…',
			'extensionsPanel.installWaiting' => 'En attente d\'installation…',
			'extensionsPanel.installInstalling' => 'Installation…',
			'extensionsPanel.installAwaitingApproval' => 'En attente de votre approbation…',
			'extensionsPanel.installAlreadyRunning' => ({required Object name}) => '${name} est déjà en cours d\'installation.',
			'extensionsPanel.updatedTo' => ({required Object version}) => 'Mise à jour vers ${version}',
			'extensionsPanel.installIncomplete' => ({required Object name}) => 'L\'installation de ${name} n\'a pas abouti. Il faudra peut-être la réinstaller.',
			'extensionsPanel.uninstallFailed' => ({required Object name}) => 'Impossible de supprimer ${name}',
			'extensionsPanel.installedFrom' => ({required Object source}) => 'Téléchargée depuis ${source}',
			'extensionsPanel.secretsTitle' => ({required Object name}) => 'Identifiants enregistrés pour ${name}',
			'extensionsPanel.secretsQuestion' => ({required Object name, required Object source, required Object installedSource}) => 'Vous installez ${name} depuis ${source}, mais la version que vous avez a été installée depuis ${installedSource}. Voulez-vous lui donner accès aux identifiants et mots de passe que vous avez enregistrés pour cette version ?',
			'extensionsPanel.secretsAllow' => 'Autoriser',
			'extensionsPanel.secretsRemove' => 'Les supprimer',
			'extensionsPanel.sourceHam2k' => 'le catalogue Ham2K',
			'extensionsPanel.sourceFile' => 'un fichier',
			'extensionsPanel.secretsNotRemoved' => ({required Object name}) => 'Les identifiants enregistrés pour ${name} n\'ont pas tous pu être supprimés, elle n\'a donc pas été installée. La version que vous avez reste inchangée.',
			'extensionsPanel.secretsNotCarried' => ({required Object name}) => 'Les identifiants enregistrés n\'ont pas tous pu être copiés vers ${name}, elle n\'a donc pas été installée. L\'extension qu\'elle remplace reste inchangée.',
			'extensionsPanel.installSourceUnknown' => ({required Object name}) => 'Impossible de déterminer d\'où vient la version installée de ${name}, elle n\'a donc pas été mise à jour.',
			'extensionsPanel.downloadFailed' => ({required Object source, required Object status}) => '${source} a renvoyé ${status} pour cette extension.',
			'extensionsPanel.downloadTooLarge' => 'Ce téléchargement est bien trop volumineux pour être une extension.',
			'extensionsPanel.downloadNotSecure' => 'Ce téléchargement a été redirigé vers une adresse non sécurisée.',
			'extensionsPanel.catalogLoading' => 'Chargement du catalogue…',
			'extensionsPanel.catalogUnreachable' => 'Catalogue injoignable',
			'extensionsPanel.builtIn' => 'Intégrée',
			'extensionsPanel.updateAvailableBadge' => 'Mise à jour disponible',
			'extensionsPanel.updatesAvailableTitle' => 'Mises à jour d\'extensions',
			'extensionsPanel.updateAvailableFor' => ({required Object name}) => 'Une mise à jour est disponible pour ${name}.',
			'extensionsPanel.updatesAvailable' => ({required Object names, required Object count}) => '${names} et ${count} de plus doivent être mises à jour.',
			'extensionsPanel.updatesAvailableFor' => ({required Object names}) => '${names} doivent être mises à jour.',
			'extensionsPanel.pendingUpdatesSection' => 'Mises à jour en attente',
			'extensionsPanel.updateAllAction' => 'Tout mettre à jour',
			'extensionsPanel.updatesUnderWay' => 'Ces mises à jour sont déjà en cours.',
			'extensionsPanel.updatesNothingLeft' => 'Vos extensions sont à jour.',
			'extensionsPanel.updatesNoticeAction' => 'Plus d\'infos',
			'extensionsPanel.updateAllTitle' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Mettre à jour ${count} extension ?', other: 'Mettre à jour ${count} extensions ?', ), 
			'extensionsPanel.upgradeDoneTitle' => 'Vos extensions sont prêtes',
			'extensionsPanel.upgradeDoneBody' => 'Elles proviennent désormais du catalogue d\'extensions Ham2K, et peuvent donc être mises à jour sans attendre une nouvelle version de l\'application.',
			'extensionsPanel.upgradeDoneUnserved' => ({required Object names}) => 'Non mises à niveau : ${names}.',
			'extensionsPanel.upgradeDoneRefused' => ({required Object names}) => 'N\'ont pas pu s\'exécuter : ${names}.',
			'extensionsPanel.upgradeDoneRefusedHint' => 'Elles sont toujours installées et signalées dans Paramètres › Extensions — les mettre à jour à cet endroit les fera revenir.',
			'extensionsPanel.upgradeDoneUnservedHint' => 'Le catalogue n\'a pas de remplaçant direct pour celles-ci, cherchez-y donc des extensions qui couvrent ce que vous utilisiez.',
			'extensionsPanel.retiredQp' => 'QSO Parties',
			'extensionsPanel.retiredStateparks' => 'Événements des parcs d\'État',
			'extensionsPanel.upgradeDoneMissing' => ({required Object count}) => '${count} de vos extensions ne sont pas encore arrivées. Elles seront téléchargées la prochaine fois que le catalogue d\'extensions sera joignable.',
			'extensionsPanel.runtimeDeadBody' => 'Vos extensions n\'ont pas démarré. Redémarrer l\'application devrait les faire revenir.',
			'extensionsPanel.refusedTitle' => 'Certaines extensions n\'ont pas pu s\'exécuter',
			'extensionsPanel.upgradeBusyTitle' => 'Configuration toujours en cours',
			'extensionsPanel.upgradeRuntimeDeadTitle' => 'Vos extensions ne s\'exécutent pas',
			'extensionsPanel.restoreTitle' => 'Il manque certaines de vos extensions',
			'extensionsPanel.restoreBody' => 'Ces extensions que vous avez installées ne sont pas sur cet appareil. Nous pouvons les télécharger de nouveau depuis le catalogue d\'extensions Ham2K :',
			'extensionsPanel.restoreFromFile' => 'Installées depuis un fichier. Réinstallez-les depuis leurs fichiers, ou oubliez-les :',
			'extensionsPanel.restoreOtherCatalog' => 'Installées depuis un autre catalogue d\'extensions, elles ne sont donc pas disponibles ici :',
			'extensionsPanel.restoreForget' => 'Oublier',
			'extensionsPanel.restoreInstall' => 'Installer',
			'extensionsPanel.restoreLater' => 'Plus tard',
			'extensionsPanel.restoreInstalling' => 'Installation de vos extensions…',
			'extensionsPanel.restoreDoneTitle' => 'Vos extensions sont de retour',
			'extensionsPanel.restoreDoneBody' => ({required Object names}) => 'Réinstallées : ${names}.',
			'extensionsPanel.restorePartialTitle' => 'Certaines extensions n\'ont pas pu être installées',
			'extensionsPanel.restoreFailed' => ({required Object names}) => 'Impossible d\'installer : ${names}. Nous vous les proposerons de nouveau à la prochaine ouverture de l\'application.',
			'extensionsPanel.restoreBusyBody' => 'L\'application est encore en train de configurer vos extensions. Nous vous proposerons celles-ci de nouveau à la prochaine ouverture de l\'application.',
			'extensionsPanel.restoreRuntimeDeadBody' => 'Nous les avons réinstallées, mais vos extensions n\'ont pas démarré. Redémarrer l\'application devrait les faire revenir.',
			'extensionsPanel.revokedTitle' => ({required Object name}) => '${name} a été retirée',
			'extensionsPanel.revokedBody' => 'Le catalogue a retiré cette version, elle a donc été désactivée.',
			'extensionsPanel.forceDisabledTitle' => ({required Object name}) => '${name} a été désactivée',
			'extensionsPanel.forceDisabledBody' => 'Ham2K a désactivé cette extension pour le moment.',
			'extensionsPanel.replacedTitle' => ({required Object name}) => '${name} a été remplacée',
			'extensionsPanel.replacedBody' => ({required Object replacement}) => '${replacement} prend sa place. Vous pouvez effectuer le changement dans Extensions.',
			'extensionsPanel.replacedBy' => ({required Object name}) => 'Remplacée par ${name}',
			'extensionsPanel.replacedByInstalled' => ({required Object name}) => 'Remplacée par ${name}, que vous avez déjà',
			'extensionsPanel.replaceAction' => 'Remplacer',
			'extensionsPanel.replaceInstalledBody' => ({required Object replacement}) => 'Ses paramètres sont transférés vers ${replacement}, que vous avez déjà. Vos journaux resteront intacts.',
			'extensionsPanel.downloadHashMismatch' => 'Ce téléchargement n\'est pas l\'extension décrite par le catalogue.',
			'extensionsPanel.catalogVersionUnknown' => ({required Object version, required Object key}) => 'Le catalogue n\'a pas de version ${version} de ${key}.',
			'extensionsPanel.catalogLinkUnknown' => 'Ce lien de catalogue ne désigne aucune version d\'extension.',
			'extensionsPanel.catalogNoRelease' => ({required Object key}) => 'Le catalogue n\'a aucune version de ${key} sur cette piste.',
			'extensionsPanel.installFromLink' => 'Installer depuis un lien',
			'extensionsPanel.unstableReleaseWarning' => 'Il s\'agit d\'une version instable, que son éditeur ne considère pas comme terminée. Elle peut mal fonctionner, et elle continuera de recevoir des mises à jour instables.',
			'extensionsPanel.assistantWarning' => 'Il s\'agit d\'un assistant : il observe tout ce que vous faites pendant que vous opérez et agit en conséquence sans qu\'on le lui demande. Les assistants ont un accès direct aux paramètres de l\'application, peuvent contrôler vos dispositions et peuvent vous interrompre pendant une opération. N\'en installez un que s\'il provient d\'une source en laquelle vous avez vraiment confiance.',
			'extensionsPanel.bleedingReleaseWarning' => 'Il s\'agit d\'une version à la pointe : un travail en cours qui peut cesser de fonctionner ou perdre ses paramètres. Elle continuera de recevoir des mises à jour à la pointe.',
			'extensionsPanel.channelUnstable' => 'Instable',
			'extensionsPanel.channelBleeding' => 'À la pointe',
			'extensionsPanel.followsUnstable' => 'Reçoit les versions instables et stables',
			'extensionsPanel.followsBleeding' => 'Reçoit les versions à la pointe, instables et stables',
			'extensionsPanel.followStableAction' => 'Suivre uniquement les versions stables',
			'extensionsPanel.revokedBadge' => 'Retirée',
			'extensionsPanel.forceDisabledBadge' => 'Désactivée par Ham2K',
			'extensionsPanel.refusedBadge' => 'Non chargée',
			'extensionsPanel.downloadNotHttps' => 'Ce téléchargement n\'utilise pas une connexion sécurisée.',
			'extensionsPanel.downloadUnreachable' => ({required Object source}) => 'Impossible de joindre ${source} pour cette extension.',
			'extensionsPanel.detailsAction' => 'Détails',
			'extensionsPanel.installedFromFile' => 'Installée depuis un fichier',
			'extensionsPanel.detailsWhatItDoes' => 'Prend en charge',
			'extensionsPanel.installedPreloaded' => 'Préinstallée',
			'extensionsPanel.hookAccount' => 'Connexion au compte',
			'extensionsPanel.hookCallNotes' => 'Notes d\'indicatif',
			'extensionsPanel.hookDataFile' => 'Données hors ligne',
			'extensionsPanel.hookExport' => 'Export',
			'extensionsPanel.hookLookup' => 'Recherches d\'indicatifs',
			'extensionsPanel.hookScoring' => 'Calcul du score',
			'extensionsPanel.hookSpots' => 'Spots',
			'extensionsPanel.hookHunting' => ({required Object program}) => 'Chasse ${program}',
			'extensionsPanel.hookActivating' => ({required Object program}) => 'Activation ${program}',
			'extensionsPanel.suggestedSection' => 'Suggérées',
			'extensionsPanel.moreAvailableSection' => ({required Object count}) => 'Autres disponibles (${count})',
			'home.newOperation' => 'Nouvelle opération',
			'home.stationCallsign' => 'Indicatif de la station',
			'home.titleOptional' => 'Titre (optionnel)',
			'home.emptyList' => 'Pas encore d\'opérations. Créez-en une pour commencer la saisie.',
			'home.quickLookup' => 'Recherche rapide',
			'home.nav.operations' => 'Opérations',
			'home.nav.chase' => 'Chasse',
			'home.nav.logs' => 'Journaux',
			'home.nav.maps' => 'Cartes',
			'home.nav.settings' => 'Paramètres',
			'home.panels.operations' => 'Liste d\'opérations',
			'home.panels.operationsDescription' => 'Vos opérations, les plus récentes en premier.',
			'home.panels.version' => 'Version actuelle',
			'home.panels.versionDescription' => 'Le logo Ham2K, le nom de cette application et le build que vous utilisez.',
			'home.toggleNav' => 'Afficher ou masquer les libellés de navigation',
			'home.logs.title' => 'Journaux',
			'home.logs.titleFor' => 'Journaux pour',
			'home.logs.emptyCallsigns' => 'Pas encore de QSOs enregistrés',
			'home.logs.emptyQsos' => ({required Object call}) => 'Aucun QSO pour ${call}',
			'home.logs.mapNoSelection' => 'Sélectionnez un QSO pour le voir sur la carte',
			'home.logs.searchHint' => 'Rechercher un indicatif ou un nom',
			'home.logs.noSearchMatches' => 'Aucun QSO ne correspond à votre recherche',
			'home.logs.readFailed' => 'Impossible de lire ce journal',
			'home.logs.refreshFailed' => 'Impossible de rafraîchir ce journal, il est donc affiché tel qu\'à sa dernière lecture',
			'home.logs.exportStale' => 'Impossible de rafraîchir ce journal, et un export omettrait ce qui a changé depuis',
			'home.logs.unreadable.banner' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${n} QSO de ce journal n\'a pas pu être lu', other: '${n} QSOs de ce journal n\'ont pas pu être lus', ), 
			'home.logs.unreadable.exportRefused' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${n} QSO de ce journal n\'a pas pu être lu, et un export l\'omettrait', other: '${n} QSOs de ce journal n\'ont pas pu être lus, et un export les omettrait', ), 
			'home.logs.unreadable.details' => 'Détails…',
			'home.logs.unreadable.title' => 'QSOs illisibles',
			'home.logs.unreadable.intro' => 'Ces QSOs sont enregistrés sur cet appareil, mais leurs données sont endommagées, le journal les omet donc. Copiez les détails pour les joindre à une demande d\'assistance.',
			'home.logs.unreadable.notJson' => ({required Object detail}) => 'JSON invalide : ${detail}',
			'home.logs.unreadable.notAnObject' => ({required Object detail}) => 'Pas un enregistrement de QSO : les données sont du JSON ${detail}',
			'home.logs.unreadable.operation' => ({required Object title}) => 'Opération : ${title}',
			'home.logs.unreadable.unknownOperation' => 'Opération introuvable sur cet appareil',
			'home.logs.unreadable.operationLookupFailed' => 'Impossible de rechercher l\'opération',
			'home.logs.unreadable.storedData' => ({required Object count}) => 'Données enregistrées (${count} caractères)',
			'home.logs.unreadable.copied' => 'Détails copiés dans le presse-papiers',
			'home.logs.unreadable.notCopied' => 'Impossible de copier les détails',
			'home.logs.titleAll' => 'Tous les journaux',
			'home.logs.allCallsigns' => 'Tous les indicatifs',
			'home.logs.noOperation' => 'Hors opération',
			'home.logs.unsavedTitle' => 'Modifications non enregistrées',
			'home.logs.unsavedBody' => 'Ce QSO contient des modifications que vous n\'avez pas enregistrées.',
			'home.logs.pendingDeleteBody' => 'Ce QSO est marqué pour suppression.',
			'home.logs.editGone' => 'Non enregistré : ce QSO ne fait plus partie de ce journal.',
			'home.logs.discard' => 'Abandonner',
			'home.logs.sheet.callsigns' => 'Indicatifs de station',
			'home.logs.sheet.groupBy' => 'Grouper par',
			'home.logs.sheet.period' => 'Période',
			'home.logs.groupBy.none' => 'Sans regroupement',
			'home.logs.groupBy.date' => 'Date',
			'home.logs.groupBy.dx' => 'DX',
			'home.logs.groupBy.unknownContinent' => 'Continent inconnu',
			'home.logs.groupBy.unknownEntity' => 'Entité inconnue',
			'home.logs.groupBy.unknownDate' => 'Sans date',
			'home.logs.period.thisMonth' => 'Ce mois-ci',
			'home.logs.period.last3Months' => '3 derniers mois',
			'home.logs.period.thisYear' => 'Cette année',
			'home.logs.period.lastYear' => 'L\'année dernière',
			'home.logs.period.allTime' => 'Depuis toujours',
			'home.logs.period.custom' => 'Période personnalisée',
			'home.logs.periodTitle.inSpan' => ({required Object span}) => 'en ${span}',
			'home.logs.periodTitle.custom' => 'Période personnalisée',
			'home.logs.columns.date' => 'Date',
			'home.logs.columns.time' => 'Heure',
			'home.logs.columns.freq' => 'Fréquence',
			'home.logs.columns.mode' => 'Mode',
			'home.logs.columns.call' => 'Indicatif',
			'home.logs.columns.name' => 'Nom',
			'home.logs.columns.station' => 'Station',
			'home.logs.columns.band' => 'Bande',
			'home.logs.columns.sent' => 'Envoyé',
			'home.logs.columns.rcvd' => 'Reçu',
			'home.logs.columns.grid' => 'Grille',
			'home.logs.columns.state' => 'État',
			'home.logs.columns.country' => 'Pays',
			'home.logs.columns.refs' => 'Refs',
			'home.logs.columns.qsl' => 'QSL',
			'home.logs.imports.title' => 'Imports',
			'home.logs.imports.adif' => 'Importer un fichier ADIF…',
			'home.logs.imports.adifDescription' => 'Ajouter les contacts d\'un fichier ADIF à vos journaux',
			'home.logs.imports.pullSection' => 'Récupérer depuis des services',
			'home.logs.imports.pullFrom' => ({required Object service, required Object destination}) => '${service} · ${destination}',
			'home.logs.imports.lastPulled' => ({required Object date}) => 'Dernière récupération : ${date}',
			'home.logs.imports.neverPulled' => 'Jamais récupéré : la première récupération rapporte tout',
			'home.logs.imports.pullEverything' => 'Tout récupérer',
			'home.logs.imports.pulling' => ({required Object service}) => 'Récupération depuis ${service}…',
			'home.logs.imports.pullFailed' => ({required Object service, required Object error}) => 'Impossible de récupérer depuis ${service} : ${error}',
			'home.logs.imports.pullsUnavailable' => 'Les services sont indisponibles pour le moment',
			'home.logs.qsl.lotw' => 'LoTW',
			'home.logs.qsl.card' => 'Carte QSL',
			'home.logs.qsl.qrz' => 'QRZ.com',
			'home.logs.qsl.eqsl' => 'eQSL',
			'home.logs.qsl.clublog' => 'Club Log',
			'home.logs.panels.qsos' => 'Journal des QSOs',
			'home.logs.panels.qsosDescription' => 'Les QSOs de l\'indicatif sélectionné, toutes opérations confondues.',
			'home.logs.panels.info' => 'Infos',
			'home.logs.panels.infoDescription' => 'Le nombre total de QSOs, ou la recherche d\'indicatif du QSO sélectionné.',
			'home.logs.panels.map' => 'Carte',
			'home.logs.panels.mapDescription' => 'L\'emplacement du QSO sélectionné.',
			'home.logs.import.fileCallsigns' => ({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Indicatif : ${calls}', other: 'Indicatifs : ${calls}', ), 
			'home.logs.import.noStationCall' => 'Aucun indicatif de station',
			'home.logs.import.date' => ({required Object date}) => 'Date : ${date}',
			'home.logs.import.dateRange' => ({required Object range}) => 'Période : ${range}',
			'home.logs.import.skippedOne' => '1 enregistrement n\'a pas pu être lu',
			'home.logs.import.skippedOther' => ({required Object count}) => '${count} enregistrements n\'ont pas pu être lus',
			'home.logs.import.readingTitle' => 'Lecture du fichier ADIF…',
			'home.logs.import.parsingTitle' => 'Analyse des enregistrements…',
			'home.logs.import.comparingTitle' => 'Comparaison avec les imports précédents…',
			'home.logs.import.checkingTitle' => 'Recherche de doublons…',
			'home.logs.import.importingTitle' => 'Importation des QSOs…',
			'home.logs.import.readingDetail' => ({required Object kb}) => '${kb} Ko',
			'home.logs.import.checkingDetail' => ({required Object done, required Object total}) => '${done} sur ${total} vérifiés',
			'home.logs.import.parsingDetail' => ({required Object done, required Object total}) => '${done} sur ${total} Ko',
			'home.logs.import.comparingDetail' => ({required Object done, required Object total}) => '${done} sur ${total} comparés',
			'home.logs.import.importingDetail' => ({required Object imported, required Object total}) => '${imported} importés sur ${total}',
			'home.logs.review.sheet' => 'Lots à revoir',
			'home.logs.review.title' => 'À revoir',
			'home.logs.review.column' => 'Problème',
			'home.logs.review.count' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${n} QSO à revoir', other: '${n} QSOs à revoir', ), 
			'home.logs.review.pin' => 'Garder pour plus tard',
			'home.logs.review.unpin' => 'Ne plus garder',
			'home.logs.review.dismissAll' => 'Tout ignorer',
			'home.logs.review.close' => 'Retour au journal',
			'home.logs.review.dismiss' => 'Ignorer',
			'home.logs.review.restore' => 'Restaurer',
			'home.logs.review.edited' => 'Modifié depuis',
			'home.logs.review.empty' => 'Plus rien à revoir ici',
			'home.logs.review.gone' => 'Ce lot à revoir n\'existe plus',
			'chase.operatorPrefix' => 'op',
			'chase.chasing' => 'chasse',
			'chase.goalsTwo' => ({required Object first, required Object second}) => '${first} et ${second}',
			'chase.goalsMore' => ({required Object first, required Object second}) => '${first}, ${second} et d\'autres',
			'chase.station.title' => 'Station de chasse',
			'chase.station.stationLabel' => 'Station : ',
			'chase.station.operatorLabel' => 'Op : ',
			'chase.station.noLocation' => 'Aucun emplacement',
			'chase.periodInline.today' => 'aujourd\'hui',
			'chase.periodInline.thisWeek' => 'cette semaine',
			'chase.periodInline.last14Days' => 'dans les 14 derniers jours',
			'chase.periodInline.thisMonth' => 'ce mois-ci',
			'chase.periodStats.today' => 'Statistiques du jour',
			'chase.periodStats.thisWeek' => 'Statistiques de la semaine',
			'chase.periodStats.last14Days' => 'Statistiques des 14 derniers jours',
			'chase.periodStats.thisMonth' => 'Statistiques du mois',
			'chase.period.today' => 'Aujourd\'hui',
			'chase.period.thisWeek' => 'Cette semaine',
			'chase.period.last14Days' => '14 derniers jours',
			'chase.period.thisMonth' => 'Ce mois-ci',
			'chase.goals.title' => 'Objectifs de chasse',
			'chase.goals.remove' => ({required Object name}) => 'Arrêter de chasser ${name}',
			'chase.goals.extensionsTitle' => 'Autres programmes de chasse',
			'chase.goals.setSetting' => ({required Object label}) => 'Définir ${label}',
			'chase.goals.settingTitle' => ({required Object program, required Object label}) => '${program} : ${label}',
			'chase.goals.invalidGrid' => ({required Object grid}) => '${grid} n\'est pas une grille valide',
			'chase.panels.logging' => 'QSOs',
			'chase.panels.loggingDescription' => 'Les contrôles de saisie au-dessus des QSOs chassés sur la période.',
			'chase.panels.info' => 'Infos',
			'chase.panels.infoDescription' => 'L\'indicatif en cours de saisie, ou les statistiques de la période.',
			'chase.panels.spots' => 'Spots',
			'chase.panels.spotsDescription' => 'Les stations spottées sur l\'air, prêtes à être chassées.',
			'chase.panels.map' => 'Carte',
			'chase.panels.mapDescription' => 'Les QSOs de la période et la station en cours de saisie.',
			'chase.claims.checking' => 'Vérification des QSOs pour la chasse',
			'chase.claims.rebuilding' => ({required Object program}) => 'Vérification du journal pour ${program}',
			'chase.claims.progress' => ({required Object done, required Object total}) => '${done} sur ${total} QSOs',
			'chase.notice.newRef' => ({required Object program}) => 'Nouveau ${program}',
			'chase.notice.newRefGuess' => ({required Object program}) => 'Probablement nouveau ${program}',
			'chase.notice.newBand' => ({required Object program}) => 'Nouvelle bande ${program}',
			'chase.notice.newBandGuess' => ({required Object program}) => 'Probablement nouvelle bande ${program}',
			'chase.notice.newMode' => ({required Object program}) => 'Nouveau mode ${program}',
			'chase.notice.newModeGuess' => ({required Object program}) => 'Probablement nouveau mode ${program}',
			'chase.notice.unconfirmed' => ({required Object program}) => '${program} non confirmé',
			'chase.notice.programGuess' => ({required Object notice}) => 'Probablement ${notice}',
			'chase.alerts.title' => 'Alertes',
			'chase.alerts.newRef' => 'Nouvelle référence',
			'chase.alerts.newBand' => 'Nouvelle bande',
			'chase.alerts.newMode' => 'Nouveau mode',
			'chase.alerts.unconfirmed' => 'Non confirmé',
			'chase.checklists' => 'Progression de la chasse',
			'chase.imports.importFrom' => ({required Object label}) => 'Importer ${label}',
			'chase.imports.pickTitle' => ({required Object file}) => 'Importer ${file} en tant que',
			'chase.imports.done' => ({required Object count, required Object program, required Object file}) => '${count} entrées ${program} importées depuis ${file}',
			'chase.imports.doneSkipped' => ({required Object count, required Object program, required Object file, required Object skipped}) => '${count} entrées ${program} importées depuis ${file}, ${skipped} illisibles ignorées',
			'chase.imports.nothing' => ({required Object file, required Object program}) => '${file} ne contient rien que ${program} puisse importer',
			'chase.imports.failed' => ({required Object program, required Object file}) => '${program} n\'a pas pu lire ${file}',
			'chase.imports.unreadable' => ({required Object program, required Object skipped, required Object file}) => '${program} n\'a pu lire aucun des ${skipped} enregistrements de ${file}',
			'chase.imports.noProgram' => ({required Object file}) => 'Aucun programme de chasse n\'importe ${file}',
			'dialogs.operationDetails' => 'Détails de l\'opération',
			'dialogs.activities' => 'Activités',
			'dialogs.stationCallsign' => 'Indicatif de la station',
			'dialogs.advanced' => 'Avancé',
			'dialogs.operatingPosition' => 'Position d\'opération (multi-station)',
			'dialogs.stationOwnerCall' => 'Indicatif du propriétaire de la station',
			'dialogs.assistance' => 'Assistance',
			'dialogs.assistanceDescription' => 'Utiliser les services de spotting et d\'autres sources d\'information',
			'dialogs.selfSpotting' => 'Auto-spotting',
			'dialogs.selfSpottingDescription' => 'Autoriser les fonctionnalités qui communiquent vos propres infos de fréquence',
			'dialogs.disabledByRules' => ({required Object rules}) => 'Désactivé pour respecter le règlement ${rules}',
			'dialogs.lookupDespiteAssistance.title' => 'Rechercher en ligne ?',
			'dialogs.lookupDespiteAssistance.body' => 'L\'assistance est désactivée pour cette opération. La recherche de tous les QSOs utilisera des services en ligne comme QRZ, pour cette fois uniquement.',
			'dialogs.lookupDespiteAssistance.bodyRules' => ({required Object rules}) => 'L\'assistance est désactivée pour cette opération afin de respecter le règlement ${rules}. La recherche de tous les QSOs utilisera des services en ligne comme QRZ, pour cette fois uniquement.',
			'dialogs.lookupDespiteAssistance.action' => 'Rechercher en ligne',
			'dialogs.notes' => 'Notes',
			'dialogs.deleteOperationTitle' => 'Supprimer l\'opération',
			'dialogs.purgeTestsTitle' => 'Purger les opérations de test',
			'dialogs.purgeTestsBody' => 'Cela supprime définitivement ces opérations de test et leurs QSOs. Cette action ne peut pas être annulée.',
			'dialogs.purgeTestsLooseQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Plus ${count} contact de test qui n\'appartient à aucune opération.', other: 'Plus ${count} contacts de test qui n\'appartiennent à aucune opération.', ), 
			'dialogs.purgeTestsAction' => 'Purger',
			'dialogs.syncAllTitle' => 'Remplacer le journal de cet appareil ?',
			'dialogs.syncAllBody' => ({required Object qsos}) => 'SYNCALL sauvegarde et efface ${qsos} de cet appareil, puis télécharge de nouveau le journal du compte depuis le serveur. La sauvegarde reste dans la base de données de cet appareil.',
			'dialogs.syncAllUnsynced' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${n} QSO n\'a pas encore été synchronisé — le serveur ne l\'a jamais reçu, et il NE reviendra PAS.', other: '${n} QSOs n\'ont pas encore été synchronisés — le serveur ne les a jamais reçus, et ils NE reviendront PAS.', ), 
			'dialogs.syncAllAction' => 'Effacer et resynchroniser',
			'dialogs.receivedPurgesTitle' => 'Opérations de test supprimées ailleurs',
			'dialogs.receivedPurgesBody' => 'Elles ont été supprimées en tant qu\'opérations de test sur un autre appareil. Les supprimer ici aussi ? Cela les supprime définitivement, ainsi que leurs QSOs, et ne peut pas être annulé.',
			'dialogs.receivedPurgesAction' => 'Supprimer',
			'dialogs.callChange.invalidCallsign' => ({required Object call}) => 'Indicatif invalide : ${call}',
			'dialogs.callChange.invalidCallsigns' => ({required Object calls}) => 'Indicatifs invalides : ${calls}',
			'dialogs.callChange.operatorSoFar' => ({required Object previous, required Object typed}) => '${previous} a opéré jusqu\'à présent. ${typed} sera enregistré pour les nouveaux contacts.',
			'dialogs.callChange.operatorNoneSoFar' => ({required Object typed}) => 'Aucun opérateur enregistré jusqu\'à présent. ${typed} sera enregistré pour les nouveaux contacts.',
			'dialogs.callChange.operatorSeveral' => ({required Object calls, required Object typed}) => 'Cette opération contient déjà des contacts faits par ${calls}. ${typed} ne sera enregistré que pour les nouveaux.',
			'dialogs.callChange.operatorRestamp' => ({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Enregistrer aussi ${typed} comme opérateur du contact déjà saisi', other: 'Enregistrer aussi ${typed} comme opérateur des ${count} contacts déjà saisis', ), 
			'dialogs.callChange.operatorSeveralStations' => 'Lorsque plusieurs stations sont utilisées sur l\'air, les opérateurs distincts ne sont pas pris en charge',
			'dialogs.callChange.contactsUnreadable' => 'Les contacts de cette opération n\'ont pas pu être lus, changer un indicatif ici ne proposera donc pas de les mettre à jour',
			'dialogs.callChange.restampFailed' => ({required Object error}) => 'Les contacts déjà saisis n\'ont pas pu être mis à jour, aucune modification n\'a donc été effectuée : ${error}',
			'dialogs.callChange.restampShortfall' => ({required Object written, required Object planned}) => '${written} contacts sur ${planned} ont été mis à jour — les autres ne font plus partie de cette opération',
			'operation.deletedReadOnly' => 'Cette opération est supprimée. Restaurez-la pour enregistrer des QSOs ou faire des modifications.',
			'operation.tabs.qsos' => ({required Object count}) => '${count} QSOs',
			'operation.tabs.info' => 'INFOS',
			'operation.tabs.spots' => 'SPOTS',
			'operation.tabs.map' => 'CARTE',
			'operation.tabs.qsosPlain' => 'QSOs',
			'operation.tabs.clock' => 'Horloge',
			'operation.tabs.weather' => 'Météo',
			'operation.tabs.website' => 'Site web',
			'operation.tabs.remoteScreen' => 'Écran distant',
			'operation.tabs.solar' => 'Solaire',
			'operation.tabs.radio' => 'Radio',
			'operation.tabs.summaries' => 'Résumés de l\'opération',
			'operation.positions.nobodyYet' => 'Aucune autre position d\'opération ne partage encore cette opération.',
			'operation.positions.positionLabel' => ({required Object number}) => 'Pos : ${number}',
			'operation.positions.operatorLabel' => ({required Object call}) => 'Op : ${call}',
			'operation.positions.unnamedPosition' => 'Une autre position',
			'operation.positions.thisDevice' => 'Notre position d\'opération',
			'operation.positions.nameIn' => ' à ',
			'operation.positions.panelTitle' => 'Positions',
			'operation.positions.panelDescription' => 'Ce que chaque position d\'opération partageant cette opération enregistre en ce moment.',
			'operation.deleteOperation' => 'Supprimer l\'opération',
			'operation.loggingControlsStale' => 'Les champs d\'activité ne sont peut-être pas à jour — rouvrez l\'opération pour les rafraîchir',
			'operation.scoringQsos' => 'Calcul du score des QSOs',
			'operation.vfoKeysNoFrequency' => 'Aucune fréquence de départ — entrez-en une, ou connectez une radio',
			'operation.spotKeysNoneUp' => 'Aucun autre spot plus haut dans la bande',
			'operation.spotKeysNoneDown' => 'Aucun autre spot plus bas dans la bande',
			'operation.spotKeysNoMultUp' => 'Aucun autre nouveau multiplicateur plus haut dans la bande',
			'operation.spotKeysNoMultDown' => 'Aucun autre nouveau multiplicateur plus bas dans la bande',
			'operation.spotKeysWrappedUp' => 'Retour au bas de la bande',
			'operation.spotKeysWrappedDown' => 'Retour en haut de la bande',
			'operation.generalOperation' => 'Opération générale',
			'operation.lifecycle.paused' => 'En pause',
			'operation.lifecycle.pausedFor' => ({required Object time}) => 'Pause de ${time}',
			'operation.lifecycle.completed' => 'Opération terminée',
			'operation.lifecycle.start' => 'Marquer le début',
			'operation.lifecycle.pause' => 'Pause',
			'operation.lifecycle.continueOperation' => 'Continuer',
			'operation.lifecycle.restart' => 'Redémarrer',
			'operation.lifecycle.exports' => 'Exports',
			'operation.lifecycle.end' => 'Terminer l\'opération',
			'operation.lifecycle.moveFailed' => 'Impossible de changer l\'état de l\'opération',
			'operation.lifecycle.started' => 'Commencée',
			'operation.lifecycle.restarted' => 'Redémarrée',
			'operation.lifecycle.restartedAfter' => ({required Object name, required Object time}) => '${name} après ${time}',
			'operation.lifecycle.finished' => 'Terminée',
			'operation.lifecycle.finishedWith' => ({required Object name, required Object qsos, required Object time}) => '${name}, avec ${qsos} en ${time}',
			'operation.lifecycle.lastExportAgo' => ({required Object time}) => 'Dernier export\n${time}',
			'operation.lifecycle.lastExportOn' => ({required Object date}) => 'Dernier export le\n${date}',
			'operation.lifecycle.justNow' => 'à l\'instant',
			'operation.lifecycle.minutesAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'il y a ${count} minute', other: 'il y a ${count} minutes', ), 
			'operation.lifecycle.hoursAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'il y a ${count} heure', other: 'il y a ${count} heures', ), 
			'operation.titleFor' => ({required Object value}) => 'pour ${value}',
			'operation.titleAt' => ({required Object value}) => 'à ${value}',
			'operation.segmentNow' => ({required Object description}) => 'Maintenant ${description}',
			'operation.testOperationSuffix' => 'Test',
			'operation.menu.showRstFields' => 'Afficher les champs RST',
			'operation.menu.showStateField' => 'Afficher le champ État',
			'operation.menu.showGridField' => 'Afficher le champ Grille',
			'operation.menu.showOptionalFields' => 'Afficher les champs de saisie optionnels',
			'operation.menu.includeOurExchange' => 'Inclure notre échange dans les champs de saisie',
			'operation.menu.showDeletedQsos' => 'Afficher les QSOs supprimés',
			'operation.menu.showDeletedOps' => 'Afficher les opérations supprimées',
			'operation.menu.showQsoNumbers' => 'Afficher les numéros de QSO',
			'operation.menu.lookupAllQsos' => 'Rechercher tous les QSOs',
			'operation.menu.loggingSettingsTitle' => 'Paramètres de saisie',
			'operation.menu.actionsSection' => 'Actions',
			'operation.layout.title' => 'Ajouter un panneau',
			'operation.layout.availableSection' => 'Panneaux disponibles',
			'operation.layout.panelSettings' => ({required Object panel}) => 'Paramètres de ${panel}',
			'operation.layout.panelSettingsAction' => 'Paramètres du panneau',
			'operation.layout.panelImportFile' => 'Importer depuis un fichier…',
			'operation.layout.panelExportFile' => 'Exporter vers un fichier…',
			_ => null,
		} ?? switch (path) {
			'operation.layout.panelFileSaved' => ({required Object location}) => 'Enregistré dans ${location}',
			'operation.layout.panelFileFailed' => ({required Object error}) => 'Impossible d\'enregistrer le fichier : ${error}',
			'operation.layout.panelFileUnreadable' => ({required Object error}) => 'Impossible de lire ce fichier : ${error}',
			'operation.layout.panelImportFailed' => ({required Object panel}) => '${panel} n\'a pas pu prendre en charge ce fichier',
			'operation.layout.panelMenuFailed' => ({required Object panel, required Object entry}) => '${panel} n\'a pas pu exécuter ${entry}',
			'operation.layout.panelSettingsFailed' => ({required Object panel}) => '${panel} n\'a pas pu conserver ses paramètres',
			'operation.layout.viewName' => 'Vue d\'opération',
			'operation.layout.viewOptions' => 'Options de disposition de la vue',
			'operation.layout.viewTitleBuiltIn' => 'Cette vue est intégrée à l\'application, tout comme son nom',
			'operation.layout.resetOptions' => 'Rétablir les valeurs par défaut',
			'operation.layout.removePane' => 'Retirer',
			'operation.layout.resetPaneConfirm' => ({required Object panel}) => 'Rétablir les valeurs par défaut de ${panel} ?',
			'operation.layout.resetPaneConfirmBody' => 'Son titre, son en-tête et sa taille reviennent aux valeurs par défaut. Le reste de la disposition ne change pas.',
			'operation.layout.resetViewConfirm' => 'Rétablir la disposition par défaut de cette vue ?',
			'operation.layout.resetViewConfirmBody' => 'Les panneaux reprennent leur agencement par défaut, et les options de la vue et de chaque panneau reviennent aux valeurs par défaut.',
			'operation.layout.paneOptionsTitle' => ({required Object panel}) => 'Paramètres de disposition de ${panel}',
			'operation.layout.paneTitle' => 'Titre',
			'operation.layout.paneShowHeader' => 'Afficher l\'en-tête',
			'operation.layout.paneShowHeaderTabset' => 'Toujours affiché tant que ce volet partage un groupe — c\'est l\'en-tête qui permet d\'accéder aux autres',
			'operation.layout.paneInherit' => 'Comme l\'application',
			'operation.layout.searchHint' => 'Rechercher des panneaux',
			'operation.layout.noPanelsMatch' => 'Aucun panneau ne correspond à votre recherche.',
			'operation.layout.nothingToAdd' => 'Cette vue contient déjà tous les panneaux possibles',
			'operation.layout.addPanel' => ({required Object panel}) => 'Ajouter ${panel}',
			'operation.layout.showPreview' => ({required Object panel}) => 'Aperçu de ${panel}',
			'operation.layout.missingExtension' => ({required Object name}) => 'Extension « ${name} » manquante',
			'operation.layout.missingExtensionEnable' => 'Activer',
			'operation.layout.missingExtensionInstall' => 'Installer…',
			'operation.layout.missingExtensionWontRun' => 'Cette version ne peut pas s\'exécuter. Mettez-la à jour dans Paramètres › Extensions.',
			'operation.layout.missingExtensionUnavailable' => 'Non disponible dans cette application',
			'operation.layout.missingExtensionNotInCatalog' => 'Absente du catalogue',
			'operation.layout.missingExtensionCatalogUnreachable' => 'Impossible de joindre le catalogue. Réessayez',
			'operation.layout.missingExtensionFailed' => 'Cela n\'a pas fonctionné. Réessayez',
			'operation.layout.previewUnavailable' => 'L\'image d\'aperçu de ce panneau n\'a pas pu être affichée.',
			'operation.layout.nestedPaneTitle' => 'Plus',
			'operation.layout.layouts.defaultName' => 'Par défaut',
			'operation.layout.layouts.untitledName' => ({required Object number}) => 'Disposition ${number}',
			'operation.layout.layouts.switcherLabel' => ({required Object name}) => 'Disposition : ${name}',
			'operation.layout.layouts.menuNew' => 'Nouvelle…',
			'operation.layout.layouts.menuExport' => 'Exporter…',
			'operation.layout.layouts.menuImport' => 'Importer…',
			'operation.layout.layouts.menuTitle' => 'Dispositions',
			'operation.layout.layouts.newTitle' => 'Nouvelle disposition',
			'operation.layout.layouts.editTitle' => 'Modifier la disposition',
			'operation.layout.layouts.edit' => 'Modifier',
			'operation.layout.layouts.duplicateCurrent' => 'Dupliquer la disposition actuelle',
			'operation.layout.layouts.startFromDefault' => 'Partir de la disposition par défaut',
			'operation.layout.layouts.nameLabel' => 'Nom',
			'operation.layout.layouts.descriptionLabel' => 'Description',
			'operation.layout.layouts.create' => 'Créer',
			'operation.layout.layouts.leaveEditTitle' => ({required Object name}) => 'Enregistrer les modifications de « ${name} » ?',
			'operation.layout.layouts.leaveEditBody' => 'Cette disposition contient des modifications que vous n\'avez pas enregistrées.',
			'operation.layout.layouts.discard' => 'Abandonner',
			'operation.layout.layouts.deleteTitle' => 'Supprimer cette disposition ?',
			'operation.layout.layouts.deleteBody' => ({required Object name}) => 'Êtes-vous sûr de vouloir supprimer la disposition « ${name} » ?',
			'operation.layout.layouts.exportTitle' => 'Exporter la disposition',
			'operation.layout.layouts.exportPick' => 'Panneaux à exporter',
			'operation.layout.layouts.tabSet' => 'Groupe d\'onglets',
			'operation.layout.layouts.exportAction' => 'Exporter',
			'operation.layout.layouts.exported' => ({required Object location}) => 'Disposition enregistrée dans ${location}',
			'operation.layout.layouts.exportFailed' => ({required Object error}) => 'Impossible d\'exporter la disposition : ${error}',
			'operation.layout.layouts.importTitle' => 'Importer une disposition',
			'operation.layout.layouts.importFromOtherView' => ({required Object view}) => 'Conçue pour la vue ${view} : les panneaux propres à cette vue sont laissés de côté.',
			'operation.layout.layouts.viewHome' => 'Accueil',
			'operation.layout.layouts.viewOperation' => 'Opération',
			'operation.layout.layouts.viewLogs' => 'Journaux',
			'operation.layout.layouts.viewChase' => 'Chasse',
			'operation.layout.layouts.importAsNew' => 'Comme nouvelle disposition',
			'operation.layout.layouts.importReplace' => 'À la place de cette disposition',
			'operation.layout.layouts.importAdd' => 'En ajout à cette disposition',
			'operation.layout.layouts.importAddHint' => 'Les panneaux sont placés dans une nouvelle colonne à droite.',
			'operation.layout.layouts.importPick' => 'Panneaux à importer',
			'operation.layout.layouts.importReplaceSettings' => 'Remplacer les paramètres des panneaux déjà configurés ici',
			'operation.layout.layouts.importAction' => 'Importer',
			'operation.layout.layouts.importUnreadable' => ({required Object filename, required Object problem}) => '${filename} n\'est pas une disposition que cette application peut lire : ${problem}',
			'operation.layout.layouts.problemNotYaml' => ({required Object line}) => 'le texte n\'est pas du YAML valide (ligne ${line})',
			'operation.layout.layouts.problemNotLayoutFile' => 'ce n\'est pas un fichier de disposition Ham2K',
			'operation.layout.layouts.problemNewerVersion' => 'il a été écrit par une version plus récente de l\'application',
			'operation.layout.layouts.problemNoArrangement' => 'il ne contient aucun agencement',
			'operation.layout.layouts.problemMalformed' => 'une partie ne respecte pas le format de disposition',
			'operation.layout.layouts.problemTooLarge' => 'il est trop volumineux',
			'operation.layout.layouts.importPickerFailed' => ({required Object error}) => 'Impossible d\'ouvrir le fichier : ${error}',
			'operation.layout.layouts.importFailed' => ({required Object error}) => 'Impossible d\'importer la disposition : ${error}',
			'operation.layout.layouts.duplicateFailed' => ({required Object error}) => 'Impossible de copier la disposition : ${error}',
			'operation.layout.layouts.importNothing' => 'Aucun panneau choisi, rien n\'a donc été importé.',
			'operation.layout.layouts.importSkipped' => ({required Object panels}) => 'Laissés de côté : ${panels}',
			'operation.layout.layouts.importKeptPinned' => ({required Object panels}) => '${panels} conservé : l\'agencement pour petit écran ne peut pas s\'en passer.',
			'operation.layout.layouts.notOffered' => 'Non disponible dans cette vue',
			'operation.layout.layouts.alreadyPlaced' => 'Déjà dans cette disposition',
			'operation.layout.layouts.needsExtension' => ({required Object name}) => 'Nécessite ${name}',
			'operation.layout.layouts.listRecoveredTitle' => 'Impossible de lire les noms des dispositions',
			'operation.layout.layouts.listRecoveredBody' => 'La liste des dispositions de cette vue n\'a pas pu être lue. Toutes les dispositions sont encore là, numérotées à la place de leur nom.',
			'operation.layout.editLayout' => 'Modifier la disposition',
			'operation.layout.editingLayout' => 'Modification de la disposition',
			'operation.layout.editingLayoutShort' => 'Modification',
			'operation.layout.revertLayout' => 'Abandonner les modifications de la disposition',
			'operation.layout.done' => 'Terminé',
			'operation.layout.layoutUnreadableTitle' => 'Impossible de lire la disposition',
			'operation.layout.layoutUnreadableBody' => 'Votre disposition enregistrée n\'a pas pu être lue, l\'agencement par défaut est donc affiché à la place. Il ne remplacera votre original que si vous choisissez de le conserver.',
			'operation.layout.layoutUnreadableAction' => 'Utiliser cette disposition',
			'operation.layout.panelRenderFailed' => ({required Object panel}) => 'Impossible d\'afficher ${panel}',
			'operation.layout.panelOverCharacters' => ({required Object panel, required Object max}) => 'Impossible d\'afficher ${panel} : le panneau a envoyé plus de ${max} caractères',
			'operation.layout.panelOverElements' => ({required Object panel, required Object max}) => 'Impossible d\'afficher ${panel} : son illustration contient plus de ${max} éléments',
			'operation.layout.panelOverDepth' => ({required Object panel, required Object max}) => 'Impossible d\'afficher ${panel} : son illustration est imbriquée sur plus de ${max} niveaux',
			'operation.layout.panelNotArtwork' => ({required Object panel}) => 'Impossible d\'afficher ${panel} : son illustration n\'est pas autonome',
			'operation.layout.panelOverLayers' => ({required Object panel, required Object max}) => 'Impossible d\'afficher ${panel} : sa scène contient plus de ${max} couches',
			'operation.layout.panelOverControls' => ({required Object panel, required Object max}) => 'Impossible d\'afficher ${panel} : sa scène contient plus de ${max} contrôles',
			'operation.layout.panelOverItems' => ({required Object panel, required Object max}) => 'Impossible d\'afficher ${panel} : une partie de sa scène contient plus de ${max} entrées',
			'operation.layout.panelOverStringLength' => ({required Object panel, required Object max}) => 'Impossible d\'afficher ${panel} : une chaîne de la scène dépasse ${max} caractères',
			'operation.layout.panelOverLayoutDepth' => ({required Object panel, required Object max}) => 'Impossible d\'afficher ${panel} : sa disposition est imbriquée sur plus de ${max} niveaux',
			'operation.layout.panelRenderRetry' => 'Réessayer',
			'operation.layout.panelActionFailed' => 'L\'action de ce panneau a échoué. Réessayez.',
			'operation.layout.panels.loggingDescription' => 'Le journal et les champs de saisie',
			'operation.layout.panels.infoDescription' => 'Ce que nous savons de la station contactée',
			'operation.layout.panels.infoTheme' => 'Thème',
			'operation.layout.panels.infoThemeApp' => 'Automatique',
			'operation.layout.panels.infoThemeGray' => 'Gris',
			'operation.layout.panels.infoThemeMuted' => 'Atténué',
			'operation.layout.panels.infoThemeContrast' => 'Contraste',
			'operation.layout.panels.infoThemeTeal' => 'Bleu canard',
			'operation.layout.panels.infoChecklistStyle' => 'Style de la liste de contrôle',
			'operation.layout.panels.infoHighlightPending' => 'Mettre en évidence les éléments en attente',
			'operation.layout.panels.infoHighlightWorked' => 'Mettre en évidence les éléments contactés',
			'operation.layout.panels.spotsDescription' => 'Les spots des clusters et des programmes d\'activité',
			'operation.layout.panels.mapDescription' => 'Où se trouvent les contacts',
			'operation.layout.panels.summariesDescription' => 'Les statistiques et scores de l\'opération, dans les sections et l\'ordre de votre choix',
			'operation.layout.panels.summariesSections' => 'Sections et ordre',
			'operation.layout.panels.summariesDays' => 'Chaque jour',
			'operation.layout.panels.summariesReset' => 'Réinitialiser la liste',
			'operation.layout.panels.summariesAllHidden' => 'Toutes les sections sont masquées. Choisissez celles à afficher dans les paramètres de ce panneau.',
			'operation.layout.panels.clockDescription' => 'Un cadran d\'horloge, dans n\'importe quel fuseau horaire',
			'operation.layout.panels.clockFace' => 'Cadran',
			'operation.layout.panels.clockFaceLcd' => 'LCD',
			'operation.layout.panels.clockFaceAnalog' => 'Analogique',
			'operation.layout.panels.clockZone' => 'Fuseau horaire',
			'operation.layout.panels.clockZoneUtc' => 'UTC',
			'operation.layout.panels.clockZoneDevice' => 'Cet appareil',
			'operation.layout.panels.clockShowSeconds' => 'Afficher les secondes',
			'operation.layout.panels.weatherDescription' => 'Les conditions actuelles et celles des huit prochaines heures, là où vous opérez',
			'operation.layout.panels.weatherUseOperationLocation' => 'Utiliser l\'emplacement de l\'opération',
			'operation.layout.panels.weatherLocation' => 'Emplacement',
			'operation.layout.panels.weatherLocationDescription' => 'Une grille (FN31pr) ou lat,lon. Ignoré tant que « Utiliser l\'emplacement de l\'opération » est coché.',
			'operation.layout.panels.weatherNoLocation' => 'Aucun emplacement défini. Donnez un emplacement à ce panneau dans ses paramètres, ou placez-le dans une opération qui en a un.',
			'operation.layout.panels.weatherBadLocation' => ({required Object location}) => 'Impossible de lire l\'emplacement ${location}. Utilisez une grille comme FN31pr, ou 42.36,-71.06.',
			'operation.layout.panels.weatherUnreachable' => 'Impossible de joindre Open-Meteo — pas de réseau ? Nouvel essai sous peu.',
			'operation.layout.panels.weatherUnreadable' => 'Open-Meteo a répondu, mais sans rien de lisible. Nouvel essai sous peu.',
			'operation.layout.panels.weatherGusts' => ({required Object speed}) => 'rafales ${speed}',
			'operation.layout.panels.panelAgeNow' => 'à l\'instant',
			'operation.layout.panels.panelAgeMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'il y a ${count} min', other: 'il y a ${count} min', ), 
			'operation.layout.panels.panelAgeHours' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'il y a ${count} h', other: 'il y a ${count} h', ), 
			'operation.layout.panels.weatherConditions.unknown' => 'Inconnu',
			'operation.layout.panels.weatherConditions.sunny' => 'Ensoleillé',
			'operation.layout.panels.weatherConditions.clear' => 'Dégagé',
			'operation.layout.panels.weatherConditions.mainlySunny' => 'Plutôt ensoleillé',
			'operation.layout.panels.weatherConditions.mainlyClear' => 'Plutôt dégagé',
			'operation.layout.panels.weatherConditions.partlyCloudy' => 'Partiellement nuageux',
			'operation.layout.panels.weatherConditions.cloudy' => 'Nuageux',
			'operation.layout.panels.weatherConditions.foggy' => 'Brouillard',
			'operation.layout.panels.weatherConditions.rimeFog' => 'Brouillard givrant',
			'operation.layout.panels.weatherConditions.lightDrizzle' => 'Bruine légère',
			'operation.layout.panels.weatherConditions.drizzle' => 'Bruine',
			'operation.layout.panels.weatherConditions.heavyDrizzle' => 'Bruine forte',
			'operation.layout.panels.weatherConditions.lightFreezingDrizzle' => 'Bruine verglaçante légère',
			'operation.layout.panels.weatherConditions.freezingDrizzle' => 'Bruine verglaçante',
			'operation.layout.panels.weatherConditions.lightRain' => 'Pluie légère',
			'operation.layout.panels.weatherConditions.rain' => 'Pluie',
			'operation.layout.panels.weatherConditions.heavyRain' => 'Pluie forte',
			'operation.layout.panels.weatherConditions.lightFreezingRain' => 'Pluie verglaçante légère',
			'operation.layout.panels.weatherConditions.freezingRain' => 'Pluie verglaçante',
			'operation.layout.panels.weatherConditions.lightSnow' => 'Neige légère',
			'operation.layout.panels.weatherConditions.snow' => 'Neige',
			'operation.layout.panels.weatherConditions.heavySnow' => 'Neige forte',
			'operation.layout.panels.weatherConditions.snowGrains' => 'Neige en grains',
			'operation.layout.panels.weatherConditions.lightShowers' => 'Averses légères',
			'operation.layout.panels.weatherConditions.showers' => 'Averses',
			'operation.layout.panels.weatherConditions.heavyShowers' => 'Averses fortes',
			'operation.layout.panels.weatherConditions.lightSnowShowers' => 'Averses de neige légères',
			'operation.layout.panels.weatherConditions.snowShowers' => 'Averses de neige',
			'operation.layout.panels.weatherConditions.thunderstorm' => 'Orage',
			'operation.layout.panels.weatherConditions.lightThunderstormsWithHail' => 'Orages faibles avec grêle',
			'operation.layout.panels.weatherConditions.thunderstormWithHail' => 'Orage avec grêle',
			'operation.layout.panels.websiteDescription' => 'Une page web de votre choix, dans un volet',
			'operation.layout.panels.websiteUrl' => 'Adresse',
			'operation.layout.panels.websiteRefresh' => 'Rafraîchissement',
			'operation.layout.panels.websiteRefreshNever' => 'Jamais',
			'operation.layout.panels.websiteRefresh1' => 'Toutes les minutes',
			'operation.layout.panels.websiteRefresh5' => 'Toutes les 5 minutes',
			'operation.layout.panels.websiteRefresh15' => 'Toutes les 15 minutes',
			'operation.layout.panels.websiteTitle' => 'Nom du panneau',
			'operation.layout.panels.websiteRefreshNow' => 'Rafraîchir maintenant',
			'operation.layout.panels.websiteNoUrl' => 'Pas encore d\'adresse. Ouvrez les paramètres de ce panneau pour choisir une page.',
			'operation.layout.panels.websiteBadUrl' => 'Cela ne ressemble pas à une adresse web. Elle doit commencer par https://',
			'operation.layout.panels.websiteNotHttps' => 'Seules les adresses https:// peuvent être affichées ici.',
			'operation.layout.panels.websiteUnsupported' => 'Les pages web ne peuvent pas être affichées dans un panneau sur ce système.',
			'operation.layout.panels.websiteOpenExternally' => 'Ouvrir dans le navigateur',
			'operation.layout.panels.websiteLoadFailed' => ({required Object reason}) => 'Impossible de charger la page : ${reason}',
			'operation.layout.panels.websiteBack' => ({required Object site}) => 'Retour à ${site}',
			'operation.layout.panels.remoteScreenDescription' => 'Un écran, une application ou une fenêtre partagés par un autre de vos appareils.',
			'operation.layout.panels.remoteScreenTarget' => 'Écran',
			'operation.layout.panels.remoteScreenChoose' => 'Choisir un écran…',
			'operation.layout.panels.remoteScreenPickerTitle' => 'Écrans partagés',
			'operation.layout.panels.remoteScreenPickerEmpty' => 'Aucun de vos appareils ne partage d\'écran. Activez Partager les écrans et les fenêtres dans Paramètres → Autres appareils, sur l\'appareil que vous voulez voir.',
			'operation.layout.panels.remoteScreenUnset' => 'Aucun écran choisi. Ouvrez les paramètres de ce panneau pour en choisir un parmi ceux que partagent vos autres appareils.',
			'operation.layout.panels.remoteScreenConnecting' => 'Connexion…',
			'operation.layout.panels.remoteScreenPeerAway' => 'L\'autre appareil n\'est pas connecté pour le moment.',
			'operation.layout.panels.remoteScreenNotOffered' => 'L\'autre appareil a cessé de partager cet écran.',
			'operation.layout.panels.remoteScreenNoListener' => 'L\'autre appareil ne peut pas accepter de connexions — vérifiez son pare-feu.',
			'operation.layout.panels.remoteScreenNoLan' => 'Les écrans ne sont partagés que sur le réseau local, pas en Bluetooth.',
			'operation.layout.panels.remoteScreenRefused' => 'L\'autre appareil a refusé de partager cet écran.',
			'operation.layout.panels.remoteScreenAdjust' => 'Ajuster la vue',
			'operation.layout.panels.remoteScreenDetail' => 'Détail',
			'operation.layout.panels.remoteScreenDetailStandard' => 'Standard',
			'operation.layout.panels.remoteScreenDetailHigh' => 'Élevé',
			'operation.layout.panels.remoteScreenDetailMaximum' => 'Maximum',
			'operation.layout.panels.remoteScreenAdjustDone' => 'OK',
			'operation.layout.panels.remoteScreenZoomIn' => 'Zoom avant',
			'operation.layout.panels.remoteScreenZoomOut' => 'Zoom arrière',
			'operation.layout.panels.remoteScreenStopped' => 'Cet écran ou cette fenêtre n\'est plus affiché.',
			'operation.layout.panels.remoteScreenCaptureFailed' => 'L\'autre appareil n\'a pas pu capturer cet écran — il lui faut peut-être l\'autorisation d\'enregistrement de l\'écran.',
			'operation.layout.panels.remoteScreenNoAnswer' => 'L\'autre appareil n\'a pas répondu. Le partage d\'écran n\'y est peut-être pas activé.',
			'operation.layout.panels.remoteScreenNoMedia' => 'Impossible d\'ouvrir une connexion pour l\'image. Vérifiez le pare-feu de cet appareil.',
			'operation.layout.panels.remoteScreenWrongAddress' => 'L\'autre appareil a refusé la connexion pour l\'image parce qu\'elle provenait d\'une autre adresse réseau. Si cet appareil est sur plusieurs réseaux, n\'en utilisez qu\'un seul.',
			'operation.layout.panels.solarDescription' => 'Conditions solaires et géomagnétiques, avec la propagation bande par bande',
			'operation.layout.panels.solarUnreachable' => 'Impossible de joindre hamqsl.com — pas de réseau ? Nouvel essai sous peu.',
			'operation.layout.panels.solarUnreadable' => 'hamqsl.com a répondu, mais sans relevé exploitable. Nouvel essai sous peu.',
			'operation.layout.panels.solarAIndex' => 'A',
			'operation.layout.panels.solarKIndex' => 'Kp',
			'operation.layout.panels.solarBandDay' => 'Jour',
			'operation.layout.panels.solarBandNight' => 'Nuit',
			'operation.layout.panels.solarBandGood' => 'Bonne',
			'operation.layout.panels.solarBandFair' => 'Moyenne',
			'operation.layout.panels.solarBandPoor' => 'Mauvaise',
			'operation.layout.panels.solarSources' => ({required Object primary, required Object secondary}) => 'Sources : ${primary}, ${secondary}',
			'operation.layout.panels.remoteScreenDegraded' => 'La connexion peine — des images sont sautées.',
			'operation.layout.panels.remoteScreenStalled' => 'Les images ne passent plus — cette connexion est peut-être trop lente.',
			'operation.layout.panels.radioDescription' => 'La face avant d\'une radio — fréquence, mode et puissance, sous pilotage CAT',
			'operation.layout.panels.radioStyle' => 'Style',
			'operation.layout.panels.radioStyleLcd' => 'LCD',
			'operation.layout.panels.radioStyleModern' => 'Moderne',
			'operation.layout.panels.radioRadio' => 'Radio',
			'operation.layout.panels.radioAutoNamed' => ({required Object name}) => 'VFO A — ${name}',
			'operation.layout.panels.radioAutoNone' => 'VFO A — aucune radio désignée',
			'operation.layout.panels.radioNoRadio' => 'Aucune radio à afficher. Choisissez-en une dans les paramètres de ce panneau, ou ajoutez-en une dans Configuration de la station.',
			'operation.layout.panels.radioNotConfigured' => 'Cette radio n\'est pas encore configurée. Choisissez son port ou son adresse dans Configuration de la station.',
			'operation.layout.panels.radioNoFrequency' => '—',
			'operation.layout.panels.radioOff' => 'Radio non connectée',
			'operation.layout.panels.radioWatts' => 'W',
			'operation.layout.panels.radioConnect' => 'Connecter cette radio',
			'operation.layout.panels.radioDisconnect' => 'Déconnecter cette radio',
			'operation.layout.panels.radioStopConnecting' => 'Arrêter la connexion de cette radio',
			'operation.layout.panels.radioStale' => 'AUCUNE DONNÉE',
			'operation.layout.panels.radioTransmitting' => 'TX',
			'operation.layout.panels.radioSwr' => 'ROS',
			'operation.layout.panels.radioAlc' => 'ALC',
			'operation.layout.panels.radioComp' => 'COMP',
			'operation.layout.panels.radioVolts' => 'V',
			'operation.layout.panels.radioSwrHigh' => 'ROS élevé',
			'operation.layout.panels.rotatorNoRotator' => 'Aucun rotor à afficher. Choisissez-en un dans les paramètres de ce panneau, ou ajoutez-en un dans Configuration de la station.',
			'operation.layout.panels.rotatorNoLocation' => 'Aucun emplacement sur lequel centrer la carte. Définissez-en un dans les paramètres de ce panneau.',
			'operation.layout.panels.rotatorDisconnected' => 'déconnecté',
			'operation.layout.panels.rotatorNoReading' => '—',
			'operation.layout.panels.rotatorNotResponding' => 'ne répond pas',
			'operation.layout.panels.rotatorResetView' => 'Réafficher toute la carte',
			'operation.layout.panels.mapResetView' => 'Revenir à la vue propre au panneau',
			'operation.layout.panels.rotatorElevation' => ({required Object degrees}) => '${degrees}° él',
			'operation.layout.panels.rotatorNorth' => 'N',
			'operation.layout.panels.rotatorEast' => 'E',
			'operation.layout.panels.rotatorSouth' => 'S',
			'operation.layout.panels.rotatorWest' => 'O',
			'operation.layout.htmlPanelUnsupported' => 'Ce panneau nécessite une vue web, que cette plateforme ne fournit pas',
			'operation.layout.htmlPanelUnsupportedOnWeb' => 'Ce panneau nécessite un bac à sable que la version web ne peut pas fournir',
			'operation.export.title' => 'Exports de l\'opération',
			'operation.export.titleWithCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Exports de l\'opération : ${n} QSO', other: 'Exports de l\'opération : ${n} QSOs', ), 
			'operation.export.logTitle' => 'Exports du journal',
			'operation.export.chaseTitle' => 'Exports de chasse',
			'operation.export.filesTitle' => 'Exports de fichiers',
			'operation.export.cloudSync' => 'Synchronisation cloud Ham2K',
			'operation.export.syncNow' => 'Synchroniser maintenant',
			'operation.export.syncOff' => 'La synchronisation est désactivée',
			'operation.export.syncFailed' => ({required Object error}) => 'Échec de la synchronisation : ${error}',
			'operation.export.syncNotRun' => 'La synchronisation n\'a pas été lancée. Vérifiez Synchronisation cloud Ham2K dans les Paramètres.',
			'operation.export.syncedOperation' => 'L\'opération est synchronisée',
			'operation.export.unsyncedOperation' => 'L\'opération a des modifications non synchronisées',
			'operation.export.qsosInOperation' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${n} QSO dans cette opération', other: '${n} QSOs dans cette opération', ), 
			'operation.export.qsosToExport' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${n} QSO à exporter', other: '${n} QSOs à exporter', ), 
			'operation.export.progressTitle' => 'Exportation',
			'operation.export.progressCount' => ({required num count, required Object done, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${done} sur ${n} QSO', other: '${done} sur ${n} QSOs', ), 
			'operation.export.qsosSynced' => ({required Object total}) => 'Les ${total} QSOs sont synchronisés',
			'operation.export.qsosPending' => ({required Object pending, required Object total}) => '${pending} QSOs sur ${total} en attente de synchronisation',
			'operation.export.eventsSynced' => ({required Object total}) => '${total} marqueurs d\'événement synchronisés',
			'operation.export.eventsPending' => ({required Object pending, required Object total}) => '${pending} marqueurs d\'événement sur ${total} en attente',
			'operation.export.loading' => 'Chargement des options d\'export…',
			'operation.export.noOptions' => 'Aucun format d\'export disponible (le moteur d\'extensions est encore en cours de démarrage ?)',
			'operation.export.nothingLogged' => 'Rien à exporter pour l\'instant — cette opération n\'a aucun QSO.',
			'operation.export.share' => 'Partager',
			'operation.export.saveFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Enregistrer ${n} fichier', other: 'Enregistrer ${n} fichiers', ), 
			'operation.export.shareFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Partager ${n} fichier', other: 'Partager ${n} fichiers', ), 
			'operation.export.exportFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Exporter ${n} fichier', other: 'Exporter ${n} fichiers', ), 
			'operation.export.downloadFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Télécharger ${n} fichier', other: 'Télécharger ${n} fichiers', ), 
			'operation.export.saveCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Enregistrer ${n} fichier fusionné', other: 'Enregistrer ${n} fichiers fusionnés', ), 
			'operation.export.saveAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Enregistrer ${n} fichier', other: 'Enregistrer les ${n} fichiers', ), 
			'operation.export.shareCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Partager ${n} fichier fusionné', other: 'Partager ${n} fichiers fusionnés', ), 
			'operation.export.shareAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Partager ${n} fichier', other: 'Partager les ${n} fichiers', ), 
			'operation.export.exportCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Exporter ${n} fichier fusionné', other: 'Exporter ${n} fichiers fusionnés', ), 
			'operation.export.exportAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Exporter ${n} fichier', other: 'Exporter les ${n} fichiers', ), 
			'operation.export.downloadCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Télécharger ${n} fichier fusionné', other: 'Télécharger ${n} fichiers fusionnés', ), 
			'operation.export.downloadAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Télécharger ${n} fichier', other: 'Télécharger les ${n} fichiers', ), 
			'operation.export.saveOne' => ({required Object name}) => 'Enregistrer ${name}',
			'operation.export.shareOne' => ({required Object name}) => 'Partager ${name}',
			'operation.export.exportOne' => ({required Object name}) => 'Exporter ${name}',
			'operation.export.downloadOne' => ({required Object name}) => 'Télécharger ${name}',
			'operation.export.stashFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Stocker ${n} fichier', other: 'Stocker ${n} fichiers', ), 
			'operation.export.stashCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Stocker ${n} fichier fusionné', other: 'Stocker ${n} fichiers fusionnés', ), 
			'operation.export.stashAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Stocker ${n} fichier', other: 'Stocker les ${n} fichiers', ), 
			'operation.export.settingsButton' => 'Paramètres d\'export',
			'operation.export.settingsTitle' => 'Paramètres d\'export',
			'operation.export.compactFileNames.title' => 'Utiliser des noms de fichiers compacts',
			'operation.export.compactFileNames.descriptionOn' => 'Noms courts conçus pour les outils de téléversement, comme N0CALL@US-1234-20260727.adi',
			'operation.export.compactFileNames.descriptionOff' => 'Noms lisibles, comme 2026-07-27 N0CALL at US-1234.adi',
			'operation.export.includePrivateData.title' => 'Inclure les infos privées',
			'operation.export.includePrivateData.descriptionOn' => 'Les noms, adresses, e-mails, grilles et notes sont inclus',
			'operation.export.includePrivateData.descriptionOff' => 'Les noms, adresses, e-mails, grilles et notes sont laissés de côté',
			'operation.export.includePrivateData.note' => 'L\'export ADIF complet inclut toujours tout',
			'operation.export.resultTitle' => 'Export terminé',
			'operation.export.resultFailedTitle' => 'Échec de l\'export',
			'operation.export.resultPartialTitle' => 'Export incomplet',
			'operation.export.replaceTitle' => 'Remplacer les fichiers existants ?',
			'operation.export.replace' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${names} est déjà dans ce dossier. Le remplacer ?', other: '${count} de ces fichiers sont déjà dans ce dossier : ${names}. Les remplacer ?', ), 
			'operation.export.replaceConfirm' => 'Remplacer',
			'operation.export.notGenerated' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Impossible de créer ce fichier :', other: 'Impossible de créer ces fichiers :', ), 
			'operation.export.saveSuccess' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${n} fichier exporté vers ${path}', other: '${n} fichiers exportés vers ${path}', ), 
			'operation.export.saveSuccessNamed' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${n} fichier exporté : ${path}', other: '${n} fichiers exportés : ${path}', ), 
			'operation.export.shareSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${n} fichier partagé', other: '${n} fichiers partagés', ), 
			'operation.export.downloadSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${n} fichier téléchargé', other: '${n} fichiers téléchargés', ), 
			'operation.export.exportFailed' => ({required Object error}) => 'Échec de l\'export : ${error}',
			'operation.export.stash.needsEmailTitle' => 'Ajoutez d\'abord une adresse e-mail',
			'operation.export.stash.needsEmailBody' => 'Ham2K File Stash envoie vos fichiers à l\'adresse e-mail de votre compte LoFi, et c\'est avec elle que vous vous connectez sur stash.ham2k.net. Votre compte n\'a pas encore d\'adresse confirmée — ajoutez-la dans Paramètres › Synchronisation cloud.',
			'operation.export.stash.openSyncSettings' => 'Ouvrir Synchronisation cloud',
			'operation.export.stash.replaceTitle' => 'Le dépôt récent sera remplacé',
			'operation.export.stash.replaceBody' => ({required Object name}) => 'Vous avez envoyé « ${name} » il y a moins de 6 heures et il n\'a pas encore été téléchargé. Les comptes gratuits ne conservent qu\'un seul dépôt à la fois, un nouvel envoi le remplacera donc.',
			'operation.export.stash.replaceConfirm' => 'Envoyer quand même',
			'operation.export.stash.failedTitle' => 'Impossible d\'envoyer vers Ham2K File Stash',
			'operation.export.stash.sentTitle' => 'Envoyé vers Ham2K File Stash',
			'operation.export.stash.retrieve' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Vous pouvez récupérer ce fichier en vous rendant sur **[stash.ham2k.net](https://stash.ham2k.net)** depuis n\'importe quel navigateur.', other: 'Vous pouvez récupérer ces fichiers en vous rendant sur **[stash.ham2k.net](https://stash.ham2k.net)** depuis n\'importe quel navigateur.', ), 
			'operation.export.stash.mayHaveArrived' => 'Aucune réponse du dépôt — le fichier est peut-être arrivé quand même. Vérifiez stash.ham2k.net avant de l\'envoyer à nouveau',
			'operation.export.stash.notSent' => 'non envoyé',
			'operation.export.stash.notArrived' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Ce fichier n\'est pas arrivé :', other: 'Ces ${n} fichiers ne sont pas arrivés :', ), 
			'operation.export.stash.emailOffer' => 'Ou, pour plus de commodité, nous pouvons vous envoyer un e-mail avec un lien direct.',
			'operation.export.stash.emailMe' => 'M’envoyer un lien par e-mail',
			'operation.export.stash.emailSent' => 'Nous vous avons envoyé un lien de téléchargement par e-mail.',
			'operation.export.stash.emailFailed' => ({required Object error}) => 'Impossible d\'envoyer l\'e-mail : ${error}',
			'operation.export.stash.freeTier' => 'Les comptes gratuits ne peuvent conserver qu’un seul dépôt à la fois. Les abonnés peuvent en conserver autant qu’ils le souhaitent.',
			'operation.export.stash.sentStatus' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${n} fichier envoyé vers Ham2K File Stash (stash.ham2k.net)', other: '${n} fichiers envoyés vers Ham2K File Stash (stash.ham2k.net)', ), 
			'operation.export.push.title' => 'Synchronisation et envoi vers les services',
			'operation.export.push.pushOnlyTitle' => 'Envoi vers les services',
			'operation.export.push.toSend' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${n} QSO à envoyer', other: '${n} QSOs à envoyer', ), 
			'operation.export.push.toDelete' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${n} à supprimer', other: '${n} à supprimer', ), 
			'operation.export.push.toSendTo' => ({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${n} QSO à envoyer vers ${destination}', other: '${n} QSOs à envoyer vers ${destination}', ), 
			'operation.export.push.allSent' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${n} QSO envoyé', other: 'Les ${n} QSOs ont été envoyés', ), 
			'operation.export.push.allSentTo' => ({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${n} QSO envoyé vers ${destination}', other: 'Les ${n} QSOs ont été envoyés vers ${destination}', ), 
			'operation.export.push.sentSoFar' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${n} QSO envoyé', other: '${n} QSOs envoyés', ), 
			'operation.export.push.nothingToSend' => 'Rien à envoyer',
			'operation.export.push.done' => 'Terminé',
			'operation.export.push.pending' => ({required Object count}) => '${count} en attente',
			'operation.export.push.completed' => ({required Object count}) => '${count} terminés',
			'operation.export.push.button' => 'Envoyer',
			'operation.export.push.buttonFor' => ({required Object name}) => 'Envoyer : ${name}',
			'operation.export.push.progress' => ({required Object done, required Object total}) => 'Envoi de ${done} sur ${total}…',
			'operation.export.push.failed' => ({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${n} échec : ${error}', other: '${n} échecs, le premier : ${error}', ), 
			'operation.export.push.pushFailed' => ({required Object error}) => 'Échec de l\'envoi : ${error}',
			'operation.export.push.timedOut' => 'Le service a mis trop de temps à répondre, l\'envoi s\'est donc arrêté. Relancez l\'envoi pour terminer.',
			'operation.export.push.loadFailed' => ({required Object error}) => 'Impossible de vérifier les services : ${error}',
			'operation.export.push.checkFailed' => 'Impossible de vérifier',
			'operation.export.push.review' => 'Examiner',
			'operation.export.push.reviewFor' => ({required Object name}) => 'Examiner les QSOs que ${name} n\'a pas acceptés',
			'operation.export.push.reviewNotKept' => 'Pour des raisons inattendues, la liste des erreurs et autres problèmes à examiner n\'a pas pu être préparée. Relancez l\'envoi pour réessayer.',
			'operation.spots.empty' => 'Aucun spot ne correspond à vos filtres',
			'operation.spots.disabledNoLocal' => 'Spots désactivés pour cette opération, aucune entrée manuelle',
			'operation.spots.disabledLocalOff' => 'Spots désactivés pour cette opération, activez Spots locaux dans Paramètres › Spotting',
			'operation.spots.error' => ({required Object error}) => 'Échec du chargement des spots : ${error}',
			'operation.spots.unknownBand' => 'Autre',
			'operation.spots.auto' => 'Automatique',
			'operation.spots.autoValue' => ({required Object value}) => 'Automatique (actuellement ${value})',
			'operation.spots.valueAuto' => ({required Object value}) => '${value} (auto)',
			'operation.spots.any' => 'Tous',
			'operation.spots.allBands' => 'Toutes les bandes',
			'operation.spots.allModes' => 'Tous les modes',
			'operation.spots.phoneAndCw' => 'Phonie et CW',
			'operation.spots.spotsCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} spot', other: '${count} spots', ), 
			'operation.spots.spotsCountFiltered' => ({required Object count, required Object total}) => 'Affichage de ${count} spots sur ${total}',
			'operation.spots.pendingUpdates' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Rafraîchissez pour voir ${count} mise à jour', other: 'Rafraîchissez pour voir ${count} mises à jour', ), 
			'operation.spots.ageMinutes' => ({required Object minutes}) => '${minutes} minutes',
			'operation.spots.callsOfNote' => 'Notes sur les indicatifs',
			'operation.spots.yourSpots' => 'Vos spots',
			'operation.spots.picks' => 'Sélection des assistants',
			'operation.spots.hiddenByAssistants' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} spot masqué par ${names}', other: '${count} spots masqués par ${names}', ), 
			'operation.spots.showHidden' => 'Afficher',
			'operation.spots.hideHidden' => 'Masquer',
			'operation.spots.allSpots' => 'Tous les spots',
			'operation.spots.continents.af' => 'Afrique',
			'operation.spots.continents.as' => 'Asie',
			'operation.spots.continents.eu' => 'Europe',
			'operation.spots.continents.na' => 'Amérique du Nord',
			'operation.spots.continents.oc' => 'Océanie',
			'operation.spots.continents.sa' => 'Amérique du Sud',
			'operation.spots.continents.an' => 'Antarctique',
			'operation.spots.filters.title' => 'Filtrer les spots',
			'operation.spots.filters.band' => 'Bande',
			'operation.spots.filters.mode' => 'Mode',
			'operation.spots.filters.age' => 'Âge',
			'operation.spots.filters.sources' => 'Sources',
			'operation.spots.filters.continent' => 'Continent',
			'operation.spots.filters.sorting' => 'Tri',
			'operation.spots.filters.sortByTime' => 'Par heure du spot',
			'operation.spots.filters.sortByFrequency' => 'Par fréquence',
			'operation.spots.filters.sortByWanted' => 'Les plus recherchés',
			'operation.spots.filters.groupByBand' => 'Grouper par bande',
			'operation.spots.filters.groupCallsWithNotes' => 'Grouper les indicatifs avec notes',
			'operation.spots.filters.alertingOnly' => 'Seulement les spots avec alertes',
			'operation.spots.filters.sourceNoReply' => 'Aucune réponse',
			'operation.spots.filters.sourceError' => 'Erreur',
			'operation.spots.filters.sourceLocal' => 'Saisis ici',
			'operation.spots.unavailableTitle' => 'Spots indisponibles',
			'operation.spots.unavailableText' => ({required Object sources}) => 'Aucune réponse de ${sources}.',
			'operation.spots.failedTitle' => 'Erreur de source de spots',
			'operation.spots.failedText' => ({required Object sources}) => 'Erreur renvoyée par ${sources}.',
			'operation.spots.slideLogIt' => 'Enregistrer',
			'operation.spots.slideIgnore' => 'Ignorer',
			'operation.spots.slideRestore' => 'Restaurer',
			'operation.spots.logConflict.title' => 'Le panneau de saisie est occupé',
			'operation.spots.logConflict.editingBody' => 'Vous modifiez un contact enregistré. Enregistrer ce spot à la place, ou revenir terminer la modification ?',
			'operation.spots.logConflict.composingBody' => 'Vous avez commencé à entrer un contact. Enregistrer ce spot à la place, ou revenir terminer votre saisie ?',
			'operation.spots.logConflict.goBack' => 'Revenir',
			'operation.spots.logConflict.clearAndLog' => 'Effacer et enregistrer le spot',
			'operation.import.integrationsTitle' => 'Intégrations',
			'operation.import.integrationSettingsButton' => ({required Object title}) => 'Paramètres de ${title}',
			'operation.import.manageIntegrationExtensions' => 'Gérer vos extensions d\'intégration…',
			'operation.import.importAdifAction' => 'Importer des QSOs depuis ADIF',
			'operation.import.protocolStatusReceiving' => 'Réception de données',
			'operation.import.protocolStatusNoData' => 'Aucune donnée reçue récemment',
			'operation.import.protocolBindError' => ({required Object error}) => 'Impossible de démarrer l\'écoute : ${error}',
			'operation.import.protocolPortShared' => 'Port utilisé par une autre application',
			'operation.import.captureFailed' => ({required Object error}) => 'Les QSOs entrants n\'ont pas pu être enregistrés, nouvelle tentative en cours : ${error}',
			'operation.import.listenFor' => ({required Object program}) => 'Écouter ${program}',
			'operation.import.listenerOffer' => ({required Object program}) => 'Installez son extension pour capturer les QSOs enregistrés par ${program}',
			'operation.import.heardSectionTitle' => 'Écoute des QSOs',
			'operation.import.senderThisComputer' => 'Cet ordinateur',
			'operation.import.senderNetwork' => 'Le réseau',
			'operation.import.senderNothingHeard' => 'Rien pour l\'instant',
			'operation.import.senderComputer' => ({required Object name, required Object address}) => '${name} (${address})',
			'operation.import.thisDeviceNoAddress' => '(cet ordinateur n\'est sur aucun réseau)',
			'operation.import.senderApps' => ({required Object apps, required Object address}) => '${apps} sur ${address}',
			'operation.import.senderAppsThisComputer' => ({required Object apps}) => '${apps} sur cet ordinateur',
			'operation.import.senderAppsNetwork' => ({required Object apps}) => '${apps} sur le réseau',
			'operation.import.senderAdded' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} QSO ajouté', other: '${count} QSOs ajoutés', ), 
			'operation.import.senderWaiting' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} QSO en attente', other: '${count} QSOs en attente', ), 
			'operation.import.senderAddToOperation' => 'Ajouter à l\'opération',
			'operation.import.senderAddToChasing' => 'Ajouter à la chasse',
			'operation.import.senderStopAdding' => 'Arrêter l\'ajout',
			'operation.import.stationMismatch' => ({required Object call}) => 'Enregistré sous ${call}, qui n\'est pas la station de cette opération',
			'operation.import.stationMismatchChasing' => ({required Object call}) => 'Enregistré sous ${call}, qui n\'est pas la station de chasse',
			'operation.import.discardAction' => 'Abandonner',
			'operation.import.waitingStatus' => ({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} nouveau QSO depuis ${programs}', other: '${count} nouveaux QSOs depuis ${programs}', ), 
			'operation.import.gapDialogTitle' => 'Inclure les captures précédentes ?',
			'operation.import.gapDialogBody' => ({required Object count}) => '${count} QSOs de plus ont été capturés plus tôt, avant une interruption des données. Les inclure aussi ?',
			'operation.import.gapDialogRecentOnly' => 'Seulement les récents',
			'operation.import.gapDialogIncludeAll' => ({required Object count}) => 'Inclure les ${count}',
			'map.outlineIssue.link' => 'Un problème ?',
			'map.outlineIssue.title' => 'Signaler un problème de contour',
			'map.outlineIssue.reference' => 'Quel contour',
			'map.outlineIssue.severity' => 'Quelle gravité ?',
			'map.outlineIssue.minor' => 'Détail mineur',
			'map.outlineIssue.major' => 'Problème important',
			'map.outlineIssue.explanation' => 'Qu\'est-ce qui ne va pas ?',
			'map.outlineIssue.explanationHint' => 'Ce qui est faux dans le contour, et où',
			'map.outlineIssue.send' => 'Envoyer',
			'map.outlineIssue.sending' => 'Envoi de votre signalement — merci',
			'map.outlineIssue.copy' => 'Copier le signalement',
			'map.outlineIssue.notSent' => 'Impossible d\'envoyer le signalement',
			'map.outlineIssue.copied' => 'Signalement copié',
			'map.outlineIssue.notCopied' => 'Impossible de copier le signalement',
			'map.outlinesDisclaimer' => 'Les contours sont donnés à titre indicatif. Faites vos propres recherches !',
			'map.outlinesCredit' => ({required Object sources}) => 'Contours : ${sources}',
			'map.boundariesCredit' => ({required Object sources}) => 'Limites : ${sources}',
			'map.facilitiesCredit' => ({required Object sources}) => 'Équipements : ${sources}',
			'map.fullCredits' => 'Crédits complets des données',
			'map.fewerCredits' => 'Moins de crédits',
			'map.emptyState' => 'Pas encore d\'emplacements de QSO.\nLes QSOs avec une grille, un État ou un pays apparaîtront ici.',
			'map.unavailable' => 'La carte n\'est pas disponible pour le moment.',
			'map.qthPopupTitle' => ({required Object grid}) => 'QTH : ${grid}',
			'map.distanceKm' => ({required Object distance}) => '${distance} km',
			'map.distanceMiles' => ({required Object distance}) => '${distance} mi',
			'map.flat' => 'Plane',
			'map.globe' => 'Globe',
			'map.zoomIn' => 'Zoom avant',
			'map.zoomOut' => 'Zoom arrière',
			'map.resetNorth' => 'Remettre le nord en haut',
			'map.postcard.button' => 'Carte postale de l\'opération',
			'map.postcard.title' => ({required Object title}) => 'Carte postale pour ${title}',
			'map.postcard.portrait' => 'Portrait',
			'map.postcard.landscape' => 'Paysage',
			'map.postcard.square' => 'Carré',
			'map.postcard.save' => 'Enregistrer…',
			'map.postcard.download' => 'Télécharger',
			'map.postcard.share' => 'Partager',
			'map.postcard.copy' => 'Copier',
			'map.postcard.copied' => 'Copié dans le presse-papiers',
			'map.postcard.saved' => ({required Object path}) => 'Enregistré dans ${path}',
			'map.postcard.downloaded' => ({required Object name}) => '${name} téléchargé',
			'map.postcard.savedMany' => ({required Object count, required Object path}) => '${count} images enregistrées dans ${path}',
			'map.postcard.savedFiles' => ({required Object names}) => 'Enregistré : ${names}',
			'map.postcard.savePartial' => ({required Object error, required Object names}) => '${error} — déjà enregistré : ${names}',
			_ => null,
		} ?? switch (path) {
			'map.postcard.savePartialFirst' => ({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${error} — la première page avait déjà été enregistrée', other: '${error} — les ${count} premières pages avaient déjà été enregistrées', ), 
			'map.postcard.saveToPhotos' => 'Enregistrer dans Photos',
			'map.postcard.saveToGallery' => 'Enregistrer dans la galerie',
			'map.postcard.saveToFiles' => 'Enregistrer dans Fichiers…',
			'map.postcard.savedToPhotos' => 'Enregistré dans Photos',
			'map.postcard.savedManyToPhotos' => ({required Object count}) => '${count} images enregistrées dans Photos',
			'map.postcard.savedToGallery' => 'Enregistré dans la galerie',
			'map.postcard.savedManyToGallery' => ({required Object count}) => '${count} images enregistrées dans la galerie',
			'map.postcard.photosDenied' => 'L\'accès à Photos est désactivé pour cette application — autorisez « Ajouter des photos uniquement » dans Réglages',
			'map.postcard.photosRestricted' => 'L\'ajout à Photos est restreint sur cet appareil, par Temps d\'écran ou un profil d\'appareil',
			'map.postcard.downloadedMany' => ({required Object count}) => 'Téléchargement de ${count} images — autorisez-les si le navigateur le demande',
			'map.postcard.mapLeftOut' => 'La carte ne s\'est pas chargée, elle a donc été omise',
			'map.postcard.withMapLeftOut' => ({required Object outcome}) => '${outcome} — la carte ne s\'est pas chargée, elle a donc été omise',
			'map.postcard.continued' => ({required Object title}) => '${title} (suite)',
			'map.postcard.previousPage' => 'Page précédente',
			'map.postcard.nextPage' => 'Page suivante',
			'map.postcard.pageOf' => ({required Object page, required Object count}) => 'Page ${page} sur ${count}',
			'map.postcard.bandQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} QSO', other: '${count} QSOs', ), 
			'map.postcard.options' => 'Options de la carte postale',
			'map.postcard.bandLegend' => 'Afficher la légende des bandes',
			'map.postcard.grayline' => 'Afficher la ligne grise',
			'map.postcard.sectionsAndOrder' => 'Sections du résumé et ordre',
			'map.postcard.sectionDays' => 'Chaque jour',
			'map.postcard.reset' => 'Réinitialiser',
			'map.postcard.failed' => ({required Object error}) => 'Impossible de créer la carte postale : ${error}',
			'map.postcard.mapNotReady' => 'La carte n\'a pas fini de se charger. Vérifiez la connexion et réessayez.',
			'map.postcard.saveFailed' => ({required Object error}) => 'Impossible d\'enregistrer la carte postale : ${error}',
			'map.postcard.copyFailed' => 'Le presse-papiers n\'a pas accepté l\'image. Réessayez.',
			'map.postcard.shareFailed' => 'Impossible de partager la carte postale. Réessayez.',
			'map.postcard.fileName' => 'carte-postale',
			'mapsView.title' => 'Cartes',
			'mapsView.searchHint' => 'Rechercher des parcs, des sommets et plus',
			'mapsView.activities' => 'Activités',
			'mapsView.layers' => 'Calques',
			'mapsView.baseMap' => 'Fond de carte',
			'mapsView.satellite' => 'Satellite (Esri)',
			'mapsView.facilities' => 'Équipements des parcs',
			'mapsView.boundaries' => 'Limites',
			'mapsView.currentLocation' => 'Emplacement actuel',
			'mapsView.noMatches' => ({required Object text}) => 'Rien ne correspond à « ${text} »',
			'mapsView.picksAt' => ({required num count, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} référence à ${where}', other: '${count} références à ${where}', ), 
			'mapsView.startOperation' => 'Commencer une opération avec ces références',
			'activitiesView.title' => 'Activités',
			'activitiesView.activitiesCountZero' => 'Aucune activité sélectionnée',
			'activitiesView.activitiesCountOne' => '1 activité',
			'activitiesView.activitiesCountOther' => ({required Object count}) => '${count} activités',
			'activitiesView.empty' => 'Pas encore d\'activités — utilisez Suggestions et recherche ci-dessous pour en ajouter une',
			'activitiesView.removeActivity' => 'Retirer',
			'activitiesView.openReferenceLink' => ({required Object name}) => 'Ouvrir ${name}',
			'activitiesView.editActivity' => 'Modifier l\'activité',
			'activitiesView.chooseLocation' => 'Choisissez dans lequel de ses emplacements vous vous trouvez',
			'activitiesView.changeLocation' => ({required Object location}) => 'Emplacement : ${location}. Changer d\'emplacement',
			'activitiesView.pickedLocation' => ({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${location} (sur ${count} emplacement)', other: '${location} (sur ${count} emplacements)', ), 
			'activitiesView.manageExtensions' => 'Gérer les extensions',
			'activitiesView.manage' => 'Gérer',
			'activitiesView.activitiesTitle1' => ({required Object first}) => 'Types d\'activités : ${first}',
			'activitiesView.activitiesTitle2' => ({required Object first, required Object second}) => 'Types d\'activités : ${first} et ${second}',
			'activitiesView.activitiesTitleMore' => ({required Object first, required Object second, required Object more}) => 'Types d\'activités : ${first}, ${second} et ${more} de plus',
			'activitiesView.reference' => 'Référence',
			'activitiesView.invalidReference' => 'Invalide',
			'activitiesView.duplicateReference' => 'Déjà ajoutée',
			'activitiesView.gpsOrReference.title' => 'Quel emplacement devons-nous utiliser ?',
			'activitiesView.gpsOrReference.body' => ({required Object distance, required Object ref}) => 'Votre emplacement GPS est à ${distance} de ${ref}',
			'activitiesView.gpsOrReference.refBody' => ({required Object ref, required Object distance, required Object other}) => '${ref} est à ${distance} de ${other}',
			'activitiesView.gpsOrReference.gps' => 'Emplacement GPS',
			'activitiesView.gpsOrReference.currentGps' => 'Emplacement GPS actuel',
			'activitiesView.gpsOrReference.liveGps' => 'Emplacement GPS en direct',
			'activitiesView.gpsOrReference.liveGpsNow' => ({required Object grid}) => '${grid} actuellement — mise à jour toutes les 5 minutes',
			'activitiesView.gpsOrReference.liveGpsFailed' => 'Impossible de changer l\'emplacement GPS en direct',
			'activitiesView.searchHint' => 'Rechercher par nom, référence ou autre…',
			'activitiesView.noSuggestions' => 'Aucun résultat',
			'activitiesView.noSuggestionsHint' => 'Recherchez par nom ou numéro de référence ci-dessus',
			'activitiesView.noSuggestionsExample' => '(par exemple « sentier » ou « 4556 »)',
			'activitiesView.allOptions' => 'Types d\'activités',
			'activitiesView.determiningLocation' => 'Détermination de l\'emplacement actuel…\nEn attente du GPS pour trouver les références à proximité',
			'activitiesView.locationUnavailableTitle' => 'Données de localisation indisponibles',
			'activitiesView.locationDeniedTitle' => 'Autorisation de localisation refusée',
			'activitiesView.locationBlockedTitle' => 'Autorisation de localisation bloquée',
			'activitiesView.noNearbyReason' => 'Impossible de déterminer les références à proximité',
			'activitiesView.locationManualHint' => ({required Object icon}) => 'Appuyez sur ${icon} pour entrer votre emplacement manuellement,\nou recherchez simplement des références par nom',
			'activitiesView.locationGrantAction' => 'Autoriser l\'accès à la localisation',
			'activitiesView.locationSettingsAction' => 'Ouvrir les paramètres',
			'activitiesView.locationSettingsUnavailable' => 'Autorisez l\'accès à la localisation dans les paramètres de votre système',
			'activitiesView.locationGrantRefused' => 'Toujours pas de localisation — le système a de nouveau refusé',
			'activitiesView.searchUnavailableTitle' => 'Recherche d\'activités indisponible',
			'activitiesView.searchUnavailableReason' => 'Une extension d\'activité n\'a pas pu répondre à la recherche. Réessayez dans un instant.',
			'activitiesView.emptySheet' => 'Utilisez les suggestions et la recherche ci-dessous pour en ajouter une',
			'activitiesView.exports' => 'Exports',
			'activitiesView.exportLogs' => 'Exporter les journaux',
			'activitiesView.tools' => 'Outils',
			'activitiesView.toolsTitle' => 'Outils de l\'opération',
			'activitiesView.operationDetails' => 'Détails de l\'opération',
			'activitiesView.share' => 'Partager',
			'activitiesView.shareOperation' => 'Partager l\'opération…',
			'activitiesView.sharingOperation' => 'Partage…',
			'activitiesView.sharedOperation' => 'Opération partagée',
			'activitiesView.operatorTitle' => 'Opérateur',
			'activitiesView.joinCode' => 'Code d\'invitation',
			'activitiesView.joinCodeHint' => 'D\'autres peuvent rejoindre cette opération avec ce code',
			'activitiesView.joinCodeNotSynced' => 'Pas encore synchronisé',
			'activitiesView.joinCodeWaiting' => 'Le code arrive une fois cet appareil synchronisé.',
			'activitiesView.newJoinCode' => 'Nouveau code',
			'activitiesView.copyJoinCode' => 'Copier le code',
			'activitiesView.copiedJoinCode' => 'Code d\'invitation copié',
			'activitiesView.sharingAutoAdmit' => 'Accepter toutes les nouvelles demandes comme « lecteur »',
			'activitiesView.sharingAutoAdmitOn' => 'Toute personne ayant le code d\'invitation est ajoutée comme « lecteur », sans confirmation',
			'activitiesView.sharingAutoAdmitOff' => 'Chaque membre doit être approuvé manuellement',
			'activitiesView.shareFailed' => 'Impossible de partager cette opération',
			'activitiesView.sharingRequests' => 'Demandes',
			'activitiesView.sharingMembers' => 'Membres',
			'activitiesView.sharingRemoved' => 'Retirés',
			'activitiesView.sharingDevice' => ({required Object id}) => 'Appareil n° ${id}',
			'activitiesView.sharingDeviceNamed' => ({required Object id, required Object name}) => 'Appareil n° ${id} - ${name}',
			'activitiesView.sharingViewer' => 'Lecteur',
			'activitiesView.sharingLogger' => 'Logueur',
			'activitiesView.sharingEditor' => 'Éditeur',
			'activitiesView.sharingManager' => 'Gestionnaire',
			'activitiesView.sharingDecline' => 'Refuser',
			'activitiesView.sharingRemove' => 'Retirer',
			'activitiesView.sharingLetBackIn' => 'Réadmettre',
			'activitiesView.sharingRefusedTitle' => 'Membre inchangé',
			'activitiesView.sharingRefusedText' => 'Une autre décision concernant ce membre est arrivée en premier.',
			'activitiesView.archive' => 'Archiver',
			'activitiesView.deleteOperation' => 'Supprimer l\'opération',
			'activitiesView.undeleteOperation' => 'Restaurer l\'opération',
			'activitiesView.alreadySelected' => 'Déjà sélectionnée',
			'activitiesView.selected' => 'Sélectionnée',
			'activitiesView.pickPosition' => ({required Object index, required Object count}) => '${index} sur ${count}',
			'activitiesView.previousPick' => 'Résultat précédent',
			'activitiesView.nextPick' => 'Résultat suivant',
			'activitiesView.retiredReference' => 'Obsolète',
			'activitiesView.enableExtension' => ({required Object name}) => 'Activer ${name}',
			'activitiesView.enableExtensionHint' => 'Cette extension correspond à votre recherche, mais elle n\'est pas activée',
			'activitiesView.enableExtensionForRefHint' => 'Cette extension gère l\'une des références de cette opération, mais elle n\'est pas activée',
			'activitiesView.extensionNotRunning' => ({required Object name}) => '${name} n\'est pas en cours d\'exécution',
			'activitiesView.extensionNotRunningHint' => 'Cette extension a été désactivée, ouvrez les paramètres des extensions pour plus d\'infos',
			'activitiesView.installExtension' => ({required Object name}) => 'Installer ${name}',
			'activitiesView.installExtensionHint' => 'Cette extension correspond à votre recherche, mais elle n\'est pas installée',
			'activitiesView.onlyCatalogMatches' => 'Aucun résultat\nCertaines extensions du catalogue pourraient avoir des résultats.\nInstallez-les dans Types d\'activités ci-dessous.',
			'activitiesView.setupUnavailable' => 'Impossible de charger la configuration de cette activité — réessayez depuis Gérer',
			'activitiesView.controlsUnavailableTitle' => 'Contrôles d\'activité indisponibles',
			'activitiesView.controlsUnavailableReason' => 'Vos références sont intactes, mais leur modification est indisponible pour le moment.',
			'activitiesView.controlsUnavailableRetry' => 'Réessayer',
			'activitiesView.onlyDisabledMatches' => 'Aucun résultat\nCertaines extensions disponibles pourraient avoir des résultats.\nActivez-les dans Types d\'activités ci-dessous.',
			'activitiesView.onlyNotRunningMatches' => 'Aucun résultat\nCertaines extensions qui pourraient avoir des résultats ne sont pas en cours d\'exécution.\nConsultez Types d\'activités ci-dessous.',
			'activitiesView.mapToggle' => 'Carte',
			'activitiesView.searchToggle' => 'Recherche',
			'activitiesView.addToOperation' => 'Ajouter à l\'opération',
			'activitiesView.addToOperationShort' => 'Ajouter à l\'op.',
			'activitiesView.mapEmptyState' => 'Aucun résultat à afficher sur la carte',
			'activitiesView.mapEmptyStateHint' => 'Revenez à la liste, ou lancez une autre recherche',
			'activitiesView.integrations' => 'Intégrations',
			'loggingControls.timeUtc' => 'Heure (UTC)',
			'loggingControls.timeInvalid' => 'Heure invalide : entrez-la sous la forme 0802 ou 08:02',
			'loggingControls.dateInvalid' => 'Date invalide : entrez-la sous la forme 2026-12-12 ou 20261212',
			'loggingControls.date' => 'Date',
			'loggingControls.now' => 'Maintenant',
			'loggingControls.manualTimeSettings' => 'Heure manuelle',
			'loggingControls.manualTimeIncrement' => 'Incrément par QSO',
			'loggingControls.manualTimeIncrementNone' => 'Aucun',
			'loggingControls.manualTimeIncrementMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} minute', other: '${count} minutes', ), 
			'loggingControls.frequency' => 'Fréquence',
			'loggingControls.mode' => 'Mode',
			'loggingControls.theirCall' => 'Leur indicatif',
			'loggingControls.noteField' => 'Note',
			'loggingControls.todoField' => 'À faire',
			'loggingControls.sent' => 'Envoyé',
			'loggingControls.rcvd' => 'Reçu',
			'loggingControls.more' => 'Plus',
			'loggingControls.revert' => 'Rétablir',
			'loggingControls.undoDelete' => 'Annuler la suppression',
			'loggingControls.restore' => 'Restaurer',
			'loggingControls.wipe' => 'Effacer',
			'loggingControls.undo' => 'Annuler',
			'loggingControls.pendingDeleteTapWarning' => 'Appuyez encore une fois sur la corbeille pour supprimer ce QSO',
			'loggingControls.pendingDeleteClickWarning' => 'Cliquez encore une fois sur la corbeille pour supprimer ce QSO',
			'loggingControls.deletedQsoWarning' => 'QSO supprimé',
			'loggingControls.pendingDeleteEventTapWarning' => ({required Object kind}) => 'Appuyez encore une fois sur la corbeille pour supprimer : ${kind}',
			'loggingControls.pendingDeleteEventClickWarning' => ({required Object kind}) => 'Cliquez encore une fois sur la corbeille pour supprimer : ${kind}',
			'loggingControls.deletedEventWarning' => ({required Object kind}) => 'Supprimé : ${kind}',
			'loggingControls.timeControl' => 'Heure',
			'loggingControls.radioControl' => 'Radio',
			'loggingControls.powerControl' => 'Puissance',
			'loggingControls.notesControl' => 'Notes',
			'loggingControls.operatorControl' => 'Opérateur',
			'loggingControls.operatorField' => 'Opérateur',
			'loggingControls.stationCallsOnAir' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} indicatif', other: '${count} indicatifs', ), 
			'loggingControls.editStationCalls' => 'Modifier la liste',
			'loggingControls.stationCallsTitle' => 'Indicatifs de la station',
			'loggingControls.stationCallsHint' => 'Les indicatifs ajoutés ici comptent à partir du prochain contact. Un indicatif retiré ici conserve les contacts déjà enregistrés sous celui-ci.',
			'loggingControls.stationCallsAdd' => 'Ajouter un indicatif',
			'loggingControls.stationCallsAddButton' => 'Ajouter',
			'loggingControls.stationCallsRemove' => ({required Object call}) => 'Retirer ${call}',
			'loggingControls.stationSaveFailed' => ({required Object error}) => 'Impossible de changer l\'opérateur ou les indicatifs de la station : ${error}',
			'loggingControls.power' => 'Puissance',
			'loggingControls.powerUnit' => 'W',
			'loggingControls.controlSettings' => 'Contrôles de saisie',
			'loggingControls.spottingControl' => 'Spotting',
			'loggingControls.spottingSelfControl' => 'Auto-spotting',
			'loggingControls.spotSelfAt' => ({required Object freq}) => 'S\'auto-spotter à ${freq}',
			'loggingControls.spotOtherAt' => ({required Object call, required Object freq}) => 'Spotter ${call} à ${freq}',
			'loggingControls.spotTooLate' => ({required Object call}) => 'Trop tard pour spotter ${call}',
			'loggingControls.spotNoFreq' => 'Définir d\'abord une fréquence à spotter',
			'loggingControls.selfSpotDisabled' => 'Auto-spotting désactivé',
			'loggingControls.spotComment' => 'Commentaire',
			'loggingControls.spottingAutoControl' => 'Re-spot automatique',
			'loggingControls.spotAutoEvery' => ({required Object minutes}) => 'Re-spotter toutes les ${minutes} min',
			'loggingControls.spotAutoNext' => ({required Object time}) => 'Auto dans ${time}. Arrêter ?',
			'loggingControls.spotAutoInMinutes' => ({required Object minutes}) => 'Auto dans ${minutes} min',
			'loggingControls.spotAutoInSeconds' => ({required Object seconds}) => 'Auto dans ${seconds} s',
			'loggingControls.spotAutoInCount' => ({required Object seconds}) => 'Auto dans ${seconds}',
			'loggingControls.spotAutoNotStarted' => 'Re-spot automatique non démarré : le spot n\'est pas passé',
			'loggingControls.spotAutoMoved' => 'Re-spot automatique non démarré : la fréquence a changé pendant le spotting',
			'loggingControls.spotAutoStopped' => 'Re-spot automatique arrêté',
			'loggingControls.spotAutoLeftFreq' => 'Re-spot automatique arrêté : la fréquence a changé',
			'loggingControls.spotAutoNoFreq' => 'Re-spot automatique arrêté : la radio n\'indique aucune fréquence',
			'loggingControls.spotBusy' => 'Un autre spot est encore en cours d\'envoi',
			'loggingControls.bandOrFreqRequired' => 'Réglez une fréquence ou une bande avant d\'enregistrer',
			'loggingControls.modeRequired' => 'Choisissez un mode avant d\'enregistrer',
			'loggingControls.localSpotNeedsFrequency' => 'Un spot local nécessite une fréquence',
			'loggingControls.localSpotNeedsLiveTime' => 'Les spots locaux ne sont créés qu\'à l\'heure réelle',
			'loggingControls.localSpotsOff' => 'Les spots locaux sont désactivés dans Paramètres › Spotting',
			'loggingControls.incompleteExchange' => ({required Object fields}) => 'Remplissez ${fields}, ou mettez un ? là où vous n\'avez pas copié',
			'loggingControls.incompleteExchangeShift' => ({required Object fields}) => 'Remplissez ${fields}, ou mettez un ? là où vous n\'avez pas copié. Maj+Entrée l\'enregistre tel quel',
			'loggingControls.missingBand' => 'Aucune bande',
			'loggingControls.missingMode' => 'Aucun mode',
			'loggingControls.saveFailed' => ({required Object error}) => 'Impossible d\'enregistrer : ${error}',
			'loggingControls.deleteFailed' => ({required Object error}) => 'Impossible de supprimer : ${error}',
			'loggingControls.slideNotLogged' => ({required Object call, required Object reason}) => '${call} non enregistré. ${reason}',
			'loggingControls.slideNotLoggedPlain' => ({required Object call}) => '${call} non enregistré',
			'loggingControls.slideNoCall' => 'Spot non enregistré : il n\'a pas d\'indicatif',
			'loggingControls.slideEditOpen' => 'Un contact est en cours de modification',
			'loggingControls.slideEntryInProgress' => 'Une saisie est en cours dans le panneau de saisie',
			'loggingControls.info.noQsos' => 'Pas encore de QSOs… Allez faire de la radio !',
			'loggingControls.info.qsoCountOne' => '1 QSO',
			'loggingControls.info.qsoCountOther' => ({required Object count}) => '${count} QSOs',
			'loggingControls.info.qsosInTime' => ({required Object count, required Object time}) => '${count} en ${time}',
			'loggingControls.info.ratePerHour' => ({required Object rate}) => '${rate} QSO/h',
			'loggingControls.info.rateWithSplit' => ({required Object rate, required Object paused, required Object active}) => '${rate} (${paused} en pause, ${active} en activité)',
			'loggingControls.info.ratePerDay' => ({required Object rate}) => '${rate} QSO/jour',
			'loggingControls.info.sinceLast' => ({required Object time}) => '${time} depuis le dernier',
			'loggingControls.info.ratePer10' => ({required Object rate}) => '${rate} Q/h pour les 10 derniers',
			'loggingControls.info.ratePer100' => ({required Object rate}) => '${rate} Q/h pour les 100 derniers',
			'loggingControls.info.distanceTo' => ({required Object distance}) => '${distance} vers',
			'loggingControls.info.distanceBearingTo' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) vers',
			'loggingControls.info.distanceBearingsTo' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) vers',
			'loggingControls.info.distanceAway' => ({required Object distance}) => '${distance} de distance',
			'loggingControls.info.distanceBearingAway' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) de distance',
			'loggingControls.info.distanceBearingsAway' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) de distance',
			'loggingControls.info.noticeFromScorer' => ({required Object scorer, required Object notice}) => '${scorer} : ${notice}',
			'loggingControls.info.noticeDupe' => 'Doublon !',
			'loggingControls.info.noticeNewBand' => 'Nouvelle bande',
			'loggingControls.info.noticeNewMode' => 'Nouveau mode',
			'loggingControls.info.noticeNewDXCC' => 'Nouveau DXCC',
			'loggingControls.info.noticeNewState' => 'Nouvel État',
			'loggingControls.info.noticeNewProvince' => 'Nouvelle province',
			'loggingControls.info.noticeNewDay' => 'Nouveau jour',
			'loggingControls.info.noticeNewRef' => 'Nouvelle ref',
			'loggingControls.info.noticeNewMult' => 'Nouveau multiplicateur',
			'loggingControls.info.noticeNewZone' => 'Nouvelle zone',
			'loggingControls.info.noticeInvalidMode' => 'Mauvais mode',
			'loggingControls.info.noticeInvalidBand' => 'Mauvaise bande',
			'loggingControls.info.noticeInvalidCategory' => 'Non contactable',
			'loggingControls.info.noticeOverTime' => 'Hors période',
			'loggingControls.info.noticeWorkedBefore' => 'Déjà contacté',
			'loggingControls.info.noticeNewPark' => 'Nouveau parc',
			'loggingControls.info.noticeNewSection' => 'Nouvelle section',
			'loggingControls.info.noticeBonusStation' => 'Station bonus !',
			'loggingControls.info.noticeMissingExchange' => 'Aucun échange',
			'loggingControls.info.noticeInvalidExchange' => 'Échange invalide',
			'loggingControls.info.noticeUnknownEvent' => 'Événement inconnu',
			'loggingControls.info.noticeIncompleteCall' => 'Indicatif incomplet — non compté',
			'loggingControls.info.noticeOurGrid' => 'Définir notre grille',
			'loggingControls.info.noticeRareCounty' => 'Comté rare !',
			'loggingControls.info.noticeOurLocation' => 'Définir notre comté',
			'loggingControls.info.noticeShortGrid' => 'Grille trop courte',
			'formChrome.untitled' => '(sans titre)',
			'formChrome.showMore' => 'Afficher plus',
			'formChrome.showAll' => 'Tout afficher',
			'formChrome.showFewer' => 'Afficher moins',
			'formChrome.defaults' => 'Défauts',
			'formChrome.search' => 'Rechercher',
			'formChrome.clear' => 'Effacer',
			'formChrome.openPage' => 'Ouvrir la page',
			'formChrome.connected' => 'Connecté',
			'formChrome.notConnected' => 'Non connecté',
			'formChrome.manage' => 'Gérer',
			'formChrome.connect' => 'Connecter',
			'formChrome.formTitle' => 'Formulaire',
			'formChrome.addItem' => ({required Object label}) => 'Ajouter ${label}',
			'formChrome.editItem' => ({required Object label}) => 'Modifier ${label}',
			'formChrome.multiselectStatus' => ({required Object shown, required Object total, required Object selected}) => 'Affichage de ${shown} sur ${total} (${selected} sélectionnés)',
			'formChrome.validationError' => ({required Object error}) => 'Erreur de validation : ${error}',
			'formChrome.transformationError' => ({required Object error}) => 'Erreur de transformation : ${error}',
			'formChrome.notANumber' => 'Nombre invalide',
			'formChrome.actionError' => ({required Object error}) => 'Erreur : ${error}',
			'formChrome.removeItem' => 'Supprimer',
			'formChrome.deleteItemTitle' => ({required Object name}) => 'Supprimer ${name} ?',
			'formChrome.storageUnavailable' => 'Identifiants indisponibles',
			'formChrome.notSaved' => 'Non enregistré : cette modification n\'a pas pu être conservée',
			'qsoEditForm.title' => 'Modifier QSO',
			'qsoEditForm.operatorCall' => 'Opérateur',
			'qsoEditForm.position' => 'Position',
			'qsoEditForm.ourGrid' => 'Notre grille',
			'qsoEditForm.theirName' => 'Nom',
			'qsoEditForm.theirGrid' => 'Grille',
			'qsoEditForm.theirState' => 'État',
			'qsoEditForm.band' => 'Bande',
			'qsoEditForm.notes' => 'Notes',
			'qsoEditForm.sectionQso' => 'QSO',
			'qsoEditForm.sectionTheir' => 'Leurs infos',
			'qsoEditForm.sectionOur' => 'Nos infos',
			'qsoEditForm.sectionNotes' => 'Notes',
			'qsoEditForm.theirCity' => 'Ville',
			'qsoEditForm.theirCounty' => 'Comté',
			'qsoEditForm.theirEntity' => 'Entité',
			'qsoEditForm.theirCqZone' => 'Zone CQ',
			'qsoEditForm.theirItuZone' => 'Zone ITU',
			'qsoEditForm.theirArrlSection' => 'Section ARRL',
			'qsoEditForm.theirLat' => 'Latitude',
			'qsoEditForm.theirLon' => 'Longitude',
			'qsoEditForm.theirPower' => 'Leur puissance',
			'qsoList.empty' => 'Pas encore de QSOs — contactez quelqu\'un !',
			'qsoList.bandOrModeWarning' => 'Veuillez vérifier que votre bande et votre mode sont corrects',
			'qsoList.today' => 'Aujourd\'hui',
			'qsoList.yesterday' => 'Hier',
			'qsoList.tomorrow' => 'Demain',
			'qsoList.find.menuItem' => ({required Object shortcut}) => 'Rechercher dans le journal (${shortcut})',
			'qsoList.find.menuItemNoShortcut' => 'Rechercher dans le journal',
			'qsoList.find.hint' => 'Numéro de QSO ou indicatif',
			'qsoList.find.noMatches' => 'Aucun résultat',
			'qsoList.find.noOperationQsos' => 'Aucun QSO dans cette opération',
			'qsoList.find.noPeriodQsos' => 'Aucun QSO sur cette période',
			'qsoList.find.outsideQsosOne' => '1 QSO hors de cette opération',
			'qsoList.find.outsideQsosOther' => ({required Object count}) => '${count} QSOs hors de cette opération',
			'qsoList.find.pastQsosOne' => '1 QSO antérieur',
			'qsoList.find.pastQsosOther' => ({required Object count}) => '${count} QSOs antérieurs',
			'loggingPanel.stats' => 'Statistiques de l\'opération',
			'loggingPanel.scoring' => 'Score',
			'loggingPanel.duplicates' => 'Doublons',
			'fyi.swrAlert' => ({required Object swr}) => 'ROS élevé ${swr}',
			'fyi.swrWarning' => ({required Object swr}) => 'ROS ${swr}',
			'fyi.respotIn' => ({required Object seconds}) => 'Re-spot dans ${seconds} s',
			'fyi.spottedBy' => ({required Object spotter}) => 'Spotté par ${spotter}',
			'fyi.spottedByOn' => ({required Object spotter, required Object freq}) => 'Spotté par ${spotter} sur ${freq}',
			'fyi.run' => 'Run',
			'fyi.sp' => 'S&P',
			'callInfo.qrz' => 'QRZ',
			'callInfo.showImage' => 'Afficher l\'image',
			'callInfo.loadPhotoFrom' => ({required Object host}) => 'Charger la photo depuis ${host}',
			'callInfo.imageUnavailable' => 'Photo indisponible',
			'callInfo.photo' => 'Photo',
			'callInfo.notes' => 'Notes',
			'callInfo.distanceTo' => ({required Object distance}) => '${distance} vers',
			'callInfo.distanceBearingTo' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) vers',
			'callInfo.distanceBearingsTo' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) vers',
			'callInfo.distanceAway' => ({required Object distance}) => '${distance} de distance',
			'callInfo.distanceBearingAway' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) de distance',
			'callInfo.distanceBearingsAway' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) de distance',
			'callInfo.awayPortable' => 'Portable',
			'callInfo.awayMobile' => 'Mobile',
			'callInfo.awayMaritimeMobile' => 'Maritime mobile',
			'callInfo.awayAeronauticalMobile' => 'Aéronautique mobile',
			'callInfo.awayParachuteMobile' => 'Parachute mobile',
			'callInfo.withAway' => ({required Object place, required Object away}) => '${place} (${away})',
			'callInfo.thisOpCountOne' => '1 QSO dans cette opération',
			'callInfo.thisOpCountOther' => ({required Object count}) => '${count} QSOs dans cette opération',
			'callInfo.otherOpsCountOne' => '1 QSO dans d\'autres opérations',
			'callInfo.otherOpsCountOther' => ({required Object count}) => '${count} QSOs dans d\'autres opérations',
			'callInfo.andMore' => ({required Object count}) => '… et ${count} de plus',
			'callInfo.withCall' => ({required Object call}) => 'avec ${call}',
			'callInfo.fromOperation' => ({required Object where}) => 'depuis ${where}',
			'callInfo.history.last7days' => ({required Object n}) => '${n} dans les 7 derniers jours',
			'callInfo.history.today' => ({required Object n}) => '${n} aujourd\'hui',
			'callInfo.history.qsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${n} QSO', other: '${n} QSOs', ), 
			'settings.title' => 'Paramètres',
			'settings.language' => 'Langue',
			'settings.languageSystem' => ({required Object language}) => 'Suivre les paramètres du système (${language})',
			'settings.theme.title' => 'Thème',
			'settings.theme.system' => 'Suivre les paramètres du système',
			'settings.theme.light' => 'Clair',
			'settings.theme.dark' => 'Sombre',
			'settings.themeDescription.system' => 'Utilisation des paramètres du système',
			'settings.themeDescription.light' => 'Toujours en mode clair',
			'settings.themeDescription.dark' => 'Toujours en mode sombre',
			'settings.fontScale' => 'Échelle de police',
			'settings.fontScaleOpts.smallestMinusMinus' => 'Le plus petit--',
			'settings.fontScaleOpts.smallestMinus' => 'Le plus petit-',
			'settings.fontScaleOpts.smallest' => 'Le plus petit',
			'settings.fontScaleOpts.smaller' => 'Plus petit',
			'settings.fontScaleOpts.normal' => 'Normal',
			'settings.fontScaleOpts.larger' => 'Plus grand',
			'settings.fontScaleOpts.largest' => 'Le plus grand',
			'settings.fontScaleOpts.largestPlus' => 'Le plus grand+',
			'settings.fontScaleOpts.largestPlusPlus' => 'Le plus grand++',
			'settings.keepDeviceAwake.title' => 'Garder l\'appareil allumé',
			'settings.keepDeviceAwake.descriptionOn' => 'Maintien de l\'appareil allumé tant que vous êtes sur l\'écran de saisie ou qu\'une synchronisation est en cours',
			'settings.keepDeviceAwake.descriptionOff' => 'Mise en veille comme d\'habitude',
			'settings.layoutDensity' => 'Densité de la disposition',
			'settings.layoutDensityOpts.auto' => 'Automatique',
			'settings.layoutDensityOpts.densest' => 'Le plus dense',
			'settings.layoutDensityOpts.dense' => 'Dense',
			'settings.layoutDensityOpts.normal' => 'Normal',
			'settings.layoutDensityOpts.sparse' => 'Aéré',
			'settings.layoutDensityOpts.sparsest' => 'Le plus aéré',
			'settings.layoutDensityClamped' => ({required Object effective}) => 'la fenêtre n\'est pas assez haute, réglage utilisé : ${effective}',
			'settings.layoutDensityAtLimit' => 'limite atteinte',
			'settings.distanceUnits' => 'Unités de distance',
			'settings.distanceUnitsOpts.kilometers' => 'Kilomètres',
			'settings.distanceUnitsOpts.miles' => 'Miles',
			'settings.userInterface' => 'Interface utilisateur',
			'settings.logging.title' => 'Saisie',
			'settings.logging.leftieMode.title' => 'Mode gaucher',
			'settings.logging.leftieMode.descriptionOn' => 'Utilisation de la disposition pour gaucher',
			'settings.logging.leftieMode.descriptionOff' => 'Utilisation de la disposition pour droitier',
			'settings.logging.countryFlags.title' => 'Drapeaux des pays',
			'settings.logging.countryFlags.dx' => 'Afficher uniquement pour les contacts DX',
			'settings.logging.countryFlags.all' => 'Afficher les drapeaux pour tous les contacts',
			'settings.logging.countryFlags.none' => 'N\'afficher aucun drapeau',
			'settings.logging.countryFlagsDescription.dx' => 'Affichage des drapeaux uniquement pour les contacts DX',
			'settings.logging.countryFlagsDescription.all' => 'Affichage des drapeaux pour tous les contacts',
			'settings.logging.countryFlagsDescription.none' => 'Aucun drapeau affiché',
			'settings.logging.suggestDefaultOperator.title' => 'Suggérer l\'opérateur',
			'settings.logging.suggestDefaultOperator.descriptionOn' => 'Proposition de votre indicatif comme opérateur lorsqu\'une opération utilise un autre indicatif de station',
			'settings.logging.suggestDefaultOperator.descriptionOff' => 'Opérateur laissé vide tant que vous ne le renseignez pas',
			'settings.logging.showBearing.title' => 'Afficher l\'azimut',
			'settings.logging.showBearing.descriptionOn' => 'Affichage de l\'azimut estimé vers la station',
			'settings.logging.showBearing.descriptionOff' => 'Aucune information d\'azimut affichée',
			'settings.logging.showReverseBearing.title' => 'Afficher aussi l\'azimut inverse',
			'settings.logging.showReverseBearing.descriptionOn' => 'Affichage aussi de l\'azimut depuis la station, comme « 45° / 225° »',
			'settings.logging.showReverseBearing.descriptionOff' => 'Affichage uniquement de l\'azimut vers la station',
			'settings.logging.swapLoggingFields.title' => 'Inverser les champs de saisie',
			'settings.logging.swapLoggingFields.oursFirst' => 'Les nôtres d\'abord',
			'settings.logging.swapLoggingFields.theirsFirst' => 'Les leurs d\'abord',
			'settings.logging.swapLoggingFields.byStyle' => 'Selon Run / S&P',
			'settings.logging.swapLoggingFieldsDescription.oursFirst' => 'Affichage de nos champs toujours en premier',
			'settings.logging.swapLoggingFieldsDescription.theirsFirst' => 'Affichage de leurs champs toujours en premier',
			'settings.logging.swapLoggingFieldsDescription.byStyle' => 'Leurs champs en premier en S&P',
			'settings.logging.trackOpStyle.title' => 'Suivre les styles d\'opération Run / S&P',
			'settings.logging.trackOpStyle.never' => 'Jamais',
			'settings.logging.trackOpStyle.keyer' => 'Lors de l\'utilisation d\'un keyer',
			'settings.logging.trackOpStyle.always' => 'Toujours',
			'settings.logging.trackOpStyleDescription.never' => 'Pas de suivi de votre style d\'opération, Run ou S&P',
			'settings.logging.trackOpStyleDescription.keyer' => 'Suivi dès que vous envoyez un message avec le keyer, ou que vous choisissez vous-même Run ou S&P, dans une opération',
			'settings.logging.trackOpStyleDescription.always' => 'Suivi de votre style d\'opération, Run ou S&P, et enregistrement sur chaque contact',
			'settings.logging.alwaysShowStyle.title' => 'Toujours afficher l\'indicateur Run/S&P',
			'settings.logging.alwaysShowStyle.descriptionOn' => 'Affichage en Run comme en S&P',
			'settings.logging.alwaysShowStyle.descriptionOff' => 'Affichage uniquement en Run',
			'settings.logging.autoAdvanceFields.title' => 'Passage automatique au champ suivant',
			'settings.logging.autoAdvanceFields.description' => 'Passage au champ suivant dès que la valeur complète est entrée, pour certains champs seulement (marqués d\'un *)',
			'settings.logging.defaultReport.title' => 'Report par défaut — Phonie',
			'settings.logging.defaultReport.description' => 'Utilisé quand Envoyé ou Reçu est laissé vide en SSB, FM ou AM',
			'settings.logging.defaultReportCW.title' => 'Report par défaut — CW et numérique',
			'settings.logging.defaultReportCW.description' => 'Utilisé quand Envoyé ou Reçu est laissé vide en CW, RTTY et autres modes numériques',
			'settings.logging.invalidReport' => ({required Object example}) => 'Report incomplet : donnez-le en chiffres, par exemple ${example}',
			'settings.logging.defaultReportFT8.title' => 'Report par défaut — FT8 et modes à signaux faibles',
			'settings.logging.defaultReportFT8.description' => 'Utilisé quand Envoyé ou Reçu est laissé vide en FT8, FT4, JS8, Q65 et dans les modes JT',
			'settings.logging.numbersRow.title' => 'Ligne des chiffres',
			'settings.logging.numbersRow.description' => 'Affiche une ligne de touches numériques au-dessus du clavier pendant la saisie',
			'settings.logging.numbersRowExtra.title' => 'Touche barre oblique et point',
			'settings.logging.numbersRowExtra.description' => 'Ajoute une touche contextuelle : « / » pour les indicatifs, « . » pour les nombres',
			'settings.logging.numbersRowVibrate.title' => 'Vibrer lors de l\'appui sur une touche',
			'settings.logging.numbersRowVibrate.description' => 'Retour haptique quand vous appuyez sur une touche numérique',
			'settings.logging.bands' => 'Bandes préférées',
			'settings.logging.modes' => 'Modes préférés',
			'settings.catServer.title' => 'Serveur CAT',
			'settings.catServer.description' => 'Autoriser d\'autres applications (WSJT-X, logiciels de journalisation, etc.) à piloter la radio via Ham2K Power Logger.',
			'settings.catServer.protocol' => 'Protocole',
			'settings.catServer.protocolOpts.off' => 'Désactivé',
			'settings.catServer.protocolOpts.rigctld' => 'Hamlib rigctld',
			'settings.catServer.protocolOpts.flrig' => 'flrig',
			'settings.catServer.protocolOpts.hrd' => 'Ham Radio Deluxe®',
			'settings.catServer.protocolOpts.n3fjp' => 'N3FJP',
			'settings.catServer.port' => 'Port',
			'settings.catServer.openAccess' => 'Accès ouvert',
			'settings.catServer.openAccessOn' => 'N\'importe quel ordinateur du réseau local peut se connecter.',
			'settings.catServer.openAccessOff' => 'Seules les applications de cet ordinateur peuvent se connecter.',
			'settings.catServer.allowTransmit' => 'Autoriser les applications à émettre',
			'settings.catServer.allowTransmitOn' => ({required Object minutes}) => 'Les applications peuvent passer la radio en émission par le PTT, jusqu\'à ${minutes} minutes à la fois.',
			'settings.catServer.allowTransmitOnNetwork' => ({required Object minutes}) => 'Les applications de n\'importe quel ordinateur du réseau local peuvent passer la radio en émission par le PTT, jusqu\'à ${minutes} minutes à la fois.',
			'settings.catServer.allowTransmitOff' => 'Les applications ne peuvent pas passer la radio en émission. Utilisez le VOX ou leur propre configuration PTT.',
			'settings.catServer.allowTransmitUnsupported' => 'La radio du VFO principal ne peut pas être passée en émission depuis Ham2K Power Logger, les applications ne peuvent donc pas émettre par son intermédiaire.',
			'settings.catServer.off' => 'Désactivé.',
			'settings.catServer.starting' => ({required Object protocol}) => '${protocol}, démarrage…',
			'settings.catServer.listening' => ({required Object protocol, required Object port, required Object clients}) => '${protocol} sur le port ${port}. Clients connectés : ${clients}.',
			'settings.catServer.listeningNoRadio' => ({required Object protocol, required Object port}) => '${protocol} sur le port ${port}, mais aucune radio du VFO principal n\'est connectée.',
			'settings.catServer.failed' => ({required Object protocol, required Object port, required Object error}) => '${protocol} ne peut pas écouter sur le port ${port} : ${error}',
			'settings.catServer.portInUse' => ({required Object protocol, required Object port}) => '${protocol} ne peut pas écouter sur le port ${port} : un autre programme l\'utilise, souvent ${protocol} lui-même. Fermez ce programme ou choisissez un autre port.',
			'settings.catServer.portDenied' => ({required Object protocol, required Object port}) => '${protocol} ne peut pas écouter sur le port ${port} : cet ordinateur ne l\'autorise pas. Choisissez un port supérieur à 1024.',
			'settings.catServer.stopped' => ({required Object protocol, required Object port}) => '${protocol} a cessé d\'écouter sur le port ${port}. Nouvelle tentative…',
			'settings.cluster.title' => 'Cluster DX',
			'settings.cluster.description' => 'Le serveur où les extensions publient et lisent les spots, connectées sous l\'indicatif de l\'opérateur.',
			'settings.cluster.connect' => 'Se connecter au cluster',
			'settings.cluster.connectOn' => 'Les extensions se connectent au cluster quand elles en ont besoin',
			'settings.cluster.connectOff' => 'Rien ne se connecte au cluster',
			'settings.cluster.nodeFilters' => 'Définir des filtres sur le cluster',
			'settings.cluster.nodeFiltersOn' => 'Les extensions restreignent ce que le cluster vous envoie, y compris pour vos autres programmes de cluster',
			'settings.cluster.nodeFiltersOff' => 'Le cluster envoie tout ce que ses filtres pour votre indicatif laissent passer',
			'settings.cluster.console' => 'Afficher la console',
			'settings.cluster.consoleDescription' => 'Ce que le cluster envoie, et un endroit pour taper des commandes',
			'settings.cluster.consoleTitle' => 'Console du cluster',
			'settings.cluster.consoleConnect' => 'Connecter',
			'settings.cluster.consoleDisconnect' => 'Déconnecter',
			'settings.cluster.consoleCommand' => 'Commande',
			'settings.cluster.consoleEmpty' => 'Rien pour l\'instant. Connectez-vous, ou attendez qu\'une extension utilise le cluster.',
			'settings.cluster.consoleRetry' => ({required Object command}) => 'Nouvel envoi : ${command}',
			'settings.cluster.consoleGaveUp' => ({required Object command, required Object reason}) => 'Non envoyé : ${command} (${reason})',
			'settings.cluster.server' => 'Serveur du cluster',
			'settings.cluster.selectServer' => 'Sélectionner un serveur',
			'settings.cluster.serverOther' => 'Autre',
			'settings.cluster.serverOtherIncomplete' => ({required Object node}) => 'Aucun hôte entré pour l\'instant, les spots sont donc envoyés à ${node}',
			'settings.cluster.customHost' => 'Serveur',
			_ => null,
		} ?? switch (path) {
			'settings.cluster.customPort' => 'Port',
			'settings.cluster.password' => 'Mot de passe',
			'settings.cluster.passwordDescription' => 'Seulement si nécessaire',
			'settings.cluster.passwordStored' => ({required Object node}) => 'Mot de passe enregistré pour ${node}',
			'settings.cluster.scrollback' => 'Lignes conservées',
			'settings.cluster.scrollbackOpt' => ({required Object count}) => '${count} lignes',
			'settings.cluster.connection' => 'Connexion',
			'settings.cluster.statusIdle' => 'Non connecté. Se connecte quand une extension en a besoin. Appuyez pour tester.',
			'settings.cluster.statusConnecting' => ({required Object node}) => 'Connexion à ${node}…',
			'settings.cluster.statusConnected' => ({required Object node, required Object call}) => 'Connecté à ${node} en tant que ${call}.',
			'settings.cluster.statusFailed' => ({required Object node, required Object reason}) => 'Impossible de se connecter à ${node} : ${reason}',
			'settings.cluster.statusUnsupported' => 'Non disponible dans la version web.',
			'settings.cluster.statusOff' => 'Désactivé. Activez l\'option Se connecter au cluster pour l\'utiliser.',
			'settings.cluster.errors.noCall' => 'aucun indicatif d\'opérateur pour se connecter',
			'settings.cluster.errors.connectFailed' => 'le nœud est injoignable',
			'settings.cluster.errors.needsPassword' => 'le nœud demande un mot de passe, et aucun n\'est enregistré',
			'settings.cluster.errors.loginFailed' => 'le nœud a refusé l\'identification',
			'settings.cluster.errors.disconnected' => 'le nœud a fermé la connexion',
			'settings.cluster.errors.timeout' => 'le nœud n\'a pas répondu',
			'settings.cluster.errors.off' => 'l\'option Se connecter au cluster est désactivée',
			'settings.spotting.title' => 'Spotting',
			'settings.spotting.respotInterval' => 'Re-spot automatique toutes les',
			'settings.spotting.minutes' => ({required Object minutes}) => '${minutes} min',
			'settings.spotting.autoRespotByDefault' => 'Re-spot automatique par défaut',
			'settings.spotting.autoRespotByDefaultOn' => 'Activation du re-spot automatique après chaque spot publié',
			'settings.spotting.autoRespotByDefaultOff' => 'Le re-spot automatique doit être activé manuellement',
			'settings.spotting.pulseBeforeRespot' => 'Pulsation avant chaque re-spot automatique',
			'settings.spotting.pulseBeforeRespotOn' => ({required Object seconds}) => 'La pastille Spotting pulse en bleu pendant les ${seconds} secondes précédant chaque re-spot',
			'settings.spotting.pulseBeforeRespotOff' => 'Pas de pulsation avant un re-spot automatique',
			'settings.spotting.localSpots' => 'Activer les spots locaux',
			'settings.spotting.localSpotsDescription' => 'Enregistre les indicatifs que vous entendez dans la liste des spots',
			'settings.spotting.destinations' => 'Destinations',
			'settings.spotting.destinationAll' => 'Tous les spots',
			'settings.spotting.destinationQrvQrt' => 'Uniquement QRV et QRT',
			'settings.spotting.destinationExceptAuto' => 'Tous sauf les re-spots automatiques',
			'settings.spotting.destinationNone' => 'Ne pas envoyer de spots',
			'settings.radio.title' => 'Pilotage CAT',
			'settings.radio.loggingAndCat' => 'Saisie et CAT',
			'settings.radio.tuningSection' => 'Réglage de la fréquence',
			'settings.radio.keyerSection' => 'Keyer',
			'settings.radio.servicesSection' => 'Services',
			'settings.radio.stationConfigurationSection' => 'Configuration de la station',
			'settings.radio.moreSettings' => 'Plus de paramètres de configuration de la station',
			'settings.radio.units.ms' => 'ms',
			'settings.radio.units.kHz' => 'kHz',
			'settings.radio.units.kHzPerSecond' => 'kHz/s',
			'settings.radio.units.hz' => 'Hz',
			'settings.radio.pttKey.title' => 'Piloter le PTT au clavier',
			'settings.radio.pttKey.modes.off' => 'Non',
			'settings.radio.pttKey.modes.toggle' => 'Bascule',
			'settings.radio.pttKey.modes.hold' => 'Maintien',
			'settings.radio.pttKey.descriptions.off' => 'Le clavier ne passe pas la radio en émission.',
			'settings.radio.pttKey.descriptions.toggle' => 'Dans les modes Phonie, la touche PTT passe la radio en émission et un nouvel appui la repasse en réception. Elle repasse d\'elle-même en réception après une minute.',
			'settings.radio.pttKey.descriptions.hold' => 'Dans les modes Phonie, la radio émet tant que la touche PTT est maintenue appuyée, pendant une minute au maximum.',
			'settings.radio.pttKey.key' => 'Touche PTT',
			'settings.radio.pttKey.pill' => 'TX',
			'settings.radio.pttKey.transmitting' => 'En émission',
			'settings.radio.smartVfoSnap.title' => 'Arrondi intelligent du VFO',
			'settings.radio.smartVfoSnap.descriptionOn' => 'Arrondi de la fréquence à un pas pratique dès que vous arrêtez de tourner le bouton du VFO. Modes Phonie uniquement.',
			'settings.radio.smartVfoSnap.descriptionOff' => 'Maintien de la fréquence exactement là où vous l\'avez réglée.',
			'settings.radio.snapDebounce.title' => 'Arrondi intelligent : délai de stabilisation',
			'settings.radio.snapDebounce.description' => 'Durée pendant laquelle le bouton du VFO doit rester immobile avant que la fréquence soit arrondie. Une durée courte paraît immédiate ; une durée longue laisse le temps d\'un mouvement lent.',
			'settings.radio.snapLongMove.title' => 'Arrondi intelligent : grand déplacement',
			'settings.radio.snapLongMove.description' => 'À partir de ce déplacement, la fréquence est arrondie au kHz entier, même si vous avez terminé très lentement.',
			'settings.radio.snapMinMove.title' => 'Arrondi intelligent : déplacement minimal',
			'settings.radio.snapMinMove.description' => 'En dessous de ce déplacement, la fréquence n\'est pas arrondie, afin de ne pas toucher au réglage fin.',
			'settings.radio.snapMinSpeed.title' => 'Arrondi intelligent : vitesse minimale',
			'settings.radio.snapMinSpeed.description' => 'Si vous tournez le bouton du VFO plus lentement que cela, la fréquence n\'est pas arrondie, sauf en cas de grand déplacement.',
			'settings.radio.enterSends.pillOff' => 'ESM désactivé',
			'settings.radio.enterSends.pillRun' => 'ESM Run',
			'settings.radio.enterSends.pillSp' => 'ESM S&P',
			'settings.radio.enterSends.field' => 'Entrée envoie les messages',
			'settings.radio.enterSends.off' => 'Désactivé',
			'settings.radio.enterSends.run' => 'Run',
			'settings.radio.enterSends.sp' => 'S&P',
			'settings.radio.enterSends.semantics' => ({required Object state}) => 'Entrée envoie les messages : ${state}. Appuyez pour changer.',
			'settings.radio.keyerSpeed.title' => 'Vitesse du keyer',
			'settings.radio.keyerSpeed.unit' => 'WPM',
			'settings.radio.keyerSpeed.pill' => ({required Object wpm}) => '${wpm} wpm',
			'settings.radio.cwMessages.title' => 'Messages du keyer CW',
			'settings.radio.cwMessages.notSupported' => 'La radio actuelle ne prend pas en charge la manipulation CW',
			'settings.radio.cwMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.cwMessages.messageTitle' => ({required Object n}) => 'Message ${n}',
			'settings.radio.cwMessages.labelField' => 'Libellé',
			'settings.radio.cwMessages.labelKey' => ({required Object n}) => 'Libellé de F${n}',
			'settings.radio.cwMessages.details' => 'Détails',
			'settings.radio.cwMessages.empty' => '(vide)',
			'settings.radio.cwMessages.sets' => 'Jeu de messages',
			'settings.radio.cwMessages.setDefault' => 'Par défaut',
			'settings.radio.cwMessages.setPota' => 'POTA',
			'settings.radio.cwMessages.setEsm' => 'Messages ESM',
			'settings.radio.cwMessages.setSaved' => 'Mes messages',
			'settings.radio.cwMessages.setsTitle' => 'Jeux de messages CW',
			'settings.radio.cwMessages.manageSets' => 'Gérer les jeux CW…',
			'settings.radio.cwMessages.fileLabel' => 'Jeu de messages CW Ham2K',
			'settings.radio.cwMessages.fileStem' => 'Messages CW',
			'settings.radio.cwMessages.repeat' => 'Répéter le message 1',
			'settings.radio.cwMessages.repeatShort' => 'Répéter M1',
			'settings.radio.cwMessages.cooldown' => 'Délai avant répétition',
			'settings.radio.cwMessages.cooldownSeconds' => ({required Object n}) => '${n} secondes',
			'settings.radio.cwMessages.repeatWait' => 'Répétition',
			'settings.radio.cwMessages.keyboard' => 'Taper pour envoyer',
			'settings.radio.cwMessages.keyboardField' => 'Taper pour envoyer',
			'settings.radio.cwMessages.help' => 'Aide',
			'settings.radio.cwMessages.helpTitle' => 'Rédiger des messages CW',
			'settings.radio.cwMessages.helpIntro' => 'Les messages peuvent utiliser des modèles avec les valeurs suivantes :',
			'settings.radio.cwMessages.helpOpCall' => 'Votre indicatif',
			'settings.radio.cwMessages.helpQsoCall' => 'Leur indicatif — dans une pile //, l\'indicatif qui sera enregistré',
			'settings.radio.cwMessages.helpQsoFullCall' => 'Leur indicatif, s\'il est valide ; vide pour un indicatif partiel',
			'settings.radio.cwMessages.helpQsoPartial' => 'Un indicatif partiel ; vide s\'il y a un indicatif complet et valide',
			'settings.radio.cwMessages.helpQsoNextCall' => 'Dans une pile //, l\'indicatif qui sera sélectionné ensuite pour être enregistré, s\'il est complet et valide',
			'settings.radio.cwMessages.helpQsoNextPartial' => 'Dans une pile //, l\'indicatif partiel suivant, une fois le contact en cours enregistré',
			'settings.radio.cwMessages.helpQsoName' => 'Leur prénom, tel qu\'entré, sinon issu de la recherche',
			'settings.radio.cwMessages.helpQsoState' => 'Leur État, tel qu\'entré, sinon issu de la recherche',
			'settings.radio.cwMessages.helpKeyerMsg' => 'Le message 1 tel qu\'il serait envoyé, à l\'intérieur d\'un autre message. Valable pour les messages 1 à 8',
			'settings.radio.cwMessages.helpQsoRst' => 'Le report que vous envoyez',
			'settings.radio.cwMessages.helpQsoSerial' => 'Votre numéro de série, dans un concours qui en envoie un',
			'settings.radio.cwMessages.helpPad' => 'Complète avec des zéros jusqu\'à ce nombre de chiffres : 7 est envoyé 007',
			'settings.radio.cwMessages.helpCut' => 'Chiffres abrégés, T pour 0 et N pour 9 : 599 est envoyé 5NN',
			'settings.radio.cwMessages.helpCutDigits' => 'Choisit les chiffres à abréger, entre guillemets — 0 devient T, 1 devient A, 5 devient E, 9 devient N',
			'settings.radio.cwMessages.helpFullExample' => 'Exemple complet :',
			'settings.radio.cwMessages.helpExample' => 'Envoie W1AW 5NN TT7',
			'settings.radio.cwMessages.helpEsmIntro' => 'Quand l\'option Entrée envoie les messages est activée, la touche Entrée envoie les messages selon leur touche de fonction, comme le fait N1MM. Le jeu Messages ESM commence avec ceux-ci :',
			'settings.radio.cwMessages.helpEsmCq' => 'En Run, Entrée avec le champ de l\'indicatif vide lance un appel CQ',
			'settings.radio.cwMessages.helpEsmExchange' => 'Votre échange : après leur indicatif en Run, après leur réponse en S&P',
			'settings.radio.cwMessages.helpEsmThanks' => 'Remerciements, une fois le contact enregistré : qso est le contact tel qu\'enregistré, next le suivant',
			'settings.radio.cwMessages.helpEsmMyCall' => 'En S&P, votre indicatif, envoyé à la station à laquelle vous répondez',
			'settings.radio.cwMessages.helpEsmHisCall' => 'En Run, leur indicatif avant votre échange',
			'settings.radio.cwMessages.helpEsmAgain' => 'Redemande quand rien de leur échange n\'a été copié',
			'settings.radio.cwMessages.helpEsmStackThanks' => 'F3 suggéré pour les piles // : il remercie, puis appelle la station suivante de la pile et envoie votre échange, ou redemande un indicatif partiel (TU KR?) ; s\'il ne reste rien, juste TU',
			'settings.radio.keyerControl.label' => 'Keyer',
			'settings.radio.keyerControl.cw' => 'WPM',
			'settings.radio.keyerControl.cwSpeed' => ({required Object wpm}) => '${wpm} WPM',
			'settings.radio.keyerControl.voice' => 'Voix',
			'settings.radio.voiceMessages.title' => 'Messages du keyer vocal',
			'settings.radio.voiceMessages.notSupported' => 'La radio actuelle ne prend pas en charge les messages vocaux',
			'settings.radio.voiceMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.voiceMessages.message' => ({required Object n}) => 'Message ${n}',
			'settings.radio.voiceMessages.messageTitle' => ({required Object n}) => 'Mémoire vocale ${n}',
			'settings.radio.voiceMessages.labelField' => 'Libellé',
			'settings.radio.voiceMessages.labelKey' => ({required Object n}) => 'Libellé de la mémoire vocale ${n}',
			'settings.radio.voiceMessages.durationSeconds' => ({required Object n}) => '${n} s',
			'settings.radio.voiceMessages.emptyOnRadio' => 'Vide',
			'settings.radio.voiceMessages.notMeasured' => 'Durée inconnue',
			'settings.radio.voiceMessages.recordButton' => 'Enregistrer',
			'settings.radio.voiceMessages.stopButton' => 'Arrêter',
			'settings.radio.voiceMessages.repeat' => 'Répéter le message 1',
			'settings.radio.voiceMessages.recordHelpTitle' => ({required Object model}) => 'Notes pour ${model} :',
			'settings.radio.voiceMessages.namedOnDevice' => ({required Object device}) => 'Ces mémoires sont dans la radio de ${device}. Leurs noms et leurs durées appartiennent à cet appareil.',
			'settings.radio.voiceMessages.namedOnRadio' => 'Enregistré dans la radio, où ses autres clients le voient aussi.',
			'settings.radio.voiceMessages.recordHelpYaesuDvs' => 'Attendez l\'indicateur [REC] sur la radio, puis maintenez le bouton PTT appuyé et enregistrez votre message. Terminez en appuyant sur le bouton ARRÊTER ici, dans l\'application, avant de relâcher le PTT, pour éviter les clics indésirables.',
			'settings.radio.voiceMessages.recordHelpFt891' => 'Attendez que l\'indicateur [REC] clignote au moins quatre fois, puis maintenez le bouton PTT appuyé et enregistrez votre message. Terminez en appuyant sur le bouton ARRÊTER ici, dans l\'application, avant de relâcher le PTT, pour éviter les clics indésirables.',
			'settings.radio.voiceMessages.recordHelpK3' => 'Réglez le gain MIC pour obtenir 5 barres d\'ALC sur les pointes de voix. Appuyez sur REC (jamais sur PTT), puis sur M1–M4, parlez, et appuyez sur REC pour arrêter. Maintenez REC appuyé pour passer d\'une banque de la radio à l\'autre.',
			'settings.radio.voiceMessages.pill' => 'Voix',
			'settings.radio.voiceMessages.play' => ({required Object n}) => 'Lire la mémoire ${n}',
			'settings.radio.voiceMessages.stop' => 'Arrêter',
			'settings.radio.voiceMessages.record' => ({required Object n}) => 'Enregistrer la mémoire ${n}',
			'settings.radio.voiceMessages.stopRecording' => 'Arrêter l\'enregistrement',
			'settings.radio.voiceMessages.playing' => 'Lecture…',
			'settings.radio.voiceMessages.recording' => 'Enregistrement…',
			'settings.radio.voiceMessages.recordingMemory' => ({required Object label}) => 'Enregistrement de ${label}',
			'settings.radio.voiceMessages.doubtful' => 'La radio l\'a-t-elle bien lu ? Elle s\'est aussitôt déclarée au repos.',
			'settings.radio.voiceMessages.recordOnRadio' => 'Vous devez enregistrer les mémoires sur la radio elle-même.',
			'settings.radio.voiceMessages.sets' => 'Jeu de messages',
			'settings.radio.voiceMessages.soundFilesSet' => 'Fichiers audio sur cet ordinateur',
			'settings.radio.voiceMessages.openFileButton' => 'Ouvrir un fichier',
			'settings.radio.voiceMessages.deleteSetConfirm' => ({required Object name}) => 'Supprimer ${name} et ses enregistrements ? Cette action ne peut pas être annulée.',
			'settings.radio.voiceMessages.setsTitle' => 'Jeux de messages vocaux',
			'settings.radio.voiceMessages.manageSets' => 'Gérer les jeux vocaux…',
			'settings.radio.voiceMessages.fileLabel' => 'Jeu de messages vocaux Ham2K',
			'settings.radio.voiceMessages.fileStem' => 'Messages vocaux',
			'settings.radio.voiceMessages.output' => 'Envoyer l\'audio vers',
			'settings.radio.voiceMessages.outputFor' => ({required Object radio}) => 'Envoyer l\'audio de la radio ${radio} vers',
			'settings.radio.voiceMessages.input' => 'Enregistrer depuis',
			'settings.radio.voiceMessages.outputRadio' => 'Envoyer à la radio par le réseau',
			'settings.radio.voiceMessages.inputDefault' => 'Par défaut du système',
			'settings.radio.voiceMessages.pickDevice' => 'Choisir un périphérique audio',
			'settings.radio.voiceMessages.deviceMissing' => ({required Object name}) => '${name} (non connecté)',
			'settings.radio.voiceMessages.lead' => 'Délai après passage en émission',
			'settings.radio.voiceMessages.tail' => 'Délai avant retour en réception',
			'settings.radio.voiceMessages.millis' => ({required Object n}) => '${n} ms',
			'settings.radio.voiceMessages.listenButton' => 'Écouter',
			'settings.radio.voiceMessages.notRecorded' => 'Non enregistré',
			'settings.radio.voiceMessages.unplayable' => 'Impossible de lire ce fichier',
			'settings.radio.voiceMessages.problemNoOutput' => 'Choisissez le périphérique audio qui alimente la radio avant de lire un message.',
			'settings.radio.voiceMessages.problemOutputMissing' => 'Le périphérique audio qui alimente la radio n\'est pas connecté.',
			'settings.radio.voiceMessages.problemInputMissing' => 'Le périphérique d\'enregistrement n\'est pas connecté.',
			'settings.radio.voiceMessages.problemDeviceFailed' => 'Impossible d\'ouvrir le périphérique audio.',
			'settings.radio.voiceMessages.problemNotRecorded' => 'Ce message n\'a pas encore d\'enregistrement.',
			'settings.radio.voiceMessages.problemRecordingSilent' => 'Le périphérique d\'enregistrement n\'a capté aucun son, le message a donc été laissé tel quel. Vérifiez l\'entrée, et que l\'application est autorisée à utiliser le micro.',
			'settings.radio.voiceMessages.problemRadioAudioUnavailable' => 'La radio n\'accepte pas l\'audio de l\'application pour le moment. Il faut une connexion réseau avec la radio.',
			'settings.radio.voiceMessages.problemSourceRefused' => 'La radio n\'a pas voulu basculer son audio d\'émission vers l\'application, le message s\'est donc arrêté. Réglez la radio pour qu\'elle émette l\'audio de l\'application.',
			'settings.radio.voiceMessages.problemCannotKey' => 'Cette radio ne peut pas être passée en émission par CAT, l\'ordinateur ne peut donc pas lui envoyer de messages.',
			'settings.radio.voiceMessages.problemUnplayable' => 'Le fichier de ce message n\'est pas un fichier audio que l\'application peut lire. Utilisez un fichier WAV, FLAC ou MP3, ou enregistrez-le à nouveau.',
			'settings.radio.voiceMessages.problemRecordingFailed' => 'L\'enregistrement a été interrompu, le message a donc été laissé tel quel. Vérifiez que le périphérique d\'enregistrement est toujours connecté et qu\'il reste de la place sur le disque.',
			'settings.radio.voiceMessages.problemFileFailed' => 'L\'enregistrement n\'a pas pu être écrit à la place du message, le message a donc été laissé tel quel.',
			'settings.radio.voiceMessages.problemWordsMissing' => ({required Object words}) => 'Ce message a besoin de mots que vous n\'avez pas enregistrés : ${words}.',
			'settings.radio.voiceMessages.problemTemplateFailed' => ({required Object error}) => 'Le modèle de ce message a un problème : ${error}',
			'settings.radio.voiceMessages.problemNoOperation' => 'Les messages dits avec vos mots se lisent dans une opération ou dans Chasse, là où il y a un contact pour qui les dire.',
			'settings.radio.voiceMessages.problemNothingSaid' => 'Ce message ne dit rien pour ce contact.',
			'settings.radio.voiceMessages.templateField' => 'Dire avec mes mots',
			'settings.radio.voiceMessages.templateHelp' => 'Laissez vide pour lire l\'enregistrement. Sinon, le message est dit avec les mots que vous avez enregistrés, complétés pour chaque contact, à l\'aide de ces valeurs :',
			'settings.radio.voiceMessages.help' => 'Aide',
			'settings.radio.voiceMessages.helpTitle' => 'Dire les messages avec vos mots',
			'settings.radio.voiceMessages.helpFullExample' => 'Un message complet :',
			'settings.radio.voiceMessages.helpExample' => 'Leur indicatif, leur report, et votre enregistrement de « QSL? »',
			'settings.radio.voiceMessages.playOnRadio' => 'Lire sur la radio',
			'settings.radio.voiceMessages.templateHelpCall' => 'Leur indicatif',
			'settings.radio.voiceMessages.templateHelpReport' => 'Le report que vous leur donnez',
			'settings.radio.voiceMessages.templateHelpMessage' => 'L\'enregistrement du message 2, lu tel quel',
			'settings.radio.voiceMessages.voiced' => 'Dit avec vos mots',
			'settings.radio.voiceMessages.willSay' => ({required Object words}) => 'Dit : ${words}',
			'settings.radio.voiceMessages.willSayMissing' => ({required Object words}) => 'Pas encore enregistré : ${words}',
			'settings.radio.voiceMessages.previewNoOperation' => 'Ouvrez une opération pour voir ce qu\'il dira.',
			'settings.radio.voiceMessages.wordsDescription' => 'Utilisez votre propre voix pour les indicatifs, les chiffres et plus encore.',
			'settings.radio.voiceWords.title' => 'Enregistrements de mots',
			'settings.radio.voiceWords.callField' => 'Mots pour l\'opérateur',
			'settings.radio.voiceWords.intro' => 'Enregistrez chaque mot ou chiffre trois fois, en les enchaînant rapidement, comme vous le dites dans un indicatif. Les expressions plus longues ne sont enregistrées qu\'une fois. Ajoutez d\'autres enregistrements, jusqu\'à cinq, et les messages les mélangent, de sorte qu\'ils ne sonnent jamais deux fois pareil.',
			'settings.radio.voiceWords.recordAnother' => 'En enregistrer un autre',
			'settings.radio.voiceWords.reading' => ({required Object n}) => 'Enregistrement ${n}',
			'settings.radio.voiceWords.takeOpening' => ({required Object n}) => 'Première prise ${n}',
			'settings.radio.voiceWords.takeMiddle' => ({required Object n}) => 'Prise du milieu ${n}',
			'settings.radio.voiceWords.takeClosing' => ({required Object n}) => 'Dernière prise ${n}',
			'settings.radio.voiceWords.deleteReading' => 'Supprimer l\'enregistrement',
			'settings.radio.voiceWords.deleteReadingTitle' => ({required Object word}) => 'Supprimer cet enregistrement de « ${word} » ?',
			'settings.radio.voiceWords.recordAll' => 'Tout enregistrer',
			'settings.radio.voiceWords.deleteAll' => 'Tout supprimer',
			'settings.radio.voiceWords.deleteAllTitle' => ({required Object call}) => 'Supprimer tous les enregistrements pour ${call} ?',
			'settings.radio.voiceWords.recordAllIntro' => 'Lisez chacun comme vous le feriez sur l\'air, puis arrêtez. Chaque mot que vous avez dit est rejoué séparément : acceptez-le et passez au suivant, ou enregistrez-le à nouveau.',
			'settings.radio.voiceWords.recordAllSet' => ({required Object n, required Object missing, required Object total}) => 'Série ${n} : ${missing} sur ${total} restant à enregistrer',
			'settings.radio.voiceWords.recordAllDone' => 'Chaque mot a ses cinq enregistrements de chaque prise.',
			'settings.radio.voiceWords.reRecord' => 'Réenregistrer (Retour arrière)',
			'settings.radio.voiceWords.acceptNext' => 'Suivant (Espace)',
			'settings.radio.voiceWords.recordSpace' => 'Enregistrer (Espace)',
			'settings.radio.voiceWords.stopSpace' => 'Arrêter (Espace)',
			'settings.radio.voiceWords.skip' => 'Passer',
			'settings.radio.voiceWords.splitWordCount' => 'Impossible d\'y trouver chaque mot. Relisez-le, un peu plus distinctement.',
			'settings.radio.voiceWords.recordingOne' => ({required Object word}) => 'Dites « ${word} ${word} ${word} », puis appuyez sur Arrêter.',
			'settings.radio.voiceWords.recordingOnce' => ({required Object words}) => 'Dites « ${words} », puis appuyez sur Arrêter.',
			'settings.radio.voiceWords.notRecorded' => 'Non enregistré',
			'settings.radio.voiceWords.addPhrase' => 'Ajouter une expression',
			'settings.radio.voiceWords.phraseField' => 'Expression, telle que vous l\'écrivez dans un message',
			'settings.radio.voiceWords.deletePhrase' => 'Supprimer l\'expression',
			'settings.radio.voiceWords.tryField' => 'Essayer de dire',
			'settings.radio.voiceWords.pauseLetters' => 'Pause entre les lettres',
			'settings.radio.voiceWords.pauseWords' => 'Pause entre les mots',
			'settings.radio.voiceWords.pauseValue' => ({required Object ms}) => '${ms} ms',
			'settings.radio.voiceWords.speed' => 'Vitesse',
			'settings.radio.voiceWords.speedValue' => ({required Object speed}) => '${speed}×',
			'settings.radio.voiceWords.advancedSettings' => 'Paramètres avancés',
			'settings.radio.voiceWords.splitSilent' => 'L\'enregistrement est silencieux.',
			'settings.radio.voiceWords.splitNotThreeTakes' => 'Impossible de trouver trois prises. Dites le mot trois fois, en enchaînant, et réessayez.',
			'settings.radio.voiceWords.splitLineCount' => 'Impossible de trouver chaque mot dans la lecture. Lisez chacun trois fois, en respirant entre les mots.',
			'settings.radio.voiceWords.splitLinesTooClose' => 'Impossible de distinguer les mots. Laissez une respiration plus longue entre les mots.',
			'settings.radio.avoidZeroBeat.title' => 'Éviter le battement nul sur les spots',
			'settings.radio.avoidZeroBeat.descriptionOn' => 'Avec une radio connectée, réglage à quelques Hz d\'écart d\'un spot CW, pour que tous ceux qui y répondent n\'appellent pas sur la même note.',
			'settings.radio.avoidZeroBeat.descriptionOff' => 'Réglage exactement sur la fréquence spottée.',
			'settings.radio.zeroBeatRange.title' => 'Battement nul : plage d\'évitement',
			'settings.radio.zeroBeatRange.description' => 'À quelle distance de la fréquence spottée se placer, d\'un côté ou de l\'autre. Le décalage n\'est jamais proche de zéro — ce serait de nouveau un battement nul.',
			'settings.help.title' => 'Aide et ressources',
			'settings.help.description' => 'Communauté et assistance',
			'settings.help.forums' => 'Forums Ham2K',
			'settings.help.forumsDescription' => 'Trouvez de l\'aide, donnez un avis, discutez d\'idées…',
			'settings.help.chat' => 'Chat Ham2K',
			'settings.help.chatDescription' => 'Le serveur Discord pour notre communauté en ligne',
			'settings.help.youtube' => 'Ham2K YouTube',
			'settings.help.youtubeDescription' => 'Vidéos et diffusions en direct',
			'settings.help.instagram' => 'Ham2K Instagram',
			'settings.help.instagramDescription' => 'Parce qu\'on ne peut pas avoir trop de photos…',
			'settings.help.bluesky' => 'Ham2K BlueSky',
			'settings.help.blueskyDescription' => 'Suivez-nous pour des nouvelles et des mises à jour',
			'settings.help.contact' => 'Contactez-nous',
			'settings.help.contactDescription' => 'help@ham2k.com — mais essayez d\'abord les forums ou le chat !',
			'settings.exports.title' => 'Exports et imports',
			'settings.exports.fileOptions' => 'Options d\'export de fichiers',
			'settings.exports.services' => 'Services',
			'settings.exports.serviceAccount' => ({required Object account, required Object identity}) => '${account} : ${identity}',
			'settings.assistants.title' => 'Assistants',
			'settings.assistants.on' => 'Observation tant qu\'une opération est ouverte',
			'settings.assistants.off' => 'Désactivé',
			'settings.assistants.connectedApps' => 'Applications connectées',
			'settings.assistants.connectedAppsHint' => 'Les applications d\'agent sur cet ordinateur, comme Claude ou Gemini, peuvent se connecter à Ham2K Power Logger via la commande halo-mcp, avec votre accord.',
			'settings.assistants.setupCommand' => 'La commande halo-mcp',
			'settings.assistants.setupClaudeCode' => 'Ajouter à Claude Code',
			'settings.assistants.setupOtherApps' => 'Ajouter à une autre application d\'agent',
			'settings.assistants.setupOtherAppsDescription' => 'Copie l\'entrée mcpServers que lisent Claude Desktop, Cursor, Gemini CLI et d\'autres',
			'settings.assistants.setupCopied' => 'Copié dans le presse-papiers',
			'settings.assistants.setupNoCommand' => 'Ce build de Ham2K Power Logger n\'inclut pas la commande halo-mcp.',
			'settings.assistants.setupMoveApp' => 'Ham2K Power Logger s\'exécute depuis un emplacement temporaire. Déplacez-le dans votre dossier Applications et ouvrez-le de là pour configurer une application d\'agent.',
			'settings.assistants.connectedAppsPortInUse' => ({required Object port}) => 'Un autre programme occupe le port ${port}, ou le système le réserve, les applications d\'agent ne peuvent donc pas se connecter.',
			'settings.assistants.connectedAppsCannotListen' => ({required Object port}) => 'Ham2K Power Logger n\'a pas pu écouter sur le port ${port}, les applications d\'agent ne peuvent donc pas se connecter. Il continue d\'essayer.',
			'settings.assistants.appWatch' => 'Observer seulement',
			'settings.assistants.appChange' => 'Observer et modifier',
			'settings.assistants.appRemove' => 'Supprimer',
			'settings.assistants.appConnected' => ({required Object access}) => '${access} · connectée en ce moment',
			'settings.assistants.appLauncher' => ({required Object name, required Object launcher}) => '${name}, lancée par ${launcher}',
			'settings.agentLink.title' => ({required Object name}) => 'Autoriser ${name} ?',
			'settings.agentLink.body' => ({required Object name}) => '${name} demande à utiliser Ham2K Power Logger.',
			'settings.agentLink.bodyLauncher' => ({required Object name, required Object launcher}) => '${name}, lancée par ${launcher}, demande à utiliser Ham2K Power Logger.',
			'settings.agentLink.watch' => 'Observer',
			'settings.agentLink.watchDetail' => 'Lire vos opérations et leurs QSOs, les spots, la radio et votre matériel, observer ce que vous faites pendant la saisie, et afficher des messages.',
			'settings.agentLink.change' => 'Modifier',
			'settings.agentLink.changeDetail' => 'Remplir le QSO, marquer des spots, piloter la radio et le matériel, et modifier les paramètres et les dispositions.',
			'settings.agentLink.stoppedWaiting' => ({required Object name}) => '${name} a cessé d\'attendre. Si vous l\'autorisez, l\'accès lui sera ouvert à sa prochaine connexion.',
			'settings.agentLink.warning' => 'N\'autorisez qu\'une application que vous avez lancée vous-même. Le nom est celui que l\'application se donne, et vous pouvez modifier ou supprimer ce qu\'elle a le droit de faire dans les Paramètres, sous Applications connectées.',
			'settings.agentLink.deny' => 'Ne pas autoriser',
			'settings.agentLink.allow' => 'Autoriser',
			'settings.extensionSections.activities' => 'Activités',
			'settings.extensionSections.hunting' => 'Chasse',
			'settings.extensionSections.contests' => 'Concours',
			'settings.extensionSections.lookups' => 'Recherches',
			'settings.extensionSections.dashboard' => 'Tableau de bord',
			'settings.map.title' => 'Cartes',
			'settings.map.style.title' => 'Style de carte',
			'settings.map.showCallsigns.title' => 'Afficher les indicatifs',
			'settings.map.showCallsigns.description' => 'Chaque contact est une pastille avec son indicatif, dans la couleur de sa bande',
			'settings.map.showGrayline.title' => 'Afficher la ligne grise',
			'settings.map.showGrayline.description' => 'Ombre le côté nuit de la Terre, avec le crépuscule en dégradé',
			'settings.map.movement.title' => 'Mouvements de la carte',
			'settings.map.movement.zoomLine' => 'Zoomer sur la ligne du QSO en cours',
			'settings.map.movement.zoomLocation' => 'Zoomer sur l\'emplacement du QSO en cours',
			'settings.map.movement.centerLine' => 'Centrer sur la ligne du QSO en cours',
			'settings.map.movement.centerLocation' => 'Centrer sur l\'emplacement du QSO en cours',
			'settings.map.movement.none' => 'Ne pas changer la vue de la carte',
			'settings.map.framing.title' => 'Cadrage de la carte',
			'settings.map.framing.allQsos' => 'Cadrer pour afficher tous les QSOs',
			'settings.map.framing.country' => 'Cadrer sur notre pays',
			'settings.map.framing.continent' => 'Cadrer sur notre continent',
			'settings.map.framing.world' => 'Cadrer sur le monde entier',
			'settings.map.framing.none' => 'Ne pas changer la vue de la carte',
			'settings.map.styleOpts.automatic' => 'Automatique',
			'settings.map.styleOpts.liberty' => 'Liberty',
			'settings.map.styleOpts.bright' => 'Bright',
			'settings.map.styleOpts.positron' => 'Positron',
			'settings.map.styleOpts.voyager' => 'Voyager',
			'settings.map.styleOpts.darkMatter' => 'Dark Matter',
			'settings.integrations.title' => 'Intégrations',
			'settings.linkSenders.title' => 'Liens provenant d\'autres applications',
			'settings.linkSenders.unknownSender' => 'Toutes les autres applications',
			'settings.linkSenders.allowed' => 'Autorisé',
			'settings.linkSenders.denied' => 'Refusé',
			'settings.linkSenders.remove' => 'Supprimer',
			'settings.privacy.title' => 'Confidentialité',
			'settings.privacy.shareAppData.title' => 'Partager les données d\'utilisation de l\'application',
			'settings.privacy.shareAppData.descriptionOn' => 'Partage des données d\'utilisation, de configuration, de plantage et de performance pour nous aider à améliorer l\'application',
			'settings.privacy.shareAppData.descriptionOff' => 'Données d\'utilisation de l\'application gardées privées.\nL\'équipe Ham2K ne pourra pas détecter les plantages ni d\'autres problèmes.',
			'settings.privacy.shareOpData.title' => 'Partager les données d\'opération',
			'settings.privacy.shareOpData.descriptionOn' => 'Partage public de certaines données d\'opération et avec d\'autres utilisateurs',
			'settings.privacy.shareOpData.descriptionOff' => 'Données d\'opération gardées privées',
			'settings.privacy.privacyPolicy' => 'Politique de confidentialité',
			'settings.privacy.termsOfService' => 'Conditions d\'utilisation',
			'settings.operatorCall' => 'Indicatif de l\'opérateur',
			'settings.sync.title' => 'Synchronisation cloud',
			'settings.sync.moreSettings' => 'Plus de paramètres de synchronisation',
			'settings.sync.enable' => 'Activer la synchronisation',
			'settings.sync.deviceKey' => 'Clé de l\'appareil',
			'settings.peers.title' => 'Autres appareils',
			'settings.peers.enable' => 'Se connecter à d\'autres appareils',
			'settings.peers.enableDescription' => 'Autorise le partage des opérations, de la saisie, du CAT et du GPS avec d\'autres appareils sur le réseau local',
			'settings.peers.bleEnable' => 'Se connecter en Bluetooth',
			'settings.peers.bleDescription' => 'Utilise le Bluetooth LE pour se connecter même sans réseau local',
			'settings.peers.thisDevice' => 'Cet appareil',
			'settings.peers.deviceName' => 'Nom',
			'settings.peers.deviceNameHint' => 'Comment les autres appareils voient cet appareil',
			'settings.peers.pairedDevices' => 'Appareils liés',
			'settings.peers.noPairedDevices' => 'Pas encore d\'appareil lié. Activez cette option sur un autre appareil de ce réseau pour les lier.',
			'settings.peers.deviceListProblem' => ({required Object error}) => 'Impossible de lire vos appareils liés : ${error}',
			'settings.peers.nearby' => 'À proximité',
			'settings.peers.connected' => 'Connecté',
			'settings.peers.viaBluetooth' => 'via Bluetooth',
			'settings.peers.connecting' => 'Connexion…',
			'settings.peers.syncing' => 'Synchronisation…',
			'settings.peers.waitingForThem' => 'En attente de l\'autre appareil',
			'settings.peers.notConnected' => 'Non connecté',
			'settings.peers.wantsToPair' => 'veut partager cette opération',
			'settings.peers.allow' => 'Autoriser',
			'settings.peers.link' => 'Lier',
			'settings.peers.reject' => 'Refuser',
			'settings.peers.forget' => 'Oublier',
			'settings.peers.forgetTitle' => ({required Object name}) => 'Oublier ${name} ?',
			'settings.peers.forgetBody' => 'Il cessera de se synchroniser avec cet appareil. Vous pourrez l\'autoriser à nouveau plus tard, et les contacts déjà enregistrés sont conservés.',
			'settings.peers.pairTitle' => ({required Object name}) => 'Liaison avec ${name}',
			'settings.peers.pairBody' => 'Cet appareil est sur votre réseau local et veut se connecter.',
			'settings.peers.pairBodyBle' => 'Cet appareil est à proximité et veut se connecter en Bluetooth LE.',
			'settings.peers.pairIdLabel' => 'ID de l\'appareil',
			'settings.peers.pairWarning' => 'Ne liez que des appareils que vous reconnaissez. N\'importe quel appareil de ce réseau peut envoyer une demande.',
			'settings.peers.pairWarningBle' => 'Ne liez que des appareils que vous reconnaissez. N\'importe quel appareil à proximité peut envoyer une demande.',
			'settings.peers.problem' => ({required Object error}) => 'Impossible d\'accéder au réseau local : ${error}',
			'settings.peers.bleProblem' => ({required Object error}) => 'Bluetooth : ${error}',
			'settings.peers.statusConnected' => ({required Object device}) => 'Connecté à ${device}',
			'settings.peers.statusLost' => ({required Object device}) => 'Connexion perdue avec ${device}',
			'settings.peers.statusLeft' => ({required Object device}) => '${device} est parti',
			'settings.peers.contactsSkipped' => ({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '1 contact de ${device} n\'a pas pu être enregistré ici. Il a été ignoré pour que le reste du journal puisse se synchroniser.', other: '${formatted} contacts de ${device} n\'ont pas pu être enregistrés ici. Ils ont été ignorés pour que le reste du journal puisse se synchroniser.', ), 
			'settings.peers.statusPerma' => ({required Object connected, required Object linked}) => 'Autres appareils : ${connected} sur ${linked} connectés',
			'settings.peers.screenEnable' => 'Partager les écrans et les fenêtres',
			'settings.peers.screenDescription' => 'Autorise d\'autres appareils à afficher des écrans ou des fenêtres de cet ordinateur',
			'settings.peers.screenSources' => 'Écrans et fenêtres',
			'settings.peers.screenRefresh' => 'Rafraîchir la liste',
			'settings.peers.screenUnsupportedPlatform' => 'Cet appareil ne peut pas partager son écran. macOS le peut ; tout appareil peut afficher un écran partagé par un autre.',
			'settings.peers.screenUnsupportedVersion' => 'Le partage d\'écran nécessite macOS 12.3 ou une version ultérieure. Cet appareil peut tout de même afficher un écran partagé par un autre.',
			'settings.peers.screenNeedsPermission' => 'macOS a besoin de votre autorisation pour enregistrer l\'écran avant que cette application puisse en partager un.',
			'settings.peers.screenGrantPermission' => 'Demander l\'autorisation',
			'settings.peers.screenRelaunchAfterGranting' => 'Autorisez-la dans Réglages Système, sous Confidentialité et sécurité → Enregistrement de l\'écran, puis quittez et rouvrez cette application — macOS ne signale le changement à une application qu\'à son prochain lancement.',
			'settings.peers.screenProblem' => ({required Object error}) => 'Partage d\'écran : ${error}',
			'settings.peers.screenChooseTitle' => 'Choisir les éléments à partager',
			'settings.peers.screenChooseButton' => 'Choisir les éléments à partager…',
			'settings.peers.screenTabScreens' => 'Écrans',
			'settings.peers.screenTabApps' => 'Applications',
			'settings.peers.screenTabWindows' => 'Fenêtres',
			'settings.peers.screenTabEmpty' => 'Rien de ce type n\'a été trouvé.',
			'settings.peers.screenSharedSummaryNone' => 'Rien de choisi pour l\'instant.',
			'settings.peers.screenThisDevice' => 'Cet appareil',
			'settings.peers.screenSharedTo' => ({required Object devices}) => 'Affiché sur ${devices}',
			'settings.peers.screenSharedToNobody' => 'Non affiché',
			'settings.peers.screenStopSharing' => ({required Object name}) => 'Arrêter de partager ${name}',
			'settings.developerMode' => 'Mode développeur',
			'settings.supporter.isSupporter' => ({required Object call}) => '${call} est un supporter de Ham2K',
			'settings.supporter.couldBeSupporter' => ({required Object call}) => '${call} pourrait être un supporter de Ham2K',
			'settings.supporter.contribute' => 'Contribuer',
			'settings.supporter.badge' => ({required Object year}) => 'Badge supporter ${year}',
			'settings.syncPanel.subscription' => 'Abonnement',
			'settings.syncPanel.subscribe' => 'S\'abonner',
			'settings.syncPanel.subscribeDescription' => 'Le plan gratuit synchronise vos 7 derniers jours entre deux appareils à vitesse limitée. Un abonnement synchronise toutes vos opérations entre tous vos appareils à pleine vitesse.',
			'settings.syncPanel.subscribed' => 'Abonné',
			'settings.syncPanel.subscribedDescription' => 'Merci pour votre abonnement ! Tout est synchronisé à pleine vitesse entre tous vos appareils. Appuyez pour gérer.',
			'settings.syncPanel.purchasePending' => 'Terminez l\'achat dans votre navigateur. Il apparaîtra ici une fois finalisé.',
			'settings.syncPanel.subscriptionRefused' => ({required Object error}) => 'Le serveur de synchronisation n\'a pas accepté l\'abonnement : ${error}',
			'settings.syncPanel.purchaseUnavailable' => 'Les achats sont rattachés à votre compte de synchronisation, et il n\'a pas pu être joint. Réessayez une fois en ligne.',
			'settings.syncPanel.manageUnavailable' => 'La page de gestion de votre abonnement ne peut pas être ouverte pour le moment. Un abonnement acheté sur un téléphone se gère dans la boutique d\'applications de ce téléphone.',
			'settings.syncPanel.configuration' => 'Configuration de la synchronisation',
			'settings.syncPanel.enableTitle' => 'Synchroniser avec Ham2K Log Filer',
			'settings.syncPanel.enabledDescription' => 'Sauvegarde et synchronisation de votre journal entre vos appareils',
			'settings.syncPanel.disabledDescription' => 'Désactivé — les données restent uniquement sur cet appareil',
			'settings.syncPanel.syncing' => 'Synchronisation',
			'settings.syncPanel.account' => 'Compte',
			'settings.syncPanel.refresh' => 'Rafraîchir',
			'settings.syncPanel.switchAccounts' => 'Changer de compte',
			'settings.syncPanel.switchAccountsDescription' => 'Lier cet appareil à un autre compte avec un code QR ou un e-mail',
			'settings.syncPanel.connectionRequests' => 'Demandes de connexion',
			'settings.syncPanel.connectionRequestsDescription' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Un appareil attend de rejoindre ce compte', other: '${n} appareils attendent de rejoindre ce compte', ), 
			'settings.syncPanel.accountEmailTitle' => 'E-mail du compte',
			'settings.syncPanel.accountEmailSent' => ({required Object email}) => 'Confirmation envoyée à ${email}. Ouvrez le lien reçu pour terminer la modification.',
			'settings.syncPanel.resendConfirmation' => 'Renvoyer l\'e-mail de confirmation',
			'settings.syncPanel.resendConfirmationDescription' => ({required Object email}) => 'En attente de ${email}',
			'settings.syncPanel.accountEmailResent' => ({required Object email}) => 'Renvoyé à ${email}.',
			'settings.syncPanel.deviceLinked' => 'L\'autre appareil est maintenant lié à ce compte.',
			'settings.syncPanel.checking' => 'Vérification…',
			'settings.syncPanel.notLinked' => 'Pas encore lié',
			'settings.syncPanel.linkedAccount' => ({required Object account, required Object id}) => '${account} (#${id})',
			'settings.syncPanel.replaceDialogTitle' => 'Remplacer les données locales ?',
			'settings.syncPanel.countOperations' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${n} opération', other: '${n} opérations', ), 
			'settings.syncPanel.countQsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${n} QSO', other: '${n} QSOs', ), 
			'settings.syncPanel.counts' => 'Données synchronisées',
			'settings.syncPanel.countsLocal' => ({required Object qsos, required Object operations}) => 'Cet appareil : ${qsos} · ${operations}',
			'settings.syncPanel.countsPending' => ({required Object items}) => 'En attente de téléversement : ${items}',
			'settings.syncPanel.countsServer' => ({required Object qsos, required Object operations}) => 'Serveur : ${qsos} · ${operations}',
			'settings.syncPanel.countsLocalChecking' => 'Cet appareil : vérification…',
			'settings.syncPanel.countsServerChecking' => 'Serveur : vérification…',
			'settings.syncPanel.countsServerUnavailable' => 'Serveur : indisponible',
			'settings.syncPanel.replaceDialogBody' => ({required Object operations, required Object qsos}) => 'Cela sauvegarde puis efface ${operations} et ${qsos} de cet appareil, puis télécharge les données du compte à la place. La sauvegarde reste dans la base de données de cet appareil.',
			'settings.syncPanel.replace' => 'Remplacer',
			'settings.syncPanel.pendingBannerTitle' => 'Nouveau compte Ham2K Log Filer détecté',
			'settings.syncPanel.pendingBannerBody' => 'Conservez les opérations et les QSOs existants de cet appareil et fusionnez-les dans le compte, ou remplacez-les par les données du compte (une sauvegarde reste sur cet appareil dans les deux cas).',
			'settings.syncPanel.combine' => 'Fusionner',
			'settings.syncPanel.authIssueTitle' => 'La synchronisation ne peut pas se connecter',
			'settings.syncPanel.authIssueText' => 'Ham2K Log Filer continue de refuser cet appareil. Vérifiez votre indicatif dans les paramètres de synchronisation.',
			'settings.syncPanel.stuckTitle' => ({required Object time}) => 'Journal non sauvegardé depuis ${time}',
			'settings.syncPanel.stuckText' => 'La synchronisation échoue sans cesse. Ce que vous enregistrez reste sur cet appareil jusqu\'à ce qu\'elle aboutisse.',
			'settings.syncPanel.openSettings' => 'Ouvrir les paramètres de synchronisation',
			'settings.accounts.title' => 'Comptes, services et sources de données',
			'settings.accounts.none' => 'Aucune extension active avec un compte',
			'settings.accounts.notConfigured' => 'Non configuré',
			'settings.accounts.connected' => 'Connecté',
			'settings.accounts.cancelLogin' => 'Annuler la connexion',
			'settings.accounts.openInBrowser' => 'Ouvrir dans le navigateur',
			'settings.accounts.loggedInAs' => ({required Object identity}) => 'Connecté en tant que ${identity}',
			'settings.accounts.pressSaveToKeep' => 'Appuyez sur Enregistrer pour garder ce compte connecté.',
			'settings.accounts.connectedTo' => ({required Object label}) => 'Connecté à ${label}',
			'settings.accounts.connect' => 'Connecter',
			'settings.accounts.signsInAt' => ({required Object host, required Object extension}) => 'Se connecte sur ${host}, pour ${extension}',
			'settings.accounts.oauthClientRegisteredTo' => ({required Object owner, required Object extension}) => 'Cette connexion est enregistrée au nom de ${owner}, ${extension} ne peut donc pas l\'utiliser',
			'settings.accounts.oauthAnsweredByAnother' => ({required Object extension}) => 'Un autre service a répondu à la connexion de ${extension}, elle a donc été interrompue',
			'settings.accounts.disconnect' => 'Déconnecter',
			'settings.accounts.connectedAs' => 'Connecté en tant que',
			'settings.accounts.test' => 'Tester',
			'settings.accounts.chooseFile' => 'Choisir un fichier…',
			'settings.accounts.removeFile' => 'Supprimer',
			'settings.accounts.noFileChosen' => 'Aucun fichier choisi',
			'settings.accounts.fileChosen' => 'Fichier choisi',
			'settings.accounts.fileTooLarge' => ({required Object name, required Object size}) => '${name} est trop volumineux : ce compte accepte un fichier de ${size} Ko au maximum',
			'settings.accounts.fileTooLargeBytes' => ({required Object name, required Object size}) => '${name} est trop volumineux : ce compte accepte un fichier de ${size} octets au maximum',
			'settings.accounts.fileUnreadable' => ({required Object error}) => 'Impossible de lire ce fichier : ${error}',
			'settings.accounts.fileEmpty' => ({required Object name}) => '${name} est vide',
			'settings.accounts.certificatePassword' => 'Mot de passe de ce fichier de certificat',
			'settings.accounts.certificateWrongPassword' => ({required Object name}) => 'Le mot de passe n\'ouvre pas ${name}',
			'settings.accounts.certificateNoKey' => ({required Object name}) => '${name} ne contient pas de clé privée et ne peut donc pas signer. Enregistrez à nouveau le certificat, avec sa clé',
			'settings.accounts.certificateNotPkcs12' => ({required Object name}) => '${name} n\'est pas un fichier de certificat (.p12)',
			'settings.accounts.certificateUnsupported' => ({required Object name}) => '${name} contient un certificat avec lequel cette application ne peut pas signer',
			'settings.accounts.certificateNotOnDevice' => ({required Object name}) => 'Cet appareil ne contient pas de clé pour ${name}. Choisissez à nouveau le fichier pour signer depuis cet appareil',
			'settings.accounts.saveFailed' => ({required Object error}) => 'Échec de l\'enregistrement : ${error}',
			'settings.accounts.loginFailed' => ({required Object error}) => 'Échec de la connexion : ${error}',
			'settings.accounts.lookupFailed' => 'Les comptes sont indisponibles pour le moment — réessayez dans un instant',
			'settings.accounts.browserLoginTitle' => 'Terminez la connexion dans votre navigateur web',
			'settings.accounts.relayLoginWaiting' => 'En attente de la fin de votre connexion — la suite se fera automatiquement dès que ce sera fait.',
			'settings.accounts.loginNoResponse' => 'Le service de connexion n\'a pas encore répondu à cet appareil. Si vous avez déjà terminé dans votre navigateur, annulez et essayez de vous connecter à nouveau.',
			'settings.accounts.relayLoginNotOpened' => 'Ham2K Power Logger n\'a pas pu ouvrir votre navigateur automatiquement. Utilisez le bouton ci-dessous pour ouvrir vous-même la page de connexion.',
			'settings.accounts.relayLoginUnavailable' => 'Impossible de joindre le serveur de synchronisation nécessaire pour terminer cette connexion. Vérifiez votre connexion et réessayez.',
			'settings.accounts.loginIncompleteResponse' => 'Cette tentative de connexion n\'a pas abouti correctement. Veuillez essayer de vous connecter à nouveau.',
			'settings.accounts.tokenExchangeFailed' => ({required Object status}) => 'le service de connexion a refusé d\'échanger le code (HTTP ${status})',
			'settings.accounts.tokenExchangeFailedCode' => ({required Object status, required Object code}) => 'le service de connexion a refusé d\'échanger le code (HTTP ${status} : ${code})',
			'settings.accounts.tokenReplyUnreadable' => 'le service de connexion a répondu sans les jetons',
			'settings.accounts.noKeyringTitle' => 'Les identifiants de compte ne peuvent pas être enregistrés',
			_ => null,
		} ?? switch (path) {
			'settings.accounts.noKeyringText' => 'Ham2K Power Logger ne peut pas joindre de service de trousseau de clés sur cet ordinateur, les identifiants de compte ne peuvent donc être ni stockés ni lus — la connexion d\'un compte échouera tant que ce ne sera pas réglé. Installez et démarrez **gnome-keyring**, **KWallet** ou **KeePassXC**, ou déverrouillez le trousseau que vous avez déjà, puis redémarrez. La saisie, les exports et les fichiers de données ne sont pas affectés ; la synchronisation du journal reste désactivée en attendant.',
			'settings.accounts.noKeyringInline' => 'Les identifiants ne peuvent pas être enregistrés : le trousseau de clés de cet ordinateur est injoignable. Installez et démarrez gnome-keyring, KWallet ou KeePassXC, ou déverrouillez celui que vous avez.',
			'settings.accounts.noSecureStorageInline' => 'Les identifiants ne peuvent pas être enregistrés : le stockage sécurisé de cet ordinateur est injoignable.',
			'settings.station.title' => 'Configuration de la station et pilotage CAT',
			'settings.station.none' => 'Aucun matériel configuré',
			'settings.station.add' => 'Ajouter',
			'settings.station.addTitle' => 'Ajouter du matériel',
			'settings.station.searchHint' => 'Rechercher du matériel',
			'settings.station.noMatches' => 'Aucun matériel ne correspond',
			'settings.station.detectedEquipment' => 'Matériel détecté',
			'settings.station.discoveryUnavailable' => ({required Object error}) => 'Impossible de détecter les radios : ${error}',
			'settings.station.edit' => 'Modifier le matériel',
			'settings.station.name' => 'Nom',
			'settings.station.nameDescription' => 'Le nom que vous lui donnez — « Radio de gauche ». Optionnel.',
			'settings.station.transport' => 'Connexion',
			'settings.station.transportOther' => 'Autre…',
			'settings.station.speExpertNotes' => '- **Fermez d\'abord le programme Term de SPE.** Le port de l\'amplificateur n\'accepte qu\'un programme à la fois, et ses ports USB et RS-232 ne peuvent pas être utilisés en même temps.\n- **Allumer maintient l\'amplificateur allumé.** Cette commande lève la ligne DTR du port et la maintient levée, comme le fait le programme de SPE, et cet amplificateur s\'en souvient, si bien que chaque connexion la lève à nouveau. Tant qu\'elle est levée, l\'interrupteur de l\'amplificateur ne peut pas l\'éteindre. Éteindre l\'abaisse et éteint l\'amplificateur. Quitter l\'application ou débrancher le câble peut aussi l\'éteindre.\n- **L\'amplificateur choisit lui-même sa bande** à partir du CAT ou des données de bande de la radio, comme il le fait sans l\'application. Bande inférieure et Bande supérieure ne font que la changer pas à pas, à la main.',
			'settings.station.serialTcpNotes' => 'Une passerelle série réseau (ser2net, un serveur de ports série, socat) relie le port série du matériel à un socket TCP, et l\'application lui parle à travers la passerelle comme à travers un câble. Entrez l\'adresse et le port de la passerelle, pas ceux du matériel.\n\n- **Mode brut uniquement.** Une passerelle en mode telnet ou RFC 2217 ajoute ses propres octets au flux, et le matériel n\'y voit que des données incohérentes. Dans ser2net, donnez à la connexion un accepter `tcp` simple, sans `telnet`.\n- **C\'est la passerelle qui fixe la vitesse**, et elle doit correspondre à celle du matériel, comme avec un câble. Réglez Vitesse sur la même valeur dans les Paramètres avancés, afin que l\'application cale sa cadence sur cette ligne. Une ligne que le matériel a besoin de voir maintenue, comme RTS sur un Kenwood ou DTR sur un amplificateur SPE, doit elle aussi être maintenue par la passerelle : l\'application ne peut pas agir dessus.\n- **Un seul client à la fois.** La plupart des passerelles acceptent une seule connexion par port et coupent aussitôt toute autre. La connexion échoue alors avec le motif donné par la passerelle ou, si elle n\'en donne pas, indique qu\'autre chose occupe peut-être le port, comme un logiciel de journalisation, WSJT-X ou rigctld à la station.\n- **L\'application attend une demi-seconde après la connexion** avant d\'envoyer quoi que ce soit, le temps que la passerelle ouvre le port série : une passerelle rejette ce qui arrive avant.',
			'settings.station.serialTcpBaudRateDescription' => 'La vitesse à laquelle la passerelle fait fonctionner le port série de la radio : la vitesse CAT de la radio. C\'est le réglage de la passerelle qui la fixe ; ceci indique à l\'application la vitesse de cette ligne.',
			'settings.station.moreBand' => 'Plus',
			'settings.station.host' => 'Adresse',
			'settings.station.hostDescription' => 'Le nom d\'hôte ou l\'adresse IP de la radio sur votre réseau.',
			'settings.station.port' => 'Port',
			'settings.station.hostRequired' => 'Une adresse est requise',
			'settings.station.portInvalid' => 'Le port doit être compris entre 1 et 65535',
			'settings.station.listenPort' => 'Écouter sur le port',
			'settings.station.listenPortDescription' => 'Le port vers lequel l\'application qui partage le GPS est réglée pour envoyer.',
			'settings.station.listeningOn' => ({required Object port}) => 'Écoute sur le port ${port}',
			'settings.station.connect' => 'Connecter',
			'settings.station.disconnect' => 'Déconnecter',
			'settings.station.stopConnecting' => 'Arrêter la connexion',
			'settings.station.remove' => 'Supprimer',
			'settings.station.removeTitle' => ({required Object name}) => 'Supprimer ${name} ?',
			'settings.station.removeMessage' => 'Cela le supprime seulement de l\'application. Les réglages du matériel restent inchangés.',
			'settings.station.unknownType' => ({required Object typeKey}) => 'Type de matériel non reconnu « ${typeKey} »',
			'settings.station.report' => 'Signaler',
			'settings.station.reportTitle' => 'Signaler cette radio',
			'settings.station.reportIntro' => 'Dites-nous de quelle radio il s\'agit vraiment et comment cela s\'est passé. Votre signalement devient une fiche lue par l\'équipe Ham2K, et ce que vous écrivez sur sa mise en route pourra aider le prochain opérateur qui aura le même poste.',
			'settings.station.reportManufacturer' => 'Fabricant',
			'settings.station.reportManufacturerDescription' => 'Qui la fabrique — Icom, Yaesu, Kenwood, Elecraft…',
			'settings.station.reportManufacturerRequired' => 'Un fabricant est requis',
			'settings.station.reportModel' => 'Modèle',
			'settings.station.reportModelDescription' => 'Le modèle, tel que la radio elle-même le nomme — « IC-7300 », « FT-991A ».',
			'settings.station.reportModelRequired' => 'Un modèle est requis',
			'settings.station.reportOutcome' => 'Comment cela s\'est-il passé ?',
			'settings.station.reportOutcomeWorks' => 'A bien fonctionné',
			'settings.station.reportOutcomeIssues' => 'A fonctionné, avec des problèmes',
			'settings.station.reportOutcomeFails' => 'N\'a pas fonctionné du tout',
			'settings.station.reportOutcomeRequired' => 'Veuillez nous dire comment cela s\'est passé',
			'settings.station.reportComments' => 'Commentaires',
			'settings.station.reportCommentsPlaceholder' => 'Ce qui a fonctionné, ce qui n\'a pas fonctionné, ce qui vous a surpris.',
			'settings.station.reportHints' => 'Conseils de dépannage',
			'settings.station.reportHintsPlaceholder' => 'Vous souhaitez suggérer des conseils de dépannage aux autres utilisateurs ?',
			'settings.station.reportSend' => 'Envoyer le signalement',
			'settings.station.reportSending' => 'Envoi de votre signalement…',
			'settings.station.reportSent' => ({required Object ref}) => 'Merci — votre signalement a été enregistré sous ${ref}.',
			'settings.station.reportSentNoRef' => 'Merci — votre signalement a été envoyé.',
			'settings.station.reportFailed' => ({required Object error}) => 'Le signalement n\'a pas été envoyé : ${error}',
			'settings.station.troubleshootingNotes' => 'Notes de dépannage',
			'settings.station.mainVfo' => 'VFO principal',
			'settings.station.serialPort' => 'Port série',
			'settings.station.serialPortDescription' => 'Le port sur lequel apparaît l\'interface CAT de la radio.',
			'settings.station.serialPortRequired' => 'Choisissez un port série',
			'settings.station.serialPortOrdinal' => ({required Object n, required Object total}) => 'port ${n} sur ${total}',
			'settings.station.serialPortSuggested' => 'suggéré',
			'settings.station.serialPortJustNow' => 'Connecté récemment',
			'settings.station.serialPortNoDriver' => 'sans pilote',
			'settings.station.serialDeviceRequest' => 'Ajouter un appareil USB…',
			'settings.station.bleDevice' => 'Appareil Bluetooth LE',
			'settings.station.bleDeviceDescription' => 'La passerelle série par laquelle votre radio est connectée, comme un LiNK500MP en Mode 4 ou un adaptateur série BLE.',
			'settings.station.bleScan' => 'Rechercher des appareils Bluetooth LE…',
			'settings.station.bleScanNoneFound' => 'Aucun appareil Bluetooth LE trouvé. Vérifiez que la passerelle est allumée, à proximité et dans son mode Bluetooth LE (Mode 4 sur un LiNK500MP).',
			'settings.station.bleScanFailed' => ({required Object reason}) => 'La recherche Bluetooth LE n\'a pas pu être lancée : ${reason}',
			'settings.station.bleOff' => 'Le Bluetooth est désactivé.',
			'settings.station.bleDenied' => 'L\'autorisation Bluetooth n\'a pas été accordée. Autorisez-la dans les paramètres du système, puis réessayez.',
			'settings.station.bleUnsupported' => 'Cet appareil n\'a pas de Bluetooth LE.',
			'settings.station.bleStarting' => 'Le Bluetooth est encore en cours de démarrage. Réessayez dans un instant.',
			'settings.station.bleConnectFailed' => 'Impossible de joindre l\'appareil Bluetooth LE. Vérifiez qu\'il est allumé, à proximité et qu\'il n\'est pas connecté à une autre application.',
			'settings.station.bleNoSerialService' => ({required Object services}) => 'Cet appareil Bluetooth LE n\'a aucun service série que l\'application reconnaît. Veuillez le signaler avec ses services : ${services}',
			'settings.station.baudRate' => 'Vitesse (bauds)',
			'settings.station.baudRateDescription' => 'Doit correspondre au menu CAT de la radio. Sinon, la radio renvoie des données incohérentes, sans aucune erreur.',
			'settings.station.serialRtsHigh' => 'Maintenir RTS haut',
			'settings.station.serialRtsHighDescription' => 'Uniquement pour une radio qui attend RTS avant de répondre, comme un Yaesu avec CAT RTS activé. Sur un Digirig, un SignaLink et la plupart des câbles faits maison, RTS sert de PTT, et le maintenir à l\'état haut fait passer en émission.',
			'settings.station.serialDtrHigh' => 'Maintenir DTR haut',
			'settings.station.serialDtrHighDescription' => 'Uniquement pour une interface CAT qui tire son alimentation de DTR, comme certains câbles RS-232 pour le FT-817. Sur de nombreux câbles, DTR manipule la CW ou commande le PTT, et le maintenir à l\'état haut fait passer en émission.',
			'settings.station.serialUsbDriver' => 'Pilote de la puce USB',
			'settings.station.serialUsbDriverDescription' => 'Automatique reconnaît la plupart des adaptateurs. Ne choisissez la puce que pour un adaptateur indiqué sans pilote dans la liste des ports — son emballage ou une liste d\'appareils USB la nomme.',
			'settings.station.serialUsbDriverAuto' => 'Automatique',
			'settings.station.civAddress' => 'Adresse CI-V de la radio',
			'settings.station.civAddressDescription' => 'En hexadécimal, telle qu\'affichée dans le menu CI-V de la radio. L\'IC-705 est livré avec A4.',
			'settings.station.civAddressInvalid' => 'Une adresse CI-V comporte deux chiffres hexadécimaux, de 01 à FF',
			'settings.station.flexSliceLabel' => ({required Object letter}) => 'Slice ${letter}',
			'settings.station.flexSliceOnThisApp' => ({required Object letter}) => 'Slice ${letter} dans cette application',
			'settings.station.flexSliceOnApp' => ({required Object letter, required Object app}) => 'Slice ${letter} dans ${app}',
			'settings.station.flexSliceOnAppAt' => ({required Object letter, required Object app, required Object station}) => 'Slice ${letter} dans ${app} sur ${station}',
			'settings.station.flexSliceAt' => ({required Object letter, required Object station}) => 'Slice ${letter} sur ${station}',
			'settings.station.flexNewSlice' => 'Nouvelle slice',
			'settings.station.flexNewSliceRefused' => 'La radio n\'a pas ouvert de nouvelle slice',
			'settings.station.flexCloseSliceRefused' => 'La radio n\'a pas fermé la slice',
			'settings.station.flexStationRefused' => 'La radio a refusé cette application comme station',
			'settings.station.flexSliceOtherStation' => ({required Object station}) => 'Pas passé en émission : tentative de joindre ${station}, qui contrôle la slice, toujours en cours',
			'settings.station.audioProblemOutput' => ({required Object name}) => 'Impossible d\'écouter ici : la sortie ${name} n\'est pas connectée',
			'settings.station.audioProblemOutputOpen' => 'Impossible d\'écouter ici : la sortie audio n\'a pas pu être ouverte',
			'settings.station.audioProblemRoute' => 'Impossible d\'écouter ici : cette application n\'a pas pu acheminer son audio',
			'settings.station.audioProblemReceiveCard' => ({required Object name}) => 'Impossible d\'écouter ici : la carte son ${name} n\'est pas connectée',
			'settings.station.audioProblemReceiveCardOpen' => 'Impossible d\'écouter ici : sa carte son n\'a pas pu être ouverte',
			'settings.station.audioProblemDaxChannels' => 'Impossible d\'écouter ici : tous les canaux DAX de la radio sont pris',
			'settings.station.audioProblemStream' => 'Impossible d\'écouter ici : la radio a refusé son flux audio',
			'settings.station.audioProblemStreamUnanswered' => 'Impossible d\'écouter ici : la radio n\'a pas répondu à la demande de son audio',
			'settings.station.audioProblemMicrophone' => ({required Object name}) => 'Impossible de parler ici : le micro ${name} n\'est pas connecté',
			'settings.station.audioProblemMicrophoneOpen' => 'Impossible de parler ici : le micro n\'a pas pu être ouvert',
			'settings.station.audioProblemTalkStream' => 'Impossible de parler ici : la radio a refusé le flux du micro',
			'settings.station.audioProblemTalkCard' => ({required Object name}) => 'Impossible de parler ici : la carte son ${name} n\'est pas connectée',
			'settings.station.audioProblemTalkCardOpen' => 'Impossible de parler ici : sa carte son n\'a pas pu être ouverte',
			'settings.station.audioProblemTalkCardRefused' => 'Impossible d\'émettre : la radio n\'a pas accepté l\'audio de l\'ordinateur',
			'settings.station.audioProblemTalkNotReady' => 'Impossible de parler ici pour l\'instant : la radio n\'a pas encore pris le flux du micro',
			'settings.station.audioProblemIpv4' => 'L\'audio ne peut pas passer par cet ordinateur : joignez la radio par une adresse IPv4',
			'settings.station.audioProblemEngine' => 'L\'audio ne peut pas passer par cet ordinateur : le moteur audio de cette application n\'a pas pu démarrer',
			'settings.station.flexStationNameComputer' => 'Nom SmartSDR de cet ordinateur',
			'settings.station.flexStationNameDevice' => 'Nom SmartSDR de cet appareil',
			'settings.station.flexStationNameDescription' => 'Le nom sous lequel SmartSDR et les autres stations de la radio listent les slices de cette application. Laissé vide, c\'est le nom de ce système.',
			'settings.station.flexCloseSlice' => 'Fermer la slice',
			'settings.station.flexSliceInvalid' => 'Choisissez l\'une des slices de la radio, de A à H',
			'settings.station.flexSliceMissing' => ({required Object letter}) => 'La slice ${letter} n\'est pas utilisée sur cette radio — choisissez une autre slice, ou créez-la dans SmartSDR',
			'settings.station.listenToAudio' => 'Écouter l\'audio',
			'settings.station.fullDuplex' => 'Full Duplex',
			'settings.station.fullDuplexOn' => 'Les autres slices de la radio continuent de recevoir pendant qu\'elle émet',
			'settings.station.fullDuplexOff' => 'Les autres slices de la radio sont muettes pendant qu\'elle émet',
			'settings.station.fullDuplexRefused' => 'La radio a refusé de changer le Full Duplex',
			'settings.station.audioMixing' => 'Mixage audio',
			'settings.station.audioVolume' => 'Volume',
			'settings.station.audioOutput' => 'Sortie',
			'settings.station.audioOutputDefault' => 'La sortie par défaut du système',
			'settings.station.audioDevicesUnlisted' => ({required Object name}) => '${name} (impossible de lister les périphériques audio)',
			'settings.station.audioOnThisComputer' => 'Sur cet ordinateur',
			'settings.station.audioOnThisDevice' => 'Sur cet appareil',
			'settings.station.audioOnTheRadio' => 'Sur la radio',
			'settings.station.audioThroughCard' => ({required Object name}) => 'Via ${name}',
			'settings.station.audioMixRadioInSet' => ({required Object set, required Object name}) => '${set} : ${name}',
			'settings.station.audioMixRadioChannel' => ({required Object name, required Object channel}) => '${name} ${channel}',
			'settings.station.audioBalanceLeftShort' => 'G',
			'settings.station.audioBalanceRightShort' => 'D',
			'settings.station.audioBalanceOf' => ({required Object name}) => 'Balance de ${name}',
			'settings.station.audioBalanceCentered' => 'Centrée',
			'settings.station.audioBalanceLeft' => ({required Object percent}) => '${percent}% à gauche',
			'settings.station.audioBalanceRight' => ({required Object percent}) => '${percent}% à droite',
			'settings.station.audioMute' => ({required Object name}) => 'Couper le son de ${name}',
			'settings.station.audioUnmute' => ({required Object name}) => 'Réactiver le son de ${name}',
			'settings.station.audioMixAllMuted' => 'Son coupé',
			'settings.station.audioMixMuted' => ({required Object names}) => 'Son coupé : ${names}',
			'settings.station.receiveAudioOutputMissing' => ({required Object name}) => '${name} (non connecté)',
			'settings.station.receiveAudioDelay' => 'Tampon max. de l\'audio en réception',
			'settings.station.receiveAudioDelayDescription' => 'Le retard que l\'audio peut prendre sur la radio pour absorber les à-coups d\'un réseau chargé. Plus il est court, plus l\'écoute est immédiate, mais les coupures sont plus fréquentes, surtout en Wi-Fi.',
			'settings.station.receiveAudioDelay40' => 'Court, jusqu\'à 40 ms (réseau filaire)',
			'settings.station.receiveAudioDelay100' => 'Moyen, jusqu\'à 100 ms',
			'settings.station.receiveAudioDelay250' => 'Long, jusqu\'à 250 ms (Wi-Fi)',
			'settings.station.receiveAudioDelay500' => 'Le plus long, jusqu\'à 500 ms',
			'settings.station.microphone' => 'Micro',
			'settings.station.microphoneDefault' => 'L\'entrée par défaut du système',
			'settings.station.channelNotInUse' => 'non utilisé',
			'settings.station.channelHeldByUnknown' => 'utilisé par un autre programme',
			'settings.station.flexNoSlices' => 'Cette radio n\'a signalé aucune slice — vérifiez que SmartSDR est en cours d\'exécution et que ce client est autorisé à s\'abonner',
			'settings.station.spectrumUnsupported' => 'Cette radio n\'envoie pas de spectre par CAT',
			'settings.station.spectrumRequiresBaud' => 'Nécessite le CAT à 115200 bps',
			'settings.station.spectrumNoRadio' => 'Aucune radio connectée',
			'settings.station.spectrumWaiting' => 'En attente du spectre de la radio…',
			'settings.station.spectrumUnavailable' => 'L\'affichage du spectre n\'est pas disponible',
			'settings.station.spectrumScopeUnavailable' => 'Ce SDR n\'est pas disponible',
			'settings.station.spectrumScopeFollows' => ({required Object radio}) => 'Ce SDR suit ${radio}',
			'settings.station.spectrumFlexNoSlice' => 'Le Flex n\'a aucune slice libre pour afficher la bande de cette radio',
			'settings.station.spectrumFlexNotConnected' => 'Le Flex n\'est pas connecté',
			'settings.station.spectrumFlexRefused' => 'Le Flex a refusé d\'ouvrir une slice pour afficher la bande de cette radio',
			'settings.station.spectrumFlexSliceDisconnected' => 'L\'une des slices du Flex est déconnectée',
			'settings.station.spectrumFlexOwnSlice' => 'Cette radio est l\'une des slices du Flex, avec son propre scope',
			'settings.station.spectrumNoDaxChannel' => 'Tous les canaux DAX IQ de cette radio sont utilisés',
			'settings.station.spectrumNoPanadapter' => 'Cette slice n\'a pas de panadapter sur la radio',
			'settings.station.spectrumStreamRefused' => ({required Object code}) => 'La radio a refusé un flux DAX IQ (erreur ${code})',
			'settings.station.spectrumNoUdp' => 'Les données de spectre de la radio ne peuvent pas parvenir à cet appareil',
			'settings.station.spectrumTciNoIq' => 'Aucun signal IQ n\'arrive du serveur TCI. Thetis l\'envoie à partir de la version 2.10.3.13.',
			'settings.station.spectrumK4Unavailable' => 'Impossible de recevoir le spectre LAN du K4. Nouvelle tentative…',
			'settings.station.spectrumK4RemoteUnavailable' => 'Impossible de recevoir le spectre distant du K4',
			'settings.station.spectrumScopeRefused' => 'La radio a refusé les commandes de son scope',
			'settings.station.spectrumOutOfRange' => 'Le scope de la radio est réglé hors de la plage qu\'il peut afficher',
			'settings.station.spectrumBandUnsupported' => 'Le scope de la radio ne peut pas être affiché sur cette bande',
			'settings.station.spectrumCropped' => ({required Object why}) => 'Extrait d\'un balayage plus large. ${why}',
			'settings.station.spectrumCroppedCap' => ({required Object max}) => '${max} balayages plus étroits de cette radio sont déjà en cours',
			'settings.station.spectrumNoSweepToSpare' => 'La radio n\'a pas d\'autre balayage disponible',
			'settings.station.spectrumSweepFailed' => 'Ce balayage plus étroit a cessé de fonctionner',
			'settings.station.civScopeAdjust' => 'Ajuster automatiquement le scope',
			'settings.station.civScopeAdjustApp' => 'Laisser cette application ajuster le scope',
			'settings.station.civScopeAdjustRadio' => 'Utiliser tels quels les réglages de scope de la radio',
			'settings.station.spectrumSdrNoRadio' => 'En attente de la fréquence de la radio liée…',
			'settings.station.spectrumSdrNotConnected' => 'Le SDR n\'est pas connecté',
			'settings.station.spectrumSdrNoIf' => 'Réglez la fréquence FI de la radio dans les paramètres de ce SDR',
			'settings.station.spectrumSdrUnreachable' => 'Le SDR ne peut pas se régler sur la fréquence de la radio, ou un autre programme l\'a réglé ailleurs',
			'settings.station.spectrumSdrServerClosed' => 'La connexion au serveur SDR s\'est terminée. Il est peut-être occupé, sans récepteur connecté, ou hors d\'atteinte',
			'settings.station.sdrTuning' => 'Entrée antenne',
			'settings.station.sdrTuningDescription' => 'D\'où vient le signal du récepteur. Sur sa propre antenne, il se règle lui-même pour suivre la radio ; sur la sortie FI de la radio, il reste sur la FI.',
			'settings.station.sdrTuningIndependent' => 'Sa propre antenne',
			'settings.station.sdrTuningIfTap' => 'La sortie FI de la radio',
			'settings.station.sdrIfHz' => 'Fréquence FI (Hz)',
			'settings.station.sdrIfHzDescription' => 'Pour une sortie FI uniquement : la fréquence, sur sa FI, qui correspond à celle affichée par la radio, par exemple 68330000 sur un FT-817.',
			'settings.station.sdrIfInverted' => 'FI inversée',
			'settings.station.sdrGainDb' => 'Gain (dB)',
			'settings.station.sdrGainDbDescription' => 'Laissez vide pour le gain automatique du récepteur.',
			'settings.station.sdrOffsetHz' => 'Décalage de fréquence (Hz)',
			'settings.station.sdrOffsetHzDescription' => 'Ajouté à chaque fréquence envoyée au récepteur, pour un convertisseur élévateur : 125000000 pour un Ham It Up.',
			'settings.station.sdrPpm' => 'Correction de fréquence (ppm)',
			'settings.station.rtlDirectSampling' => 'Échantillonnage direct',
			'settings.station.rtlDirectSamplingDescription' => 'Pour la HF sur un RTL-SDR V3 sans convertisseur élévateur. Un RTL-SDR V4 reçoit la HF sans cela.',
			'settings.station.rtlDirectSamplingOff' => 'Désactivé',
			'settings.station.rtlDirectSamplingI' => 'Branche I',
			'settings.station.rtlDirectSamplingQ' => 'Branche Q',
			'settings.station.rtlTcpNotAServer' => 'Ce n\'est pas un serveur rtl_tcp',
			'settings.station.rtlTcpNotes' => 'L\'application se connecte à un **serveur rtl_tcp que vous exécutez vous-même** sur l\'ordinateur auquel la clé est branchée.\n\n- **Démarrez-le** avec `rtl_tcp -a 0.0.0.0` pour que les autres machines puissent le joindre ; sur la même machine, `rtl_tcp` seul suffit.\n- **Le port** est 1234 sauf si vous l\'avez démarré avec `-p`.\n- **Un programme à la fois :** rtl_tcp ne sert qu\'un seul client. L\'application ne se connecte que tant qu\'un affichage du spectre est visible, et libère le serveur quelques secondes après sa fermeture.\n- **Sur Android**, l\'application *SDR driver* exécute le même serveur sur le téléphone.',
			'settings.station.rspTcpNotes' => 'L\'application se connecte à un **serveur rsp_tcp que vous exécutez vous-même** sur l\'ordinateur auquel le RSP est branché, avec l\'API SDRplay installée sur celui-ci.\n\n- **Démarrez-le** avec `rsp_tcp -a 0.0.0.0`.\n- **Le port** est 1234 sauf si vous l\'avez démarré avec `-p`.\n- **Un programme à la fois :** le serveur n\'accepte qu\'un seul client. L\'application ne se connecte que tant qu\'un affichage du spectre est visible.',
			'settings.station.spyServerNoDevice' => 'Le SpyServer n\'a aucun récepteur connecté',
			'settings.station.spyServerNotAServer' => 'Ce n\'est pas un SpyServer, ou pas une version avec laquelle cette application peut communiquer',
			'settings.station.spyServerGarbled' => 'Impossible de lire le flux du SpyServer',
			'settings.station.spyServerNoSpectrum' => 'Le SpyServer n\'envoie pas de spectre',
			'settings.station.spyServerGain' => 'Niveau de gain',
			'settings.station.spyServerGainDescription' => 'De 0 au niveau le plus élevé du récepteur. Laissez vide pour conserver le gain propre au serveur. Seul le premier programme connecté au serveur peut le modifier.',
			'settings.station.sdrUsbSerial' => 'Numéro de série',
			'settings.station.sdrUsbSerialDescription' => 'Le récepteur à utiliser lorsque plusieurs sont branchés. Laissez vide pour utiliser le premier trouvé.',
			'settings.station.sdrUsbGain' => 'Niveau de gain',
			'settings.station.sdrUsbGainDescription' => 'De 0 à 21. Laissez vide pour le gain automatique du récepteur.',
			'settings.station.sdrUsbOpenFailed' => ({required Object why}) => 'Impossible d\'ouvrir le récepteur : ${why}',
			'settings.station.sdrUsbUnavailable' => 'Ce build de l\'application ne peut pas utiliser de récepteurs en USB',
			'settings.station.sdrUsbSdrplayMissing' => 'L\'API SDRplay n\'est pas installée. Installez le logiciel SDRplay pour cet ordinateur, puis réessayez',
			'settings.station.sdrUsbSdrplayOnMac' => 'Sur un Mac, un récepteur SDRplay se connecte via rsp_tcp : ajoutez-le comme SDRplay sur le réseau',
			'settings.station.sdrUsbLost' => 'Le récepteur s\'est arrêté. Est-il toujours branché ?',
			'settings.station.sdrUsbNotes' => 'L\'application ouvre le récepteur directement sur l\'USB de cet ordinateur, sans passer par un autre logiciel.\n\n- **Un seul programme peut l\'utiliser à la fois.** Fermez d\'abord SDR#, SDR++ ou SpyServer.\n- **Sous Windows**, s\'il est introuvable, le récepteur a besoin du pilote WinUSB : installez-le avec Zadig, ou avec l\'installateur de pilotes fourni avec SDR#.\n- **Sous Linux**, le récepteur a besoin d\'une règle udev pour être ouvert sans root, par exemple dans `/etc/udev/rules.d/52-airspy.rules` :\n  `SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"` pour un Airspy R2 ou Mini, et `ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"` pour un Airspy HF+. Débranchez-le ensuite, puis rebranchez-le.',
			'settings.station.sdrUsbSdrplayNotes' => 'L\'application ouvre un récepteur SDRplay via **l\'API SDRplay**, fournie avec le logiciel de SDRplay pour Windows et Linux : installez-le d\'abord.\n\n- **Un seul programme peut l\'utiliser à la fois.** Fermez d\'abord SDRuno, SDRconnect ou SDR++.\n- **Sur un Mac**, connectez plutôt le récepteur via `rsp_tcp`, et ajoutez-le comme SDRplay sur le réseau.\n- Un RSPduo est utilisé comme un seul récepteur, sur son premier tuner.',
			'settings.station.spyServerNotes' => 'L\'application se connecte au **SpyServer d\'Airspy**, exécuté sur l\'ordinateur auquel le récepteur est branché, ou à un serveur public.\n\n- **Le port** est 5555 sauf indication contraire dans le fichier `spyserver.config` du serveur.\n- **Le serveur calcule le spectre** et envoie quelques dizaines de kilooctets par seconde, il fonctionne donc aussi par Internet.\n- **Seul le premier programme connecté peut régler le récepteur.** Tant qu\'un autre est connecté, l\'affichage ne montre que ce sur quoi le récepteur est déjà réglé.\n- **Si la connexion s\'établit puis tombe aussitôt,** le serveur est complet ou n\'a aucun récepteur connecté.',
			'settings.station.n3fjpNoRig' => 'N3FJP n\'a aucune interface radio configurée, cette entrée suit donc ce qui est saisi dans N3FJP et non une radio',
			'settings.station.winkeyerKeyPort' => 'Sortie de manipulation',
			'settings.station.winkeyerKeyPortDescription' => 'Celle des deux prises de sortie du keyer à laquelle votre radio est branchée.',
			'settings.station.winkeyerKeyPortLabel' => ({required Object n}) => 'Port ${n}',
			'settings.station.winkeyerPtt' => 'Utiliser le PTT du keyer',
			'settings.station.winkeyerPttDescription' => 'Commande la ligne PTT sur la même prise, pour un amplificateur ou une radio qui en a besoin. Laissez désactivé pour une radio manipulée par sa prise manipulateur.',
			'settings.station.winkeyerNoAnswer' => 'Aucun WinKeyer n\'a répondu sur ce port',
			'settings.station.winkeyerStoppedAnswering' => 'Le WinKeyer a cessé de répondre pendant l\'envoi ; le message a été abandonné',
			'settings.station.icomControlPort' => 'Port de contrôle (UDP)',
			'settings.station.icomControlPortDescription' => 'Le Control Port (UDP) de la radio — 50001 sauf s\'il a été modifié dans ses réglages réseau, ou redirigé vers un autre.',
			'settings.station.icomSerialPort' => 'Port série (UDP)',
			'settings.station.icomSerialPortDescription' => 'Le Serial Port (UDP) de la radio — 50002 sauf s\'il a été modifié dans ses réglages réseau, ou redirigé vers un autre.',
			'settings.station.icomPortsDiffer' => 'Les ports de contrôle et série doivent être différents',
			'settings.station.radioUser' => 'Identifiant de la radio',
			'settings.station.radioPass' => 'Mot de passe de la radio',
			'settings.station.radioLoginDescription' => 'Les identifiants Network → Remote de la radio, pas votre mot de passe Wi-Fi.',
			'settings.station.radioUserRequired' => 'L\'identifiant de pilotage à distance de la radio est requis',
			'settings.station.connectFailedBridgeClosed' => 'La passerelle a coupé la connexion aussitôt. Un autre programme de la station occupe peut-être le port de la radio : un logiciel de journalisation, WSJT-X ou rigctld.',
			'settings.station.connectFailedBridgeSaid' => ({required Object said}) => 'La passerelle a coupé la connexion aussitôt, en répondant « ${said} ».',
			'settings.station.connectFailedBusy' => 'Appareil déjà utilisé',
			'settings.station.connectFailedDenied' => 'Accès refusé',
			'settings.station.connectFailedDevice' => 'Appareil introuvable',
			'settings.station.connectFailedUnsupported' => 'Aucun pilote ne reconnaît la puce de cet adaptateur USB. Si vous savez de quelle puce il s\'agit, choisissez-la sous Pilote de la puce USB dans les Paramètres avancés.',
			'settings.station.connectFailedLines' => 'RTS/DTR n\'ont pas pu être maintenus dans l\'état réglé, le port a donc été fermé. Un autre programme a peut-être laissé le contrôle de flux matériel activé — débranchez puis rebranchez le câble.',
			'settings.station.connectFailedNetwork' => 'Impossible de trouver la radio sur le réseau. Vérifiez son adresse, et qu\'elle est allumée et joignable.',
			'settings.station.connectFailedListenPort' => ({required Object port}) => 'Le port ${port} de cet appareil est déjà utilisé. Fermez ce qui écoute dessus, ou changez de port.',
			'settings.station.connectFailedListen' => ({required Object port}) => 'Impossible d\'écouter sur le port ${port}. Choisissez un port entre 1024 et 65535.',
			'settings.station.connectFailedListenDetail' => ({required Object port, required Object detail}) => 'Impossible d\'écouter sur le port ${port} : ${detail}',
			'settings.station.gpsdNoDevice' => 'gpsd n\'a aucun récepteur GPS',
			'settings.station.gpsdSaid' => ({required Object message}) => 'gpsd a refusé : ${message}',
			'settings.station.gpsWaiting' => 'En attente de données NMEA',
			'settings.station.connectFailedReplyPort' => ({required Object port}) => 'Le port ${port} de cet appareil est déjà utilisé, et c\'est là qu\'arrivent les réponses. Fermez ce qui écoute dessus — y compris un autre nœud PstRotator — ou changez de port.',
			'settings.station.connectFailedTimeout' => 'La radio n\'a pas répondu à temps. Vérifiez qu\'elle est allumée et joignable.',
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
			'settings.station.models.yaesuGeneric' => 'Yaesu - Générique',
			'settings.station.models.icomGeneric' => 'Icom - Générique',
			'settings.station.models.kenwoodGeneric' => 'Kenwood - Générique',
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
			'settings.station.models.elecraftGeneric' => 'Elecraft - Générique',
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
			'settings.station.models.rigctld' => 'Radio pilotée via rigctld',
			'settings.station.models.rigctldNodeName' => 'Ma radio (via rigctld)',
			'settings.station.models.flrig' => 'Radio pilotée via flrig',
			'settings.station.models.flrigNodeName' => 'Ma radio (via flrig)',
			'settings.station.models.hrd' => 'Radio pilotée via Ham Radio Deluxe®',
			'settings.station.models.hrdNodeName' => 'Ma radio (via HRD)',
			'settings.station.models.n3fjp' => 'Radio pilotée via N3FJP',
			'settings.station.models.n3fjpNodeName' => 'Ma radio (via N3FJP)',
			'settings.station.models.commander' => 'Radio pilotée via DXLab Commander',
			'settings.station.models.commanderNodeName' => 'Ma radio (via Commander)',
			'settings.station.models.antenna' => 'Antenne',
			'settings.station.models.key' => 'Manipulateur CW',
			'settings.station.models.midiController' => 'Contrôleur MIDI',
			'settings.station.models.winkeyer' => 'WinKeyer',
			'settings.station.models.nmeaGps' => 'Récepteur GPS',
			'settings.station.models.gpsd' => 'gpsd',
			'settings.station.models.placeholderRadio' => 'Radio simulée',
			'settings.station.models.placeholderRadioNodeName' => 'Radio simulée',
			'settings.station.models.simulatedRotator' => 'Rotor simulé',
			'settings.station.models.simulatedSwitch' => 'Commutateur d\'antennes simulé',
			'settings.station.models.antennaGenius' => '4O3A Antenna Genius',
			'settings.station.models.sierraCoax' => 'Commutateur coaxial Sierra Radio CX-1',
			'settings.station.models.gs232a' => 'Interface de rotor Yaesu GS-232A',
			'settings.station.models.pstRotator' => 'PstRotator (pilotage UDP)',
			'settings.station.models.buddihex' => 'Rotor de mât BuddiHex (MastWerks)',
			'settings.station.models.rotctld' => 'Hamlib rotctld',
			'settings.station.models.everywareServer' => 'Serveur Green Heron Everyware',
			'settings.station.models.everywareRotor' => 'Rotor Green Heron Everyware',
			'settings.station.models.everywareSwitch' => 'Commutateur Green Heron Everyware',
			'settings.station.models.everywareDirectional' => 'Commutateur directionnel Green Heron Everyware',
			'settings.station.models.otrsp' => 'Commutateur SO2R (OTRSP)',
			'settings.station.models.rigSelectPro' => 'DX Engineering RigSelect Pro',
			'settings.station.models.ycccSo2r' => 'YCCC SO2R Box',
			'settings.station.models.so2rduino' => 'SO2Rduino',
			'settings.station.models.rtlSdr' => 'RTL-SDR',
			'settings.station.models.nesdr' => 'Nooelec NESDR',
			'settings.station.models.sdrplay' => 'SDRplay RSP',
			'settings.station.models.airspy' => 'Airspy R2 / Mini',
			'settings.station.models.airspyHf' => 'Airspy HF+',
			'settings.station.models.spyServer' => 'SpyServer (tout récepteur)',
			'settings.station.models.speExpert' => 'SPE Expert 1.3K-FA, 1.5K-FA, 2K-FA',
			'settings.station.models.speExpertNode' => 'SPE Expert',
			'settings.station.transports.network' => 'Réseau/Wi-Fi',
			'settings.station.transports.networkListen' => 'Réseau/Wi-Fi (entrant)',
			'settings.station.transports.tci' => 'TCI',
			'settings.station.transports.secureNetwork' => 'Réseau/Wi-Fi sécurisé',
			'settings.station.transports.usbSerial' => 'Série USB',
			'settings.station.transports.wifi' => 'Réseau/Wi-Fi',
			'settings.station.transports.bluetoothSerial' => 'Série Bluetooth',
			'settings.station.transports.bleSerial' => 'Bluetooth LE',
			'settings.station.transports.serialTcp' => 'Série sur TCP',
			'settings.station.transports.placeholder' => 'Factice',
			'settings.station.transports.usb' => 'USB',
			'settings.station.transports.everywareServer' => 'Via son serveur Everyware',
			'settings.station.troubleshootingTitle' => 'Si la radio se connecte mais n\'affiche aucune fréquence',
			'settings.station.ft891Troubleshooting' => 'La radio reçoit les commandes mais ne répond pas. C\'est presque toujours l\'une de ces causes :\n\n- **CAT RTS désactivé sur la radio, ou Maintenir RTS haut activé.** Avec **CAT RTS** activé (menu **05-08** du FT-891), la radio reste muette tant que RTS est bas — elle peut répondre une fois à l\'ouverture du port, puis plus rien. Choisir le port USB de la radio elle-même active **Maintenir RTS haut** dans les Paramètres avancés. Sur un Digirig, un SignaLink ou la plupart des câbles faits maison, RTS est le PTT, et le maintenir haut fait passer votre émetteur en émission : désactivez plutôt CAT RTS sur la radio.\n- **La vitesse doit correspondre** au CAT RATE de la radio (menu **05-06**). En cas de différence, la radio renvoie des données incohérentes ou rien du tout, et jamais d\'erreur.\n- **Une autre application occupe peut-être le port** : WSJT-X, fldigi et rigctld le gardent tous ouvert.',
			'settings.station.yaesuBinaryTroubleshootingTitle' => 'Si la radio se connecte mais n\'affiche aucune fréquence',
			'settings.station.yaesuBinaryTroubleshooting' => 'Cette radio utilise l\'ancien CAT Yaesu à cinq octets, et elle ne répond pas du tout dès que quelque chose ne va pas. C\'est presque toujours l\'une de ces causes :\n\n- **Le câble doit convertir les niveaux.** La prise CAT à l\'arrière n\'est ni du RS-232 ni de l\'USB ; elle nécessite un CT-62 ou un adaptateur équivalent. Un simple câble audio ou de données ne fonctionnera pas pour le CAT.\n- **La vitesse doit correspondre** au menu CAT RATE de la radio (**#14** sur un FT-817, **#19** sur un FT-857 ou FT-897). En cas de différence, la radio ne renvoie rien, et jamais d\'erreur.\n- **Ne laissez jamais rien mettre RTS ou DTR à l\'état haut sur ce port.** Sur la plupart des câbles pour ces radios, ces lignes servent au PTT et à la manipulation. Une ancienne interface alimentée par DTR fait exception : activez **Maintenir DTR haut** dans les Paramètres avancés pour celle-ci.\n- **Une autre application occupe peut-être le port** : WSJT-X, fldigi et rigctld le gardent tous ouvert.\n\nCe pilote a été écrit d\'après le tableau CAT publié par Yaesu et n\'a pas été testé sur l\'une de ces radios. S\'il ne fonctionne qu\'à moitié, cela vaut la peine de le signaler.',
			'settings.station.tenTecTroubleshootingTitle' => 'Si la radio se connecte mais n\'affiche aucune fréquence',
			'settings.station.tenTecEagleTroubleshooting' => '- **Le port USB-B à l\'arrière est la liaison CAT.** La radio apparaît comme un port série USB ; sous Windows, il lui faut le pilote USB vers UART de Ten-Tec, qui apparaît dans le Gestionnaire de périphériques sous « USB to UART (COMx) ».\n- **Une autre application occupe peut-être le port** : WSJT-X, fldigi et rigctld le gardent tous ouvert, tout comme l\'utilitaire de mise à jour du firmware de Ten-Tec.\n- **Régler la largeur du filtre depuis l\'application la retire au bouton BW** jusqu\'à ce que la radio soit éteinte puis rallumée. C\'est le fonctionnement normal de la radio.\n\nCe pilote a été écrit d\'après le guide de référence du programmeur de Ten-Tec. S\'il ne fonctionne qu\'à moitié, cela vaut la peine de le signaler, avec la version du firmware indiquée dans le menu de la radio.',
			'settings.station.tenTecOrionTroubleshooting' => '- **Utilisez un câble série DB-9 droit** vers le port SERIAL DATA, pas un câble null-modem.\n- **Cette entrée maintient RTS haut**, car l\'Orion utilise RTS et CTS pour son contrôle de flux. Sur une interface qui commande le PTT par RTS, comme un Digirig, désactivez Maintenir RTS haut dans les Paramètres avancés, sinon la radio passe en émission dès que l\'application se connecte.\n- **La CW depuis l\'application nécessite que le keyer interne de la radio soit activé.** S\'il est désactivé, la radio ignore ce que l\'application envoie.\n- **Une autre application occupe peut-être le port** : WSJT-X, fldigi et rigctld le gardent tous ouvert.\n\nCe pilote a été écrit d\'après le guide de référence du programmeur de Ten-Tec et n\'a pas été testé sur un Orion. S\'il ne fonctionne qu\'à moitié, cela vaut la peine de le signaler, avec la version du firmware indiquée dans le menu de la radio.',
			'settings.station.tenTecNoCw' => 'Le firmware de cette radio n\'accepte pas la CW depuis l\'application. Ten-Tec l\'a ajoutée dans le firmware 1.366 de l\'Orion.',
			'settings.station.tenTecKeyerOff' => 'Le keyer interne de la radio est désactivé, elle ignore donc la CW envoyée depuis l\'application. Activez le keyer dans le menu de la radio.',
			'settings.station.guohetecTroubleshootingTitle' => 'Si la radio se connecte mais n\'affiche aucune fréquence',
			'settings.station.guohetecTroubleshooting' => 'Le Q900 a deux protocoles CAT, et cette entrée utilise son protocole natif plutôt que l\'imitation du FT-817. Choisissez ici **Guohetec Q900**, pas un FT-817 — l\'imitation prend en charge moins de commandes, et la radio n\'indique pas lequel elle utilise.\n\n- **Le câble USB-C est la liaison CAT**, et il relie aussi la carte son. La vitesse n\'y a aucune importance ; le port ignore la valeur réglée.\n- **Ne laissez jamais rien mettre RTS ou DTR à l\'état haut sur ce port.** Sur un câble série, ces lignes servent au PTT et à la manipulation.\n- **Une autre application occupe peut-être le port** : WSJT-X, fldigi et rigctld le gardent tous ouvert.\n- **Une radio de deuxième génération se comporte différemment** d\'une radio de première génération. Appui long sur Menu, puis About : HW 2.0 correspond à la deuxième génération.\n\nCe pilote a été écrit d\'après le protocole publié par le fabricant et n\'a pas été testé sur l\'une de ces radios. S\'il ne fonctionne qu\'à moitié, cela vaut la peine de le signaler.',
			'settings.station.thetisTroubleshootingTitle' => 'Si la radio ne se connecte pas, ou se connecte mais ne suit pas',
			'settings.station.thetisTroubleshooting' => 'L\'application se connecte à **Thetis**, le logiciel qui pilote la radio, et non à la radio elle-même : un ANAN n\'a pas de CAT propre.\n\n- **Le serveur CAT de Thetis doit être en cours d\'exécution.** Dans Thetis, Setup → Serial/Network/Midi CAT → Network, cochez **Server Running**. Ce n\'est pas le serveur TCI, qui est autre chose.\n- **Le port** est 13013 sauf si vous l\'y avez modifié.\n- **Depuis un autre ordinateur**, le serveur de Thetis doit écouter sur son adresse réseau plutôt que sur 127.0.0.1, et son pare-feu doit laisser passer le port.\n- **La puissance nominale** est celle délivrée à pleine excitation : 100 W sur la plupart des ANAN, 200 W sur le 8000DLE, 10 W sur le 10E. L\'application règle la puissance en proportion de celle-ci.\n- **Les messages CW partent par le keyer CWX de Thetis.** Si l\'un d\'eux ne part pas, ouvrez la fenêtre CWX dans Thetis et réessayez.\n\nCette entrée a été écrite d\'après la référence CAT publiée de Thetis et n\'a pas été testée sur une radio. Si elle ne fonctionne qu\'à moitié, cela vaut la peine de le signaler.',
			'settings.station.tciTroubleshootingTitle' => 'Si la radio ne se connecte pas, ou se connecte mais ne suit pas',
			'settings.station.thetisTciTroubleshooting' => 'L\'application se connecte à **Thetis**, le logiciel qui pilote la radio, par **TCI**, et non à la radio elle-même : un ANAN n\'a pas de CAT propre. Le **serveur TCI** de Thetis doit être en cours d\'exécution ; il se configure dans le Setup de Thetis, séparément de son serveur CAT TCP/IP. Le scope de bande nécessite Thetis 2.10.3.13 ou une version ultérieure.',
			'settings.station.expertSdrTciTroubleshooting' => 'L\'application se connecte à **ExpertSDR3**, le logiciel qui pilote la radio, par **TCI**. Le **serveur TCI** d\'ExpertSDR3 doit être activé dans ses paramètres.',
			'settings.station.tciTroubleshooting' => '- **Le port** est 50001 sauf si vous l\'y avez modifié. ExpertSDR2 utilisait 40001.\n- **Depuis un autre ordinateur**, le serveur doit écouter sur son adresse réseau plutôt que sur 127.0.0.1, et son pare-feu doit laisser passer le port.\n- **La puissance nominale** est celle délivrée à pleine excitation. L\'application règle la puissance en proportion de celle-ci.\n\nCette entrée a été écrite d\'après la spécification TCI et n\'a pas été testée sur une radio. Si elle ne fonctionne qu\'à moitié, cela vaut la peine de le signaler.',
			'settings.station.yaesuTroubleshootingTitle' => 'Si la radio se connecte mais n\'affiche aucune fréquence',
			'settings.station.yaesuTroubleshooting' => 'La radio reçoit les commandes mais ne répond pas. C\'est presque toujours l\'une de ces causes :\n\n- **CAT RTS doit être sur OFF sur la radio.** S\'il est activé, la radio attend une ligne de handshake que l\'application garde à l\'état bas. Sur un Digirig, un SignaLink ou la plupart des câbles faits maison, cette même ligne est le PTT : la passer à l\'état haut ferait passer votre émetteur en émission. Sur le port USB de la radio elle-même, **Maintenir RTS haut** dans les Paramètres avancés est l\'alternative. L\'emplacement de ce réglage varie selon le modèle (menu **05-08** sur un FT-891).\n- **La vitesse doit correspondre** au menu CAT RATE de la radio. En cas de différence, la radio renvoie des données incohérentes ou rien du tout, et jamais d\'erreur.\n- **Une autre application occupe peut-être le port** : WSJT-X, fldigi et rigctld le gardent tous ouvert.\n- **Les modes suivent la table du FT-891.** La majeure partie de la gamme Yaesu y correspond, mais une radio qui numérote ses modes différemment affichera et réglera le mauvais mode pour ceux-là. La fréquence n\'est pas concernée.',
			'settings.station.ftdx3000Troubleshooting' => '**Le menu 037 CAT SELECT doit être sur USB** pour le CAT via le port USB de la radio ; réglé sur RS232C, le CAT passe par la prise à l\'arrière.\n\nCette entrée a été écrite d\'après la documentation CAT publiée et n\'a pas été testée sur un FTDX3000. Si elle ne fonctionne qu\'à moitié, cela vaut la peine de le signaler.',
			'settings.station.yaesuRs232Troubleshooting' => 'La radio reçoit les commandes mais ne répond pas. C\'est presque toujours l\'une de ces causes :\n\n- **La prise CAT est en RS-232.** Il lui faut un adaptateur USB-série et un câble DB-9 droit — un câble null-modem croise les lignes, et la radio ne reçoit jamais rien.\n- **CAT RTS doit être sur OFF sur la radio.** S\'il est activé, la radio attend une ligne de handshake que l\'application garde à l\'état bas, sauf si **Maintenir RTS haut** est activé dans les Paramètres avancés.\n- **La vitesse doit correspondre** au menu CAT RATE de la radio. En cas de différence, la radio renvoie des données incohérentes ou rien du tout, et jamais d\'erreur.\n- **Une autre application occupe peut-être le port** : WSJT-X, fldigi et rigctld le gardent tous ouvert.\n\nCette entrée a été écrite d\'après la documentation CAT publiée et n\'a pas été testée sur l\'une de ces radios. Si elle ne fonctionne qu\'à moitié, cela vaut la peine de le signaler.',
			'settings.station.yaesuUsbTroubleshooting' => 'La radio reçoit les commandes mais ne répond pas. C\'est presque toujours l\'une de ces causes :\n\n- **Utilisez le premier des deux ports USB de la radio.** Le CAT est normalement sur le premier (le port COM **Enhanced** sous Windows) ; le second (**Standard**) sert au PTT et à la manipulation. Le sélecteur pointe sur le premier chaque fois qu\'il peut distinguer les deux.\n- **CAT RTS sur OFF sur la radio, ou Maintenir RTS haut activé.** Quand le menu **CAT RTS** de la radio est activé, elle reste muette tant que RTS est à l\'état bas — elle peut répondre une fois à l\'ouverture du port, puis plus rien. Choisir le port USB de la radio elle-même active **Maintenir RTS haut** dans les Paramètres avancés. Sur un Digirig, un SignaLink ou la plupart des câbles faits maison, RTS est le PTT, et le maintenir haut fait passer votre émetteur en émission : désactivez plutôt CAT RTS sur la radio.\n- **La vitesse doit correspondre** au menu CAT RATE de la radio. En cas de différence, la radio renvoie des données incohérentes ou rien du tout, et jamais d\'erreur.\n- **Une autre application occupe peut-être le port** : WSJT-X, fldigi et rigctld le gardent tous ouvert.',
			'settings.station.k4SerialNotes' => 'Branchez la prise USB-B (PC) à l\'arrière du K4. USB-PC1 comme USB-PC2 conviennent pour le CAT ; choisissez un port inutilisé et reprenez la valeur de son réglage Serial USB-PCn: Baud Rate sur la radio. Cette application préremplit 38400 ; changez cette valeur si nécessaire. Une autre application devra utiliser l\'autre port ou l\'Ethernet.\n\nCette connexion pilote la radio et ses keyers ; elle n\'envoie pas d\'audio à cette application.',
			'settings.station.k4TcpNotes' => 'Reliez la prise Ethernet du K4 à votre réseau local. Entrez son nom d\'hôte ou son adresse IP et le port CAT 9200. Cette application utilise le même hôte sur le port fixe 9201 quand un panadapter ou un waterfall est visible ; changer le port CAT ne change pas le port du spectre.\n\nLe spectre montre le récepteur principal. Ses contrôles de zoom, de réglage de référence et de vitesse n\'agissent que sur l\'affichage de cette application. La diffusion audio n\'est pas prise en charge.',
			'settings.station.k4PowerTimeout' => 'La puissance du K4 n\'a pas été changée, car la radio n\'a pas confirmé sa plage de puissance de sortie. Veuillez réessayer.',
			'settings.station.k4RemoteNotes' => 'Activez l\'accès à distance sur votre K4 et entrez son mot de passe réseau. Main et Sub partagent une seule connexion chiffrée pour le pilotage de la radio et le spectre. Le port par défaut est 9204 ; entrez votre port redirigé si vous vous connectez à distance.\n\nLa lecture audio et la diffusion du micro ne sont pas prises en charge.',
			'settings.station.k4ReceiverMain' => 'Main',
			'settings.station.k4ReceiverSub' => 'Sub',
			'settings.station.k4SubReceiverOff' => 'Le récepteur Sub du K4 est désactivé',
			'settings.station.k4RemotePasswordRequired' => 'Entrez le mot de passe réseau du K4 pour vous connecter de façon sécurisée.',
			'settings.station.k4RemoteHandshakeFailed' => 'Le K4 n\'a pas pu établir de connexion sécurisée. Vérifiez son mot de passe réseau et ses réglages d\'accès à distance.',
			'settings.station.k4RemoteUnreachable' => 'Impossible de joindre la connexion sécurisée du K4. Vérifiez son adresse, son port et ses réglages d\'accès à distance.',
			'settings.station.k4PowerRange' => 'La puissance du K4 doit être de 0,1 à 110 W, ou de 0,0001 à 0,01 W quand la sortie milliwatt du transverter est active.',
			'settings.station.k3CwVoxOff' => 'Le VOX est désactivé en CW : la radio ne produit que le sidetone. Appuyez sur VOX sur la radio pour passer sur l\'air.',
			'settings.station.elecraftTroubleshootingTitle' => 'Si la radio se connecte mais n\'affiche aucune fréquence',
			'settings.station.elecraftTroubleshooting' => 'Les radios Elecraft parlent le CAT Kenwood, et un KX2 comme un KX3 ont été utilisés ainsi — VFO dans les deux sens, changement de mode et battement nul CW, tout fonctionne.\n\nSi la radio ne répond pas, c\'est presque toujours l\'une de ces causes :\n\n- **La vitesse doit correspondre** à celle réglée sous **RS232** dans le menu de la radio. Ces radios sont livrées réglées sur 38400. En cas de différence, la radio renvoie des données incohérentes ou rien du tout, et jamais d\'erreur.\n- **Une autre application occupe peut-être le port** : WSJT-X, fldigi et rigctld le gardent tous ouvert.\n\n**Si la fréquence est correcte mais pas le mode**, dites-le-nous. Les entrées KX2 et KX3 lisent le mode à une position de la réponse d\'état de la radio que nous avons déterminée d\'après les radios que nous avons vues, et seul un signalement peut nous apprendre qu\'un firmware le place ailleurs.\n\nNous n\'avons aucun retour sur le K3, ni dans un sens ni dans l\'autre : dites-nous ce qui se passe si vous en utilisez un. Le K4 a sa propre entrée.',
			'settings.station.lab599TroubleshootingTitle' => 'Si la radio se connecte mais n\'affiche aucune fréquence',
			'settings.station.lab599Troubleshooting' => 'La gamme TX-500 parle le CAT Kenwood. La fréquence et le mode ont été testés à travers un LiNK500MP ; la puissance et les indicateurs sont écrits d\'après la référence CAT de Lab599, alors merci de nous signaler ce qui se passe, que cela fonctionne ou non.\n\n- **La vitesse doit correspondre** au réglage CAT de la radio, 9600 sauf si vous l\'avez changé. En cas de différence, la radio renvoie des données incohérentes ou rien du tout, et jamais d\'erreur.\n- **Choisissez le protocole CAT sur la radio.** TS-2000 couvre la fréquence, le mode et la puissance. LAB599 permet en plus à l\'application de passer la radio en DIG, de la voir émettre en DIG et de lire sa tension d\'alimentation.\n- **À travers un LiNK500MP**, maintenez le bouton VFO appuyé environ trois secondes pour confier le pilotage CAT à l\'interface.\n- **Réglez le mode du LiNK500MP selon la connexion** : Mode 3 pour le Bluetooth, Mode 4 pour le Bluetooth LE. Dans tout autre mode, une recherche Bluetooth LE ne le trouve pas.\n- **En Bluetooth**, le LiNK500MP s\'appaire sous la forme de deux ports série, dont un seul transporte le CAT. Si la radio reste muette, choisissez l\'autre.',
			'settings.station.lab599TroubleshootingIos' => 'La gamme TX-500 parle le CAT Kenwood. La fréquence et le mode ont été testés à travers un LiNK500MP ; la puissance et les indicateurs sont écrits d\'après la référence CAT de Lab599, alors merci de nous signaler ce qui se passe, que cela fonctionne ou non.\n\n- **Réglez le LiNK500MP sur le Mode 4**, son mode Bluetooth LE, avant de le rechercher. Dans tout autre mode, un iPhone ou un iPad ne peut pas le trouver.\n- **Confiez le pilotage CAT au LiNK500MP** : maintenez le bouton VFO de la radio appuyé environ trois secondes.\n- **Choisissez le protocole CAT sur la radio.** TS-2000 couvre la fréquence, le mode et la puissance. LAB599 permet en plus à l\'application de passer la radio en DIG, de la voir émettre en DIG et de lire sa tension d\'alimentation.',
			'settings.station.rgoTroubleshootingTitle' => 'Si la radio se connecte mais n\'affiche aucune fréquence',
			'settings.station.rgoTroubleshooting' => 'Le RGO ONE parle le CAT Kenwood sur son port USB, à partir du firmware 1.11 (le menu 37 affiche le vôtre). La fréquence, le mode, l\'émission, la puissance, le S-mètre et la manipulation CW ont tous été testés sur la radio.\n\n- **Utilisez le port USB.** Il apparaît comme un port série et répond à n\'importe quelle vitesse : le menu 22 ne règle que la vitesse du port CAT TTL arrière.\n- **Laissez Maintenir RTS haut et Maintenir DTR haut désactivés** (dans les Paramètres avancés). Avec les menus 32 et 33 activés, la radio manipule la CW par DTR et émet par RTS.\n- **Une autre application occupe peut-être le port** : WSJT-X, fldigi et rigctld le gardent tous ouvert.',
			'settings.station.kenwoodTroubleshootingTitle' => 'Si la radio se connecte mais n\'affiche aucune fréquence',
			'settings.station.kenwoodTroubleshooting' => 'Ce pilote a fait ses preuves avec les TS-590SG et TS-480 de Kenwood, les QMX et QCX-mini de QRP Labs, et les KX2 et KX3 d\'Elecraft. Le reste de la gamme est écrit d\'après les références CAT publiées, alors merci de nous signaler ce qui se passe, que cela fonctionne ou non.\n\nSi la radio ne répond pas, c\'est presque toujours l\'une de ces causes :\n\n- **La vitesse doit correspondre** au menu CAT de la radio. En cas de différence, la radio renvoie des données incohérentes ou rien du tout, et jamais d\'erreur.\n- **Une autre application occupe peut-être le port** : WSJT-X, fldigi et rigctld le gardent tous ouvert.\n- **Sur certaines radios, le CAT doit être activé** dans le menu avant qu\'elles ne répondent.\n- **Les radios Kenwood attendent RTS** : leur port CAT l\'utilise comme handshake, donc Maintenir RTS haut (dans les Paramètres avancés) doit être activé. Une connexion configurée avant qu\'il ne soit activé par défaut peut l\'avoir désactivé. Sur un Digirig ou un autre câble qui commande le PTT par RTS, désactivez-le, sinon la radio passe en émission.\n\n**Plusieurs interfaces SDR parlent ce même protocole**, cette entrée vaut donc la peine d\'être essayée pour elles aussi ; les radios Elecraft sont listées séparément, sous Elecraft. Si la fréquence est correcte mais que le mode est faux ou absent, c\'est la seule partie qui diffère d\'un modèle à l\'autre — l\'application le déduit de la radio et, à défaut, le demande directement, le mode peut donc simplement arriver avec un peu de retard.',
			'settings.station.statusConnected' => 'Connecté',
			'settings.station.statusLost' => 'Déconnecté',
			'settings.station.notConfigured' => 'Non configuré',
			'settings.station.currentConfiguration' => 'Configuration actuelle',
			'settings.station.so2rRadioName' => ({required Object radio, required Object name}) => '${radio} : ${name}',
			'settings.station.so2rQueueMessages' => 'Messages mis en file d\'attente au lieu d\'interrompre',
			'settings.station.so2rQueueMessagesDescription' => 'Avec deux radios, un message destiné à l\'une attend tant que l\'autre émet, au lieu de l\'interrompre.',
			'settings.station.so2rSwitch' => 'Commutateur SO2R',
			'settings.station.so2rSwitchBuiltIn' => ({required Object radio}) => 'Intégré à ${radio}',
			'settings.station.so2rSwitchComputer' => 'Cet ordinateur',
			'settings.station.so2rSwitchSettings' => 'Paramètres du commutateur SO2R',
			'settings.station.so2rStereo' => 'Stéréo : Radio A à gauche, Radio B à droite',
			'settings.station.so2rListenWhileTransmitting' => 'Écouter l\'autre radio pendant l\'émission',
			'settings.station.noRadioBSelected' => 'Aucune Radio B sélectionnée',
			'settings.station.radioMode' => 'Mode de la radio',
			'settings.station.keyerNotSupported' => 'Non pris en charge par la radio actuelle',
			'settings.station.catControlPreferences' => 'Préférences de pilotage CAT',
			'settings.station.chooseTransceiver' => 'Choisir le transceiver',
			'settings.station.configurationSection' => 'Plus de détails',
			'settings.station.noTransceiverSelected' => 'Aucun transceiver sélectionné',
			'settings.station.makeMainVfo' => ({required Object name}) => 'Utiliser ${name} pour le VFO principal',
			'settings.station.sectionTransceivers' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, zero: 'Aucun transceiver', one: '${count} transceiver', other: '${count} transceivers', ), 
			'settings.station.sectionAntennas' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} antenne', other: '${count} antennes', ), 
			'settings.station.sectionOtherEquipment' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} autre appareil', other: '${count} autres appareils', ), 
			'settings.station.equipmentInventory' => 'Inventaire du matériel',
			'settings.station.equipmentInUse' => 'Contrôles radio',
			'settings.station.noTransceiver' => 'Aucun',
			'settings.station.peerRadioNotAvailable' => 'Non disponible',
			'settings.station.peerRadioOnDevice' => ({required Object device}) => 'Sur ${device}',
			'settings.station.peerRadioElsewhereTitle' => ({required Object radio}) => '${radio} est sur un autre appareil',
			'settings.station.peerRadioElsewhereMessage' => ({required Object device}) => 'Cette radio est connectée à ${device}. Sa connexion et ses paramètres se configurent sur cet autre appareil.',
			'settings.station.antennaInUse' => 'Antenne utilisée',
			'settings.station.loggedKey' => 'Manipulateur utilisé',
			'settings.station.chooseLocationSource' => 'Choisir d\'où provient l\'emplacement',
			'settings.station.locationFromThis' => ({required Object name}) => 'Obtenir l\'emplacement via ${name}',
			'settings.station.systemLocation.windows' => 'Service de localisation de Windows',
			'settings.station.systemLocation.macos' => 'Service de localisation de macOS',
			'settings.station.systemLocation.linux' => 'Service de localisation de Linux',
			'settings.station.systemLocation.browser' => 'Localisation du navigateur',
			'settings.station.systemLocation.device' => 'Localisation de l\'appareil',
			'settings.station.scopeInUse' => 'Source du spectre',
			'settings.station.scopeRadiosOwn' => 'Le scope de la radio',
			'settings.station.split' => 'Split',
			'settings.station.splitSwap' => 'Permuter A/B',
			'settings.station.splitCopy' => 'Copier A vers B',
			'settings.station.splitMode' => 'Mode',
			'settings.station.splitNormal' => 'Normal',
			'settings.station.splitNormalDetail' => 'Normal (RX sur A, TX et réglage sur B)',
			'settings.station.splitRunning' => 'Run',
			'settings.station.splitRunningDetail' => 'Run (RX et réglage sur A, TX sur B)',
			'settings.station.secondReceiver' => 'Second récepteur',
			'settings.station.secondReceiverFollows' => 'Le second récepteur suit',
			'settings.station.secondReceiverFollowsNothing' => 'Rien, il se règle séparément',
			'settings.station.secondReceiverFollowsReceive' => 'La fréquence de réception',
			'settings.station.secondReceiverFollowsTransmit' => 'La fréquence d\'émission',
			'settings.station.keyInUse' => 'Manipulation CW',
			'settings.station.phoneKeying' => 'Keyer vocal',
			'settings.station.phoneKeyingNone' => 'Aucun',
			'settings.station.phoneKeyingRadio' => ({required Object radio}) => 'Mémoires de ${radio}',
			'settings.station.phoneKeyingComputer' => 'Audio sur cet ordinateur',
			'settings.station.phoneKeyingComputerWords' => 'Audio et mots sur cet ordinateur',
			'settings.station.phoneKeyingOff' => 'Le keyer vocal est désactivé',
			'settings.station.computerVoiceSettings' => 'Audio de l\'ordinateur',
			'settings.station.cwKeyingOptions' => 'Options de manipulation CW',
			'settings.station.noneSelected' => 'Aucun',
			'settings.station.moreSettings' => 'Plus de paramètres',
			'settings.station.icomCivTroubleshootingTitle' => 'Si deux ports série apparaissent pour la même radio',
			'settings.station.icomCivTroubleshooting' => 'Plusieurs radios Icom, dont l\'IC-705, présentent **deux** ports série USB à la fois (Icom les appelle Port A et Port B), tous deux réglés en CI-V par défaut. Ni cette application ni votre système d\'exploitation ne peuvent les distinguer autrement : le même identifiant fabricant/produit USB apparaît simplement deux fois, parfois marqué ici d\'un suffixe `#2`. **Le Port A est généralement le bon** — normalement le premier que liste votre système ou votre navigateur, et quand cette application peut distinguer les deux ports, elle marque celui-là comme suggéré. Si les commandes partent et que la radio ne répond jamais, essayez ensuite l\'autre port.',
			'settings.station.civAddressTroubleshootingTitle' => 'Si la radio ne répond jamais',
			'settings.station.civAddressTroubleshooting' => '- **L\'adresse CI-V doit correspondre** au menu de la radio. Cette entrée préremplit l\'adresse d\'usine du modèle, mais une radio qui partage un bus CI-V est justement le cas où on la change. Une trame envoyée à la mauvaise adresse est ignorée en silence, ce qui ressemble à s\'y méprendre à un câble hors service.\n- **La vitesse doit correspondre** au CI-V BAUD RATE de la radio (en USB, CI-V USB Baud Rate). Réglez la radio sur la même valeur que celle affichée ici, **pas sur Auto**. En Auto, certaines radios, dont l\'IC-7300, se connectent puis cessent de répondre au bout d\'une minute environ.\n- **Une autre application occupe peut-être le port** : WSJT-X, fldigi et rigctld le gardent tous ouvert.',
			'settings.station.civAddressFixedSpeedTroubleshooting' => ({required Object speed}) => '- **L\'adresse CI-V doit correspondre** au menu de la radio. Cette entrée préremplit l\'adresse d\'usine du modèle, mais une radio qui partage un bus CI-V est justement le cas où on la change. Une trame envoyée à la mauvaise adresse est ignorée en silence, ce qui ressemble à s\'y méprendre à un câble hors service.\n${speed}\n- **Une autre application occupe peut-être le port** : WSJT-X, fldigi et rigctld le gardent tous ouvert.',
			'settings.station.icomUsbSpeedFollows' => '- **Il n\'y a pas de vitesse à régler.** En USB, cette radio parle à la vitesse qu\'utilise l\'ordinateur, et cette entrée utilise toujours 115200, la vitesse dont le scope a besoin.',
			'settings.station.ic7610UsbSpeed' => '- **Réglez CI-V USB Baud Rate sur 115200**, la vitesse que cette entrée utilise toujours, car le scope en a besoin — **pas sur Auto**. Une radio réglée sur toute autre vitesse ne répond que par le silence.',
			'settings.station.civTransceiveTitle' => 'Si l\'application tarde à suivre la radio',
			'settings.station.civTransceive' => 'Si l\'application met plusieurs secondes à afficher un changement de fréquence ou de mode fait sur la radio, activez le réglage **CI-V Transceive** de la radio (sur la plupart des modèles actuels, sous SET > Connectors > CI-V). Quand il est activé, la radio signale chaque changement à l\'instant où il se produit. Quand il est désactivé, l\'application ne voit un changement qu\'à sa prochaine interrogation, toutes les quelques secondes.',
			'settings.station.ic7300Mk2Note' => '\n- L\'**IC-7300 MK2** est livré avec l\'adresse `B6`, et non la `94` préremplie ici — choisissez plutôt l\'entrée IC-7300 MK2.',
			'settings.station.ic705PortNote' => '\n- L\'**IC-705** présente deux ports série USB, tous deux nommés d\'après la radio. Le CI-V est sur le **premier**, vers lequel le sélecteur pointe chaque fois qu\'il peut distinguer les deux.',
			'settings.station.ic7760PortNote' => '\n- L\'**IC-7760** parle le CI-V sur le **Port A** des deux ports série USB qu\'il présente.',
			'settings.station.x6100PortNote' => '\n- Le **X6100** parle le CI-V sur son port **DEV** — le second des deux ports série qu\'il présente, et celui vers lequel pointe le sélecteur.',
			'settings.station.rigctldTroubleshootingTitle' => 'Si l\'application ne peut pas se connecter',
			'settings.station.rigctldTroubleshooting' => 'Cette entrée se connecte à un **démon rigctld que vous exécutez vous-même**, et non directement à la radio — le backend de Hamlib dialogue avec la radio et prend en charge des centaines de modèles.\n\n- **Le démon doit déjà être en cours d\'exécution**, par exemple `rigctld -m 1035 -r /dev/ttyUSB0`. Trouvez le numéro de modèle de votre radio avec `rigctl -l`.\n- **Depuis une autre machine**, lancez-le avec `-T 0.0.0.0` : par défaut, rigctld n\'accepte que les connexions venant de la machine sur laquelle il s\'exécute.\n- **Le port** est 4532, sauf si vous avez lancé le démon avec `-t`.\n- Une fois la connexion établie, une fréquence absente signifie généralement que le démon lui-même ne parvient pas à joindre la radio. Testez-le avec `rigctl -m 2 f` sur la machine du démon.',
			'settings.station.flrigTroubleshootingTitle' => 'Si l\'application ne peut pas se connecter',
			'settings.station.flrigTroubleshooting' => 'La connexion se fait avec un **programme flrig que vous exécutez vous-même**, et non directement avec la radio — flrig communique avec la radio et prend en charge la plupart des marques et modèles.\n\n- **flrig doit déjà être en cours d\'exécution**, avec son transceiver configuré et connecté.\n- **Le port** est 12345, sauf si vous l\'avez changé dans la configuration de flrig (Config → Setup → Server).\n- **Depuis une autre machine**, assurez-vous que le serveur de flrig est joignable. Il écoute sur toutes les interfaces, mais votre pare-feu n\'est peut-être pas du même avis.\n- Une fois connecté, une fréquence absente signifie généralement que flrig lui-même n\'arrive pas à joindre la radio. Vérifiez que l\'affichage de flrig suit bien le VFO de la radio.',
			'settings.station.hrdTroubleshootingTitle' => 'Si l\'application ne peut pas se connecter',
			'settings.station.hrdTroubleshooting' => 'La connexion se fait avec **Rig Control de Ham Radio Deluxe, en cours d\'exécution sur votre ordinateur**, et non directement avec la radio — HRD communique avec la radio.\n\n- **Rig Control doit déjà être en cours d\'exécution** et connecté à la radio.\n- **Son serveur IP doit être activé.** Rig Control ne communique avec les autres programmes que par son intermédiaire.\n- **Le port** est 7809, sauf si vous l\'avez changé dans les paramètres du serveur IP.\n- **Depuis une autre machine**, assurez-vous que votre pare-feu laisse passer la connexion.\n\nCette entrée a été écrite d\'après les descriptions publiées du protocole de HRD et n\'a pas été testée avec HRD. Si elle ne fonctionne qu\'à moitié, cela vaut la peine de le signaler.',
			'settings.station.n3fjpTroubleshootingTitle' => 'Si l\'application ne peut pas se connecter',
			'settings.station.n3fjpTroubleshooting' => 'La connexion se fait avec **un logiciel de journalisation N3FJP en cours d\'exécution sur votre ordinateur**, et non directement avec la radio — N3FJP communique avec la radio.\n\n- **L\'API du programme doit être activée** : Settings → Application Program Interface, cochez **TCP API Enabled**.\n- **Le port** est 1100, sauf si vous l\'avez changé à cet endroit.\n- **N3FJP doit avoir une interface radio configurée** pour suivre ou régler la radio. Sans elle, il n\'indique que ce qui est tapé dans sa fenêtre de saisie.\n- N3FJP n\'indique que la bande, le mode et la fréquence : ni puissance, ni état d\'émission.\n\nCette entrée a été écrite d\'après l\'API publiée de N3FJP et n\'a pas été testée avec N3FJP. Si elle ne fonctionne qu\'à moitié, cela vaut la peine de le signaler.',
			'settings.station.commanderTroubleshootingTitle' => 'Si l\'application ne peut pas se connecter',
			'settings.station.commanderTroubleshooting' => 'La connexion se fait avec **DXLab Commander, en cours d\'exécution sur votre ordinateur**, et non directement avec la radio — Commander communique avec la radio.\n\n- **Commander doit déjà être en cours d\'exécution** et connecté à la radio.\n- **Son service réseau doit être activé** : le bouton **Net Serv** dans le panneau Radio de la fenêtre Configuration de Commander.\n- **Le port** est 52002, le troisième port du bloc qui commence au **Base Port** de Net Serv (52000, sauf si vous l\'avez changé).\n- **Depuis une autre machine**, assurez-vous que votre pare-feu laisse passer la connexion.\n\nCette entrée a été écrite d\'après les messages TCP publiés de Commander et n\'a pas été testée avec Commander. Si elle ne fonctionne qu\'à moitié, cela vaut la peine de le signaler.',
			'settings.station.ic705TroubleshootingTitle' => 'Si la radio ne répond jamais',
			'settings.station.ic705Troubleshooting' => 'La radio n\'a qu\'**une seule** session de pilotage à distance. Quand la demande de connexion est ignorée, c\'est presque toujours que quelque chose d\'autre l\'utilise.\n\n- **Fermez tout autre client.** wfview ou RS-BA1 connecté à la même radio occupe cette unique session, et la demande de connexion faite ici est simplement ignorée pendant ce temps.\n- **Vérifiez les paramètres réseau de la radio.** Le WLAN doit être activé, la radio doit être sur le même réseau, et sa fonction de pilotage à distance (Network) doit être activée.\n- **Les ports doivent correspondre** au Control Port et au Serial Port (UDP) de la radio, ou aux ports redirigés vers eux. Un mauvais port n\'obtient que le silence, comme une radio éteinte.\n- **Éteignez puis rallumez le WLAN de la radio** si cela reste bloqué. Cela libère de façon fiable une session bloquée sur la radio.\n\nUn **mauvais mot de passe est refusé explicitement**, il ne se heurte pas au silence. Si vous êtes arrivé ici plutôt que sur un message « refusé », le mot de passe n\'est pas en cause.',
			'settings.station.icomLanTroubleshooting' => 'La radio n\'a qu\'**une seule** session de pilotage à distance. Quand la demande de connexion est ignorée, c\'est presque toujours que quelque chose d\'autre l\'utilise.\n\n- **Fermez tout autre client.** wfview, RS-BA1 ou Remote Utility d\'Icom connecté à la même radio occupe cette unique session, et la demande de connexion faite ici est simplement ignorée pendant ce temps.\n- **Vérifiez les paramètres réseau de la radio.** Son port LAN doit être relié au même réseau que cet appareil, son **Network Control** doit être activé, et l\'identifiant et le mot de passe doivent être configurés comme utilisateur réseau sur la radio.\n- **Les ports doivent correspondre** au Control Port et au Serial Port (UDP) de la radio, ou aux ports redirigés vers eux. Un mauvais port n\'obtient que le silence, comme une radio éteinte.\n- **Si elle se connecte mais ne répond jamais**, l\'adresse CI-V indiquée ici doit correspondre au menu CI-V ADDRESS de la radio. Cette entrée préremplit l\'adresse d\'origine du modèle.\n- **Éteignez puis rallumez la radio** si cela reste bloqué.',
			'settings.station.statusStale' => 'Ne répond pas',
			_ => null,
		} ?? switch (path) {
			'settings.station.statusDisconnected' => 'Non connecté',
			'settings.station.statusConnecting' => 'Connexion…',
			'settings.station.statusDisconnecting' => 'Déconnexion…',
			'settings.station.statusError' => 'Échec de la connexion',
			'settings.station.currentRadioSettings' => 'Réglages actuels de la radio',
			'settings.station.antennaBands' => 'Bandes',
			'settings.station.antennaType' => 'Type d\'antenne',
			'settings.station.antennaTypeRequired' => 'Choisissez un type d\'antenne',
			'settings.station.antennaTypes.dipole' => 'Dipôle',
			'settings.station.antennaTypes.vertical' => 'Verticale',
			'settings.station.antennaTypes.yagiBeam' => 'Yagi / Beam',
			'settings.station.antennaTypes.loop' => 'Boucle',
			'settings.station.antennaTypes.longWire' => 'Long fil / EFHW',
			'settings.station.antennaTypes.otherType' => 'Autre',
			'settings.station.keyType' => 'Type de manipulateur',
			'settings.station.keyTypeRequired' => 'Choisissez un type de manipulateur',
			'settings.station.keyTypes.straight' => 'Pioche',
			'settings.station.keyTypes.sideswiper' => 'Sideswiper',
			'settings.station.keyTypes.bug' => 'Bug (semi-automatique mécanique)',
			'settings.station.keyTypes.fullyAutomatic' => 'Keyer entièrement automatique',
			'settings.station.keyTypes.singlePaddle' => 'Simple palette',
			'settings.station.keyTypes.dualPaddle' => 'Double palette',
			'settings.station.keyTypes.computerDriven' => 'Piloté par ordinateur',
			'settings.station.keyTypes.otherType' => 'Autre',
			'settings.station.softwareIntermediaries' => 'Logiciels intermédiaires',
			'settings.station.otherBrands' => 'Autres marques',
			'settings.station.otherEquipment' => 'Autre matériel (antennes, manipulateurs, etc.)',
			'settings.station.developmentTools' => 'Outils de développement',
			'settings.station.newAntenna' => 'Nouvelle antenne',
			'settings.station.newKey' => 'Nouveau manipulateur',
			'settings.station.newKeyer' => 'WinKeyer (K1EL ou compatible)',
			'settings.station.newMidiController' => 'Contrôleur MIDI',
			'settings.station.newGpsReceiver' => 'Récepteur GPS (USB, série ou réseau)',
			'settings.station.newGpsd' => 'gpsd (démon GPS)',
			'settings.station.midi.name' => 'Nom',
			'settings.station.midi.device' => 'Appareil',
			'settings.station.midi.deviceNone' => 'Choisissez un appareil',
			'settings.station.midi.deviceMissing' => ({required Object name}) => '${name} (non connecté)',
			'settings.station.midi.statusConnected' => 'Connecté',
			'settings.station.midi.statusWaiting' => 'Non connecté — branchez-le ou allumez-le',
			'settings.station.midi.statusNoDevice' => 'Choisissez l\'appareil qui correspond à ce contrôleur',
			'settings.station.midi.statusUnavailable' => 'Le MIDI n\'est pas disponible sur cet appareil',
			'settings.station.midi.statusFailed' => ({required Object message}) => 'Impossible de l\'ouvrir : ${message}',
			'settings.station.midi.lastMessage' => 'Dernier message',
			'settings.station.midi.lastNone' => 'Bougez un contrôle pour voir ce qu\'il envoie',
			'settings.station.midi.notMapped' => 'non assigné',
			'settings.station.midi.shortcut' => ({required Object command}) => 'raccourci ${command}',
			'settings.station.midi.sectionRadioA' => 'Radio A',
			'settings.station.midi.sectionRadioB' => 'Radio B',
			'settings.station.midi.radioBNeedsSo2r' => 'Les contrôles de la radio B n\'agissent que lorsque SO2R est activé.',
			'settings.station.midi.sectionKeying' => 'Messages',
			'settings.station.midi.learn' => 'Apprendre',
			'settings.station.midi.learning' => 'Bougez un contrôle…',
			'settings.station.midi.clear' => 'Effacer',
			'settings.station.midi.unmapped' => '—',
			'settings.station.midi.needsButton' => 'Il faut un bouton ou un pad — essayez-en un autre',
			'settings.station.midi.needsEncoder' => 'Il faut un bouton rotatif qui envoie des CC — essayez-en un autre',
			'settings.station.midi.needsFader' => 'Il faut un bouton rotatif ou un curseur — essayez-en un autre',
			'settings.station.midi.coding' => 'Codage',
			'settings.station.midi.codings.relative' => 'Relatif (auto)',
			'settings.station.midi.codings.twos' => 'Relatif (complément à deux)',
			'settings.station.midi.codings.offset64' => 'Relatif (décalage 64)',
			'settings.station.midi.codings.sign' => 'Relatif (bit de signe)',
			'settings.station.midi.codings.absolute' => 'Bouton rotatif absolu',
			'settings.station.midi.step' => 'Pas',
			'settings.station.midi.stepCw' => 'Pas en CW',
			'settings.station.midi.pttHold' => 'Maintien',
			'settings.station.midi.pttToggle' => 'Bascule',
			'settings.station.midi.pttMode' => 'Mode PTT',
			'settings.station.midi.settingsFor' => ({required Object target}) => 'Paramètres : ${target}',
			'settings.station.midi.control.cc' => ({required Object number, required Object channel}) => 'CC ${number} · canal ${channel}',
			'settings.station.midi.control.note' => ({required Object number, required Object channel}) => 'Note ${number} · canal ${channel}',
			'settings.station.midi.control.pb' => ({required Object channel}) => 'Pitch bend · canal ${channel}',
			'settings.station.midi.targets.vfoCoarse' => 'VFO grossier',
			'settings.station.midi.targets.vfoFine' => 'VFO fin',
			'settings.station.midi.targets.ptt' => 'PTT',
			'settings.station.midi.targets.power' => 'Puissance',
			'settings.station.midi.targets.wpm' => 'Vitesse du keyer',
			'settings.station.midi.targets.bandUp' => 'Bande supérieure',
			'settings.station.midi.targets.bandDown' => 'Bande inférieure',
			'settings.station.midi.targets.modeNext' => 'Mode suivant',
			'settings.station.midi.targets.passbandLow' => 'Limite basse de la bande passante',
			'settings.station.midi.targets.passbandHigh' => 'Limite haute de la bande passante',
			'settings.station.midi.targets.afGain' => 'Gain AF',
			'settings.station.midi.targets.rfGain' => 'Gain RF',
			'settings.station.midi.targets.mute' => 'Couper le son',
			'settings.station.midi.targets.message' => ({required Object n}) => 'Message ${n}',
			'settings.station.midi.targets.stop' => 'Arrêter l\'émission',
			'settings.station.midi.ignored.noRadio' => 'aucune radio',
			'settings.station.midi.ignored.so2rOff' => 'SO2R est désactivé',
			'settings.station.midi.ignored.dataMode' => 'pas de réglage de fréquence en mode Numérique',
			'settings.station.midi.ignored.noPtt' => 'cette radio n\'a pas de PTT que l\'application puisse commander',
			'settings.station.midi.ignored.notPhone' => 'le PTT ne passe en émission qu\'en modes Phonie',
			'settings.station.midi.ignored.keyedElsewhere' => 'déjà en émission depuis ailleurs — laissé tel quel',
			'settings.station.midi.ignored.unsupported' => 'la radio ne l\'indique pas',
			'settings.station.midi.ignored.noMovement' => 'aucun mouvement',
			'settings.station.midi.ignored.muteNeedsAf' => 'cette radio coupe le son par son gain AF — bougez d\'abord une fois le contrôle Gain AF',
			'settings.station.keyViaRadio' => ({required Object radio}) => 'Keyer CAT dans ${radio}',
			'settings.station.keyOnDevice' => ({required Object device}) => 'Manipulateur sur ${device}',
			'settings.station.trackStationInfo' => 'Enregistrer les infos de station pour chaque QSO',
			'settings.station.includeStationInfoInAdif' => 'Inclure dans les exports ADIF',
			'settings.station.whatToTrack' => 'Que faut-il enregistrer ?',
			'settings.station.trackFieldRig' => 'Transceiver',
			'settings.station.trackFieldPower' => 'Puissance',
			'settings.station.watts' => 'Watts',
			'settings.station.trackFieldAntenna' => 'Antenne',
			'settings.station.trackFieldKey' => 'Manipulateur CW',
			'settings.station.placeholderConnectDelay' => 'Délai de connexion (ms)',
			'settings.station.placeholderConnectDelayDescription' => 'Durée de l\'établissement simulé de la connexion. Vide ou 0 : connexion instantanée.',
			'settings.station.placeholderDropAfter' => 'Couper après (secondes)',
			'settings.station.placeholderDropAfterDescription' => 'Ferme la connexion toute seule, pour tester la reconnexion. Vide ou 0 : jamais de coupure.',
			'settings.station.placeholderFailConnect' => 'Toujours échouer à la connexion',
			'settings.station.placeholderConnectFailure' => 'Ce matériel a reçu l\'ordre de refuser la connexion',
			'settings.station.placeholderFreq' => 'Fréquence (kHz)',
			'settings.station.placeholderFreqDescription' => 'Fréquence de départ de cette radio. Elle renvoie ensuite la fréquence sur laquelle l\'application la règle.',
			'settings.station.placeholderMode' => 'Mode',
			'settings.station.placeholderModeDescription' => 'Le mode de départ de cette radio, par exemple USB, CW, FT8.',
			'settings.station.placeholderPower' => 'Puissance (watts)',
			'settings.station.placeholderPurpose' => 'Utilisez cette radio pour noter dans le journal quel poste vous utilisez',
			'settings.station.placeholderReplyDelay' => 'Délai de réponse (ms)',
			'settings.station.placeholderReplyDelayDescription' => 'Temps que met cette radio à renvoyer un changement. Vide ou 0 : réponse immédiate.',
			'settings.station.cwKeyerField' => 'Keyer CW par CAT',
			'settings.station.cwKeyerFieldDescription' => 'Indique si cette radio manipule la CW à partir de texte via CAT. Désactivé pour un poste que l\'application ne connaît pas.',
			'settings.station.voiceMemories' => 'Mémoires vocales',
			'settings.station.voiceMemoriesDescription' => 'Nombre de mémoires vocales que la radio lit via CAT. 0 pour aucune.',
			'settings.station.voiceMemoriesInvalid' => 'Un nombre entier, 0 ou plus',
			'settings.station.provides' => 'Fournit',
			'settings.station.providesScope' => 'Scope de bande',
			'settings.station.providesKeyer' => 'Keyer CW',
			'settings.station.providesVoice' => 'Keyer vocal',
			'settings.station.providesSwitch' => 'Commutateur d\'antennes',
			'settings.station.providesRotator' => 'Rotor',
			'settings.station.providesAudioMixer' => 'Mélangeur audio',
			'settings.station.providesSo2rController' => 'Contrôleur SO2R',
			'settings.station.providesAntenna' => 'Antenne',
			'settings.station.providesKey' => 'Manipulateur CW',
			'settings.station.yaesuMeterCapture' => 'Capturer les mesures des indicateurs',
			'settings.station.yaesuBinaryMeterCaptureDescription' => 'Lit l\'indicateur de puissance de sortie et l\'alerte de ROS élevé de la radio pendant l\'émission, et écrit les valeurs brutes dans le journal de débogage. Sert à établir l\'échelle que Yaesu ne publie pas — les valeurs ne sont pas affichées sous forme d\'indicateurs.',
			'settings.station.kenwoodMeterCaptureDescription' => 'Lit le S-mètre de la radio en réception et ses indicateurs de puissance, ROS, COMP et ALC en émission, et écrit les valeurs brutes dans le journal de débogage. Sert à établir les échelles que Kenwood ne publie pas.',
			'settings.station.yaesuMeterCaptureDescription' => 'Lit les indicateurs PO, ROS et ALC de la radio pendant l\'émission, et écrit les valeurs brutes dans le journal de débogage. Sert à établir l\'échelle que Yaesu ne publie pas — les valeurs ne sont pas affichées sous forme d\'indicateurs.',
			'settings.station.telemetryInterval' => 'Intervalle de lecture des indicateurs (ms)',
			'settings.station.telemetryIntervalDescription' => 'Intervalle entre deux lectures des indicateurs de la radio pendant l\'émission. Laissez vide pour la cadence la plus rapide que cette connexion supporte, jusqu\'à 200 ms.',
			'settings.station.telemetryIntervalInvalid' => ({required Object min, required Object max}) => 'Un nombre entier de millisecondes, de ${min} à ${max}',
			'settings.station.pollInterval' => 'Intervalle d\'interrogation au repos (ms)',
			'settings.station.pollIntervalDescription' => ({required Object fallback}) => 'Intervalle auquel demander à la radio sa fréquence et son mode quand aucun des deux ne change. Laissez vide pour ${fallback} ms.',
			'settings.station.pollIntervalInvalid' => ({required Object min, required Object max}) => 'Un nombre entier de millisecondes, de ${min} à ${max}',
			'settings.station.ratedPower' => 'Puissance nominale (W)',
			'settings.station.ratedPowerDescription' => 'Ce que cette radio délivre à pleine excitation. Son logiciel SDR règle la puissance en proportion de cette valeur. Laissez vide pour 100 W.',
			'settings.station.ratedPowerInvalid' => ({required Object max}) => 'Un nombre entier de watts, de 1 à ${max}',
			'settings.station.advancedSettings' => 'Paramètres avancés',
			'settings.station.placeholderSwr' => 'Valeur de ROS',
			'settings.station.placeholderSwrDescription' => 'Ce que cette radio indique sur son ROS-mètre pendant l\'émission. Au-dessus de 1,8, le panneau avertit.',
			'settings.station.placeholderSwrInvalid' => 'Un nombre, 1 ou plus',
			'settings.station.keyerNone' => 'Aucun',
			'settings.station.cwDialect' => 'Dialecte de manipulation CW',
			'settings.station.cwDialectDescription' => 'La forme de la commande KY que cette radio accepte. Aucun signifie pas de manipulation CW via CAT.',
			'settings.station.cwDialectKenwood' => 'Kenwood (KY, complété à 24)',
			'settings.station.cwDialectElecraft' => 'Elecraft (KY texte)',
			'settings.station.voiceDialect' => 'Dialecte du keyer vocal',
			'settings.station.voiceDialectDescription' => 'La façon dont cette radio lit ses mémoires vocales via CAT. Aucun signifie pas de mémoires vocales via CAT. Avec un dialecte et sans nombre, le nombre par défaut du dialecte s\'applique.',
			'settings.station.voiceDialectPb' => 'Kenwood (PB, style TS-590)',
			'settings.station.voiceDialectK4' => 'Elecraft K4 (PB et DA)',
			'settings.station.voiceDialectKx' => 'Elecraft KX2/KX3 (appuis de touches)',
			'settings.station.voiceDialectK3' => 'Elecraft K3/K3S avec KDVR3 (appuis de touches)',
			'settings.station.placeholderDiagnostic' => 'Simulé',
			'settings.station.placeholderWholeNumberInvalid' => 'Doit être un nombre entier, 0 ou plus',
			'settings.station.placeholderFreqInvalid' => 'Doit être une fréquence en kHz, supérieure à zéro',
			'settings.station.placeholderModeInvalid' => 'Doit être un nom de mode, par exemple USB, CW, FT8',
			'settings.station.simulatedSwitchAntennas' => 'Antennes',
			'settings.station.simulatedSwitchRadios' => 'Ports radio',
			'settings.station.simulatedSwitchCountInvalid' => ({required Object min, required Object max}) => 'Un nombre entier, de ${min} à ${max}',
			'settings.station.switchLayout' => 'Disposition',
			'settings.station.switchLayoutDescription' => 'Le côté du commutateur sur lequel vos radios sont branchées.',
			'settings.station.switchLayoutRequired' => 'Choisissez le câblage du commutateur',
			'settings.station.switchCommandRefused' => ({required Object command, required Object code}) => 'Le commutateur a refusé « ${command} » (erreur ${code})',
			'settings.station.switchBusyTransmitting' => 'Ce port est en émission — antenne inchangée',
			'settings.station.switchNoAntenna' => 'Aucune',
			'settings.station.switchLayoutSides' => ({required Object antennas, required Object radios}) => '${antennas} antennes, ${radios} radios',
			'settings.station.switchLayoutSidesOneRadio' => ({required Object antennas}) => '${antennas} antennes, 1 radio',
			'settings.station.switchLayoutSidesOneAntenna' => ({required Object radios}) => '1 antenne, ${radios} radios',
			'settings.station.switchCommonPort' => 'Commun',
			'settings.station.dcnAddress' => 'Adresse de l\'appareil',
			'settings.station.dcnAddressDescription' => 'L\'adresse réglée sur les interrupteurs DIP du module. Un module relais coaxial sort d\'usine réglé sur 2.',
			'settings.station.dcnAddressRequired' => 'Doit être une adresse d\'appareil de 1 à 99',
			'settings.station.switchPortLabel' => ({required Object port}) => 'Port ${port}',
			'settings.station.switchPortAutoHint' => 'suit les données de bande',
			'settings.station.switchPortTransmittingHint' => 'en émission — changement impossible pour l\'instant',
			'settings.station.switchCurrentStateHeader' => 'État actuel',
			'settings.station.switchCurrentStateDescription' => 'L\'antenne sur laquelle se trouve chaque port radio en ce moment. Les changements prennent effet immédiatement.',
			'settings.station.switchWiringHeader' => 'Câblage',
			'settings.station.switchWiringDescription' => 'Nommez chaque port d\'antenne comme vous l\'appelez, et choisissez laquelle de vos antennes y est branchée.',
			'settings.station.switchPortNamePlaceholder' => 'Le nom que vous lui donnez',
			'settings.station.switchPortAntenna' => 'Antenne',
			'settings.station.switchPortInhibitedHint' => 'émission inhibée',
			'settings.station.rotatorAxes' => 'Axes',
			'settings.station.rotatorAxesDescription' => 'Indique si le rotor tourne en azimut seulement, ou aussi en élévation (un G-5500 ou similaire).',
			'settings.station.rotatorAxesAzimuth' => 'Azimut seulement',
			'settings.station.rotatorAxesAzimuthElevation' => 'Azimut et élévation',
			'settings.station.rotatorAzimuthOffset' => 'Décalage d\'azimut',
			'settings.station.rotatorAzimuthOffsetDescription' => 'Degrés à ajouter à ce que lit le contrôleur, quand son zéro n\'est pas le nord géographique. Les rotations sont corrigées en conséquence.',
			'settings.station.rotatorElevationOffset' => 'Décalage d\'élévation',
			'settings.station.rotatorAzimuthMin' => 'Azimut minimal',
			'settings.station.rotatorAzimuthMax' => 'Azimut maximal',
			'settings.station.rotatorAzimuthMaxDescription' => 'En degrés propres au contrôleur. Au-delà de 360 pour un rotor avec recouvrement, qui prend alors la rotation la plus courte.',
			'settings.station.rotatorElevationMin' => 'Élévation minimale',
			'settings.station.rotatorElevationMax' => 'Élévation maximale',
			'settings.station.rotatorElevationMaxDescription' => 'En degrés propres au contrôleur. Au-delà de 90 pour un rotor qui bascule.',
			'settings.station.rotatorDegreesInvalid' => ({required Object min, required Object max}) => 'Degrés entiers, de ${min} à ${max}',
			'settings.station.rotatorLimitsInvalid' => 'La limite basse doit être inférieure à la limite haute',
			'settings.station.rotatorPollInterval' => 'Intervalle d\'interrogation (ms)',
			'settings.station.rotatorPollIntervalDescription' => ({required Object fallback}) => 'Intervalle auquel demander au rotor où il pointe. Laissez vide pour ${fallback} ms.',
			'settings.station.rotatorAxesRequired' => 'Choisissez les axes sur lesquels le rotor tourne',
			'settings.station.rotatorRefused' => 'Le contrôleur a refusé une commande. Vérifiez qu\'il est réglé en mode GS-232.',
			'settings.station.buddihexStuck' => 'Le mât s\'est arrêté avant d\'atteindre la dernière position demandée. Vérifiez que rien ne le gêne, puis tournez-le de plus de 5° par rapport à sa position actuelle pour effacer cette alerte.',
			'settings.station.buddihexCompassMissing' => 'Le contrôleur du rotor ne trouve pas sa boussole. Vérifiez le câblage de la boussole vers la carte du contrôleur.',
			'settings.station.buddihexCompassNotReady' => 'La boussole du rotor n\'est pas encore prête. Éteignez puis rallumez le contrôleur si cela persiste.',
			'settings.station.buddihexCompassCalibration' => 'La boussole du rotor a échoué à sa vérification d\'étalonnage au démarrage du contrôleur. Éteignez puis rallumez le contrôleur pour la vérifier à nouveau.',
			'settings.station.buddihexFault' => 'Le contrôleur du rotor signale un défaut de sa boussole.',
			'settings.station.buddihexTroubleshooting' => 'Le contrôleur du rotor BuddiHex répond en Wi-Fi, sur le port UDP 4210 :\n\n- **Sur son propre réseau Wi-Fi**, celui qu\'il crée tant qu\'il n\'est pas configuré (nommé ESP- suivi de six lettres et chiffres), son adresse est 192.168.4.1. Rejoignez d\'abord ce réseau sur cet appareil.\n- **Sur votre Wi-Fi**, une fois que vous l\'avez saisi sur la page web du contrôleur, utilisez l\'adresse que votre routeur lui a attribuée : sa liste d\'appareils désigne le contrôleur par ESP- et les mêmes six lettres et chiffres.\n- **Étalonnez son azimut après chaque mise sous tension** : pointez l\'antenne vers le nord géographique, puis appuyez sur Calibrate North sur la page web du contrôleur. Il oublie l\'étalonnage quand il est éteint, et indique jusque-là l\'azimut magnétique de la boussole.\n- **Sur un Mac, un iPhone ou un iPad**, Ham2K Power Logger a besoin de l\'accès au réseau local (Réglages → Confidentialité et sécurité → Réseau local).',
			'settings.station.rotctldRefused' => ({required Object code}) => 'rotctld a refusé la commande (erreur Hamlib ${code}).',
			'settings.station.rotctldReadFailed' => ({required Object code}) => 'rotctld n\'a pas pu lire où pointe le rotor (erreur Hamlib ${code}).',
			'settings.station.rotctldPastLimits' => ({required Object code}) => 'rotctld a refusé cet azimut, car il dépasse les limites du rotor (erreur Hamlib ${code}). Vérifiez les limites avec lesquelles rotctld a été lancé.',
			'settings.station.rotctldTimedOut' => ({required Object code}) => 'rotctld n\'a reçu aucune réponse du rotor (erreur Hamlib ${code}). Vérifiez la connexion du rotor à l\'ordinateur qui exécute rotctld.',
			'settings.station.rotctldUnreadable' => 'Quelque chose répond sur ce port, mais pas comme le fait rotctld. Vérifiez l\'hôte et le port.',
			'settings.station.rotctldTroubleshooting' => 'La connexion se fait avec un **démon rotctld que vous exécutez vous-même**, et non directement avec le rotor — le backend de Hamlib communique avec le contrôleur et prend en charge la plupart d\'entre eux.\n\n- **Le démon doit déjà être en cours d\'exécution**, par exemple `rotctld -m 601 -r /dev/ttyUSB0` pour un GS-232A. Trouvez le numéro de modèle de votre contrôleur avec `rotctl -l`.\n- **Depuis une autre machine**, autorisez le port 4533 dans le pare-feu de cette machine. rotctld écoute sur toutes les adresses, sauf s\'il est lancé avec `-T`.\n- **Le port** est 4533, sauf si vous avez lancé le démon avec `-t`.\n- **PstRotator** répond aussi, avec **Gpredict** sélectionné comme tracker et Tracking activé.\n- Les rotations ne vont pas au-delà des limites imposées par rotctld, qu\'il indique lui-même — définissez-les avec `-C min_az=…,max_az=…` au démarrage. Les décalages réglés ici servent pour un contrôleur dont le zéro n\'est pas le nord géographique.',
			'settings.station.connectionRouted' => ({required Object port, required Object antenna}) => '${port} : ${antenna}',
			'settings.station.connectionDevices' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} appareil', other: '${count} appareils', ), 
			'settings.station.gpsFix' => ({required Object grid, required Object satellites}) => '${grid} · ${satellites}',
			'settings.station.gpsSearching' => 'Recherche de satellites',
			'settings.station.gpsSearchingWith' => ({required Object satellites}) => 'Recherche · ${satellites}',
			'settings.station.gpsSatellites' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} satellite', other: '${count} satellites', ), 
			'settings.station.everywareUser' => 'Utilisateur',
			'settings.station.everywareUserDescription' => 'Seulement si le serveur demande des identifiants. Sinon, laissez ce champ vide.',
			'settings.station.everywarePassword' => 'Mot de passe',
			'settings.station.everywareNeedsLogin' => 'Ce serveur demande un utilisateur et un mot de passe.',
			'settings.station.everywareLoginRefused' => 'Le serveur a refusé cet utilisateur et ce mot de passe.',
			'settings.station.everywareServerOffline' => 'Connectez d\'abord son serveur Everyware.',
			'settings.station.everywareRotorUnreachable' => 'Le serveur n\'arrive pas à joindre le contrôleur de ce rotor.',
			'settings.station.everywareDeviceGone' => 'Le serveur n\'a plus cet appareil.',
			'settings.station.everywareNoDirectionOpen' => 'Toutes les directions sont verrouillées par un autre commutateur.',
			'settings.station.everywarePositionLocked' => ({required Object position}) => 'La position ${position} est verrouillée par un autre commutateur.',
			'settings.station.everywareDevicesHeader' => 'Appareils',
			'settings.station.everywareDevicesDescription' => 'Chaque appareil activé devient un matériel à part entière, dans cette liste et dans tous les panneaux. Le désactiver le retire.',
			'settings.station.everywareDevicesDisconnected' => 'Connectez-vous pour voir les rotors et les commutateurs de ce serveur.',
			'settings.station.everywareDevicesLastSeen' => 'Non connecté : voici ce que le serveur avait lors de la dernière connexion.',
			'settings.station.everywareKindRotor' => 'Rotor',
			'settings.station.everywareKindSwitch' => 'Commutateur',
			'settings.station.everywareKindMap' => 'Commutateur directionnel',
			'settings.station.everywareKindBand' => 'Commutateur de bandes',
			'settings.station.everywareKindBank' => 'Banc de commutateurs marche/arrêt, pas encore pris en charge',
			'settings.station.everywareKindStack' => 'Stack, pas encore pris en charge',
			'settings.station.everywareFollowHeader' => 'Commutation automatique',
			'settings.station.everywareFollowRadio' => 'Radio suivie',
			'settings.station.everywareFollowRadioA' => 'Radio A',
			'settings.station.everywareFollowRadioB' => 'Radio B (SO2R)',
			'settings.station.everywareFollowBand' => 'Suivre la bande de la radio',
			'settings.station.everywareFollowBandDescription' => 'Choisit la position couvrant la fréquence de la radio principale chaque fois qu\'elle change. Les autres personnes qui partagent la station voient aussi la commutation.',
			'settings.station.everywareFollowBearing' => 'Pointer vers la station en cours de contact',
			'settings.station.everywareFollowBearingDescription' => 'Choisit la direction la plus proche de la station du champ indicatif chaque fois qu\'elle change. Les autres personnes qui partagent la station voient aussi la commutation.',
			'settings.station.everywareTroubleshooting' => 'Ceci se connecte à un **serveur GH Everyware**, le programme qui partage sur le réseau les rotors et commutateurs Green Heron d\'une station.\n\n- **Le port** est 17220, sauf si le serveur a été configuré sur un autre. Depuis l\'extérieur du réseau de la station, le routeur doit rediriger ce port vers l\'ordinateur du serveur.\n- **Utilisateur et mot de passe** uniquement lorsque l\'authentification des utilisateurs est activée sur le serveur. Sinon, laissez les deux vides.\n- **Le serveur accepte un nombre limité de clients**, quatre sauf réglage contraire. Lorsqu\'il est plein, fermez un autre client et reconnectez-vous.\n- Une fois connecté, cochez les rotors et commutateurs voulus sous **Appareils**. Chacun devient un matériel à part entière, dans cette liste et dans chaque panneau.\n- **D\'autres opérateurs peuvent partager la station.** Tourner un rotor ou commuter une antenne ici le fait pour tout le monde.',
			'settings.station.pstRotatorTroubleshooting' => 'PstRotator ne répond qu\'une fois configuré pour cela, et reste totalement muet sinon :\n\n- **Activez UDP Control** dans le menu Setup de PstRotator.\n- **Faites correspondre le port** : Communication → UDP Control Port, 12000 sauf modification. PstRotator répond sur le port suivant (12001), qui doit être libre sur cet appareil.\n- **Connectez PstRotator à son contrôleur.** Tant que ce n\'est pas fait, il ne répond rien en UDP.\n- **Autorisez-le dans le pare-feu** du PC qui exécute PstRotator, et sur cet appareil, qui écoute les réponses.\n- **Sur un Mac, un iPhone ou un iPad**, Ham2K Power Logger a besoin de l\'accès au réseau local (Réglages → Confidentialité et sécurité → Réseau local).',
			'settings.station.rotatorCurrentStateHeader' => ({required Object position}) => 'État actuel : ${position}',
			'settings.station.rotatorDisconnected' => 'déconnecté',
			'settings.station.rotatorAzimuthReading' => ({required Object degrees}) => '${degrees}° d\'azimut',
			'settings.station.rotatorAzimuthReadingShort' => ({required Object degrees}) => '${degrees}° az',
			'settings.station.rotatorElevationReading' => ({required Object degrees}) => '${degrees}° d\'élévation',
			'settings.station.rotatorElevationReadingShort' => ({required Object degrees}) => '${degrees}° él',
			'settings.station.rotatorNoReading' => 'En attente de la position transmise par le contrôleur…',
			'settings.station.rotatorNotResponding' => 'ne répond pas',
			'settings.station.rotatorHeldAtLimit' => ({required Object heading}) => 'Rotation vers ${heading}, aussi loin que le permettent les limites de ce rotor',
			'settings.station.rotatorTargetAzimuth' => 'Tourner vers l\'azimut',
			'settings.station.rotatorTargetAzimuthShort' => 'Tourner vers az',
			'settings.station.rotatorTargetElevation' => 'Tourner vers l\'élévation',
			'settings.station.rotatorTargetElevationShort' => 'Tourner vers él',
			'settings.station.rotatorAzimuthInvalid' => 'Doit être entre 0 et 360',
			'settings.station.rotatorElevationInvalid' => 'Doit être entre 0 et 180',
			'settings.station.rotatorTurn' => 'Tourner',
			'settings.station.rotatorStop' => 'Arrêter',
			'settings.station.amplifierDisconnected' => 'Déconnecté',
			'settings.station.amplifierOperate' => 'En service',
			'settings.station.amplifierStandby' => 'En veille',
			'settings.station.amplifierAntenna' => ({required Object port}) => 'Ant ${port}',
			'settings.station.amplifierLevelLow' => 'Bas',
			'settings.station.amplifierLevelMid' => 'Moyen',
			'settings.station.amplifierLevelHigh' => 'Haut',
			'settings.station.amplifierOnAir' => ({required Object watts, required Object swr}) => '${watts} W, ROS ${swr}',
			'settings.station.amplifierTemperature' => ({required Object degrees}) => '${degrees}°',
			'settings.station.amplifierNoBand' => 'aucune bande',
			'settings.station.amplifierAlarmLine' => ({required Object alarm}) => 'Alarme : ${alarm}',
			'settings.station.amplifierModelLine' => ({required Object model, required Object reading}) => '${model} : ${reading}',
			'settings.station.amplifierOff' => 'Éteint, ou ne répond pas',
			'settings.station.amplifierWaiting' => 'En attente des données de l\'amplificateur…',
			'settings.station.amplifierHeldOn' => 'Maintenu allumé par cet ordinateur. Son propre interrupteur ne peut pas l\'éteindre tant que cela dure : utilisez Éteindre.',
			'settings.station.amplifierKeyOperate' => 'En service',
			'settings.station.amplifierKeyStandby' => 'En veille',
			'settings.station.amplifierKeyTune' => 'Accorder',
			'settings.station.amplifierKeyAntenna' => 'Antenne',
			'settings.station.amplifierKeyInput' => 'Entrée',
			'settings.station.amplifierKeyLevel' => 'Niveau de puissance',
			'settings.station.amplifierKeyBandDown' => 'Bande inférieure',
			'settings.station.amplifierKeyBandUp' => 'Bande supérieure',
			'settings.station.amplifierPowerOn' => 'Allumer',
			'settings.station.amplifierPowerOff' => 'Éteindre',
			'settings.station.amplifierPowerUnsupported' => 'Cette connexion ne peut pas allumer l\'amplificateur. Il faut pour cela la ligne DTR du port propre à l\'amplificateur, sur un ordinateur.',
			'settings.station.amplifierPowerFailed' => 'Le port a refusé de changer sa ligne DTR.',
			'settings.station.amplifierPowerDisconnected' => 'Non connecté, donc rien n\'a été envoyé à l\'amplificateur.',
			'settings.station.amplifierWarnings.amplifierAlarm' => 'Alarme de l\'amplificateur',
			'settings.station.amplifierWarnings.noAntenna' => 'Aucune antenne sélectionnée',
			'settings.station.amplifierWarnings.antennaSwr' => 'ROS d\'antenne élevé',
			'settings.station.amplifierWarnings.noBand' => 'Aucune bande valide',
			'settings.station.amplifierWarnings.powerLimit' => 'Limite de puissance dépassée',
			'settings.station.amplifierWarnings.overheating' => 'Surchauffe',
			'settings.station.amplifierWarnings.tunerUnavailable' => 'Boîte d\'accord indisponible',
			'settings.station.amplifierWarnings.tuningWithoutPower' => 'Accord sans puissance',
			'settings.station.amplifierWarnings.tunerBypassed' => 'Boîte d\'accord en bypass',
			'settings.station.amplifierWarnings.heldByRemote' => 'Maintenu allumé à distance',
			'settings.station.amplifierWarnings.combinerOverheating' => 'Surchauffe du combineur',
			'settings.station.amplifierWarnings.combinerFault' => 'Défaut du combineur',
			'settings.station.amplifierWarnings.generic' => 'Attention',
			'settings.station.amplifierAlarms.swr' => 'ROS au-delà de la limite',
			'settings.station.amplifierAlarms.protection' => 'Protection déclenchée',
			'settings.station.amplifierAlarms.overdrive' => 'Surexcitation en entrée',
			'settings.station.amplifierAlarms.overheating' => 'Surchauffe',
			'settings.station.amplifierAlarms.combinerFault' => 'Défaut du combineur',
			'settings.station.amplifierAlarms.generic' => 'Déclenchée',
			'settings.station.configUnreadable' => 'Les paramètres enregistrés de cette radio n\'ont pas pu être lus. Ouvrez ses paramètres et entrez-les à nouveau, ou supprimez-la puis ajoutez-la de nouveau.',
			'settings.station.serialUnavailableHere' => 'Les ports série ne sont pas disponibles sur iPhone ou iPad. Connectez cette radio en Bluetooth ou par le réseau.',
			'settings.station.transportUnavailableHere' => 'La connexion de cette radio n\'est pas disponible sur cet appareil.',
			'settings.station.autoConnectHeld' => 'Cette application a cessé de répondre la dernière fois qu\'elle s\'est connectée à cette radio ; elle ne s\'est donc pas connectée d\'elle-même cette fois. Appuyez sur Connecter pour réessayer.',
			'settings.offlineData.title' => 'Données hors ligne',
			'settings.offlineData.noFiles' => 'Aucun fichier de données',
			'settings.offlineData.noFilesDescription' => 'Activez des extensions d\'activité ou de recherche pour télécharger ici leurs données hors ligne.',
			'settings.offlineData.refresh' => 'Rafraîchir',
			'settings.offlineData.refreshing' => 'Rafraîchissement…',
			'settings.offlineData.updateAll' => 'Tout mettre à jour',
			'settings.offlineData.updatingAll' => 'Mise à jour de tous les fichiers de données…',
			'settings.offlineData.neverDownloaded' => 'Jamais téléchargé',
			'settings.offlineData.updatedJustNow' => 'Mis à jour à l\'instant',
			'settings.offlineData.updatedDaysAgo' => ({required Object days}) => 'Mis à jour il y a ${days}j',
			'settings.offlineData.updatedDaysHoursAgo' => ({required Object days, required Object hours}) => 'Mis à jour il y a ${days}j ${hours}h',
			'settings.offlineData.updatedHoursAgo' => ({required Object hours}) => 'Mis à jour il y a ${hours}h',
			'settings.offlineData.updatedHoursMinutesAgo' => ({required Object hours, required Object minutes}) => 'Mis à jour il y a ${hours}h ${minutes}min',
			'settings.offlineData.updatedMinutesAgo' => ({required Object minutes}) => 'Mis à jour il y a ${minutes} min',
			'settings.offlineData.lastDownloadRefused' => ({required Object imported, required Object existing}) => 'Le dernier téléchargement ne contenait que ${imported} enregistrements sur ${existing} et n\'a pas été utilisé. Rafraîchissez pour l\'accepter.',
			'settings.offlineData.extensionsSection' => 'Extensions',
			'settings.profiles.notSet' => 'Non défini',
			'settings.profiles.personalInfo' => 'Infos personnelles',
			'settings.profiles.personalInfoNote' => 'Ces infos peuvent être incluses dans les journaux générés lorsque c\'est utile pour les soumissions',
			'settings.profiles.name' => 'Nom',
			'settings.profiles.email' => 'E-mail',
			'settings.profiles.club' => 'Club',
			'settings.profiles.arrlSection' => 'Section ARRL',
			'settings.profiles.racSection' => 'Section RAC',
			'settings.profiles.section' => 'Section',
			'settings.search.clear' => 'Effacer',
			'settings.search.hint' => 'Rechercher dans les préférences',
			'settings.developer.developerModeDescription' => 'Activer les avertissements développeur, les journaux de débogage et les outils.',
			'settings.developer.experiments' => 'Expériences',
			'settings.developer.showIdleMetrics' => 'Afficher les mesures d\'inactivité',
			'settings.developer.showIdleMetricsDescription' => 'Afficher dans la barre d\'état le taux d\'inactivité du moteur d\'extensions sur la dernière seconde. Appuyez dessus pour les moyennes sur 10 et 60 secondes.',
			'settings.developer.idleMetricsReadout' => ({required Object percent}) => '${percent}% inactif',
			'settings.developer.idleMetricsAverages' => 'Moy. inactivité :',
			'settings.developer.idleMetricsWindow' => ({required Object seconds, required Object percent}) => '${seconds}s ${percent}%',
			'settings.developer.experimentsEnabled' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} activée', other: '${count} activées', ), 
			'settings.developer.patchTrack' => 'Piste des correctifs',
			'settings.developer.patchTrackDescription' => 'L\'anneau de correctifs à distance que suit cet appareil. Les anneaux plus aventureux reçoivent les corrections plus tôt, mais moins testées. Les correctifs s\'appliquent au prochain redémarrage.',
			'settings.developer.trackStable' => 'Stable',
			'settings.developer.trackUnstable' => 'Instable',
			'settings.developer.trackBleeding' => 'À la pointe',
			'settings.developer.checkingTrack' => ({required Object track}) => 'Recherche d\'un correctif sur « ${track} »…',
			'settings.developer.patchDownloaded' => 'Correctif téléchargé — redémarrez l\'application pour l\'appliquer.',
			'settings.developer.noNewPatch' => ({required Object track}) => 'Aucun nouveau correctif sur « ${track} ».',
			'settings.developer.noPatchInstalled' => 'Aucun correctif installé — exécution du binaire de la version publiée.',
			'settings.developer.runningPatch' => ({required Object patch}) => 'Correctif n°${patch} en cours d\'exécution.',
			'settings.developer.deepLinks' => 'Liens profonds',
			'settings.developer.registerUrlSchemes' => 'Enregistrer les schémas d\'URL',
			'settings.developer.registerUrlSchemesDescription' => 'Permettre aux liens com.ham2k:// d\'ouvrir cette copie de l\'application',
			'settings.developer.registerUrlSchemesDone' => 'Cette copie ouvre maintenant les liens com.ham2k://',
			'settings.developer.registerUrlSchemesFailed' => ({required Object error}) => 'Impossible d\'enregistrer : ${error}',
			'settings.developer.diagnostics' => 'Diagnostics',
			'settings.developer.importExport' => 'Import / Export',
			'settings.developer.systemInformation' => 'Informations sur le système',
			'settings.developer.appVersion' => 'Version de l\'application',
			'settings.developer.dataFolder' => 'Dossier de données',
			'settings.developer.worktree' => 'Worktree',
			'settings.developer.launchedAt' => 'Démarrage',
			'settings.developer.loading' => '(chargement…)',
			'settings.developer.panelLoadFailed' => 'Impossible de charger ce panneau de paramètres.',
			'settings.developer.extDevServer' => 'Serveur de développement d\'extensions',
			'settings.developer.extensionSettings' => 'Paramètres des extensions',
			'settings.developer.extDevServerDescription' => 'Charger les extensions depuis un serveur de développement sur votre réseau, et les recharger à chaque enregistrement.',
			'settings.developer.extDevServerAddress' => 'Adresse du serveur',
			'settings.developer.extDevServerHint' => '192.168.1.20:8787',
			'settings.developer.extDevServerConnect' => 'Connecter',
			'settings.developer.extDevServerDisconnect' => 'Déconnecter',
			'settings.developer.extDevServerConnecting' => 'Connexion…',
			'settings.developer.extDevServerConnected' => ({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} extension servie : ${keys}', other: '${count} extensions servies : ${keys}', ), 
			'settings.developer.extDevServerDisconnected' => 'Non connecté',
			'settings.developer.extDevServerLastReload' => ({required Object key, required Object time}) => 'Dernier rechargement : ${key} à ${time}',
			'settings.developer.extDevServerBuildErrors' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} extension ne compile pas', other: '${count} extensions ne compilent pas', ), 
			'settings.developer.extDevServerRefused' => ({required Object reasons}) => 'Non chargé depuis le serveur : ${reasons}',
			'settings.developer.extDevLink' => 'Outils de développement sur cet ordinateur',
			'settings.developer.extDevLinkListening' => ({required Object port}) => 'h2kext-dev, exécuté dans le dossier d\'une extension, demande ici à la charger (port ${port}).',
			'settings.developer.extDevLinkStarting' => 'Préparation de l\'écoute des outils de développement…',
			'settings.developer.extDevLinkUnavailable' => ({required Object ports}) => 'Les outils de développement ne peuvent pas joindre cette application : les ports ${ports} sont tous occupés.',
			'settings.developer.extDevLinkPortTaken' => ({required Object port}) => 'Les outils de développement ne peuvent pas joindre cette application : le port ${port} est occupé.',
			'settings.developer.extDevLinkFailed' => ({required Object error}) => 'Les outils de développement ne peuvent pas joindre cette application : ${error}',
			'settings.developer.extDevLinkConnection' => ({required Object tool, required Object keys}) => '${tool} : ${keys}',
			'settings.developer.extDevLinkTitle' => ({required Object tool}) => 'Exécuter une extension depuis ${tool} ?',
			'settings.developer.extDevLinkBody' => ({required Object tool, required Object keys, required Object dir}) => '${tool} demande à charger ${keys} depuis ${dir}, avec rechargement à chaque enregistrement.',
			'settings.developer.extDevLinkWarning' => 'L\'extension s\'exécute jusqu\'à la fermeture de l\'application, avec tout ce qu\'une extension installée peut faire. Ne l\'autorisez que si vous l\'avez lancé vous-même.',
			'settings.developer.extDevLinkAllow' => 'Autoriser',
			'settings.developer.extDevLinkDeny' => 'Ne pas autoriser',
			'settings.developer.catalog' => 'Catalogue d\'extensions',
			'settings.developer.catalogSearchTracks' => 'Pistes de recherche du catalogue',
			'settings.developer.catalogSearchStable' => 'Stable uniquement',
			'settings.developer.catalogSearchUnstable' => 'Instable ou mieux',
			'settings.developer.catalogSearchBleeding' => 'À la pointe ou mieux',
			'settings.about.notices' => 'Notifications et messages',
			'settings.about.noticesDescription' => 'Annonces et messages d\'état',
			'settings.about.releaseNotes' => 'Notes de version',
			'settings.about.copiedVersion' => 'Détails de la version copiés dans le presse-papiers',
			'settings.about.credits' => 'Crédits',
			'settings.about.creditsDescription' => 'Les personnes qui font cette application',
			'settings.credits.title' => 'Crédits',
			'settings.credits.createdBy' => ({required Object callsign}) => 'Créé par ${callsign}',
			'settings.credits.openSource' => ({required Object app}) => '${app} est Open Source',
			'settings.credits.checkOutCode' => 'Consultez le code et contribuez sur GitHub !',
			'settings.credits.teamPoLo' => 'Équipe PoLo',
			'settings.credits.creator' => 'Créateur & Développeur Principal',
			'settings.credits.developer' => 'Développeur',
			'settings.credits.leadSupport' => 'Support principal et documentation',
			'settings.credits.moreContributors' => 'Plus de contributeurs',
			'settings.credits.codeContributor' => ({required Object contributions}) => 'Contributeur de code : ${contributions}',
			'settings.credits.documentation' => 'Documentation',
			'settings.panels.settings' => 'Préférences de l\'application',
			'settings.panels.settingsDescription' => 'Faites fonctionner l\'application comme vous le souhaitez',
			'settings.panels.commonSettings' => 'Préférences courantes',
			'settings.panels.syncDescription' => 'Sauvegardez et synchronisez vos journaux entre vos appareils',
			'settings.panels.accountsDescription' => 'Identifiants de services, données hors ligne, et plus encore',
			'settings.panels.extensions' => 'Extensions et fonctionnalités',
			'settings.panels.extensionsDescription' => 'Activités, concours, panneaux du tableau de bord et autres fonctionnalités',
			'settings.panels.profilesDescription' => 'Indicatif de l\'opérateur et profil de la station',
			'settings.panels.stationProfiles' => 'Profils de station',
			'settings.panels.developerSettings' => 'Paramètres développeur',
			'settings.panels.developerSettingsDescription' => 'Outils de débogage et de développement',
			'settings.panels.about' => 'À propos',
			'settings.panels.aboutDescription' => 'Version, crédits et informations légales',
			'settings.panels.unavailableTitle' => 'Certains paramètres sont indisponibles',
			'settings.panels.unavailableText' => 'Le moteur d\'extensions n\'a pas pu démarrer : les paramètres fournis par les extensions sont donc absents.',
			'settings.panels.station' => 'Configuration de la station',
			'settings.panels.stationDescription' => 'Pilotage CAT et autres options',
			'settings.panels.peers' => 'Autres appareils',
			'settings.panels.peersDescription' => 'Se connecter à d\'autres appareils à proximité',
			'settings.showMoreSettings' => 'Afficher plus de paramètres',
			'settings.gridPrecision' => 'Précision de la grille',
			'settings.gridPrecisionOpts.six' => '6 chiffres (FN31pr)',
			'settings.gridPrecisionOpts.eight' => '8 chiffres (FN31pr55)',
			'settings.gridPrecisionDescription.six' => '6 chiffres',
			'settings.gridPrecisionDescription.eight' => '8 chiffres',
			'settings.systemLists.currentRadio' => 'Radio actuelle',
			'settings.systemLists.radioForPosition' => ({required Object position}) => 'Radio de la position ${position}',
			'settings.systemLists.currentRadioPhrase' => 'la radio principale configurée',
			'settings.systemLists.radioForPositionPhrase' => ({required Object position}) => 'la radio sélectionnée pour la position ${position}',
			'commands.enableSyncFirst' => 'Activez d\'abord la synchronisation dans les Paramètres.',
			'commands.fullResyncStarted' => 'Resynchronisation complète commencée — les données locales ont d\'abord été sauvegardées.',
			'commands.noDataFilesMatched' => ({required Object target}) => 'Aucun fichier de données ne correspond à « ${target} ».',
			'commands.reloadFailed' => ({required Object error}) => 'Échec du rechargement : ${error}',
			'commands.reloadingAll' => 'Rechargement de tous les fichiers de données…',
			'commands.reloadingTarget' => ({required Object target}) => 'Rechargement des fichiers de données ${target}…',
			'commands.updatingAllDataFiles' => 'Recherche de mises à jour pour tous les fichiers de données…',
			'commands.updatingDataFiles' => ({required Object names}) => 'Recherche de mises à jour pour ${names}…',
			'commands.updateDataFilesFailed' => ({required Object error}) => 'Échec de la mise à jour : ${error}',
			'commands.appUpdatesNotChecked' => 'Ce build ne recherche pas les mises à jour',
			'commands.appUpToDate' => 'L\'application est à jour',
			'commands.appUpdateCheckFailed' => 'Impossible de rechercher les mises à jour de l\'application',
			'commands.appUpdateNotOpened' => 'Une mise à jour est disponible, mais sa page dans la boutique ne s\'est pas ouverte',
			'commands.noCatalogExtensions' => 'Aucune extension installée depuis le catalogue',
			'commands.extensionCheckFailed' => 'Impossible de joindre le catalogue d\'extensions',
			'commands.extensionCheckUnderWay' => 'Vérification du catalogue d\'extensions déjà en cours — réessayez dans un instant',
			'commands.extensionsUpToDate' => 'Les extensions sont à jour',
			'commands.extensionsReplaced' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Une extension installée a été remplacée — voir sa notification', other: '${count} extensions installées ont été remplacées — voir leurs notifications', ), 
			'commands.extensionUpdatesFound' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} mise à jour d\'extension trouvée', other: '${count} mises à jour d\'extensions trouvées', ), 
			'commands.unknownExperiment' => ({required Object token}) => 'Expérience inconnue « ${token} »',
			'commands.experimentEnabled' => ({required Object name}) => '${name} activée',
			'commands.experimentDisabled' => ({required Object name}) => '${name} désactivée',
			'commands.sentryTestSent' => 'Signalement d\'erreur de test envoyé à Sentry',
			'commands.idleMetricsEnabled' => 'Mesures d\'inactivité activées dans la barre d\'état',
			'commands.idleMetricsDisabled' => 'Mesures d\'inactivité désactivées',
			'commands.sentryTestLocalOnly' => 'Sentry est désactivé dans ce build — erreur de test consignée localement uniquement',
			'commands.noOperationOpen' => 'Cette commande nécessite une opération ouverte',
			'commands.notInChasing' => 'Chasse enregistre hors de toute opération, cette commande n\'a donc rien à modifier',
			'commands.operatorNotInChasing' => 'Chasse enregistre hors de toute opération : définissez son opérateur dans Station de chasse',
			'commands.unknownSegmentKind' => ({required Object kind}) => 'Impossible de marquer un « ${kind} »',
			'commands.goUnavailable' => ({required Object place}) => '${place} n\'est pas activé dans cette application',
			'commands.goUnknown' => ({required Object to}) => 'Impossible d\'aller à « ${to} »',
			'commands.goBlocked' => 'Fermez d\'abord la boîte de dialogue ouverte',
			'commands.operationAlreadyStarted' => 'Cette opération a déjà un marqueur de début',
			'commands.couldNotOpenLocation' => 'Pause ajoutée, mais impossible d\'ouvrir l\'écran d\'emplacement',
			'commands.noTestOperations' => 'Aucune opération de test à purger',
			'commands.purgeTestsUnavailable' => 'PURGETESTS doit afficher une boîte de dialogue de confirmation, qui n\'est pas disponible ici',
			'commands.syncAllUnavailable' => 'SYNCALL doit afficher une boîte de dialogue de confirmation, qui n\'est pas disponible ici',
			'commands.testOperationsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} opération de test purgée', other: '${count} opérations de test purgées', ), 
			'commands.purgeTestsSomeFailed' => ({required Object purged, required Object total}) => '${purged} opérations de test purgées sur ${total} — les autres ont échoué ; réessayez PURGETESTS',
			'commands.testContactsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} contact de test sans opération purgé', other: '${count} contacts de test sans opération purgés', ), 
			'commands.purgeTestsContactsFailed' => 'Opérations de test purgées, mais la purge des contacts de test sans opération a échoué ; réessayez PURGETESTS',
			'commands.purgeTestsNothingToDo' => 'Rien n\'a été purgé',
			'commands.receivedPurgesSomeFailed' => ({required Object removed, required Object total}) => '${removed} opérations de test supprimées sur ${total} — les autres ont échoué ; réessayez Examiner',
			'commands.receivedPurgesFailed' => 'Impossible de supprimer ces opérations de test — réessayez Examiner',
			'commands.receivedPurgesPending' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} opération de test a été supprimée sur un autre appareil', other: '${count} opérations de test ont été supprimées sur un autre appareil', ), 
			'commands.receivedPurgesReview' => 'Examiner',
			'commands.settingOn' => 'Activé',
			_ => null,
		} ?? switch (path) {
			'commands.settingOff' => 'Désactivé',
			'commands.settingEmpty' => '(vide)',
			'commands.settingSecretSet' => '(défini)',
			'commands.settingSecretUnset' => '(non défini)',
			'commands.settingSelectedCount' => ({required Object count}) => '${count} sélectionné(s)',
			'commands.settingExpectsOnOff' => 'on ou off',
			'commands.settingExpectsOneOf' => ({required Object choices}) => 'une valeur parmi : ${choices}',
			'commands.settingExpectsNumber' => 'un nombre',
			'commands.settingVanished' => ({required Object label}) => '« ${label} » n\'est plus disponible',
			'commands.noCwKeyer' => 'Aucune radio connectée ne peut manipuler en CW',
			'commands.noKeyer' => 'Aucune radio connectée ne peut manipuler en CW ni lire des mémoires vocales',
			'commands.keyerNeedsOperation' => 'Ouvrez une opération pour utiliser le keyer CW',
			'commands.esmExperimentOff' => 'Entrée envoie les messages est désactivé — activez-le avec EXP ESM',
			'commands.cwSending' => ({required Object text}) => 'Envoi CW : ${text}',
			'commands.cwMessageError' => ({required Object n, required Object error}) => 'Message CW F${n} : ${error}',
			'commands.cwMessageNotRendered' => ({required Object n}) => 'Le message CW F${n} n\'a pas été envoyé : les extensions ne sont pas prêtes',
			'commands.voiceMessageError' => ({required Object n, required Object error}) => 'Message phonie M${n} : ${error}',
			'commands.voiceMessageNotRendered' => 'les extensions ne sont pas prêtes',
			'commands.so2rRadioCannotKey' => ({required Object radio}) => 'Rien envoyé : la Radio ${radio} ne peut pas envoyer cela',
			'commands.opStyleUnknown' => ({required Object opStyle}) => 'Ce n\'est pas un style d\'opération : ${opStyle}',
			'commands.opStyleTrackingOff' => 'Le suivi Run/S&P est désactivé — activez-le dans Paramètres › Saisie',
			'commands.opStyleNeedsOperation' => 'Ouvrez une opération pour choisir Run ou S&P',
			'commands.so2rNoRadioB' => 'Rien envoyé : choisissez une Radio B dans Configuration de la station pour envoyer depuis ce jeu',
			'commands.swapExperimentOff' => 'SO2R est désactivé — activez-le avec EXP SO2R',
			'commands.swapNeedsOperation' => 'Ouvrez une opération pour permuter les radios',
			'commands.swapNoRadioB' => 'Rien permuté : choisissez une Radio B dans Configuration de la station',
			'commands.swapEditing' => 'Rien permuté : terminez d\'abord la modification du contact',
			'commands.swapOnAir' => ({required Object radio}) => 'Rien permuté : la Radio ${radio} est en émission',
			'commands.swapKeyerBusy' => ({required Object radio}) => 'Rien permuté : la Radio ${radio} a des messages en cours ou en attente',
			'commands.swapLocked' => 'Rien permuté : cette opération n\'accepte pas de modifications pour le moment',
			'commands.swapDone' => 'Radios A et B permutées',
			'commands.swapNotConnected' => ({required Object radio}) => 'Permutées, mais la Radio ${radio} n\'est pas connectée et n\'a pas bougé',
			'commands.swapNoneConnected' => 'Permutées, mais aucune des deux radios n\'est connectée, donc aucune n\'a bougé',
			'commands.swapSplitDone' => 'A et B permutés',
			'commands.swapSplitOnAir' => 'Rien permuté : la radio est en émission',
			'commands.swapNothing' => 'Rien à permuter : le split est désactivé',
			'commands.settingNotStored' => ({required Object label}) => '« ${label} » n\'a pas accepté cette valeur',
			'commandDialog.hint' => 'Rechercher des indicatifs ou taper une commande',
			'commandDialog.noResults' => ({required Object text}) => 'Rien ne correspond à « ${text} »',
			'commandDialog.sectionCommands' => 'Commandes',
			'commandDialog.sectionGoTo' => 'Aller à',
			'commandDialog.sectionOperations' => 'Opérations',
			'commandDialog.goHome' => 'Accueil',
			'commandDialog.goSettings' => 'Paramètres',
			'commandDialog.goNewOperation' => 'Nouvelle opération',
			'commandDialog.sectionSuggestions' => 'À essayer',
			'commandDialog.lookingUp' => 'Recherche de l\'indicatif…',
			'commandDialog.blockedByPane' => 'Impossible d\'utiliser les commandes lorsqu\'un panneau ou une boîte de dialogue est ouvert',
			'sets.newFolder' => 'Nouveau dossier',
			'sets.deleteFolder' => 'Supprimer le dossier',
			'sets.deleteFolderConfirm' => ({required Object name}) => 'Supprimer le dossier ${name} ? Son contenu remonte d\'un niveau.',
			'sets.rename' => 'Renommer',
			'sets.duplicate' => 'Dupliquer',
			'sets.duplicateName' => ({required Object name}) => 'Copie de ${name}',
			'sets.duplicateFailed' => ({required Object name, required Object error}) => 'Impossible de dupliquer ${name} : ${error}',
			'sets.moveTo' => 'Déplacer vers…',
			'sets.moveTitle' => ({required Object name}) => 'Déplacer ${name} vers',
			'sets.topLevel' => 'Premier niveau',
			'sets.export' => 'Exporter…',
			'sets.import' => 'Importer…',
			'sets.delete' => 'Supprimer…',
			'sets.deleteSet' => 'Supprimer le jeu',
			'sets.deleteConfirm' => ({required Object name}) => 'Supprimer ${name} ? Cette action ne peut pas être annulée.',
			'sets.deleteFailed' => ({required Object name, required Object error}) => 'Impossible de supprimer ${name} : ${error}',
			'sets.inUse' => 'En cours d\'utilisation',
			'sets.actions' => ({required Object name}) => 'Actions pour ${name}',
			'sets.empty' => 'Dossier vide',
			'sets.exported' => ({required Object location}) => 'Enregistré dans ${location}',
			'sets.exportedNamed' => ({required Object names}) => 'Enregistré : ${names}',
			'sets.exportFailed' => ({required Object error}) => 'Impossible d\'exporter : ${error}',
			'sets.importPickerFailed' => ({required Object error}) => 'Impossible d\'ouvrir le fichier : ${error}',
			'sets.importFailed' => ({required Object filename, required Object error}) => 'Impossible d\'importer ${filename} : ${error}',
			'sets.imported' => ({required Object name}) => '${name} importé',
			'sets.importUnreadable' => ({required Object filename, required Object problem}) => '${filename} n\'est pas un jeu que cette application peut lire : ${problem}',
			'sets.problemUnreadable' => 'ce n\'est pas un fichier de jeu',
			'sets.problemWrongKind' => 'il contient un autre type de jeu',
			'sets.problemNewerVersion' => 'il a été écrit par une version plus récente de l\'application',
			'sets.problemMalformed' => 'certaines parties sont endommagées',
			'sets.extensionsFolder' => 'Extensions',
			'sets.offeredLocked' => ({required Object name, required Object extension, required Object manage}) => '${name} provient de l\'extension ${extension}.\nPour le modifier, dupliquez-le dans ${manage} et utilisez la copie.',
			'sets.importedWithProblems' => ({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${name} importé, avec ${n} problème', other: '${name} importé, avec ${n} problèmes', ), 
			'sets.problems' => 'Problèmes…',
			'sets.problemsTitle' => ({required Object name}) => 'Problèmes dans ${name}',
			'sets.problemCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${n} problème', other: '${n} problèmes', ), 
			'themes.label' => 'Thème de couleurs',
			'themes.title' => 'Thèmes',
			'themes.manage' => 'Gérer les thèmes…',
			'themes.builtIn' => 'Ham2K',
			'themes.starterName' => 'Mon thème',
			'themes.fileLabel' => 'Thème Ham2K',
			'themes.fileStem' => 'Thème',
			'themes.missing' => 'Ce thème n\'est pas sur cet appareil',
			'themes.modeFixed.light' => 'Ce thème est toujours en mode clair',
			'themes.modeFixed.dark' => 'Ce thème est toujours en mode sombre',
			'themes.replaceTitle' => 'Remplacer le thème',
			'themes.replaceText' => ({required Object name}) => 'Vous avez déjà ${name}. Le remplacer par ce fichier, ou garder les deux ?',
			'themes.replace' => 'Remplacer',
			'themes.keepBoth' => 'Garder les deux',
			'themes.allLayouts' => 'Thème de couleurs pour toutes les dispositions',
			'themes.overrideOption' => 'Surcharge…',
			'themes.overrideEdit' => 'Modifier la surcharge…',
			'themes.overrideTitle' => ({required Object name}) => 'Surcharge du thème pour ${name}',
			'themes.overrideColors' => 'Couleurs',
			'themes.overrideColorsHelp' => 'Définissez des couleurs et ajustez-les comme le fait un fichier de thème, par-dessus le thème et le mode choisis ci-dessus.',
			'themes.overrideUnreadable' => 'Ce texte ne permet pas de lire une surcharge.',
			'keyboardShortcuts.title' => 'Raccourcis clavier',
			'keyboardShortcuts.description' => 'Personnaliser les touches',
			'keyboardShortcuts.search' => 'Rechercher des commandes et des touches',
			'keyboardShortcuts.sets.label' => 'Jeu de raccourcis',
			'keyboardShortcuts.sets.title' => 'Jeux de raccourcis clavier',
			'keyboardShortcuts.sets.manage' => 'Gérer les jeux de raccourcis…',
			'keyboardShortcuts.sets.appDefaults' => 'Raccourcis par défaut',
			'keyboardShortcuts.sets.carriedName' => 'Mes raccourcis',
			'keyboardShortcuts.sets.appDefaultsLocked' => 'Les Raccourcis par défaut sont les touches propres à l\'application. Pour les modifier, dupliquez Raccourcis par défaut dans Gérer les jeux de raccourcis… et utilisez la copie.',
			'keyboardShortcuts.sets.fileLabel' => 'Raccourcis clavier Ham2K',
			'keyboardShortcuts.sets.fileStem' => 'Raccourcis clavier',
			'keyboardShortcuts.resetAll' => 'Tout réinitialiser',
			'keyboardShortcuts.resetAllTitle' => 'Réinitialiser tous les raccourcis ?',
			'keyboardShortcuts.resetAllBody' => 'Chaque commande retrouve ses touches par défaut, et les touches associées à des commandes tapées sont supprimées.',
			'keyboardShortcuts.resetAllKeepsMidi' => 'Les commandes conservent les contrôles MIDI qui leur sont associés.',
			'keyboardShortcuts.reset' => 'Réinitialiser',
			'keyboardShortcuts.noKey' => 'Aucune touche',
			'keyboardShortcuts.changed' => 'Modifié',
			'keyboardShortcuts.conflict' => ({required Object keys, required Object commands}) => '${keys} est aussi associé à ${commands}',
			'keyboardShortcuts.groupApp' => 'Application',
			'keyboardShortcuts.groupKeying' => 'Manipulation',
			'keyboardShortcuts.groupStation' => 'Station',
			'keyboardShortcuts.groupLogging' => 'Saisie',
			'keyboardShortcuts.groupCommands' => 'Commandes',
			'keyboardShortcuts.groupFixed' => 'Touches fixes',
			'keyboardShortcuts.contextApp' => 'Partout',
			'keyboardShortcuts.contextLogView' => 'Vues Opération, Chasse et Journaux',
			'keyboardShortcuts.contextOperation' => 'Vue Opération, en manipulant une radio CAT',
			'keyboardShortcuts.contextLogging' => 'Dans le panneau de saisie',
			'keyboardShortcuts.contextStation' => 'Vues Opération et Chasse',
			'keyboardShortcuts.addCommand' => 'Ajouter une commande…',
			'keyboardShortcuts.unknownCommand' => ({required Object command}) => 'Commande inconnue : ${command}',
			'keyboardShortcuts.command.commandDialog' => 'Ouvrir la boîte de dialogue de commandes',
			'keyboardShortcuts.command.toggleTheme' => 'Basculer entre clair et sombre',
			'keyboardShortcuts.command.toggleLanguage' => 'Basculer entre anglais et espagnol',
			'keyboardShortcuts.command.fontScaleUp' => 'Texte plus grand',
			'keyboardShortcuts.command.fontScaleDown' => 'Texte plus petit',
			'keyboardShortcuts.command.fontScaleReset' => 'Taille de texte normale',
			'keyboardShortcuts.command.densityLooser' => 'Disposition plus aérée',
			'keyboardShortcuts.command.densityDenser' => 'Disposition plus dense',
			'keyboardShortcuts.command.densityAuto' => 'Densité de disposition automatique',
			'keyboardShortcuts.command.find' => 'Rechercher dans le journal',
			'keyboardShortcuts.command.keyerMessage' => ({required Object n}) => 'Envoyer le message ${n}',
			'keyboardShortcuts.command.keyboardMode' => 'Activer ou désactiver le mode clavier',
			'keyboardShortcuts.command.stopKeying' => 'Arrêter l\'envoi',
			'keyboardShortcuts.command.toggleStyle' => 'Basculer entre Run et S&P',
			'keyboardShortcuts.command.ptt' => 'Passer en émission (PTT)',
			'keyboardShortcuts.command.so2rStereo' => 'SO2R : écouter les deux radios, ou seulement celle qui a le focus',
			'keyboardShortcuts.command.wipe' => 'Effacer le contact en cours de saisie',
			'keyboardShortcuts.command.nextSuggestion' => 'Indicatif suggéré suivant',
			'keyboardShortcuts.command.previousSuggestion' => 'Indicatif suggéré précédent',
			'keyboardShortcuts.command.vfoFineUp' => 'Monter le VFO d\'un pas fin',
			'keyboardShortcuts.command.vfoFineDown' => 'Descendre le VFO d\'un pas fin',
			'keyboardShortcuts.command.vfoCoarseUp' => 'Monter le VFO d\'un pas large',
			'keyboardShortcuts.command.vfoCoarseDown' => 'Descendre le VFO d\'un pas large',
			'keyboardShortcuts.command.spotsNext' => 'Spot suivant en montant dans la bande',
			'keyboardShortcuts.command.spotsPrevious' => 'Spot suivant en descendant dans la bande',
			'keyboardShortcuts.command.spotsNextMult' => 'Nouveau multiplicateur suivant en montant dans la bande',
			'keyboardShortcuts.command.spotsPreviousMult' => 'Nouveau multiplicateur suivant en descendant dans la bande',
			'keyboardShortcuts.fixed.callsign' => 'Saisie des indicatifs',
			'keyboardShortcuts.fixed.escape' => 'Arrêter l\'envoi, revenir d\'une étape, ou fermer',
			'keyboardShortcuts.fixed.enter' => 'Enregistrer le contact',
			'keyboardShortcuts.fixed.space' => 'Champ suivant',
			'keyboardShortcuts.fixed.tab' => 'Champ suivant ou précédent',
			'keyboardShortcuts.fixed.arrows' => 'Se déplacer entre les champs, les contrôles et le journal',
			'keyboardShortcuts.fixed.walk' => 'Parcourir le journal page par page, ou aller à ses extrémités',
			'keyboardShortcuts.fixed.undo' => 'Annuler un effacement ou une suppression',
			'keyboardShortcuts.editor.addShortcut' => 'Ajouter un raccourci',
			'keyboardShortcuts.editor.listening' => 'Appuyez sur les touches du raccourci…',
			'keyboardShortcuts.editor.listeningHint' => 'Échap arrête l\'écoute',
			'keyboardShortcuts.editor.addMidi' => 'Ajouter un contrôle MIDI',
			'keyboardShortcuts.editor.listeningMidi' => 'Appuyez sur un bouton de votre contrôleur MIDI…',
			'keyboardShortcuts.editor.midiNoController' => 'Aucun contrôleur MIDI n\'est connecté. Ajoutez-en un dans Configuration de la station.',
			'keyboardShortcuts.editor.midiMappedInController' => ({required Object controller}) => 'Ce contrôle est assigné dans les paramètres propres à ${controller}, qui l\'emportent sur un raccourci.',
			'keyboardShortcuts.editor.midiAlready' => 'Ce contrôle est déjà ici.',
			'keyboardShortcuts.editor.midiMoves' => ({required Object command}) => 'Il déclenchait ${command} ; l\'enregistrement le déplace ici.',
			'keyboardShortcuts.editor.midiCap' => ({required Object control}) => 'MIDI ${control}',
			'keyboardShortcuts.editor.add' => 'Ajouter',
			'keyboardShortcuts.editor.refusedFixed' => ({required Object keys}) => '${keys} appartient aux champs de saisie ou à une boîte de dialogue, et ne peut pas être modifié.',
			'keyboardShortcuts.editor.refusedCallsign' => ({required Object keys}) => '${keys} sert à taper les indicatifs. Maintenez Cmd, Ctrl ou Alt en même temps.',
			'keyboardShortcuts.editor.reserved' => ({required Object keys}) => 'Le système peut intercepter ${keys} avant que l\'application ne le voie.',
			'keyboardShortcuts.editor.callField' => ({required Object keys}) => '${keys} se tape aussi dans le champ indicatif, pour les commandes d\'heure et les balises de bande. Une fois associé, le raccourci l\'emporte dans ce champ.',
			'keyboardShortcuts.editor.already' => ({required Object keys}) => '${keys} est déjà l\'une des touches de cette commande.',
			'keyboardShortcuts.editor.takeIt' => ({required Object keys, required Object command}) => 'Prendre ${keys} à « ${command} »',
			'keyboardShortcuts.editor.resetDefault' => 'Réinitialiser à la valeur par défaut',
			'keyboardShortcuts.editor.remove' => 'Supprimer',
			'keyboardShortcuts.editor.commandLabel' => 'Commande',
			'keyboardShortcuts.editor.commandHint' => 'Entrez une commande valide, ou plusieurs commandes séparées par « ; »',
			'keyboardShortcuts.editor.removeCommand' => 'Supprimer la commande',
			'keyboardShortcuts.editor.commandUnknown' => ({required Object text}) => 'Aucune commande ne reconnaît « ${text} »',
			'keyboardShortcuts.editor.noShortcuts' => 'Pas encore de touche',
			'keyboardShortcuts.file.importTitle' => 'Importer des raccourcis',
			'keyboardShortcuts.file.writtenOn' => ({required Object platform}) => 'Écrit sur ${platform}.',
			'keyboardShortcuts.file.writtenOnUnknown' => 'Le fichier n\'indique pas sur quel clavier il a été écrit.',
			'keyboardShortcuts.file.translate' => 'À quoi doit correspondre chacune de ces touches sur ce clavier ?',
			'keyboardShortcuts.file.leaveOut' => 'Laisser ces raccourcis de côté',
			'keyboardShortcuts.file.unknown' => ({required Object commands}) => 'Inconnues dans cette version, donc laissées de côté : ${commands}',
			'keyboardShortcuts.file.unreadableChords' => ({required Object chords}) => 'Ce ne sont pas des raccourcis, donc laissés de côté : ${chords}',
			'keyboardShortcuts.file.refusedChords' => ({required Object chords}) => 'Touches que l\'application garde pour elle, donc laissées de côté : ${chords}',
			'keyboardShortcuts.file.conflicts' => ({required Object keys}) => 'Associées à plusieurs commandes après l\'import : ${keys}',
			'keyboardShortcuts.file.importAction' => 'Importer',
			'keyboardShortcuts.modifier.cmd' => '⌘ Commande',
			'keyboardShortcuts.modifier.ctrl' => 'Ctrl',
			'keyboardShortcuts.modifier.meta' => 'Windows / Super',
			'keyboardShortcuts.platform.macos' => 'macOS',
			'keyboardShortcuts.platform.ios' => 'iPadOS',
			'keyboardShortcuts.platform.windows' => 'Windows',
			'keyboardShortcuts.platform.linux' => 'Linux',
			'keyboardShortcuts.platform.android' => 'Android',
			'expiredBuild.title' => 'Ce build a expiré',
			'expiredBuild.body' => 'Veuillez vous rendre sur ham2k.com pour obtenir une version plus récente.',
			'expiredBuild.visit' => 'Aller sur ham2k.com',
			'expiredBuild.dismiss' => 'Continuer quand même',
			'staleness.codePushFloorTitle' => 'Une mise à jour importante vous attend',
			'staleness.codePushFloorBody' => 'Cette version contient un correctif que vous n\'avez pas encore.',
			'staleness.restartToApply' => 'Redémarrez l\'application pour l\'appliquer.',
			'staleness.quitAndReopen' => 'Quittez l\'application et rouvrez-la pour l\'appliquer.',
			'staleness.reopenToApply' => 'Fermez l\'application et rouvrez-la pour l\'appliquer.',
			'staleness.ignoreForNow' => 'Ignorer pour l\'instant',
			'spotting.noQsoYet' => 'Pas encore de QSO enregistré à spotter.',
			'spotting.setFrequencyFirst' => 'Définissez d\'abord une fréquence.',
			'spotting.nothingToSpot' => 'Rien à spotter — aucune extension ne propose le spotting ici.',
			'spotting.noSuchSource' => ({required Object source, required Object sources}) => 'Aucune source de spots ne correspond à « ${source} » — installées : ${sources}.',
			'spotting.sourceNotOffered' => ({required Object source, required Object sources}) => '« ${source} » ne propose pas le spotting ici — disponibles : ${sources}.',
			'spotting.selfSpotTo' => ({required Object sources}) => 'S\'auto-spotter sur ${sources} ?',
			'spotting.selfSpotToWithComment' => ({required Object sources, required Object comment}) => 'S\'auto-spotter sur ${sources} avec « ${comment} » ?',
			'spotting.selfSpottingTo' => ({required Object sources}) => 'Auto-spotting sur ${sources}…',
			'spotting.selfSpottingToComment' => ({required Object sources, required Object comment}) => 'Auto-spotting sur ${sources} : ${comment}',
			'spotting.spotLastTo' => ({required Object sources}) => 'Spotter sur ${sources} le dernier QSO enregistré ?',
			'spotting.spotLastToWithComment' => ({required Object sources, required Object comment}) => 'Spotter sur ${sources} le dernier QSO enregistré, avec « ${comment} » ?',
			'spotting.spottingLastTo' => ({required Object sources}) => 'Spotting du dernier QSO sur ${sources}…',
			'spotting.spottingLastToComment' => ({required Object sources, required Object comment}) => 'Spotting du dernier QSO sur ${sources} : ${comment}',
			'spotting.spotCallTo' => ({required Object call, required Object sources}) => 'Spotter ${call} sur ${sources} ?',
			'spotting.spotCallToWithComment' => ({required Object call, required Object sources, required Object comment}) => 'Spotter ${call} sur ${sources} avec « ${comment} » ?',
			'spotting.spottingCallTo' => ({required Object call, required Object sources}) => 'Spotting de ${call} sur ${sources}…',
			'spotting.spottingCallToComment' => ({required Object call, required Object sources, required Object comment}) => 'Spotting de ${call} sur ${sources} : ${comment}',
			'spotting.incompleteCall' => 'Impossible de spotter un indicatif incomplet — terminez d\'abord l\'indicatif.',
			'spotting.notACall' => ({required Object call}) => 'Impossible de spotter ${call} — ce n\'est pas un indicatif.',
			'spotting.needsLiveTime' => 'Les spots ne se font qu\'à l\'heure réelle.',
			'spotting.spotFailed' => ({required Object source, required Object message}) => 'Échec de ${source} : ${message}',
			'spotting.unknownError' => 'erreur inconnue',
			'spotting.notSent' => 'Spot non envoyé.',
			'spotting.allSkipped' => 'Spot non envoyé : toutes les sources de spots l\'ont ignoré.',
			'spotting.notRefreshedOffline' => 'Pas de connexion — les spots n\'ont pas été rafraîchis',
			'spotting.noDestination' => 'Spot non envoyé : aucune destination ne l\'accepte — voyez Destinations dans les paramètres de spotting.',
			'spotting.noAutoDestination' => 'Aucune destination n\'accepte les re-spots automatiques — voyez Destinations dans les paramètres de spotting.',
			'dataFiles.downloading' => 'Téléchargement…',
			'dataFiles.upToDate' => 'Déjà à jour',
			'dataFiles.downloadFailedTitle' => ({required Object name}) => 'Impossible de télécharger ${name}',
			'dataFiles.downloadFailedWebHint' => 'Il peut s\'agir d\'un problème de réseau, ou l\'hébergeur de ce lien ne permet peut-être pas le téléchargement direct depuis un navigateur web. Essayez l\'application pour ordinateur ou pour mobile, ou un autre hébergement.',
			'dataFiles.downloadTimedOut' => 'Le serveur a mis trop de temps à répondre. Veuillez réessayer plus tard.',
			'dataFiles.downloadServerError' => ({required Object host, required Object status}) => '${host} a répondu par une erreur (HTTP ${status}). Veuillez réessayer plus tard.',
			'dataFiles.downloadNotAvailable' => ({required Object host, required Object status}) => '${host} n\'a pas pu fournir ce fichier (HTTP ${status}). Vérifiez que son adresse est toujours correcte.',
			'dataFiles.downloadRefused' => ({required Object host}) => '${host} n\'est pas une adresse depuis laquelle cette extension peut télécharger.',
			'dataFiles.downloadNotADatabase' => ({required Object host}) => '${host} a répondu par autre chose que le fichier — souvent la page de connexion d\'un réseau Wi-Fi. Veuillez réessayer une fois en ligne.',
			'dataFiles.n1mmHistoryNoMatch' => ({required Object stem}) => 'N1MM n\'a pas de fichier d\'historique d\'indicatifs pour ${stem}.',
			'dataFiles.n1mmHistoryUnavailable' => ({required Object stem}) => 'Le téléchargement de l\'historique d\'indicatifs N1MM pour ${stem} n\'a pas fonctionné. Veuillez réessayer plus tard.',
			'dataFiles.processingFailedTitle' => ({required Object name}) => 'Impossible de traiter ${name}',
			'dataFiles.importTooSmall' => ({required Object imported, required Object existing}) => 'Le téléchargement ne contenait que ${imported} des ${existing} enregistrements présents sur cet appareil, ceux qu\'il omettait ont donc été conservés. Le rafraîchir dans Paramètres › Données hors ligne l\'accepte quand même.',
			'dataFiles.importedRecords' => ({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} enregistrement importé pour ${label}.', other: '${count} enregistrements importés pour ${label}.', ), 
			'dataFiles.importedData' => ({required Object label}) => 'Données importées pour ${label}.',
			'dataFiles.cleanedUpTitle' => 'Données d\'extensions nettoyées',
			'dataFiles.removedData' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Données supprimées pour ${count} fichier de données d\'extensions qui ne sont plus installées.', other: 'Données supprimées pour ${count} fichiers de données d\'extensions qui ne sont plus installées.', ), 
			'dataFiles.recordsProgress' => ({required Object end, required Object total}) => '${end} / ${total} enregistrements',
			'dataFiles.recordsSoFar' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} enregistrement', other: '${count} enregistrements', ), 
			'dataFiles.definitionUnavailable' => 'La source du fichier n\'a pas fourni de définition — son extension est peut-être en cours de redémarrage ou mal configurée. Veuillez réessayer dans un instant.',
			'updates.updateAvailable' => 'Mise à jour disponible',
			'updates.newVersionAvailable' => ({required Object version}) => 'Une nouvelle version (${version}) est disponible.',
			'updates.getIt' => 'L\'obtenir',
			'updates.ok' => 'OK',
			'updates.updateReady' => 'Mise à jour prête',
			'updates.restartToApply' => 'Une mise à jour a été téléchargée. Redémarrez pour l\'appliquer.',
			'updates.appliesNextLaunch' => 'Une mise à jour a été téléchargée. Elle s\'appliquera à la prochaine ouverture de l\'application.',
			'updates.restartNow' => 'Redémarrer maintenant',
			'updates.reloadToUpdate' => 'Une version plus récente de cette page est disponible. Rechargez pour l\'obtenir.',
			'updates.reloadNow' => 'Recharger maintenant',
			'updates.checkForUpdates' => 'Vérifier les mises à jour',
			'updates.checkingForUpdates' => 'Recherche de mises à jour…',
			'updates.upToDate' => 'À jour',
			'updates.checkFailed' => 'Impossible de vérifier les mises à jour',
			'updates.automaticChecks' => 'Vérifier automatiquement',
			'updates.automaticChecksDescription' => 'Recherche des nouvelles versions en arrière-plan, à partir du prochain démarrage de l\'application',
			'extensionService.runtimeNotReady' => 'Le moteur d\'extensions n\'est pas prêt.',
			'extensionService.testFailed' => ({required Object error}) => 'Échec du test : ${error}',
			'extensionService.connectedAs' => ({required Object identity}) => 'Connecté en tant que ${identity}',
			'extensionService.invalidFieldConfiguration' => 'Configuration de champ invalide',
			'extensionService.invalidValue' => 'Valeur invalide',
			'extensionService.validationError' => ({required Object error}) => 'Erreur de validation : ${error}',
			'extensionService.actionFailed' => ({required Object error}) => 'Échec de l\'action : ${error}',
			'extensionService.commandFailed' => 'L\'exécution de la commande a échoué',
			'extensionService.commandMayNotChangeSettings' => ({required Object name}) => '${name} ne peut pas modifier les paramètres : cela n\'a pas été demandé à l\'installation',
			'extensionService.commandMayNotControlRadio' => ({required Object name}) => '${name} ne peut pas piloter la radio : cela n\'a pas été demandé à l\'installation',
			'extensionService.commandDeveloperOnly' => ({required Object name}) => '${name} ne peut pas exécuter cela : c\'est l\'une des commandes développeur propres à l\'application',
			'extensionService.changedSetting' => ({required Object name, required Object setting, required Object value}) => '${name} a réglé ${setting} sur ${value}',
			'extensionService.switchedLayout' => ({required Object name, required Object layout}) => '${name} a basculé sur la disposition ${layout}',
			'extensionService.addedLayout' => ({required Object name, required Object layout}) => '${name} a ajouté la disposition ${layout}',
			'extensionService.changedLayout' => ({required Object name, required Object layout}) => '${name} a modifié la disposition ${layout}',
			'extensionService.removedLayout' => ({required Object name, required Object layout}) => '${name} a supprimé la disposition ${layout}',
			'extensionService.changedTheme' => ({required Object name}) => '${name} a modifié les couleurs',
			'extensionService.restoredTheme' => ({required Object name}) => '${name} a rétabli vos couleurs',
			'extensionService.settingChangeFailed' => ({required Object name}) => '${name} n\'a pas pu modifier un paramètre',
			'extensionService.layoutChangeFailed' => ({required Object name}) => '${name} n\'a pas pu modifier les dispositions',
			'extensionService.themeChangeFailed' => ({required Object name}) => '${name} n\'a pas pu modifier les couleurs',
			'extensionService.commandDescribeBy' => ({required Object describe, required Object extension}) => '${describe} · ${extension}',
			'extensionService.reportUnavailable' => 'Impossible d\'envoyer des signalements pour le moment',
			'extensionService.stashUnavailable' => 'Impossible de joindre Ham2K File Stash pour le moment',
			'extensionService.activitySearchSourcesFailed' => ({required Object names}) => 'Pas de réponse de ${names} à la recherche d\'activités, certains résultats peuvent donc manquer.',
			'extensionService.activitySearchSomeSourcesFailed' => 'Certaines extensions d\'activité n\'ont pas répondu à la recherche, certains résultats peuvent donc manquer.',
			'extensionService.timersSuspendedBudget' => ({required Object name}) => '${name} a passé trop de temps dans ses minuteries. Elles sont arrêtées jusqu\'au redémarrage des extensions.',
			'extensionService.timersSuspendedFailures' => ({required Object name}) => 'Les minuteries de ${name} n\'ont cessé d\'échouer. Elles sont arrêtées jusqu\'au redémarrage des extensions.',
			'extensionService.timersSuspendedInterrupted' => ({required Object name}) => 'Une minuterie de ${name} s\'est bloquée. Ses minuteries sont arrêtées jusqu\'au redémarrage des extensions.',
			'gpsFollower.noPermissionTitle' => 'L\'emplacement GPS en direct est en pause',
			'gpsFollower.noPermission' => 'Impossible de déterminer l\'emplacement de cet appareil. Autorisez l\'accès à la localisation pour que l\'emplacement de l\'opération continue d\'être suivi en direct.',
			'operationLocationScreen.title' => 'Emplacement de l\'opération',
			'operationLocationScreen.selectedLocation' => 'Emplacement sélectionné',
			'operationLocationScreen.gridSquare' => 'Carré Locator Maidenhead',
			'operationLocationScreen.gridInvalid' => 'Il faut 4, 6, 8 ou 10 caractères, comme FN31pr',
			'operationLocationScreen.suggestedLocations' => 'Emplacements suggérés',
			'operationLocationScreen.deviceGps' => 'GPS de l\'appareil',
			'operationLocationScreen.peerGps' => ({required Object device}) => 'GPS de ${device}',
			'operationLocationScreen.receiverGps' => ({required Object receiver}) => 'GPS de ${receiver}',
			'operationLocationScreen.liveGps' => 'Emplacement GPS en direct',
			'operationLocationScreen.liveGpsNow' => ({required Object grid}) => '${grid} actuellement — mise à jour toutes les 5 minutes',
			'operationLocationScreen.locating' => 'Localisation…',
			'operationLocationScreen.gpsUnavailable' => 'Emplacement indisponible',
			'operationLocationScreen.permissionDenied' => 'Autorisation de localisation refusée',
			'operationLocationScreen.permissionBlocked' => 'Autorisation de localisation bloquée',
			'operationLocationScreen.moreDetails' => 'Plus de détails',
			'operationLocationScreen.stateOrProvince' => 'État ou Province (facultatif)',
			'operationLocationScreen.controlsUnavailableTitle' => 'Contrôles d\'activité indisponibles',
			'operationLocationScreen.controlsUnavailableReason' => 'Ces références restent utilisables ; leurs activités n\'ont simplement pas pu être jointes.',
			'operationLocationScreen.controlsUnavailableRetry' => 'Réessayer',
			'operationLocationScreen.county' => 'Comté (facultatif)',
			'versionLabel.version' => ({required Object version}) => 'Version ${version}',
			'versionLabel.patch' => ({required Object patch}) => 'Correctif ${patch}',
			'versionLabel.build' => ({required Object build}) => 'build ${build}',
			'notices.emptyHistory' => 'Pas encore de notifications',
			'notices.webStorageInMemory' => 'Ce navigateur n\'a pas pu fournir de stockage persistant — le journal n\'existe qu\'en mémoire et sera PERDU à la fermeture de cet onglet. Utilisez une version récente de Chrome, Firefox, Safari ou Edge.',
			'notices.webStorageUnreliable' => 'Ce navigateur utilise un stockage de secours qui n\'est pas sûr avec plusieurs onglets — gardez un seul onglet ouvert, et laissez la synchronisation activée.',
			'notices.logFromNewerBuildTitle' => 'Ce journal nécessite une version plus récente',
			'notices.logFromNewerBuild' => ({required Object storage, required Object understood, required Object location}) => 'Votre journal a été écrit par une version plus récente de cette application (version de stockage ${storage} ; celle-ci comprend ${understood}), il ne peut donc pas être ouvert, et les nouveaux contacts ne seront pas enregistrés. Réinstallez la version plus récente — ou, si vous vouliez bien exécuter ce build, faites-le pointer vers un autre dossier de données. Le journal se trouve dans ${location}',
			'notices.logFromNewerBuildNoLocation' => ({required Object storage, required Object understood}) => 'Votre journal a été écrit par une version plus récente de cette application (version de stockage ${storage} ; celle-ci comprend ${understood}), il ne peut donc pas être ouvert, et les nouveaux contacts ne seront pas enregistrés. Ouvrez plutôt ce journal avec cette version plus récente.',
			'notices.uncleanQuit' => 'Cette application s\'est fermée avant d\'avoir fini d\'enregistrer la dernière fois, vos modifications les plus récentes peuvent donc manquer.',
			'notices.unfinishedImportTitle' => 'Une importation ne s\'est pas terminée',
			'notices.unfinishedImport' => ({required Object filename, required Object total}) => 'Cette application s\'est fermée avant d\'avoir fini d\'importer ${filename}, certains de ses ${total} contacts peuvent donc manquer. Importez à nouveau le fichier pour ajouter le reste : les contacts déjà présents dans le journal sont reconnus, pas ajoutés en double.',
			'notices.quitDuringImportTitle' => 'Une importation est encore en cours',
			'notices.quitDuringImport' => ({required Object filename, required Object written, required Object total}) => '${filename} est encore en cours d\'importation (${written} contacts sur ${total}). Quitter maintenant arrête l\'importation à ce point.',
			'notices.quitDuringImportKeep' => 'Poursuivre l\'importation',
			'notices.quitDuringImportQuit' => 'Quitter quand même',
			'notices.preferencesRestoredTitle' => 'Paramètres restaurés depuis une sauvegarde',
			'notices.preferencesRestored' => 'Le fichier de paramètres n\'a pas pu être lu, l\'application a donc restauré sa dernière copie valide. Ce que vous avez modifié lors de votre session précédente devra peut-être être réglé à nouveau. Le fichier illisible est conservé à côté, sous le nom shared_preferences.corrupt-….json.',
			'notices.preferencesResetTitle' => 'Paramètres réinitialisés',
			'notices.preferencesReset' => 'Le fichier de paramètres n\'a pas pu être lu et aucune sauvegarde n\'était disponible, l\'application a donc démarré avec ses valeurs par défaut. Le fichier illisible est conservé dans le dossier de données de l\'application, sous le nom shared_preferences.corrupt-….json.',
			'notices.autoConnectHeldTitle' => ({required Object name}) => 'Pas de connexion automatique à ${name}',
			'notices.autoConnectHeld' => ({required Object name}) => 'Cette application a cessé de répondre la dernière fois qu\'elle a commencé à se connecter à ${name}, elle n\'y a donc pas touché cette fois plutôt que de risquer de recommencer. Vérifiez que la radio est allumée et que son câble est branché, puis appuyez sur Connecter pour cette radio dans les Paramètres.',
			'notices.keychainMoveTitle' => 'Certains mots de passe n\'ont pas pu être déplacés',
			'notices.keychainMove' => 'Ham2K Power Logger conserve désormais ses mots de passe et ses identifiants dans le trousseau sous son propre nom, mais certains des vôtres n\'ont pas encore pu y être déplacés. Tant que vous n\'avez pas choisi, l\'application continue de les utiliser là où ils sont. Réessayez pour tenter à nouveau — macOS peut demander le mot de passe de votre trousseau de session — ou continuez sans eux et entrez-les à nouveau là où c\'est nécessaire.',
			'notices.keychainMoveRetry' => 'Réessayer',
			'notices.keychainMoveContinue' => 'Continuer sans eux',
			'notices.syncAccountReplacedTitle' => 'Ce Mac se synchronise avec un nouveau compte',
			'notices.so2rSplit' => ({required Object radio}) => 'La radio ${radio} fonctionne en split en SO2R.',
			'notices.so2rSplitEnd' => 'Arrêter le split',
			'notices.syncAccountReplaced' => ({required Object account, required Object previous}) => 'L\'application n\'a pas pu conserver l\'identité de synchronisation de ce Mac lorsqu\'elle a déplacé ses mots de passe dans le trousseau, le serveur de synchronisation lui a donc attribué un nouveau compte (#${account}) et votre journal s\'y synchronise désormais. Pour synchroniser plutôt avec votre compte précédent (#${previous}), liez à nouveau ce Mac à celui-ci dans les paramètres de synchronisation.',
			'syncAccount.anonymous' => ({required Object id}) => 'Compte anonyme (#${id})',
			'syncAccount.pendingConfirmation' => ({required Object email}) => '${email} (confirmation en attente)',
			'syncAccount.pendingConfirmationWithId' => ({required Object email, required Object id}) => '${email} (confirmation en attente - #${id})',
			'deepLink.needsAnOperation' => 'Commencez d\'abord une opération, puis envoyez à nouveau ce contact',
			'deepLink.waitingInOperation' => 'Ce contact attend dans l\'opération derrière cet écran',
			'deepLink.waitingInChasing' => 'Ce contact attend dans Chasse, derrière cet écran',
			'deepLink.unknownActivities' => ({required Object refs}) => 'Cet appareil n\'a aucune activité pour ${refs}, ces références ont donc été laissées de côté',
			'deepLink.activitiesUnavailable' => ({required Object refs}) => 'Impossible de joindre vos activités, ${refs} a donc été laissé de côté — réessayez ce lien',
			'deepLink.askTitle' => ({required Object sender}) => 'Lien de ${sender}',
			'deepLink.askTitleUnknown' => 'Lien d\'une autre application',
			'deepLink.askTune' => ({required Object where}) => 'Régler la radio sur ${where} ?',
			'deepLink.askQso' => ({required Object calls}) => 'Remplir un contact avec ${calls} ?',
			'deepLink.askQsoTuned' => ({required Object calls, required Object where}) => 'Remplir un contact avec ${calls} et régler la radio sur ${where} ?',
			'deepLink.askOperation' => ({required Object refs}) => 'Ouvrir l\'opération pour ${refs}, ou en commencer une si nécessaire ?',
			'deepLink.askJoin' => 'Demander à rejoindre l\'opération partagée à laquelle ce lien renvoie ?',
			'deepLink.askRemember' => ({required Object sender}) => 'Ne plus demander pour les liens de ${sender}',
			'deepLink.askRememberUnknown' => 'Ne plus demander pour les liens de toute autre application',
			'deepLink.allow' => 'Autoriser',
			'deepLink.deny' => 'Refuser',
			'confirmDevice.title' => 'Confirmer un appareil',
			'confirmDevice.codePrompt' => 'Entrez le code affiché sur l\'appareil qui veut rejoindre ce compte.',
			'confirmDevice.code' => 'Code',
			'confirmDevice.lookUp' => 'Rechercher',
			'confirmDevice.codeNotFound' => 'Aucune demande ne correspond à ce code. Les codes expirent au bout de 10 minutes — demandez-en un nouveau à l\'autre appareil.',
			'confirmDevice.linkExpired' => 'Ce lien a expiré. Demandez à l\'autre appareil d\'afficher un nouveau code QR.',
			'confirmDevice.areYouSure' => ({required Object device}) => 'Lier ${device} à ce compte ?',
			'confirmDevice.unnamedDevice' => 'un appareil sans nom',
			'confirmDevice.grantWarning' => 'Il pourra lire et modifier toutes les opérations et tous les QSOs de ce compte.',
			'confirmDevice.needsSyncTitle' => 'Cet appareil ne se synchronise pas encore',
			'confirmDevice.needsSyncText' => 'Activez la synchronisation Ham2K Log Filer et liez cet appareil à un compte avant qu\'il puisse en admettre un autre.',
			'confirmDevice.malformedRequest' => 'Le serveur de synchronisation a envoyé une demande que cette application n\'a pas pu lire. Demandez à l\'autre appareil de réessayer.',
			'confirmDevice.linkIt' => 'Lier l\'appareil',
			'switchAccounts.noAccountDetails' => 'Pas encore de détails du compte',
			'switchAccounts.currentAccount' => 'Compte actuel',
			'switchAccounts.otherAccounts' => 'Autres comptes',
			'switchAccounts.linkToAnother' => 'Lier à un autre compte',
			'switchAccounts.linkWithSibling' => 'Lier avec une autre application Ham2K',
			'switchAccounts.linkWithPolo' => 'Lier avec le compte de l\'ancienne version',
			'switchAccounts.linkWithSiblingDescription' => 'Vous avez une autre application Ham2K installée. Liez cet appareil au compte qu\'elle utilise.',
			'switchAccounts.siblingPrompt' => ({required Object app}) => 'Approuvez la demande dans ${app}, puis revenez ici.',
			'switchAccounts.openSiblingAgain' => ({required Object app}) => 'Rouvrir ${app}',
			'switchAccounts.siblingNoGrant' => 'Cela n\'a pas fonctionné ? Rouvrez-la, ou revenez en arrière et liez d\'une autre façon.',
			'switchAccounts.siblingOpenFailed' => ({required Object app}) => 'Impossible d\'ouvrir ${app}.',
			'switchAccounts.siblingLinkRenewed' => ({required Object app}) => 'Le lien a expiré et un nouveau est prêt — rouvrez ${app}.',
			'switchAccounts.tryAgain' => 'Réessayer',
			'switchAccounts.linkWithQr' => 'Lier avec un code QR',
			'switchAccounts.linkWithQrDescription' => 'Scannez-le depuis un appareil qui utilise déjà le compte',
			'switchAccounts.linkWithEmail' => 'Lier avec une adresse e-mail',
			'switchAccounts.linkWithEmailDescription' => 'Confirmez avec un code ou un lien reçu par e-mail',
			'switchAccounts.enterEmailPrompt' => 'Entrez l\'adresse e-mail du compte que cet appareil doit utiliser.',
			'switchAccounts.emailAddress' => 'Adresse e-mail',
			'switchAccounts.linkAccount' => 'Lier le compte',
			'switchAccounts.copiedCode' => 'Code copié dans le presse-papiers',
			'switchAccounts.copyCode' => 'Copier le code',
			'switchAccounts.codePrompt' => ({required Object email}) => 'Ouvrez l\'application Ham2K sur un appareil déjà lié avec ${email} et entrez ce code pour approuver la demande :',
			'switchAccounts.waitingForConfirmation' => 'En attente de confirmation…',
			'switchAccounts.sendEmailInstead' => 'Envoyer plutôt un e-mail de confirmation',
			'switchAccounts.emailSent' => ({required Object email}) => 'Un e-mail a été envoyé à ${email}. Ouvrez-le et confirmez la demande pour lier cet appareil.',
			'switchAccounts.resendEmail' => 'Renvoyer l\'e-mail',
			'switchAccounts.qrPrompt' => 'Scannez ce code QR depuis un appareil déjà lié au compte souhaité — par exemple avec une application Ham2K sur votre téléphone.',
			'switchAccounts.serverUnreachable' => 'Impossible de joindre le serveur de synchronisation. Veuillez réessayer plus tard.',
			'switchAccounts.emailRequired' => 'Entrez une adresse e-mail à lier.',
			'switchAccounts.noAccountForEmail' => ({required Object email}) => 'Aucun compte trouvé pour ${email}.',
			'switchAccounts.serverRejected' => ({required Object error}) => 'Le serveur de synchronisation a refusé la demande : ${error}',
			'switchAccounts.noLinkCode' => 'Le serveur de synchronisation n\'a pas renvoyé de code de liaison. Veuillez réessayer plus tard.',
			'switchAccounts.noConfirmationCode' => 'Le serveur de synchronisation n\'a pas envoyé de code de confirmation. Veuillez réessayer plus tard.',
			'switchAccounts.switchNotAccepted' => 'Ce compte n\'a pas accepté le changement. Essayez plutôt de le lier avec une adresse e-mail.',
			'switchAccounts.requestFailed' => 'Quelque chose s\'est mal passé lors de l\'échange avec le serveur de synchronisation. Veuillez réessayer plus tard.',
			'switchAccounts.qsoCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} QSO', other: '${count} QSOs', ), 
			'switchAccounts.operationCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} opération', other: '${count} opérations', ), 
			'qsonImport.title' => 'Importer une opération QSON',
			'qsonImport.description' => 'Créer une nouvelle opération à partir d\'un fichier QSON, tel que le mode développeur en exporte ici ou dans PoLo.',
			'qsonImport.importing' => ({required Object filename}) => 'Importation de ${filename}…',
			'qsonImport.failed' => ({required Object filename, required Object error}) => 'Impossible d\'importer ${filename} : ${error}',
			'qsonImport.pickerFailed' => ({required Object error}) => 'Impossible d\'ouvrir un fichier à importer : ${error}',
			'qsonImport.notUtf8' => ({required Object filename}) => '${filename} n\'est pas du texte UTF-8, ce n\'est donc pas un fichier QSON',
			'qsonImport.notJson' => ({required Object filename}) => '${filename} n\'est pas un fichier JSON, ce n\'est donc pas un fichier QSON',
			'qsonImport.notOperation' => ({required Object filename}) => '${filename} ne contient pas d\'opération QSON',
			'qsonImport.busy' => 'Une importation est déjà en cours. Attendez qu\'elle se termine avant d\'en commencer une autre.',
			'adifImport.title' => 'Importer des QSOs depuis ADIF',
			'adifImport.reading' => ({required Object filename}) => 'Lecture de ${filename}…',
			'adifImport.comparing' => ({required Object filename}) => 'Comparaison de ${filename} avec les imports précédents…',
			'adifImport.totalInFile' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} enregistrement', other: '${formatted} enregistrements', ), 
			'adifImport.totalInFileUnique' => ({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${total} enregistrements, ${unique} QSO unique', other: '${total} enregistrements, ${unique} QSOs uniques', ), 
			'adifImport.alreadyLogged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} déjà dans votre journal', other: '${formatted} déjà dans votre journal', ), 
			'adifImport.importedBefore' => ({required Object date}) => 'Ce fichier a déjà été importé le ${date}',
			'adifImport.downloadCopy' => 'Le télécharger',
			'adifImport.copyUnavailable' => ({required Object filename}) => 'Impossible de télécharger la copie de ${filename}.',
			'adifImport.noCopyKept' => ({required Object filename}) => 'Aucune copie de ${filename} n\'est conservée.',
			'adifImport.copySaved' => ({required Object location}) => 'Enregistré dans ${location}',
			'adifImport.copySavedNamed' => ({required Object names}) => 'Enregistré : ${names}',
			'adifImport.deletedSkipped' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} supprimé de votre journal, donc pas réimporté', other: '${formatted} supprimés de votre journal, donc pas réimportés', ), 
			'adifImport.stationCallTitle' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} QSO n\'indique pas avec quel indicatif il a été fait', other: '${formatted} QSOs n\'indiquent pas avec quel indicatif ils ont été faits', ), 
			'adifImport.stationCallLabel' => 'Les importer comme',
			'adifImport.stationCallConfirm' => 'Continuer',
			'adifImport.willImport' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} sera importé', other: '${formatted} seront importés', ), 
			'adifImport.newContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} nouveau contact', other: '${formatted} nouveaux contacts', ), 
			'adifImport.merging' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} sera fusionné avec un contact existant', other: '${formatted} seront fusionnés avec des contacts existants', ), 
			'adifImport.showChanges' => 'Afficher les modifications',
			'adifImport.hideChanges' => 'Masquer les modifications',
			'adifImport.replacedValue' => ({required Object field, required Object was, required Object now}) => '${field} : ${was} → ${now}',
			'adifImport.emptyValue' => '(vide)',
			'adifImport.filledFields' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} champ vide rempli', other: '${formatted} champs vides remplis', ), 
			'adifImport.moreContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'et ${count} contact de plus', other: 'et ${formatted} contacts de plus', ), 
			'adifImport.noReplacements' => 'Rien n\'est remplacé dans votre journal',
			'adifImport.unusable' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} ne peut pas être importé (aucun indicatif)', other: '${formatted} ne peuvent pas être importés (aucun indicatif)', ), 
			'adifImport.flagged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} est à regarder de plus près', other: '${formatted} sont à regarder de plus près', ), 
			'adifImport.missingRefs' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Les références et les confirmations n\'ont pas pu être lues pour ${count} contact', other: 'Les références et les confirmations n\'ont pas pu être lues pour ${formatted} contacts', ), 
			'adifImport.partialRefs' => ({required num count, required Object programs, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Les références ou les confirmations de ${programs} peuvent être incomplètes pour ${count} contact', other: 'Les références ou les confirmations de ${programs} peuvent être incomplètes pour ${formatted} contacts', ), 
			'adifImport.stackingTypesUnknown' => 'Les contacts fusionnés risquent de perdre une référence — les activités n\'ont pas pu indiquer quels types se cumulent. Annulez et réessayez pour éviter cela.',
			'adifImport.nothingToImport' => 'Rien dans ce fichier ne peut être importé',
			'adifImport.confirm' => 'Importer',
			'adifImport.importing' => ({required Object filename}) => 'Importation de ${filename}…',
			'adifImport.imported' => ({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} contact importé depuis ${filename}', other: '${formatted} contacts importés depuis ${filename}', ), 
			'adifImport.failed' => ({required Object filename, required Object error}) => 'Impossible d\'importer ${filename} : ${error}',
			'adifImport.notAdif' => ({required Object filename}) => '${filename} ne ressemble pas à un fichier ADIF',
			'adifImport.needsManage' => 'Seul le propriétaire ou un gestionnaire de cette opération partagée peut y importer des fichiers',
			'adifImport.needsAccountManage' => 'Seul le propriétaire ou un gestionnaire de ce compte peut y importer des fichiers',
			'adifImport.stationWarning' => ({required Object calls, required Object station}) => 'Attention : cet ADIF contient des QSOs de ${calls}, mais ils seront importés comme ${station} si vous continuez.',
			'adifImport.stationCallJoin' => ' et ',
			'adifImport.noDate' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} n\'a pas de date et ne peut pas être importé', other: '${formatted} n\'ont pas de date et ne peuvent pas être importés', ), 
			'adifImport.activationFound' => ({required Object refs}) => 'Ce fichier contient une activation de ${refs}.',
			'adifImport.addActivation' => 'L\'ajouter à cette opération',
			'adifImport.recordFailed' => ({required Object filename}) => 'La trace de l\'importation de ${filename} n\'a pas pu être enregistrée, une nouvelle importation n\'indiquera donc pas qu\'il a déjà été importé.',
			'adifImport.shortfall' => ({required Object written, required Object planned}) => 'Seuls ${written} sur ${planned} ont pu être appliqués — le journal a changé pendant que vous décidiez.',
			'adifImport.busy' => 'Une importation est déjà en cours. Attendez qu\'elle se termine avant d\'en commencer une autre.',
			'adifImport.tooMany' => ({required Object filename, required Object limit}) => '${filename} contient plus de ${limit} QSOs, le maximum qu\'une opération peut importer à la fois.',
			'adifImport.tooManyDeveloper' => ({required Object filename, required Object limit}) => '${filename} contient plus de ${limit} QSOs. Importer un ADIF dans une opération sert à ajouter quelques QSOs, pas à faire entrer un gros journal — utilisez la vue Journaux pour cela. Le mode développeur vous permet de l\'importer quand même, si vous êtes sûr.',
			'adifImport.importAnyway' => 'Importer quand même',
			'offline.statusOffline' => 'Internet : HORS LIGNE',
			'offline.statusOnline' => 'Internet : connecté',
			'offline.noRoute' => 'Aucune connexion réseau du tout.',
			'offline.unreachable' => 'Le réseau fonctionne, mais aucun serveur ne répond — souvent le signe d\'une page de connexion en attente dans un navigateur.',
			'offline.reachable' => 'Tous les services répondent normalement.',
			'offline.whatStops' => 'Les recherches, les spots et les fichiers de données sont en pause. La saisie et la synchronisation à proximité ne le sont pas.',
			'offline.servicesTitle' => 'Services',
			'offline.noServices' => 'Aucun service ne s\'est encore manifesté.',
			'offline.lastSuccess' => ({required Object when}) => 'Dernière réponse il y a ${when}',
			'offline.neverSucceeded' => 'N\'a pas encore répondu',
			'offline.nextAttempt' => ({required Object when}) => 'Prochaine tentative dans ${when}',
			'offline.nextAttemptNow' => 'Prochaine tentative imminente',
			'offline.retry' => 'Réessayer maintenant',
			'offline.retrying' => 'Tentative…',
			'offline.retryReached' => 'De nouveau en ligne.',
			_ => null,
		} ?? switch (path) {
			'offline.retryUnreachable' => 'Toujours aucune réponse.',
			'offline.retryNotAttempted' => 'Rien à envoyer pour le moment.',
			'offline.retryThrottled' => 'Tentative effectuée à l\'instant — patientez un peu.',
			'offline.retryDisabled' => 'La synchronisation est désactivée, il n\'y a donc rien pour tester la connexion.',
			'offline.syncService' => 'Synchronisation Ham2K LoFi',
			'offline.retryInFlight' => 'Tentative déjà en cours — patientez.',
			'exportSettings.defaultsDescription' => 'Paramètres de base pour tous les exports, avec des modèles de nom de fichier et de titre distincts pour les activités de référence et les autres activités. Chaque type d\'export peut fournir ses propres valeurs par défaut ou des paramètres personnalisés.',
			'exportSettings.referenceActivities' => 'Activités de référence',
			'exportSettings.otherActivities' => 'Autres activités',
			'exportSettings.adifFields' => 'Champs ADIF',
			'exportSettings.loadFailed' => 'Impossible de charger les paramètres d\'export.',
			'exportSettings.retry' => 'Réessayer',
			'exportSettings.compactFileNamesDescriptionOn' => 'Noms de fichiers compacts, comme N0CALL@US-1234-20260715.adi.',
			'exportSettings.compactFileNamesDescriptionOff' => 'Noms de fichiers descriptifs, comme 2026-07-15 N0CALL at US-1234.adi.',
			'exportSettings.includePrivateDataDescriptionOn' => 'Inclusion des noms, adresses, e-mails, notes et emplacements précis dans les fichiers ADIF.',
			'exportSettings.includePrivateDataDescriptionOff' => 'Exclusion des noms, adresses, e-mails et notes ; limitation des emplacements à des grilles à six caractères.',
			'exportSettings.includeLookupDataDescriptionOn' => 'Inclusion des informations provenant des services de recherche d\'indicatifs.',
			'exportSettings.includeLookupDataDescriptionOff' => 'Exclusion des informations provenant des services de recherche d\'indicatifs ; conservation des valeurs entrées manuellement.',
			'exportSettings.customTemplatesDescriptionOn' => 'Vos modèles personnalisés sont actifs et peuvent être modifiés ci-dessous.',
			'exportSettings.customTemplatesDescriptionOff' => 'Les modèles par défaut sont actifs. Vos modèles personnalisés sont conservés pour plus tard.',
			'exportSettings.type' => 'Type d\'export',
			'exportSettings.defaults' => 'Défauts',
			'exportSettings.includeLookupData' => 'Inclure les données de recherche',
			'exportSettings.customTemplates' => 'Modèles personnalisés',
			'exportSettings.filenameTemplate' => 'Modèle de nom de fichier',
			'exportSettings.compactFilenameTemplate' => 'Modèle de nom de fichier compact',
			'exportSettings.titleTemplate' => 'Modèle de titre',
			'exportSettings.adifNotesTemplate' => 'Notes QSO ADIF',
			'exportSettings.adifCommentTemplate' => 'Commentaires QSO ADIF',
			'exportSettings.adifQslMessageTemplate' => 'Message QSL ADIF',
			'exportSettings.shared' => 'Les paramètres s\'appliquent à toutes les extensions utilisant ce type d\'export.',
			'templateEditor.previewLabel' => 'Aperçu :',
			'templateEditor.reset' => 'Réinitialiser',
			'templateEditor.docs' => 'Documentation des modèles',
			'templateEditor.preview' => 'Aperçu d\'exemple',
			'templateEditor.reference' => 'Référence des modèles',
			'templateEditor.attributes' => 'Attributs disponibles',
			'templateEditor.filters' => 'Filtres',
			'templateEditor.flowControl' => 'Contrôle de flux',
			'templateEditor.unavailable' => 'L\'aperçu est indisponible tant que les extensions ne sont pas prêtes.',
			'templateEditor.empty' => '(sortie vide)',
			'fileOpen.dropHint' => 'Déposez votre fichier ici',
			'fileOpen.chooseTitle' => ({required Object filename}) => 'Ouvrir ${filename}',
			'fileOpen.cannotOpen' => ({required Object filename}) => 'Impossible d\'ouvrir ${filename}',
			'fileOpen.cannotOpenDetail' => 'Nous ne reconnaissons pas le contenu de ce fichier',
			'fileOpen.installExtension' => 'Installer l\'extension',
			'fileOpen.importKeyboardShortcuts' => 'Importer comme jeu de raccourcis clavier',
			'fileOpen.importCwMessages' => 'Importer comme jeu de messages CW',
			'fileOpen.importVoiceMessages' => 'Importer comme jeu de messages vocaux',
			'fileOpen.importTheme' => 'Importer comme thème',
			'fileOpen.importIntoLogs' => 'Importer dans Journaux',
			'fileOpen.importInto' => ({required Object name}) => 'Importer dans ${name}',
			'fileOpen.importAsOperation' => 'Importer comme nouvelle opération',
			'fileOpen.importLayoutInto' => ({required Object view}) => 'Importer comme disposition pour ${view}',
			'fileOpen.importChaseClaims' => 'Importer dans Chasse',
			'sharedOperations.joined' => 'Vous avez rejoint une opération partagée',
			'sharedOperations.joinedFor' => ({required Object owner}) => 'Vous avez rejoint une opération partagée de ${owner}',
			'sharedOperations.asked' => 'Vous avez demandé à rejoindre l\'opération. Le propriétaire ou un gestionnaire décidera',
			'sharedOperations.askedTo' => ({required Object title, required Object owner}) => 'Vous avez demandé à rejoindre ${title}. ${owner} ou un gestionnaire décidera',
			'sharedOperations.unknownCode' => 'Aucune opération partagée n\'a ce code d\'invitation',
			'sharedOperations.removed' => 'Cet appareil a été retiré de cette opération',
			'sharedOperations.rateLimited' => 'Trop de tentatives. Veuillez réessayer plus tard',
			'sharedOperations.rateLimitedFor' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Trop de tentatives. Veuillez réessayer dans ${count} minute', other: 'Trop de tentatives. Veuillez réessayer dans ${count} minutes', ), 
			'sharedOperations.ownOperation' => 'C\'est l\'une de vos opérations',
			'sharedOperations.unexpected' => 'Impossible de rejoindre l\'opération : la réponse n\'a pas été comprise',
			'sharedOperations.noAccount' => 'Activez la synchronisation dans les Paramètres pour rejoindre une opération partagée',
			'sharedOperations.failed' => ({required Object error}) => 'Impossible de rejoindre l\'opération : ${error}',
			'sharedOperations.unavailable' => 'Impossible de joindre le serveur de synchronisation pour rejoindre l\'opération',
			'sharedOperations.noNearby' => 'Aucun appareil à proximité n\'a ce code d\'invitation, et le serveur de synchronisation est injoignable',
			'sharedOperations.request' => ({required Object call}) => '${call} demande à rejoindre l\'opération',
			'sharedOperations.requestTo' => ({required Object call, required Object title}) => '${call} demande à rejoindre ${title}',
			'sharedOperations.requestOpen' => 'Ouvrir',
			'sharedOperations.joinedTo' => ({required Object title}) => 'Vous avez rejoint ${title}',
			'sharedOperations.declinedFor' => ({required Object owner}) => 'Votre demande pour rejoindre l\'opération partagée de ${owner} a été refusée',
			'sharedOperations.declined' => 'Votre demande pour rejoindre une opération partagée a été refusée',
			'sharedOperations.recoverFrom' => ({required Object title, required Object device}) => 'Récupérer ${title} depuis ${device} ?',
			'sharedOperations.recoverAnyFrom' => ({required Object device}) => 'Récupérer votre opération partagée depuis ${device} ?',
			'sharedOperations.recover' => 'Récupérer',
			'sharedOperations.recoverLater' => 'Pas maintenant',
			'sharedOperations.proposed.kept' => ({required Object title}) => 'Des membres ont conservé ${title} pendant l\'absence de vos appareils',
			'sharedOperations.proposed.keptAny' => 'Des membres ont conservé l\'une de vos opérations partagées pendant l\'absence de vos appareils',
			'sharedOperations.proposed.review' => 'Examiner',
			'sharedOperations.proposed.title' => 'Ce que les membres ont conservé',
			'sharedOperations.proposed.body' => 'Pendant l\'absence de vos appareils, les appareils des membres ont conservé cette opération partagée. Acceptez pour l\'ajouter à vos journaux avec tout ce qu\'ils ont conservé.',
			'sharedOperations.proposed.station' => ({required Object call}) => 'Station : ${call}',
			'sharedOperations.proposed.qsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${count} contact', other: '${count} contacts', ), 
			'sharedOperations.proposed.members' => ({required Object calls}) => 'Conservée par ${calls}',
			'sharedOperations.proposed.accept' => 'Accepter',
			'sharedOperations.proposed.unreadable' => 'Impossible de lire ce que les membres ont conservé. Veuillez réessayer plus tard',
			'sharedOperations.proposed.gone' => 'Plus rien n\'est en attente pour cette opération',
			'sharedOperations.proposed.notTaken' => 'Impossible d\'ajouter cette opération à vos journaux',
			'sharedOperations.proposed.noRecord' => 'Les membres ont conservé des contacts, mais pas l\'opération elle-même. Réessayez une fois qu\'ils auront synchronisé',
			'sharedOperations.ended.offer' => ({required Object title}) => '${title} a pris fin. Conserver une copie dans vos journaux ?',
			'sharedOperations.ended.offerAny' => 'Une opération partagée a pris fin. Conserver une copie dans vos journaux ?',
			'sharedOperations.ended.keep' => 'Conserver une copie',
			'sharedOperations.ended.noThanks' => 'Non merci',
			'sharedOperations.ended.notKept' => ({required Object title}) => 'Impossible de conserver ${title} en copie. Réessayer ?',
			'sharedOperations.ended.untitled' => 'une opération partagée',
			'sharedOperations.ended.purgedEnded' => ({required Object title}) => 'Cet appareil a supprimé ${title} : son partage a pris fin',
			'sharedOperations.ended.purgedRemoved' => ({required Object title}) => 'Cet appareil a supprimé ${title} : vous en avez été retiré',
			'sharedOperations.ended.purgedLeft' => ({required Object title}) => 'Cet appareil a supprimé ${title} : vous l\'avez quittée',
			'sharedOperations.noAnswer' => 'L\'appareil à proximité ayant ce code d\'invitation n\'a pas répondu. Réessayez',
			'sharedOperations.refused.title' => 'Modification non enregistrée',
			'sharedOperations.refused.sharingEnded' => 'Cette opération partagée a pris fin. Vous pouvez encore la consulter, mais plus la modifier',
			'sharedOperations.refused.notAdmitted' => 'Cet appareil ne participe pas à cette opération partagée pour le moment, il ne peut donc pas la modifier',
			'sharedOperations.refused.noMaker' => 'La synchronisation doit être activée et connectée à votre compte pour enregistrer des contacts dans cette opération partagée',
			'sharedOperations.refused.viewOnly' => 'Vous pouvez consulter cette opération partagée, mais pas y enregistrer de contacts',
			'sharedOperations.refused.notOwnContact' => 'Dans cette opération partagée, vous ne pouvez modifier que les contacts enregistrés par cet appareil',
			'sharedOperations.refused.needsManage' => 'Seul le propriétaire ou un gestionnaire de cette opération partagée peut modifier cela',
			'sharedOperations.refused.needsOwner' => 'Seul le propriétaire de cette opération partagée peut modifier cela',
			'diagInfo.title' => 'Informations de diagnostic',
			'diagInfo.gathering' => 'Collecte des informations de diagnostic…',
			'diagInfo.copy' => 'Copier',
			'diagInfo.copied' => 'Informations de diagnostic copiées dans le presse-papiers',
			'diagInfo.send' => 'Envoyer au serveur',
			'diagInfo.sent' => 'Envoyé. Merci !',
			'diagInfo.notSent' => 'Ce build ne peut pas envoyer de signalements. Copiez plutôt le texte et envoyez-le-nous',
			'diagInfo.sendFailed' => 'Impossible de l\'envoyer. Copiez plutôt le texte et envoyez-le-nous',
			'diagInfo.offline' => 'Vous êtes hors ligne. Copiez plutôt le texte et envoyez-le-nous',
			'diagInfo.copyFailed' => 'Impossible de copier. Sélectionnez plutôt le texte et copiez-le',
			'wrapped.title' => ({required Object year}) => 'Wrapped ${year}',
			'wrapped.close' => 'Fermer Wrapped',
			'wrapped.previous' => 'Diapositive précédente',
			'wrapped.next' => 'Diapositive suivante',
			'wrapped.shareMessage' => ({required Object year}) => 'Mon année ${year} sur l\'air, avec Ham2K Power Logger #Ham2KWrapped',
			'wrapped.fileName' => ({required Object year, required Object slide}) => 'wrapped-${year}-${slide}',
			'wrapped.shareFailed' => 'Impossible de partager la diapositive. Réessayez.',
			'wrapped.saveFailed' => ({required Object error}) => 'Impossible d\'enregistrer la diapositive : ${error}',
			'wrapped.copyFailed' => 'Le presse-papiers n\'a pas accepté l\'image. Réessayez.',
			'wrapped.footer.whose' => ({required Object call}) => '${call} —',
			'wrapped.intro.kicker' => 'Votre année',
			'wrapped.intro.onTheAir' => 'sur l\'air',
			'wrapped.intro.counting' => ({required Object percent}) => 'Réglage… ${percent}%',
			'wrapped.intro.error' => 'Impossible de lire votre journal',
			'wrapped.intro.notEnough' => ({required Object count, required Object year}) => 'Wrapped a besoin de ${count} QSOs en ${year}',
			'wrapped.intro.swipe' => 'Balayez vers le haut pour déballer votre année !',
			'wrapped.intro.swipeDesktop' => 'Faites défiler vers le bas pour déballer votre année !',
			'wrapped.totals.kicker' => 'Cette année, vous avez enregistré',
			'wrapped.totals.qsos' => 'QSOs',
			'wrapped.totals.operations' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'en ${fmtCount} opération', other: 'en ${fmtCount} opérations', ), 
			'wrapped.totals.days' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'sur ${fmtCount} jour', other: 'sur ${fmtCount} jours différents', ), 
			'wrapped.totals.hours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'en une heure sur l\'air', other: 'en ${fmtCount} heures sur l\'air', ), 
			'wrapped.totals.minutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'en une minute sur l\'air', other: 'en ${fmtCount} minutes sur l\'air', ), 
			'wrapped.totals.everyMinutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${fmtCount} minute', other: '${fmtCount} minutes', ), 
			'wrapped.totals.everyHours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${fmtCount} heure', other: '${fmtCount} heures', ), 
			'wrapped.totals.every' => ({required Object every}) => 'Soit ${every} entre deux QSOs,',
			'wrapped.totals.allYear' => 'tout au long de l\'année.',
			'wrapped.bandsModes.kicker' => 'Votre port d\'attache sur le cadran était',
			'wrapped.bandsModes.busiest' => ({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${freq} · ${fmtCount} QSO', other: '${freq} · ${fmtCount} QSOs', ), 
			'wrapped.bandsModes.cwLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${fmtCount} QSO en CW fait de vous', other: '${fmtCount} QSOs en CW font de vous', ), 
			'wrapped.bandsModes.phoneLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${fmtCount} QSO en phonie fait de vous', other: '${fmtCount} QSOs en phonie font de vous', ), 
			'wrapped.bandsModes.dataLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${fmtCount} QSO en numérique fait de vous', other: '${fmtCount} QSOs en numérique font de vous', ), 
			'wrapped.bandsModes.cwPersona' => 'un fin connaisseur de la CW',
			'wrapped.bandsModes.phonePersona' => 'une voix des ondes',
			'wrapped.bandsModes.dataPersona' => 'un chuchoteur du numérique',
			'wrapped.activations.kicker' => 'Vous êtes sorti activer',
			'wrapped.activations.countLine' => ({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'en ${fmtCount} activation ${program} complète', other: 'en ${fmtCount} activations ${program} complètes', ), 
			'wrapped.activations.favorite' => 'Votre endroit préféré',
			'wrapped.activations.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${fmtCount} activation', other: '${fmtCount} activations', ), 
			'wrapped.hunting.kicker' => 'De l\'autre côté, vous avez chassé',
			'wrapped.hunting.countLine' => ({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'en ${fmtCount} QSO ${program}', other: 'en ${fmtCount} QSOs ${program}', ), 
			'wrapped.hunting.favorite' => 'Là où vous reveniez sans cesse',
			'wrapped.hunting.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${fmtCount} QSO', other: '${fmtCount} QSOs', ), 
			'wrapped.programRefs' => ({required Object unit, required Object program}) => '${unit} ${program}',
			'wrapped.programs.pota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'parc', other: 'parcs', ), 
			'wrapped.programs.sota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'sommet', other: 'sommets', ), 
			'wrapped.programs.wwff' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'réserve naturelle', other: 'réserves naturelles', ), 
			'wrapped.programs.gma' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'sommet', other: 'sommets', ), 
			'wrapped.programs.wwbota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'bunker', other: 'bunkers', ), 
			'wrapped.programs.blha' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'phare', other: 'phares', ), 
			'wrapped.programs.ela' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'phare', other: 'phares', ), 
			'wrapped.programs.bca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'château', other: 'châteaux', ), 
			'wrapped.programs.eca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'château', other: 'châteaux', ), 
			'wrapped.programs.wca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'château', other: 'châteaux', ), 
			'wrapped.programs.llota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'lac', other: 'lacs', ), 
			'wrapped.programs.siota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'silo', other: 'silos', ), 
			'wrapped.programs.tota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'tour', other: 'tours', ), 
			'wrapped.programs.mota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'moulin', other: 'moulins', ), 
			'wrapped.programs.zlota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'lieu', other: 'lieux', ), 
			'wrapped.programs.pga' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'gmina', other: 'gminas', ), 
			'wrapped.programs.generic' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'référence', other: 'références', ), 
			'wrapped.people.kicker' => 'Vous avez contacté',
			'wrapped.people.stations' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'station différente', other: 'stations différentes', ), 
			'wrapped.people.once' => ({required Object fmtCount}) => 'dont ${fmtCount} une seule fois',
			'wrapped.people.bestie' => 'Votre meilleur ami sur l\'air',
			'wrapped.people.together' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${fmtCount} QSO ensemble', other: '${fmtCount} QSOs ensemble', ), 
			'wrapped.people.regulars' => 'Aussi parmi vos habitués',
			'wrapped.people.qsos' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: '${fmtCount} QSO', other: '${fmtCount} QSOs', ), 
			'wrapped.dxcc.kicker' => 'Vos signaux ont atteint',
			'wrapped.dxcc.entities' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'entité DXCC', other: 'entités DXCC', ), 
			'wrapped.dxcc.continents' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'sur ${fmtCount} continent', other: 'sur ${fmtCount} continents', ), 
			'wrapped.dxcc.newToLog' => ({required Object fmtCount}) => 'Nouveautés dans votre journal : ${fmtCount}',
			'wrapped.dxcc.andMore' => ({required Object fmtCount}) => 'et ${fmtCount} de plus',
			'wrapped.dxcc.mostWorked' => 'Les plus contactées',
			'wrapped.map.kicker' => 'Là où vos QSOs ont atterri',
			'wrapped.map.gridSquares' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'carré de grille', other: 'carrés de grille', ), 
			'wrapped.map.fields' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'dans ${fmtCount} champ Maidenhead', other: 'dans ${fmtCount} champs Maidenhead', ), 
			'wrapped.map.ours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'et vous avez opéré depuis ${fmtCount} carré de grille', other: 'et vous avez opéré depuis ${fmtCount} carrés de grille', ), 
			'wrapped.distance.kicker' => 'Vos signaux ont parcouru',
			'wrapped.distance.km' => 'kilomètres',
			'wrapped.distance.miles' => 'miles',
			'wrapped.distance.moon' => ({required Object fmtCount}) => 'Soit ${fmtCount} fois le trajet jusqu\'à la Lune',
			'wrapped.distance.laps' => ({required Object fmtCount}) => 'Soit ${fmtCount} fois le tour de la Terre',
			'wrapped.distance.partLap' => ({required Object percent}) => 'Soit ${percent} % du tour de la Terre',
			'wrapped.distance.longest' => 'Votre QSO le plus lointain a atteint',
			'wrapped.time.kicker' => 'Vos horaires d\'opération disent',
			'wrapped.time.nightOwl' => 'Oiseau de nuit',
			'wrapped.time.nightOwlLine' => 'Les bandes sont meilleures à la nuit tombée',
			'wrapped.time.earlyBird' => 'Patrouille de l\'aube',
			'wrapped.time.earlyBirdLine' => 'Sur l\'air avant le petit-déjeuner',
			'wrapped.time.lunchBreak' => 'Opérateur de la pause déjeuner',
			'wrapped.time.lunchBreakLine' => 'Un sandwich dans une main, le micro dans l\'autre',
			'wrapped.time.weekendWarrior' => 'Guerrier du week-end',
			'wrapped.time.weekendWarriorLine' => 'Les samedis et les dimanches appartiennent à la radio',
			'wrapped.time.anytime' => 'Opérateur à toute heure',
			'wrapped.time.anytimeLine' => 'Toutes les heures sont bonnes pour la radio',
			'wrapped.time.bestHour' => ({required num count, required Object fmtCount, required Object date, required Object time}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Meilleure heure : ${fmtCount} QSO, le ${date} à ${time}', other: 'Meilleure heure : ${fmtCount} QSOs, le ${date} à ${time}', ), 
			'wrapped.time.busiestDay' => ({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('fr'))(count, one: 'Journée la plus chargée : ${date}, ${fmtCount} QSO', other: 'Journée la plus chargée : ${date}, ${fmtCount} QSOs', ), 
			'wrapped.endings.kicker' => 'Vous avez contacté des indicatifs se terminant par',
			'wrapped.endings.kickerAll' => 'Des indicatifs se terminant par chaque lettre,',
			'wrapped.endings.aToZ' => 'de A à Z',
			'wrapped.endings.ofLetters' => ({required Object total}) => 'des ${total} lettres',
			'wrapped.endings.all' => 'Toutes sans exception.',
			'wrapped.endings.missing' => ({required Object letters}) => 'Encore manquantes : ${letters}',
			'wrapped.endings.missingCount' => ({required Object fmtCount}) => 'Lettres restant à trouver : ${fmtCount}',
			'wrapped.endings.nextYear' => 'De quoi chasser l\'an prochain',
			'wrapped.support.weWantTo' => 'Nous tenons à vous dire',
			'wrapped.support.thankYou' => 'Merci',
			'wrapped.support.trusting' => 'd\'avoir confié tous ces QSOs à Ham2K !',
			'wrapped.support.isSupporter' => ({required Object year}) => 'et merci d\'être un supporter ${year} !',
			'wrapped.support.moreHelp' => 'Mais toute aide supplémentaire reste la bienvenue pour faire vivre ce projet.',
			'wrapped.support.isSubscriber' => 'et merci d\'être abonné !',
			'wrapped.support.badgeToo' => ({required Object year}) => 'Vous voulez aussi le badge ${year} ?',
			'wrapped.support.lastChance' => ({required Object year}) => 'C\'est votre dernière chance d\'obtenir le badge ${year}',
			'wrapped.support.openSource' => 'Cette application est gratuite et Open Source.',
			'wrapped.support.relyOnYou' => 'Nous comptons sur le soutien d\'utilisateurs comme vous pour faire vivre ce projet !',
			'wrapped.support.sharingHelps' => 'Pas aujourd\'hui ? Partager votre Wrapped nous aide aussi.',
			'wrapped.support.become' => ({required Object year}) => 'Devenir supporter ${year}',
			'wrapped.support.contributeMore' => 'Contribuer davantage',
			'wrapped.notice.title' => 'C\'est l\'heure du bilan',
			'wrapped.notice.text' => ({required Object year}) => 'de votre année ${year}',
			'wrapped.notice.go' => 'C\'est parti !',
			'wrapped.settingsRow.title' => ({required Object year}) => 'Wrapped ${year}',
			'wrapped.settingsRow.description' => 'Votre année de radioamateur !',
			_ => null,
		};
	}
}
