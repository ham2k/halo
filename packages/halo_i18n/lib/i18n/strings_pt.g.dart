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
class TranslationsPt extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsPt({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.pt,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <pt>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsPt _root = this; // ignore: unused_field

	@override 
	TranslationsPt $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsPt(meta: meta ?? this.$meta);

	// Translations
	@override late final Translations$common$pt common = Translations$common$pt.internal(_root);
	@override late final Translations$onboarding$pt onboarding = Translations$onboarding$pt.internal(_root);
	@override late final Translations$startScreen$pt startScreen = Translations$startScreen$pt.internal(_root);
	@override late final Translations$testerOverlay$pt testerOverlay = Translations$testerOverlay$pt.internal(_root);
	@override late final Translations$extensionsPanel$pt extensionsPanel = Translations$extensionsPanel$pt.internal(_root);
	@override late final Translations$home$pt home = Translations$home$pt.internal(_root);
	@override late final Translations$chase$pt chase = Translations$chase$pt.internal(_root);
	@override late final Translations$dialogs$pt dialogs = Translations$dialogs$pt.internal(_root);
	@override late final Translations$operation$pt operation = Translations$operation$pt.internal(_root);
	@override late final Translations$map$pt map = Translations$map$pt.internal(_root);
	@override late final Translations$mapsView$pt mapsView = Translations$mapsView$pt.internal(_root);
	@override late final Translations$activitiesView$pt activitiesView = Translations$activitiesView$pt.internal(_root);
	@override late final Translations$loggingControls$pt loggingControls = Translations$loggingControls$pt.internal(_root);
	@override late final Translations$formChrome$pt formChrome = Translations$formChrome$pt.internal(_root);
	@override late final Translations$qsoEditForm$pt qsoEditForm = Translations$qsoEditForm$pt.internal(_root);
	@override late final Translations$qsoList$pt qsoList = Translations$qsoList$pt.internal(_root);
	@override late final Translations$loggingPanel$pt loggingPanel = Translations$loggingPanel$pt.internal(_root);
	@override late final Translations$fyi$pt fyi = Translations$fyi$pt.internal(_root);
	@override late final Translations$callInfo$pt callInfo = Translations$callInfo$pt.internal(_root);
	@override late final Translations$settings$pt settings = Translations$settings$pt.internal(_root);
	@override late final Translations$commands$pt commands = Translations$commands$pt.internal(_root);
	@override late final Translations$commandDialog$pt commandDialog = Translations$commandDialog$pt.internal(_root);
	@override late final Translations$sets$pt sets = Translations$sets$pt.internal(_root);
	@override late final Translations$themes$pt themes = Translations$themes$pt.internal(_root);
	@override late final Translations$keyboardShortcuts$pt keyboardShortcuts = Translations$keyboardShortcuts$pt.internal(_root);
	@override late final Translations$expiredBuild$pt expiredBuild = Translations$expiredBuild$pt.internal(_root);
	@override late final Translations$staleness$pt staleness = Translations$staleness$pt.internal(_root);
	@override late final Translations$spotting$pt spotting = Translations$spotting$pt.internal(_root);
	@override late final Translations$dataFiles$pt dataFiles = Translations$dataFiles$pt.internal(_root);
	@override late final Translations$updates$pt updates = Translations$updates$pt.internal(_root);
	@override late final Translations$extensionService$pt extensionService = Translations$extensionService$pt.internal(_root);
	@override late final Translations$gpsFollower$pt gpsFollower = Translations$gpsFollower$pt.internal(_root);
	@override late final Translations$operationLocationScreen$pt operationLocationScreen = Translations$operationLocationScreen$pt.internal(_root);
	@override late final Translations$versionLabel$pt versionLabel = Translations$versionLabel$pt.internal(_root);
	@override late final Translations$notices$pt notices = Translations$notices$pt.internal(_root);
	@override late final Translations$syncAccount$pt syncAccount = Translations$syncAccount$pt.internal(_root);
	@override late final Translations$deepLink$pt deepLink = Translations$deepLink$pt.internal(_root);
	@override late final Translations$confirmDevice$pt confirmDevice = Translations$confirmDevice$pt.internal(_root);
	@override late final Translations$switchAccounts$pt switchAccounts = Translations$switchAccounts$pt.internal(_root);
	@override late final Translations$qsonImport$pt qsonImport = Translations$qsonImport$pt.internal(_root);
	@override late final Translations$adifImport$pt adifImport = Translations$adifImport$pt.internal(_root);
	@override late final Translations$offline$pt offline = Translations$offline$pt.internal(_root);
	@override late final Translations$exportSettings$pt exportSettings = Translations$exportSettings$pt.internal(_root);
	@override late final Translations$templateEditor$pt templateEditor = Translations$templateEditor$pt.internal(_root);
	@override late final Translations$fileOpen$pt fileOpen = Translations$fileOpen$pt.internal(_root);
	@override late final Translations$sharedOperations$pt sharedOperations = Translations$sharedOperations$pt.internal(_root);
	@override late final Translations$diagInfo$pt diagInfo = Translations$diagInfo$pt.internal(_root);
	@override late final Translations$wrapped$pt wrapped = Translations$wrapped$pt.internal(_root);
}

// Path: common
class Translations$common$pt extends Translations$common$en {
	Translations$common$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get save => 'Guardar';
	@override String get ok => 'OK';
	@override String get cancel => 'Cancelar';
	@override String get delete => 'Eliminar';
	@override String get create => 'Criar';
	@override String get error => 'Erro';
	@override String get close => 'Fechar';
	@override String get done => 'Concluído';
	@override String get revert => 'Reverter';
	@override String get callsign => 'Indicativo';
	@override String get clear => 'Limpar';
	@override String get dismiss => 'Dispensar';
	@override String get copyDetails => 'Copiar detalhes';
	@override String get expand => 'Expandir';
	@override String get collapse => 'Recolher';
	@override late final Translations$common$list$pt list = Translations$common$list$pt.internal(_root);
}

// Path: onboarding
class Translations$onboarding$pt extends Translations$onboarding$en {
	Translations$onboarding$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get welcomeHeading => 'Bem-vindo ao Ham2K Power Logger!';
	@override String get welcomeBody => 'Temos algumas perguntas para nos ajudar a responder melhor às suas necessidades.';
	@override String get skip => 'Saltar';
	@override String get kContinue => 'Continuar';
	@override String get back => 'Voltar';
	@override String get next => 'Seguinte';
	@override String get done => 'Concluído';
	@override String get callsignTitle => 'Qual é o seu indicativo?';
	@override String get callsignBody => 'Precisa de uma licença de radioamador para que esta app lhe seja útil';
	@override String get callsignLabel => 'Indicativo do Operador';
	@override String get alreadyHaveAccount => 'Já tem uma conta?';
	@override String get foundSiblingTitle => 'Vincular uma conta existente?';
	@override String foundSiblingBody({required Object app}) => 'Encontrámos ${app} neste dispositivo. Vincule esta app à mesma conta e o seu indicativo e os seus registos passam para cá.';
	@override String get foundPoloBody => 'Encontrámos uma versão mais antiga do Ham2K Portable Logger neste dispositivo. Vincule esta app à mesma conta e o seu indicativo e os seus registos passam para cá.';
	@override String get foundSiblingsBody => 'Encontrámos outras apps Ham2K neste dispositivo. Vincule esta app a uma das contas dessas apps e o seu indicativo e os seus registos passam para cá.';
	@override String linkWithApp({required Object app}) => 'Vincular a ${app}';
	@override String get linkWithPolo => 'Vincular à conta da versão mais antiga';
	@override String get setUpFresh => 'Configurar de raiz';
	@override String get activitiesTitle => 'Atividades Favoritas';
	@override String get activitiesBody => 'Tem interesse em algum destes programas de ativação populares?';
	@override String get activitiesFooter => '(Pode encontrar mais opções nas Configurações)';
	@override String get activityPota => 'Parks On The Air';
	@override String get activitySota => 'Summits On The Air';
	@override String get activityWwff => 'World Wide Flora & Fauna';
	@override String get syncTitle => 'Sincronização na Nuvem';
	@override String get syncBody => 'O Ham2K Log Filer mantém um backup dos seus registos na nuvem e sincroniza-os entre todos os dispositivos onde usa apps Ham2K.';
	@override String get syncPricing => 'É gratuito! Mas uma subscrição paga torna-o mais rápido.';
	@override String get syncLabel => 'Ativar Sincronização na Nuvem';
	@override String get syncOffWarning => 'AVISO: isto aumenta as hipóteses de perder dados de operação, por exemplo se o seu dispositivo avariar ou se perder.';
	@override String get notNow => 'Agora Não';
	@override String get consentTitle => 'Dados e Privacidade';
	@override String get consentUsageBody => 'Para nos ajudar a melhorar a app, gostaríamos de recolher dados de desempenho, falhas e uso da app.';
	@override String get consentUsageLabel => 'Partilhar dados de uso da app';
	@override String get consentOperationBody => 'Algumas funcionalidades podem implicar a partilha dos seus dados de operação com outros utilizadores. Pode desativar esta partilha a qualquer momento.';
	@override String get consentOperationLabel => 'Partilhar Dados de Operação';
	@override String get finishingSetupTitle => 'A concluir a configuração…';
	@override String get finishingSetup => 'A descarregar dados de referência…';
}

// Path: startScreen
class Translations$startScreen$pt extends Translations$startScreen$en {
	Translations$startScreen$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get credits => 'por KI2D e amigos';
}

// Path: testerOverlay
class Translations$testerOverlay$pt extends Translations$testerOverlay$en {
	Translations$testerOverlay$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get tape => 'CUIDADO: EM CONSTRUÇÃO';
	@override String get warningTitle => 'Esta app é um trabalho em curso';
	@override String get warningBody => 'A maioria das funcionalidades tem piso irregular e há perigo de tropeçar por todo o lado. Por favor, verifique regularmente se há atualizações.';
	@override String whatsNew({required Object build}) => 'Novidades na build ${build}';
	@override String get thanks => 'Obrigado por pôr o seu registo em risco para nos ajudar a melhorar esta app!';
}

// Path: extensionsPanel
class Translations$extensionsPanel$pt extends Translations$extensionsPanel$en {
	Translations$extensionsPanel$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get categoryActivity => 'Atividades';
	@override String get categoryAward => 'Prémios';
	@override String get categoryContest => 'Concursos';
	@override String get categoryLookup => 'Consultas de Indicativo';
	@override String get categorySpots => 'Fontes de Spot';
	@override String get categoryDashboard => 'Painéis do Dashboard';
	@override String get categoryIntegration => 'Integrações';
	@override String get categoryOther => 'Outras Extensões';
	@override String get searchHint => 'Procurar extensões';
	@override String get applying => 'A ativar as alterações das extensões, isto pode demorar um pouco…';
	@override String get noMatches => 'Nenhuma extensão corresponde ao que procura';
	@override String get installFromFile => 'Instalar a partir de um ficheiro…';
	@override String installVersion({required Object version}) => 'Versão ${version}';
	@override String screenshotLabel({required Object n, required Object count}) => 'Captura de ecrã ${n} de ${count}';
	@override String get aboutSection => 'Sobre esta extensão';
	@override String moreScreenshots({required Object count}) => '+${count}';
	@override String get previousScreenshot => 'Captura de ecrã anterior';
	@override String get nextScreenshot => 'Captura de ecrã seguinte';
	@override String get screenshotUnavailable => 'Captura de ecrã indisponível';
	@override String get canReach => 'Esta extensão pode contactar';
	@override String canHoldConnection({required Object host}) => '${host}, através de uma ligação permanente';
	@override String get canHoldLocalConnection => 'Dispositivos na sua rede local, através de uma ligação permanente';
	@override String canHearProgram({required Object program}) => '${program} na sua rede local, para escutar o que envia';
	@override String canSendProgram({required Object program}) => '${program} na sua rede local, para lhe enviar mensagens';
	@override String canHearAndSendProgram({required Object program}) => '${program} na sua rede local, para escutar o que envia e para lhe enviar mensagens';
	@override String get canUseLocation => 'A sua localização';
	@override String get canReadRadio => 'O seu rádio, comutadores de antenas e rotores, para ler as respetivas configurações';
	@override String get canControlRadio => 'O seu rádio, comutadores de antenas e rotores, para os controlar e para transmitir — sintonia, potência, CW, memórias de voz, PTT, antenas e direções';
	@override String get canCommandRadioRaw => 'O seu rádio, para lhe enviar qualquer comando no protocolo próprio dele — incluindo os que transmitem ou alteram as configurações do rádio';
	@override String get canReadCluster => 'O cluster DX, com sessão iniciada com o seu indicativo, para ler o que ele envia';
	@override String get canSpotCluster => 'O cluster DX, com sessão iniciada com o seu indicativo, para publicar spots em seu nome';
	@override String get canCommandCluster => 'O cluster DX, com sessão iniciada com o seu indicativo, para lhe enviar qualquer comando em seu nome';
	@override String get canSetUserAgent => 'Identificar-se perante os servidores com o nome da própria extensão';
	@override String get canChangeSettings => 'As suas configurações, para alterar qualquer uma delas, através dos comandos da extensão ou por iniciativa própria; através dos comandos, também o modo de desenvolvedor e as experiências';
	@override String get canControlLayouts => 'Os seus esquemas, para mudar entre eles, trazer um painel para a frente e adicionar esquemas próprios';
	@override String get canControlTheme => 'As cores da app, para as alterar, sobrepondo-as às suas, numa vista, num esquema ou num painel, enquanto estiver em execução';
	@override String get canDownloadAnyUrl => 'Ficheiros de dados de qualquer endereço web, como um que lhe indique';
	@override String get canChangeDraft => 'O contacto que está a registar, para alterar qualquer um dos seus campos, incluindo o indicativo, enquanto tecla';
	@override String get canCapture => 'Os seus QSOs capturados, para adicionar contactos registados por outros programas, que se juntam à operação que os recebe, e para os alterar ou eliminar tal como esses programas fazem';
	@override String get noCapabilities => 'Não pede nada fora da app.';
	@override String get sandboxNote => 'As extensões são executadas em isolamento: sem acesso aos seus ficheiros e sem rede além do que está aqui indicado.';
	@override String get installAction => 'Instalar';
	@override String get updateAction => 'Atualizar';
	@override String get installFailed => 'Não foi possível instalar essa extensão';
	@override String get uninstallAction => 'Remover';
	@override String uninstallTitle({required Object name}) => 'Remover ${name}?';
	@override String get uninstallBody => 'Esta extensão e as respetivas configurações serão removidas. Os seus registos ficarão intactos.';
	@override String installedMessage({required Object name}) => '${name} instalada';
	@override String get installDownloading => 'A descarregar…';
	@override String get installWaiting => 'A aguardar a instalação…';
	@override String get installInstalling => 'A instalar…';
	@override String get installAwaitingApproval => 'A aguardar a sua aprovação…';
	@override String installAlreadyRunning({required Object name}) => '${name} já está a ser instalada.';
	@override String updatedTo({required Object version}) => 'Atualizada para ${version}';
	@override String installIncomplete({required Object name}) => 'A instalação de ${name} não terminou. Pode ser necessário instalá-la novamente.';
	@override String uninstallFailed({required Object name}) => 'Não foi possível remover ${name}';
	@override String installedFrom({required Object source}) => 'Descarregada de ${source}';
	@override String secretsTitle({required Object name}) => 'Logins guardados para ${name}';
	@override String secretsQuestion({required Object name, required Object source, required Object installedSource}) => 'Está a instalar ${name} (origem: ${source}), mas a versão que tem veio de outra origem (${installedSource}). Deseja dar-lhe acesso aos logins e palavras-passe que guardou para essa versão?';
	@override String get secretsAllow => 'Permitir';
	@override String get secretsRemove => 'Removê-los';
	@override String get sourceHam2k => 'o catálogo do Ham2K';
	@override String get sourceFile => 'um ficheiro';
	@override String secretsNotRemoved({required Object name}) => 'Não foi possível remover todos os logins guardados para ${name}, por isso não foi instalada. A versão que tem não foi alterada.';
	@override String secretsNotCarried({required Object name}) => 'Não foi possível copiar todos os logins guardados para ${name}, por isso não foi instalada. A extensão que ela substitui não foi alterada.';
	@override String installSourceUnknown({required Object name}) => 'Não foi possível determinar de onde veio a versão instalada de ${name}, por isso não foi atualizada.';
	@override String downloadFailed({required Object source, required Object status}) => '${source} respondeu ${status} para essa extensão.';
	@override String get downloadTooLarge => 'O ficheiro descarregado é demasiado grande para ser uma extensão.';
	@override String get downloadNotSecure => 'Ao descarregar, o pedido foi redirecionado para um local inseguro.';
	@override String get catalogLoading => 'A carregar o catálogo…';
	@override String get catalogUnreachable => 'Catálogo inacessível';
	@override String get builtIn => 'Integrada';
	@override String get updateAvailableBadge => 'Atualização disponível';
	@override String get updatesAvailableTitle => 'Atualizações de extensões';
	@override String updateAvailableFor({required Object name}) => 'Há uma atualização disponível para ${name}.';
	@override String updatesAvailable({required Object names, required Object count}) => '${names} e mais ${count} precisam de ser atualizadas.';
	@override String updatesAvailableFor({required Object names}) => '${names} precisam de ser atualizadas.';
	@override String get pendingUpdatesSection => 'Atualizações Pendentes';
	@override String get updateAllAction => 'Atualizar todas';
	@override String get updatesUnderWay => 'Essas atualizações já estão em curso.';
	@override String get updatesNothingLeft => 'As suas extensões estão atualizadas.';
	@override String get updatesNoticeAction => 'Mais informações';
	@override String updateAllTitle({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Atualizar ${count} extensão?',
		other: 'Atualizar ${count} extensões?',
	);
	@override String get upgradeDoneTitle => 'As suas extensões estão prontas';
	@override String get upgradeDoneBody => 'Passam agora a vir do catálogo de extensões do Ham2K, por isso podem ser atualizadas sem esperar por uma nova versão da app.';
	@override String upgradeDoneUnserved({required Object names}) => 'Não atualizadas: ${names}.';
	@override String upgradeDoneRefused({required Object names}) => 'Não foi possível executar: ${names}.';
	@override String get upgradeDoneRefusedHint => 'Continuam instaladas e assinaladas em Configurações › Extensões — atualizá-las aí irá trazê-las de volta.';
	@override String get upgradeDoneUnservedHint => 'O catálogo não tem substituto direto para estas, por isso procure lá extensões que cubram o que usava.';
	@override String get retiredQp => 'QSO Parties';
	@override String get retiredStateparks => 'Eventos de Parques Estaduais';
	@override String upgradeDoneMissing({required Object count}) => '${count} das suas extensões ainda não chegaram. Serão descarregadas na próxima vez que for possível contactar o catálogo de extensões.';
	@override String get runtimeDeadBody => 'As suas extensões não arrancaram. Reiniciar a app deve trazê-las de volta.';
	@override String get refusedTitle => 'Não foi possível executar algumas extensões';
	@override String get upgradeBusyTitle => 'Ainda a configurar';
	@override String get upgradeRuntimeDeadTitle => 'As suas extensões não estão em execução';
	@override String get restoreTitle => 'Faltam algumas das suas extensões';
	@override String get restoreBody => 'Estas extensões que instalou não estão neste dispositivo. Podemos descarregá-las novamente do catálogo de extensões do Ham2K:';
	@override String get restoreFromFile => 'Instaladas a partir de um ficheiro. Instale-as novamente a partir dos respetivos ficheiros, ou esqueça-as:';
	@override String get restoreOtherCatalog => 'Instaladas a partir de outro catálogo de extensões, por isso não estão disponíveis aqui:';
	@override String get restoreForget => 'Esquecer';
	@override String get restoreInstall => 'Instalar';
	@override String get restoreLater => 'Mais tarde';
	@override String get restoreInstalling => 'A instalar as suas extensões…';
	@override String get restoreDoneTitle => 'As suas extensões estão de volta';
	@override String restoreDoneBody({required Object names}) => 'Instaladas novamente: ${names}.';
	@override String get restorePartialTitle => 'Não foi possível instalar algumas extensões';
	@override String restoreFailed({required Object names}) => 'Não foi possível instalar: ${names}. Voltaremos a propô-las na próxima vez que abrir a app.';
	@override String get restoreBusyBody => 'A app ainda está a configurar as suas extensões. Voltaremos a propor estas na próxima vez que abrir a app.';
	@override String get restoreRuntimeDeadBody => 'Instalámo-las novamente, mas as suas extensões não arrancaram. Reiniciar a app deve trazê-las de volta.';
	@override String revokedTitle({required Object name}) => '${name} foi retirada';
	@override String get revokedBody => 'O catálogo retirou esta versão, por isso foi desativada.';
	@override String forceDisabledTitle({required Object name}) => '${name} foi desativada';
	@override String get forceDisabledBody => 'O Ham2K desativou esta extensão por agora.';
	@override String replacedTitle({required Object name}) => '${name} foi substituída';
	@override String replacedBody({required Object replacement}) => '${replacement} toma o seu lugar. Pode fazer a mudança em Extensões.';
	@override String replacedBy({required Object name}) => 'Substituída por ${name}';
	@override String replacedByInstalled({required Object name}) => 'Substituída por ${name}, que já tem';
	@override String get replaceAction => 'Substituir';
	@override String replaceInstalledBody({required Object replacement}) => 'As configurações dela passam para ${replacement}, que já tem. Os seus registos ficarão intactos.';
	@override String get downloadHashMismatch => 'O ficheiro descarregado não é a extensão que o catálogo descreveu.';
	@override String catalogVersionUnknown({required Object version, required Object key}) => 'O catálogo não tem a versão ${version} de ${key}.';
	@override String get catalogLinkUnknown => 'Esse link do catálogo não indica uma versão de extensão.';
	@override String catalogNoRelease({required Object key}) => 'O catálogo não tem nenhuma versão de ${key} nesse canal.';
	@override String get installFromLink => 'Instalar a partir de link';
	@override String get unstableReleaseWarning => 'Esta é uma versão instável, que o seu autor ainda não deu por concluída. Pode comportar-se mal e continuará a receber atualizações instáveis.';
	@override String get assistantWarning => 'Isto é um assistente: observa tudo o que faz enquanto opera e age em função disso sem que lho peçam. Os assistentes têm acesso direto às configurações da app, podem controlar os seus esquemas e podem interrompê-lo durante uma operação. Instale um apenas se vier de uma fonte em que confie realmente.';
	@override String get bleedingReleaseWarning => 'Esta é uma versão de vanguarda: trabalho em curso que pode falhar ou perder as respetivas configurações. Continuará a receber atualizações de vanguarda.';
	@override String get channelUnstable => 'Instável';
	@override String get channelBleeding => 'Vanguarda';
	@override String get followsUnstable => 'Recebe versões instáveis e estáveis';
	@override String get followsBleeding => 'Recebe versões de vanguarda, instáveis e estáveis';
	@override String get followStableAction => 'Seguir apenas versões estáveis';
	@override String get revokedBadge => 'Revogada';
	@override String get forceDisabledBadge => 'Desativada pelo Ham2K';
	@override String get refusedBadge => 'Não carregou';
	@override String get downloadNotHttps => 'A ligação para descarregar essa extensão não é segura.';
	@override String downloadUnreachable({required Object source}) => 'Não foi possível contactar ${source} para essa extensão.';
	@override String get detailsAction => 'Detalhes';
	@override String get installedFromFile => 'Instalada a partir de um ficheiro';
	@override String get detailsWhatItDoes => 'Fornece suporte para';
	@override String get installedPreloaded => 'Pré-instalada';
	@override String get hookAccount => 'Login na conta';
	@override String get hookCallNotes => 'Notas sobre o indicativo';
	@override String get hookDataFile => 'Dados offline';
	@override String get hookExport => 'Exportação';
	@override String get hookLookup => 'Consultas de indicativo';
	@override String get hookScoring => 'Pontuação';
	@override String get hookSpots => 'Spots';
	@override String hookHunting({required Object program}) => 'Caça ${program}';
	@override String hookActivating({required Object program}) => 'Ativação ${program}';
	@override String get suggestedSection => 'Sugeridas';
	@override String moreAvailableSection({required Object count}) => 'Mais disponíveis (${count})';
}

// Path: home
class Translations$home$pt extends Translations$home$en {
	Translations$home$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get newOperation => 'Nova operação';
	@override String get stationCallsign => 'Indicativo da estação';
	@override String get titleOptional => 'Título (opcional)';
	@override String get emptyList => 'Ainda não há operações. Crie uma para começar a registar.';
	@override String get quickLookup => 'Consulta Rápida';
	@override late final Translations$home$nav$pt nav = Translations$home$nav$pt.internal(_root);
	@override late final Translations$home$panels$pt panels = Translations$home$panels$pt.internal(_root);
	@override String get toggleNav => 'Mostrar ou ocultar as etiquetas de navegação';
	@override late final Translations$home$logs$pt logs = Translations$home$logs$pt.internal(_root);
}

// Path: chase
class Translations$chase$pt extends Translations$chase$en {
	Translations$chase$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get operatorPrefix => 'op';
	@override String get chasing => 'a caçar';
	@override String goalsTwo({required Object first, required Object second}) => '${first} e ${second}';
	@override String goalsMore({required Object first, required Object second}) => '${first}, ${second} e mais';
	@override late final Translations$chase$station$pt station = Translations$chase$station$pt.internal(_root);
	@override late final Translations$chase$periodInline$pt periodInline = Translations$chase$periodInline$pt.internal(_root);
	@override late final Translations$chase$periodStats$pt periodStats = Translations$chase$periodStats$pt.internal(_root);
	@override late final Translations$chase$period$pt period = Translations$chase$period$pt.internal(_root);
	@override late final Translations$chase$goals$pt goals = Translations$chase$goals$pt.internal(_root);
	@override late final Translations$chase$panels$pt panels = Translations$chase$panels$pt.internal(_root);
	@override late final Translations$chase$claims$pt claims = Translations$chase$claims$pt.internal(_root);
	@override late final Translations$chase$notice$pt notice = Translations$chase$notice$pt.internal(_root);
	@override late final Translations$chase$alerts$pt alerts = Translations$chase$alerts$pt.internal(_root);
	@override String get checklists => 'Progresso da Caça';
	@override late final Translations$chase$imports$pt imports = Translations$chase$imports$pt.internal(_root);
}

// Path: dialogs
class Translations$dialogs$pt extends Translations$dialogs$en {
	Translations$dialogs$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get operationDetails => 'Detalhes da operação';
	@override String get activities => 'Atividades';
	@override String get stationCallsign => 'Indicativo da Estação';
	@override String get advanced => 'Avançado';
	@override String get operatingPosition => 'Posição de Operação (multiestação)';
	@override String get stationOwnerCall => 'Indicativo do Proprietário da Estação';
	@override String get assistance => 'Assistência';
	@override String get assistanceDescription => 'Usar serviços de spotting e outras fontes de informação';
	@override String get selfSpotting => 'Self-spotting';
	@override String get selfSpottingDescription => 'Permitir funcionalidades que divulgam informações sobre a sua própria frequência';
	@override String disabledByRules({required Object rules}) => 'Desativado para cumprir as regras de ${rules}';
	@override late final Translations$dialogs$lookupDespiteAssistance$pt lookupDespiteAssistance = Translations$dialogs$lookupDespiteAssistance$pt.internal(_root);
	@override String get notes => 'Notas';
	@override String get deleteOperationTitle => 'Eliminar Operação';
	@override String get purgeTestsTitle => 'Purgar Operações de Teste';
	@override String get purgeTestsBody => 'Isto elimina permanentemente estas Operações de Teste e os respetivos QSOs. Não pode ser desfeito.';
	@override String purgeTestsLooseQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Mais ${count} contacto de teste que não pertence a nenhuma operação.',
		other: 'Mais ${count} contactos de teste que não pertencem a nenhuma operação.',
	);
	@override String get purgeTestsAction => 'Purgar';
	@override String get syncAllTitle => 'Substituir o registo deste dispositivo?';
	@override String syncAllBody({required Object qsos}) => 'O SYNCALL faz o backup de ${qsos} e limpa-os deste dispositivo, e depois descarrega novamente o registo da conta a partir do servidor. O backup fica na base de dados deste dispositivo.';
	@override String syncAllUnsynced({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} QSO ainda não foi sincronizado — o servidor nunca o recebeu, e NÃO voltará.',
		other: '${n} QSOs ainda não foram sincronizados — o servidor nunca os recebeu, e NÃO voltarão.',
	);
	@override String get syncAllAction => 'Eliminar e Ressincronizar';
	@override String get receivedPurgesTitle => 'Operações de Teste Removidas Noutro Local';
	@override String get receivedPurgesBody => 'Estas foram eliminadas como Operações de Teste noutro dispositivo. Removê-las também aqui? Isto elimina-as permanentemente, bem como os respetivos QSOs, e não pode ser desfeito.';
	@override String get receivedPurgesAction => 'Remover';
	@override late final Translations$dialogs$callChange$pt callChange = Translations$dialogs$callChange$pt.internal(_root);
}

// Path: operation
class Translations$operation$pt extends Translations$operation$en {
	Translations$operation$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get deletedReadOnly => 'Esta operação está eliminada. Recupere-a para registar ou fazer alterações.';
	@override late final Translations$operation$tabs$pt tabs = Translations$operation$tabs$pt.internal(_root);
	@override late final Translations$operation$positions$pt positions = Translations$operation$positions$pt.internal(_root);
	@override String get deleteOperation => 'Eliminar operação';
	@override String get loggingControlsStale => 'Os campos da atividade podem estar desatualizados — reabra a operação para os atualizar';
	@override String get scoringQsos => 'A pontuar QSOs';
	@override String get vfoKeysNoFrequency => 'Sem frequência de partida para sintonizar — tecle uma, ou ligue um rádio';
	@override String get spotKeysNoneUp => 'Não há mais spots acima na banda';
	@override String get spotKeysNoneDown => 'Não há mais spots abaixo na banda';
	@override String get spotKeysNoMultUp => 'Não há mais multiplicadores novos acima na banda';
	@override String get spotKeysNoMultDown => 'Não há mais multiplicadores novos abaixo na banda';
	@override String get spotKeysWrappedUp => 'Deu a volta para o fundo da banda';
	@override String get spotKeysWrappedDown => 'Deu a volta para o topo da banda';
	@override String get generalOperation => 'Operação Geral';
	@override late final Translations$operation$lifecycle$pt lifecycle = Translations$operation$lifecycle$pt.internal(_root);
	@override String titleFor({required Object value}) => 'para ${value}';
	@override String titleAt({required Object value}) => 'em ${value}';
	@override String segmentNow({required Object description}) => 'Agora ${description}';
	@override String get testOperationSuffix => 'Teste';
	@override late final Translations$operation$menu$pt menu = Translations$operation$menu$pt.internal(_root);
	@override late final Translations$operation$layout$pt layout = Translations$operation$layout$pt.internal(_root);
	@override late final Translations$operation$export$pt export = Translations$operation$export$pt.internal(_root);
	@override late final Translations$operation$spots$pt spots = Translations$operation$spots$pt.internal(_root);
	@override late final Translations$operation$import$pt import = Translations$operation$import$pt.internal(_root);
}

// Path: map
class Translations$map$pt extends Translations$map$en {
	Translations$map$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override late final Translations$map$outlineIssue$pt outlineIssue = Translations$map$outlineIssue$pt.internal(_root);
	@override String get outlinesDisclaimer => 'Os contornos são apenas para referência. Faça a sua própria pesquisa!';
	@override String outlinesCredit({required Object sources}) => 'Contornos: ${sources}';
	@override String boundariesCredit({required Object sources}) => 'Limites: ${sources}';
	@override String facilitiesCredit({required Object sources}) => 'Instalações: ${sources}';
	@override String get fullCredits => 'Créditos completos dos dados';
	@override String get fewerCredits => 'Menos créditos';
	@override String get emptyState => 'Ainda não há localizações de QSOs.\nOs QSOs com grid, estado ou país aparecem aqui.';
	@override String get unavailable => 'O mapa não está disponível neste momento.';
	@override String qthPopupTitle({required Object grid}) => 'QTH: ${grid}';
	@override String distanceKm({required Object distance}) => '${distance} km';
	@override String distanceMiles({required Object distance}) => '${distance} mi';
	@override String get flat => 'Plano';
	@override String get globe => 'Globo';
	@override String get zoomIn => 'Aproximar';
	@override String get zoomOut => 'Afastar';
	@override String get resetNorth => 'Repor norte para cima';
	@override late final Translations$map$postcard$pt postcard = Translations$map$postcard$pt.internal(_root);
}

// Path: mapsView
class Translations$mapsView$pt extends Translations$mapsView$en {
	Translations$mapsView$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mapas';
	@override String get searchHint => 'Procurar parques, cumes e mais';
	@override String get activities => 'Atividades';
	@override String get layers => 'Camadas';
	@override String get baseMap => 'Mapa base';
	@override String get satellite => 'Satélite (Esri)';
	@override String get facilities => 'Instalações dos parques';
	@override String get boundaries => 'Limites';
	@override String get currentLocation => 'Localização atual';
	@override String noMatches({required Object text}) => 'Nada corresponde a “${text}”';
	@override String picksAt({required num count, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} Referência em ${where}',
		other: '${count} Referências em ${where}',
	);
	@override String get startOperation => 'Iniciar uma operação com estas referências';
}

// Path: activitiesView
class Translations$activitiesView$pt extends Translations$activitiesView$en {
	Translations$activitiesView$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Atividades';
	@override String get activitiesCountZero => 'Nenhuma Atividade Selecionada';
	@override String get activitiesCountOne => '1 Atividade';
	@override String activitiesCountOther({required Object count}) => '${count} Atividades';
	@override String get empty => 'Ainda não há atividades — use Sugestões e Procura abaixo para adicionar uma';
	@override String get removeActivity => 'Remover';
	@override String openReferenceLink({required Object name}) => 'Abrir ${name}';
	@override String get editActivity => 'Editar atividade';
	@override String get chooseLocation => 'Escolha em qual das localizações se encontra';
	@override String changeLocation({required Object location}) => 'Em ${location}. Alterar localização';
	@override String pickedLocation({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${location} (de ${count} localização)',
		other: '${location} (de ${count} localizações)',
	);
	@override String get manageExtensions => 'Gerir Extensões';
	@override String get manage => 'Gerir';
	@override String activitiesTitle1({required Object first}) => 'Tipos de Atividade: ${first}';
	@override String activitiesTitle2({required Object first, required Object second}) => 'Tipos de Atividade: ${first} e ${second}';
	@override String activitiesTitleMore({required Object first, required Object second, required Object more}) => 'Tipos de Atividade: ${first}, ${second} e mais ${more}';
	@override String get reference => 'Referência';
	@override String get invalidReference => 'Inválida';
	@override String get duplicateReference => 'Já adicionada';
	@override late final Translations$activitiesView$gpsOrReference$pt gpsOrReference = Translations$activitiesView$gpsOrReference$pt.internal(_root);
	@override String get searchHint => 'Procurar por nome, referência ou qualquer outra coisa…';
	@override String get noSuggestions => 'Nenhuma correspondência';
	@override String get noSuggestionsHint => 'Procure acima pelo nome ou número da referência';
	@override String get noSuggestionsExample => '(por exemplo \'trilho\' ou \'4556\')';
	@override String get allOptions => 'Tipos de Atividade';
	@override String get determiningLocation => 'A determinar a localização atual…\nA aguardar o GPS para encontrar referências nas proximidades';
	@override String get locationUnavailableTitle => 'Dados de localização indisponíveis';
	@override String get locationDeniedTitle => 'Permissão de localização negada';
	@override String get locationBlockedTitle => 'Permissão de localização bloqueada';
	@override String get noNearbyReason => 'Não é possível determinar referências nas proximidades';
	@override String locationManualHint({required Object icon}) => 'Toque em ${icon} para inserir a sua localização manualmente,\nou simplesmente procure referências pelo nome';
	@override String get locationGrantAction => 'Permitir acesso à localização';
	@override String get locationSettingsAction => 'Abrir Definições';
	@override String get locationSettingsUnavailable => 'Permita o acesso à localização nas definições do sistema';
	@override String get locationGrantRefused => 'Continua sem localização — o sistema voltou a recusar';
	@override String get searchUnavailableTitle => 'Procura de atividades indisponível';
	@override String get searchUnavailableReason => 'Uma extensão de atividade não conseguiu responder à procura. Tente novamente daqui a pouco.';
	@override String get emptySheet => 'Use as sugestões e a procura abaixo para adicionar uma';
	@override String get exports => 'Exportações';
	@override String get exportLogs => 'Exportar Registos';
	@override String get tools => 'Ferramentas';
	@override String get toolsTitle => 'Ferramentas da Operação';
	@override String get operationDetails => 'Detalhes da Operação';
	@override String get share => 'Partilhar';
	@override String get shareOperation => 'Partilhar Operação…';
	@override String get sharingOperation => 'A partilhar…';
	@override String get sharedOperation => 'Operação Partilhada';
	@override String get operatorTitle => 'Operador';
	@override String get joinCode => 'Código de Adesão';
	@override String get joinCodeHint => 'Outras pessoas podem aderir a esta operação com este código';
	@override String get joinCodeNotSynced => 'Ainda não sincronizado';
	@override String get joinCodeWaiting => 'O código chega assim que este dispositivo sincronizar.';
	@override String get newJoinCode => 'Novo Código';
	@override String get copyJoinCode => 'Copiar código';
	@override String get copiedJoinCode => 'Código de adesão copiado';
	@override String get sharingAutoAdmit => 'Aceitar todos os novos pedidos como “observador”';
	@override String get sharingAutoAdmitOn => 'Qualquer pessoa com o código de adesão é adicionada como “observador”, sem perguntar';
	@override String get sharingAutoAdmitOff => 'Cada membro tem de ser aprovado manualmente';
	@override String get shareFailed => 'Não foi possível partilhar esta operação';
	@override String get sharingRequests => 'Pedidos';
	@override String get sharingMembers => 'Membros';
	@override String get sharingRemoved => 'Removidos';
	@override String sharingDevice({required Object id}) => 'Dispositivo #${id}';
	@override String sharingDeviceNamed({required Object id, required Object name}) => 'Dispositivo #${id} - ${name}';
	@override String get sharingViewer => 'Observador';
	@override String get sharingLogger => 'Registador';
	@override String get sharingEditor => 'Editor';
	@override String get sharingManager => 'Gestor';
	@override String get sharingDecline => 'Recusar';
	@override String get sharingRemove => 'Remover';
	@override String get sharingLetBackIn => 'Readmitir';
	@override String get sharingRefusedTitle => 'Membro não alterado';
	@override String get sharingRefusedText => 'Outra decisão sobre este membro chegou primeiro.';
	@override String get archive => 'Arquivar';
	@override String get deleteOperation => 'Eliminar Operação';
	@override String get undeleteOperation => 'Recuperar Operação Eliminada';
	@override String get alreadySelected => 'Já selecionada';
	@override String get selected => 'Selecionada';
	@override String pickPosition({required Object index, required Object count}) => '${index} de ${count}';
	@override String get previousPick => 'Correspondência anterior';
	@override String get nextPick => 'Correspondência seguinte';
	@override String get retiredReference => 'Retirada';
	@override String enableExtension({required Object name}) => 'Ativar ${name}';
	@override String get enableExtensionHint => 'Esta extensão corresponde à sua procura, mas não está ativada';
	@override String get enableExtensionForRefHint => 'Esta extensão trata de uma das referências desta operação, mas não está ativada';
	@override String extensionNotRunning({required Object name}) => '${name} não está em execução';
	@override String get extensionNotRunningHint => 'Esta extensão foi desativada; abra as Configurações de Extensões para mais informações';
	@override String installExtension({required Object name}) => 'Instalar ${name}';
	@override String get installExtensionHint => 'Esta extensão corresponde à sua procura, mas não está instalada';
	@override String get onlyCatalogMatches => 'Nenhuma correspondência\nAlgumas extensões do catálogo podem ter resultados.\nInstale-as em Tipos de Atividade abaixo.';
	@override String get setupUnavailable => 'Não foi possível carregar a configuração desta atividade — tente novamente a partir de Gerir';
	@override String get controlsUnavailableTitle => 'Controlos da atividade indisponíveis';
	@override String get controlsUnavailableReason => 'As suas referências estão seguras, mas não é possível editá-las neste momento.';
	@override String get controlsUnavailableRetry => 'Tentar novamente';
	@override String get onlyDisabledMatches => 'Nenhuma correspondência\nAlgumas extensões disponíveis podem ter resultados.\nAtive-as em Tipos de Atividade abaixo.';
	@override String get onlyNotRunningMatches => 'Nenhuma correspondência\nAlgumas extensões que podem ter resultados não estão em execução.\nVeja Tipos de Atividade abaixo.';
	@override String get mapToggle => 'Mapa';
	@override String get searchToggle => 'Procura';
	@override String get addToOperation => 'Adicionar à Operação';
	@override String get addToOperationShort => 'Adicionar à Op.';
	@override String get mapEmptyState => 'Sem resultados para mostrar no mapa';
	@override String get mapEmptyStateHint => 'Volte à lista, ou procure outra coisa';
	@override String get integrations => 'Integrações';
}

// Path: loggingControls
class Translations$loggingControls$pt extends Translations$loggingControls$en {
	Translations$loggingControls$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get timeUtc => 'Hora (UTC)';
	@override String get timeInvalid => 'Não é uma hora: tecle-a como 0802 ou 08:02';
	@override String get dateInvalid => 'Não é uma data: tecle-a como 2026-12-12 ou 20261212';
	@override String get date => 'Data';
	@override String get now => 'Agora';
	@override String get manualTimeSettings => 'Hora Manual';
	@override String get manualTimeIncrement => 'Incremento por QSO';
	@override String get manualTimeIncrementNone => 'Nenhum';
	@override String manualTimeIncrementMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} minuto',
		other: '${count} minutos',
	);
	@override String get frequency => 'Frequência';
	@override String get mode => 'Modo';
	@override String get theirCall => 'Indicativo';
	@override String get noteField => 'Nota';
	@override String get todoField => 'Tarefa';
	@override String get sent => 'Enviado';
	@override String get rcvd => 'Recebido';
	@override String get more => 'Mais';
	@override String get revert => 'Reverter';
	@override String get undoDelete => 'Desfazer eliminação';
	@override String get restore => 'Restaurar';
	@override String get wipe => 'Limpar';
	@override String get undo => 'Desfazer';
	@override String get pendingDeleteTapWarning => 'Toque no caixote do lixo mais uma vez para eliminar este QSO';
	@override String get pendingDeleteClickWarning => 'Clique no caixote do lixo mais uma vez para eliminar este QSO';
	@override String get deletedQsoWarning => 'QSO Eliminado';
	@override String pendingDeleteEventTapWarning({required Object kind}) => 'Toque no caixote do lixo mais uma vez para eliminar: ${kind}';
	@override String pendingDeleteEventClickWarning({required Object kind}) => 'Clique no caixote do lixo mais uma vez para eliminar: ${kind}';
	@override String deletedEventWarning({required Object kind}) => 'Eliminado: ${kind}';
	@override String get timeControl => 'Hora';
	@override String get radioControl => 'Rádio';
	@override String get powerControl => 'Potência';
	@override String get notesControl => 'Notas';
	@override String get operatorControl => 'Operador';
	@override String get operatorField => 'Operador';
	@override String stationCallsOnAir({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} indicativo',
		other: '${count} indicativos',
	);
	@override String get editStationCalls => 'Editar lista';
	@override String get stationCallsTitle => 'Indicativos da Estação';
	@override String get stationCallsHint => 'Os indicativos adicionados aqui contam a partir do próximo contacto. Um indicativo removido aqui mantém os contactos já registados com ele.';
	@override String get stationCallsAdd => 'Adicionar um indicativo';
	@override String get stationCallsAddButton => 'Adicionar';
	@override String stationCallsRemove({required Object call}) => 'Remover ${call}';
	@override String stationSaveFailed({required Object error}) => 'Não foi possível alterar o operador ou os indicativos da estação: ${error}';
	@override String get power => 'Potência';
	@override String get powerUnit => 'W';
	@override String get controlSettings => 'Controlos de Registo';
	@override String get spottingControl => 'Spotting';
	@override String get spottingSelfControl => 'Self-spotting';
	@override String spotSelfAt({required Object freq}) => 'Self-spot em ${freq}';
	@override String spotOtherAt({required Object call, required Object freq}) => 'Spot ${call} em ${freq}';
	@override String spotTooLate({required Object call}) => 'Tarde demais para spot de ${call}';
	@override String get spotNoFreq => 'Defina primeiro uma frequência para o spot';
	@override String get selfSpotDisabled => 'Self-spot desativado';
	@override String get spotComment => 'Comentário';
	@override String get spottingAutoControl => 'Re-spot automático';
	@override String spotAutoEvery({required Object minutes}) => 'Re-spot a cada ${minutes} min';
	@override String spotAutoNext({required Object time}) => 'Auto em ${time}. Parar?';
	@override String spotAutoInMinutes({required Object minutes}) => 'Auto em ${minutes}m';
	@override String spotAutoInSeconds({required Object seconds}) => 'Auto em ${seconds}s';
	@override String spotAutoInCount({required Object seconds}) => 'Auto em ${seconds}';
	@override String get spotAutoNotStarted => 'Re-spot automático não iniciado: o spot não foi publicado';
	@override String get spotAutoMoved => 'Re-spot automático não iniciado: a frequência mudou durante o spot';
	@override String get spotAutoStopped => 'Re-spot automático parado';
	@override String get spotAutoLeftFreq => 'Re-spot automático parado: a frequência mudou';
	@override String get spotAutoNoFreq => 'Re-spot automático parado: o rádio não indica frequência';
	@override String get spotBusy => 'Ainda está a ser enviado outro spot';
	@override String get bandOrFreqRequired => 'Defina uma frequência ou banda antes de registar';
	@override String get modeRequired => 'Escolha um modo antes de registar';
	@override String get localSpotNeedsFrequency => 'Um spot local precisa de uma frequência';
	@override String get localSpotNeedsLiveTime => 'Os spots locais só são criados com a hora em tempo real';
	@override String get localSpotsOff => 'Os spots locais estão desativados em Configurações › Spotting';
	@override String incompleteExchange({required Object fields}) => 'Preencha ${fields}, ou ponha um ? onde não copiou';
	@override String incompleteExchangeShift({required Object fields}) => 'Preencha ${fields}, ou ponha um ? onde não copiou. Shift+Enter regista-o tal como está';
	@override String get missingBand => 'Sem Banda';
	@override String get missingMode => 'Sem Modo';
	@override String saveFailed({required Object error}) => 'Não foi possível guardar: ${error}';
	@override String deleteFailed({required Object error}) => 'Não foi possível eliminar: ${error}';
	@override String slideNotLogged({required Object call, required Object reason}) => '${call} não registado. ${reason}';
	@override String slideNotLoggedPlain({required Object call}) => '${call} não registado';
	@override String get slideNoCall => 'Spot não registado: não tem indicativo';
	@override String get slideEditOpen => 'Há um contacto aberto para edição';
	@override String get slideEntryInProgress => 'O painel de registo tem uma entrada em curso';
	@override late final Translations$loggingControls$info$pt info = Translations$loggingControls$info$pt.internal(_root);
}

// Path: formChrome
class Translations$formChrome$pt extends Translations$formChrome$en {
	Translations$formChrome$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get untitled => '(sem título)';
	@override String get showMore => 'Mostrar mais';
	@override String get showAll => 'Mostrar tudo';
	@override String get showFewer => 'Mostrar menos';
	@override String get defaults => 'Predefinições';
	@override String get search => 'Procurar';
	@override String get clear => 'Limpar';
	@override String get openPage => 'Abrir página';
	@override String get connected => 'Ligado';
	@override String get notConnected => 'Não Ligado';
	@override String get manage => 'Gerir';
	@override String get connect => 'Ligar';
	@override String get formTitle => 'Formulário';
	@override String addItem({required Object label}) => 'Adicionar ${label}';
	@override String editItem({required Object label}) => 'Editar ${label}';
	@override String multiselectStatus({required Object shown, required Object total, required Object selected}) => 'A mostrar ${shown} de ${total} (${selected} selecionados)';
	@override String validationError({required Object error}) => 'Erro de validação: ${error}';
	@override String transformationError({required Object error}) => 'Erro de transformação: ${error}';
	@override String get notANumber => 'Não é um número';
	@override String actionError({required Object error}) => 'Erro: ${error}';
	@override String get removeItem => 'Eliminar';
	@override String deleteItemTitle({required Object name}) => 'Eliminar ${name}?';
	@override String get storageUnavailable => 'Logins indisponíveis';
	@override String get notSaved => 'Não guardado: não foi possível armazenar esta alteração';
}

// Path: qsoEditForm
class Translations$qsoEditForm$pt extends Translations$qsoEditForm$en {
	Translations$qsoEditForm$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Editar QSO';
	@override String get operatorCall => 'Operador';
	@override String get position => 'Posição';
	@override String get ourGrid => 'O nosso grid';
	@override String get theirName => 'Nome';
	@override String get theirGrid => 'Grid';
	@override String get theirState => 'Estado';
	@override String get band => 'Banda';
	@override String get notes => 'Notas';
	@override String get sectionQso => 'QSO';
	@override String get sectionTheir => 'Informações deles';
	@override String get sectionOur => 'As nossas informações';
	@override String get sectionNotes => 'Notas';
	@override String get theirCity => 'Cidade';
	@override String get theirCounty => 'Município';
	@override String get theirEntity => 'Entidade';
	@override String get theirCqZone => 'Zona CQ';
	@override String get theirItuZone => 'Zona ITU';
	@override String get theirArrlSection => 'Secção ARRL';
	@override String get theirLat => 'Latitude';
	@override String get theirLon => 'Longitude';
	@override String get theirPower => 'Potência deles';
}

// Path: qsoList
class Translations$qsoList$pt extends Translations$qsoList$en {
	Translations$qsoList$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get empty => 'Ainda não há QSOs — trabalhe alguém!';
	@override String get bandOrModeWarning => 'Por favor, confirme que a banda e o modo estão corretos';
	@override String get today => 'Hoje';
	@override String get yesterday => 'Ontem';
	@override String get tomorrow => 'Amanhã';
	@override late final Translations$qsoList$find$pt find = Translations$qsoList$find$pt.internal(_root);
}

// Path: loggingPanel
class Translations$loggingPanel$pt extends Translations$loggingPanel$en {
	Translations$loggingPanel$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get stats => 'Estatísticas da Operação';
	@override String get scoring => 'Pontuação';
	@override String get duplicates => 'Duplicados';
}

// Path: fyi
class Translations$fyi$pt extends Translations$fyi$en {
	Translations$fyi$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String swrAlert({required Object swr}) => 'ROE alta ${swr}';
	@override String swrWarning({required Object swr}) => 'ROE ${swr}';
	@override String respotIn({required Object seconds}) => 'Re-spot em ${seconds} s';
	@override String spottedBy({required Object spotter}) => 'Spot publicado por ${spotter}';
	@override String spottedByOn({required Object spotter, required Object freq}) => 'Spot publicado por ${spotter} em ${freq}';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
}

// Path: callInfo
class Translations$callInfo$pt extends Translations$callInfo$en {
	Translations$callInfo$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get qrz => 'QRZ';
	@override String get showImage => 'Mostrar Imagem';
	@override String loadPhotoFrom({required Object host}) => 'Carregar foto de ${host}';
	@override String get imageUnavailable => 'Foto indisponível';
	@override String get photo => 'Foto';
	@override String get notes => 'Notas';
	@override String distanceTo({required Object distance}) => '${distance} até';
	@override String distanceBearingTo({required Object distance, required Object bearing}) => '${distance} (${bearing}°) até';
	@override String distanceBearingsTo({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) até';
	@override String distanceAway({required Object distance}) => '${distance} de distância';
	@override String distanceBearingAway({required Object distance, required Object bearing}) => '${distance} (${bearing}°) de distância';
	@override String distanceBearingsAway({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) de distância';
	@override String get awayPortable => 'Portátil';
	@override String get awayMobile => 'Móvel';
	@override String get awayMaritimeMobile => 'Móvel Marítimo';
	@override String get awayAeronauticalMobile => 'Móvel Aeronáutico';
	@override String get awayParachuteMobile => 'Móvel em Paraquedas';
	@override String withAway({required Object place, required Object away}) => '${place} (${away})';
	@override String get thisOpCountOne => '1 QSO nesta operação';
	@override String thisOpCountOther({required Object count}) => '${count} QSOs nesta operação';
	@override String get otherOpsCountOne => '1 QSO em outras operações';
	@override String otherOpsCountOther({required Object count}) => '${count} QSOs em outras operações';
	@override String andMore({required Object count}) => '… e mais ${count}';
	@override String withCall({required Object call}) => 'com ${call}';
	@override String fromOperation({required Object where}) => 'de ${where}';
	@override late final Translations$callInfo$history$pt history = Translations$callInfo$history$pt.internal(_root);
}

// Path: settings
class Translations$settings$pt extends Translations$settings$en {
	Translations$settings$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Configurações';
	@override String get language => 'Idioma';
	@override String languageSystem({required Object language}) => 'Seguir as definições do sistema (${language})';
	@override late final Translations$settings$theme$pt theme = Translations$settings$theme$pt.internal(_root);
	@override late final Translations$settings$themeDescription$pt themeDescription = Translations$settings$themeDescription$pt.internal(_root);
	@override String get fontScale => 'Escala da Fonte';
	@override late final Translations$settings$fontScaleOpts$pt fontScaleOpts = Translations$settings$fontScaleOpts$pt.internal(_root);
	@override late final Translations$settings$keepDeviceAwake$pt keepDeviceAwake = Translations$settings$keepDeviceAwake$pt.internal(_root);
	@override String get layoutDensity => 'Densidade do Esquema';
	@override late final Translations$settings$layoutDensityOpts$pt layoutDensityOpts = Translations$settings$layoutDensityOpts$pt.internal(_root);
	@override String layoutDensityClamped({required Object effective}) => 'a janela é demasiado baixa, a usar ${effective}';
	@override String get layoutDensityAtLimit => 'no limite';
	@override String get distanceUnits => 'Unidades de Distância';
	@override late final Translations$settings$distanceUnitsOpts$pt distanceUnitsOpts = Translations$settings$distanceUnitsOpts$pt.internal(_root);
	@override String get userInterface => 'Interface do Utilizador';
	@override late final Translations$settings$logging$pt logging = Translations$settings$logging$pt.internal(_root);
	@override late final Translations$settings$catServer$pt catServer = Translations$settings$catServer$pt.internal(_root);
	@override late final Translations$settings$cluster$pt cluster = Translations$settings$cluster$pt.internal(_root);
	@override late final Translations$settings$spotting$pt spotting = Translations$settings$spotting$pt.internal(_root);
	@override late final Translations$settings$radio$pt radio = Translations$settings$radio$pt.internal(_root);
	@override late final Translations$settings$help$pt help = Translations$settings$help$pt.internal(_root);
	@override late final Translations$settings$exports$pt exports = Translations$settings$exports$pt.internal(_root);
	@override late final Translations$settings$assistants$pt assistants = Translations$settings$assistants$pt.internal(_root);
	@override late final Translations$settings$agentLink$pt agentLink = Translations$settings$agentLink$pt.internal(_root);
	@override late final Translations$settings$extensionSections$pt extensionSections = Translations$settings$extensionSections$pt.internal(_root);
	@override late final Translations$settings$map$pt map = Translations$settings$map$pt.internal(_root);
	@override late final Translations$settings$integrations$pt integrations = Translations$settings$integrations$pt.internal(_root);
	@override late final Translations$settings$linkSenders$pt linkSenders = Translations$settings$linkSenders$pt.internal(_root);
	@override late final Translations$settings$privacy$pt privacy = Translations$settings$privacy$pt.internal(_root);
	@override String get operatorCall => 'Indicativo do Operador';
	@override late final Translations$settings$sync$pt sync = Translations$settings$sync$pt.internal(_root);
	@override late final Translations$settings$peers$pt peers = Translations$settings$peers$pt.internal(_root);
	@override String get developerMode => 'Modo de Desenvolvedor';
	@override late final Translations$settings$supporter$pt supporter = Translations$settings$supporter$pt.internal(_root);
	@override late final Translations$settings$syncPanel$pt syncPanel = Translations$settings$syncPanel$pt.internal(_root);
	@override late final Translations$settings$accounts$pt accounts = Translations$settings$accounts$pt.internal(_root);
	@override late final Translations$settings$station$pt station = Translations$settings$station$pt.internal(_root);
	@override late final Translations$settings$offlineData$pt offlineData = Translations$settings$offlineData$pt.internal(_root);
	@override late final Translations$settings$profiles$pt profiles = Translations$settings$profiles$pt.internal(_root);
	@override late final Translations$settings$search$pt search = Translations$settings$search$pt.internal(_root);
	@override late final Translations$settings$developer$pt developer = Translations$settings$developer$pt.internal(_root);
	@override late final Translations$settings$about$pt about = Translations$settings$about$pt.internal(_root);
	@override late final Translations$settings$credits$pt credits = Translations$settings$credits$pt.internal(_root);
	@override late final Translations$settings$panels$pt panels = Translations$settings$panels$pt.internal(_root);
	@override String get showMoreSettings => 'Mostrar mais configurações';
	@override String get gridPrecision => 'Precisão do Grid';
	@override late final Translations$settings$gridPrecisionOpts$pt gridPrecisionOpts = Translations$settings$gridPrecisionOpts$pt.internal(_root);
	@override late final Translations$settings$gridPrecisionDescription$pt gridPrecisionDescription = Translations$settings$gridPrecisionDescription$pt.internal(_root);
	@override late final Translations$settings$systemLists$pt systemLists = Translations$settings$systemLists$pt.internal(_root);
}

// Path: commands
class Translations$commands$pt extends Translations$commands$en {
	Translations$commands$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get enableSyncFirst => 'Ative primeiro a sincronização nas Configurações.';
	@override String get fullResyncStarted => 'Ressincronização completa iniciada — foi feito primeiro um backup dos dados locais.';
	@override String noDataFilesMatched({required Object target}) => 'Nenhum ficheiro de dados corresponde a "${target}".';
	@override String reloadFailed({required Object error}) => 'O recarregamento falhou: ${error}';
	@override String get reloadingAll => 'A recarregar todos os ficheiros de dados…';
	@override String reloadingTarget({required Object target}) => 'A recarregar os ficheiros de dados de ${target}…';
	@override String get updatingAllDataFiles => 'A verificar atualizações de todos os ficheiros de dados…';
	@override String updatingDataFiles({required Object names}) => 'A verificar atualizações de ${names}…';
	@override String updateDataFilesFailed({required Object error}) => 'A atualização falhou: ${error}';
	@override String get appUpdatesNotChecked => 'Esta build não verifica atualizações';
	@override String get appUpToDate => 'A app está atualizada';
	@override String get appUpdateCheckFailed => 'Não foi possível verificar atualizações da app';
	@override String get appUpdateNotOpened => 'Há uma atualização disponível, mas a respetiva página da loja não abriu';
	@override String get noCatalogExtensions => 'Nenhuma extensão instalada a partir do catálogo';
	@override String get extensionCheckFailed => 'Não foi possível contactar o catálogo de extensões';
	@override String get extensionCheckUnderWay => 'O catálogo de extensões já está a ser verificado — tente novamente dentro de momentos';
	@override String get extensionsUpToDate => 'As extensões estão atualizadas';
	@override String extensionsReplaced({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Uma extensão instalada foi substituída — veja o respetivo aviso',
		other: '${count} extensões instaladas foram substituídas — veja os respetivos avisos',
	);
	@override String extensionUpdatesFound({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} atualização de extensão encontrada',
		other: '${count} atualizações de extensões encontradas',
	);
	@override String unknownExperiment({required Object token}) => 'Experiência desconhecida "${token}"';
	@override String experimentEnabled({required Object name}) => '${name} ativada';
	@override String experimentDisabled({required Object name}) => '${name} desativada';
	@override String get sentryTestSent => 'Relatório de erro de teste enviado para o Sentry';
	@override String get idleMetricsEnabled => 'Métricas de inatividade ativadas na barra de estado';
	@override String get idleMetricsDisabled => 'Métricas de inatividade desativadas';
	@override String get sentryTestLocalOnly => 'O Sentry está desativado nesta build — erro de teste registado apenas localmente';
	@override String get noOperationOpen => 'Esse comando precisa de uma operação aberta';
	@override String get notInChasing => 'Caça regista fora de qualquer operação, por isso esse comando não tem nada para alterar';
	@override String get operatorNotInChasing => 'Caça regista fora de qualquer operação: defina o operador em Estação de Caça';
	@override String unknownSegmentKind({required Object kind}) => 'Não sei como marcar um \'${kind}\'';
	@override String goUnavailable({required Object place}) => '${place} não está ativado nesta app';
	@override String goUnknown({required Object to}) => 'Não sei como ir para \'${to}\'';
	@override String get goBlocked => 'Feche primeiro o diálogo aberto';
	@override String get operationAlreadyStarted => 'Esta operação já tem um marcador de início';
	@override String get couldNotOpenLocation => 'A pausa foi adicionada, mas não foi possível abrir o ecrã de localização';
	@override String get noTestOperations => 'Nenhuma Operação de Teste para purgar';
	@override String get purgeTestsUnavailable => 'O PURGETESTS precisa de mostrar um diálogo de confirmação, que não está disponível aqui';
	@override String get syncAllUnavailable => 'O SYNCALL precisa de mostrar um diálogo de confirmação, que não está disponível aqui';
	@override String testOperationsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} Operação de Teste purgada',
		other: '${count} Operações de Teste purgadas',
	);
	@override String purgeTestsSomeFailed({required Object purged, required Object total}) => '${purged} de ${total} Operações de Teste purgadas — as restantes falharam; tente PURGETESTS novamente';
	@override String testContactsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} contacto de teste sem operação purgado',
		other: '${count} contactos de teste sem operação purgados',
	);
	@override String get purgeTestsContactsFailed => 'As Operações de Teste foram purgadas, mas os contactos de teste sem operação falharam; tente PURGETESTS novamente';
	@override String get purgeTestsNothingToDo => 'Nada foi purgado';
	@override String receivedPurgesSomeFailed({required Object removed, required Object total}) => '${removed} de ${total} Operações de Teste removidas — as restantes falharam; tente Rever novamente';
	@override String get receivedPurgesFailed => 'Não foi possível remover essas Operações de Teste — tente Rever novamente';
	@override String receivedPurgesPending({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} Operação de Teste foi removida noutro dispositivo',
		other: '${count} Operações de Teste foram removidas noutro dispositivo',
	);
	@override String get receivedPurgesReview => 'Rever';
	@override String get settingOn => 'Ativado';
	@override String get settingOff => 'Desativado';
	@override String get settingEmpty => '(vazio)';
	@override String get settingSecretSet => '(definido)';
	@override String get settingSecretUnset => '(não definido)';
	@override String settingSelectedCount({required Object count}) => '${count} selecionados';
	@override String get settingExpectsOnOff => 'on ou off';
	@override String settingExpectsOneOf({required Object choices}) => 'um de: ${choices}';
	@override String get settingExpectsNumber => 'um número';
	@override String settingVanished({required Object label}) => '“${label}” já não está disponível';
	@override String get noCwKeyer => 'Nenhum rádio ligado consegue manipular CW';
	@override String get noKeyer => 'Nenhum rádio ligado consegue manipular CW nem reproduzir memórias de voz';
	@override String get keyerNeedsOperation => 'Abra uma operação para usar o keyer de CW';
	@override String get esmExperimentOff => 'Enter Envia Mensagens está desativado — ative-o com EXP ESM';
	@override String cwSending({required Object text}) => 'A enviar CW: ${text}';
	@override String cwMessageError({required Object n, required Object error}) => 'Mensagem de CW F${n}: ${error}';
	@override String cwMessageNotRendered({required Object n}) => 'A mensagem de CW F${n} não foi enviada: as extensões não estão prontas';
	@override String voiceMessageError({required Object n, required Object error}) => 'Mensagem de fonia M${n}: ${error}';
	@override String get voiceMessageNotRendered => 'as extensões não estão prontas';
	@override String so2rRadioCannotKey({required Object radio}) => 'Nada enviado: o Rádio ${radio} não consegue enviar isso';
	@override String opStyleUnknown({required Object opStyle}) => 'Não é um estilo de operação: ${opStyle}';
	@override String get opStyleTrackingOff => 'O acompanhamento de Run/S&P está desativado — ative-o em Configurações › Registo';
	@override String get opStyleNeedsOperation => 'Abra uma operação para definir Run ou S&P';
	@override String get so2rNoRadioB => 'Nada enviado: escolha um Rádio B em Configuração da Estação para enviar a partir deste conjunto';
	@override String get swapExperimentOff => 'SO2R está desativado — ative-o com EXP SO2R';
	@override String get swapNeedsOperation => 'Abra uma operação para trocar os rádios';
	@override String get swapNoRadioB => 'Nada trocado: escolha um Rádio B em Configuração da Estação';
	@override String get swapEditing => 'Nada trocado: termine primeiro a edição do contacto';
	@override String swapOnAir({required Object radio}) => 'Nada trocado: o Rádio ${radio} está no ar';
	@override String swapKeyerBusy({required Object radio}) => 'Nada trocado: o Rádio ${radio} tem mensagens em envio ou em espera';
	@override String get swapLocked => 'Nada trocado: esta operação não aceita alterações neste momento';
	@override String get swapDone => 'Rádios A e B trocados';
	@override String swapNotConnected({required Object radio}) => 'Trocados, mas o Rádio ${radio} não está ligado e não mudou';
	@override String get swapNoneConnected => 'Trocados, mas nenhum dos rádios está ligado, por isso nenhum mudou';
	@override String get swapSplitDone => 'A e B trocados';
	@override String get swapSplitOnAir => 'Nada trocado: o rádio está no ar';
	@override String get swapNothing => 'Nada para trocar: o split está desativado';
	@override String settingNotStored({required Object label}) => '“${label}” não aceitou esse valor';
}

// Path: commandDialog
class Translations$commandDialog$pt extends Translations$commandDialog$en {
	Translations$commandDialog$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Procure indicativos ou tecle um comando';
	@override String noResults({required Object text}) => 'Nada corresponde a “${text}”';
	@override String get sectionCommands => 'Comandos';
	@override String get sectionGoTo => 'Ir para';
	@override String get sectionOperations => 'Operações';
	@override String get goHome => 'Início';
	@override String get goSettings => 'Configurações';
	@override String get goNewOperation => 'Nova operação';
	@override String get sectionSuggestions => 'Experimente';
	@override String get lookingUp => 'A consultar indicativo…';
	@override String get blockedByPane => 'Não é possível usar comandos com um painel ou diálogo aberto';
}

// Path: sets
class Translations$sets$pt extends Translations$sets$en {
	Translations$sets$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get newFolder => 'Nova Pasta';
	@override String get deleteFolder => 'Eliminar Pasta';
	@override String deleteFolderConfirm({required Object name}) => 'Eliminar a pasta ${name}? O que está dentro dela sobe um nível.';
	@override String get rename => 'Renomear';
	@override String get duplicate => 'Duplicar';
	@override String duplicateName({required Object name}) => '${name} - cópia';
	@override String duplicateFailed({required Object name, required Object error}) => 'Não foi possível duplicar ${name}: ${error}';
	@override String get moveTo => 'Mover para…';
	@override String moveTitle({required Object name}) => 'Mover ${name} para';
	@override String get topLevel => 'Nível superior';
	@override String get export => 'Exportar…';
	@override String get import => 'Importar…';
	@override String get delete => 'Eliminar…';
	@override String get deleteSet => 'Eliminar Conjunto';
	@override String deleteConfirm({required Object name}) => 'Eliminar ${name}? Isto não pode ser desfeito.';
	@override String deleteFailed({required Object name, required Object error}) => 'Não foi possível eliminar ${name}: ${error}';
	@override String get inUse => 'Em uso';
	@override String actions({required Object name}) => 'Ações para ${name}';
	@override String get empty => 'Pasta vazia';
	@override String exported({required Object location}) => 'Guardado em ${location}';
	@override String exportedNamed({required Object names}) => 'Guardado: ${names}';
	@override String exportFailed({required Object error}) => 'Não foi possível exportar: ${error}';
	@override String importPickerFailed({required Object error}) => 'Não foi possível abrir o ficheiro: ${error}';
	@override String importFailed({required Object filename, required Object error}) => 'Não foi possível importar ${filename}: ${error}';
	@override String imported({required Object name}) => '${name} importado';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename} não é um conjunto que esta app consiga ler: ${problem}';
	@override String get problemUnreadable => 'não é um ficheiro de conjunto';
	@override String get problemWrongKind => 'contém um tipo de conjunto diferente';
	@override String get problemNewerVersion => 'foi escrito por uma versão mais recente da app';
	@override String get problemMalformed => 'partes dele estão danificadas';
	@override String get extensionsFolder => 'Extensões';
	@override String offeredLocked({required Object name, required Object extension, required Object manage}) => '${name} vem da extensão ${extension}.\nPara fazer alterações, duplique-o em ${manage} e use a cópia.';
	@override String importedWithProblems({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${name} importado, com ${n} problema',
		other: '${name} importado, com ${n} problemas',
	);
	@override String get problems => 'Problemas…';
	@override String problemsTitle({required Object name}) => 'Problemas em ${name}';
	@override String problemCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} problema',
		other: '${n} problemas',
	);
}

// Path: themes
class Translations$themes$pt extends Translations$themes$en {
	Translations$themes$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get label => 'Tema de Cores';
	@override String get title => 'Temas';
	@override String get manage => 'Gerir Temas…';
	@override String get builtIn => 'Ham2K';
	@override String get starterName => 'O Meu Tema';
	@override String get fileLabel => 'Tema Ham2K';
	@override String get fileStem => 'Tema';
	@override String get missing => 'Este tema não está neste dispositivo';
	@override late final Translations$themes$modeFixed$pt modeFixed = Translations$themes$modeFixed$pt.internal(_root);
	@override String get replaceTitle => 'Substituir Tema';
	@override String replaceText({required Object name}) => 'Já tem ${name}. Substituí-lo por este ficheiro, ou manter ambos?';
	@override String get replace => 'Substituir';
	@override String get keepBoth => 'Manter Ambos';
	@override String get allLayouts => 'Tema de Cores para Todos os Esquemas';
	@override String get overrideOption => 'Sobrepor…';
	@override String get overrideEdit => 'Editar Sobreposição…';
	@override String overrideTitle({required Object name}) => 'Sobreposição de Tema: ${name}';
	@override String get overrideColors => 'Cores';
	@override String get overrideColorsHelp => 'Defina cores e ajuste-as como faz um ficheiro de tema, por cima do tema e do modo escolhidos acima.';
	@override String get overrideUnreadable => 'Não é possível ler uma sobreposição a partir deste texto.';
}

// Path: keyboardShortcuts
class Translations$keyboardShortcuts$pt extends Translations$keyboardShortcuts$en {
	Translations$keyboardShortcuts$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Atalhos de Teclado';
	@override String get description => 'Personalizar as combinações de teclas';
	@override String get search => 'Procurar comandos e teclas';
	@override late final Translations$keyboardShortcuts$sets$pt sets = Translations$keyboardShortcuts$sets$pt.internal(_root);
	@override String get resetAll => 'Repor Tudo';
	@override String get resetAllTitle => 'Repor todos os atalhos?';
	@override String get resetAllBody => 'Todos os comandos voltam às suas teclas predefinidas, e as teclas atribuídas a comandos teclados são removidas.';
	@override String get resetAllKeepsMidi => 'Os comandos mantêm os controlos MIDI que lhes estão atribuídos.';
	@override String get reset => 'Repor';
	@override String get noKey => 'Sem tecla';
	@override String get changed => 'Alterado';
	@override String conflict({required Object keys, required Object commands}) => '${keys} também está atribuído a ${commands}';
	@override String get groupApp => 'App';
	@override String get groupKeying => 'Manipulação';
	@override String get groupStation => 'Estação';
	@override String get groupLogging => 'Registo';
	@override String get groupCommands => 'Comandos';
	@override String get groupFixed => 'Teclas Fixas';
	@override String get contextApp => 'Em qualquer lado';
	@override String get contextLogView => 'Vistas de Operação, Caça e Registos';
	@override String get contextOperation => 'Vista da Operação, a manipular um rádio CAT';
	@override String get contextLogging => 'No painel de registo';
	@override String get contextStation => 'Vistas de Operação e Caça';
	@override String get addCommand => 'Adicionar um Comando…';
	@override String unknownCommand({required Object command}) => 'Comando desconhecido: ${command}';
	@override late final Translations$keyboardShortcuts$command$pt command = Translations$keyboardShortcuts$command$pt.internal(_root);
	@override late final Translations$keyboardShortcuts$fixed$pt fixed = Translations$keyboardShortcuts$fixed$pt.internal(_root);
	@override late final Translations$keyboardShortcuts$editor$pt editor = Translations$keyboardShortcuts$editor$pt.internal(_root);
	@override late final Translations$keyboardShortcuts$file$pt file = Translations$keyboardShortcuts$file$pt.internal(_root);
	@override late final Translations$keyboardShortcuts$modifier$pt modifier = Translations$keyboardShortcuts$modifier$pt.internal(_root);
	@override late final Translations$keyboardShortcuts$platform$pt platform = Translations$keyboardShortcuts$platform$pt.internal(_root);
}

// Path: expiredBuild
class Translations$expiredBuild$pt extends Translations$expiredBuild$en {
	Translations$expiredBuild$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Esta build expirou';
	@override String get body => 'Por favor, visite ham2k.com e obtenha uma versão mais recente.';
	@override String get visit => 'Visitar ham2k.com';
	@override String get dismiss => 'Continuar mesmo assim';
}

// Path: staleness
class Translations$staleness$pt extends Translations$staleness$en {
	Translations$staleness$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get codePushFloorTitle => 'Há uma atualização importante à espera';
	@override String get codePushFloorBody => 'Esta versão inclui uma correção que ainda não tem.';
	@override String get restartToApply => 'Reinicie a app para a aplicar.';
	@override String get quitAndReopen => 'Saia da app e abra-a novamente para a aplicar.';
	@override String get reopenToApply => 'Feche a app e abra-a novamente para a aplicar.';
	@override String get ignoreForNow => 'Ignorar por agora';
}

// Path: spotting
class Translations$spotting$pt extends Translations$spotting$en {
	Translations$spotting$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get noQsoYet => 'Ainda não há nenhum QSO registado para publicar spot.';
	@override String get setFrequencyFirst => 'Primeiro defina uma frequência.';
	@override String get nothingToSpot => 'Nada para spot — nenhuma extensão oferece spotting aqui.';
	@override String noSuchSource({required Object source, required Object sources}) => 'Nenhuma fonte de spots corresponde a "${source}" — instaladas: ${sources}.';
	@override String sourceNotOffered({required Object source, required Object sources}) => '"${source}" não publica spots aqui — disponíveis: ${sources}.';
	@override String selfSpotTo({required Object sources}) => 'Fazer self-spot em ${sources}?';
	@override String selfSpotToWithComment({required Object sources, required Object comment}) => 'Fazer self-spot em ${sources} com "${comment}"?';
	@override String selfSpottingTo({required Object sources}) => 'A fazer self-spot em ${sources}…';
	@override String selfSpottingToComment({required Object sources, required Object comment}) => 'A fazer self-spot em ${sources}: ${comment}';
	@override String spotLastTo({required Object sources}) => 'Publicar em ${sources} um spot do último QSO registado?';
	@override String spotLastToWithComment({required Object sources, required Object comment}) => 'Publicar em ${sources} um spot do último QSO registado com "${comment}"?';
	@override String spottingLastTo({required Object sources}) => 'A publicar spot do último QSO em ${sources}…';
	@override String spottingLastToComment({required Object sources, required Object comment}) => 'A publicar spot do último QSO em ${sources}: ${comment}';
	@override String spotCallTo({required Object call, required Object sources}) => 'Publicar spot de ${call} em ${sources}?';
	@override String spotCallToWithComment({required Object call, required Object sources, required Object comment}) => 'Publicar spot de ${call} em ${sources} com "${comment}"?';
	@override String spottingCallTo({required Object call, required Object sources}) => 'A publicar spot de ${call} em ${sources}…';
	@override String spottingCallToComment({required Object call, required Object sources, required Object comment}) => 'A publicar spot de ${call} em ${sources}: ${comment}';
	@override String get incompleteCall => 'Não é possível publicar spot de um indicativo incompleto — termine primeiro o indicativo.';
	@override String notACall({required Object call}) => 'Não é possível publicar spot de ${call} — não é um indicativo.';
	@override String get needsLiveTime => 'Os spots só são criados com a hora em tempo real.';
	@override String spotFailed({required Object source, required Object message}) => '${source} falhou: ${message}';
	@override String get unknownError => 'erro desconhecido';
	@override String get notSent => 'Spot não enviado.';
	@override String get allSkipped => 'Spot não enviado: todas as fontes de spots o ignoraram.';
	@override String get notRefreshedOffline => 'Sem ligação — os spots não foram atualizados';
	@override String get noDestination => 'Spot não enviado: nenhum destino o aceita — consulte Destinos nas configurações de Spotting.';
	@override String get noAutoDestination => 'Nenhum destino aceita re-spots automáticos — consulte Destinos nas configurações de Spotting.';
}

// Path: dataFiles
class Translations$dataFiles$pt extends Translations$dataFiles$en {
	Translations$dataFiles$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get downloading => 'A descarregar…';
	@override String get upToDate => 'Já está atualizado';
	@override String downloadFailedTitle({required Object name}) => 'Não foi possível descarregar ${name}';
	@override String get downloadFailedWebHint => 'Pode ser um problema de rede, ou o servidor deste link pode não permitir descarregar diretamente a partir de um navegador. Experimente a app para computador ou para telemóvel, ou outro local de alojamento.';
	@override String get downloadTimedOut => 'O servidor demorou demasiado a responder. Tente novamente mais tarde.';
	@override String downloadServerError({required Object host, required Object status}) => '${host} respondeu com um erro (HTTP ${status}). Tente novamente mais tarde.';
	@override String downloadNotAvailable({required Object host, required Object status}) => '${host} não conseguiu fornecer este ficheiro (HTTP ${status}). Verifique se o endereço ainda está certo.';
	@override String downloadRefused({required Object host}) => '${host} não é um endereço de onde esta extensão possa descarregar.';
	@override String downloadNotADatabase({required Object host}) => '${host} respondeu com algo que não é o ficheiro — muitas vezes é a página de login de uma rede Wi-Fi. Tente novamente quando estiver online.';
	@override String n1mmHistoryNoMatch({required Object stem}) => 'O N1MM não tem nenhum ficheiro de histórico de indicativos para ${stem}.';
	@override String n1mmHistoryUnavailable({required Object stem}) => 'Não foi possível descarregar o histórico de indicativos do N1MM para ${stem}. Tente novamente mais tarde.';
	@override String processingFailedTitle({required Object name}) => 'Não foi possível processar ${name}';
	@override String importTooSmall({required Object imported, required Object existing}) => 'O ficheiro descarregado tinha apenas ${imported} dos ${existing} registos deste dispositivo, por isso os que ficaram de fora foram mantidos. Se o atualizar em Configurações › Dados Offline, é aceite mesmo assim.';
	@override String importedRecords({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} registo importado para ${label}.',
		other: '${count} registos importados para ${label}.',
	);
	@override String importedData({required Object label}) => 'Dados importados para ${label}.';
	@override String get cleanedUpTitle => 'Dados de extensões limpos';
	@override String removedData({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Removidos os dados de ${count} ficheiro de dados de extensões que já não estão instaladas.',
		other: 'Removidos os dados de ${count} ficheiros de dados de extensões que já não estão instaladas.',
	);
	@override String recordsProgress({required Object end, required Object total}) => '${end} / ${total} registos';
	@override String recordsSoFar({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} registo',
		other: '${count} registos',
	);
	@override String get definitionUnavailable => 'A origem do ficheiro não forneceu uma definição — a extensão pode estar a reiniciar ou mal configurada. Tente novamente daqui a pouco.';
}

// Path: updates
class Translations$updates$pt extends Translations$updates$en {
	Translations$updates$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get updateAvailable => 'Atualização disponível';
	@override String newVersionAvailable({required Object version}) => 'Está disponível uma nova versão (${version}).';
	@override String get getIt => 'Obter';
	@override String get ok => 'OK';
	@override String get updateReady => 'Atualização pronta';
	@override String get restartToApply => 'Foi descarregada uma atualização. Reinicie para a aplicar.';
	@override String get appliesNextLaunch => 'Foi descarregada uma atualização. Será aplicada da próxima vez que abrir a app.';
	@override String get restartNow => 'Reiniciar agora';
	@override String get reloadToUpdate => 'Está disponível uma versão mais recente desta página. Recarregue para a obter.';
	@override String get reloadNow => 'Recarregar agora';
	@override String get checkForUpdates => 'Procurar Atualizações';
	@override String get checkingForUpdates => 'A verificar atualizações…';
	@override String get upToDate => 'Atualizado';
	@override String get checkFailed => 'Não foi possível verificar atualizações';
	@override String get automaticChecks => 'Verificar automaticamente';
	@override String get automaticChecksDescription => 'Procurar novas versões em segundo plano, a partir da próxima vez que iniciar a app';
}

// Path: extensionService
class Translations$extensionService$pt extends Translations$extensionService$en {
	Translations$extensionService$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get runtimeNotReady => 'O ambiente de execução das extensões não está pronto.';
	@override String testFailed({required Object error}) => 'O teste falhou: ${error}';
	@override String connectedAs({required Object identity}) => 'Ligado como ${identity}';
	@override String get invalidFieldConfiguration => 'Configuração de campo inválida';
	@override String get invalidValue => 'Valor inválido';
	@override String validationError({required Object error}) => 'Erro de validação: ${error}';
	@override String actionFailed({required Object error}) => 'A ação falhou: ${error}';
	@override String get commandFailed => 'Não foi possível executar o comando';
	@override String commandMayNotChangeSettings({required Object name}) => '${name} não pode alterar configurações: não o pediu na instalação';
	@override String commandMayNotControlRadio({required Object name}) => '${name} não pode controlar o rádio: não o pediu na instalação';
	@override String commandDeveloperOnly({required Object name}) => '${name} não pode executar isso: é um dos comandos de desenvolvedor da própria app';
	@override String changedSetting({required Object name, required Object setting, required Object value}) => '${name} definiu ${setting} como ${value}';
	@override String switchedLayout({required Object name, required Object layout}) => '${name} mudou para o esquema ${layout}';
	@override String addedLayout({required Object name, required Object layout}) => '${name} adicionou o esquema ${layout}';
	@override String changedLayout({required Object name, required Object layout}) => '${name} alterou o esquema ${layout}';
	@override String removedLayout({required Object name, required Object layout}) => '${name} removeu o esquema ${layout}';
	@override String changedTheme({required Object name}) => '${name} alterou as cores';
	@override String restoredTheme({required Object name}) => '${name} repôs as suas cores';
	@override String settingChangeFailed({required Object name}) => '${name} não conseguiu alterar uma configuração';
	@override String layoutChangeFailed({required Object name}) => '${name} não conseguiu alterar os esquemas';
	@override String themeChangeFailed({required Object name}) => '${name} não conseguiu alterar as cores';
	@override String commandDescribeBy({required Object describe, required Object extension}) => '${describe} · ${extension}';
	@override String get reportUnavailable => 'Não é possível enviar relatórios neste momento';
	@override String get stashUnavailable => 'Não é possível aceder ao Arquivo de Ficheiros do Ham2K neste momento';
	@override String activitySearchSourcesFailed({required Object names}) => 'Sem resposta de ${names} à procura de atividades, por isso podem faltar alguns resultados.';
	@override String get activitySearchSomeSourcesFailed => 'Algumas extensões de atividades não responderam à procura, por isso podem faltar alguns resultados.';
	@override String timersSuspendedBudget({required Object name}) => '${name} gastou demasiado tempo nos seus temporizadores. Ficam parados até as extensões reiniciarem.';
	@override String timersSuspendedFailures({required Object name}) => 'Os temporizadores de ${name} continuaram a falhar. Ficam parados até as extensões reiniciarem.';
	@override String timersSuspendedInterrupted({required Object name}) => '${name} ficou bloqueado num temporizador. Os seus temporizadores ficam parados até as extensões reiniciarem.';
}

// Path: gpsFollower
class Translations$gpsFollower$pt extends Translations$gpsFollower$en {
	Translations$gpsFollower$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get noPermissionTitle => 'A localização GPS em tempo real está em pausa';
	@override String get noPermission => 'Não é possível determinar a localização deste dispositivo. Permita o acesso à localização para manter a localização da operação atualizada em tempo real.';
}

// Path: operationLocationScreen
class Translations$operationLocationScreen$pt extends Translations$operationLocationScreen$en {
	Translations$operationLocationScreen$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Localização da Operação';
	@override String get selectedLocation => 'Localização Selecionada';
	@override String get gridSquare => 'Localizador de Maidenhead Grid';
	@override String get gridInvalid => 'Precisa de 4, 6, 8 ou 10 caracteres, como FN31pr';
	@override String get suggestedLocations => 'Localizações Sugeridas';
	@override String get deviceGps => 'GPS do Dispositivo';
	@override String peerGps({required Object device}) => 'GPS de ${device}';
	@override String receiverGps({required Object receiver}) => 'GPS de ${receiver}';
	@override String get liveGps => 'Localização GPS em tempo real';
	@override String liveGpsNow({required Object grid}) => '${grid} agora — atualizada a cada 5 minutos';
	@override String get locating => 'A localizar…';
	@override String get gpsUnavailable => 'Localização indisponível';
	@override String get permissionDenied => 'Permissão de localização negada';
	@override String get permissionBlocked => 'Permissão de localização bloqueada';
	@override String get moreDetails => 'Mais Detalhes';
	@override String get stateOrProvince => 'Estado ou Província (opcional)';
	@override String get controlsUnavailableTitle => 'Controlos da atividade indisponíveis';
	@override String get controlsUnavailableReason => 'Estas referências continuam utilizáveis; apenas não foi possível contactar as respetivas atividades.';
	@override String get controlsUnavailableRetry => 'Tentar novamente';
	@override String get county => 'Município (opcional)';
}

// Path: versionLabel
class Translations$versionLabel$pt extends Translations$versionLabel$en {
	Translations$versionLabel$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String version({required Object version}) => 'Versão ${version}';
	@override String patch({required Object patch}) => 'Patch ${patch}';
	@override String build({required Object build}) => 'build ${build}';
}

// Path: notices
class Translations$notices$pt extends Translations$notices$en {
	Translations$notices$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get emptyHistory => 'Ainda não há avisos';
	@override String get webStorageInMemory => 'Este navegador não conseguiu fornecer armazenamento persistente — o registo fica apenas em memória e será PERDIDO quando este separador for fechado. Use uma versão atual do Chrome, Firefox, Safari ou Edge.';
	@override String get webStorageUnreliable => 'Este navegador está a usar um armazenamento alternativo que não é seguro com vários separadores — mantenha apenas um separador aberto, e mantenha a sincronização ativada.';
	@override String get logFromNewerBuildTitle => 'Este registo precisa de uma versão mais recente';
	@override String logFromNewerBuild({required Object storage, required Object understood, required Object location}) => 'O seu registo foi escrito por uma versão mais recente desta app (versão de armazenamento ${storage}; esta entende ${understood}), por isso não pode ser aberto, e os novos contactos não serão guardados. Instale novamente a versão mais recente — ou, se pretendia executar esta build, aponte-a para outra pasta de dados. O registo está em ${location}';
	@override String logFromNewerBuildNoLocation({required Object storage, required Object understood}) => 'O seu registo foi escrito por uma versão mais recente desta app (versão de armazenamento ${storage}; esta entende ${understood}), por isso não pode ser aberto, e os novos contactos não serão guardados. Abra antes este registo com essa versão mais recente.';
	@override String get uncleanQuit => 'Da última vez, esta app fechou antes de terminar de guardar, por isso as suas alterações mais recentes podem estar em falta.';
	@override String get unfinishedImportTitle => 'Uma importação não foi concluída';
	@override String unfinishedImport({required Object filename, required Object total}) => 'Esta app fechou antes de terminar de importar ${filename}, por isso podem faltar alguns dos seus ${total} contactos. Importe o ficheiro novamente para adicionar os restantes: os contactos que já estão no registo são reconhecidos, não são adicionados duas vezes.';
	@override String get quitDuringImportTitle => 'Ainda está a decorrer uma importação';
	@override String quitDuringImport({required Object filename, required Object written, required Object total}) => '${filename} ainda está a ser importado (${written} de ${total} contactos). Se sair agora, a importação para nesse ponto.';
	@override String get quitDuringImportKeep => 'Continuar a importar';
	@override String get quitDuringImportQuit => 'Sair mesmo assim';
	@override String get preferencesRestoredTitle => 'Configurações restauradas a partir de um backup';
	@override String get preferencesRestored => 'Não foi possível ler o ficheiro de configurações, por isso a app restaurou a última cópia válida. O que alterou na sessão anterior pode ter de ser definido novamente. O ficheiro ilegível fica guardado ao lado, com o nome shared_preferences.corrupt-….json.';
	@override String get preferencesResetTitle => 'Configurações repostas';
	@override String get preferencesReset => 'Não foi possível ler o ficheiro de configurações e não havia nenhum backup a que recorrer, por isso a app arrancou com as predefinições. O ficheiro ilegível fica guardado na pasta de dados da app, com o nome shared_preferences.corrupt-….json.';
	@override String autoConnectHeldTitle({required Object name}) => '${name} não foi ligado automaticamente';
	@override String autoConnectHeld({required Object name}) => 'Esta app deixou de responder da última vez que começou a ligar-se a ${name}, por isso desta vez não lhe tocou, para não arriscar que voltasse a acontecer. Verifique se o rádio está ligado e se o cabo está encaixado, e depois pressione Ligar nesse rádio nas Configurações.';
	@override String get keychainMoveTitle => 'Não foi possível mover algumas palavras-passe';
	@override String get keychainMove => 'O Ham2K Power Logger guarda agora as palavras-passe e os logins no porta-chaves com o seu próprio nome, mas ainda não foi possível mover para lá alguns dos seus. Até escolher, continua a usá-los onde estão. Escolha Tentar novamente para repetir a tentativa — o macOS pode pedir a palavra-passe do seu porta-chaves de início de sessão — ou continue sem eles e insira-os novamente onde for necessário.';
	@override String get keychainMoveRetry => 'Tentar novamente';
	@override String get keychainMoveContinue => 'Continuar sem eles';
	@override String get syncAccountReplacedTitle => 'Este Mac está a sincronizar com uma nova conta';
	@override String so2rSplit({required Object radio}) => 'O rádio ${radio} está a operar em split com SO2R.';
	@override String get so2rSplitEnd => 'Terminar split';
	@override String syncAccountReplaced({required Object account, required Object previous}) => 'A app não conseguiu trazer a identidade de sincronização deste Mac quando moveu as palavras-passe no porta-chaves, por isso o servidor de sincronização colocou-o numa nova conta (#${account}) e o seu registo está agora a sincronizar com ela. Para sincronizar antes com a sua conta anterior (#${previous}), vincule novamente este Mac a essa conta nas configurações de Sincronização.';
}

// Path: syncAccount
class Translations$syncAccount$pt extends Translations$syncAccount$en {
	Translations$syncAccount$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String anonymous({required Object id}) => 'Conta Anónima (#${id})';
	@override String pendingConfirmation({required Object email}) => '${email} (confirmação pendente)';
	@override String pendingConfirmationWithId({required Object email, required Object id}) => '${email} (confirmação pendente - #${id})';
}

// Path: deepLink
class Translations$deepLink$pt extends Translations$deepLink$en {
	Translations$deepLink$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get needsAnOperation => 'Inicie primeiro uma operação, depois envie esse contacto novamente';
	@override String get waitingInOperation => 'Esse contacto está à espera na operação por trás deste ecrã';
	@override String get waitingInChasing => 'Esse contacto está à espera em Caça, atrás deste ecrã';
	@override String unknownActivities({required Object refs}) => 'Este dispositivo não tem nenhuma atividade para ${refs}, por isso essas referências ficaram de fora';
	@override String activitiesUnavailable({required Object refs}) => 'Não foi possível contactar as suas atividades, por isso ${refs} ficou de fora — tente esse link novamente';
	@override String askTitle({required Object sender}) => 'Link de ${sender}';
	@override String get askTitleUnknown => 'Link de outra app';
	@override String askTune({required Object where}) => 'Sintonizar o rádio em ${where}?';
	@override String askQso({required Object calls}) => 'Preencher um contacto com ${calls}?';
	@override String askQsoTuned({required Object calls, required Object where}) => 'Preencher um contacto com ${calls} e sintonizar o rádio em ${where}?';
	@override String askOperation({required Object refs}) => 'Abrir a operação de ${refs}, ou iniciar uma se for necessário?';
	@override String get askJoin => 'Pedir para aderir à operação partilhada a que este link se refere?';
	@override String askRemember({required Object sender}) => 'Não voltar a perguntar para links de ${sender}';
	@override String get askRememberUnknown => 'Não voltar a perguntar para links de quaisquer outras apps';
	@override String get allow => 'Permitir';
	@override String get deny => 'Recusar';
}

// Path: confirmDevice
class Translations$confirmDevice$pt extends Translations$confirmDevice$en {
	Translations$confirmDevice$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Confirmar um Dispositivo';
	@override String get codePrompt => 'Insira o código mostrado no dispositivo que quer aderir a esta conta.';
	@override String get code => 'Código';
	@override String get lookUp => 'Consultar';
	@override String get codeNotFound => 'Nenhum pedido corresponde a esse código. Os códigos expiram ao fim de 10 minutos — peça um novo ao outro dispositivo.';
	@override String get linkExpired => 'Esse link expirou. Peça ao outro dispositivo que mostre um novo código QR.';
	@override String areYouSure({required Object device}) => 'Vincular ${device} a esta conta?';
	@override String get unnamedDevice => 'um dispositivo sem nome';
	@override String get grantWarning => 'Poderá ler e alterar todas as operações e QSOs desta conta.';
	@override String get needsSyncTitle => 'Este dispositivo ainda não sincroniza';
	@override String get needsSyncText => 'Ative a sincronização do Ham2K Log Filer e vincule este dispositivo a uma conta antes de este poder admitir outro.';
	@override String get malformedRequest => 'O servidor de sincronização enviou um pedido que esta app não conseguiu ler. Peça ao outro dispositivo que tente novamente.';
	@override String get linkIt => 'Vincular Dispositivo';
}

// Path: switchAccounts
class Translations$switchAccounts$pt extends Translations$switchAccounts$en {
	Translations$switchAccounts$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get noAccountDetails => 'Ainda não há detalhes da conta';
	@override String get currentAccount => 'Conta atual';
	@override String get otherAccounts => 'Outras contas';
	@override String get linkToAnother => 'Vincular a outra conta';
	@override String get linkWithSibling => 'Vincular com outra App Ham2K';
	@override String get linkWithPolo => 'Vincular à conta da versão mais antiga';
	@override String get linkWithSiblingDescription => 'Tem outra app Ham2K instalada. Vincule com a conta que ela usa.';
	@override String siblingPrompt({required Object app}) => 'Aprove o pedido em ${app}, depois volte aqui.';
	@override String openSiblingAgain({required Object app}) => 'Abrir ${app} novamente';
	@override String get siblingNoGrant => 'Não funcionou? Abra-a novamente, ou volte atrás e vincule de outra forma.';
	@override String siblingOpenFailed({required Object app}) => 'Não foi possível abrir ${app}.';
	@override String siblingLinkRenewed({required Object app}) => 'O link expirou e há um novo pronto — abra ${app} novamente.';
	@override String get tryAgain => 'Tentar novamente';
	@override String get linkWithQr => 'Vincular com um código QR';
	@override String get linkWithQrDescription => 'Leia-o com um dispositivo que já usa a conta';
	@override String get linkWithEmail => 'Vincular com um endereço de email';
	@override String get linkWithEmailDescription => 'Confirme com um código ou um link por email';
	@override String get enterEmailPrompt => 'Insira o endereço de email da conta que quer que este dispositivo use.';
	@override String get emailAddress => 'Endereço de email';
	@override String get linkAccount => 'Vincular conta';
	@override String get copiedCode => 'Código copiado para a área de transferência';
	@override String get copyCode => 'Copiar código';
	@override String codePrompt({required Object email}) => 'Abra a app Ham2K num dispositivo já vinculado a ${email} e insira este código para aprovar o pedido:';
	@override String get waitingForConfirmation => 'A aguardar confirmação…';
	@override String get sendEmailInstead => 'Enviar antes um email de confirmação';
	@override String emailSent({required Object email}) => 'Foi enviado um email para ${email}. Abra-o e confirme o pedido para vincular este dispositivo.';
	@override String get resendEmail => 'Reenviar email';
	@override String get qrPrompt => 'Leia este código QR com um dispositivo já vinculado à conta que pretende — por exemplo, com uma app Ham2K no seu telemóvel.';
	@override String get serverUnreachable => 'Não foi possível contactar o servidor de sincronização. Tente novamente mais tarde.';
	@override String get emailRequired => 'Insira um endereço de email para vincular.';
	@override String noAccountForEmail({required Object email}) => 'Nenhuma conta encontrada para ${email}.';
	@override String serverRejected({required Object error}) => 'O servidor de sincronização rejeitou o pedido: ${error}';
	@override String get noLinkCode => 'O servidor de sincronização não devolveu um código de vinculação. Tente novamente mais tarde.';
	@override String get noConfirmationCode => 'O servidor de sincronização não enviou um código de confirmação. Tente novamente mais tarde.';
	@override String get switchNotAccepted => 'Essa conta não aceitou a mudança. Tente antes vinculá-la com um endereço de email.';
	@override String get requestFailed => 'Ocorreu um erro ao comunicar com o servidor de sincronização. Tente novamente mais tarde.';
	@override String qsoCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} QSO',
		other: '${count} QSOs',
	);
	@override String operationCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} operação',
		other: '${count} operações',
	);
}

// Path: qsonImport
class Translations$qsonImport$pt extends Translations$qsonImport$en {
	Translations$qsonImport$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Importar Operação QSON';
	@override String get description => 'Criar uma nova operação a partir de um ficheiro QSON, tal como o Modo de Desenvolvedor o exporta aqui ou no PoLo.';
	@override String importing({required Object filename}) => 'A importar ${filename}…';
	@override String failed({required Object filename, required Object error}) => 'Não foi possível importar ${filename}: ${error}';
	@override String pickerFailed({required Object error}) => 'Não foi possível abrir um ficheiro para importar: ${error}';
	@override String notUtf8({required Object filename}) => '${filename} não é texto UTF-8, por isso não é um ficheiro QSON';
	@override String notJson({required Object filename}) => '${filename} não é um ficheiro JSON, por isso não é um ficheiro QSON';
	@override String notOperation({required Object filename}) => '${filename} não contém uma operação QSON';
	@override String get busy => 'Já está a decorrer uma importação. Aguarde que termine antes de iniciar outra.';
}

// Path: adifImport
class Translations$adifImport$pt extends Translations$adifImport$en {
	Translations$adifImport$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Importar QSOs de ADIF';
	@override String reading({required Object filename}) => 'A ler ${filename}…';
	@override String comparing({required Object filename}) => 'A comparar ${filename} com importações anteriores…';
	@override String totalInFile({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} registo',
		other: '${formatted} registos',
	);
	@override String totalInFileUnique({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${total} registos, ${unique} QSO único',
		other: '${total} registos, ${unique} QSOs únicos',
	);
	@override String alreadyLogged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} já no seu registo',
		other: '${formatted} já no seu registo',
	);
	@override String importedBefore({required Object date}) => 'Este ficheiro já foi importado em ${date}';
	@override String get downloadCopy => 'Descarregá-lo';
	@override String copyUnavailable({required Object filename}) => 'Não foi possível descarregar a cópia de ${filename}.';
	@override String noCopyKept({required Object filename}) => 'Não há nenhuma cópia guardada de ${filename}.';
	@override String copySaved({required Object location}) => 'Guardado em ${location}';
	@override String copySavedNamed({required Object names}) => 'Guardado: ${names}';
	@override String deletedSkipped({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} eliminado do seu registo, por isso não volta a ser importado',
		other: '${formatted} eliminados do seu registo, por isso não voltam a ser importados',
	);
	@override String stationCallTitle({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} QSO não indica com que indicativo foi feito',
		other: '${formatted} QSOs não indicam com que indicativo foram feitos',
	);
	@override String get stationCallLabel => 'Importá-los como';
	@override String get stationCallConfirm => 'Continuar';
	@override String willImport({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} será importado',
		other: '${formatted} serão importados',
	);
	@override String newContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} contacto novo',
		other: '${formatted} contactos novos',
	);
	@override String merging({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} será intercalado com um contacto existente',
		other: '${formatted} serão intercalados com contactos existentes',
	);
	@override String get showChanges => 'Mostrar alterações';
	@override String get hideChanges => 'Ocultar alterações';
	@override String replacedValue({required Object field, required Object was, required Object now}) => '${field}: ${was} → ${now}';
	@override String get emptyValue => '(vazio)';
	@override String filledFields({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} campo vazio preenchido',
		other: '${formatted} campos vazios preenchidos',
	);
	@override String moreContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'e mais ${count} contacto',
		other: 'e mais ${formatted} contactos',
	);
	@override String get noReplacements => 'Nada no seu registo é substituído';
	@override String unusable({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} não pode ser importado (sem indicativo)',
		other: '${formatted} não podem ser importados (sem indicativo)',
	);
	@override String flagged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} precisa de uma análise mais atenta',
		other: '${formatted} precisam de uma análise mais atenta',
	);
	@override String missingRefs({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Não foi possível ler as referências e confirmações de ${count} contacto',
		other: 'Não foi possível ler as referências e confirmações de ${formatted} contactos',
	);
	@override String partialRefs({required num count, required Object programs, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'As referências ou confirmações de ${programs} podem estar incompletas em ${count} contacto',
		other: 'As referências ou confirmações de ${programs} podem estar incompletas em ${formatted} contactos',
	);
	@override String get stackingTypesUnknown => 'Os contactos intercalados podem perder uma referência — as atividades não conseguiram indicar que tipos se acumulam. Cancele e tente novamente para evitar isto.';
	@override String get nothingToImport => 'Nada neste ficheiro pode ser importado';
	@override String get confirm => 'Importar';
	@override String importing({required Object filename}) => 'A importar ${filename}…';
	@override String imported({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} contacto importado de ${filename}',
		other: '${formatted} contactos importados de ${filename}',
	);
	@override String failed({required Object filename, required Object error}) => 'Não foi possível importar ${filename}: ${error}';
	@override String notAdif({required Object filename}) => '${filename} não parece ser um ficheiro ADIF';
	@override String get needsManage => 'Só o proprietário ou um gestor desta operação partilhada pode importar ficheiros para ela';
	@override String get needsAccountManage => 'Só o proprietário ou um gestor desta conta pode importar ficheiros para ela';
	@override String stationWarning({required Object calls, required Object station}) => 'Aviso: este ADIF tem QSOs de ${calls}, mas serão importados como ${station} se continuar.';
	@override String get stationCallJoin => ' e ';
	@override String noDate({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} não tem data e não pode ser importado',
		other: '${formatted} não têm data e não podem ser importados',
	);
	@override String activationFound({required Object refs}) => 'Este ficheiro regista uma ativação de ${refs}.';
	@override String get addActivation => 'Adicioná-la a esta operação';
	@override String recordFailed({required Object filename}) => 'Não foi possível guardar o registo da importação de ${filename}, por isso, ao importá-lo novamente, não será indicado que já tinha sido importado.';
	@override String shortfall({required Object written, required Object planned}) => 'Só foi possível aplicar ${written} de ${planned} — o registo mudou enquanto decidia.';
	@override String get busy => 'Já está a decorrer uma importação. Aguarde que termine antes de iniciar outra.';
	@override String tooMany({required Object filename, required Object limit}) => '${filename} tem mais de ${limit} QSOs, o máximo que uma operação pode importar de uma vez.';
	@override String tooManyDeveloper({required Object filename, required Object limit}) => '${filename} tem mais de ${limit} QSOs. Importar um ADIF para uma operação destina-se a adicionar alguns QSOs, não a trazer um registo grande — para isso use a vista de Registos. O modo de desenvolvedor permite importá-lo mesmo assim, se tiver a certeza.';
	@override String get importAnyway => 'Importar mesmo assim';
}

// Path: offline
class Translations$offline$pt extends Translations$offline$en {
	Translations$offline$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get statusOffline => 'Internet: OFFLINE';
	@override String get statusOnline => 'Internet: ligada';
	@override String get noRoute => 'Sem qualquer ligação de rede.';
	@override String get unreachable => 'A rede está a funcionar, mas nenhum servidor responde — muitas vezes é sinal de uma página de login à espera num navegador.';
	@override String get reachable => 'Todos os serviços estão a responder como esperado.';
	@override String get whatStops => 'As consultas, os spots e os ficheiros de dados estão em pausa. O registo e a sincronização nas proximidades não.';
	@override String get servicesTitle => 'Serviços';
	@override String get noServices => 'Ainda nenhum serviço comunicou o seu estado.';
	@override String lastSuccess({required Object when}) => 'Respondeu pela última vez há ${when}';
	@override String get neverSucceeded => 'Ainda não respondeu';
	@override String nextAttempt({required Object when}) => 'Próxima tentativa daqui a ${when}';
	@override String get nextAttemptNow => 'Próxima tentativa iminente';
	@override String get retry => 'Tentar agora';
	@override String get retrying => 'A tentar…';
	@override String get retryReached => 'Novamente online.';
	@override String get retryUnreachable => 'Continua sem resposta.';
	@override String get retryNotAttempted => 'Nada para enviar neste momento.';
	@override String get retryThrottled => 'Tentativa feita agora mesmo — aguarde um momento.';
	@override String get retryDisabled => 'A sincronização está desativada, por isso não há nada com que testar a ligação.';
	@override String get syncService => 'Sincronização Ham2K LoFi';
	@override String get retryInFlight => 'Tentativa já em curso — aguarde.';
}

// Path: exportSettings
class Translations$exportSettings$pt extends Translations$exportSettings$en {
	Translations$exportSettings$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get defaultsDescription => 'Configurações base para todas as exportações, com modelos de nome de ficheiro e de título separados para atividades de referência e outras atividades. Cada tipo de exportação pode ter as suas próprias predefinições ou configurações personalizadas.';
	@override String get referenceActivities => 'Atividades de Referência';
	@override String get otherActivities => 'Outras Atividades';
	@override String get adifFields => 'Campos ADIF';
	@override String get loadFailed => 'Não foi possível carregar as configurações de exportação.';
	@override String get retry => 'Tentar novamente';
	@override String get compactFileNamesDescriptionOn => 'Nomes de ficheiro compactos, como N0CALL@US-1234-20260715.adi.';
	@override String get compactFileNamesDescriptionOff => 'Nomes de ficheiro descritivos, como 2026-07-15 N0CALL at US-1234.adi.';
	@override String get includePrivateDataDescriptionOn => 'A incluir nomes, moradas, emails, notas e localizações precisas nos ficheiros ADIF.';
	@override String get includePrivateDataDescriptionOff => 'A omitir nomes, moradas, emails e notas; a limitar as localizações a grids de seis caracteres.';
	@override String get includeLookupDataDescriptionOn => 'A incluir informações de serviços de consulta de indicativos.';
	@override String get includeLookupDataDescriptionOff => 'A omitir informações de serviços de consulta de indicativos; a manter os valores inseridos manualmente.';
	@override String get customTemplatesDescriptionOn => 'Os seus modelos personalizados estão ativos e podem ser editados abaixo.';
	@override String get customTemplatesDescriptionOff => 'Os modelos predefinidos estão ativos. Os seus modelos personalizados ficam guardados para mais tarde.';
	@override String get type => 'Tipo de exportação';
	@override String get defaults => 'Predefinições';
	@override String get includeLookupData => 'Incluir dados de consulta';
	@override String get customTemplates => 'Modelos personalizados';
	@override String get filenameTemplate => 'Modelo de nome de ficheiro';
	@override String get compactFilenameTemplate => 'Modelo de nome de ficheiro compacto';
	@override String get titleTemplate => 'Modelo de título';
	@override String get adifNotesTemplate => 'Notas de ADIF QSO';
	@override String get adifCommentTemplate => 'Comentários de ADIF QSO';
	@override String get adifQslMessageTemplate => 'Mensagem de QSL ADIF';
	@override String get shared => 'As configurações aplicam-se a todas as extensões que usam este tipo de exportação.';
}

// Path: templateEditor
class Translations$templateEditor$pt extends Translations$templateEditor$en {
	Translations$templateEditor$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get previewLabel => 'Pré-visualização:';
	@override String get reset => 'Repor';
	@override String get docs => 'Documentação de Modelos';
	@override String get preview => 'Pré-visualização de exemplo';
	@override String get reference => 'Referência de modelos';
	@override String get attributes => 'Atributos Disponíveis';
	@override String get filters => 'Filtros';
	@override String get flowControl => 'Controlo de Fluxo';
	@override String get unavailable => 'A pré-visualização fica indisponível até as extensões estarem prontas.';
	@override String get empty => '(resultado vazio)';
}

// Path: fileOpen
class Translations$fileOpen$pt extends Translations$fileOpen$en {
	Translations$fileOpen$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get dropHint => 'Largue o seu ficheiro aqui';
	@override String chooseTitle({required Object filename}) => 'Abrir ${filename}';
	@override String cannotOpen({required Object filename}) => 'Não é possível abrir ${filename}';
	@override String get cannotOpenDetail => 'Não reconhecemos o conteúdo deste ficheiro';
	@override String get installExtension => 'Instalar a extensão';
	@override String get importKeyboardShortcuts => 'Importar como conjunto de atalhos de teclado';
	@override String get importCwMessages => 'Importar como conjunto de mensagens de CW';
	@override String get importVoiceMessages => 'Importar como conjunto de mensagens de voz';
	@override String get importTheme => 'Importar como tema';
	@override String get importIntoLogs => 'Importar para Registos';
	@override String importInto({required Object name}) => 'Importar para ${name}';
	@override String get importAsOperation => 'Importar como nova operação';
	@override String importLayoutInto({required Object view}) => 'Importar como esquema de ${view}';
	@override String get importChaseClaims => 'Importar para Caça';
}

// Path: sharedOperations
class Translations$sharedOperations$pt extends Translations$sharedOperations$en {
	Translations$sharedOperations$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get joined => 'Aderiu a uma operação partilhada';
	@override String joinedFor({required Object owner}) => 'Aderiu a uma operação partilhada de ${owner}';
	@override String get asked => 'Pediu para aderir. O proprietário ou um gestor decidirá';
	@override String askedTo({required Object title, required Object owner}) => 'Pediu para aderir a ${title}. ${owner} ou um gestor decidirá';
	@override String get unknownCode => 'Nenhuma operação partilhada tem esse código de adesão';
	@override String get removed => 'Este dispositivo foi removido dessa operação';
	@override String get rateLimited => 'Demasiadas tentativas. Tente novamente mais tarde';
	@override String rateLimitedFor({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Demasiadas tentativas. Tente novamente daqui a ${count} minuto',
		other: 'Demasiadas tentativas. Tente novamente daqui a ${count} minutos',
	);
	@override String get ownOperation => 'Essa é uma das suas operações';
	@override String get unexpected => 'Não foi possível aderir: a resposta não foi compreendida';
	@override String get noAccount => 'Ative a sincronização nas Configurações para aderir a uma operação partilhada';
	@override String failed({required Object error}) => 'Não foi possível aderir: ${error}';
	@override String get unavailable => 'Não foi possível contactar o servidor de sincronização para aderir';
	@override String get noNearby => 'Nenhum dispositivo nas proximidades tem esse código de adesão, e não é possível contactar o servidor de sincronização';
	@override String request({required Object call}) => '${call} pede para aderir';
	@override String requestTo({required Object call, required Object title}) => '${call} pede para aderir a ${title}';
	@override String get requestOpen => 'Abrir';
	@override String joinedTo({required Object title}) => 'Aderiu a ${title}';
	@override String declinedFor({required Object owner}) => 'O seu pedido para aderir à operação partilhada de ${owner} foi recusado';
	@override String get declined => 'O seu pedido para aderir a uma operação partilhada foi recusado';
	@override String recoverFrom({required Object title, required Object device}) => 'Recuperar ${title} a partir de ${device}?';
	@override String recoverAnyFrom({required Object device}) => 'Recuperar a sua operação partilhada a partir de ${device}?';
	@override String get recover => 'Recuperar';
	@override String get recoverLater => 'Agora Não';
	@override late final Translations$sharedOperations$proposed$pt proposed = Translations$sharedOperations$proposed$pt.internal(_root);
	@override late final Translations$sharedOperations$ended$pt ended = Translations$sharedOperations$ended$pt.internal(_root);
	@override String get noAnswer => 'O dispositivo nas proximidades com esse código de adesão não respondeu. Tente novamente';
	@override late final Translations$sharedOperations$refused$pt refused = Translations$sharedOperations$refused$pt.internal(_root);
}

// Path: diagInfo
class Translations$diagInfo$pt extends Translations$diagInfo$en {
	Translations$diagInfo$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Informações de Diagnóstico';
	@override String get gathering => 'A recolher informações de diagnóstico…';
	@override String get copy => 'Copiar';
	@override String get copied => 'Informações de diagnóstico copiadas para a área de transferência';
	@override String get send => 'Enviar para o servidor';
	@override String get sent => 'Enviado. Obrigado!';
	@override String get notSent => 'Esta build não pode enviar relatórios. Em alternativa, copie o texto e envie-o para nós';
	@override String get sendFailed => 'Não foi possível enviar. Em alternativa, copie o texto e envie-o para nós';
	@override String get offline => 'Está offline. Em alternativa, copie o texto e envie-o para nós';
	@override String get copyFailed => 'Não foi possível copiar. Em alternativa, selecione o texto e copie-o';
}

// Path: wrapped
class Translations$wrapped$pt extends Translations$wrapped$en {
	Translations$wrapped$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => 'Wrapped ${year}';
	@override String get close => 'Fechar o Wrapped';
	@override String get previous => 'Diapositivo anterior';
	@override String get next => 'Diapositivo seguinte';
	@override String shareMessage({required Object year}) => 'O meu ${year} no ar, com o Ham2K Power Logger #Ham2KWrapped';
	@override String fileName({required Object year, required Object slide}) => 'wrapped-${year}-${slide}';
	@override String get shareFailed => 'Não foi possível partilhar o diapositivo. Tente novamente.';
	@override String saveFailed({required Object error}) => 'Não foi possível guardar o diapositivo: ${error}';
	@override String get copyFailed => 'A área de transferência não aceitou a imagem. Tente novamente.';
	@override late final Translations$wrapped$footer$pt footer = Translations$wrapped$footer$pt.internal(_root);
	@override late final Translations$wrapped$intro$pt intro = Translations$wrapped$intro$pt.internal(_root);
	@override late final Translations$wrapped$totals$pt totals = Translations$wrapped$totals$pt.internal(_root);
	@override late final Translations$wrapped$bandsModes$pt bandsModes = Translations$wrapped$bandsModes$pt.internal(_root);
	@override late final Translations$wrapped$activations$pt activations = Translations$wrapped$activations$pt.internal(_root);
	@override late final Translations$wrapped$hunting$pt hunting = Translations$wrapped$hunting$pt.internal(_root);
	@override String programRefs({required Object unit, required Object program}) => '${unit} ${program}';
	@override late final Translations$wrapped$programs$pt programs = Translations$wrapped$programs$pt.internal(_root);
	@override late final Translations$wrapped$people$pt people = Translations$wrapped$people$pt.internal(_root);
	@override late final Translations$wrapped$dxcc$pt dxcc = Translations$wrapped$dxcc$pt.internal(_root);
	@override late final Translations$wrapped$map$pt map = Translations$wrapped$map$pt.internal(_root);
	@override late final Translations$wrapped$distance$pt distance = Translations$wrapped$distance$pt.internal(_root);
	@override late final Translations$wrapped$time$pt time = Translations$wrapped$time$pt.internal(_root);
	@override late final Translations$wrapped$endings$pt endings = Translations$wrapped$endings$pt.internal(_root);
	@override late final Translations$wrapped$support$pt support = Translations$wrapped$support$pt.internal(_root);
	@override late final Translations$wrapped$notice$pt notice = Translations$wrapped$notice$pt.internal(_root);
	@override late final Translations$wrapped$settingsRow$pt settingsRow = Translations$wrapped$settingsRow$pt.internal(_root);
}

// Path: common.list
class Translations$common$list$pt extends Translations$common$list$en {
	Translations$common$list$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String pair({required Object first, required Object second}) => '${first} e ${second}';
	@override String more({required Object first, required Object rest}) => '${first}, ${rest}';
}

// Path: home.nav
class Translations$home$nav$pt extends Translations$home$nav$en {
	Translations$home$nav$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get operations => 'Operações';
	@override String get chase => 'Caça';
	@override String get logs => 'Registos';
	@override String get maps => 'Mapas';
	@override String get settings => 'Configurações';
}

// Path: home.panels
class Translations$home$panels$pt extends Translations$home$panels$en {
	Translations$home$panels$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get operations => 'Lista de Operações';
	@override String get operationsDescription => 'As suas operações, as mais recentes primeiro.';
	@override String get version => 'Versão Atual';
	@override String get versionDescription => 'O logótipo Ham2K, o nome desta app e a build que está a executar.';
}

// Path: home.logs
class Translations$home$logs$pt extends Translations$home$logs$en {
	Translations$home$logs$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Registos';
	@override String get titleFor => 'Registos de';
	@override String get emptyCallsigns => 'Ainda não há QSOs registados';
	@override String emptyQsos({required Object call}) => 'Nenhum QSO para ${call}';
	@override String get mapNoSelection => 'Selecione um QSO para o ver no mapa';
	@override String get searchHint => 'Procurar indicativo ou nome';
	@override String get noSearchMatches => 'Nenhum QSO corresponde ao que procura';
	@override String get readFailed => 'Não foi possível ler este registo';
	@override String get refreshFailed => 'Não foi possível atualizar este registo, por isso é mostrado como estava na última leitura';
	@override String get exportStale => 'Não foi possível atualizar este registo, e uma exportação não incluiria o que mudou entretanto';
	@override late final Translations$home$logs$unreadable$pt unreadable = Translations$home$logs$unreadable$pt.internal(_root);
	@override String get titleAll => 'Todos os Registos';
	@override String get allCallsigns => 'Todos os indicativos';
	@override String get noOperation => 'Não pertence a nenhuma operação';
	@override String get unsavedTitle => 'Alterações não guardadas';
	@override String get unsavedBody => 'Este QSO tem alterações que não guardou.';
	@override String get pendingDeleteBody => 'Este QSO está marcado para eliminação.';
	@override String get editGone => 'Não guardado: esse QSO já não está neste registo.';
	@override String get discard => 'Descartar';
	@override late final Translations$home$logs$sheet$pt sheet = Translations$home$logs$sheet$pt.internal(_root);
	@override late final Translations$home$logs$groupBy$pt groupBy = Translations$home$logs$groupBy$pt.internal(_root);
	@override late final Translations$home$logs$period$pt period = Translations$home$logs$period$pt.internal(_root);
	@override late final Translations$home$logs$periodTitle$pt periodTitle = Translations$home$logs$periodTitle$pt.internal(_root);
	@override late final Translations$home$logs$columns$pt columns = Translations$home$logs$columns$pt.internal(_root);
	@override late final Translations$home$logs$imports$pt imports = Translations$home$logs$imports$pt.internal(_root);
	@override late final Translations$home$logs$qsl$pt qsl = Translations$home$logs$qsl$pt.internal(_root);
	@override late final Translations$home$logs$panels$pt panels = Translations$home$logs$panels$pt.internal(_root);
	@override late final Translations$home$logs$import$pt import = Translations$home$logs$import$pt.internal(_root);
	@override late final Translations$home$logs$review$pt review = Translations$home$logs$review$pt.internal(_root);
}

// Path: chase.station
class Translations$chase$station$pt extends Translations$chase$station$en {
	Translations$chase$station$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Estação de Caça';
	@override String get stationLabel => 'Estação: ';
	@override String get operatorLabel => 'Op: ';
	@override String get noLocation => 'Sem localização';
}

// Path: chase.periodInline
class Translations$chase$periodInline$pt extends Translations$chase$periodInline$en {
	Translations$chase$periodInline$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get today => 'hoje';
	@override String get thisWeek => 'esta semana';
	@override String get last14Days => 'nos últimos 14 dias';
	@override String get thisMonth => 'este mês';
}

// Path: chase.periodStats
class Translations$chase$periodStats$pt extends Translations$chase$periodStats$en {
	Translations$chase$periodStats$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get today => 'Estatísticas de hoje';
	@override String get thisWeek => 'Estatísticas desta semana';
	@override String get last14Days => 'Estatísticas dos últimos 14 dias';
	@override String get thisMonth => 'Estatísticas deste mês';
}

// Path: chase.period
class Translations$chase$period$pt extends Translations$chase$period$en {
	Translations$chase$period$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get today => 'Hoje';
	@override String get thisWeek => 'Esta Semana';
	@override String get last14Days => 'Últimos 14 Dias';
	@override String get thisMonth => 'Este Mês';
}

// Path: chase.goals
class Translations$chase$goals$pt extends Translations$chase$goals$en {
	Translations$chase$goals$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Objetivos de Caça';
	@override String remove({required Object name}) => 'Deixar de caçar ${name}';
	@override String get extensionsTitle => 'Mais programas de caça';
	@override String setSetting({required Object label}) => 'Definir ${label}';
	@override String settingTitle({required Object program, required Object label}) => '${program} ${label}';
	@override String invalidGrid({required Object grid}) => '${grid} não é um grid';
}

// Path: chase.panels
class Translations$chase$panels$pt extends Translations$chase$panels$en {
	Translations$chase$panels$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get logging => 'QSOs';
	@override String get loggingDescription => 'Controlos de registo por cima dos QSOs caçados no período.';
	@override String get info => 'Informações';
	@override String get infoDescription => 'O indicativo que está a ser registado, ou as estatísticas do período.';
	@override String get spots => 'Spots';
	@override String get spotsDescription => 'Estações com spots no ar, prontas a caçar.';
	@override String get map => 'Mapa';
	@override String get mapDescription => 'Os QSOs do período e a estação que está a ser registada.';
}

// Path: chase.claims
class Translations$chase$claims$pt extends Translations$chase$claims$en {
	Translations$chase$claims$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get checking => 'A verificar QSOs para a caça';
	@override String rebuilding({required Object program}) => 'A verificar o registo para ${program}';
	@override String progress({required Object done, required Object total}) => '${done} de ${total} QSOs';
}

// Path: chase.notice
class Translations$chase$notice$pt extends Translations$chase$notice$en {
	Translations$chase$notice$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String newRef({required Object program}) => 'Novo ${program}';
	@override String newRefGuess({required Object program}) => 'Provavelmente novo ${program}';
	@override String newBand({required Object program}) => 'Nova banda ${program}';
	@override String newBandGuess({required Object program}) => 'Provavelmente nova banda ${program}';
	@override String newMode({required Object program}) => 'Novo modo ${program}';
	@override String newModeGuess({required Object program}) => 'Provavelmente novo modo ${program}';
	@override String unconfirmed({required Object program}) => '${program} não confirmado';
	@override String programGuess({required Object notice}) => 'Provavelmente ${notice}';
}

// Path: chase.alerts
class Translations$chase$alerts$pt extends Translations$chase$alerts$en {
	Translations$chase$alerts$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Alertas';
	@override String get newRef => 'Nova referência';
	@override String get newBand => 'Nova banda';
	@override String get newMode => 'Novo modo';
	@override String get unconfirmed => 'Não confirmado';
}

// Path: chase.imports
class Translations$chase$imports$pt extends Translations$chase$imports$en {
	Translations$chase$imports$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String importFrom({required Object label}) => 'Importar ${label}';
	@override String pickTitle({required Object file}) => 'Importar ${file} como';
	@override String done({required Object count, required Object program, required Object file}) => 'Importadas ${count} entradas ${program} de ${file}';
	@override String doneSkipped({required Object count, required Object program, required Object file, required Object skipped}) => 'Importadas ${count} entradas ${program} de ${file}, ignoradas ${skipped} que não foi possível ler';
	@override String nothing({required Object file, required Object program}) => '${file} não tem nada que ${program} possa importar';
	@override String failed({required Object program, required Object file}) => '${program} não conseguiu ler ${file}';
	@override String unreadable({required Object program, required Object skipped, required Object file}) => '${program} não conseguiu ler nenhum dos ${skipped} registos em ${file}';
	@override String noProgram({required Object file}) => 'Nenhum programa de caça importa ${file}';
}

// Path: dialogs.lookupDespiteAssistance
class Translations$dialogs$lookupDespiteAssistance$pt extends Translations$dialogs$lookupDespiteAssistance$en {
	Translations$dialogs$lookupDespiteAssistance$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Consultar online?';
	@override String get body => 'A assistência está desativada para esta operação. Consultar todos os QSOs irá usar serviços online como o QRZ, apenas desta vez.';
	@override String bodyRules({required Object rules}) => 'A assistência está desativada para esta operação para cumprir as regras de ${rules}. Consultar todos os QSOs irá usar serviços online como o QRZ, apenas desta vez.';
	@override String get action => 'Consultar Online';
}

// Path: dialogs.callChange
class Translations$dialogs$callChange$pt extends Translations$dialogs$callChange$en {
	Translations$dialogs$callChange$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String invalidCallsign({required Object call}) => 'Indicativo inválido: ${call}';
	@override String invalidCallsigns({required Object calls}) => 'Indicativos inválidos: ${calls}';
	@override String operatorSoFar({required Object previous, required Object typed}) => '${previous} operou até agora. ${typed} será registado nos novos contactos.';
	@override String operatorNoneSoFar({required Object typed}) => 'Nenhum operador registado até agora. ${typed} será registado nos novos contactos.';
	@override String operatorSeveral({required Object calls, required Object typed}) => 'Esta operação já tem contactos de ${calls}. ${typed} só será registado nos novos.';
	@override String operatorRestamp({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Registar também ${typed} como operador do contacto já registado',
		other: 'Registar também ${typed} como operador de todos os ${count} contactos já registados',
	);
	@override String get operatorSeveralStations => 'Ao usar várias estações no ar, não há suporte para operadores separados';
	@override String get contactsUnreadable => 'Não foi possível ler os contactos desta operação, por isso, ao alterar aqui um indicativo, não será proposta a atualização deles';
	@override String restampFailed({required Object error}) => 'Não foi possível atualizar os contactos já registados, por isso nada foi alterado: ${error}';
	@override String restampShortfall({required Object written, required Object planned}) => '${written} de ${planned} contactos foram atualizados — os restantes já não estão nesta operação';
}

// Path: operation.tabs
class Translations$operation$tabs$pt extends Translations$operation$tabs$en {
	Translations$operation$tabs$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String qsos({required Object count}) => '${count} QSOs';
	@override String get info => 'INFO';
	@override String get spots => 'SPOTS';
	@override String get map => 'MAPA';
	@override String get qsosPlain => 'QSOs';
	@override String get clock => 'Relógio';
	@override String get weather => 'Meteorologia';
	@override String get website => 'Site';
	@override String get remoteScreen => 'Ecrã Remoto';
	@override String get solar => 'Solar';
	@override String get radio => 'Rádio';
	@override String get summaries => 'Resumos da Operação';
}

// Path: operation.positions
class Translations$operation$positions$pt extends Translations$operation$positions$en {
	Translations$operation$positions$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get nobodyYet => 'Ainda não há outras posições de operação a partilhar esta operação.';
	@override String positionLabel({required Object number}) => 'Pos: ${number}';
	@override String operatorLabel({required Object call}) => 'Op: ${call}';
	@override String get unnamedPosition => 'Outra posição';
	@override String get thisDevice => 'A nossa posição de operação';
	@override String get nameIn => ' em ';
	@override String get panelTitle => 'Posições';
	@override String get panelDescription => 'O que cada posição de operação que partilha esta operação está a registar neste momento.';
}

// Path: operation.lifecycle
class Translations$operation$lifecycle$pt extends Translations$operation$lifecycle$en {
	Translations$operation$lifecycle$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get paused => 'Em pausa';
	@override String pausedFor({required Object time}) => 'Em pausa há ${time}';
	@override String get completed => 'Operação Concluída';
	@override String get start => 'Marcar o início';
	@override String get pause => 'Pausar';
	@override String get continueOperation => 'Continuar';
	@override String get restart => 'Reiniciar';
	@override String get exports => 'Exportações';
	@override String get end => 'Terminar operação';
	@override String get moveFailed => 'Não foi possível alterar o estado da operação';
	@override String get started => 'Iniciada';
	@override String get restarted => 'Reiniciada';
	@override String restartedAfter({required Object name, required Object time}) => '${name} após ${time}';
	@override String get finished => 'Terminada';
	@override String finishedWith({required Object name, required Object qsos, required Object time}) => '${name}, com ${qsos} em ${time}';
	@override String lastExportAgo({required Object time}) => 'Última exportação\n${time}';
	@override String lastExportOn({required Object date}) => 'Última exportação em\n${date}';
	@override String get justNow => 'agora mesmo';
	@override String minutesAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'há ${count} minuto',
		other: 'há ${count} minutos',
	);
	@override String hoursAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'há ${count} hora',
		other: 'há ${count} horas',
	);
}

// Path: operation.menu
class Translations$operation$menu$pt extends Translations$operation$menu$en {
	Translations$operation$menu$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get showRstFields => 'Mostrar campos RST';
	@override String get showStateField => 'Mostrar campo de Estado';
	@override String get showGridField => 'Mostrar campo de Grid';
	@override String get showOptionalFields => 'Mostrar campos de registo opcionais';
	@override String get includeOurExchange => 'Incluir a nossa troca nos campos de registo';
	@override String get showDeletedQsos => 'Mostrar QSOs eliminados';
	@override String get showDeletedOps => 'Mostrar operações eliminadas';
	@override String get showQsoNumbers => 'Mostrar Números de QSO';
	@override String get lookupAllQsos => 'Procurar todos os QSOs';
	@override String get loggingSettingsTitle => 'Configurações de Registo';
	@override String get actionsSection => 'Ações';
}

// Path: operation.layout
class Translations$operation$layout$pt extends Translations$operation$layout$en {
	Translations$operation$layout$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Adicionar um Painel';
	@override String get availableSection => 'Painéis disponíveis';
	@override String panelSettings({required Object panel}) => 'Configurações de ${panel}';
	@override String get panelSettingsAction => 'Configurações do Painel';
	@override String get panelImportFile => 'Importar de Ficheiro…';
	@override String get panelExportFile => 'Exportar para Ficheiro…';
	@override String panelFileSaved({required Object location}) => 'Guardado em ${location}';
	@override String panelFileFailed({required Object error}) => 'Não foi possível guardar o ficheiro: ${error}';
	@override String panelFileUnreadable({required Object error}) => 'Não foi possível ler esse ficheiro: ${error}';
	@override String panelImportFailed({required Object panel}) => '${panel} não aceitou esse ficheiro';
	@override String panelMenuFailed({required Object panel, required Object entry}) => '${panel} não conseguiu executar ${entry}';
	@override String panelSettingsFailed({required Object panel}) => '${panel} não conseguiu guardar as suas configurações';
	@override String get viewName => 'Vista da Operação';
	@override String get viewOptions => 'Opções de esquema da vista';
	@override String get viewTitleBuiltIn => 'Esta vista faz parte da app, tal como o seu nome';
	@override String get resetOptions => 'Repor Predefinições';
	@override String get removePane => 'Remover';
	@override String resetPaneConfirm({required Object panel}) => 'Repor ${panel} nas predefinições?';
	@override String get resetPaneConfirmBody => 'O título, o cabeçalho e o tamanho voltam às predefinições. O resto do esquema fica como está.';
	@override String get resetViewConfirm => 'Repor o esquema predefinido desta vista?';
	@override String get resetViewConfirmBody => 'Os painéis voltam à disposição predefinida, e as opções da vista e de cada painel voltam às predefinições.';
	@override String paneOptionsTitle({required Object panel}) => 'Configurações de Esquema de ${panel}';
	@override String get paneTitle => 'Título';
	@override String get paneShowHeader => 'Mostrar cabeçalho';
	@override String get paneShowHeaderTabset => 'Sempre visível enquanto este painel partilha um grupo — é pelo cabeçalho que se chega aos outros';
	@override String get paneInherit => 'Igual à app';
	@override String get searchHint => 'Procurar painéis';
	@override String get noPanelsMatch => 'Nenhum painel corresponde ao que procura.';
	@override String get nothingToAdd => 'Esta vista já tem todos os painéis possíveis';
	@override String addPanel({required Object panel}) => 'Adicionar ${panel}';
	@override String showPreview({required Object panel}) => 'Pré-visualizar ${panel}';
	@override String missingExtension({required Object name}) => 'Falta a extensão "${name}"';
	@override String get missingExtensionEnable => 'Ativar';
	@override String get missingExtensionInstall => 'Instalar…';
	@override String get missingExtensionWontRun => 'Esta versão não pode ser executada. Atualize-a em Configurações › Extensões.';
	@override String get missingExtensionUnavailable => 'Não disponível nesta app';
	@override String get missingExtensionNotInCatalog => 'Não está no catálogo';
	@override String get missingExtensionCatalogUnreachable => 'Não foi possível contactar o catálogo. Tente novamente';
	@override String get missingExtensionFailed => 'Não funcionou. Tente novamente';
	@override String get previewUnavailable => 'Não foi possível mostrar a imagem de pré-visualização deste painel.';
	@override String get nestedPaneTitle => 'Mais';
	@override late final Translations$operation$layout$layouts$pt layouts = Translations$operation$layout$layouts$pt.internal(_root);
	@override String get editLayout => 'Editar Esquema';
	@override String get editingLayout => 'A Editar Esquema';
	@override String get editingLayoutShort => 'A Editar';
	@override String get revertLayout => 'Descartar alterações ao esquema';
	@override String get done => 'Concluído';
	@override String get layoutUnreadableTitle => 'Não foi possível ler o esquema';
	@override String get layoutUnreadableBody => 'Não foi possível ler o seu esquema guardado, por isso está a ser mostrada a disposição predefinida. Esta só substituirá o original quando escolher mantê-la.';
	@override String get layoutUnreadableAction => 'Usar este esquema';
	@override String panelRenderFailed({required Object panel}) => 'Não foi possível mostrar ${panel}';
	@override String panelOverCharacters({required Object panel, required Object max}) => 'Não foi possível mostrar ${panel}: enviou mais de ${max} caracteres';
	@override String panelOverElements({required Object panel, required Object max}) => 'Não foi possível mostrar ${panel}: a sua ilustração tem mais de ${max} elementos';
	@override String panelOverDepth({required Object panel, required Object max}) => 'Não foi possível mostrar ${panel}: a sua ilustração tem mais de ${max} níveis de aninhamento';
	@override String panelNotArtwork({required Object panel}) => 'Não foi possível mostrar ${panel}: a sua ilustração não é autocontida';
	@override String panelOverLayers({required Object panel, required Object max}) => 'Não foi possível mostrar ${panel}: a sua cena tem mais de ${max} camadas';
	@override String panelOverControls({required Object panel, required Object max}) => 'Não foi possível mostrar ${panel}: a sua cena tem mais de ${max} controlos';
	@override String panelOverItems({required Object panel, required Object max}) => 'Não foi possível mostrar ${panel}: parte da sua cena tem mais de ${max} entradas';
	@override String panelOverStringLength({required Object panel, required Object max}) => 'Não foi possível mostrar ${panel}: um texto da cena tem mais de ${max} caracteres';
	@override String panelOverLayoutDepth({required Object panel, required Object max}) => 'Não foi possível mostrar ${panel}: o seu esquema tem mais de ${max} níveis de aninhamento';
	@override String get panelRenderRetry => 'Tentar novamente';
	@override String get panelActionFailed => 'A ação desse painel falhou. Tente novamente.';
	@override late final Translations$operation$layout$panels$pt panels = Translations$operation$layout$panels$pt.internal(_root);
	@override String get htmlPanelUnsupported => 'Este painel precisa de uma vista web, que esta plataforma não disponibiliza';
	@override String get htmlPanelUnsupportedOnWeb => 'Este painel precisa de um ambiente isolado que a versão web não consegue disponibilizar';
}

// Path: operation.export
class Translations$operation$export$pt extends Translations$operation$export$en {
	Translations$operation$export$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Exportações da Operação';
	@override String titleWithCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Exportações da Operação: ${n} QSO',
		other: 'Exportações da Operação: ${n} QSOs',
	);
	@override String get logTitle => 'Exportações do Registo';
	@override String get chaseTitle => 'Exportações de Caça';
	@override String get filesTitle => 'Exportações de Ficheiros';
	@override String get cloudSync => 'Sincronização na Nuvem Ham2K';
	@override String get syncNow => 'Sincronizar Agora';
	@override String get syncOff => 'A sincronização está desativada';
	@override String syncFailed({required Object error}) => 'A sincronização falhou: ${error}';
	@override String get syncNotRun => 'A sincronização não foi executada. Verifique a Sincronização na Nuvem Ham2K nas Configurações.';
	@override String get syncedOperation => 'A operação está sincronizada';
	@override String get unsyncedOperation => 'A operação tem alterações por sincronizar';
	@override String qsosInOperation({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} QSO nesta operação',
		other: '${n} QSOs nesta operação',
	);
	@override String qsosToExport({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} QSO para exportar',
		other: '${n} QSOs para exportar',
	);
	@override String get progressTitle => 'A exportar';
	@override String progressCount({required num count, required Object done, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${done} de ${n} QSO',
		other: '${done} de ${n} QSOs',
	);
	@override String qsosSynced({required Object total}) => 'Todos os ${total} QSOs estão sincronizados';
	@override String qsosPending({required Object pending, required Object total}) => '${pending} de ${total} QSOs por sincronizar';
	@override String eventsSynced({required Object total}) => '${total} marcadores de evento sincronizados';
	@override String eventsPending({required Object pending, required Object total}) => '${pending} de ${total} marcadores de evento pendentes';
	@override String get loading => 'A carregar opções de exportação…';
	@override String get noOptions => 'Nenhum formato de exportação disponível (o ambiente de execução das extensões ainda está a arrancar?)';
	@override String get nothingLogged => 'Ainda não há nada para exportar — esta operação não tem QSOs.';
	@override String get share => 'Partilhar';
	@override String saveFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Guardar ${n} ficheiro',
		other: 'Guardar ${n} ficheiros',
	);
	@override String shareFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Partilhar ${n} ficheiro',
		other: 'Partilhar ${n} ficheiros',
	);
	@override String exportFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Exportar ${n} ficheiro',
		other: 'Exportar ${n} ficheiros',
	);
	@override String downloadFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Descarregar ${n} ficheiro',
		other: 'Descarregar ${n} ficheiros',
	);
	@override String saveCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Guardar ${n} ficheiro combinado',
		other: 'Guardar ${n} ficheiros combinados',
	);
	@override String saveAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Guardar ${n} ficheiro',
		other: 'Guardar todos os ${n} ficheiros',
	);
	@override String shareCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Partilhar ${n} ficheiro combinado',
		other: 'Partilhar ${n} ficheiros combinados',
	);
	@override String shareAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Partilhar ${n} ficheiro',
		other: 'Partilhar todos os ${n} ficheiros',
	);
	@override String exportCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Exportar ${n} ficheiro combinado',
		other: 'Exportar ${n} ficheiros combinados',
	);
	@override String exportAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Exportar ${n} ficheiro',
		other: 'Exportar todos os ${n} ficheiros',
	);
	@override String downloadCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Descarregar ${n} ficheiro combinado',
		other: 'Descarregar ${n} ficheiros combinados',
	);
	@override String downloadAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Descarregar ${n} ficheiro',
		other: 'Descarregar todos os ${n} ficheiros',
	);
	@override String saveOne({required Object name}) => 'Guardar ${name}';
	@override String shareOne({required Object name}) => 'Partilhar ${name}';
	@override String exportOne({required Object name}) => 'Exportar ${name}';
	@override String downloadOne({required Object name}) => 'Descarregar ${name}';
	@override String stashFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Arquivar ${n} ficheiro',
		other: 'Arquivar ${n} ficheiros',
	);
	@override String stashCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Arquivar ${n} ficheiro combinado',
		other: 'Arquivar ${n} ficheiros combinados',
	);
	@override String stashAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Arquivar ${n} ficheiro',
		other: 'Arquivar todos os ${n} ficheiros',
	);
	@override String get settingsButton => 'Configurações de exportação';
	@override String get settingsTitle => 'Configurações de Exportação';
	@override late final Translations$operation$export$compactFileNames$pt compactFileNames = Translations$operation$export$compactFileNames$pt.internal(_root);
	@override late final Translations$operation$export$includePrivateData$pt includePrivateData = Translations$operation$export$includePrivateData$pt.internal(_root);
	@override String get resultTitle => 'Exportação concluída';
	@override String get resultFailedTitle => 'A exportação falhou';
	@override String get resultPartialTitle => 'Exportação incompleta';
	@override String get replaceTitle => 'Substituir os ficheiros existentes?';
	@override String replace({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${names} já está nesta pasta. Substituí-lo?',
		other: '${count} destes ficheiros já estão nesta pasta: ${names}. Substituí-los?',
	);
	@override String get replaceConfirm => 'Substituir';
	@override String notGenerated({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Não foi possível criar este ficheiro:',
		other: 'Não foi possível criar estes ficheiros:',
	);
	@override String saveSuccess({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} ficheiro exportado para ${path}',
		other: '${n} ficheiros exportados para ${path}',
	);
	@override String saveSuccessNamed({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} ficheiro exportado: ${path}',
		other: '${n} ficheiros exportados: ${path}',
	);
	@override String shareSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} ficheiro partilhado',
		other: '${n} ficheiros partilhados',
	);
	@override String downloadSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} ficheiro descarregado',
		other: '${n} ficheiros descarregados',
	);
	@override String exportFailed({required Object error}) => 'A exportação falhou: ${error}';
	@override late final Translations$operation$export$stash$pt stash = Translations$operation$export$stash$pt.internal(_root);
	@override late final Translations$operation$export$push$pt push = Translations$operation$export$push$pt.internal(_root);
}

// Path: operation.spots
class Translations$operation$spots$pt extends Translations$operation$spots$en {
	Translations$operation$spots$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get empty => 'Nenhum spot corresponde aos seus filtros';
	@override String get disabledNoLocal => 'Spots desativados para esta operação, sem entradas manuais';
	@override String get disabledLocalOff => 'Spots desativados para esta operação, ative Spots Locais em Configurações › Spotting';
	@override String error({required Object error}) => 'Falha ao carregar spots: ${error}';
	@override String get unknownBand => 'Outra';
	@override String get auto => 'Automático';
	@override String autoValue({required Object value}) => 'Automático (Atualmente ${value})';
	@override String valueAuto({required Object value}) => '${value} (Auto)';
	@override String get any => 'Qualquer';
	@override String get allBands => 'Todas as Bandas';
	@override String get allModes => 'Todos os Modos';
	@override String get phoneAndCw => 'Fonia e CW';
	@override String spotsCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} spot',
		other: '${count} spots',
	);
	@override String spotsCountFiltered({required Object count, required Object total}) => 'A mostrar ${count} de ${total} spots';
	@override String pendingUpdates({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Atualize para ver ${count} atualização',
		other: 'Atualize para ver ${count} atualizações',
	);
	@override String ageMinutes({required Object minutes}) => '${minutes} minutos';
	@override String get callsOfNote => 'Indicativos Notáveis';
	@override String get yourSpots => 'Os Seus Spots';
	@override String get picks => 'Escolhas dos Assistentes';
	@override String hiddenByAssistants({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} spot ocultado por ${names}',
		other: '${count} spots ocultados por ${names}',
	);
	@override String get showHidden => 'Mostrar';
	@override String get hideHidden => 'Ocultar';
	@override String get allSpots => 'Todos os Spots';
	@override late final Translations$operation$spots$continents$pt continents = Translations$operation$spots$continents$pt.internal(_root);
	@override late final Translations$operation$spots$filters$pt filters = Translations$operation$spots$filters$pt.internal(_root);
	@override String get unavailableTitle => 'Spots indisponíveis';
	@override String unavailableText({required Object sources}) => 'Sem resposta de ${sources}.';
	@override String get failedTitle => 'Erro na fonte de spots';
	@override String failedText({required Object sources}) => 'Erro devolvido por ${sources}.';
	@override String get slideLogIt => 'Registar';
	@override String get slideIgnore => 'Ignorar';
	@override String get slideRestore => 'Restaurar';
	@override late final Translations$operation$spots$logConflict$pt logConflict = Translations$operation$spots$logConflict$pt.internal(_root);
}

// Path: operation.import
class Translations$operation$import$pt extends Translations$operation$import$en {
	Translations$operation$import$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get integrationsTitle => 'Integrações';
	@override String integrationSettingsButton({required Object title}) => 'Configurações de ${title}';
	@override String get manageIntegrationExtensions => 'Gerir as suas extensões de Integração…';
	@override String get importAdifAction => 'Importar QSOs de ADIF';
	@override String get protocolStatusReceiving => 'A receber dados';
	@override String get protocolStatusNoData => 'Sem dados recebidos recentemente';
	@override String protocolBindError({required Object error}) => 'Não foi possível começar a escutar: ${error}';
	@override String get protocolPortShared => 'Porta em uso por outra app';
	@override String captureFailed({required Object error}) => 'Não foi possível guardar os QSOs recebidos; a tentar novamente: ${error}';
	@override String listenFor({required Object program}) => 'Escutar ${program}';
	@override String listenerOffer({required Object program}) => 'Instale a respetiva extensão para capturar os QSOs que o ${program} regista';
	@override String get heardSectionTitle => 'À escuta de QSOs';
	@override String get senderThisComputer => 'Este computador';
	@override String get senderNetwork => 'A rede';
	@override String get senderNothingHeard => 'Ainda nada';
	@override String senderComputer({required Object name, required Object address}) => '${name} (${address})';
	@override String get thisDeviceNoAddress => '(este computador não está em nenhuma rede)';
	@override String senderApps({required Object apps, required Object address}) => '${apps} em ${address}';
	@override String senderAppsThisComputer({required Object apps}) => '${apps} neste computador';
	@override String senderAppsNetwork({required Object apps}) => '${apps} na rede';
	@override String senderAdded({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} QSO adicionado',
		other: '${count} QSOs adicionados',
	);
	@override String senderWaiting({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} QSO em espera',
		other: '${count} QSOs em espera',
	);
	@override String get senderAddToOperation => 'Adicionar à operação';
	@override String get senderAddToChasing => 'Adicionar à Caça';
	@override String get senderStopAdding => 'Parar de adicionar';
	@override String stationMismatch({required Object call}) => 'Registado como ${call}, que não é a estação desta operação';
	@override String stationMismatchChasing({required Object call}) => 'Registado como ${call}, que não é a estação de caça';
	@override String get discardAction => 'Descartar';
	@override String waitingStatus({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} novo QSO de ${programs}',
		other: '${count} novos QSOs de ${programs}',
	);
	@override String get gapDialogTitle => 'Incluir capturas anteriores?';
	@override String gapDialogBody({required Object count}) => 'Foram capturados mais ${count} QSOs anteriormente, antes de uma interrupção nos dados. Incluí-los também?';
	@override String get gapDialogRecentOnly => 'Só os recentes';
	@override String gapDialogIncludeAll({required Object count}) => 'Incluir todos os ${count}';
}

// Path: map.outlineIssue
class Translations$map$outlineIssue$pt extends Translations$map$outlineIssue$en {
	Translations$map$outlineIssue$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get link => 'Problemas?';
	@override String get title => 'Reportar um problema num contorno';
	@override String get reference => 'Que contorno';
	@override String get severity => 'Quão grave é?';
	@override String get minor => 'Pormenor';
	@override String get major => 'Grave';
	@override String get explanation => 'O que está errado?';
	@override String get explanationHint => 'O que o contorno tem de errado, e onde';
	@override String get send => 'Enviar';
	@override String get sending => 'A enviar o seu relatório — obrigado';
	@override String get copy => 'Copiar relatório';
	@override String get notSent => 'Não foi possível enviar o relatório';
	@override String get copied => 'Relatório copiado';
	@override String get notCopied => 'Não foi possível copiar o relatório';
}

// Path: map.postcard
class Translations$map$postcard$pt extends Translations$map$postcard$en {
	Translations$map$postcard$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get button => 'Postal da Operação';
	@override String title({required Object title}) => 'Postal de ${title}';
	@override String get portrait => 'Vertical';
	@override String get landscape => 'Horizontal';
	@override String get square => 'Quadrado';
	@override String get save => 'Guardar…';
	@override String get download => 'Descarregar';
	@override String get share => 'Partilhar';
	@override String get copy => 'Copiar';
	@override String get copied => 'Copiado para a área de transferência';
	@override String saved({required Object path}) => 'Guardado em ${path}';
	@override String downloaded({required Object name}) => '${name} descarregado';
	@override String savedMany({required Object count, required Object path}) => '${count} imagens guardadas em ${path}';
	@override String savedFiles({required Object names}) => 'Guardado: ${names}';
	@override String savePartial({required Object error, required Object names}) => '${error} — já tinha sido guardado: ${names}';
	@override String savePartialFirst({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${error} — a primeira página já tinha sido guardada',
		other: '${error} — as primeiras ${count} páginas já tinham sido guardadas',
	);
	@override String get saveToPhotos => 'Guardar em Fotografias';
	@override String get saveToGallery => 'Guardar na Galeria';
	@override String get saveToFiles => 'Guardar em Ficheiros…';
	@override String get savedToPhotos => 'Guardado em Fotografias';
	@override String savedManyToPhotos({required Object count}) => '${count} imagens guardadas em Fotografias';
	@override String get savedToGallery => 'Guardado na galeria';
	@override String savedManyToGallery({required Object count}) => '${count} imagens guardadas na galeria';
	@override String get photosDenied => 'O acesso a Fotografias está desativado para esta app — permita Adicionar Apenas Fotografias nas Definições';
	@override String get photosRestricted => 'A adição a Fotografias está restringida neste dispositivo, pelo Tempo de Ecrã ou por um perfil do dispositivo';
	@override String downloadedMany({required Object count}) => 'A descarregar ${count} imagens — permita-as se o navegador pedir';
	@override String get mapLeftOut => 'O mapa não carregou, por isso ficou de fora';
	@override String withMapLeftOut({required Object outcome}) => '${outcome} — o mapa não carregou, por isso ficou de fora';
	@override String continued({required Object title}) => '${title} (continuação)';
	@override String get previousPage => 'Página anterior';
	@override String get nextPage => 'Página seguinte';
	@override String pageOf({required Object page, required Object count}) => 'Página ${page} de ${count}';
	@override String bandQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} Q',
		other: '${count} Qs',
	);
	@override String get options => 'Opções do Postal';
	@override String get bandLegend => 'Mostrar legenda de bandas';
	@override String get grayline => 'Mostrar a linha cinzenta';
	@override String get sectionsAndOrder => 'Secções e Ordem do Resumo';
	@override String get sectionDays => 'Cada dia';
	@override String get reset => 'Repor';
	@override String failed({required Object error}) => 'Não foi possível criar o postal: ${error}';
	@override String get mapNotReady => 'O mapa não terminou de carregar. Verifique a ligação e tente novamente.';
	@override String saveFailed({required Object error}) => 'Não foi possível guardar o postal: ${error}';
	@override String get copyFailed => 'A área de transferência não aceitou a imagem. Tente novamente.';
	@override String get shareFailed => 'Não foi possível partilhar o postal. Tente novamente.';
	@override String get fileName => 'postal';
}

// Path: activitiesView.gpsOrReference
class Translations$activitiesView$gpsOrReference$pt extends Translations$activitiesView$gpsOrReference$en {
	Translations$activitiesView$gpsOrReference$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Que localização devemos usar?';
	@override String body({required Object distance, required Object ref}) => 'A sua localização GPS está a ${distance} de ${ref}';
	@override String refBody({required Object ref, required Object distance, required Object other}) => '${ref} está a ${distance} de ${other}';
	@override String get gps => 'Localização GPS';
	@override String get currentGps => 'Localização GPS atual';
	@override String get liveGps => 'Localização GPS em tempo real';
	@override String liveGpsNow({required Object grid}) => '${grid} agora — atualizada a cada 5 minutos';
	@override String get liveGpsFailed => 'Não foi possível alterar a localização GPS em tempo real';
}

// Path: loggingControls.info
class Translations$loggingControls$info$pt extends Translations$loggingControls$info$en {
	Translations$loggingControls$info$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get noQsos => 'Ainda não há QSOs… vamos ao ar!';
	@override String get qsoCountOne => '1 QSO';
	@override String qsoCountOther({required Object count}) => '${count} QSOs';
	@override String qsosInTime({required Object count, required Object time}) => '${count} em ${time}';
	@override String ratePerHour({required Object rate}) => '${rate} QSO/h';
	@override String rateWithSplit({required Object rate, required Object paused, required Object active}) => '${rate} (${paused} em pausa, ${active} ativo)';
	@override String ratePerDay({required Object rate}) => '${rate} QSO/dia';
	@override String sinceLast({required Object time}) => '${time} desde o último';
	@override String ratePer10({required Object rate}) => '${rate} Q/h nos últimos 10';
	@override String ratePer100({required Object rate}) => '${rate} Q/h nos últimos 100';
	@override String distanceTo({required Object distance}) => '${distance} até';
	@override String distanceBearingTo({required Object distance, required Object bearing}) => '${distance} (${bearing}°) até';
	@override String distanceBearingsTo({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) até';
	@override String distanceAway({required Object distance}) => '${distance} de distância';
	@override String distanceBearingAway({required Object distance, required Object bearing}) => '${distance} (${bearing}°) de distância';
	@override String distanceBearingsAway({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) de distância';
	@override String noticeFromScorer({required Object scorer, required Object notice}) => '${scorer}: ${notice}';
	@override String get noticeDupe => 'Duplicado!';
	@override String get noticeNewBand => 'Nova Banda';
	@override String get noticeNewMode => 'Novo Modo';
	@override String get noticeNewDXCC => 'Novo DXCC';
	@override String get noticeNewState => 'Novo Estado';
	@override String get noticeNewProvince => 'Nova Província';
	@override String get noticeNewDay => 'Novo Dia';
	@override String get noticeNewRef => 'Nova Ref';
	@override String get noticeNewMult => 'Novo Mult';
	@override String get noticeNewZone => 'Nova Zona';
	@override String get noticeInvalidMode => 'Modo Errado';
	@override String get noticeInvalidBand => 'Banda Errada';
	@override String get noticeInvalidCategory => 'Não Trabalhável';
	@override String get noticeOverTime => 'Tempo Esgotado';
	@override String get noticeWorkedBefore => 'Já Trabalhado';
	@override String get noticeNewPark => 'Novo Parque';
	@override String get noticeNewSection => 'Nova Secção';
	@override String get noticeBonusStation => 'Estação Bónus!';
	@override String get noticeMissingExchange => 'Sem Troca';
	@override String get noticeInvalidExchange => 'Troca Inválida';
	@override String get noticeUnknownEvent => 'Evento Desconhecido';
	@override String get noticeIncompleteCall => 'Indicativo Incompleto — Não Pontuado';
	@override String get noticeOurGrid => 'Defina o Nosso Grid';
	@override String get noticeRareCounty => 'Município Raro!';
	@override String get noticeOurLocation => 'Defina o Nosso Município';
	@override String get noticeShortGrid => 'Grid Demasiado Curto';
}

// Path: qsoList.find
class Translations$qsoList$find$pt extends Translations$qsoList$find$en {
	Translations$qsoList$find$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String menuItem({required Object shortcut}) => 'Localizar no Registo (${shortcut})';
	@override String get menuItemNoShortcut => 'Localizar no Registo';
	@override String get hint => 'Número de QSO ou indicativo';
	@override String get noMatches => 'Nenhuma correspondência';
	@override String get noOperationQsos => 'Nenhum QSO nesta operação';
	@override String get noPeriodQsos => 'Nenhum QSO neste período';
	@override String get outsideQsosOne => '1 QSO fora desta operação';
	@override String outsideQsosOther({required Object count}) => '${count} QSOs fora desta operação';
	@override String get pastQsosOne => '1 QSO anterior';
	@override String pastQsosOther({required Object count}) => '${count} QSOs anteriores';
}

// Path: callInfo.history
class Translations$callInfo$history$pt extends Translations$callInfo$history$en {
	Translations$callInfo$history$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String last7days({required Object n}) => '${n} nos últimos 7 dias';
	@override String today({required Object n}) => '${n} hoje';
	@override String qsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} QSO',
		other: '${n} QSOs',
	);
}

// Path: settings.theme
class Translations$settings$theme$pt extends Translations$settings$theme$en {
	Translations$settings$theme$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Modo do Tema';
	@override String get system => 'Seguir as definições do sistema';
	@override String get light => 'Claro';
	@override String get dark => 'Escuro';
}

// Path: settings.themeDescription
class Translations$settings$themeDescription$pt extends Translations$settings$themeDescription$en {
	Translations$settings$themeDescription$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get system => 'A seguir as definições do sistema';
	@override String get light => 'Sempre no Modo Claro';
	@override String get dark => 'Sempre no Modo Escuro';
}

// Path: settings.fontScaleOpts
class Translations$settings$fontScaleOpts$pt extends Translations$settings$fontScaleOpts$en {
	Translations$settings$fontScaleOpts$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get smallestMinusMinus => 'Mínimo--';
	@override String get smallestMinus => 'Mínimo-';
	@override String get smallest => 'Mínimo';
	@override String get smaller => 'Menor';
	@override String get normal => 'Normal';
	@override String get larger => 'Maior';
	@override String get largest => 'Máximo';
	@override String get largestPlus => 'Máximo+';
	@override String get largestPlusPlus => 'Máximo++';
}

// Path: settings.keepDeviceAwake
class Translations$settings$keepDeviceAwake$pt extends Translations$settings$keepDeviceAwake$en {
	Translations$settings$keepDeviceAwake$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Manter o Dispositivo Acordado';
	@override String get descriptionOn => 'A manter-se acordado na vista de registo ou durante uma sincronização';
	@override String get descriptionOff => 'A suspender como habitualmente';
}

// Path: settings.layoutDensityOpts
class Translations$settings$layoutDensityOpts$pt extends Translations$settings$layoutDensityOpts$en {
	Translations$settings$layoutDensityOpts$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get auto => 'Automática';
	@override String get densest => 'Muito densa';
	@override String get dense => 'Densa';
	@override String get normal => 'Normal';
	@override String get sparse => 'Espaçada';
	@override String get sparsest => 'Muito espaçada';
}

// Path: settings.distanceUnitsOpts
class Translations$settings$distanceUnitsOpts$pt extends Translations$settings$distanceUnitsOpts$en {
	Translations$settings$distanceUnitsOpts$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get kilometers => 'Quilómetros';
	@override String get miles => 'Milhas';
}

// Path: settings.logging
class Translations$settings$logging$pt extends Translations$settings$logging$en {
	Translations$settings$logging$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Registo';
	@override late final Translations$settings$logging$leftieMode$pt leftieMode = Translations$settings$logging$leftieMode$pt.internal(_root);
	@override late final Translations$settings$logging$countryFlags$pt countryFlags = Translations$settings$logging$countryFlags$pt.internal(_root);
	@override late final Translations$settings$logging$countryFlagsDescription$pt countryFlagsDescription = Translations$settings$logging$countryFlagsDescription$pt.internal(_root);
	@override late final Translations$settings$logging$suggestDefaultOperator$pt suggestDefaultOperator = Translations$settings$logging$suggestDefaultOperator$pt.internal(_root);
	@override late final Translations$settings$logging$showBearing$pt showBearing = Translations$settings$logging$showBearing$pt.internal(_root);
	@override late final Translations$settings$logging$showReverseBearing$pt showReverseBearing = Translations$settings$logging$showReverseBearing$pt.internal(_root);
	@override late final Translations$settings$logging$swapLoggingFields$pt swapLoggingFields = Translations$settings$logging$swapLoggingFields$pt.internal(_root);
	@override late final Translations$settings$logging$swapLoggingFieldsDescription$pt swapLoggingFieldsDescription = Translations$settings$logging$swapLoggingFieldsDescription$pt.internal(_root);
	@override late final Translations$settings$logging$trackOpStyle$pt trackOpStyle = Translations$settings$logging$trackOpStyle$pt.internal(_root);
	@override late final Translations$settings$logging$trackOpStyleDescription$pt trackOpStyleDescription = Translations$settings$logging$trackOpStyleDescription$pt.internal(_root);
	@override late final Translations$settings$logging$alwaysShowStyle$pt alwaysShowStyle = Translations$settings$logging$alwaysShowStyle$pt.internal(_root);
	@override late final Translations$settings$logging$autoAdvanceFields$pt autoAdvanceFields = Translations$settings$logging$autoAdvanceFields$pt.internal(_root);
	@override late final Translations$settings$logging$defaultReport$pt defaultReport = Translations$settings$logging$defaultReport$pt.internal(_root);
	@override late final Translations$settings$logging$defaultReportCW$pt defaultReportCW = Translations$settings$logging$defaultReportCW$pt.internal(_root);
	@override String invalidReport({required Object example}) => 'Não é um relatório completo: indique-o em dígitos, como ${example}';
	@override late final Translations$settings$logging$defaultReportFT8$pt defaultReportFT8 = Translations$settings$logging$defaultReportFT8$pt.internal(_root);
	@override late final Translations$settings$logging$numbersRow$pt numbersRow = Translations$settings$logging$numbersRow$pt.internal(_root);
	@override late final Translations$settings$logging$numbersRowExtra$pt numbersRowExtra = Translations$settings$logging$numbersRowExtra$pt.internal(_root);
	@override late final Translations$settings$logging$numbersRowVibrate$pt numbersRowVibrate = Translations$settings$logging$numbersRowVibrate$pt.internal(_root);
	@override String get bands => 'Bandas Preferidas';
	@override String get modes => 'Modos Preferidos';
}

// Path: settings.catServer
class Translations$settings$catServer$pt extends Translations$settings$catServer$en {
	Translations$settings$catServer$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Servidor CAT';
	@override String get description => 'Permitir que outras apps (WSJT-X, programas de registo, etc.) controlem o rádio através do Ham2K Power Logger.';
	@override String get protocol => 'Protocolo';
	@override late final Translations$settings$catServer$protocolOpts$pt protocolOpts = Translations$settings$catServer$protocolOpts$pt.internal(_root);
	@override String get port => 'Porta';
	@override String get openAccess => 'Acesso aberto';
	@override String get openAccessOn => 'Qualquer computador na rede local pode ligar-se.';
	@override String get openAccessOff => 'Só as apps neste computador se podem ligar.';
	@override String get allowTransmit => 'Permitir que as apps transmitam';
	@override String allowTransmitOn({required Object minutes}) => 'As apps podem acionar o PTT do rádio, até ${minutes} minutos de cada vez.';
	@override String allowTransmitOnNetwork({required Object minutes}) => 'As apps em qualquer computador na rede local podem acionar o PTT do rádio, até ${minutes} minutos de cada vez.';
	@override String get allowTransmitOff => 'As apps não podem acionar o PTT do rádio. Use VOX ou a configuração de PTT própria delas.';
	@override String get allowTransmitUnsupported => 'Não é possível acionar o PTT do rádio do VFO Principal a partir do Ham2K Power Logger, por isso as apps não podem transmitir através dele.';
	@override String get off => 'Desativado.';
	@override String starting({required Object protocol}) => '${protocol}, a iniciar…';
	@override String listening({required Object protocol, required Object port, required Object clients}) => '${protocol} na porta ${port}. Clientes ligados: ${clients}.';
	@override String listeningNoRadio({required Object protocol, required Object port}) => '${protocol} na porta ${port}, mas não há nenhum rádio do VFO Principal ligado.';
	@override String failed({required Object protocol, required Object port, required Object error}) => '${protocol} não consegue escutar na porta ${port}: ${error}';
	@override String portInUse({required Object protocol, required Object port}) => '${protocol} não consegue escutar na porta ${port}: outro programa está a usá-la, muitas vezes o próprio ${protocol}. Feche esse programa ou escolha outra porta.';
	@override String portDenied({required Object protocol, required Object port}) => '${protocol} não consegue escutar na porta ${port}: este computador não o permite. Escolha uma porta acima de 1024.';
	@override String stopped({required Object protocol, required Object port}) => '${protocol} deixou de escutar na porta ${port}. A tentar novamente…';
}

// Path: settings.cluster
class Translations$settings$cluster$pt extends Translations$settings$cluster$en {
	Translations$settings$cluster$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cluster DX';
	@override String get description => 'O servidor onde as extensões publicam e leem spots, com sessão iniciada como o operador.';
	@override String get connect => 'Ligar ao cluster';
	@override String get connectOn => 'As extensões ligam-se ao cluster quando precisam';
	@override String get connectOff => 'Nada se liga ao cluster';
	@override String get nodeFilters => 'Definir filtros no cluster';
	@override String get nodeFiltersOn => 'As extensões restringem o que o cluster lhe envia, também para os seus outros programas de cluster';
	@override String get nodeFiltersOff => 'O cluster envia tudo o que os filtros dele para o seu indicativo deixarem passar';
	@override String get console => 'Mostrar Consola';
	@override String get consoleDescription => 'O que o cluster envia, e um lugar para teclar comandos';
	@override String get consoleTitle => 'Consola do Cluster';
	@override String get consoleConnect => 'Ligar';
	@override String get consoleDisconnect => 'Desligar';
	@override String get consoleCommand => 'Comando';
	@override String get consoleEmpty => 'Ainda nada. Ligue-se, ou espere que uma extensão use o cluster.';
	@override String consoleRetry({required Object command}) => 'A enviar novamente: ${command}';
	@override String consoleGaveUp({required Object command, required Object reason}) => 'Não enviado: ${command} (${reason})';
	@override String get server => 'Servidor do Cluster';
	@override String get selectServer => 'Selecionar Servidor';
	@override String get serverOther => 'Outro';
	@override String serverOtherIncomplete({required Object node}) => 'Ainda não inseriu nenhum servidor, por isso os spots vão para ${node}';
	@override String get customHost => 'Servidor';
	@override String get customPort => 'Porta';
	@override String get password => 'Palavra-passe';
	@override String get passwordDescription => 'Só se for necessária';
	@override String passwordStored({required Object node}) => 'Palavra-passe guardada para ${node}';
	@override String get scrollback => 'Linhas mantidas';
	@override String scrollbackOpt({required Object count}) => '${count} linhas';
	@override String get connection => 'Ligação';
	@override String get statusIdle => 'Não ligado. Liga-se quando uma extensão precisar. Toque para testar.';
	@override String statusConnecting({required Object node}) => 'A ligar a ${node}…';
	@override String statusConnected({required Object node, required Object call}) => 'Ligado a ${node} como ${call}.';
	@override String statusFailed({required Object node, required Object reason}) => 'Não foi possível ligar a ${node}: ${reason}';
	@override String get statusUnsupported => 'Não disponível na versão web.';
	@override String get statusOff => 'Desativado. Ative Ligar ao cluster para o usar.';
	@override late final Translations$settings$cluster$errors$pt errors = Translations$settings$cluster$errors$pt.internal(_root);
}

// Path: settings.spotting
class Translations$settings$spotting$pt extends Translations$settings$spotting$en {
	Translations$settings$spotting$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Spotting';
	@override String get respotInterval => 'Re-spot automático a cada';
	@override String minutes({required Object minutes}) => '${minutes} min';
	@override String get autoRespotByDefault => 'Re-spot automático por predefinição';
	@override String get autoRespotByDefaultOn => 'A ativar o re-spot automático depois de qualquer spot publicado';
	@override String get autoRespotByDefaultOff => 'A exigir uma ação do utilizador para ativar o re-spot automático';
	@override String get pulseBeforeRespot => 'Pulsar antes de cada re-spot automático';
	@override String pulseBeforeRespotOn({required Object seconds}) => 'O indicador de Spotting pulsa a azul durante os ${seconds} segundos antes de cada re-spot';
	@override String get pulseBeforeRespotOff => 'Sem pulsar antes de um re-spot automático';
	@override String get localSpots => 'Ativar spots locais';
	@override String get localSpotsDescription => 'Guardar na lista de spots os indicativos que ouve';
	@override String get destinations => 'Destinos';
	@override String get destinationAll => 'Todos os spots';
	@override String get destinationQrvQrt => 'Apenas QRV e QRT';
	@override String get destinationExceptAuto => 'Todos exceto re-spots automáticos';
	@override String get destinationNone => 'Não enviar spots';
}

// Path: settings.radio
class Translations$settings$radio$pt extends Translations$settings$radio$en {
	Translations$settings$radio$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Controlo CAT';
	@override String get loggingAndCat => 'Registo e CAT';
	@override String get tuningSection => 'Sintonia';
	@override String get keyerSection => 'Keyer';
	@override String get servicesSection => 'Serviços';
	@override String get stationConfigurationSection => 'Configuração da Estação';
	@override String get moreSettings => 'Mais configurações da estação';
	@override late final Translations$settings$radio$units$pt units = Translations$settings$radio$units$pt.internal(_root);
	@override late final Translations$settings$radio$pttKey$pt pttKey = Translations$settings$radio$pttKey$pt.internal(_root);
	@override late final Translations$settings$radio$smartVfoSnap$pt smartVfoSnap = Translations$settings$radio$smartVfoSnap$pt.internal(_root);
	@override late final Translations$settings$radio$snapDebounce$pt snapDebounce = Translations$settings$radio$snapDebounce$pt.internal(_root);
	@override late final Translations$settings$radio$snapLongMove$pt snapLongMove = Translations$settings$radio$snapLongMove$pt.internal(_root);
	@override late final Translations$settings$radio$snapMinMove$pt snapMinMove = Translations$settings$radio$snapMinMove$pt.internal(_root);
	@override late final Translations$settings$radio$snapMinSpeed$pt snapMinSpeed = Translations$settings$radio$snapMinSpeed$pt.internal(_root);
	@override late final Translations$settings$radio$enterSends$pt enterSends = Translations$settings$radio$enterSends$pt.internal(_root);
	@override late final Translations$settings$radio$keyerSpeed$pt keyerSpeed = Translations$settings$radio$keyerSpeed$pt.internal(_root);
	@override late final Translations$settings$radio$cwMessages$pt cwMessages = Translations$settings$radio$cwMessages$pt.internal(_root);
	@override late final Translations$settings$radio$keyerControl$pt keyerControl = Translations$settings$radio$keyerControl$pt.internal(_root);
	@override late final Translations$settings$radio$voiceMessages$pt voiceMessages = Translations$settings$radio$voiceMessages$pt.internal(_root);
	@override late final Translations$settings$radio$voiceWords$pt voiceWords = Translations$settings$radio$voiceWords$pt.internal(_root);
	@override late final Translations$settings$radio$avoidZeroBeat$pt avoidZeroBeat = Translations$settings$radio$avoidZeroBeat$pt.internal(_root);
	@override late final Translations$settings$radio$zeroBeatRange$pt zeroBeatRange = Translations$settings$radio$zeroBeatRange$pt.internal(_root);
}

// Path: settings.help
class Translations$settings$help$pt extends Translations$settings$help$en {
	Translations$settings$help$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ajuda e Recursos';
	@override String get description => 'Comunidade e apoio';
	@override String get forums => 'Fóruns do Ham2K';
	@override String get forumsDescription => 'Encontre ajuda, dê feedback, discuta ideias…';
	@override String get chat => 'Chat do Ham2K';
	@override String get chatDescription => 'O servidor Discord para a nossa comunidade online';
	@override String get youtube => 'YouTube do Ham2K';
	@override String get youtubeDescription => 'Vídeos e transmissões ao vivo';
	@override String get instagram => 'Instagram do Ham2K';
	@override String get instagramDescription => 'Porque nunca há fotos a mais…';
	@override String get bluesky => 'BlueSky do Ham2K';
	@override String get blueskyDescription => 'Siga-nos para notícias e atualizações';
	@override String get contact => 'Contacte-nos';
	@override String get contactDescription => 'help@ham2k.com — mas tente os Fóruns ou o Chat primeiro!';
}

// Path: settings.exports
class Translations$settings$exports$pt extends Translations$settings$exports$en {
	Translations$settings$exports$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Exportações e Importações';
	@override String get fileOptions => 'Opções de Exportação de Ficheiros';
	@override String get services => 'Serviços';
	@override String serviceAccount({required Object account, required Object identity}) => '${account}: ${identity}';
}

// Path: settings.assistants
class Translations$settings$assistants$pt extends Translations$settings$assistants$en {
	Translations$settings$assistants$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Assistentes';
	@override String get on => 'A observar enquanto uma operação está aberta';
	@override String get off => 'Desativado';
	@override String get connectedApps => 'Apps Ligadas';
	@override String get connectedAppsHint => 'As apps de agentes neste computador, como o Claude ou o Gemini, podem ligar-se ao Ham2K Power Logger através do comando halo-mcp, com a sua aprovação.';
	@override String get setupCommand => 'O comando halo-mcp';
	@override String get setupClaudeCode => 'Adicionar ao Claude Code';
	@override String get setupOtherApps => 'Adicionar a outra app de agentes';
	@override String get setupOtherAppsDescription => 'Copia a entrada mcpServers que o Claude Desktop, o Cursor, o Gemini CLI e outros leem';
	@override String get setupCopied => 'Copiado para a área de transferência';
	@override String get setupNoCommand => 'Esta build do Ham2K Power Logger não inclui o comando halo-mcp.';
	@override String get setupMoveApp => 'O Ham2K Power Logger está a ser executado a partir de uma localização temporária. Mova-o para a pasta Aplicações e abra-o a partir daí para configurar uma app de agentes.';
	@override String connectedAppsPortInUse({required Object port}) => 'Outro programa está a usar a porta ${port}, ou o sistema reserva-a, por isso as apps de agentes não se conseguem ligar.';
	@override String connectedAppsCannotListen({required Object port}) => 'O Ham2K Power Logger não conseguiu escutar na porta ${port}, por isso as apps de agentes não se conseguem ligar. Continua a tentar.';
	@override String get appWatch => 'Apenas observar';
	@override String get appChange => 'Observar e fazer alterações';
	@override String get appRemove => 'Remover';
	@override String appConnected({required Object access}) => '${access} · ligada agora';
	@override String appLauncher({required Object name, required Object launcher}) => '${name}, iniciada por ${launcher}';
}

// Path: settings.agentLink
class Translations$settings$agentLink$pt extends Translations$settings$agentLink$en {
	Translations$settings$agentLink$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String title({required Object name}) => 'Permitir ${name}?';
	@override String body({required Object name}) => '${name} está a pedir para usar o Ham2K Power Logger.';
	@override String bodyLauncher({required Object name, required Object launcher}) => '${name}, iniciada por ${launcher}, está a pedir para usar o Ham2K Power Logger.';
	@override String get watch => 'Observar';
	@override String get watchDetail => 'Ler as suas operações e os respetivos QSOs, os spots, o rádio e o seu equipamento, observar o que faz enquanto regista e mostrar mensagens.';
	@override String get change => 'Fazer alterações';
	@override String get changeDetail => 'Preencher o QSO, marcar spots, controlar o rádio e o equipamento e alterar configurações e esquemas.';
	@override String stoppedWaiting({required Object name}) => '${name} deixou de esperar. Se a permitir, entra da próxima vez que se ligar.';
	@override String get warning => 'Permita apenas uma app que tenha sido iniciada por si. O nome é o que a própria app indica, e pode alterar ou remover o que ela pode fazer em Configurações, em Apps Ligadas.';
	@override String get deny => 'Não Permitir';
	@override String get allow => 'Permitir';
}

// Path: settings.extensionSections
class Translations$settings$extensionSections$pt extends Translations$settings$extensionSections$en {
	Translations$settings$extensionSections$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get activities => 'Atividades';
	@override String get hunting => 'Caça';
	@override String get contests => 'Concursos';
	@override String get lookups => 'Consultas';
	@override String get dashboard => 'Dashboard';
}

// Path: settings.map
class Translations$settings$map$pt extends Translations$settings$map$en {
	Translations$settings$map$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mapas';
	@override late final Translations$settings$map$style$pt style = Translations$settings$map$style$pt.internal(_root);
	@override late final Translations$settings$map$showCallsigns$pt showCallsigns = Translations$settings$map$showCallsigns$pt.internal(_root);
	@override late final Translations$settings$map$showGrayline$pt showGrayline = Translations$settings$map$showGrayline$pt.internal(_root);
	@override late final Translations$settings$map$movement$pt movement = Translations$settings$map$movement$pt.internal(_root);
	@override late final Translations$settings$map$framing$pt framing = Translations$settings$map$framing$pt.internal(_root);
	@override late final Translations$settings$map$styleOpts$pt styleOpts = Translations$settings$map$styleOpts$pt.internal(_root);
}

// Path: settings.integrations
class Translations$settings$integrations$pt extends Translations$settings$integrations$en {
	Translations$settings$integrations$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Integrações';
}

// Path: settings.linkSenders
class Translations$settings$linkSenders$pt extends Translations$settings$linkSenders$en {
	Translations$settings$linkSenders$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Links de Outras Apps';
	@override String get unknownSender => 'Quaisquer outras apps';
	@override String get allowed => 'Permitido';
	@override String get denied => 'Negado';
	@override String get remove => 'Remover';
}

// Path: settings.privacy
class Translations$settings$privacy$pt extends Translations$settings$privacy$en {
	Translations$settings$privacy$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Privacidade';
	@override late final Translations$settings$privacy$shareAppData$pt shareAppData = Translations$settings$privacy$shareAppData$pt.internal(_root);
	@override late final Translations$settings$privacy$shareOpData$pt shareOpData = Translations$settings$privacy$shareOpData$pt.internal(_root);
	@override String get privacyPolicy => 'Política de Privacidade';
	@override String get termsOfService => 'Termos de Serviço';
}

// Path: settings.sync
class Translations$settings$sync$pt extends Translations$settings$sync$en {
	Translations$settings$sync$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sincronização na Nuvem';
	@override String get moreSettings => 'Mais configurações de sincronização';
	@override String get enable => 'Ativar Sincronização';
	@override String get deviceKey => 'Chave do Dispositivo';
}

// Path: settings.peers
class Translations$settings$peers$pt extends Translations$settings$peers$en {
	Translations$settings$peers$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Outros Dispositivos';
	@override String get enable => 'Ligar a outros dispositivos';
	@override String get enableDescription => 'Permitir partilhar operações, registo, CAT e GPS com outros dispositivos através da rede local';
	@override String get bleEnable => 'Ligar por Bluetooth';
	@override String get bleDescription => 'Usar Bluetooth LE para ligar mesmo que não haja rede local';
	@override String get thisDevice => 'Este Dispositivo';
	@override String get deviceName => 'Nome';
	@override String get deviceNameHint => 'Como este dispositivo é visto pelos outros dispositivos';
	@override String get pairedDevices => 'Dispositivos Vinculados';
	@override String get noPairedDevices => 'Ainda não há dispositivos vinculados. Ative esta opção noutro dispositivo desta rede para os vincular.';
	@override String deviceListProblem({required Object error}) => 'Não é possível ler os seus dispositivos vinculados: ${error}';
	@override String get nearby => 'Nas proximidades';
	@override String get connected => 'Ligado';
	@override String get viaBluetooth => 'por Bluetooth';
	@override String get connecting => 'A ligar…';
	@override String get syncing => 'A sincronizar…';
	@override String get waitingForThem => 'A aguardar o outro dispositivo';
	@override String get notConnected => 'Não ligado';
	@override String get wantsToPair => 'quer partilhar esta operação';
	@override String get allow => 'Permitir';
	@override String get link => 'Vincular';
	@override String get reject => 'Rejeitar';
	@override String get forget => 'Esquecer';
	@override String forgetTitle({required Object name}) => 'Esquecer ${name}?';
	@override String get forgetBody => 'Deixará de sincronizar com este dispositivo. Pode voltar a permiti-lo mais tarde, e os contactos já registados são mantidos.';
	@override String pairTitle({required Object name}) => 'Vincular com ${name}';
	@override String get pairBody => 'Este dispositivo está na sua rede local e quer ligar-se.';
	@override String get pairBodyBle => 'Este dispositivo está nas proximidades e quer ligar-se por Bluetooth LE.';
	@override String get pairIdLabel => 'ID do Dispositivo';
	@override String get pairWarning => 'Vincule apenas dispositivos que reconheça. Qualquer dispositivo nesta rede pode enviar um pedido.';
	@override String get pairWarningBle => 'Vincule apenas dispositivos que reconheça. Qualquer dispositivo nas proximidades pode enviar um pedido.';
	@override String problem({required Object error}) => 'Não é possível aceder à rede local: ${error}';
	@override String bleProblem({required Object error}) => 'Bluetooth: ${error}';
	@override String statusConnected({required Object device}) => 'Ligado a ${device}';
	@override String statusLost({required Object device}) => 'Ligação a ${device} perdida';
	@override String statusLeft({required Object device}) => '${device} saiu';
	@override String contactsSkipped({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Não foi possível guardar aqui 1 contacto de ${device}. Foi ignorado para que o resto do registo pudesse sincronizar.',
		other: 'Não foi possível guardar aqui ${formatted} contactos de ${device}. Foram ignorados para que o resto do registo pudesse sincronizar.',
	);
	@override String statusPerma({required Object connected, required Object linked}) => 'Outros Dispositivos: ${connected} de ${linked} ligados';
	@override String get screenEnable => 'Partilhar ecrãs e janelas';
	@override String get screenDescription => 'Permitir que outros dispositivos mostrem ecrãs ou janelas deste computador';
	@override String get screenSources => 'Ecrãs e Janelas';
	@override String get screenRefresh => 'Atualizar a lista';
	@override String get screenUnsupportedPlatform => 'Este dispositivo não pode partilhar o seu ecrã. O macOS pode; qualquer dispositivo pode mostrar um ecrã partilhado por outro.';
	@override String get screenUnsupportedVersion => 'Partilhar um ecrã requer o macOS 12.3 ou posterior. Este dispositivo pode, ainda assim, mostrar um ecrã partilhado por outro.';
	@override String get screenNeedsPermission => 'O macOS precisa da sua permissão para gravar o ecrã antes de esta app poder partilhar um.';
	@override String get screenGrantPermission => 'Pedir permissão';
	@override String get screenRelaunchAfterGranting => 'Permita-o nas Definições do Sistema, em Privacidade e Segurança → Gravação de Ecrã, depois encerre e volte a abrir esta app — o macOS só informa uma app da alteração no arranque seguinte.';
	@override String screenProblem({required Object error}) => 'Partilha de ecrã: ${error}';
	@override String get screenChooseTitle => 'Escolher o Que Partilhar';
	@override String get screenChooseButton => 'Escolher o que partilhar…';
	@override String get screenTabScreens => 'Ecrãs';
	@override String get screenTabApps => 'Apps';
	@override String get screenTabWindows => 'Janelas';
	@override String get screenTabEmpty => 'Não foi encontrado nada deste tipo.';
	@override String get screenSharedSummaryNone => 'Ainda não foi escolhido nada.';
	@override String get screenThisDevice => 'Este dispositivo';
	@override String screenSharedTo({required Object devices}) => 'Mostrado em ${devices}';
	@override String get screenSharedToNobody => 'Não está a ser mostrado';
	@override String screenStopSharing({required Object name}) => 'Deixar de partilhar ${name}';
}

// Path: settings.supporter
class Translations$settings$supporter$pt extends Translations$settings$supporter$en {
	Translations$settings$supporter$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String isSupporter({required Object call}) => '${call} é um Apoiante do Ham2K';
	@override String couldBeSupporter({required Object call}) => '${call} poderia ser um Apoiante do Ham2K';
	@override String get contribute => 'Contribuir';
	@override String badge({required Object year}) => 'Emblema de Apoiante ${year}';
}

// Path: settings.syncPanel
class Translations$settings$syncPanel$pt extends Translations$settings$syncPanel$en {
	Translations$settings$syncPanel$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get subscription => 'Subscrição';
	@override String get subscribe => 'Subscrever';
	@override String get subscribeDescription => 'O plano gratuito sincroniza os seus últimos 7 dias entre dois dispositivos, a velocidade limitada. Uma subscrição sincroniza todas as suas operações entre todos os seus dispositivos, à velocidade máxima.';
	@override String get subscribed => 'Subscrito';
	@override String get subscribedDescription => 'Obrigado por subscrever! Tudo é sincronizado à velocidade máxima entre todos os seus dispositivos. Toque para gerir.';
	@override String get purchasePending => 'Conclua a compra no seu navegador. Aparecerá aqui quando estiver concluída.';
	@override String subscriptionRefused({required Object error}) => 'O servidor de sincronização não aceitou a subscrição: ${error}';
	@override String get purchaseUnavailable => 'As compras ficam associadas à sua conta de sincronização, e não foi possível contactá-la. Tente novamente quando estiver online.';
	@override String get manageUnavailable => 'Não é possível abrir agora a página de gestão da sua subscrição. Uma subscrição comprada num telemóvel é gerida na loja de apps desse telemóvel.';
	@override String get configuration => 'Configuração da Sincronização';
	@override String get enableTitle => 'Sincronizar com o Ham2K Log Filer';
	@override String get enabledDescription => 'A fazer backup e a sincronizar o seu registo entre dispositivos';
	@override String get disabledDescription => 'Desativado — a manter o registo apenas neste dispositivo';
	@override String get syncing => 'A sincronizar';
	@override String get account => 'Conta';
	@override String get refresh => 'Atualizar';
	@override String get switchAccounts => 'Mudar de Conta';
	@override String get switchAccountsDescription => 'Vincular este dispositivo a outra conta com um código QR ou email';
	@override String get connectionRequests => 'Pedidos de Ligação';
	@override String connectionRequestsDescription({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Um dispositivo está à espera de aderir a esta conta',
		other: '${n} dispositivos estão à espera de aderir a esta conta',
	);
	@override String get accountEmailTitle => 'Email da conta';
	@override String accountEmailSent({required Object email}) => 'Confirmação enviada para ${email}. Abra o link nesse email para concluir a alteração.';
	@override String get resendConfirmation => 'Reenviar Email de Confirmação';
	@override String resendConfirmationDescription({required Object email}) => 'A aguardar ${email}';
	@override String accountEmailResent({required Object email}) => 'Enviado novamente para ${email}.';
	@override String get deviceLinked => 'Esse dispositivo está agora vinculado a esta conta.';
	@override String get checking => 'A verificar…';
	@override String get notLinked => 'Ainda não vinculado';
	@override String linkedAccount({required Object account, required Object id}) => '${account} (#${id})';
	@override String get replaceDialogTitle => 'Substituir dados locais?';
	@override String countOperations({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} operação',
		other: '${n} operações',
	);
	@override String countQsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} QSO',
		other: '${n} QSOs',
	);
	@override String get counts => 'Dados Sincronizados';
	@override String countsLocal({required Object qsos, required Object operations}) => 'Este dispositivo: ${qsos} · ${operations}';
	@override String countsPending({required Object items}) => 'A aguardar envio: ${items}';
	@override String countsServer({required Object qsos, required Object operations}) => 'Servidor: ${qsos} · ${operations}';
	@override String get countsLocalChecking => 'Este dispositivo: a verificar…';
	@override String get countsServerChecking => 'Servidor: a verificar…';
	@override String get countsServerUnavailable => 'Servidor: indisponível';
	@override String replaceDialogBody({required Object operations, required Object qsos}) => 'Isto faz backup de ${operations} e ${qsos}, limpa-os deste dispositivo e depois descarrega os dados da conta no seu lugar. O backup fica na base de dados deste dispositivo.';
	@override String get replace => 'Substituir';
	@override String get pendingBannerTitle => 'Nova conta Ham2K Log Filer detetada';
	@override String get pendingBannerBody => 'Mantenha as operações e os QSOs existentes neste dispositivo e intercale-os na conta, ou substitua-os pelos dados da conta (em qualquer dos casos, fica um backup neste dispositivo).';
	@override String get combine => 'Intercalar';
	@override String get authIssueTitle => 'A sincronização não consegue ligar-se';
	@override String get authIssueText => 'O Ham2K Log Filer continua a rejeitar este dispositivo. Verifique o seu indicativo nas configurações de Sincronização.';
	@override String stuckTitle({required Object time}) => 'Registo sem backup desde ${time}';
	@override String get stuckText => 'A sincronização continua a falhar. O que registar fica neste dispositivo até ela ser bem-sucedida.';
	@override String get openSettings => 'Abrir configurações de Sincronização';
}

// Path: settings.accounts
class Translations$settings$accounts$pt extends Translations$settings$accounts$en {
	Translations$settings$accounts$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Contas, Serviços e Fontes de Dados';
	@override String get none => 'Nenhuma extensão ativa com contas';
	@override String get notConfigured => 'Não configurado';
	@override String get connected => 'Ligado';
	@override String get cancelLogin => 'Cancelar login';
	@override String get openInBrowser => 'Abrir no Navegador';
	@override String loggedInAs({required Object identity}) => 'Com sessão iniciada como ${identity}';
	@override String get pressSaveToKeep => 'Pressione Guardar para manter esta conta ligada.';
	@override String connectedTo({required Object label}) => 'Ligado a ${label}';
	@override String get connect => 'Ligar';
	@override String signsInAt({required Object host, required Object extension}) => 'Faz login em ${host}, para ${extension}';
	@override String oauthClientRegisteredTo({required Object owner, required Object extension}) => 'Este login está registado em nome de ${owner}, por isso ${extension} não o pode usar';
	@override String oauthAnsweredByAnother({required Object extension}) => 'Outro serviço respondeu ao login de ${extension}, por isso este foi interrompido';
	@override String get disconnect => 'Desligar';
	@override String get connectedAs => 'Ligado como';
	@override String get test => 'Testar';
	@override String get chooseFile => 'Escolher Ficheiro…';
	@override String get removeFile => 'Remover';
	@override String get noFileChosen => 'Nenhum ficheiro escolhido';
	@override String get fileChosen => 'Ficheiro escolhido';
	@override String fileTooLarge({required Object name, required Object size}) => '${name} é demasiado grande: esta conta aceita um ficheiro de até ${size} KB';
	@override String fileTooLargeBytes({required Object name, required Object size}) => '${name} é demasiado grande: esta conta aceita um ficheiro de até ${size} bytes';
	@override String fileUnreadable({required Object error}) => 'Não foi possível ler esse ficheiro: ${error}';
	@override String fileEmpty({required Object name}) => '${name} está vazio';
	@override String get certificatePassword => 'Palavra-passe deste ficheiro de certificado';
	@override String certificateWrongPassword({required Object name}) => 'A palavra-passe não abre ${name}';
	@override String certificateNoKey({required Object name}) => '${name} não contém nenhuma chave privada, por isso não pode assinar. Guarde novamente o certificado, com a respetiva chave';
	@override String certificateNotPkcs12({required Object name}) => '${name} não é um ficheiro de certificado (.p12)';
	@override String certificateUnsupported({required Object name}) => '${name} contém um certificado com o qual esta app não consegue assinar';
	@override String certificateNotOnDevice({required Object name}) => 'Este dispositivo não tem nenhuma chave para ${name}. Escolha novamente o ficheiro para assinar a partir daqui';
	@override String saveFailed({required Object error}) => 'Falha ao guardar: ${error}';
	@override String loginFailed({required Object error}) => 'Falha no login: ${error}';
	@override String get lookupFailed => 'As contas estão indisponíveis neste momento — tente novamente daqui a pouco';
	@override String get browserLoginTitle => 'Conclua o login no seu navegador';
	@override String get relayLoginWaiting => 'A aguardar que conclua o login — isto continuará automaticamente quando o fizer.';
	@override String get loginNoResponse => 'O login ainda não respondeu a este dispositivo. Se já concluiu no navegador, cancele e tente ligar novamente.';
	@override String get relayLoginNotOpened => 'O Ham2K Power Logger não conseguiu abrir o seu navegador automaticamente. Use o botão abaixo para abrir a página de login.';
	@override String get relayLoginUnavailable => 'Não foi possível contactar o servidor de sincronização necessário para concluir este login. Verifique a sua ligação e tente novamente.';
	@override String get loginIncompleteResponse => 'Essa tentativa de login não foi concluída corretamente. Por favor, tente ligar novamente.';
	@override String tokenExchangeFailed({required Object status}) => 'o serviço de login não aceitou trocar o código (HTTP ${status})';
	@override String tokenExchangeFailedCode({required Object status, required Object code}) => 'o serviço de login não aceitou trocar o código (HTTP ${status}: ${code})';
	@override String get tokenReplyUnreadable => 'o serviço de login respondeu sem os tokens';
	@override String get noKeyringTitle => 'Não é possível guardar os logins das contas';
	@override String get noKeyringText => 'O Ham2K Power Logger não consegue aceder a um serviço de porta-chaves neste computador, por isso os logins das contas não podem ser guardados nem lidos — ligar uma conta falhará até isto estar resolvido. Instale e inicie o **gnome-keyring**, o **KWallet** ou o **KeePassXC**, ou desbloqueie o porta-chaves que já tem, e depois reinicie. O registo, as exportações e os ficheiros de dados não são afetados; a sincronização do registo fica desativada enquanto isto durar.';
	@override String get noKeyringInline => 'Não é possível guardar os logins: o porta-chaves deste computador está inacessível. Instale e inicie o gnome-keyring, o KWallet ou o KeePassXC, ou desbloqueie o que já tem.';
	@override String get noSecureStorageInline => 'Não é possível guardar os logins: o armazenamento seguro deste computador está inacessível.';
}

// Path: settings.station
class Translations$settings$station$pt extends Translations$settings$station$en {
	Translations$settings$station$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Configuração da Estação e Controlo CAT';
	@override String get none => 'Nenhum equipamento configurado';
	@override String get add => 'Adicionar';
	@override String get addTitle => 'Adicionar equipamento';
	@override String get searchHint => 'Procurar equipamento';
	@override String get noMatches => 'Nenhum equipamento corresponde';
	@override String get detectedEquipment => 'Equipamento Detetado';
	@override String discoveryUnavailable({required Object error}) => 'Não é possível escutar à procura de rádios: ${error}';
	@override String get edit => 'Editar equipamento';
	@override String get name => 'Nome';
	@override String get nameDescription => 'Como lhe chama — "Rádio da Esquerda". Opcional.';
	@override String get transport => 'Ligação';
	@override String get transportOther => 'Outra…';
	@override String get speExpertNotes => '- **Feche primeiro o programa Term da SPE.** A porta do amplificador aceita um programa de cada vez, e as suas portas USB e RS-232 não podem ser usadas em simultâneo.\n- **O botão Ligar Amplificador mantém o amplificador ligado.** Levanta a linha DTR da porta e mantém-na alta, como faz o programa da própria SPE, e este amplificador lembra-se disso, pelo que cada ligação volta a levantá-la. Enquanto estiver alta, o interruptor de alimentação do próprio amplificador não o consegue desligar. O botão Desligar Amplificador baixa-a e desliga o amplificador. Sair da app ou retirar o cabo também o pode desligar.\n- **O amplificador escolhe a sua própria banda** a partir do CAT ou dos dados de banda do rádio, tal como faz sem a app. Descer Banda e Subir Banda apenas a mudam à mão, um passo de cada vez.';
	@override String get serialTcpNotes => 'Uma ponte série de rede (ser2net, um servidor de dispositivos série, socat) entrega a porta série do equipamento a um socket TCP, e a app fala com ele através da ponte como se fosse por um cabo. Insira o endereço e a porta da ponte, não os do equipamento.\n\n- **Apenas modo raw.** Uma ponte em modo telnet ou RFC 2217 acrescenta os seus próprios bytes ao fluxo, que o equipamento lê como lixo. No ser2net, defina o accepter da ligação como `tcp` simples, sem `telnet`.\n- **A ponte define a velocidade**, e esta tem de corresponder à do próprio equipamento, como com um cabo. Defina a Velocidade, nas Configurações Avançadas, com o mesmo valor, para que a app ajuste o seu ritmo a essa linha. Uma linha que o equipamento precise de ter mantida, como RTS num Kenwood ou DTR num amplificador SPE, cabe também à ponte mantê-la: a app não a consegue alterar.\n- **Um cliente de cada vez.** A maioria das pontes aceita uma ligação por porta e desliga de imediato qualquer outra. A ligação falha então com o motivo dado pela ponte ou, quando esta não dá nenhum, diz que outra coisa pode estar a usar a porta, como um programa de registo, o WSJT-X ou o rigctld na estação.\n- **A app espera meio segundo depois de ligar** antes de enviar seja o que for, enquanto a ponte abre a porta série: uma ponte descarta o que chegar antes disso.';
	@override String get serialTcpBaudRateDescription => 'A velocidade a que a ponte opera a porta série do rádio: a velocidade CAT do rádio. É a configuração da própria ponte que a define; isto indica à app a rapidez dessa linha.';
	@override String get moreBand => 'Mais';
	@override String get host => 'Endereço';
	@override String get hostDescription => 'O nome de anfitrião ou o endereço IP do rádio na sua rede.';
	@override String get port => 'Porta';
	@override String get hostRequired => 'É necessário um endereço';
	@override String get portInvalid => 'A porta tem de estar entre 1 e 65535';
	@override String get listenPort => 'Escutar na Porta';
	@override String get listenPortDescription => 'A porta para a qual a app que partilha o GPS está configurada para enviar.';
	@override String listeningOn({required Object port}) => 'A escutar na porta ${port}';
	@override String get connect => 'Ligar';
	@override String get disconnect => 'Desligar';
	@override String get stopConnecting => 'Parar tentativa de ligação';
	@override String get remove => 'Remover';
	@override String removeTitle({required Object name}) => 'Remover ${name}?';
	@override String get removeMessage => 'Isto só o remove da app. As configurações do equipamento ficam como estão.';
	@override String unknownType({required Object typeKey}) => 'Tipo de equipamento "${typeKey}" não reconhecido';
	@override String get report => 'Reportar';
	@override String get reportTitle => 'Reportar este rádio';
	@override String get reportIntro => 'Diga-nos que rádio é este na realidade e como correu. O seu relatório torna-se um cartão que a equipa do Ham2K lê, e o que escrever sobre como o pôs a funcionar pode acabar por ajudar o próximo operador com o mesmo rádio.';
	@override String get reportManufacturer => 'Fabricante';
	@override String get reportManufacturerDescription => 'Quem o fabrica — Icom, Yaesu, Kenwood, Elecraft…';
	@override String get reportManufacturerRequired => 'É necessário um fabricante';
	@override String get reportModel => 'Modelo';
	@override String get reportModelDescription => 'O modelo, tal como o próprio rádio lhe chama — "IC-7300", "FT-991A".';
	@override String get reportModelRequired => 'É necessário um modelo';
	@override String get reportOutcome => 'Como correu?';
	@override String get reportOutcomeWorks => 'Funcionou bem';
	@override String get reportOutcomeIssues => 'Funcionou, com problemas';
	@override String get reportOutcomeFails => 'Não funcionou de todo';
	@override String get reportOutcomeRequired => 'Por favor, diga-nos como correu';
	@override String get reportComments => 'Comentários';
	@override String get reportCommentsPlaceholder => 'O que funcionou, o que não funcionou, tudo o que o tenha surpreendido.';
	@override String get reportHints => 'Dicas de resolução de problemas';
	@override String get reportHintsPlaceholder => 'Quer sugerir algumas dicas de resolução de problemas a outros utilizadores?';
	@override String get reportSend => 'Enviar relatório';
	@override String get reportSending => 'A enviar o seu relatório…';
	@override String reportSent({required Object ref}) => 'Obrigado — o seu relatório foi registado como ${ref}.';
	@override String get reportSentNoRef => 'Obrigado — o seu relatório foi enviado.';
	@override String reportFailed({required Object error}) => 'O relatório não foi enviado: ${error}';
	@override String get troubleshootingNotes => 'Notas de Resolução de Problemas';
	@override String get mainVfo => 'VFO Principal';
	@override String get serialPort => 'Porta série';
	@override String get serialPortDescription => 'A porta em que aparece a interface CAT do rádio.';
	@override String get serialPortRequired => 'Escolha uma porta série';
	@override String serialPortOrdinal({required Object n, required Object total}) => 'porta ${n} de ${total}';
	@override String get serialPortSuggested => 'sugerida';
	@override String get serialPortJustNow => 'Ligada recentemente';
	@override String get serialPortNoDriver => 'sem driver';
	@override String get serialDeviceRequest => 'Adicionar um dispositivo USB…';
	@override String get bleDevice => 'Dispositivo Bluetooth LE';
	@override String get bleDeviceDescription => 'A ponte série através da qual o seu rádio está ligado, como um LiNK500MP em Modo 4 ou um adaptador série BLE.';
	@override String get bleScan => 'Procurar dispositivos Bluetooth LE…';
	@override String get bleScanNoneFound => 'Nenhum dispositivo Bluetooth LE encontrado. Verifique se a ponte está ligada, nas proximidades e no seu modo Bluetooth LE (Modo 4 num LiNK500MP).';
	@override String bleScanFailed({required Object reason}) => 'Não foi possível executar a procura de Bluetooth LE: ${reason}';
	@override String get bleOff => 'O Bluetooth está desligado.';
	@override String get bleDenied => 'A permissão de Bluetooth não foi concedida. Permita-a nas definições do sistema e tente novamente.';
	@override String get bleUnsupported => 'Este dispositivo não tem Bluetooth LE.';
	@override String get bleStarting => 'O Bluetooth ainda está a iniciar. Tente novamente daqui a pouco.';
	@override String get bleConnectFailed => 'Não é possível contactar o dispositivo Bluetooth LE. Verifique se está ligado, nas proximidades e sem ligação a outra app.';
	@override String bleNoSerialService({required Object services}) => 'Este dispositivo Bluetooth LE não tem nenhum serviço série que a app reconheça. Por favor, reporte-o com os seus serviços: ${services}';
	@override String get baudRate => 'Velocidade (baud)';
	@override String get baudRateDescription => 'Tem de corresponder ao menu CAT do rádio. Se não corresponder, o rádio devolve lixo e nenhum erro.';
	@override String get serialRtsHigh => 'Manter RTS alto';
	@override String get serialRtsHighDescription => 'Apenas para um rádio que espera pelo RTS antes de responder, como um Yaesu com CAT RTS ativado. Num Digirig, num SignaLink e na maioria dos cabos caseiros, o RTS é o PTT, e mantê-lo alto põe o rádio a transmitir.';
	@override String get serialDtrHigh => 'Manter DTR alto';
	@override String get serialDtrHighDescription => 'Apenas para uma interface CAT alimentada pelo DTR, como alguns cabos RS-232 para o FT-817. Em muitos cabos, o DTR manipula o CW ou aciona o PTT, e mantê-lo alto põe o rádio a transmitir.';
	@override String get serialUsbDriver => 'Driver do chip USB';
	@override String get serialUsbDriverDescription => 'Automático reconhece a maioria dos adaptadores. Escolha o chip apenas para um adaptador que a lista de portas indique não ter driver — a embalagem ou uma lista de dispositivos USB diz qual é.';
	@override String get serialUsbDriverAuto => 'Automático';
	@override String get civAddress => 'Endereço CI-V do rádio';
	@override String get civAddressDescription => 'Em hexadecimal, tal como aparece no menu CI-V do rádio. O IC-705 vem de fábrica com A4.';
	@override String get civAddressInvalid => 'Um endereço CI-V tem dois dígitos hexadecimais, de 01 a FF';
	@override String flexSliceLabel({required Object letter}) => 'Slice ${letter}';
	@override String flexSliceOnThisApp({required Object letter}) => 'Slice ${letter} nesta app';
	@override String flexSliceOnApp({required Object letter, required Object app}) => 'Slice ${letter} em ${app}';
	@override String flexSliceOnAppAt({required Object letter, required Object app, required Object station}) => 'Slice ${letter} em ${app}, em ${station}';
	@override String flexSliceAt({required Object letter, required Object station}) => 'Slice ${letter} em ${station}';
	@override String get flexNewSlice => 'Novo Slice';
	@override String get flexNewSliceRefused => 'O rádio não abriu um novo slice';
	@override String get flexCloseSliceRefused => 'O rádio não fechou o slice';
	@override String get flexStationRefused => 'O rádio recusou esta app como estação';
	@override String flexSliceOtherStation({required Object station}) => 'Sem transmissão: ainda a tentar contactar ${station}, que controla o slice';
	@override String audioProblemOutput({required Object name}) => 'Não é possível escutar aqui: a saída ${name} não está ligada';
	@override String get audioProblemOutputOpen => 'Não é possível escutar aqui: a saída de áudio não abriu';
	@override String get audioProblemRoute => 'Não é possível escutar aqui: esta app não conseguiu encaminhar o seu áudio';
	@override String audioProblemReceiveCard({required Object name}) => 'Não é possível escutar aqui: a placa de som ${name} não está ligada';
	@override String get audioProblemReceiveCardOpen => 'Não é possível escutar aqui: a respetiva placa de som não abriu';
	@override String get audioProblemDaxChannels => 'Não é possível escutar aqui: todos os canais DAX do rádio estão ocupados';
	@override String get audioProblemStream => 'Não é possível escutar aqui: o rádio recusou o seu fluxo de áudio';
	@override String get audioProblemStreamUnanswered => 'Não é possível escutar aqui: o rádio não respondeu ao pedido do seu áudio';
	@override String audioProblemMicrophone({required Object name}) => 'Não é possível falar aqui: o microfone ${name} não está ligado';
	@override String get audioProblemMicrophoneOpen => 'Não é possível falar aqui: o microfone não abriu';
	@override String get audioProblemTalkStream => 'Não é possível falar aqui: o rádio recusou o fluxo do microfone';
	@override String audioProblemTalkCard({required Object name}) => 'Não é possível falar aqui: a placa de som ${name} não está ligada';
	@override String get audioProblemTalkCardOpen => 'Não é possível falar aqui: a respetiva placa de som não abriu';
	@override String get audioProblemTalkCardRefused => 'Não é possível transmitir: o rádio não aceitou o áudio do computador';
	@override String get audioProblemTalkNotReady => 'Ainda não é possível falar aqui: o rádio ainda não aceitou o fluxo do microfone';
	@override String get audioProblemIpv4 => 'O áudio não pode passar por este computador: ligue-se ao rádio por um endereço IPv4';
	@override String get audioProblemEngine => 'O áudio não pode passar por este computador: o motor de áudio desta app não arrancou';
	@override String get flexStationNameComputer => 'Nome no SmartSDR para este computador';
	@override String get flexStationNameDevice => 'Nome no SmartSDR para este dispositivo';
	@override String get flexStationNameDescription => 'O nome sob o qual o SmartSDR e as outras estações do rádio listam os slices desta app. Se ficar vazio, é o nome pelo qual este sistema é conhecido.';
	@override String get flexCloseSlice => 'Fechar Slice';
	@override String get flexSliceInvalid => 'Escolha um dos slices do rádio, de A a H';
	@override String flexSliceMissing({required Object letter}) => 'O slice ${letter} não está em uso neste rádio — escolha outro slice, ou crie-o no SmartSDR';
	@override String get listenToAudio => 'Escutar o Áudio';
	@override String get fullDuplex => 'Full Duplex';
	@override String get fullDuplexOn => 'Os outros slices do rádio continuam a receber enquanto ele transmite';
	@override String get fullDuplexOff => 'Os outros slices do rádio ficam silenciados enquanto ele transmite';
	@override String get fullDuplexRefused => 'O rádio não aceitou alterar o Full Duplex';
	@override String get audioMixing => 'Mistura de Áudio';
	@override String get audioVolume => 'Volume';
	@override String get audioOutput => 'Saída';
	@override String get audioOutputDefault => 'A saída predefinida do sistema';
	@override String audioDevicesUnlisted({required Object name}) => '${name} (não foi possível listar os dispositivos)';
	@override String get audioOnThisComputer => 'Neste Computador';
	@override String get audioOnThisDevice => 'Neste Dispositivo';
	@override String get audioOnTheRadio => 'No Rádio';
	@override String audioThroughCard({required Object name}) => 'Através de ${name}';
	@override String audioMixRadioInSet({required Object set, required Object name}) => '${set}: ${name}';
	@override String audioMixRadioChannel({required Object name, required Object channel}) => '${name} ${channel}';
	@override String get audioBalanceLeftShort => 'E';
	@override String get audioBalanceRightShort => 'D';
	@override String audioBalanceOf({required Object name}) => 'Balanço de ${name}';
	@override String get audioBalanceCentered => 'Centrado';
	@override String audioBalanceLeft({required Object percent}) => '${percent}% à esquerda';
	@override String audioBalanceRight({required Object percent}) => '${percent}% à direita';
	@override String audioMute({required Object name}) => 'Silenciar ${name}';
	@override String audioUnmute({required Object name}) => 'Reativar o som de ${name}';
	@override String get audioMixAllMuted => 'Silenciado';
	@override String audioMixMuted({required Object names}) => 'Silenciados: ${names}';
	@override String receiveAudioOutputMissing({required Object name}) => '${name} (não ligado)';
	@override String get receiveAudioDelay => 'Buffer máximo do áudio de receção';
	@override String get receiveAudioDelayDescription => 'Quanto o áudio se pode atrasar em relação ao rádio para aguentar uma rede congestionada. Mais curto é mais imediato, mas tem cortes mais frequentes, sobretudo por Wi-Fi.';
	@override String get receiveAudioDelay40 => 'Curto, até 40 ms (rede com fios)';
	@override String get receiveAudioDelay100 => 'Médio, até 100 ms';
	@override String get receiveAudioDelay250 => 'Longo, até 250 ms (Wi-Fi)';
	@override String get receiveAudioDelay500 => 'O mais longo, até 500 ms';
	@override String get microphone => 'Microfone';
	@override String get microphoneDefault => 'A entrada predefinida do sistema';
	@override String get channelNotInUse => 'não está em uso';
	@override String get channelHeldByUnknown => 'em uso por outro programa';
	@override String get flexNoSlices => 'Este rádio não reportou nenhum slice — verifique se o SmartSDR está em execução e se este cliente pode subscrever';
	@override String get spectrumUnsupported => 'Este rádio não envia espectro por CAT';
	@override String get spectrumRequiresBaud => 'Requer CAT a 115200 bps';
	@override String get spectrumNoRadio => 'Nenhum rádio ligado';
	@override String get spectrumWaiting => 'A aguardar o espectro do rádio…';
	@override String get spectrumUnavailable => 'A visualização do espectro não está disponível';
	@override String get spectrumScopeUnavailable => 'Este SDR não está disponível';
	@override String spectrumScopeFollows({required Object radio}) => 'Este SDR está a seguir ${radio}';
	@override String get spectrumFlexNoSlice => 'O Flex não tem nenhum slice livre para mostrar a banda deste rádio';
	@override String get spectrumFlexNotConnected => 'O Flex não está ligado';
	@override String get spectrumFlexRefused => 'O Flex não aceitou abrir um slice para mostrar a banda deste rádio';
	@override String get spectrumFlexSliceDisconnected => 'Um dos slices do Flex está desligado';
	@override String get spectrumFlexOwnSlice => 'Este rádio é um dos slices do próprio Flex, com um scope próprio';
	@override String get spectrumNoDaxChannel => 'Todos os canais DAX IQ deste rádio estão em uso';
	@override String get spectrumNoPanadapter => 'Este slice não tem panadapter no rádio';
	@override String spectrumStreamRefused({required Object code}) => 'O rádio recusou um fluxo DAX IQ (erro ${code})';
	@override String get spectrumNoUdp => 'Os dados de espectro do rádio não conseguem chegar a este dispositivo';
	@override String get spectrumTciNoIq => 'Não está a chegar IQ do servidor TCI. O Thetis envia-o a partir da versão 2.10.3.13.';
	@override String get spectrumK4Unavailable => 'Não é possível receber o espectro do K4 pela rede local. A tentar novamente…';
	@override String get spectrumK4RemoteUnavailable => 'Não é possível receber o espectro remoto do K4';
	@override String get spectrumScopeRefused => 'O rádio recusou os comandos do seu scope';
	@override String get spectrumOutOfRange => 'O scope do rádio está definido fora do intervalo que consegue mostrar';
	@override String get spectrumBandUnsupported => 'O scope do rádio não pode ser mostrado nesta banda';
	@override String spectrumCropped({required Object why}) => 'Recortado de um varrimento mais largo. ${why}';
	@override String spectrumCroppedCap({required Object max}) => 'Já estão em execução ${max} varrimentos mais estreitos deste rádio';
	@override String get spectrumNoSweepToSpare => 'O rádio não tem outro varrimento disponível';
	@override String get spectrumSweepFailed => 'Este varrimento mais estreito deixou de funcionar';
	@override String get civScopeAdjust => 'Ajustar automaticamente o bandscope';
	@override String get civScopeAdjustApp => 'Deixar esta app ajustar o bandscope';
	@override String get civScopeAdjustRadio => 'Usar as configurações de bandscope do rádio tal como estão';
	@override String get spectrumSdrNoRadio => 'A aguardar a frequência do rádio vinculado…';
	@override String get spectrumSdrNotConnected => 'O SDR não está ligado';
	@override String get spectrumSdrNoIf => 'Defina a frequência de FI do rádio nas configurações deste SDR';
	@override String get spectrumSdrUnreachable => 'O SDR não consegue sintonizar onde o rádio está, ou outro programa tem-no sintonizado noutro sítio';
	@override String get spectrumSdrServerClosed => 'A ligação ao servidor SDR terminou. Pode estar ocupado, não ter nenhum recetor ligado ou estar inacessível';
	@override String get sdrTuning => 'Entrada de antena';
	@override String get sdrTuningDescription => 'De onde vem o sinal do recetor. Com antena própria, sintoniza-se sozinho para seguir o rádio; na saída de FI do rádio, fica na FI.';
	@override String get sdrTuningIndependent => 'Antena própria';
	@override String get sdrTuningIfTap => 'A saída de FI do rádio';
	@override String get sdrIfHz => 'Frequência de FI (Hz)';
	@override String get sdrIfHzDescription => 'Só para uma saída de FI: a frequência em que a sintonia do rádio fica na FI, como 68330000 num FT-817.';
	@override String get sdrIfInverted => 'A FI está invertida';
	@override String get sdrGainDb => 'Ganho (dB)';
	@override String get sdrGainDbDescription => 'Deixe em branco para o ganho automático do recetor.';
	@override String get sdrOffsetHz => 'Desvio de frequência (Hz)';
	@override String get sdrOffsetHzDescription => 'Somado a cada frequência enviada ao recetor, para um upconverter: 125000000 para um Ham It Up.';
	@override String get sdrPpm => 'Correção de frequência (ppm)';
	@override String get rtlDirectSampling => 'Amostragem direta';
	@override String get rtlDirectSamplingDescription => 'Para HF num RTL-SDR V3 sem upconverter. Um RTL-SDR V4 chega a HF sem isto.';
	@override String get rtlDirectSamplingOff => 'Desativada';
	@override String get rtlDirectSamplingI => 'Ramo I';
	@override String get rtlDirectSamplingQ => 'Ramo Q';
	@override String get rtlTcpNotAServer => 'Isto não é um servidor rtl_tcp';
	@override String get rtlTcpNotes => 'Isto liga-se a um **servidor rtl_tcp executado por si** no computador onde o dongle está ligado.\n\n- **Inicie-o** com `rtl_tcp -a 0.0.0.0` para que outras máquinas lhe consigam chegar; na mesma máquina, basta `rtl_tcp`.\n- **A porta** é 1234, a menos que o tenha iniciado com `-p`.\n- **Um programa de cada vez:** o rtl_tcp serve um único cliente. A app só se liga enquanto houver uma visualização de espectro no ecrã, e liberta-o alguns segundos depois de esta fechar.\n- **No Android**, a app *SDR driver* executa o mesmo servidor no telemóvel.';
	@override String get rspTcpNotes => 'Isto liga-se a um **servidor rsp_tcp executado por si** no computador onde o RSP está ligado, com a API da SDRplay aí instalada.\n\n- **Inicie-o** com `rsp_tcp -a 0.0.0.0`.\n- **A porta** é 1234, a menos que o tenha iniciado com `-p`.\n- **Um programa de cada vez:** o servidor aceita um único cliente. A app só se liga enquanto houver uma visualização de espectro no ecrã.';
	@override String get spyServerNoDevice => 'O SpyServer não tem nenhum recetor ligado';
	@override String get spyServerNotAServer => 'Isto não é um SpyServer, ou não é uma versão com que esta app consiga comunicar';
	@override String get spyServerGarbled => 'Não foi possível ler o fluxo do SpyServer';
	@override String get spyServerNoSpectrum => 'O SpyServer não está a enviar um espectro';
	@override String get spyServerGain => 'Nível de ganho';
	@override String get spyServerGainDescription => 'De 0 até ao nível mais alto do recetor. Deixe em branco para manter o ganho do próprio servidor. Só o primeiro programa ligado ao servidor o pode alterar.';
	@override String get sdrUsbSerial => 'Número de série';
	@override String get sdrUsbSerialDescription => 'Qual o recetor, quando há mais de um ligado. Deixe em branco para usar o primeiro que for encontrado.';
	@override String get sdrUsbGain => 'Nível de ganho';
	@override String get sdrUsbGainDescription => 'De 0 a 21. Deixe em branco para o ganho automático do recetor.';
	@override String sdrUsbOpenFailed({required Object why}) => 'Não foi possível abrir o recetor: ${why}';
	@override String get sdrUsbUnavailable => 'Esta build da app não consegue usar recetores por USB';
	@override String get sdrUsbSdrplayMissing => 'A API da SDRplay não está instalada. Instale o software da SDRplay para este computador e tente novamente';
	@override String get sdrUsbSdrplayOnMac => 'Num Mac, um recetor SDRplay liga-se através do rsp_tcp: adicione-o como SDRplay na rede';
	@override String get sdrUsbLost => 'O recetor parou. Ainda está ligado?';
	@override String get sdrUsbNotes => 'Isto abre o recetor na porta USB deste computador, sem precisar de outro software em execução.\n\n- **Só um programa o pode usar de cada vez.** Feche primeiro o SDR#, o SDR++ ou o SpyServer.\n- **No Windows**, se não for encontrado, o recetor precisa do driver WinUSB: instale-o com o Zadig, ou com o instalador de drivers que vem com o SDR#.\n- **No Linux**, o recetor precisa de uma regra udev para ser aberto sem root, por exemplo em `/etc/udev/rules.d/52-airspy.rules`:\n  `SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"` para um Airspy R2 ou Mini, e `ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"` para um Airspy HF+. Depois desligue-o e volte a ligá-lo.';
	@override String get sdrUsbSdrplayNotes => 'Isto abre um recetor SDRplay através da **API da SDRplay**, que vem com o software da própria SDRplay para Windows e Linux: instale-o primeiro.\n\n- **Só um programa o pode usar de cada vez.** Feche primeiro o SDRuno, o SDRconnect ou o SDR++.\n- **Num Mac**, ligue antes o recetor através do `rsp_tcp` e adicione-o como SDRplay na rede.\n- Um RSPduo é usado como um único recetor, no seu primeiro sintonizador.';
	@override String get spyServerNotes => 'Isto liga-se ao **SpyServer da Airspy**, em execução no computador onde o recetor está ligado, ou a um servidor público.\n\n- **A porta** é 5555, a menos que o `spyserver.config` do servidor indique outra.\n- **O servidor calcula o espectro** e envia algumas dezenas de kilobytes por segundo, por isso também funciona pela internet.\n- **Só o primeiro programa ligado pode ressintonizar o recetor.** Enquanto houver outro ligado, a visualização mostra apenas aquilo em que o recetor já está sintonizado.\n- **Se a ligação se estabelecer e cair de imediato,** o servidor está cheio ou não tem nenhum recetor ligado.';
	@override String get n3fjpNoRig => 'O N3FJP não tem nenhuma interface de rádio configurada, por isso isto segue o que é teclado no N3FJP, não um rádio';
	@override String get winkeyerKeyPort => 'Saída de manipulação';
	@override String get winkeyerKeyPortDescription => 'Em qual das duas tomadas de saída do keyer está ligado o seu rádio.';
	@override String winkeyerKeyPortLabel({required Object n}) => 'Porta ${n}';
	@override String get winkeyerPtt => 'Usar o PTT do keyer';
	@override String get winkeyerPttDescription => 'Aciona a linha de PTT na mesma tomada, para um amplificador ou um rádio que precise dela. Deixe desativado para um rádio manipulado pela sua tomada de manipulador.';
	@override String get winkeyerNoAnswer => 'Nenhum WinKeyer respondeu nesta porta';
	@override String get winkeyerStoppedAnswering => 'O WinKeyer deixou de responder durante o envio; a mensagem foi descartada';
	@override String get icomControlPort => 'Porta de controlo (UDP)';
	@override String get icomControlPortDescription => 'A Control Port (UDP) do rádio — 50001, a menos que tenha sido alterada nas configurações de rede do rádio, ou reencaminhada para outra.';
	@override String get icomSerialPort => 'Porta série (UDP)';
	@override String get icomSerialPortDescription => 'A Serial Port (UDP) do rádio — 50002, a menos que tenha sido alterada nas configurações de rede do rádio, ou reencaminhada para outra.';
	@override String get icomPortsDiffer => 'As portas de controlo e série têm de ser diferentes';
	@override String get radioUser => 'Nome de utilizador do rádio';
	@override String get radioPass => 'Palavra-passe do rádio';
	@override String get radioLoginDescription => 'O login Network → Remote do rádio, não a palavra-passe do seu WiFi.';
	@override String get radioUserRequired => 'É necessário o nome de utilizador de controlo remoto do rádio';
	@override String get connectFailedBridgeClosed => 'A ponte desligou de imediato. Outro programa na estação pode estar a ocupar a porta do rádio: um programa de registo, o WSJT-X ou o rigctld.';
	@override String connectFailedBridgeSaid({required Object said}) => 'A ponte desligou de imediato, dizendo “${said}”.';
	@override String get connectFailedBusy => 'O dispositivo está em uso';
	@override String get connectFailedDenied => 'Acesso negado';
	@override String get connectFailedDevice => 'Dispositivo não encontrado';
	@override String get connectFailedUnsupported => 'Nenhum driver reconhece o chip deste adaptador USB. Se souber qual é o chip, escolha-o em Driver do chip USB, nas Configurações Avançadas.';
	@override String get connectFailedLines => 'Não foi possível manter o RTS/DTR como definido, por isso a porta foi fechada. Outro programa pode ter deixado o controlo de fluxo por hardware ativado — desligue e volte a ligar o cabo.';
	@override String get connectFailedNetwork => 'Não é possível encontrar o rádio na rede. Verifique o endereço e se o rádio está ligado e acessível.';
	@override String connectFailedListenPort({required Object port}) => 'A porta ${port} neste dispositivo já está em uso. Feche o que mais estiver a escutar nela, ou altere a porta.';
	@override String connectFailedListen({required Object port}) => 'Não foi possível escutar na porta ${port}. Escolha uma porta de 1024 a 65535.';
	@override String connectFailedListenDetail({required Object port, required Object detail}) => 'Não foi possível escutar na porta ${port}: ${detail}';
	@override String get gpsdNoDevice => 'O gpsd não tem nenhum recetor GPS';
	@override String gpsdSaid({required Object message}) => 'O gpsd recusou: ${message}';
	@override String get gpsWaiting => 'A aguardar dados NMEA';
	@override String connectFailedReplyPort({required Object port}) => 'A porta ${port} neste dispositivo já está em uso, e é lá que chegam as respostas. Feche o que mais estiver a escutar nela — incluindo outro nó PstRotator — ou altere a porta.';
	@override String get connectFailedTimeout => 'O rádio não respondeu a tempo. Verifique se está ligado e acessível.';
	@override late final Translations$settings$station$models$pt models = Translations$settings$station$models$pt.internal(_root);
	@override late final Translations$settings$station$transports$pt transports = Translations$settings$station$transports$pt.internal(_root);
	@override String get troubleshootingTitle => 'Se o rádio estabelecer ligação mas não mostrar a frequência';
	@override String get ft891Troubleshooting => 'O rádio está a receber comandos mas não responde. Quase sempre é uma destas causas:\n\n- **CAT RTS desativado no rádio, ou Manter RTS alto ativado.** Com o **CAT RTS** ativado (menu **05-08** do FT-891), o rádio fica em silêncio enquanto o RTS está baixo — pode responder uma vez quando a porta abre, e depois nada. Escolher a porta USB do próprio rádio ativa **Manter RTS alto** em Configurações Avançadas. Num Digirig, SignaLink ou na maioria dos cabos caseiros o RTS é o PTT, e mantê-lo alto aciona o seu transmissor: em vez disso, desative o CAT RTS no rádio.\n- **A velocidade tem de corresponder** ao CAT RATE do rádio (menu **05-06**). Se não corresponder, o rádio devolve lixo ou nada, e nunca um erro.\n- **Outra app pode estar a ocupar a porta**: o WSJT-X, o fldigi e o rigctld mantêm-na todos aberta.';
	@override String get yaesuBinaryTroubleshootingTitle => 'Se o rádio estabelecer ligação mas não mostrar a frequência';
	@override String get yaesuBinaryTroubleshooting => 'Este rádio usa o CAT antigo de cinco bytes da Yaesu, e não responde de todo quando algo está errado. Quase sempre é uma destas causas:\n\n- **O cabo tem de converter níveis.** A tomada CAT na traseira não é RS-232 nem USB; precisa de um CT-62 ou de um adaptador equivalente. Um cabo simples de áudio ou de dados não funciona para CAT.\n- **A velocidade tem de corresponder** ao menu CAT RATE do rádio (**#14** num FT-817, **#19** num FT-857 ou FT-897). Se não corresponder, o rádio não devolve nada, e nunca um erro.\n- **Nunca deixe que nada ponha o RTS ou o DTR em nível alto nesta porta.** Na maioria dos cabos para estes rádios essas linhas são o PTT e a manipulação. Uma interface antiga alimentada pelo DTR é a exceção: para essa, ative **Manter DTR alto** em Configurações Avançadas.\n- **Outra app pode estar a ocupar a porta**: o WSJT-X, o fldigi e o rigctld mantêm-na todos aberta.\n\nEste driver foi escrito a partir da tabela CAT publicada pela Yaesu e ainda não foi testado com um destes rádios. Se funcionar só em parte, vale a pena reportar.';
	@override String get tenTecTroubleshootingTitle => 'Se o rádio estabelecer ligação mas não mostrar a frequência';
	@override String get tenTecEagleTroubleshooting => '- **A porta USB-B na traseira é a ligação CAT.** O rádio aparece como uma porta série USB; no Windows precisa do driver USB to UART da Ten-Tec, que aparece no Gestor de Dispositivos como "USB to UART (COMx)".\n- **Outra app pode estar a ocupar a porta**: o WSJT-X, o fldigi e o rigctld mantêm-na todos aberta, e o atualizador de firmware da Ten-Tec também.\n- **Definir a largura do filtro a partir da app retira-a ao botão BW** até o rádio ser desligado e ligado de novo. É assim que o rádio funciona.\n\nEste driver foi escrito a partir do guia de referência do programador da Ten-Tec. Se funcionar só em parte, vale a pena reportar, com a versão de firmware do menu do rádio.';
	@override String get tenTecOrionTroubleshooting => '- **Use um cabo série DB-9 direto** para a porta SERIAL DATA, não um null-modem.\n- **Esta entrada mantém o RTS alto**, porque o Orion usa o RTS e o CTS como handshake. Numa interface que aciona o PTT a partir do RTS, como um Digirig, desative Manter RTS alto em Configurações Avançadas, ou o rádio transmite assim que a app se liga.\n- **O CW a partir da app precisa do keyer interno do rádio ativado.** Com ele desativado, o rádio ignora o que a app envia.\n- **Outra app pode estar a ocupar a porta**: o WSJT-X, o fldigi e o rigctld mantêm-na todos aberta.\n\nEste driver foi escrito a partir do guia de referência do programador da Ten-Tec e ainda não foi testado com um Orion. Se funcionar só em parte, vale a pena reportar, com a versão de firmware do menu do rádio.';
	@override String get tenTecNoCw => 'O firmware deste rádio não aceita CW da app. A Ten-Tec acrescentou-o no firmware 1.366 do Orion.';
	@override String get tenTecKeyerOff => 'O keyer interno do rádio está desativado, por isso o rádio ignora o CW enviado pela app. Ative o keyer no menu do rádio.';
	@override String get guohetecTroubleshootingTitle => 'Se o rádio estabelecer ligação mas não mostrar a frequência';
	@override String get guohetecTroubleshooting => 'O Q900 tem dois protocolos CAT, e esta entrada usa o nativo em vez da imitação do FT-817. Escolha aqui **Guohetec Q900**, não um FT-817 — a imitação suporta menos comandos, e o rádio não diz qual está a usar.\n\n- **O cabo USB-C é a ligação CAT**, e também liga a placa de som. A velocidade não importa nele; a porta ignora o valor definido.\n- **Nunca deixe que nada ponha o RTS ou o DTR em nível alto nesta porta.** Num cabo série essas linhas são o PTT e a manipulação.\n- **Outra app pode estar a ocupar a porta**: o WSJT-X, o fldigi e o rigctld mantêm-na todos aberta.\n- **Um rádio de segunda geração comporta-se de forma diferente** de um de primeira. Mantenha Menu pressionado, depois About: HW 2.0 é a segunda geração.\n\nEste driver foi escrito a partir do protocolo publicado pelo fabricante e ainda não foi testado com um destes rádios. Se funcionar só em parte, vale a pena reportar.';
	@override String get thetisTroubleshootingTitle => 'Se o rádio não estabelece ligação, ou estabelece mas não acompanha';
	@override String get thetisTroubleshooting => 'Isto liga-se ao **Thetis**, o programa que faz o rádio funcionar, e não ao rádio em si: um ANAN não tem CAT próprio.\n\n- **O servidor CAT do Thetis tem de estar em execução.** No Thetis, em Setup → Serial/Network/Midi CAT → Network, marque **Server Running**. Não é o servidor TCI, que é outra coisa.\n- **A porta** é 13013, a menos que a tenha alterado aí.\n- **A partir de outro computador**, o servidor do Thetis tem de escutar no seu endereço de rede em vez de 127.0.0.1, e a firewall desse computador tem de deixar passar a porta.\n- **A potência nominal** é a que sai com excitação máxima: 100 W na maioria dos ANAN, 200 W no 8000DLE, 10 W no 10E. A app define a potência como uma fração dela.\n- **As mensagens de CW saem pelo keyer CWX do Thetis.** Se alguma não sair, abra a janela CWX no Thetis e tente novamente.\n\nEsta entrada foi escrita a partir da referência CAT publicada do Thetis e ainda não foi testada com um rádio. Se funcionar só em parte, vale a pena reportar.';
	@override String get tciTroubleshootingTitle => 'Se o rádio não estabelece ligação, ou estabelece mas não acompanha';
	@override String get thetisTciTroubleshooting => 'Isto liga-se ao **Thetis**, o programa que faz o rádio funcionar, por **TCI**, e não ao rádio em si: um ANAN não tem CAT próprio. O **servidor TCI** do Thetis tem de estar em execução; configura-se no Setup do Thetis, à parte do seu servidor CAT TCP/IP. O scope de banda precisa do Thetis 2.10.3.13 ou posterior.';
	@override String get expertSdrTciTroubleshooting => 'Isto liga-se ao **ExpertSDR3**, o programa que faz o rádio funcionar, por **TCI**. O **servidor TCI** do ExpertSDR3 tem de estar ativado nas respetivas configurações.';
	@override String get tciTroubleshooting => '- **A porta** é 50001, a menos que a tenha alterado aí. O ExpertSDR2 usava 40001.\n- **A partir de outro computador**, o servidor tem de escutar no seu endereço de rede em vez de 127.0.0.1, e a firewall desse computador tem de deixar passar a porta.\n- **A potência nominal** é a que sai com excitação máxima. A app define a potência como uma fração dela.\n\nEsta entrada foi escrita a partir da especificação TCI e ainda não foi testada com um rádio. Se funcionar só em parte, vale a pena reportar.';
	@override String get yaesuTroubleshootingTitle => 'Se o rádio estabelecer ligação mas não mostrar a frequência';
	@override String get yaesuTroubleshooting => 'O rádio está a receber comandos mas não responde. Quase sempre é uma destas causas:\n\n- **O CAT RTS tem de estar OFF no rádio.** Com ele ativo, o rádio espera por uma linha de handshake que a app mantém em nível baixo. Num Digirig, SignaLink ou na maioria dos cabos caseiros essa mesma linha é o PTT, por isso subi-la poria o seu transmissor a transmitir. Na porta USB do próprio rádio, a alternativa é **Manter RTS alto** em Configurações Avançadas. O local dessa configuração varia consoante o modelo (menu **05-08** num FT-891).\n- **A velocidade tem de corresponder** ao menu CAT RATE do rádio. Se não corresponder, o rádio devolve lixo ou nada, e nunca um erro.\n- **Outra app pode estar a ocupar a porta**: o WSJT-X, o fldigi e o rigctld mantêm-na todos aberta.\n- **Os modos seguem a tabela do FT-891.** A maior parte da gama Yaesu coincide com ela, mas um rádio que numere os modos de outra forma vai mostrar e definir o modo errado nesses casos. A frequência não é afetada.';
	@override String get ftdx3000Troubleshooting => '**O menu 037 CAT SELECT tem de estar em USB** para CAT pela porta USB do rádio; em RS232C, o CAT fica na tomada traseira.\n\nEsta entrada foi escrita a partir de documentação CAT publicada e não foi testada com um FTDX3000. Se funcionar só em parte, vale a pena reportar.';
	@override String get yaesuRs232Troubleshooting => 'O rádio está a receber comandos mas não responde. Quase sempre é uma destas causas:\n\n- **A tomada CAT é RS-232.** Precisa de um adaptador USB-série e de um cabo DB-9 direto — um cabo null-modem troca as linhas, e o rádio nunca recebe nada.\n- **O CAT RTS tem de estar OFF no rádio.** Com ele ativo, o rádio espera por uma linha de handshake que a app mantém em nível baixo, a menos que **Manter RTS alto** esteja ativado em Configurações Avançadas.\n- **A velocidade tem de corresponder** ao menu CAT RATE do rádio. Se não corresponder, o rádio devolve lixo ou nada, e nunca um erro.\n- **Outra app pode estar a ocupar a porta**: o WSJT-X, o fldigi e o rigctld mantêm-na todos aberta.\n\nEsta entrada foi escrita a partir de documentação CAT publicada e não foi testada com um destes rádios. Se funcionar só em parte, vale a pena reportar.';
	@override String get yaesuUsbTroubleshooting => 'O rádio está a receber comandos mas não responde. Quase sempre é uma destas causas:\n\n- **Use a primeira das duas portas USB do rádio.** O CAT está normalmente na primeira (a porta COM **Enhanced** no Windows); a segunda (**Standard**) é para PTT e manipulação. O seletor aponta para a primeira sempre que consegue distinguir as duas.\n- **CAT RTS desativado no rádio, ou Manter RTS alto ativado.** Com o menu **CAT RTS** do rádio ativo, este fica em silêncio enquanto o RTS está baixo — pode responder uma vez quando a porta abre, e depois nada. Escolher a porta USB do próprio rádio ativa **Manter RTS alto** em Configurações Avançadas. Num Digirig, SignaLink ou na maioria dos cabos caseiros o RTS é o PTT, e mantê-lo alto põe o seu transmissor a transmitir: em vez disso, desative o CAT RTS no rádio.\n- **A velocidade tem de corresponder** ao menu CAT RATE do rádio. Se não corresponder, o rádio devolve lixo ou nada, e nunca um erro.\n- **Outra app pode estar a ocupar a porta**: o WSJT-X, o fldigi e o rigctld mantêm-na todos aberta.';
	@override String get k4SerialNotes => 'Ligue a tomada USB-B (PC) traseira do K4. Tanto USB-PC1 como USB-PC2 servem para CAT; escolha uma porta livre e use a mesma velocidade da configuração Serial USB-PCn: Baud Rate do rádio. Esta app preenche 38400; altere se necessário. Outra app tem de usar a outra porta ou a Ethernet.\n\nEsta ligação controla o rádio e os seus keyers; não envia áudio para esta app.';
	@override String get k4TcpNotes => 'Ligue a tomada Ethernet do K4 à sua rede local. Insira o nome de anfitrião ou o endereço IP dele e a porta CAT 9200. Esta app usa o mesmo anfitrião na porta fixa 9201 quando um panadapter ou waterfall está visível; alterar a porta CAT não altera a porta do espectro.\n\nO espectro mostra o recetor principal. Os controlos de zoom, ajuste de referência e velocidade afetam apenas a visualização desta app. O streaming de áudio não é suportado.';
	@override String get k4PowerTimeout => 'A potência do K4 não foi alterada porque o rádio não confirmou a sua gama de potência de saída. Tente novamente.';
	@override String get k4RemoteNotes => 'Ative o acesso remoto no seu K4 e insira a palavra-passe de rede dele. Main e Sub partilham uma única ligação encriptada para controlo do rádio e espectro. A porta predefinida é 9204; insira a sua porta reencaminhada quando ligar remotamente.\n\nA reprodução de áudio e o streaming do microfone não são suportados.';
	@override String get k4ReceiverMain => 'Main';
	@override String get k4ReceiverSub => 'Sub';
	@override String get k4SubReceiverOff => 'O recetor Sub do K4 está desligado';
	@override String get k4RemotePasswordRequired => 'Insira a palavra-passe de rede do K4 para ligar de forma segura.';
	@override String get k4RemoteHandshakeFailed => 'O K4 não conseguiu estabelecer uma ligação segura. Verifique a palavra-passe de rede e as configurações de acesso remoto dele.';
	@override String get k4RemoteUnreachable => 'Não foi possível alcançar a ligação segura do K4. Verifique o endereço, a porta e as configurações de acesso remoto dele.';
	@override String get k4PowerRange => 'A potência do K4 tem de ser de 0,1–110 W, ou de 0,0001–0,01 W quando a saída em miliwatts do transverter está ativa.';
	@override String get k3CwVoxOff => 'O VOX está desativado para CW, por isso o rádio emite apenas o sidetone. Toque em VOX no rádio para ir ao ar.';
	@override String get elecraftTroubleshootingTitle => 'Se o rádio estabelecer ligação mas não mostrar a frequência';
	@override String get elecraftTroubleshooting => 'Os rádios Elecraft falam CAT Kenwood, e tanto um KX2 como um KX3 já foram testados desta forma — VFO nos dois sentidos, mudança de modo e batimento zero em CW, tudo a funcionar.\n\nSe o rádio não responder, quase sempre é uma destas causas:\n\n- **A velocidade tem de corresponder** à definida em **RS232** no menu do rádio. Estes rádios vêm de fábrica a 38400. Se não corresponder, o rádio devolve lixo ou nada, e nunca um erro.\n- **Outra app pode estar a ocupar a porta**: o WSJT-X, o fldigi e o rigctld mantêm-na todos aberta.\n\n**Se a frequência estiver certa mas o modo estiver errado**, diga-nos. As entradas do KX2 e do KX3 leem o modo numa posição da resposta de estado do rádio que fixámos a partir dos rádios que vimos, e um firmware que o coloque noutro sítio só chega até nós através de um relatório.\n\nSobre o K3 ainda não recebemos relatórios, nem num sentido nem no outro, por isso diga-nos o que acontece se usar um. O K4 tem a sua própria entrada.';
	@override String get lab599TroubleshootingTitle => 'Se o rádio estabelecer ligação mas não mostrar a frequência';
	@override String get lab599Troubleshooting => 'A gama TX-500 fala CAT Kenwood. A frequência e o modo foram testados através de um LiNK500MP; a potência e os medidores foram escritos a partir da referência CAT da Lab599, por isso reporte o que acontecer, corra bem ou mal.\n\n- **A velocidade tem de corresponder** à configuração CAT do rádio, 9600 a menos que a tenha alterado. Se não corresponder, o rádio devolve lixo ou nada, e nunca um erro.\n- **Escolha o protocolo CAT no rádio.** TS-2000 cobre frequência, modo e potência. LAB599 permite ainda à app mudar o rádio para DIG, vê-lo transmitir em DIG e ler a tensão de alimentação.\n- **Através de um LiNK500MP**, pressione e mantenha pressionado o botão do VFO durante cerca de três segundos para passar o controlo CAT à interface.\n- **Defina o modo do LiNK500MP para a ligação**: Modo 3 para Bluetooth, Modo 4 para Bluetooth LE. Em qualquer outro modo, uma procura Bluetooth LE não o encontra.\n- **Por Bluetooth**, o LiNK500MP emparelha como duas portas série e só uma transporta o CAT. Se o rádio ficar em silêncio, escolha a outra.';
	@override String get lab599TroubleshootingIos => 'A gama TX-500 fala CAT Kenwood. A frequência e o modo foram testados através de um LiNK500MP; a potência e os medidores foram escritos a partir da referência CAT da Lab599, por isso reporte o que acontecer, corra bem ou mal.\n\n- **Defina o LiNK500MP para o Modo 4**, o seu modo Bluetooth LE, antes de o procurar. Em qualquer outro modo, um iPhone ou iPad não o consegue encontrar.\n- **Passe o controlo CAT ao LiNK500MP**: pressione e mantenha pressionado o botão do VFO do rádio durante cerca de três segundos.\n- **Escolha o protocolo CAT no rádio.** TS-2000 cobre frequência, modo e potência. LAB599 permite ainda à app mudar o rádio para DIG, vê-lo transmitir em DIG e ler a tensão de alimentação.';
	@override String get rgoTroubleshootingTitle => 'Se o rádio estabelecer ligação mas não mostrar a frequência';
	@override String get rgoTroubleshooting => 'O RGO ONE fala CAT Kenwood pela sua porta USB, com firmware 1.11 ou posterior (o menu 37 mostra o seu). A frequência, o modo, a transmissão, a potência, o S-meter e a manipulação de CW foram todos testados no rádio.\n\n- **Use a porta USB.** Aparece como uma porta série e responde a qualquer velocidade: o menu 22 define apenas a velocidade da porta CAT TTL traseira.\n- **Deixe Manter RTS alto e Manter DTR alto desativados** (em Configurações Avançadas). Com os menus 32 e 33 ativos, o rádio manipula CW a partir do DTR e transmite com o RTS.\n- **Outra app pode estar a ocupar a porta**: o WSJT-X, o fldigi e o rigctld mantêm-na todos aberta.';
	@override String get kenwoodTroubleshootingTitle => 'Se o rádio estabelecer ligação mas não mostrar a frequência';
	@override String get kenwoodTroubleshooting => 'Este driver está comprovado com os TS-590SG e TS-480 da Kenwood, os QMX e QCX-mini da QRP Labs, e os KX2 e KX3 da Elecraft. O resto da gama foi escrito a partir de referências CAT publicadas, por isso reporte o que acontecer, corra bem ou mal.\n\nSe o rádio não responder, quase sempre é uma destas causas:\n\n- **A velocidade tem de corresponder** ao menu CAT do rádio. Se não corresponder, o rádio devolve lixo ou nada, e nunca um erro.\n- **Outra app pode estar a ocupar a porta**: o WSJT-X, o fldigi e o rigctld mantêm-na todos aberta.\n- **Alguns rádios precisam de ter o CAT ativado** no menu antes de darem qualquer resposta.\n- **Os rádios Kenwood esperam pelo RTS**: a porta CAT deles usa-o como handshake, por isso Manter RTS alto (em Configurações Avançadas) tem de estar ativado. Uma ligação configurada antes de esta opção passar a estar ativada por predefinição pode tê-la desativada. Num Digirig ou noutro cabo que acione o PTT a partir do RTS, desative-a, ou o rádio transmite.\n\n**Vários front-ends SDR falam este mesmo protocolo**, por isso vale a pena experimentar esta entrada também com eles; os rádios Elecraft estão listados à parte, em Elecraft. Se a frequência estiver certa mas o modo estiver errado ou em falta, essa é a única parte que difere ao longo da gama — a app deduz o modo a partir do rádio e, se não conseguir, pergunta-lhe diretamente, por isso o modo pode simplesmente chegar com atraso.';
	@override String get statusConnected => 'Ligado';
	@override String get statusLost => 'Sem ligação';
	@override String get notConfigured => 'Não configurado';
	@override String get currentConfiguration => 'Configuração Atual';
	@override String so2rRadioName({required Object radio, required Object name}) => '${radio}: ${name}';
	@override String get so2rQueueMessages => 'Mensagens em fila em vez de interromper';
	@override String get so2rQueueMessagesDescription => 'Com dois rádios, uma mensagem para um espera enquanto o outro está a transmitir, em vez de o interromper.';
	@override String get so2rSwitch => 'Comutador SO2R';
	@override String so2rSwitchBuiltIn({required Object radio}) => 'Integrado em ${radio}';
	@override String get so2rSwitchComputer => 'Este Computador';
	@override String get so2rSwitchSettings => 'Configurações do comutador SO2R';
	@override String get so2rStereo => 'Estéreo: Rádio A à esquerda, Rádio B à direita';
	@override String get so2rListenWhileTransmitting => 'Escutar o outro rádio durante a transmissão';
	@override String get noRadioBSelected => 'Nenhum Rádio B selecionado';
	@override String get radioMode => 'Modo do Rádio';
	@override String get keyerNotSupported => 'Não suportado pelo rádio atual';
	@override String get catControlPreferences => 'Preferências do Controlo CAT';
	@override String get chooseTransceiver => 'Escolher rádio';
	@override String get configurationSection => 'Mais detalhes';
	@override String get noTransceiverSelected => 'Nenhum rádio selecionado';
	@override String makeMainVfo({required Object name}) => 'Usar ${name} para o VFO Principal';
	@override String sectionTransceivers({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		zero: 'Nenhum rádio',
		one: '${count} rádio',
		other: '${count} rádios',
	);
	@override String sectionAntennas({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} antena',
		other: '${count} antenas',
	);
	@override String sectionOtherEquipment({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} outro dispositivo',
		other: '${count} outros dispositivos',
	);
	@override String get equipmentInventory => 'Inventário de Equipamento';
	@override String get equipmentInUse => 'Controlos do Rádio';
	@override String get noTransceiver => 'Nenhum';
	@override String get peerRadioNotAvailable => 'Indisponível';
	@override String peerRadioOnDevice({required Object device}) => 'Em ${device}';
	@override String peerRadioElsewhereTitle({required Object radio}) => '${radio} está noutro dispositivo';
	@override String peerRadioElsewhereMessage({required Object device}) => 'Este rádio está ligado a ${device}. A ligação e as configurações dele são definidas nesse dispositivo.';
	@override String get antennaInUse => 'Antena em Uso';
	@override String get loggedKey => 'Manipulador em Uso';
	@override String get chooseLocationSource => 'Escolher de onde vem a localização';
	@override String locationFromThis({required Object name}) => 'Obter a localização de ${name}';
	@override late final Translations$settings$station$systemLocation$pt systemLocation = Translations$settings$station$systemLocation$pt.internal(_root);
	@override String get scopeInUse => 'Origem do Espectro';
	@override String get scopeRadiosOwn => 'O scope do próprio rádio';
	@override String get split => 'Split';
	@override String get splitSwap => 'Trocar A/B';
	@override String get splitCopy => 'Copiar A para B';
	@override String get splitMode => 'Modo';
	@override String get splitNormal => 'Normal';
	@override String get splitNormalDetail => 'Normal (RX em A, TX e sintonia em B)';
	@override String get splitRunning => 'Em run';
	@override String get splitRunningDetail => 'Em run (RX e sintonia em A, TX em B)';
	@override String get secondReceiver => 'Segundo Recetor';
	@override String get secondReceiverFollows => 'Segundo Recetor Segue';
	@override String get secondReceiverFollowsNothing => 'Nada, sintonizado à parte';
	@override String get secondReceiverFollowsReceive => 'A frequência de receção';
	@override String get secondReceiverFollowsTransmit => 'A frequência de transmissão';
	@override String get keyInUse => 'Manipulação de CW';
	@override String get phoneKeying => 'Manipulação de Fonia';
	@override String get phoneKeyingNone => 'Nenhuma';
	@override String phoneKeyingRadio({required Object radio}) => 'Memórias em ${radio}';
	@override String get phoneKeyingComputer => 'Áudio neste computador';
	@override String get phoneKeyingComputerWords => 'Áudio e palavras neste computador';
	@override String get phoneKeyingOff => 'A manipulação de fonia está desativada';
	@override String get computerVoiceSettings => 'Áudio do Computador';
	@override String get cwKeyingOptions => 'Opções de Manipulação de CW';
	@override String get noneSelected => 'Nenhum';
	@override String get moreSettings => 'Mais Configurações';
	@override String get icomCivTroubleshootingTitle => 'Se aparecerem duas portas série para o mesmo rádio';
	@override String get icomCivTroubleshooting => 'Vários rádios Icom, entre eles o IC-705, apresentam **duas** portas série USB ao mesmo tempo (a Icom chama-lhes Port A e Port B), ambas definidas para CI-V por predefinição. Nem esta app nem o seu sistema operativo as conseguem distinguir além disso: o mesmo ID de fabricante/produto USB aparece simplesmente duas vezes, por vezes marcado aqui com o sufixo `#2`. **A Port A é normalmente a certa** — em geral a primeira que o seu sistema operativo ou navegador lista, e sempre que esta app consegue distinguir as duas portas marca essa como sugerida. Se os comandos saírem e o rádio nunca responder, experimente a seguir a outra porta.';
	@override String get civAddressTroubleshootingTitle => 'Se o rádio nunca responder';
	@override String get civAddressTroubleshooting => '- **O endereço CI-V tem de corresponder** ao menu do rádio. Esta entrada preenche o endereço de fábrica do modelo, mas é precisamente num rádio que partilha um barramento CI-V que esse endereço costuma ser alterado. Uma trama enviada para o endereço errado é ignorada em silêncio, o que parece exatamente um cabo avariado.\n- **A velocidade tem de corresponder** ao CI-V BAUD RATE do rádio (em USB, CI-V USB Baud Rate). Defina no rádio o mesmo número mostrado aqui, **não Auto**. Em Auto alguns rádios, entre eles o IC-7300, estabelecem ligação e depois deixam de responder ao fim de cerca de um minuto.\n- **Outra app pode estar a ocupar a porta**: o WSJT-X, o fldigi e o rigctld mantêm-na todos aberta.';
	@override String civAddressFixedSpeedTroubleshooting({required Object speed}) => '- **O endereço CI-V tem de corresponder** ao menu do rádio. Esta entrada preenche o endereço de fábrica do modelo, mas é precisamente num rádio que partilha um barramento CI-V que esse endereço costuma ser alterado. Uma trama enviada para o endereço errado é ignorada em silêncio, o que parece exatamente um cabo avariado.\n${speed}\n- **Outra app pode estar a ocupar a porta**: o WSJT-X, o fldigi e o rigctld mantêm-na todos aberta.';
	@override String get icomUsbSpeedFollows => '- **Não há velocidade a definir.** Por USB este rádio fala à velocidade que o computador usar, e esta entrada usa sempre 115200, a velocidade de que o scope precisa.';
	@override String get ic7610UsbSpeed => '- **Defina CI-V USB Baud Rate para 115200**, a velocidade que esta entrada usa sempre, porque o scope precisa dela — **não Auto**. Um rádio definido para qualquer outra velocidade responde com silêncio.';
	@override String get civTransceiveTitle => 'Se a app demorar a acompanhar o rádio';
	@override String get civTransceive => 'Se a app demorar vários segundos a mostrar uma mudança de frequência ou de modo feita no rádio, ative a configuração **CI-V Transceive** do rádio (na maioria dos modelos atuais, em SET > Connectors > CI-V). Com ela ativada, o rádio reporta cada mudança no momento em que acontece. Com ela desativada, a app só vê uma mudança na próxima vez que perguntar, de poucos em poucos segundos.';
	@override String get ic7300Mk2Note => '\n- O **IC-7300 MK2** vem de fábrica com o endereço `B6`, não com o `94` aqui preenchido — escolha antes a entrada IC-7300 MK2.';
	@override String get ic705PortNote => '\n- O **IC-705** apresenta duas portas série USB, ambas com o nome do rádio. O CI-V está na **primeira**, para a qual o seletor aponta sempre que consegue distinguir as duas.';
	@override String get ic7760PortNote => '\n- O **IC-7760** fala CI-V na **Port A** das duas portas série USB que apresenta.';
	@override String get x6100PortNote => '\n- O **X6100** fala CI-V na sua porta **DEV** — a segunda das duas portas série que apresenta, e aquela para a qual o seletor aponta.';
	@override String get rigctldTroubleshootingTitle => 'Se a app não conseguir estabelecer ligação';
	@override String get rigctldTroubleshooting => 'Isto liga-se a um **daemon rigctld executado por si**, não diretamente ao rádio — o backend do Hamlib fala com o rádio e suporta centenas de modelos.\n\n- **O daemon já tem de estar em execução**, ex. `rigctld -m 1035 -r /dev/ttyUSB0`. Encontre o número de modelo do seu rádio com `rigctl -l`.\n- **A partir de outra máquina**, inicie-o com `-T 0.0.0.0`: por predefinição o rigctld só aceita ligações da máquina onde está em execução.\n- **A porta** é 4532, a menos que tenha iniciado o daemon com `-t`.\n- Depois de estabelecida a ligação, a falta de frequência normalmente significa que o próprio daemon não consegue chegar ao rádio. Teste-o com `rigctl -m 2 f` na máquina do daemon.';
	@override String get flrigTroubleshootingTitle => 'Se a app não conseguir estabelecer ligação';
	@override String get flrigTroubleshooting => 'Isto liga a um **programa flrig executado por si**, não diretamente ao rádio — o flrig fala com o rádio e suporta a maioria das marcas e modelos.\n\n- **O flrig já tem de estar em execução**, com o rádio configurado e ligado.\n- **A porta** é 12345, a menos que a tenha alterado na configuração do flrig (Config → Setup → Server).\n- **A partir de outra máquina**, certifique-se de que o servidor do flrig está acessível. Escuta em todas as interfaces, mas a sua firewall pode não concordar.\n- Depois de ligado, a falta de frequência significa normalmente que o próprio flrig não consegue comunicar com o rádio. Verifique se o mostrador do flrig acompanha o botão de sintonia.';
	@override String get hrdTroubleshootingTitle => 'Se a app não conseguir estabelecer ligação';
	@override String get hrdTroubleshooting => 'Isto liga ao **Rig Control do Ham Radio Deluxe, em execução no seu computador**, não diretamente ao rádio — é o HRD que fala com o rádio.\n\n- **O Rig Control já tem de estar em execução** e ligado ao rádio.\n- **O respetivo servidor IP tem de estar ativado.** O Rig Control só comunica com outros programas através dele.\n- **A porta** é 7809, a menos que a tenha alterado nas configurações do servidor IP.\n- **A partir de outra máquina**, certifique-se de que a sua firewall deixa passar a ligação.\n\nEsta entrada foi escrita a partir de descrições publicadas do protocolo do HRD e não foi testada com o HRD. Se funcionar só em parte, vale a pena reportar.';
	@override String get n3fjpTroubleshootingTitle => 'Se a app não conseguir estabelecer ligação';
	@override String get n3fjpTroubleshooting => 'Isto liga a **um programa de registo N3FJP em execução no seu computador**, não diretamente ao rádio — é o N3FJP que fala com o rádio.\n\n- **A API do programa tem de estar ativada**: Settings → Application Program Interface, assinale **TCP API Enabled**.\n- **A porta** é 1100, a menos que a tenha alterado aí.\n- **O N3FJP tem de ter uma interface de rádio configurada** para seguir ou sintonizar o rádio. Sem ela, só reporta o que é teclado na sua janela de entrada.\n- O N3FJP só reporta banda, modo e frequência: nem potência, nem estado de transmissão.\n\nEsta entrada foi escrita a partir da API publicada do N3FJP e não foi testada com o N3FJP. Se funcionar só em parte, vale a pena reportar.';
	@override String get commanderTroubleshootingTitle => 'Se a app não conseguir estabelecer ligação';
	@override String get commanderTroubleshooting => 'Isto liga ao **DXLab Commander, em execução no seu computador**, não diretamente ao rádio — é o Commander que fala com o rádio.\n\n- **O Commander já tem de estar em execução** e ligado ao rádio.\n- **O respetivo serviço de rede tem de estar ativado**: o botão **Net Serv** no painel Radio da janela Configuration do Commander.\n- **A porta** é 52002, a terceira porta do bloco que começa na **Base Port** do Net Serv (52000, a menos que a tenha alterado).\n- **A partir de outra máquina**, certifique-se de que a sua firewall deixa passar a ligação.\n\nEsta entrada foi escrita a partir das mensagens TCP publicadas do Commander e não foi testada com o Commander. Se funcionar só em parte, vale a pena reportar.';
	@override String get ic705TroubleshootingTitle => 'Se o rádio nunca responder';
	@override String get ic705Troubleshooting => 'O rádio tem uma **única** sessão de controlo remoto. Quando o login é ignorado, quase sempre há outra coisa a usá-la.\n\n- **Feche qualquer outro cliente.** O wfview ou o RS-BA1 ligado ao mesmo rádio ocupa essa única sessão, e o login aqui é simplesmente ignorado enquanto isso acontecer.\n- **Verifique as configurações de rede do rádio.** A WLAN tem de estar ativada, o rádio tem de estar na mesma rede, e a função de controlo remoto (Network) tem de estar ativada.\n- **As portas têm de corresponder** à Control Port e à Serial Port (UDP) do rádio, ou às portas reencaminhadas para elas. Uma porta errada é recebida com silêncio, tal como um rádio desligado.\n- **Desative e volte a ativar a WLAN do rádio** se continuar bloqueado. Isso limpa de forma fiável uma sessão presa no rádio.\n\nUma **palavra-passe errada é recusada explicitamente**, não é recebida com silêncio. Se chegou aqui em vez de receber uma mensagem de "rejeitado", o problema não é a palavra-passe.';
	@override String get icomLanTroubleshooting => 'O rádio tem uma **única** sessão de controlo remoto. Quando o login é ignorado, quase sempre há outra coisa a usá-la.\n\n- **Feche qualquer outro cliente.** O wfview, o RS-BA1 ou o Remote Utility da Icom ligado ao mesmo rádio ocupa essa única sessão, e o login aqui é simplesmente ignorado enquanto isso acontecer.\n- **Verifique as configurações de rede do rádio.** A porta LAN tem de estar ligada à mesma rede que este dispositivo, o **Network Control** tem de estar ativado, e o utilizador e a palavra-passe têm de estar configurados como utilizador de rede no rádio.\n- **As portas têm de corresponder** à Control Port e à Serial Port (UDP) do rádio, ou às portas reencaminhadas para elas. Uma porta errada é recebida com silêncio, tal como um rádio desligado.\n- **Se ligar mas nunca responder**, o endereço CI-V aqui tem de corresponder ao menu CI-V ADDRESS do rádio. Esta entrada pré-preenche o endereço com que o modelo sai de fábrica.\n- **Desligue e volte a ligar o rádio** se continuar bloqueado.';
	@override String get statusStale => 'Não responde';
	@override String get statusDisconnected => 'Não ligado';
	@override String get statusConnecting => 'A ligar…';
	@override String get statusDisconnecting => 'A desligar…';
	@override String get statusError => 'A ligação falhou';
	@override String get currentRadioSettings => 'Configurações atuais do rádio';
	@override String get antennaBands => 'Bandas';
	@override String get antennaType => 'Tipo de antena';
	@override String get antennaTypeRequired => 'Escolha um tipo de antena';
	@override late final Translations$settings$station$antennaTypes$pt antennaTypes = Translations$settings$station$antennaTypes$pt.internal(_root);
	@override String get keyType => 'Tipo de manipulador';
	@override String get keyTypeRequired => 'Escolha um tipo de manipulador';
	@override late final Translations$settings$station$keyTypes$pt keyTypes = Translations$settings$station$keyTypes$pt.internal(_root);
	@override String get softwareIntermediaries => 'Programas Intermediários';
	@override String get otherBrands => 'Outras Marcas';
	@override String get otherEquipment => 'Outro Equipamento (Antenas, Manipuladores, etc.)';
	@override String get developmentTools => 'Ferramentas de Desenvolvimento';
	@override String get newAntenna => 'Nova Antena';
	@override String get newKey => 'Novo Manipulador';
	@override String get newKeyer => 'WinKeyer (K1EL ou compatível)';
	@override String get newMidiController => 'Controlador MIDI';
	@override String get newGpsReceiver => 'Recetor GPS (USB, Série ou Rede)';
	@override String get newGpsd => 'gpsd (GPS Daemon)';
	@override late final Translations$settings$station$midi$pt midi = Translations$settings$station$midi$pt.internal(_root);
	@override String keyViaRadio({required Object radio}) => 'Keyer CAT em ${radio}';
	@override String keyOnDevice({required Object device}) => 'Manipulador em ${device}';
	@override String get trackStationInfo => 'Registar Informações da Estação em cada QSO';
	@override String get includeStationInfoInAdif => 'Incluir nas exportações ADIF';
	@override String get whatToTrack => 'O que registar?';
	@override String get trackFieldRig => 'Rádio';
	@override String get trackFieldPower => 'Potência';
	@override String get watts => 'Watts';
	@override String get trackFieldAntenna => 'Antena';
	@override String get trackFieldKey => 'Manipulador de CW';
	@override String get placeholderConnectDelay => 'Atraso de ligação (ms)';
	@override String get placeholderConnectDelayDescription => 'Quanto tempo demora o handshake simulado. Em branco ou 0 liga instantaneamente.';
	@override String get placeholderDropAfter => 'Desligar após (segundos)';
	@override String get placeholderDropAfterDescription => 'Fecha a ligação sozinho, para testar o processo de religação. Em branco ou 0 nunca desliga.';
	@override String get placeholderFailConnect => 'Falhar sempre a ligação';
	@override String get placeholderConnectFailure => 'Este equipamento recebeu instruções para recusar a ligação';
	@override String get placeholderFreq => 'Frequência (kHz)';
	@override String get placeholderFreqDescription => 'Onde este rádio começa. Depois, reporta a frequência para a qual a app o sintonizar.';
	@override String get placeholderMode => 'Modo';
	@override String get placeholderModeDescription => 'O modo em que este rádio começa, ex. USB, CW, FT8.';
	@override String get placeholderPower => 'Potência (watts)';
	@override String get placeholderPurpose => 'Use este rádio para indicar que equipamento está a usar, para efeitos de registo';
	@override String get placeholderReplyDelay => 'Atraso de resposta (ms)';
	@override String get placeholderReplyDelayDescription => 'Quanto tempo este rádio demora a reportar uma alteração. Em branco ou 0 responde de imediato.';
	@override String get cwKeyerField => 'Keyer de CW por CAT';
	@override String get cwKeyerFieldDescription => 'Se este rádio manipula CW a partir de texto por CAT. Desativado para um rádio que a app não conhece.';
	@override String get voiceMemories => 'Memórias de voz';
	@override String get voiceMemoriesDescription => 'Quantas memórias de voz o rádio reproduz por CAT. 0 para nenhuma.';
	@override String get voiceMemoriesInvalid => 'Um número inteiro, 0 ou mais';
	@override String get provides => 'Disponibiliza';
	@override String get providesScope => 'Scope de Banda';
	@override String get providesKeyer => 'Keyer de CW';
	@override String get providesVoice => 'Keyer de Voz';
	@override String get providesSwitch => 'Comutador de Antenas';
	@override String get providesRotator => 'Rotor';
	@override String get providesAudioMixer => 'Misturador de Áudio';
	@override String get providesSo2rController => 'Controlador SO2R';
	@override String get providesAntenna => 'Antena';
	@override String get providesKey => 'Manipulador de CW';
	@override String get yaesuMeterCapture => 'Capturar leituras dos medidores';
	@override String get yaesuBinaryMeterCaptureDescription => 'Lê o medidor de potência de saída e o indicador de ROE alta do rádio durante a transmissão e escreve os valores brutos no registo. Serve para construir a escala que a Yaesu não publica — os valores não são mostrados como medidores.';
	@override String get kenwoodMeterCaptureDescription => 'Lê o S-meter do rádio durante a receção e os medidores de potência, ROE, COMP e ALC durante a transmissão, e escreve os valores brutos no registo. Serve para construir as escalas que a Kenwood não publica.';
	@override String get yaesuMeterCaptureDescription => 'Lê os medidores PO, ROE e ALC do rádio durante a transmissão e escreve os valores brutos no registo. Serve para construir a escala que a Yaesu não publica — os valores não são mostrados como medidores.';
	@override String get telemetryInterval => 'Intervalo de leitura dos medidores (ms)';
	@override String get telemetryIntervalDescription => 'Com que frequência ler os medidores do rádio durante a transmissão. Deixe em branco para o mais rápido que esta ligação suporta, até 200 ms.';
	@override String telemetryIntervalInvalid({required Object min, required Object max}) => 'Um número inteiro de milissegundos, de ${min} a ${max}';
	@override String get pollInterval => 'Intervalo de consulta em repouso (ms)';
	@override String pollIntervalDescription({required Object fallback}) => 'Com que frequência perguntar ao rádio a frequência e o modo enquanto nenhum deles muda. Deixe em branco para ${fallback} ms.';
	@override String pollIntervalInvalid({required Object min, required Object max}) => 'Um número inteiro de milissegundos, de ${min} a ${max}';
	@override String get ratedPower => 'Potência nominal (W)';
	@override String get ratedPowerDescription => 'O que este rádio debita com excitação máxima. O seu programa SDR define a potência como uma fração dela. Deixe em branco para 100 W.';
	@override String ratedPowerInvalid({required Object max}) => 'Um número inteiro de watts, de 1 a ${max}';
	@override String get advancedSettings => 'Configurações Avançadas';
	@override String get placeholderSwr => 'Leitura de ROE';
	@override String get placeholderSwrDescription => 'O que este rádio reporta no medidor de ROE durante a transmissão. Acima de 1,8 o painel avisa.';
	@override String get placeholderSwrInvalid => 'Um número, 1 ou mais';
	@override String get keyerNone => 'Nenhum';
	@override String get cwDialect => 'Dialeto de manipulação de CW';
	@override String get cwDialectDescription => 'Que forma do comando KY este rádio aceita. Nenhum significa sem manipulação de CW por CAT.';
	@override String get cwDialectKenwood => 'Kenwood (KY, preenchido até 24)';
	@override String get cwDialectElecraft => 'Elecraft (KY com texto)';
	@override String get voiceDialect => 'Dialeto do keyer de voz';
	@override String get voiceDialectDescription => 'Como este rádio reproduz as memórias de voz por CAT. Nenhum significa sem memórias de voz por CAT. Com um dialeto e sem número, aplica-se o número predefinido do dialeto.';
	@override String get voiceDialectPb => 'Kenwood (PB, estilo TS-590)';
	@override String get voiceDialectK4 => 'Elecraft K4 (PB e DA)';
	@override String get voiceDialectKx => 'Elecraft KX2/KX3 (toques nos botões)';
	@override String get voiceDialectK3 => 'Elecraft K3/K3S com KDVR3 (toques nos botões)';
	@override String get placeholderDiagnostic => 'Simulado';
	@override String get placeholderWholeNumberInvalid => 'Tem de ser um número inteiro, 0 ou mais';
	@override String get placeholderFreqInvalid => 'Tem de ser uma frequência em kHz, maior que zero';
	@override String get placeholderModeInvalid => 'Tem de ser o nome de um modo, ex. USB, CW, FT8';
	@override String get simulatedSwitchAntennas => 'Antenas';
	@override String get simulatedSwitchRadios => 'Portas de rádio';
	@override String simulatedSwitchCountInvalid({required Object min, required Object max}) => 'Um número inteiro, de ${min} a ${max}';
	@override String get switchLayout => 'Esquema';
	@override String get switchLayoutDescription => 'Em que lado do comutador estão ligados os seus rádios.';
	@override String get switchLayoutRequired => 'Escolha como o comutador está cablado';
	@override String switchCommandRefused({required Object command, required Object code}) => 'O comutador recusou "${command}" (erro ${code})';
	@override String get switchBusyTransmitting => 'Essa porta está a transmitir — antena não alterada';
	@override String get switchNoAntenna => 'Nenhuma';
	@override String switchLayoutSides({required Object antennas, required Object radios}) => '${antennas} Antenas, ${radios} Rádios';
	@override String switchLayoutSidesOneRadio({required Object antennas}) => '${antennas} Antenas, 1 Rádio';
	@override String switchLayoutSidesOneAntenna({required Object radios}) => '1 Antena, ${radios} Rádios';
	@override String get switchCommonPort => 'Comum';
	@override String get dcnAddress => 'Endereço do dispositivo';
	@override String get dcnAddressDescription => 'O endereço definido nos interruptores DIP do módulo. Um módulo de relé coaxial sai de fábrica com o endereço 2.';
	@override String get dcnAddressRequired => 'Tem de ser um endereço de dispositivo de 1 a 99';
	@override String switchPortLabel({required Object port}) => 'Porta ${port}';
	@override String get switchPortAutoHint => 'segue os dados de banda';
	@override String get switchPortTransmittingHint => 'a transmitir — não pode ser alterada agora';
	@override String get switchCurrentStateHeader => 'Estado Atual';
	@override String get switchCurrentStateDescription => 'Em que antena está cada porta de rádio neste momento. As alterações têm efeito imediato.';
	@override String get switchWiringHeader => 'Cablagem';
	@override String get switchWiringDescription => 'Dê a cada porta de antena o nome pelo qual a conhece e escolha qual das suas antenas está ligada a ela.';
	@override String get switchPortNamePlaceholder => 'O nome que lhe dá';
	@override String get switchPortAntenna => 'Antena';
	@override String get switchPortInhibitedHint => 'transmissão inibida';
	@override String get rotatorAxes => 'Eixos';
	@override String get rotatorAxesDescription => 'Se o rotor roda só em azimute, ou também em elevação (um G-5500 ou semelhante).';
	@override String get rotatorAxesAzimuth => 'Só azimute';
	@override String get rotatorAxesAzimuthElevation => 'Azimute e elevação';
	@override String get rotatorAzimuthOffset => 'Desvio de azimute';
	@override String get rotatorAzimuthOffsetDescription => 'Graus a somar à leitura do controlador, quando o zero dele não é o norte verdadeiro. As rotações são corrigidas em conformidade.';
	@override String get rotatorElevationOffset => 'Desvio de elevação';
	@override String get rotatorAzimuthMin => 'Azimute mínimo';
	@override String get rotatorAzimuthMax => 'Azimute máximo';
	@override String get rotatorAzimuthMaxDescription => 'Nos graus do próprio controlador. Acima de 360 para um rotor com sobreposição, que passa então a fazer a rotação mais curta.';
	@override String get rotatorElevationMin => 'Elevação mínima';
	@override String get rotatorElevationMax => 'Elevação máxima';
	@override String get rotatorElevationMaxDescription => 'Nos graus do próprio controlador. Acima de 90 para um rotor que passa além da vertical.';
	@override String rotatorDegreesInvalid({required Object min, required Object max}) => 'Graus inteiros, de ${min} a ${max}';
	@override String get rotatorLimitsInvalid => 'O limite mínimo tem de ser inferior ao máximo';
	@override String get rotatorPollInterval => 'Intervalo de consulta (ms)';
	@override String rotatorPollIntervalDescription({required Object fallback}) => 'Com que frequência perguntar ao rotor para onde aponta. Deixe em branco para ${fallback} ms.';
	@override String get rotatorAxesRequired => 'Escolha em que eixos o rotor roda';
	@override String get rotatorRefused => 'O controlador recusou um comando. Verifique se está no modo GS-232.';
	@override String get buddihexStuck => 'O mastro parou de rodar antes de chegar aonde foi enviado da última vez. Verifique se há algo no caminho e depois rode-o mais de 5° em relação à posição atual para limpar este aviso.';
	@override String get buddihexCompassMissing => 'O controlador do rotor não encontra a sua bússola. Verifique as ligações da bússola à placa do controlador.';
	@override String get buddihexCompassNotReady => 'A bússola do rotor ainda não está pronta. Desligue e volte a ligar o controlador se isto não passar.';
	@override String get buddihexCompassCalibration => 'A bússola do rotor falhou a verificação de calibração quando o controlador arrancou. Desligue e volte a ligar o controlador para a verificar novamente.';
	@override String get buddihexFault => 'O controlador do rotor reporta uma avaria na sua bússola.';
	@override String get buddihexTroubleshooting => 'O controlador do rotor BuddiHex responde por WiFi, na porta UDP 4210:\n\n- **Na sua própria rede WiFi**, a que ele cria até ser configurado (com o nome ESP- e seis letras e dígitos), o endereço dele é 192.168.4.1. Ligue primeiro este dispositivo a essa rede.\n- **No seu WiFi**, depois de o ter inserido na página web do controlador, use o endereço que o seu router lhe atribuiu: a lista de dispositivos do router mostra o controlador como ESP- e as mesmas seis letras e dígitos.\n- **Calibre a direção depois de cada arranque**: aponte a antena para o norte verdadeiro e depois pressione Calibrate North na página web do controlador. Ele esquece a calibração quando é desligado, e até lá reporta a direção magnética da bússola.\n- **Num Mac, iPhone ou iPad**, o Ham2K Power Logger precisa de acesso à Rede Local (Definições → Privacidade e Segurança → Rede Local).';
	@override String rotctldRefused({required Object code}) => 'O rotctld recusou o comando (erro Hamlib ${code}).';
	@override String rotctldReadFailed({required Object code}) => 'O rotctld não conseguiu ler para onde o rotor aponta (erro Hamlib ${code}).';
	@override String rotctldPastLimits({required Object code}) => 'O rotctld recusou essa direção por estar além dos limites do rotor (erro Hamlib ${code}). Verifique os limites com que o rotctld foi iniciado.';
	@override String rotctldTimedOut({required Object code}) => 'O rotctld não obteve resposta do rotor (erro Hamlib ${code}). Verifique a ligação do rotor ao computador que executa o rotctld.';
	@override String get rotctldUnreadable => 'Algo responde nesta porta, mas não como o rotctld. Verifique o host e a porta.';
	@override String get rotctldTroubleshooting => 'Isto liga a um **daemon rotctld executado por si**, não diretamente ao rotor — é o backend do Hamlib que fala com o controlador, e suporta a maioria deles.\n\n- **O daemon já tem de estar em execução**, ex. `rotctld -m 601 -r /dev/ttyUSB0` para um GS-232A. Encontre o número de modelo do seu controlador com `rotctl -l`.\n- **A partir de outra máquina**, permita a porta 4533 na firewall dessa máquina. O rotctld escuta em todos os endereços, a menos que seja iniciado com `-T`.\n- **A porta** é 4533, a menos que tenha iniciado o daemon com `-t`.\n- **O PstRotator** também responde, com **Gpredict** selecionado como tracker e o Tracking ativado.\n- As rotações só vão até aos limites que o rotctld impõe, e que ele próprio reporta — defina-os com `-C min_az=…,max_az=…` ao iniciá-lo. Os desvios aqui servem para um controlador cujo zero não é o norte verdadeiro.';
	@override String connectionRouted({required Object port, required Object antenna}) => '${port}: ${antenna}';
	@override String connectionDevices({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} dispositivo',
		other: '${count} dispositivos',
	);
	@override String gpsFix({required Object grid, required Object satellites}) => '${grid} · ${satellites}';
	@override String get gpsSearching => 'A procurar satélites';
	@override String gpsSearchingWith({required Object satellites}) => 'A procurar · ${satellites}';
	@override String gpsSatellites({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} satélite',
		other: '${count} satélites',
	);
	@override String get everywareUser => 'Utilizador';
	@override String get everywareUserDescription => 'Só quando o servidor pede login. Caso contrário, deixe em branco.';
	@override String get everywarePassword => 'Palavra-passe';
	@override String get everywareNeedsLogin => 'Este servidor pede utilizador e palavra-passe.';
	@override String get everywareLoginRefused => 'O servidor recusou este utilizador e palavra-passe.';
	@override String get everywareServerOffline => 'Ligue primeiro o respetivo servidor Everyware.';
	@override String get everywareRotorUnreachable => 'O servidor não consegue comunicar com o controlador deste rotor.';
	@override String get everywareDeviceGone => 'O servidor já não tem este dispositivo.';
	@override String get everywareNoDirectionOpen => 'Todas as direções estão bloqueadas por outro comutador.';
	@override String everywarePositionLocked({required Object position}) => 'A posição ${position} está bloqueada por outro comutador.';
	@override String get everywareDevicesHeader => 'Dispositivos';
	@override String get everywareDevicesDescription => 'Cada um que for ativado passa a ser um equipamento próprio, nesta lista e em todos os painéis. Desativá-lo remove-o.';
	@override String get everywareDevicesDisconnected => 'Ligue para ver os rotores e comutadores deste servidor.';
	@override String get everywareDevicesLastSeen => 'Não ligado: estes são os que o servidor tinha na última ligação.';
	@override String get everywareKindRotor => 'Rotor';
	@override String get everywareKindSwitch => 'Comutador';
	@override String get everywareKindMap => 'Comutador direcional';
	@override String get everywareKindBand => 'Comutador de banda';
	@override String get everywareKindBank => 'Banco de interruptores ligar/desligar, ainda não suportado';
	@override String get everywareKindStack => 'Stack, ainda não suportado';
	@override String get everywareFollowHeader => 'Comutação Automática';
	@override String get everywareFollowRadio => 'Rádio a seguir';
	@override String get everywareFollowRadioA => 'Rádio A';
	@override String get everywareFollowRadioB => 'Rádio B (SO2R)';
	@override String get everywareFollowBand => 'Seguir a banda do rádio';
	@override String get everywareFollowBandDescription => 'Escolhe a posição que cobre a frequência do rádio principal sempre que esta muda. Os outros que partilham a estação também veem a comutação.';
	@override String get everywareFollowBearing => 'Apontar para a estação que está a ser trabalhada';
	@override String get everywareFollowBearingDescription => 'Escolhe a direção mais próxima da estação que está no campo do indicativo sempre que este muda. Os outros que partilham a estação também veem a comutação.';
	@override String get everywareTroubleshooting => 'Isto liga-se a um **servidor GH Everyware**, o programa que partilha pela rede os rotores e comutadores Green Heron de uma estação.\n\n- **A porta** é a 17220, a menos que o servidor tenha sido configurado noutra. A partir de fora da rede da estação, o router tem de reencaminhar essa porta para o computador do servidor.\n- **Utilizador e palavra-passe** só quando o servidor tem a autenticação de utilizadores ativada. Caso contrário, deixe ambos em branco.\n- **O servidor aceita um número limitado de clientes**, quatro a menos que tenha sido definido outro. Quando estiver cheio, feche outro cliente e ligue novamente.\n- Depois de ligado, assinale os rotores e comutadores que pretende em **Dispositivos**. Cada um passa a ser um equipamento próprio, nesta lista e em todos os painéis.\n- **Outros operadores podem partilhar a estação.** Rodar um rotor ou comutar uma antena aqui move-o para todos.';
	@override String get pstRotatorTroubleshooting => 'O PstRotator só responde depois de configurado para isso, e de outro modo não diz absolutamente nada:\n\n- **Ative o UDP Control** no menu Setup do PstRotator.\n- **Faça corresponder a porta**: Communication → UDP Control Port, 12000 a menos que tenha sido alterada. O PstRotator responde na porta seguinte (12001), que tem de estar livre neste dispositivo.\n- **Ligue o PstRotator ao seu controlador.** Até lá, não responde nada por UDP.\n- **Deixe-o passar na firewall** do PC onde o PstRotator está em execução, e neste dispositivo, que fica à escuta das respostas.\n- **Num Mac, iPhone ou iPad**, o Ham2K Power Logger precisa de acesso à Rede Local (Definições → Privacidade e Segurança → Rede Local).';
	@override String rotatorCurrentStateHeader({required Object position}) => 'Estado Atual: ${position}';
	@override String get rotatorDisconnected => 'sem ligação';
	@override String rotatorAzimuthReading({required Object degrees}) => '${degrees}° de azimute';
	@override String rotatorAzimuthReadingShort({required Object degrees}) => '${degrees}° az';
	@override String rotatorElevationReading({required Object degrees}) => '${degrees}° de elevação';
	@override String rotatorElevationReadingShort({required Object degrees}) => '${degrees}° el';
	@override String get rotatorNoReading => 'A aguardar que o controlador reporte a sua posição…';
	@override String get rotatorNotResponding => 'sem resposta';
	@override String rotatorHeldAtLimit({required Object heading}) => 'A rodar para ${heading}, até onde os limites deste rotor permitem';
	@override String get rotatorTargetAzimuth => 'Rodar para azimute';
	@override String get rotatorTargetAzimuthShort => 'Rodar para az';
	@override String get rotatorTargetElevation => 'Rodar para elevação';
	@override String get rotatorTargetElevationShort => 'Rodar para el';
	@override String get rotatorAzimuthInvalid => 'Tem de ser de 0 a 360';
	@override String get rotatorElevationInvalid => 'Tem de ser de 0 a 180';
	@override String get rotatorTurn => 'Rodar';
	@override String get rotatorStop => 'Parar';
	@override String get amplifierDisconnected => 'Sem ligação';
	@override String get amplifierOperate => 'Operar';
	@override String get amplifierStandby => 'Standby';
	@override String amplifierAntenna({required Object port}) => 'Ant ${port}';
	@override String get amplifierLevelLow => 'Baixo';
	@override String get amplifierLevelMid => 'Médio';
	@override String get amplifierLevelHigh => 'Alto';
	@override String amplifierOnAir({required Object watts, required Object swr}) => '${watts} W, ROE ${swr}';
	@override String amplifierTemperature({required Object degrees}) => '${degrees}°';
	@override String get amplifierNoBand => 'sem banda';
	@override String amplifierAlarmLine({required Object alarm}) => 'Alarme: ${alarm}';
	@override String amplifierModelLine({required Object model, required Object reading}) => '${model}: ${reading}';
	@override String get amplifierOff => 'Desligado, ou sem resposta';
	@override String get amplifierWaiting => 'A aguardar informações do amplificador…';
	@override String get amplifierHeldOn => 'Mantido ligado por este computador. O interruptor do próprio amplificador não o consegue desligar enquanto isto durar: use Desligar Amplificador.';
	@override String get amplifierKeyOperate => 'Operar';
	@override String get amplifierKeyStandby => 'Standby';
	@override String get amplifierKeyTune => 'Sintonizar';
	@override String get amplifierKeyAntenna => 'Antena';
	@override String get amplifierKeyInput => 'Entrada';
	@override String get amplifierKeyLevel => 'Nível de Potência';
	@override String get amplifierKeyBandDown => 'Descer Banda';
	@override String get amplifierKeyBandUp => 'Subir Banda';
	@override String get amplifierPowerOn => 'Ligar Amplificador';
	@override String get amplifierPowerOff => 'Desligar Amplificador';
	@override String get amplifierPowerUnsupported => 'Esta ligação não consegue ligar o amplificador. É necessária a linha DTR da porta do próprio amplificador, num computador.';
	@override String get amplifierPowerFailed => 'A porta não alterou a sua linha DTR.';
	@override String get amplifierPowerDisconnected => 'Sem ligação, por isso nada foi enviado para o amplificador.';
	@override late final Translations$settings$station$amplifierWarnings$pt amplifierWarnings = Translations$settings$station$amplifierWarnings$pt.internal(_root);
	@override late final Translations$settings$station$amplifierAlarms$pt amplifierAlarms = Translations$settings$station$amplifierAlarms$pt.internal(_root);
	@override String get configUnreadable => 'Não foi possível ler as configurações guardadas deste rádio. Abra as configurações do rádio e insira-as novamente, ou remova-o e volte a adicioná-lo.';
	@override String get serialUnavailableHere => 'As portas série não estão disponíveis no iPhone nem no iPad. Ligue este rádio por Bluetooth ou pela rede.';
	@override String get transportUnavailableHere => 'A ligação deste rádio não está disponível neste dispositivo.';
	@override String get autoConnectHeld => 'Esta app deixou de responder da última vez que se ligou a este rádio, por isso desta vez não se ligou sozinha. Pressione Ligar para tentar novamente.';
}

// Path: settings.offlineData
class Translations$settings$offlineData$pt extends Translations$settings$offlineData$en {
	Translations$settings$offlineData$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Dados Offline';
	@override String get noFiles => 'Nenhum ficheiro de dados';
	@override String get noFilesDescription => 'Ative extensões de atividades ou de consulta para descarregar aqui os seus dados offline.';
	@override String get refresh => 'Atualizar';
	@override String get refreshing => 'A atualizar…';
	@override String get updateAll => 'Atualizar Todos';
	@override String get updatingAll => 'A atualizar todos os ficheiros de dados…';
	@override String get neverDownloaded => 'Nunca descarregado';
	@override String get updatedJustNow => 'Atualizado agora mesmo';
	@override String updatedDaysAgo({required Object days}) => 'Atualizado há ${days}d';
	@override String updatedDaysHoursAgo({required Object days, required Object hours}) => 'Atualizado há ${days}d ${hours}h';
	@override String updatedHoursAgo({required Object hours}) => 'Atualizado há ${hours}h';
	@override String updatedHoursMinutesAgo({required Object hours, required Object minutes}) => 'Atualizado há ${hours}h ${minutes}m';
	@override String updatedMinutesAgo({required Object minutes}) => 'Atualizado há ${minutes}m';
	@override String lastDownloadRefused({required Object imported, required Object existing}) => 'Da última vez só foram descarregados ${imported} de ${existing} registos, que não foram usados. Atualize para os aceitar.';
	@override String get extensionsSection => 'Extensões';
}

// Path: settings.profiles
class Translations$settings$profiles$pt extends Translations$settings$profiles$en {
	Translations$settings$profiles$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get notSet => 'Não definido';
	@override String get personalInfo => 'Informações Pessoais';
	@override String get personalInfoNote => 'Pode ser incluído nos registos gerados quando for relevante para submissões';
	@override String get name => 'Nome';
	@override String get email => 'Email';
	@override String get club => 'Clube';
	@override String get arrlSection => 'Secção ARRL';
	@override String get racSection => 'Secção RAC';
	@override String get section => 'Secção';
}

// Path: settings.search
class Translations$settings$search$pt extends Translations$settings$search$en {
	Translations$settings$search$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get clear => 'Limpar';
	@override String get hint => 'Procurar preferências';
}

// Path: settings.developer
class Translations$settings$developer$pt extends Translations$settings$developer$en {
	Translations$settings$developer$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get developerModeDescription => 'Ativar avisos de desenvolvedor, registos de depuração e ferramentas.';
	@override String get experiments => 'Experiências';
	@override String get showIdleMetrics => 'Mostrar métricas de inatividade';
	@override String get showIdleMetricsDescription => 'Mostrar na barra de estado quão inativo esteve o motor de extensões no último segundo. Toque para ver as médias de 10 e 60 segundos.';
	@override String idleMetricsReadout({required Object percent}) => '${percent}% inativo';
	@override String get idleMetricsAverages => 'Inatividade média:';
	@override String idleMetricsWindow({required Object seconds, required Object percent}) => '${seconds}s ${percent}%';
	@override String experimentsEnabled({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} ativada',
		other: '${count} ativadas',
	);
	@override String get patchTrack => 'Canal de Code Push';
	@override String get patchTrackDescription => 'Qual o anel de code push remoto que este dispositivo segue. Os anéis mais aventureiros recebem as correções mais cedo, e menos testadas. Os code pushes são aplicados no próximo arranque.';
	@override String get trackStable => 'Estável';
	@override String get trackUnstable => 'Instável';
	@override String get trackBleeding => 'Vanguarda';
	@override String checkingTrack({required Object track}) => 'A verificar se há um code push em "${track}"…';
	@override String get patchDownloaded => 'Code push descarregado — reinicie a app para o aplicar.';
	@override String noNewPatch({required Object track}) => 'Nenhum code push novo em "${track}".';
	@override String get noPatchInstalled => 'Nenhum code push instalado — a executar o binário de lançamento.';
	@override String runningPatch({required Object patch}) => 'A executar o code push #${patch}.';
	@override String get deepLinks => 'Deep links';
	@override String get registerUrlSchemes => 'Registar esquemas de URL';
	@override String get registerUrlSchemesDescription => 'Permitir que os links com.ham2k:// abram esta cópia da app';
	@override String get registerUrlSchemesDone => 'Esta cópia abre agora os links com.ham2k://';
	@override String registerUrlSchemesFailed({required Object error}) => 'Não foi possível registar: ${error}';
	@override String get diagnostics => 'Diagnóstico';
	@override String get importExport => 'Importar / Exportar';
	@override String get systemInformation => 'Informações do Sistema';
	@override String get appVersion => 'Versão da App';
	@override String get dataFolder => 'Pasta de Dados';
	@override String get worktree => 'Worktree';
	@override String get launchedAt => 'Iniciada';
	@override String get loading => '(a carregar…)';
	@override String get panelLoadFailed => 'Não foi possível carregar este painel de configurações.';
	@override String get extDevServer => 'Servidor de Desenvolvimento de Extensões';
	@override String get extensionSettings => 'Configurações de Extensões';
	@override String get extDevServerDescription => 'Carregar extensões a partir de um servidor de desenvolvimento na sua rede, e recarregá-las à medida que guarda.';
	@override String get extDevServerAddress => 'Endereço do servidor';
	@override String get extDevServerHint => '192.168.1.20:8787';
	@override String get extDevServerConnect => 'Ligar';
	@override String get extDevServerDisconnect => 'Desligar';
	@override String get extDevServerConnecting => 'A ligar…';
	@override String extDevServerConnected({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'A servir ${count} extensão: ${keys}',
		other: 'A servir ${count} extensões: ${keys}',
	);
	@override String get extDevServerDisconnected => 'Não ligado';
	@override String extDevServerLastReload({required Object key, required Object time}) => 'Último recarregamento: ${key} às ${time}';
	@override String extDevServerBuildErrors({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} extensão com falha na compilação',
		other: '${count} extensões com falha na compilação',
	);
	@override String extDevServerRefused({required Object reasons}) => 'Não carregadas do servidor: ${reasons}';
	@override String get extDevLink => 'Ferramentas de desenvolvimento neste computador';
	@override String extDevLinkListening({required Object port}) => 'O h2kext-dev, executado na pasta de uma extensão, pede aqui para a carregar (porta ${port}).';
	@override String get extDevLinkStarting => 'A preparar a escuta das ferramentas de desenvolvimento…';
	@override String extDevLinkUnavailable({required Object ports}) => 'As ferramentas de desenvolvimento não conseguem chegar a esta app: as portas ${ports} estão todas ocupadas.';
	@override String extDevLinkPortTaken({required Object port}) => 'As ferramentas de desenvolvimento não conseguem chegar a esta app: a porta ${port} está ocupada.';
	@override String extDevLinkFailed({required Object error}) => 'As ferramentas de desenvolvimento não conseguem chegar a esta app: ${error}';
	@override String extDevLinkConnection({required Object tool, required Object keys}) => '${tool}: ${keys}';
	@override String extDevLinkTitle({required Object tool}) => 'Executar uma extensão a partir de ${tool}?';
	@override String extDevLinkBody({required Object tool, required Object keys, required Object dir}) => '${tool} está a pedir para carregar ${keys} a partir de ${dir}, e para a recarregar à medida que guarda.';
	@override String get extDevLinkWarning => 'Fica em execução até a app fechar, com tudo o que uma extensão instalada pode fazer. Permita apenas se tiver sido o próprio a iniciá-lo.';
	@override String get extDevLinkAllow => 'Permitir';
	@override String get extDevLinkDeny => 'Não Permitir';
	@override String get catalog => 'Catálogo de Extensões';
	@override String get catalogSearchTracks => 'Canais de Procura do Catálogo';
	@override String get catalogSearchStable => 'Só Estável';
	@override String get catalogSearchUnstable => 'Instável ou melhor';
	@override String get catalogSearchBleeding => 'Vanguarda ou melhor';
}

// Path: settings.about
class Translations$settings$about$pt extends Translations$settings$about$en {
	Translations$settings$about$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get notices => 'Avisos e Mensagens';
	@override String get noticesDescription => 'Anúncios e mensagens de estado';
	@override String get releaseNotes => 'Notas de Versão';
	@override String get copiedVersion => 'Detalhes da versão copiados para a área de transferência';
	@override String get credits => 'Créditos';
	@override String get creditsDescription => 'As pessoas que fazem esta app';
}

// Path: settings.credits
class Translations$settings$credits$pt extends Translations$settings$credits$en {
	Translations$settings$credits$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Créditos';
	@override String createdBy({required Object callsign}) => 'Criado por ${callsign}';
	@override String openSource({required Object app}) => '${app} é Open Source';
	@override String get checkOutCode => 'Confira o código e contribua no GitHub!';
	@override String get teamPoLo => 'Equipa PoLo';
	@override String get creator => 'Criador e Desenvolvedor Líder';
	@override String get developer => 'Desenvolvedor';
	@override String get leadSupport => 'Apoio Técnico e Documentação Principal';
	@override String get moreContributors => 'Mais colaboradores';
	@override String codeContributor({required Object contributions}) => 'Colaborador de Código: ${contributions}';
	@override String get documentation => 'Documentação';
}

// Path: settings.panels
class Translations$settings$panels$pt extends Translations$settings$panels$en {
	Translations$settings$panels$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get settings => 'Preferências da App';
	@override String get settingsDescription => 'Faça a app funcionar como quer';
	@override String get commonSettings => 'Preferências Comuns';
	@override String get syncDescription => 'Faça backup e sincronize os seus registos entre dispositivos';
	@override String get accountsDescription => 'Credenciais de serviços, dados offline e mais';
	@override String get extensions => 'Extensões e Funcionalidades';
	@override String get extensionsDescription => 'Atividades, Concursos, Painéis do Dashboard e mais funcionalidades';
	@override String get profilesDescription => 'Indicativo do operador e perfil da estação';
	@override String get stationProfiles => 'Perfis de Estação';
	@override String get developerSettings => 'Configurações do Desenvolvedor';
	@override String get developerSettingsDescription => 'Ferramentas de depuração e desenvolvimento';
	@override String get about => 'Sobre';
	@override String get aboutDescription => 'Versão, créditos e informações legais';
	@override String get unavailableTitle => 'Algumas configurações estão indisponíveis';
	@override String get unavailableText => 'O ambiente de execução das extensões não arrancou, por isso faltam as configurações fornecidas pelas extensões.';
	@override String get station => 'Configuração da Estação';
	@override String get stationDescription => 'Controlo CAT e mais opções';
	@override String get peers => 'Outros Dispositivos';
	@override String get peersDescription => 'Ligar a outros dispositivos nas proximidades';
}

// Path: settings.gridPrecisionOpts
class Translations$settings$gridPrecisionOpts$pt extends Translations$settings$gridPrecisionOpts$en {
	Translations$settings$gridPrecisionOpts$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get six => '6 dígitos (FN31pr)';
	@override String get eight => '8 dígitos (FN31pr55)';
}

// Path: settings.gridPrecisionDescription
class Translations$settings$gridPrecisionDescription$pt extends Translations$settings$gridPrecisionDescription$en {
	Translations$settings$gridPrecisionDescription$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get six => '6 dígitos';
	@override String get eight => '8 dígitos';
}

// Path: settings.systemLists
class Translations$settings$systemLists$pt extends Translations$settings$systemLists$en {
	Translations$settings$systemLists$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get currentRadio => 'Rádio Atual';
	@override String radioForPosition({required Object position}) => 'Rádio da Posição ${position}';
	@override String get currentRadioPhrase => 'o rádio principal configurado';
	@override String radioForPositionPhrase({required Object position}) => 'o rádio selecionado para a posição ${position}';
}

// Path: themes.modeFixed
class Translations$themes$modeFixed$pt extends Translations$themes$modeFixed$en {
	Translations$themes$modeFixed$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get light => 'Este tema está sempre no Modo Claro';
	@override String get dark => 'Este tema está sempre no Modo Escuro';
}

// Path: keyboardShortcuts.sets
class Translations$keyboardShortcuts$sets$pt extends Translations$keyboardShortcuts$sets$en {
	Translations$keyboardShortcuts$sets$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get label => 'Conjunto de Atalhos';
	@override String get title => 'Conjuntos de Atalhos de Teclado';
	@override String get manage => 'Gerir Conjuntos de Atalhos…';
	@override String get appDefaults => 'Predefinições da App';
	@override String get carriedName => 'Os Meus Atalhos';
	@override String get appDefaultsLocked => 'As Predefinições da App são as teclas da própria app. Para as alterar, duplique Predefinições da App em Gerir Conjuntos de Atalhos… e use a cópia.';
	@override String get fileLabel => 'Atalhos de teclado Ham2K';
	@override String get fileStem => 'Atalhos de Teclado';
}

// Path: keyboardShortcuts.command
class Translations$keyboardShortcuts$command$pt extends Translations$keyboardShortcuts$command$en {
	Translations$keyboardShortcuts$command$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get commandDialog => 'Abrir o diálogo de comandos';
	@override String get toggleTheme => 'Alternar entre claro e escuro';
	@override String get toggleLanguage => 'Alternar entre inglês e espanhol';
	@override String get fontScaleUp => 'Texto maior';
	@override String get fontScaleDown => 'Texto menor';
	@override String get fontScaleReset => 'Tamanho de texto normal';
	@override String get densityLooser => 'Esquema mais espaçoso';
	@override String get densityDenser => 'Esquema mais denso';
	@override String get densityAuto => 'Densidade automática do esquema';
	@override String get find => 'Procurar no registo';
	@override String keyerMessage({required Object n}) => 'Enviar mensagem ${n}';
	@override String get keyboardMode => 'Ativar ou desativar o modo de teclado';
	@override String get stopKeying => 'Parar o envio';
	@override String get toggleStyle => 'Alternar entre Run e S&P';
	@override String get ptt => 'Pressionar para falar (PTT)';
	@override String get so2rStereo => 'SO2R: escutar ambos os rádios, ou só o que tem o foco';
	@override String get wipe => 'Limpar o contacto que está a ser registado';
	@override String get nextSuggestion => 'Indicativo sugerido seguinte';
	@override String get previousSuggestion => 'Indicativo sugerido anterior';
	@override String get vfoFineUp => 'Subir o VFO um passo fino';
	@override String get vfoFineDown => 'Descer o VFO um passo fino';
	@override String get vfoCoarseUp => 'Subir o VFO um passo largo';
	@override String get vfoCoarseDown => 'Descer o VFO um passo largo';
	@override String get spotsNext => 'Spot seguinte, a subir na banda';
	@override String get spotsPrevious => 'Spot seguinte, a descer na banda';
	@override String get spotsNextMult => 'Novo multiplicador seguinte, a subir na banda';
	@override String get spotsPreviousMult => 'Novo multiplicador seguinte, a descer na banda';
}

// Path: keyboardShortcuts.fixed
class Translations$keyboardShortcuts$fixed$pt extends Translations$keyboardShortcuts$fixed$en {
	Translations$keyboardShortcuts$fixed$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get callsign => 'Teclar indicativos';
	@override String get escape => 'Parar o envio, recuar um passo ou fechar';
	@override String get enter => 'Registar o contacto';
	@override String get space => 'Campo seguinte';
	@override String get tab => 'Campo seguinte ou anterior';
	@override String get arrows => 'Mover entre campos, controlos e o registo';
	@override String get walk => 'Percorrer o registo página a página, ou ir para os seus extremos';
	@override String get undo => 'Desfazer uma limpeza ou uma eliminação';
}

// Path: keyboardShortcuts.editor
class Translations$keyboardShortcuts$editor$pt extends Translations$keyboardShortcuts$editor$en {
	Translations$keyboardShortcuts$editor$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get addShortcut => 'Adicionar Atalho';
	@override String get listening => 'Pressione as teclas do atalho…';
	@override String get listeningHint => 'Esc termina a escuta';
	@override String get addMidi => 'Adicionar Controlo MIDI';
	@override String get listeningMidi => 'Pressione um botão no seu controlador MIDI…';
	@override String get midiNoController => 'Nenhum controlador MIDI está ligado. Adicione um em Configuração da Estação.';
	@override String midiMappedInController({required Object controller}) => 'Esse controlo está mapeado nas configurações do próprio ${controller}, que prevalecem sobre um atalho.';
	@override String get midiAlready => 'Esse controlo já está aqui.';
	@override String midiMoves({required Object command}) => 'Acionou ${command}; guardar move-o para aqui.';
	@override String midiCap({required Object control}) => 'MIDI ${control}';
	@override String get add => 'Adicionar';
	@override String refusedFixed({required Object keys}) => '${keys} pertence aos campos de registo ou a um diálogo, e não pode ser alterado.';
	@override String refusedCallsign({required Object keys}) => '${keys} é como se teclam os indicativos. Mantenha Cmd, Ctrl ou Alt pressionado em conjunto.';
	@override String reserved({required Object keys}) => 'O sistema pode intercetar ${keys} antes de a app o ver.';
	@override String callField({required Object keys}) => '${keys} também se tecla no campo do indicativo, para os comandos de hora e as etiquetas de banda. Se for atribuído, o atalho prevalece aí.';
	@override String already({required Object keys}) => '${keys} já é uma das teclas deste comando.';
	@override String takeIt({required Object keys, required Object command}) => 'Tirar ${keys} a “${command}”';
	@override String get resetDefault => 'Repor Predefinição';
	@override String get remove => 'Remover';
	@override String get commandLabel => 'Comando';
	@override String get commandHint => 'Insira qualquer comando válido, ou vários comandos separados por ";"';
	@override String get removeCommand => 'Remover Comando';
	@override String commandUnknown({required Object text}) => 'Nenhum comando corresponde a “${text}”';
	@override String get noShortcuts => 'Ainda sem tecla';
}

// Path: keyboardShortcuts.file
class Translations$keyboardShortcuts$file$pt extends Translations$keyboardShortcuts$file$en {
	Translations$keyboardShortcuts$file$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get importTitle => 'Importar Atalhos';
	@override String writtenOn({required Object platform}) => 'Escrito em ${platform}.';
	@override String get writtenOnUnknown => 'O ficheiro não indica em que teclado foi escrito.';
	@override String get translate => 'A que deve corresponder cada uma destas teclas neste teclado?';
	@override String get leaveOut => 'Deixar esses atalhos de fora';
	@override String unknown({required Object commands}) => 'Desconhecidos nesta versão, por isso ficaram de fora: ${commands}';
	@override String unreadableChords({required Object chords}) => 'Não são atalhos, por isso ficaram de fora: ${chords}';
	@override String refusedChords({required Object chords}) => 'Teclas que a app reserva para si, por isso ficaram de fora: ${chords}';
	@override String conflicts({required Object keys}) => 'Atribuídas a mais de um comando após a importação: ${keys}';
	@override String get importAction => 'Importar';
}

// Path: keyboardShortcuts.modifier
class Translations$keyboardShortcuts$modifier$pt extends Translations$keyboardShortcuts$modifier$en {
	Translations$keyboardShortcuts$modifier$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get cmd => '⌘ Command';
	@override String get ctrl => 'Ctrl';
	@override String get meta => 'Windows / Super';
}

// Path: keyboardShortcuts.platform
class Translations$keyboardShortcuts$platform$pt extends Translations$keyboardShortcuts$platform$en {
	Translations$keyboardShortcuts$platform$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get macos => 'macOS';
	@override String get ios => 'iPadOS';
	@override String get windows => 'Windows';
	@override String get linux => 'Linux';
	@override String get android => 'Android';
}

// Path: sharedOperations.proposed
class Translations$sharedOperations$proposed$pt extends Translations$sharedOperations$proposed$en {
	Translations$sharedOperations$proposed$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String kept({required Object title}) => 'Os membros guardaram ${title} enquanto os seus dispositivos estavam ausentes';
	@override String get keptAny => 'Os membros guardaram uma das suas operações partilhadas enquanto os seus dispositivos estavam ausentes';
	@override String get review => 'Rever';
	@override String get title => 'O que os membros guardaram';
	@override String get body => 'Enquanto os seus dispositivos estavam ausentes, os dispositivos dos membros guardaram esta operação partilhada. Aceite para a adicionar aos seus registos com tudo o que eles guardaram.';
	@override String station({required Object call}) => 'Estação: ${call}';
	@override String qsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} contacto',
		other: '${count} contactos',
	);
	@override String members({required Object calls}) => 'Guardada por ${calls}';
	@override String get accept => 'Aceitar';
	@override String get unreadable => 'Não foi possível ler o que os membros guardaram. Tente novamente mais tarde';
	@override String get gone => 'Já não há nada pendente para esta operação';
	@override String get notTaken => 'Não foi possível adicionar esta operação aos seus registos';
	@override String get noRecord => 'Os membros guardaram contactos, mas não a operação em si. Tente novamente quando eles tiverem sincronizado';
}

// Path: sharedOperations.ended
class Translations$sharedOperations$ended$pt extends Translations$sharedOperations$ended$en {
	Translations$sharedOperations$ended$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String offer({required Object title}) => '${title} terminou. Guardar uma cópia nos seus registos?';
	@override String get offerAny => 'Uma operação partilhada terminou. Guardar uma cópia nos seus registos?';
	@override String get keep => 'Guardar uma cópia';
	@override String get noThanks => 'Não, obrigado';
	@override String notKept({required Object title}) => 'Não foi possível guardar uma cópia de ${title}. Tentar novamente?';
	@override String get untitled => 'uma operação partilhada';
	@override String purgedEnded({required Object title}) => 'Removemos ${title} deste dispositivo: a partilha terminou';
	@override String purgedRemoved({required Object title}) => 'Removemos ${title} deste dispositivo: foi removido dessa operação';
	@override String purgedLeft({required Object title}) => 'Removemos ${title} deste dispositivo: saiu dessa operação';
}

// Path: sharedOperations.refused
class Translations$sharedOperations$refused$pt extends Translations$sharedOperations$refused$en {
	Translations$sharedOperations$refused$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Alteração não guardada';
	@override String get sharingEnded => 'Esta operação partilhada terminou. Ainda pode lê-la, mas não alterá-la';
	@override String get notAdmitted => 'Este dispositivo não está a participar nesta operação partilhada neste momento, por isso não a pode alterar';
	@override String get noMaker => 'A sincronização tem de estar ativada e ligada à sua conta para registar contactos nesta operação partilhada';
	@override String get viewOnly => 'Pode ver esta operação partilhada, mas não registar contactos nela';
	@override String get notOwnContact => 'Nesta operação partilhada, só pode alterar os contactos que este dispositivo registou';
	@override String get needsManage => 'Só o proprietário ou um gestor desta operação partilhada pode alterar isso';
	@override String get needsOwner => 'Só o proprietário desta operação partilhada pode alterar isso';
}

// Path: wrapped.footer
class Translations$wrapped$footer$pt extends Translations$wrapped$footer$en {
	Translations$wrapped$footer$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String whose({required Object call}) => '${call} em';
}

// Path: wrapped.intro
class Translations$wrapped$intro$pt extends Translations$wrapped$intro$en {
	Translations$wrapped$intro$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'O seu';
	@override String get onTheAir => 'no ar';
	@override String counting({required Object percent}) => 'A sintonizar… ${percent}%';
	@override String get error => 'Não foi possível ler o seu registo';
	@override String notEnough({required Object count, required Object year}) => 'O Wrapped precisa de ${count} QSOs em ${year}';
	@override String get swipe => 'Deslize para cima para desembrulhar o seu ano!';
	@override String get swipeDesktop => 'Desloque-se para baixo para desembrulhar o seu ano!';
}

// Path: wrapped.totals
class Translations$wrapped$totals$pt extends Translations$wrapped$totals$en {
	Translations$wrapped$totals$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Este ano registou';
	@override String get qsos => 'QSOs';
	@override String operations({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'em ${fmtCount} operação',
		other: 'em ${fmtCount} operações',
	);
	@override String days({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'em ${fmtCount} dia',
		other: 'em ${fmtCount} dias diferentes',
	);
	@override String hours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'ao longo de uma hora no ar',
		other: 'ao longo de ${fmtCount} horas no ar',
	);
	@override String minutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'ao longo de um minuto no ar',
		other: 'ao longo de ${fmtCount} minutos no ar',
	);
	@override String everyMinutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${fmtCount} minuto',
		other: '${fmtCount} minutos',
	);
	@override String everyHours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${fmtCount} hora',
		other: '${fmtCount} horas',
	);
	@override String every({required Object every}) => 'É um QSO a cada ${every},';
	@override String get allYear => 'o ano inteiro.';
}

// Path: wrapped.bandsModes
class Translations$wrapped$bandsModes$pt extends Translations$wrapped$bandsModes$en {
	Translations$wrapped$bandsModes$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'A sua casa no dial foi';
	@override String busiest({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${freq} · ${fmtCount} QSO',
		other: '${freq} · ${fmtCount} QSOs',
	);
	@override String cwLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${fmtCount} QSO em CW faz de si',
		other: '${fmtCount} QSOs em CW fazem de si',
	);
	@override String phoneLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${fmtCount} QSO em fonia faz de si',
		other: '${fmtCount} QSOs em fonia fazem de si',
	);
	@override String dataLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${fmtCount} QSO digital faz de si',
		other: '${fmtCount} QSOs digitais fazem de si',
	);
	@override String get cwPersona => 'um fino apreciador de CW';
	@override String get phonePersona => 'uma voz do éter';
	@override String get dataPersona => 'um encantador de modos digitais';
}

// Path: wrapped.activations
class Translations$wrapped$activations$pt extends Translations$wrapped$activations$en {
	Translations$wrapped$activations$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Foi para o terreno e ativou';
	@override String countLine({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'em ${fmtCount} ativação ${program} completa',
		other: 'em ${fmtCount} ativações ${program} completas',
	);
	@override String get favorite => 'O seu local favorito';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${fmtCount} ativação',
		other: '${fmtCount} ativações',
	);
}

// Path: wrapped.hunting
class Translations$wrapped$hunting$pt extends Translations$wrapped$hunting$en {
	Translations$wrapped$hunting$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Do outro lado, caçou';
	@override String countLine({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'em ${fmtCount} QSO ${program}',
		other: 'em ${fmtCount} QSOs ${program}',
	);
	@override String get favorite => 'A referência a que voltou sempre';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${fmtCount} QSO',
		other: '${fmtCount} QSOs',
	);
}

// Path: wrapped.programs
class Translations$wrapped$programs$pt extends Translations$wrapped$programs$en {
	Translations$wrapped$programs$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String pota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'parque',
		other: 'parques',
	);
	@override String sota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'cume',
		other: 'cumes',
	);
	@override String wwff({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'reserva natural',
		other: 'reservas naturais',
	);
	@override String gma({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'cume',
		other: 'cumes',
	);
	@override String wwbota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'bunker',
		other: 'bunkers',
	);
	@override String blha({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'farol',
		other: 'faróis',
	);
	@override String ela({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'farol',
		other: 'faróis',
	);
	@override String bca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'castelo',
		other: 'castelos',
	);
	@override String eca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'castelo',
		other: 'castelos',
	);
	@override String wca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'castelo',
		other: 'castelos',
	);
	@override String llota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'lago',
		other: 'lagos',
	);
	@override String siota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'silo',
		other: 'silos',
	);
	@override String tota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'torre',
		other: 'torres',
	);
	@override String mota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'moinho',
		other: 'moinhos',
	);
	@override String zlota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'local',
		other: 'locais',
	);
	@override String pga({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'gmina',
		other: 'gminas',
	);
	@override String generic({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'referência',
		other: 'referências',
	);
}

// Path: wrapped.people
class Translations$wrapped$people$pt extends Translations$wrapped$people$en {
	Translations$wrapped$people$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Trabalhou';
	@override String stations({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'estação diferente',
		other: 'estações diferentes',
	);
	@override String once({required Object fmtCount}) => '${fmtCount} delas apenas uma vez';
	@override String get bestie => 'O seu melhor amigo no ar';
	@override String together({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${fmtCount} QSO juntos',
		other: '${fmtCount} QSOs juntos',
	);
	@override String get regulars => 'Também na sua marcação rápida';
	@override String qsos({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${fmtCount} QSO',
		other: '${fmtCount} QSOs',
	);
}

// Path: wrapped.dxcc
class Translations$wrapped$dxcc$pt extends Translations$wrapped$dxcc$en {
	Translations$wrapped$dxcc$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Os seus sinais chegaram a';
	@override String entities({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'entidade DXCC',
		other: 'entidades DXCC',
	);
	@override String continents({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'em ${fmtCount} continente',
		other: 'em ${fmtCount} continentes',
	);
	@override String newToLog({required Object fmtCount}) => 'Novas no seu registo: ${fmtCount}';
	@override String andMore({required Object fmtCount}) => 'e mais ${fmtCount}';
	@override String get mostWorked => 'Mais trabalhadas';
}

// Path: wrapped.map
class Translations$wrapped$map$pt extends Translations$wrapped$map$en {
	Translations$wrapped$map$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Onde chegaram os seus QSOs';
	@override String gridSquares({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'grid',
		other: 'grids',
	);
	@override String fields({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'em ${fmtCount} campo Maidenhead',
		other: 'em ${fmtCount} campos Maidenhead',
	);
	@override String ours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'e operou a partir de ${fmtCount} grid',
		other: 'e operou a partir de ${fmtCount} grids',
	);
}

// Path: wrapped.distance
class Translations$wrapped$distance$pt extends Translations$wrapped$distance$en {
	Translations$wrapped$distance$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Os seus sinais percorreram';
	@override String get km => 'quilómetros';
	@override String get miles => 'milhas';
	@override String moon({required Object fmtCount}) => 'Isso dá ${fmtCount} viagens à Lua';
	@override String laps({required Object fmtCount}) => 'Isso dá ${fmtCount} voltas à Terra';
	@override String partLap({required Object percent}) => 'Isso é ${percent}% de uma volta à Terra';
	@override String get longest => 'O seu QSO mais longo alcançou';
}

// Path: wrapped.time
class Translations$wrapped$time$pt extends Translations$wrapped$time$en {
	Translations$wrapped$time$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'As suas horas de operação dizem';
	@override String get nightOwl => 'Ave Noturna';
	@override String get nightOwlLine => 'As bandas são melhores depois de escurecer';
	@override String get earlyBird => 'Patrulha da Alvorada';
	@override String get earlyBirdLine => 'No ar antes do pequeno-almoço';
	@override String get lunchBreak => 'Operador da Hora de Almoço';
	@override String get lunchBreakLine => 'Sandes numa mão, microfone na outra';
	@override String get weekendWarrior => 'Guerreiro de Fim de Semana';
	@override String get weekendWarriorLine => 'Os sábados e domingos são para fazer rádio';
	@override String get anytime => 'Operador a Qualquer Hora';
	@override String get anytimeLine => 'Qualquer hora é boa para fazer rádio';
	@override String bestHour({required num count, required Object fmtCount, required Object date, required Object time}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Melhor hora: ${fmtCount} QSO, ${date} às ${time}',
		other: 'Melhor hora: ${fmtCount} QSOs, ${date} às ${time}',
	);
	@override String busiestDay({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Dia mais movimentado: ${date}, ${fmtCount} QSO',
		other: 'Dia mais movimentado: ${date}, ${fmtCount} QSOs',
	);
}

// Path: wrapped.endings
class Translations$wrapped$endings$pt extends Translations$wrapped$endings$en {
	Translations$wrapped$endings$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Trabalhou indicativos terminados em';
	@override String get kickerAll => 'Indicativos terminados em todas as letras,';
	@override String get aToZ => 'de A a Z';
	@override String ofLetters({required Object total}) => 'de ${total} letras';
	@override String get all => 'Todas, sem exceção.';
	@override String missing({required Object letters}) => 'Ainda em falta: ${letters}';
	@override String missingCount({required Object fmtCount}) => '${fmtCount} letras ainda por encontrar';
	@override String get nextYear => 'Algo para caçar no próximo ano';
}

// Path: wrapped.support
class Translations$wrapped$support$pt extends Translations$wrapped$support$en {
	Translations$wrapped$support$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get weWantTo => 'Queremos dizer';
	@override String get thankYou => 'Obrigado';
	@override String get trusting => 'por confiar todos esses QSOs ao Ham2K!';
	@override String isSupporter({required Object year}) => 'e obrigado por ser um apoiante de ${year}!';
	@override String get moreHelp => 'Mas mais ajuda é sempre bem-vinda para manter este projeto em andamento.';
	@override String get isSubscriber => 'e obrigado por ser subscritor!';
	@override String badgeToo({required Object year}) => 'Quer também o emblema de ${year}?';
	@override String lastChance({required Object year}) => 'Esta é a sua última oportunidade de obter o emblema de ${year}';
	@override String get openSource => 'Esta app é gratuita e Open Source.';
	@override String get relyOnYou => 'Dependemos do apoio de utilizadores como si para manter este projeto em andamento!';
	@override String get sharingHelps => 'Hoje não? Partilhar o seu Wrapped também ajuda.';
	@override String become({required Object year}) => 'Tornar-se Apoiante de ${year}';
	@override String get contributeMore => 'Contribuir mais';
}

// Path: wrapped.notice
class Translations$wrapped$notice$pt extends Translations$wrapped$notice$en {
	Translations$wrapped$notice$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'É hora de refletir';
	@override String text({required Object year}) => 'sobre o seu ${year}';
	@override String get go => 'Vamos lá!';
}

// Path: wrapped.settingsRow
class Translations$wrapped$settingsRow$pt extends Translations$wrapped$settingsRow$en {
	Translations$wrapped$settingsRow$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => 'Wrapped ${year}';
	@override String get description => 'O seu ano no radioamadorismo!';
}

// Path: home.logs.unreadable
class Translations$home$logs$unreadable$pt extends Translations$home$logs$unreadable$en {
	Translations$home$logs$unreadable$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String banner({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Não foi possível ler ${n} QSO deste registo',
		other: 'Não foi possível ler ${n} QSOs deste registo',
	);
	@override String exportRefused({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Não foi possível ler ${n} QSO deste registo, e uma exportação iria deixá-lo de fora',
		other: 'Não foi possível ler ${n} QSOs deste registo, e uma exportação iria deixá-los de fora',
	);
	@override String get details => 'Detalhes…';
	@override String get title => 'QSOs que não foi possível ler';
	@override String get intro => 'Estes QSOs estão guardados neste dispositivo, mas os seus dados estão danificados, por isso o registo deixa-os de fora. Copie os detalhes para os enviar com um pedido de suporte.';
	@override String notJson({required Object detail}) => 'JSON inválido: ${detail}';
	@override String notAnObject({required Object detail}) => 'Não é um registo de QSO: os dados são JSON ${detail}';
	@override String operation({required Object title}) => 'Operação: ${title}';
	@override String get unknownOperation => 'Operação não encontrada neste dispositivo';
	@override String get operationLookupFailed => 'Não foi possível consultar a operação';
	@override String storedData({required Object count}) => 'Dados armazenados (${count} caracteres)';
	@override String get copied => 'Detalhes copiados para a área de transferência';
	@override String get notCopied => 'Não foi possível copiar os detalhes';
}

// Path: home.logs.sheet
class Translations$home$logs$sheet$pt extends Translations$home$logs$sheet$en {
	Translations$home$logs$sheet$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get callsigns => 'Indicativos da Estação';
	@override String get groupBy => 'Agrupar Por';
	@override String get period => 'Período';
}

// Path: home.logs.groupBy
class Translations$home$logs$groupBy$pt extends Translations$home$logs$groupBy$en {
	Translations$home$logs$groupBy$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get none => 'Sem agrupamento';
	@override String get date => 'Data';
	@override String get dx => 'DX';
	@override String get unknownContinent => 'Continente desconhecido';
	@override String get unknownEntity => 'Entidade desconhecida';
	@override String get unknownDate => 'Sem data';
}

// Path: home.logs.period
class Translations$home$logs$period$pt extends Translations$home$logs$period$en {
	Translations$home$logs$period$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get thisMonth => 'Este mês';
	@override String get last3Months => 'Últimos 3 meses';
	@override String get thisYear => 'Este ano';
	@override String get lastYear => 'Ano passado';
	@override String get allTime => 'Desde sempre';
	@override String get custom => 'Intervalo personalizado';
}

// Path: home.logs.periodTitle
class Translations$home$logs$periodTitle$pt extends Translations$home$logs$periodTitle$en {
	Translations$home$logs$periodTitle$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String inSpan({required Object span}) => 'em ${span}';
	@override String get custom => 'Intervalo Personalizado';
}

// Path: home.logs.columns
class Translations$home$logs$columns$pt extends Translations$home$logs$columns$en {
	Translations$home$logs$columns$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get date => 'Data';
	@override String get time => 'Hora';
	@override String get freq => 'Frequência';
	@override String get mode => 'Modo';
	@override String get call => 'Indicativo';
	@override String get name => 'Nome';
	@override String get station => 'Estação';
	@override String get band => 'Banda';
	@override String get sent => 'Enviado';
	@override String get rcvd => 'Recebido';
	@override String get grid => 'Grid';
	@override String get state => 'Estado';
	@override String get country => 'País';
	@override String get refs => 'Refs';
	@override String get qsl => 'QSL';
}

// Path: home.logs.imports
class Translations$home$logs$imports$pt extends Translations$home$logs$imports$en {
	Translations$home$logs$imports$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Importações';
	@override String get adif => 'Importar ADIF…';
	@override String get adifDescription => 'Adicionar os contactos de um ficheiro ADIF aos seus registos';
	@override String get pullSection => 'Obter de Serviços';
	@override String pullFrom({required Object service, required Object destination}) => '${service} · ${destination}';
	@override String lastPulled({required Object date}) => 'Obtido pela última vez ${date}';
	@override String get neverPulled => 'Nunca obtido: a primeira vez traz tudo';
	@override String get pullEverything => 'Obter tudo';
	@override String pulling({required Object service}) => 'A obter de ${service}…';
	@override String pullFailed({required Object service, required Object error}) => 'Não foi possível obter de ${service}: ${error}';
	@override String get pullsUnavailable => 'Os serviços estão indisponíveis neste momento';
}

// Path: home.logs.qsl
class Translations$home$logs$qsl$pt extends Translations$home$logs$qsl$en {
	Translations$home$logs$qsl$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get lotw => 'LoTW';
	@override String get card => 'Cartão QSL';
	@override String get qrz => 'QRZ.com';
	@override String get eqsl => 'eQSL';
	@override String get clublog => 'Club Log';
}

// Path: home.logs.panels
class Translations$home$logs$panels$pt extends Translations$home$logs$panels$en {
	Translations$home$logs$panels$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get qsos => 'Registo de QSOs';
	@override String get qsosDescription => 'Os QSOs do indicativo selecionado, em todas as operações.';
	@override String get info => 'Informações';
	@override String get infoDescription => 'Número total de QSOs, ou a consulta do indicativo do QSO selecionado.';
	@override String get map => 'Mapa';
	@override String get mapDescription => 'A localização do QSO selecionado.';
}

// Path: home.logs.import
class Translations$home$logs$import$pt extends Translations$home$logs$import$en {
	Translations$home$logs$import$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String fileCallsigns({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Indicativo: ${calls}',
		other: 'Indicativos: ${calls}',
	);
	@override String get noStationCall => 'Sem Indicativo da Estação';
	@override String date({required Object date}) => 'Data: ${date}';
	@override String dateRange({required Object range}) => 'Intervalo de datas: ${range}';
	@override String get skippedOne => 'Não foi possível ler 1 registo';
	@override String skippedOther({required Object count}) => 'Não foi possível ler ${count} registos';
	@override String get readingTitle => 'A ler o ficheiro ADIF…';
	@override String get parsingTitle => 'A analisar registos…';
	@override String get comparingTitle => 'A comparar com importações anteriores…';
	@override String get checkingTitle => 'A verificar duplicados…';
	@override String get importingTitle => 'A importar QSOs…';
	@override String readingDetail({required Object kb}) => '${kb} Kb';
	@override String checkingDetail({required Object done, required Object total}) => '${done} de ${total} verificados';
	@override String parsingDetail({required Object done, required Object total}) => '${done} de ${total} Kb';
	@override String comparingDetail({required Object done, required Object total}) => '${done} de ${total} comparados';
	@override String importingDetail({required Object imported, required Object total}) => '${imported} importados, de ${total}';
}

// Path: home.logs.review
class Translations$home$logs$review$pt extends Translations$home$logs$review$en {
	Translations$home$logs$review$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get sheet => 'Conjuntos de Revisão';
	@override String get title => 'Revisão';
	@override String get column => 'Problema';
	@override String count({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} QSO para rever',
		other: '${n} QSOs para rever',
	);
	@override String get pin => 'Manter para mais tarde';
	@override String get unpin => 'Deixar de manter';
	@override String get dismissAll => 'Dispensar todos';
	@override String get close => 'Voltar ao registo';
	@override String get dismiss => 'Dispensar';
	@override String get restore => 'Restaurar';
	@override String get edited => 'Editado entretanto';
	@override String get empty => 'Nada mais para rever aqui';
	@override String get gone => 'Esse conjunto de revisão já não existe';
}

// Path: operation.layout.layouts
class Translations$operation$layout$layouts$pt extends Translations$operation$layout$layouts$en {
	Translations$operation$layout$layouts$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get defaultName => 'Predefinido';
	@override String untitledName({required Object number}) => 'Esquema ${number}';
	@override String switcherLabel({required Object name}) => 'Esquema: ${name}';
	@override String get menuNew => 'Novo…';
	@override String get menuExport => 'Exportar…';
	@override String get menuImport => 'Importar…';
	@override String get menuTitle => 'Esquemas';
	@override String get newTitle => 'Novo Esquema';
	@override String get editTitle => 'Editar Esquema';
	@override String get edit => 'Editar';
	@override String get duplicateCurrent => 'Duplicar o esquema atual';
	@override String get startFromDefault => 'Começar pelo esquema predefinido';
	@override String get nameLabel => 'Nome';
	@override String get descriptionLabel => 'Descrição';
	@override String get create => 'Criar';
	@override String leaveEditTitle({required Object name}) => 'Guardar as alterações a "${name}"?';
	@override String get leaveEditBody => 'Este esquema tem alterações que não guardou.';
	@override String get discard => 'Descartar';
	@override String get deleteTitle => 'Eliminar este esquema?';
	@override String deleteBody({required Object name}) => 'Tem a certeza de que deseja eliminar o esquema "${name}"?';
	@override String get exportTitle => 'Exportar Esquema';
	@override String get exportPick => 'Painéis a exportar';
	@override String get tabSet => 'Grupo de Separadores';
	@override String get exportAction => 'Exportar';
	@override String exported({required Object location}) => 'Esquema guardado em ${location}';
	@override String exportFailed({required Object error}) => 'Não foi possível exportar o esquema: ${error}';
	@override String get importTitle => 'Importar Esquema';
	@override String importFromOtherView({required Object view}) => 'Feito para a vista ${view}: os painéis que só essa vista tem ficam de fora.';
	@override String get viewHome => 'Início';
	@override String get viewOperation => 'Operação';
	@override String get viewLogs => 'Registos';
	@override String get viewChase => 'Caça';
	@override String get importAsNew => 'Como novo esquema';
	@override String get importReplace => 'No lugar deste esquema';
	@override String get importAdd => 'Adicionado a este esquema';
	@override String get importAddHint => 'Os painéis entram numa nova coluna à direita.';
	@override String get importPick => 'Painéis a importar';
	@override String get importReplaceSettings => 'Substituir as configurações dos painéis já configurados aqui';
	@override String get importAction => 'Importar';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename} não é um esquema que esta app consiga ler: ${problem}';
	@override String problemNotYaml({required Object line}) => 'o texto não é YAML válido (linha ${line})';
	@override String get problemNotLayoutFile => 'não é um ficheiro de esquema do Ham2K';
	@override String get problemNewerVersion => 'foi escrito por uma versão mais recente da app';
	@override String get problemNoArrangement => 'não contém nenhuma disposição';
	@override String get problemMalformed => 'parte dele não segue o formato de esquema';
	@override String get problemTooLarge => 'é demasiado grande';
	@override String importPickerFailed({required Object error}) => 'Não foi possível abrir o ficheiro: ${error}';
	@override String importFailed({required Object error}) => 'Não foi possível importar o esquema: ${error}';
	@override String duplicateFailed({required Object error}) => 'Não foi possível copiar o esquema: ${error}';
	@override String get importNothing => 'Nenhum painel escolhido, por isso nada foi importado.';
	@override String importSkipped({required Object panels}) => 'Ficaram de fora: ${panels}';
	@override String importKeptPinned({required Object panels}) => 'Mantido ${panels}: a disposição para ecrãs pequenos não o dispensa.';
	@override String get notOffered => 'Não disponível nesta vista';
	@override String get alreadyPlaced => 'Já está neste esquema';
	@override String needsExtension({required Object name}) => 'Precisa de ${name}';
	@override String get listRecoveredTitle => 'Não foi possível ler os nomes dos esquemas';
	@override String get listRecoveredBody => 'Não foi possível ler a lista de esquemas desta vista. Todos os esquemas continuam aqui, numerados em vez de terem o seu nome.';
}

// Path: operation.layout.panels
class Translations$operation$layout$panels$pt extends Translations$operation$layout$panels$en {
	Translations$operation$layout$panels$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get loggingDescription => 'O registo e os campos de entrada';
	@override String get infoDescription => 'O que sabemos sobre a estação a ser trabalhada';
	@override String get infoTheme => 'Tema';
	@override String get infoThemeApp => 'Automático';
	@override String get infoThemeGray => 'Cinzento';
	@override String get infoThemeMuted => 'Suave';
	@override String get infoThemeContrast => 'Contraste';
	@override String get infoThemeTeal => 'Verde-azulado';
	@override String get infoChecklistStyle => 'Estilo da Lista de Verificação';
	@override String get infoHighlightPending => 'Destacar pendentes';
	@override String get infoHighlightWorked => 'Destacar trabalhados';
	@override String get spotsDescription => 'Spots dos clusters e dos programas de atividades';
	@override String get mapDescription => 'Onde estão os contactos';
	@override String get summariesDescription => 'As estatísticas e pontuações da operação, nas secções e pela ordem que escolher';
	@override String get summariesSections => 'Secções e Ordem';
	@override String get summariesDays => 'Cada dia';
	@override String get summariesReset => 'Repor lista';
	@override String get summariesAllHidden => 'Todas as secções estão ocultas. Escolha as que quer mostrar nas configurações deste painel.';
	@override String get clockDescription => 'Um mostrador de relógio, em qualquer fuso horário';
	@override String get clockFace => 'Mostrador';
	@override String get clockFaceLcd => 'LCD';
	@override String get clockFaceAnalog => 'Analógico';
	@override String get clockZone => 'Fuso Horário';
	@override String get clockZoneUtc => 'UTC';
	@override String get clockZoneDevice => 'Este dispositivo';
	@override String get clockShowSeconds => 'Mostrar segundos';
	@override String get weatherDescription => 'Condições atuais e para as próximas oito horas, no local onde está a operar';
	@override String get weatherUseOperationLocation => 'Usar a localização da operação';
	@override String get weatherLocation => 'Localização';
	@override String get weatherLocationDescription => 'Um grid (FN31pr) ou lat,lon. Ignorado enquanto \'Usar a localização da operação\' estiver selecionado.';
	@override String get weatherNoLocation => 'Sem localização definida. Indique uma localização nas configurações deste painel, ou coloque-o numa operação que tenha uma.';
	@override String weatherBadLocation({required Object location}) => 'Não foi possível ler a localização ${location}. Use um grid como FN31pr, ou 42.36,-71.06.';
	@override String get weatherUnreachable => 'Não foi possível contactar o Open-Meteo — sem rede? Nova tentativa em breve.';
	@override String get weatherUnreadable => 'O Open-Meteo respondeu, mas com nada que se consiga ler. Nova tentativa em breve.';
	@override String weatherGusts({required Object speed}) => 'rajadas ${speed}';
	@override String get panelAgeNow => 'agora mesmo';
	@override String panelAgeMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'há ${count} min',
		other: 'há ${count} min',
	);
	@override String panelAgeHours({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'há ${count} h',
		other: 'há ${count} h',
	);
	@override late final Translations$operation$layout$panels$weatherConditions$pt weatherConditions = Translations$operation$layout$panels$weatherConditions$pt.internal(_root);
	@override String get websiteDescription => 'Uma página web à sua escolha, num painel';
	@override String get websiteUrl => 'Endereço';
	@override String get websiteRefresh => 'Atualizar';
	@override String get websiteRefreshNever => 'Nunca';
	@override String get websiteRefresh1 => 'A cada minuto';
	@override String get websiteRefresh5 => 'A cada 5 minutos';
	@override String get websiteRefresh15 => 'A cada 15 minutos';
	@override String get websiteTitle => 'Nome do Painel';
	@override String get websiteRefreshNow => 'Atualizar Agora';
	@override String get websiteNoUrl => 'Ainda sem endereço. Abra as configurações deste painel para escolher uma página.';
	@override String get websiteBadUrl => 'Isso não parece ser um endereço web. Tem de começar por https://';
	@override String get websiteNotHttps => 'Aqui só podem ser mostrados endereços https://.';
	@override String get websiteUnsupported => 'Não é possível mostrar páginas web num painel neste sistema.';
	@override String get websiteOpenExternally => 'Abrir no Navegador';
	@override String websiteLoadFailed({required Object reason}) => 'Não foi possível carregar a página: ${reason}';
	@override String websiteBack({required Object site}) => 'Voltar a ${site}';
	@override String get remoteScreenDescription => 'Um ecrã, uma app ou uma janela partilhados por outro dos seus dispositivos.';
	@override String get remoteScreenTarget => 'Ecrã';
	@override String get remoteScreenChoose => 'Escolher um ecrã…';
	@override String get remoteScreenPickerTitle => 'Ecrãs Partilhados';
	@override String get remoteScreenPickerEmpty => 'Nenhum dos seus dispositivos está a partilhar um ecrã. Ative Partilhar ecrãs e janelas em Configurações → Outros Dispositivos, no dispositivo que quer ver.';
	@override String get remoteScreenUnset => 'Nenhum ecrã escolhido. Abra as configurações deste painel para escolher um que os seus outros dispositivos estejam a partilhar.';
	@override String get remoteScreenConnecting => 'A ligar…';
	@override String get remoteScreenPeerAway => 'Esse dispositivo não está ligado neste momento.';
	@override String get remoteScreenNotOffered => 'Esse dispositivo deixou de partilhar este ecrã.';
	@override String get remoteScreenNoListener => 'Esse dispositivo não consegue aceitar ligações — verifique a firewall dele.';
	@override String get remoteScreenNoLan => 'Os ecrãs só são partilhados pela rede local, não por Bluetooth.';
	@override String get remoteScreenRefused => 'Esse dispositivo recusou-se a partilhar este ecrã.';
	@override String get remoteScreenAdjust => 'Ajustar Vista';
	@override String get remoteScreenDetail => 'Detalhe';
	@override String get remoteScreenDetailStandard => 'Normal';
	@override String get remoteScreenDetailHigh => 'Alto';
	@override String get remoteScreenDetailMaximum => 'Máximo';
	@override String get remoteScreenAdjustDone => 'OK';
	@override String get remoteScreenZoomIn => 'Ampliar';
	@override String get remoteScreenZoomOut => 'Reduzir';
	@override String get remoteScreenStopped => 'Esse ecrã ou janela já não está a ser mostrado.';
	@override String get remoteScreenCaptureFailed => 'Esse dispositivo não conseguiu capturar esse ecrã — pode precisar da permissão de Gravação de Ecrã.';
	@override String get remoteScreenNoAnswer => 'Esse dispositivo não respondeu. Pode não ter a partilha de ecrã ativada.';
	@override String get remoteScreenNoMedia => 'Não foi possível abrir uma ligação para a imagem. Verifique a firewall deste dispositivo.';
	@override String get remoteScreenWrongAddress => 'Esse dispositivo recusou a ligação para a imagem porque esta veio de outro endereço de rede. Se este dispositivo estiver em mais de uma rede, use apenas uma.';
	@override String get solarDescription => 'Condições solares e geomagnéticas, com propagação banda a banda';
	@override String get solarUnreachable => 'Não foi possível contactar hamqsl.com — sem rede? Nova tentativa em breve.';
	@override String get solarUnreadable => 'hamqsl.com respondeu, mas sem uma leitura que pudéssemos usar. Nova tentativa em breve.';
	@override String get solarAIndex => 'A';
	@override String get solarKIndex => 'Kp';
	@override String get solarBandDay => 'Dia';
	@override String get solarBandNight => 'Noite';
	@override String get solarBandGood => 'Boa';
	@override String get solarBandFair => 'Razoável';
	@override String get solarBandPoor => 'Fraca';
	@override String solarSources({required Object primary, required Object secondary}) => 'Fontes: ${primary}, ${secondary}';
	@override String get remoteScreenDegraded => 'A ligação está com dificuldades — a saltar fotogramas.';
	@override String get remoteScreenStalled => 'Os fotogramas deixaram de chegar — esta ligação pode ser demasiado lenta.';
	@override String get radioDescription => 'O painel frontal de um rádio — frequência, modo e potência, sob controlo CAT';
	@override String get radioStyle => 'Estilo';
	@override String get radioStyleLcd => 'LCD';
	@override String get radioStyleModern => 'Moderno';
	@override String get radioRadio => 'Rádio';
	@override String radioAutoNamed({required Object name}) => 'VFO A — ${name}';
	@override String get radioAutoNone => 'VFO A — nenhum rádio designado';
	@override String get radioNoRadio => 'Nenhum rádio para mostrar. Escolha um nas configurações deste painel, ou adicione um em Configuração da Estação.';
	@override String get radioNotConfigured => 'Este rádio ainda não está configurado. Escolha a sua porta ou endereço em Configuração da Estação.';
	@override String get radioNoFrequency => '—';
	@override String get radioOff => 'Rádio não ligado';
	@override String get radioWatts => 'W';
	@override String get radioConnect => 'Ligar este rádio';
	@override String get radioDisconnect => 'Desligar este rádio';
	@override String get radioStopConnecting => 'Parar a ligação a este rádio';
	@override String get radioStale => 'SEM DADOS';
	@override String get radioTransmitting => 'TX';
	@override String get radioSwr => 'ROE';
	@override String get radioAlc => 'ALC';
	@override String get radioComp => 'COMP';
	@override String get radioVolts => 'V';
	@override String get radioSwrHigh => 'ROE alta';
	@override String get rotatorNoRotator => 'Nenhum rotor para mostrar. Escolha um nas configurações deste painel, ou adicione um em Configuração da Estação.';
	@override String get rotatorNoLocation => 'Sem localização onde centrar um mapa. Defina uma nas configurações deste painel.';
	@override String get rotatorDisconnected => 'sem ligação';
	@override String get rotatorNoReading => '—';
	@override String get rotatorNotResponding => 'sem resposta';
	@override String get rotatorResetView => 'Mostrar novamente o mapa inteiro';
	@override String get mapResetView => 'Voltar à vista própria do painel';
	@override String rotatorElevation({required Object degrees}) => '${degrees}° el';
	@override String get rotatorNorth => 'N';
	@override String get rotatorEast => 'E';
	@override String get rotatorSouth => 'S';
	@override String get rotatorWest => 'O';
}

// Path: operation.export.compactFileNames
class Translations$operation$export$compactFileNames$pt extends Translations$operation$export$compactFileNames$en {
	Translations$operation$export$compactFileNames$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Usar nomes compactados de ficheiros';
	@override String get descriptionOn => 'Nomes curtos, feitos para os serviços de envio, como N0CALL@US-1234-20260727.adi';
	@override String get descriptionOff => 'Nomes legíveis, como 2026-07-27 N0CALL at US-1234.adi';
}

// Path: operation.export.includePrivateData
class Translations$operation$export$includePrivateData$pt extends Translations$operation$export$includePrivateData$en {
	Translations$operation$export$includePrivateData$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Incluir informações privadas';
	@override String get descriptionOn => 'Nomes, moradas, emails, grids e notas são incluídos';
	@override String get descriptionOff => 'Nomes, moradas, emails, grids e notas ficam de fora';
	@override String get note => 'A Exportação ADIF Completa inclui sempre tudo';
}

// Path: operation.export.stash
class Translations$operation$export$stash$pt extends Translations$operation$export$stash$en {
	Translations$operation$export$stash$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get needsEmailTitle => 'Adicione primeiro um endereço de email';
	@override String get needsEmailBody => 'O Arquivo de Ficheiros do Ham2K envia os seus ficheiros para o endereço de email da sua conta LoFi, e é com ele que faz login em stash.ham2k.net. A sua conta ainda não tem um endereço confirmado — adicione-o em Configurações › Sincronização na Nuvem.';
	@override String get openSyncSettings => 'Abrir Sincronização na Nuvem';
	@override String get replaceTitle => 'Envio recente será substituído';
	@override String replaceBody({required Object name}) => 'Enviou “${name}” há menos de 6 horas e ainda não foi descarregado. As contas gratuitas mantêm um stash de cada vez, por isso enviar agora substitui-o.';
	@override String get replaceConfirm => 'Enviar assim mesmo';
	@override String get failedTitle => 'Não foi possível enviar para o Arquivo de Ficheiros do Ham2K';
	@override String get sentTitle => 'Enviado para o Arquivo de Ficheiros do Ham2K';
	@override String retrieve({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Pode recuperar este ficheiro visitando **[stash.ham2k.net](https://stash.ham2k.net)** em qualquer navegador.',
		other: 'Pode recuperar estes ficheiros visitando **[stash.ham2k.net](https://stash.ham2k.net)** em qualquer navegador.',
	);
	@override String get mayHaveArrived => 'Sem resposta do Arquivo de Ficheiros — o ficheiro pode ter chegado na mesma. Verifique stash.ham2k.net antes de enviar novamente';
	@override String get notSent => 'não enviado';
	@override String notArrived({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Este ficheiro não chegou:',
		other: 'Estes ${n} ficheiros não chegaram:',
	);
	@override String get emailOffer => 'Ou, para sua conveniência, podemos enviar-lhe um e-mail com uma ligação direta.';
	@override String get emailMe => 'Enviar-me um Link por Email';
	@override String get emailSent => 'Enviámos-lhe por email um link para descarregar.';
	@override String emailFailed({required Object error}) => 'Não foi possível enviar o email: ${error}';
	@override String get freeTier => 'As contas gratuitas só podem manter um stash de cada vez. Quem subscrever pode manter quantos quiserem.';
	@override String sentStatus({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} ficheiro enviado para o Arquivo de Ficheiros do Ham2K (stash.ham2k.net)',
		other: '${n} ficheiros enviados para o Arquivo de Ficheiros do Ham2K (stash.ham2k.net)',
	);
}

// Path: operation.export.push
class Translations$operation$export$push$pt extends Translations$operation$export$push$en {
	Translations$operation$export$push$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sincronizar e Enviar para Serviços';
	@override String get pushOnlyTitle => 'Enviar para Serviços';
	@override String toSend({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} QSO por enviar',
		other: '${n} QSOs por enviar',
	);
	@override String toDelete({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} por remover',
		other: '${n} por remover',
	);
	@override String toSendTo({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} QSO por enviar para ${destination}',
		other: '${n} QSOs por enviar para ${destination}',
	);
	@override String allSent({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} QSO enviado',
		other: 'Todos os ${n} QSOs enviados',
	);
	@override String allSentTo({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} QSO enviado para ${destination}',
		other: 'Todos os ${n} QSOs enviados para ${destination}',
	);
	@override String sentSoFar({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} QSO enviado',
		other: '${n} QSOs enviados',
	);
	@override String get nothingToSend => 'Nada para enviar';
	@override String get done => 'Concluído';
	@override String pending({required Object count}) => '${count} pendentes';
	@override String completed({required Object count}) => '${count} concluídos';
	@override String get button => 'Enviar';
	@override String buttonFor({required Object name}) => 'Enviar: ${name}';
	@override String progress({required Object done, required Object total}) => 'A enviar ${done} de ${total}…';
	@override String failed({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} falhou: ${error}',
		other: '${n} falharam, o primeiro: ${error}',
	);
	@override String pushFailed({required Object error}) => 'O envio falhou: ${error}';
	@override String get timedOut => 'O serviço demorou demasiado a responder, por isso o envio parou. Envie novamente para terminar.';
	@override String loadFailed({required Object error}) => 'Não foi possível verificar os serviços: ${error}';
	@override String get checkFailed => 'Não foi possível verificar';
	@override String get review => 'Rever';
	@override String reviewFor({required Object name}) => 'Rever os QSOs que ${name} não aceitou';
	@override String get reviewNotKept => 'Por motivos inesperados, não foi possível preparar a lista de revisão dos erros e outros problemas. Envie novamente para tentar outra vez.';
}

// Path: operation.spots.continents
class Translations$operation$spots$continents$pt extends Translations$operation$spots$continents$en {
	Translations$operation$spots$continents$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get af => 'África';
	@override String get as => 'Ásia';
	@override String get eu => 'Europa';
	@override String get na => 'América do Norte';
	@override String get oc => 'Oceânia';
	@override String get sa => 'América do Sul';
	@override String get an => 'Antártida';
}

// Path: operation.spots.filters
class Translations$operation$spots$filters$pt extends Translations$operation$spots$filters$en {
	Translations$operation$spots$filters$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Filtrar Spots';
	@override String get band => 'Banda';
	@override String get mode => 'Modo';
	@override String get age => 'Antiguidade';
	@override String get sources => 'Fontes';
	@override String get continent => 'Continente';
	@override String get sorting => 'Ordenação';
	@override String get sortByTime => 'Por Tempo do Spot';
	@override String get sortByFrequency => 'Por Frequência';
	@override String get sortByWanted => 'Mais Procurados';
	@override String get groupByBand => 'Agrupar por Banda';
	@override String get groupCallsWithNotes => 'Agrupar Indicativos com Observações';
	@override String get alertingOnly => 'Só Spots com Alertas';
	@override String get sourceNoReply => 'Sem resposta';
	@override String get sourceError => 'Erro';
	@override String get sourceLocal => 'Inseridos aqui';
}

// Path: operation.spots.logConflict
class Translations$operation$spots$logConflict$pt extends Translations$operation$spots$logConflict$en {
	Translations$operation$spots$logConflict$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'O painel de registo está ocupado';
	@override String get editingBody => 'Está a editar um contacto registado. Registar este spot em vez disso, ou voltar e terminar a edição?';
	@override String get composingBody => 'Começou a inserir um contacto. Registar este spot em vez disso, ou voltar e terminar o que estava a teclar?';
	@override String get goBack => 'Voltar';
	@override String get clearAndLog => 'Limpar e registar spot';
}

// Path: settings.logging.leftieMode
class Translations$settings$logging$leftieMode$pt extends Translations$settings$logging$leftieMode$en {
	Translations$settings$logging$leftieMode$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Modo Canhoto';
	@override String get descriptionOn => 'A usar o esquema para canhotos';
	@override String get descriptionOff => 'A usar o esquema para destros';
}

// Path: settings.logging.countryFlags
class Translations$settings$logging$countryFlags$pt extends Translations$settings$logging$countryFlags$en {
	Translations$settings$logging$countryFlags$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bandeiras dos Países';
	@override String get dx => 'Mostrar apenas para contactos DX';
	@override String get all => 'Mostrar bandeiras para todos os contactos';
	@override String get none => 'Não mostrar bandeiras';
}

// Path: settings.logging.countryFlagsDescription
class Translations$settings$logging$countryFlagsDescription$pt extends Translations$settings$logging$countryFlagsDescription$en {
	Translations$settings$logging$countryFlagsDescription$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get dx => 'A mostrar bandeiras apenas para contactos DX';
	@override String get all => 'A mostrar bandeiras para todos os contactos';
	@override String get none => 'A não mostrar bandeiras';
}

// Path: settings.logging.suggestDefaultOperator
class Translations$settings$logging$suggestDefaultOperator$pt extends Translations$settings$logging$suggestDefaultOperator$en {
	Translations$settings$logging$suggestDefaultOperator$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sugerir Operador';
	@override String get descriptionOn => 'A propor o seu indicativo como operador quando uma operação usa um indicativo de estação diferente';
	@override String get descriptionOff => 'A deixar o operador em branco, a menos que o preencha';
}

// Path: settings.logging.showBearing
class Translations$settings$logging$showBearing$pt extends Translations$settings$logging$showBearing$en {
	Translations$settings$logging$showBearing$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mostrar Direção';
	@override String get descriptionOn => 'A mostrar a direção estimada para a estação';
	@override String get descriptionOff => 'A não mostrar informação de direção';
}

// Path: settings.logging.showReverseBearing
class Translations$settings$logging$showReverseBearing$pt extends Translations$settings$logging$showReverseBearing$en {
	Translations$settings$logging$showReverseBearing$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mostrar também direção inversa';
	@override String get descriptionOn => 'A mostrar também a direção a partir da estação, como "45° / 225°"';
	@override String get descriptionOff => 'A mostrar apenas a direção para a estação';
}

// Path: settings.logging.swapLoggingFields
class Translations$settings$logging$swapLoggingFields$pt extends Translations$settings$logging$swapLoggingFields$en {
	Translations$settings$logging$swapLoggingFields$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Trocar a ordem dos campos de registo';
	@override String get oursFirst => 'Os nossos primeiro';
	@override String get theirsFirst => 'Os deles primeiro';
	@override String get byStyle => 'Conforme Run / S&P';
}

// Path: settings.logging.swapLoggingFieldsDescription
class Translations$settings$logging$swapLoggingFieldsDescription$pt extends Translations$settings$logging$swapLoggingFieldsDescription$en {
	Translations$settings$logging$swapLoggingFieldsDescription$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get oursFirst => 'A mostrar sempre os nossos campos primeiro';
	@override String get theirsFirst => 'A mostrar sempre os campos deles primeiro';
	@override String get byStyle => 'Os campos deles primeiro quando procura e responde (S&P)';
}

// Path: settings.logging.trackOpStyle
class Translations$settings$logging$trackOpStyle$pt extends Translations$settings$logging$trackOpStyle$en {
	Translations$settings$logging$trackOpStyle$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Acompanhar os estilos de operação run / S&P';
	@override String get never => 'Nunca';
	@override String get keyer => 'Ao usar um Keyer';
	@override String get always => 'Sempre';
}

// Path: settings.logging.trackOpStyleDescription
class Translations$settings$logging$trackOpStyleDescription$pt extends Translations$settings$logging$trackOpStyleDescription$en {
	Translations$settings$logging$trackOpStyleDescription$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get never => 'A não acompanhar se chama CQ (run) ou procura e responde (S&P)';
	@override String get keyer => 'A acompanhar assim que envia uma mensagem com o keyer, ou escolhe Run ou S&P, numa operação';
	@override String get always => 'A acompanhar se chama CQ (run) ou procura e responde (S&P), e a registá-lo em cada contacto';
}

// Path: settings.logging.alwaysShowStyle
class Translations$settings$logging$alwaysShowStyle$pt extends Translations$settings$logging$alwaysShowStyle$en {
	Translations$settings$logging$alwaysShowStyle$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mostrar sempre o indicador Run/S&P';
	@override String get descriptionOn => 'A mostrar em run ou em S&P';
	@override String get descriptionOff => 'A mostrar apenas em run';
}

// Path: settings.logging.autoAdvanceFields
class Translations$settings$logging$autoAdvanceFields$pt extends Translations$settings$logging$autoAdvanceFields$en {
	Translations$settings$logging$autoAdvanceFields$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Avançar Campos Automaticamente';
	@override String get description => 'Avançar automaticamente quando o valor completo é inserido, apenas em alguns campos (marcados com *)';
}

// Path: settings.logging.defaultReport
class Translations$settings$logging$defaultReport$pt extends Translations$settings$logging$defaultReport$en {
	Translations$settings$logging$defaultReport$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Relatório predefinido — Fonia';
	@override String get description => 'Usado quando Enviado ou Recebido fica vazio em SSB, FM ou AM';
}

// Path: settings.logging.defaultReportCW
class Translations$settings$logging$defaultReportCW$pt extends Translations$settings$logging$defaultReportCW$en {
	Translations$settings$logging$defaultReportCW$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Relatório predefinido — CW e dados';
	@override String get description => 'Usado quando Enviado ou Recebido fica vazio em CW, RTTY e outros modos de dados';
}

// Path: settings.logging.defaultReportFT8
class Translations$settings$logging$defaultReportFT8$pt extends Translations$settings$logging$defaultReportFT8$en {
	Translations$settings$logging$defaultReportFT8$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Relatório predefinido — FT8 e modos de sinais fracos';
	@override String get description => 'Usado quando Enviado ou Recebido fica vazio em FT8, FT4, JS8, Q65 e nos modos JT';
}

// Path: settings.logging.numbersRow
class Translations$settings$logging$numbersRow$pt extends Translations$settings$logging$numbersRow$en {
	Translations$settings$logging$numbersRow$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Linha de Números';
	@override String get description => 'Mostrar uma linha de teclas numéricas por cima do teclado durante o registo';
}

// Path: settings.logging.numbersRowExtra
class Translations$settings$logging$numbersRowExtra$pt extends Translations$settings$logging$numbersRowExtra$en {
	Translations$settings$logging$numbersRowExtra$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tecla de barra e ponto';
	@override String get description => 'Adiciona uma tecla contextual: “/” para indicativos, “.” para números';
}

// Path: settings.logging.numbersRowVibrate
class Translations$settings$logging$numbersRowVibrate$pt extends Translations$settings$logging$numbersRowVibrate$en {
	Translations$settings$logging$numbersRowVibrate$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vibrar ao pressionar teclas';
	@override String get description => 'Resposta tátil ao tocar numa tecla numérica';
}

// Path: settings.catServer.protocolOpts
class Translations$settings$catServer$protocolOpts$pt extends Translations$settings$catServer$protocolOpts$en {
	Translations$settings$catServer$protocolOpts$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get off => 'Desativado';
	@override String get rigctld => 'Hamlib rigctld';
	@override String get flrig => 'flrig';
	@override String get hrd => 'Ham Radio Deluxe®';
	@override String get n3fjp => 'N3FJP';
}

// Path: settings.cluster.errors
class Translations$settings$cluster$errors$pt extends Translations$settings$cluster$errors$en {
	Translations$settings$cluster$errors$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get noCall => 'sem indicativo de operador para fazer login';
	@override String get connectFailed => 'não foi possível contactar o nó';
	@override String get needsPassword => 'o nó pede uma palavra-passe e não há nenhuma guardada';
	@override String get loginFailed => 'o nó não aceitou o login';
	@override String get disconnected => 'o nó fechou a ligação';
	@override String get timeout => 'o nó não respondeu';
	@override String get off => 'Ligar ao cluster está desativado';
}

// Path: settings.radio.units
class Translations$settings$radio$units$pt extends Translations$settings$radio$units$en {
	Translations$settings$radio$units$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get ms => 'ms';
	@override String get kHz => 'kHz';
	@override String get kHzPerSecond => 'kHz/s';
	@override String get hz => 'Hz';
}

// Path: settings.radio.pttKey
class Translations$settings$radio$pttKey$pt extends Translations$settings$radio$pttKey$en {
	Translations$settings$radio$pttKey$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Controlar o PTT com o Teclado';
	@override late final Translations$settings$radio$pttKey$modes$pt modes = Translations$settings$radio$pttKey$modes$pt.internal(_root);
	@override late final Translations$settings$radio$pttKey$descriptions$pt descriptions = Translations$settings$radio$pttKey$descriptions$pt.internal(_root);
	@override String get key => 'Tecla PTT';
	@override String get pill => 'TX';
	@override String get transmitting => 'A transmitir';
}

// Path: settings.radio.smartVfoSnap
class Translations$settings$radio$smartVfoSnap$pt extends Translations$settings$radio$smartVfoSnap$en {
	Translations$settings$radio$smartVfoSnap$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Arredondamento Inteligente do VFO';
	@override String get descriptionOn => 'Depois de parar de rodar o VFO, a arredondar a frequência para um passo sensato. Só nos modos de voz.';
	@override String get descriptionOff => 'A manter a frequência exatamente onde a sintonizou.';
}

// Path: settings.radio.snapDebounce
class Translations$settings$radio$snapDebounce$pt extends Translations$settings$radio$snapDebounce$en {
	Translations$settings$radio$snapDebounce$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Arredondamento: Tempo de espera';
	@override String get description => 'Quanto tempo o VFO tem de estar parado antes de a frequência ser arredondada. Mais curto parece imediato; mais longo dá margem a um movimento lento.';
}

// Path: settings.radio.snapLongMove
class Translations$settings$radio$snapLongMove$pt extends Translations$settings$radio$snapLongMove$en {
	Translations$settings$radio$snapLongMove$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Arredondamento: Movimento longo';
	@override String get description => 'Mova pelo menos esta distância e a frequência é arredondada para um kHz inteiro, por mais devagar que tenha terminado.';
}

// Path: settings.radio.snapMinMove
class Translations$settings$radio$snapMinMove$pt extends Translations$settings$radio$snapMinMove$en {
	Translations$settings$radio$snapMinMove$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Arredondamento: Movimento mínimo';
	@override String get description => 'Mova menos do que isto e a frequência não é arredondada, para não interferir na sintonia fina.';
}

// Path: settings.radio.snapMinSpeed
class Translations$settings$radio$snapMinSpeed$pt extends Translations$settings$radio$snapMinSpeed$en {
	Translations$settings$radio$snapMinSpeed$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Arredondamento: Movimento mais lento';
	@override String get description => 'Rode o VFO mais devagar do que isto e a frequência não é arredondada, a menos que tenha sido um movimento longo.';
}

// Path: settings.radio.enterSends
class Translations$settings$radio$enterSends$pt extends Translations$settings$radio$enterSends$en {
	Translations$settings$radio$enterSends$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get pillOff => 'Sem ESM';
	@override String get pillRun => 'ESM Run';
	@override String get pillSp => 'ESM S&P';
	@override String get field => 'Enter envia mensagens';
	@override String get off => 'Desativado';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
	@override String semantics({required Object state}) => 'Enter Envia Mensagens: ${state}. Toque para alterar.';
}

// Path: settings.radio.keyerSpeed
class Translations$settings$radio$keyerSpeed$pt extends Translations$settings$radio$keyerSpeed$en {
	Translations$settings$radio$keyerSpeed$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Velocidade do keyer';
	@override String get unit => 'WPM';
	@override String pill({required Object wpm}) => '${wpm} wpm';
}

// Path: settings.radio.cwMessages
class Translations$settings$radio$cwMessages$pt extends Translations$settings$radio$cwMessages$en {
	Translations$settings$radio$cwMessages$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mensagens do Keyer de CW';
	@override String get notSupported => 'O rádio atual não suporta manipulação de CW';
	@override String key({required Object n}) => 'M${n}';
	@override String messageTitle({required Object n}) => 'Mensagem ${n}';
	@override String get labelField => 'Etiqueta';
	@override String labelKey({required Object n}) => 'Etiqueta de F${n}';
	@override String get details => 'Detalhes';
	@override String get empty => '(vazia)';
	@override String get sets => 'Conjunto de Mensagens';
	@override String get setDefault => 'Predefinido';
	@override String get setPota => 'POTA';
	@override String get setEsm => 'Mensagens ESM';
	@override String get setSaved => 'As Minhas Mensagens';
	@override String get setsTitle => 'Conjuntos de Mensagens de CW';
	@override String get manageSets => 'Gerir Conjuntos de CW…';
	@override String get fileLabel => 'Conjunto de mensagens de CW do Ham2K';
	@override String get fileStem => 'Mensagens de CW';
	@override String get repeat => 'Repetir Mensagem 1';
	@override String get repeatShort => 'Repetir M1';
	@override String get cooldown => 'Intervalo antes de repetir';
	@override String cooldownSeconds({required Object n}) => '${n} segundos';
	@override String get repeatWait => 'A repetir';
	@override String get keyboard => 'Teclar para enviar';
	@override String get keyboardField => 'Teclar para enviar';
	@override String get help => 'Ajuda';
	@override String get helpTitle => 'Escrever Mensagens de CW';
	@override String get helpIntro => 'As mensagens podem usar modelos com os seguintes valores:';
	@override String get helpOpCall => 'O seu indicativo';
	@override String get helpQsoCall => 'O indicativo deles — numa pilha //, o indicativo que será registado';
	@override String get helpQsoFullCall => 'O indicativo deles, se houver um indicativo válido; em branco para um parcial';
	@override String get helpQsoPartial => 'Um indicativo parcial; em branco se houver um indicativo completo válido';
	@override String get helpQsoNextCall => 'Numa pilha //, o indicativo que será selecionado para registar a seguir, se houver um indicativo completo válido';
	@override String get helpQsoNextPartial => 'Numa pilha //, o parcial seguinte depois de registar o contacto atual';
	@override String get helpQsoName => 'O nome próprio deles, tal como foi teclado ou, se não, o da consulta';
	@override String get helpQsoState => 'O estado deles, tal como foi teclado ou, se não, o da consulta';
	@override String get helpKeyerMsg => 'A mensagem 1 tal como seria enviada, dentro de outra mensagem. Válido para as mensagens 1 a 8';
	@override String get helpQsoRst => 'O relatório que está a enviar';
	@override String get helpQsoSerial => 'O seu número de série, num concurso que o envie';
	@override String get helpPad => 'Preenche com zeros até esse número de dígitos: 7 é enviado como 007';
	@override String get helpCut => 'Números abreviados, T para 0 e N para 9: 599 é enviado como 5NN';
	@override String get helpCutDigits => 'Escolhe os dígitos a abreviar, entre aspas — 0 é T, 1 é A, 5 é E, 9 é N';
	@override String get helpFullExample => 'Exemplo completo:';
	@override String get helpExample => 'Envia W1AW 5NN TT7';
	@override String get helpEsmIntro => 'Com Enter Envia Mensagens ativado, o Enter envia as mensagens pela respetiva tecla de função, como faz o N1MM. O conjunto Mensagens ESM começa com estas:';
	@override String get helpEsmCq => 'Em run, Enter com o campo do indicativo vazio chama CQ';
	@override String get helpEsmExchange => 'A sua troca: depois do indicativo deles em run, depois de eles responderem em S&P';
	@override String get helpEsmThanks => 'Agradecimento, depois de o contacto ser registado: qso é o contacto tal como foi registado, next o que vem a seguir';
	@override String get helpEsmMyCall => 'Em S&P, o seu indicativo para a estação a que está a responder';
	@override String get helpEsmHisCall => 'Em run, o indicativo deles antes da sua troca';
	@override String get helpEsmAgain => 'Pede repetição quando nada da troca deles foi copiado';
	@override String get helpEsmStackThanks => 'F3 sugerido para pilhas //: agradece, depois chama a próxima estação da pilha e envia a sua troca, ou pergunta por um parcial (TU KR?); sem mais nada na pilha, apenas TU';
}

// Path: settings.radio.keyerControl
class Translations$settings$radio$keyerControl$pt extends Translations$settings$radio$keyerControl$en {
	Translations$settings$radio$keyerControl$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get label => 'Keyer';
	@override String get cw => 'WPM';
	@override String cwSpeed({required Object wpm}) => '${wpm} WPM';
	@override String get voice => 'Voz';
}

// Path: settings.radio.voiceMessages
class Translations$settings$radio$voiceMessages$pt extends Translations$settings$radio$voiceMessages$en {
	Translations$settings$radio$voiceMessages$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mensagens do Keyer de Fonia';
	@override String get notSupported => 'O rádio atual não suporta mensagens de fonia';
	@override String key({required Object n}) => 'M${n}';
	@override String message({required Object n}) => 'Mensagem ${n}';
	@override String messageTitle({required Object n}) => 'Memória de voz ${n}';
	@override String get labelField => 'Etiqueta';
	@override String labelKey({required Object n}) => 'Etiqueta da memória de voz ${n}';
	@override String durationSeconds({required Object n}) => '${n} s';
	@override String get emptyOnRadio => 'Vazia';
	@override String get notMeasured => 'Duração desconhecida';
	@override String get recordButton => 'Gravar';
	@override String get stopButton => 'Parar';
	@override String get repeat => 'Repetir Mensagem 1';
	@override String recordHelpTitle({required Object model}) => 'Notas sobre o ${model}:';
	@override String namedOnDevice({required Object device}) => 'Estas memórias estão no rádio de ${device}. Os seus nomes e durações pertencem a esse dispositivo.';
	@override String get namedOnRadio => 'Guardado no rádio, onde os seus outros clientes também o veem.';
	@override String get recordHelpYaesuDvs => 'Aguarde pelo indicador [REC] no rádio, depois mantenha o botão PTT pressionado e grave a sua mensagem. Termine-a pressionando o botão PARAR aqui na app antes de soltar o PTT, para evitar cliques indesejados.';
	@override String get recordHelpFt891 => 'Aguarde até o indicador [REC] piscar pelo menos quatro vezes, depois mantenha o botão PTT pressionado e grave a sua mensagem. Termine-a pressionando o botão PARAR aqui na app antes de soltar o PTT, para evitar cliques indesejados.';
	@override String get recordHelpK3 => 'Ajuste o ganho MIC para 5 barras de ALC nos picos de voz. Toque em REC (nunca em PTT), depois em M1–M4, fale e toque em REC para parar. Mantenha REC pressionado para alternar entre os dois bancos do rádio.';
	@override String get pill => 'Voz';
	@override String play({required Object n}) => 'Reproduzir memória ${n}';
	@override String get stop => 'Parar';
	@override String record({required Object n}) => 'Gravar memória ${n}';
	@override String get stopRecording => 'Parar gravação';
	@override String get playing => 'A reproduzir…';
	@override String get recording => 'A gravar…';
	@override String recordingMemory({required Object label}) => 'A gravar ${label}';
	@override String get doubtful => 'O rádio reproduziu-a? Indicou de imediato que estava inativo.';
	@override String get recordOnRadio => 'Tem de gravar as memórias no próprio rádio.';
	@override String get sets => 'Conjunto de Mensagens';
	@override String get soundFilesSet => 'Ficheiros de som neste computador';
	@override String get openFileButton => 'Abrir Ficheiro';
	@override String deleteSetConfirm({required Object name}) => 'Eliminar ${name} e as suas gravações? Isto não pode ser desfeito.';
	@override String get setsTitle => 'Conjuntos de Mensagens de Voz';
	@override String get manageSets => 'Gerir Conjuntos de Voz…';
	@override String get fileLabel => 'Conjunto de mensagens de voz do Ham2K';
	@override String get fileStem => 'Mensagens de Voz';
	@override String get output => 'Enviar áudio para';
	@override String outputFor({required Object radio}) => 'Enviar áudio do Rádio ${radio} para';
	@override String get input => 'Gravar de';
	@override String get outputRadio => 'Enviar para o rádio pela rede';
	@override String get inputDefault => 'Predefinição do sistema';
	@override String get pickDevice => 'Escolha um dispositivo de som';
	@override String deviceMissing({required Object name}) => '${name} (não ligado)';
	@override String get lead => 'Atraso após acionar o PTT';
	@override String get tail => 'Atraso antes de libertar o PTT';
	@override String millis({required Object n}) => '${n} ms';
	@override String get listenButton => 'Escutar';
	@override String get notRecorded => 'Não gravada';
	@override String get unplayable => 'Não é possível reproduzir este ficheiro';
	@override String get problemNoOutput => 'Escolha o dispositivo de som que alimenta o rádio antes de reproduzir uma mensagem.';
	@override String get problemOutputMissing => 'O dispositivo de som que alimenta o rádio não está ligado.';
	@override String get problemInputMissing => 'O dispositivo de gravação não está ligado.';
	@override String get problemDeviceFailed => 'Não foi possível abrir o dispositivo de som.';
	@override String get problemNotRecorded => 'Essa mensagem ainda não tem gravação.';
	@override String get problemRecordingSilent => 'O dispositivo de gravação não captou nenhum som, por isso a mensagem ficou como estava. Verifique a entrada e se a app tem permissão para usar o microfone.';
	@override String get problemRadioAudioUnavailable => 'O rádio não está a aceitar áudio da app neste momento. É necessária uma ligação de rede ao rádio.';
	@override String get problemSourceRefused => 'O rádio não mudou o seu áudio de transmissão para a app, por isso a mensagem parou. Configure o rádio para transmitir o áudio da app.';
	@override String get problemCannotKey => 'Não é possível acionar o PTT deste rádio por CAT, por isso o computador não consegue reproduzir mensagens através dele.';
	@override String get problemUnplayable => 'O ficheiro dessa mensagem não é um ficheiro de som que a app consiga reproduzir. Use um ficheiro WAV, FLAC ou MP3, ou grave-a novamente.';
	@override String get problemRecordingFailed => 'A gravação foi interrompida, por isso a mensagem ficou como estava. Verifique se o dispositivo de gravação continua ligado e se há espaço no disco.';
	@override String get problemFileFailed => 'Não foi possível guardar a gravação no lugar da mensagem, por isso a mensagem ficou como estava.';
	@override String problemWordsMissing({required Object words}) => 'Essa mensagem precisa de palavras que ainda não gravou: ${words}.';
	@override String problemTemplateFailed({required Object error}) => 'O modelo dessa mensagem tem um problema: ${error}';
	@override String get problemNoOperation => 'As mensagens ditas com as suas palavras são reproduzidas numa operação ou em Caça, onde há um contacto para quem as dizer.';
	@override String get problemNothingSaid => 'Essa mensagem não diz nada para este contacto.';
	@override String get templateField => 'Dizer com as minhas palavras';
	@override String get templateHelp => 'Deixe vazio para reproduzir a gravação. Caso contrário, a mensagem é dita com as palavras que gravou, preenchidas para cada contacto, usando estes valores:';
	@override String get help => 'Ajuda';
	@override String get helpTitle => 'Dizer Mensagens com as Suas Palavras';
	@override String get helpFullExample => 'Uma mensagem completa:';
	@override String get helpExample => 'O indicativo deles, o relatório deles e a sua gravação de “QSL?”';
	@override String get playOnRadio => 'Reproduzir no Rádio';
	@override String get templateHelpCall => 'O indicativo deles';
	@override String get templateHelpReport => 'O relatório que lhes dá';
	@override String get templateHelpMessage => 'A gravação da Mensagem 2, reproduzida tal como foi gravada';
	@override String get voiced => 'Dita com as suas palavras';
	@override String willSay({required Object words}) => 'Diz: ${words}';
	@override String willSayMissing({required Object words}) => 'Ainda não gravadas: ${words}';
	@override String get previewNoOperation => 'Abra uma operação para ver o que será dito.';
	@override String get wordsDescription => 'Use a sua própria voz para indicativos, números e mais.';
}

// Path: settings.radio.voiceWords
class Translations$settings$radio$voiceWords$pt extends Translations$settings$radio$voiceWords$en {
	Translations$settings$radio$voiceWords$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gravações de Palavras';
	@override String get callField => 'Palavras para o operador';
	@override String get intro => 'Grave cada palavra ou número três vezes, de seguida e depressa, tal como os diz num indicativo. As frases mais longas gravam-se apenas uma vez. Grave outra leitura, até cinco, e as mensagens misturam-nas, para que nunca soem iguais duas vezes.';
	@override String get recordAnother => 'Gravar Outra';
	@override String reading({required Object n}) => 'Gravação ${n}';
	@override String takeOpening({required Object n}) => 'Repetição inicial ${n}';
	@override String takeMiddle({required Object n}) => 'Repetição do meio ${n}';
	@override String takeClosing({required Object n}) => 'Repetição final ${n}';
	@override String get deleteReading => 'Eliminar gravação';
	@override String deleteReadingTitle({required Object word}) => 'Eliminar esta gravação de “${word}”?';
	@override String get recordAll => 'Gravar Tudo';
	@override String get deleteAll => 'Eliminar Tudo';
	@override String deleteAllTitle({required Object call}) => 'Eliminar todas as gravações de ${call}?';
	@override String get recordAllIntro => 'Leia cada uma como o faria no ar e depois pare. Cada palavra que disse é reproduzida separadamente: aceite-a e passe à seguinte, ou grave-a novamente.';
	@override String recordAllSet({required Object n, required Object missing, required Object total}) => 'Conjunto ${n}: ${missing} de ${total} ainda por gravar';
	@override String get recordAllDone => 'Todas as palavras têm as cinco gravações de cada repetição.';
	@override String get reRecord => 'Regravar (Retrocesso)';
	@override String get acceptNext => 'Seguinte (Espaço)';
	@override String get recordSpace => 'Gravar (Espaço)';
	@override String get stopSpace => 'Parar (Espaço)';
	@override String get skip => 'Saltar';
	@override String get splitWordCount => 'Não foi possível encontrar todas as palavras. Leia novamente, com um pouco mais de clareza.';
	@override String recordingOne({required Object word}) => 'Diga “${word} ${word} ${word}” e depois pressione Parar.';
	@override String recordingOnce({required Object words}) => 'Diga “${words}” e depois pressione Parar.';
	@override String get notRecorded => 'Não gravada';
	@override String get addPhrase => 'Adicionar Frase';
	@override String get phraseField => 'Frase, tal como a escreve numa mensagem';
	@override String get deletePhrase => 'Eliminar frase';
	@override String get tryField => 'Experimente dizer';
	@override String get pauseLetters => 'Pausa entre letras';
	@override String get pauseWords => 'Pausa entre palavras';
	@override String pauseValue({required Object ms}) => '${ms} ms';
	@override String get speed => 'Velocidade';
	@override String speedValue({required Object speed}) => '${speed}×';
	@override String get advancedSettings => 'Configurações Avançadas';
	@override String get splitSilent => 'A gravação está em silêncio.';
	@override String get splitNotThreeTakes => 'Não foi possível encontrar três repetições. Diga a palavra três vezes, de seguida, e tente novamente.';
	@override String get splitLineCount => 'Não foi possível encontrar todas as palavras na leitura. Leia cada uma três vezes, com uma pausa para respirar entre palavras.';
	@override String get splitLinesTooClose => 'Não foi possível distinguir as palavras. Faça uma pausa mais longa para respirar entre palavras.';
}

// Path: settings.radio.avoidZeroBeat
class Translations$settings$radio$avoidZeroBeat$pt extends Translations$settings$radio$avoidZeroBeat$en {
	Translations$settings$radio$avoidZeroBeat$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Evitar Batimento Zero nos Spots';
	@override String get descriptionOn => 'Com um rádio ligado, a sintonizar alguns Hz ao lado de um spot de CW, para que nem todos os que lhe respondem chamem na mesma nota.';
	@override String get descriptionOff => 'A sintonizar exatamente na frequência do spot.';
}

// Path: settings.radio.zeroBeatRange
class Translations$settings$radio$zeroBeatRange$pt extends Translations$settings$radio$zeroBeatRange$en {
	Translations$settings$radio$zeroBeatRange$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Batimento Zero: Margem de desvio';
	@override String get description => 'A que distância da frequência do spot ficar, para qualquer um dos lados. O desvio nunca fica perto de zero — isso seria outra vez um batimento zero.';
}

// Path: settings.map.style
class Translations$settings$map$style$pt extends Translations$settings$map$style$en {
	Translations$settings$map$style$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Estilo do Mapa';
}

// Path: settings.map.showCallsigns
class Translations$settings$map$showCallsigns$pt extends Translations$settings$map$showCallsigns$en {
	Translations$settings$map$showCallsigns$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mostrar Indicativos';
	@override String get description => 'Cada contacto é uma etiqueta com o seu indicativo, na cor da sua banda';
}

// Path: settings.map.showGrayline
class Translations$settings$map$showGrayline$pt extends Translations$settings$map$showGrayline$en {
	Translations$settings$map$showGrayline$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mostrar Linha Cinzenta';
	@override String get description => 'Sombreia o lado noturno da Terra, com o crepúsculo em gradiente';
}

// Path: settings.map.movement
class Translations$settings$map$movement$pt extends Translations$settings$map$movement$en {
	Translations$settings$map$movement$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Movimentos do Mapa';
	@override String get zoomLine => 'Zoom na linha do QSO atual';
	@override String get zoomLocation => 'Zoom na localização do QSO atual';
	@override String get centerLine => 'Centrar na linha do QSO atual';
	@override String get centerLocation => 'Centrar na localização do QSO atual';
	@override String get none => 'Não alterar a vista do mapa';
}

// Path: settings.map.framing
class Translations$settings$map$framing$pt extends Translations$settings$map$framing$en {
	Translations$settings$map$framing$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Enquadramento do Mapa';
	@override String get allQsos => 'Enquadrar para mostrar todos os QSOs';
	@override String get country => 'Enquadrar o nosso país';
	@override String get continent => 'Enquadrar o nosso continente';
	@override String get world => 'Enquadrar o mundo inteiro';
	@override String get none => 'Não alterar a vista do mapa';
}

// Path: settings.map.styleOpts
class Translations$settings$map$styleOpts$pt extends Translations$settings$map$styleOpts$en {
	Translations$settings$map$styleOpts$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get automatic => 'Automático';
	@override String get liberty => 'Liberty';
	@override String get bright => 'Bright';
	@override String get positron => 'Positron';
	@override String get voyager => 'Voyager';
	@override String get darkMatter => 'Dark Matter';
}

// Path: settings.privacy.shareAppData
class Translations$settings$privacy$shareAppData$pt extends Translations$settings$privacy$shareAppData$en {
	Translations$settings$privacy$shareAppData$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Partilhar dados de uso da app';
	@override String get descriptionOn => 'A ajudar-nos a melhorar a app partilhando dados de uso, configuração, falhas e desempenho';
	@override String get descriptionOff => 'A manter privados os dados de uso da app.\nA equipa Ham2K não poderá detetar falhas ou outros problemas.';
}

// Path: settings.privacy.shareOpData
class Translations$settings$privacy$shareOpData$pt extends Translations$settings$privacy$shareOpData$en {
	Translations$settings$privacy$shareOpData$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Partilhar dados de operação';
	@override String get descriptionOn => 'A partilhar alguns dados de operação publicamente e com outros utilizadores';
	@override String get descriptionOff => 'A manter os dados de operação privados';
}

// Path: settings.station.models
class Translations$settings$station$models$pt extends Translations$settings$station$models$en {
	Translations$settings$station$models$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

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
	@override String get rigctld => 'Rádio controlado via rigctld';
	@override String get rigctldNodeName => 'O Meu Rádio (via rigctld)';
	@override String get flrig => 'Rádio controlado via flrig';
	@override String get flrigNodeName => 'O Meu Rádio (via flrig)';
	@override String get hrd => 'Rádio controlado via Ham Radio Deluxe®';
	@override String get hrdNodeName => 'O Meu Rádio (via HRD)';
	@override String get n3fjp => 'Rádio controlado via N3FJP';
	@override String get n3fjpNodeName => 'O Meu Rádio (via N3FJP)';
	@override String get commander => 'Rádio controlado via DXLab Commander';
	@override String get commanderNodeName => 'O Meu Rádio (via Commander)';
	@override String get antenna => 'Antena';
	@override String get key => 'Manipulador de CW';
	@override String get midiController => 'Controlador MIDI';
	@override String get winkeyer => 'WinKeyer';
	@override String get nmeaGps => 'Recetor GPS';
	@override String get gpsd => 'gpsd';
	@override String get placeholderRadio => 'Rádio Simulado';
	@override String get placeholderRadioNodeName => 'Rádio Simulado';
	@override String get simulatedRotator => 'Rotor Simulado';
	@override String get simulatedSwitch => 'Comutador de Antenas Simulado';
	@override String get antennaGenius => '4O3A Antenna Genius';
	@override String get sierraCoax => 'Comutador Coaxial Sierra Radio CX-1';
	@override String get gs232a => 'Interface de Rotor Yaesu GS-232A';
	@override String get pstRotator => 'PstRotator (Controlo UDP)';
	@override String get buddihex => 'Rotor de Mastro BuddiHex (MastWerks)';
	@override String get rotctld => 'Hamlib rotctld';
	@override String get everywareServer => 'Servidor Green Heron Everyware';
	@override String get everywareRotor => 'Rotor Green Heron Everyware';
	@override String get everywareSwitch => 'Comutador Green Heron Everyware';
	@override String get everywareDirectional => 'Comutador direcional Green Heron Everyware';
	@override String get otrsp => 'Comutador SO2R (OTRSP)';
	@override String get rigSelectPro => 'DX Engineering RigSelect Pro';
	@override String get ycccSo2r => 'YCCC SO2R Box';
	@override String get so2rduino => 'SO2Rduino';
	@override String get rtlSdr => 'RTL-SDR';
	@override String get nesdr => 'Nooelec NESDR';
	@override String get sdrplay => 'SDRplay RSP';
	@override String get airspy => 'Airspy R2 / Mini';
	@override String get airspyHf => 'Airspy HF+';
	@override String get spyServer => 'SpyServer (qualquer recetor)';
	@override String get speExpert => 'SPE Expert 1.3K-FA, 1.5K-FA, 2K-FA';
	@override String get speExpertNode => 'SPE Expert';
}

// Path: settings.station.transports
class Translations$settings$station$transports$pt extends Translations$settings$station$transports$en {
	Translations$settings$station$transports$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get network => 'Rede/WiFi';
	@override String get networkListen => 'Rede/WiFi (Entrada)';
	@override String get tci => 'TCI';
	@override String get secureNetwork => 'Rede/WiFi Segura';
	@override String get usbSerial => 'Série USB';
	@override String get wifi => 'Rede/WiFi';
	@override String get bluetoothSerial => 'Série Bluetooth';
	@override String get bleSerial => 'Bluetooth LE';
	@override String get serialTcp => 'Série sobre TCP';
	@override String get placeholder => 'Simulado';
	@override String get usb => 'USB';
	@override String get everywareServer => 'Através do respetivo servidor Everyware';
}

// Path: settings.station.systemLocation
class Translations$settings$station$systemLocation$pt extends Translations$settings$station$systemLocation$en {
	Translations$settings$station$systemLocation$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get windows => 'Serviços de Localização do Windows';
	@override String get macos => 'Serviços de Localização do macOS';
	@override String get linux => 'Serviços de Localização do Linux';
	@override String get browser => 'Localização do Navegador';
	@override String get device => 'Localização do Dispositivo';
}

// Path: settings.station.antennaTypes
class Translations$settings$station$antennaTypes$pt extends Translations$settings$station$antennaTypes$en {
	Translations$settings$station$antennaTypes$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get dipole => 'Dipolo';
	@override String get vertical => 'Vertical';
	@override String get yagiBeam => 'Yagi / Direcional';
	@override String get loop => 'Loop';
	@override String get longWire => 'Fio Longo / EFHW';
	@override String get otherType => 'Outro';
}

// Path: settings.station.keyTypes
class Translations$settings$station$keyTypes$pt extends Translations$settings$station$keyTypes$en {
	Translations$settings$station$keyTypes$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get straight => 'Manipulador Vertical';
	@override String get sideswiper => 'Sideswiper';
	@override String get bug => 'Bug (semiautomático mecânico)';
	@override String get fullyAutomatic => 'Keyer totalmente automático';
	@override String get singlePaddle => 'Paddle Simples';
	@override String get dualPaddle => 'Paddle Duplo';
	@override String get computerDriven => 'Controlado por Computador';
	@override String get otherType => 'Outro';
}

// Path: settings.station.midi
class Translations$settings$station$midi$pt extends Translations$settings$station$midi$en {
	Translations$settings$station$midi$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get name => 'Nome';
	@override String get device => 'Dispositivo';
	@override String get deviceNone => 'Escolha um dispositivo';
	@override String deviceMissing({required Object name}) => '${name} (não ligado)';
	@override String get statusConnected => 'Ligado';
	@override String get statusWaiting => 'Não ligado — ligue o cabo ou ligue o dispositivo';
	@override String get statusNoDevice => 'Escolha o dispositivo que corresponde a este controlador';
	@override String get statusUnavailable => 'O MIDI não está disponível neste dispositivo';
	@override String statusFailed({required Object message}) => 'Não foi possível abri-lo: ${message}';
	@override String get lastMessage => 'Última mensagem';
	@override String get lastNone => 'Mova um controlo para ver o que envia';
	@override String get notMapped => 'não mapeado';
	@override String shortcut({required Object command}) => 'atalho ${command}';
	@override String get sectionRadioA => 'Rádio A';
	@override String get sectionRadioB => 'Rádio B';
	@override String get radioBNeedsSo2r => 'Os controlos do Rádio B só atuam com o SO2R ativado.';
	@override String get sectionKeying => 'Mensagens';
	@override String get learn => 'Aprender';
	@override String get learning => 'Mova um controlo…';
	@override String get clear => 'Limpar';
	@override String get unmapped => '—';
	@override String get needsButton => 'Precisa de um botão ou pad — experimente outro';
	@override String get needsEncoder => 'Precisa de um botão rotativo que envie CC — experimente outro';
	@override String get needsFader => 'Precisa de um botão rotativo ou cursor deslizante — experimente outro';
	@override String get coding => 'Codificação';
	@override late final Translations$settings$station$midi$codings$pt codings = Translations$settings$station$midi$codings$pt.internal(_root);
	@override String get step => 'Passo';
	@override String get stepCw => 'Passo em CW';
	@override String get pttHold => 'Manter';
	@override String get pttToggle => 'Alternar';
	@override String get pttMode => 'Modo do PTT';
	@override String settingsFor({required Object target}) => 'Configurações de ${target}';
	@override late final Translations$settings$station$midi$control$pt control = Translations$settings$station$midi$control$pt.internal(_root);
	@override late final Translations$settings$station$midi$targets$pt targets = Translations$settings$station$midi$targets$pt.internal(_root);
	@override late final Translations$settings$station$midi$ignored$pt ignored = Translations$settings$station$midi$ignored$pt.internal(_root);
}

// Path: settings.station.amplifierWarnings
class Translations$settings$station$amplifierWarnings$pt extends Translations$settings$station$amplifierWarnings$en {
	Translations$settings$station$amplifierWarnings$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get amplifierAlarm => 'Alarme do amplificador';
	@override String get noAntenna => 'Nenhuma antena selecionada';
	@override String get antennaSwr => 'ROE alta na antena';
	@override String get noBand => 'Sem banda válida';
	@override String get powerLimit => 'Limite de potência excedido';
	@override String get overheating => 'Sobreaquecimento';
	@override String get tunerUnavailable => 'Sintonizador de antena indisponível';
	@override String get tuningWithoutPower => 'Sintonia sem potência';
	@override String get tunerBypassed => 'Sintonizador de antena em bypass';
	@override String get heldByRemote => 'Mantido ligado remotamente';
	@override String get combinerOverheating => 'Sobreaquecimento do combinador';
	@override String get combinerFault => 'Avaria no combinador';
	@override String get generic => 'Aviso';
}

// Path: settings.station.amplifierAlarms
class Translations$settings$station$amplifierAlarms$pt extends Translations$settings$station$amplifierAlarms$en {
	Translations$settings$station$amplifierAlarms$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get swr => 'ROE acima do limite';
	@override String get protection => 'Proteção disparada';
	@override String get overdrive => 'Excitação excessiva na entrada';
	@override String get overheating => 'Sobreaquecimento';
	@override String get combinerFault => 'Avaria no combinador';
	@override String get generic => 'Disparado';
}

// Path: operation.layout.panels.weatherConditions
class Translations$operation$layout$panels$weatherConditions$pt extends Translations$operation$layout$panels$weatherConditions$en {
	Translations$operation$layout$panels$weatherConditions$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get unknown => 'Desconhecido';
	@override String get sunny => 'Sol';
	@override String get clear => 'Céu Limpo';
	@override String get mainlySunny => 'Sol com Poucas Nuvens';
	@override String get mainlyClear => 'Céu Pouco Nublado';
	@override String get partlyCloudy => 'Parcialmente Nublado';
	@override String get cloudy => 'Nublado';
	@override String get foggy => 'Nevoeiro';
	@override String get rimeFog => 'Nevoeiro Gelado';
	@override String get lightDrizzle => 'Chuvisco Fraco';
	@override String get drizzle => 'Chuvisco';
	@override String get heavyDrizzle => 'Chuvisco Forte';
	@override String get lightFreezingDrizzle => 'Chuvisco Gelado Fraco';
	@override String get freezingDrizzle => 'Chuvisco Gelado';
	@override String get lightRain => 'Chuva Fraca';
	@override String get rain => 'Chuva';
	@override String get heavyRain => 'Chuva Forte';
	@override String get lightFreezingRain => 'Chuva Gelada Fraca';
	@override String get freezingRain => 'Chuva Gelada';
	@override String get lightSnow => 'Neve Fraca';
	@override String get snow => 'Neve';
	@override String get heavySnow => 'Neve Forte';
	@override String get snowGrains => 'Grãos de Neve';
	@override String get lightShowers => 'Aguaceiros Fracos';
	@override String get showers => 'Aguaceiros';
	@override String get heavyShowers => 'Aguaceiros Fortes';
	@override String get lightSnowShowers => 'Aguaceiros de Neve Fracos';
	@override String get snowShowers => 'Aguaceiros de Neve';
	@override String get thunderstorm => 'Trovoada';
	@override String get lightThunderstormsWithHail => 'Trovoada Fraca com Granizo';
	@override String get thunderstormWithHail => 'Trovoada com Granizo';
}

// Path: settings.radio.pttKey.modes
class Translations$settings$radio$pttKey$modes$pt extends Translations$settings$radio$pttKey$modes$en {
	Translations$settings$radio$pttKey$modes$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get off => 'Não';
	@override String get toggle => 'Alternar';
	@override String get hold => 'Manter pressionada';
}

// Path: settings.radio.pttKey.descriptions
class Translations$settings$radio$pttKey$descriptions$pt extends Translations$settings$radio$pttKey$descriptions$en {
	Translations$settings$radio$pttKey$descriptions$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get off => 'O teclado não aciona o PTT do rádio.';
	@override String get toggle => 'Nos modos de fonia, a tecla PTT aciona o PTT do rádio e pressioná-la novamente liberta-o. O PTT é libertado automaticamente ao fim de um minuto.';
	@override String get hold => 'Nos modos de fonia, o rádio transmite enquanto a tecla PTT estiver pressionada, durante um minuto no máximo.';
}

// Path: settings.station.midi.codings
class Translations$settings$station$midi$codings$pt extends Translations$settings$station$midi$codings$en {
	Translations$settings$station$midi$codings$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get relative => 'Relativa (auto)';
	@override String get twos => 'Relativa (complemento para dois)';
	@override String get offset64 => 'Relativa (desvio de 64)';
	@override String get sign => 'Relativa (bit de sinal)';
	@override String get absolute => 'Botão rotativo absoluto';
}

// Path: settings.station.midi.control
class Translations$settings$station$midi$control$pt extends Translations$settings$station$midi$control$en {
	Translations$settings$station$midi$control$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String cc({required Object number, required Object channel}) => 'CC ${number} · canal ${channel}';
	@override String note({required Object number, required Object channel}) => 'Nota ${number} · canal ${channel}';
	@override String pb({required Object channel}) => 'Pitch bend · canal ${channel}';
}

// Path: settings.station.midi.targets
class Translations$settings$station$midi$targets$pt extends Translations$settings$station$midi$targets$en {
	Translations$settings$station$midi$targets$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get vfoCoarse => 'VFO Grosso';
	@override String get vfoFine => 'VFO Fino';
	@override String get ptt => 'PTT';
	@override String get power => 'Potência';
	@override String get wpm => 'Velocidade do Keyer';
	@override String get bandUp => 'Subir Banda';
	@override String get bandDown => 'Descer Banda';
	@override String get modeNext => 'Modo Seguinte';
	@override String get passbandLow => 'Limite Inferior da Banda Passante';
	@override String get passbandHigh => 'Limite Superior da Banda Passante';
	@override String get afGain => 'Ganho de AF';
	@override String get rfGain => 'Ganho de RF';
	@override String get mute => 'Silenciar';
	@override String message({required Object n}) => 'Mensagem ${n}';
	@override String get stop => 'Parar a Transmissão';
}

// Path: settings.station.midi.ignored
class Translations$settings$station$midi$ignored$pt extends Translations$settings$station$midi$ignored$en {
	Translations$settings$station$midi$ignored$pt.internal(TranslationsPt root) : this._root = root, super.internal(root);

	final TranslationsPt _root; // ignore: unused_field

	// Translations
	@override String get noRadio => 'sem rádio';
	@override String get so2rOff => 'o SO2R está desativado';
	@override String get dataMode => 'sem sintonia num modo Digital';
	@override String get noPtt => 'este rádio não tem PTT que a app possa acionar';
	@override String get notPhone => 'o PTT só é acionado em modos de fonia';
	@override String get keyedElsewhere => 'já acionado por outra via — não foi alterado';
	@override String get unsupported => 'o rádio não o reporta';
	@override String get noMovement => 'sem movimento';
	@override String get muteNeedsAf => 'este rádio silencia através do ganho de AF — mova primeiro o controlo Ganho de AF uma vez';
}

/// The flat map containing all translations for locale <pt>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsPt {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.save' => 'Guardar',
			'common.ok' => 'OK',
			'common.cancel' => 'Cancelar',
			'common.delete' => 'Eliminar',
			'common.create' => 'Criar',
			'common.error' => 'Erro',
			'common.close' => 'Fechar',
			'common.done' => 'Concluído',
			'common.revert' => 'Reverter',
			'common.callsign' => 'Indicativo',
			'common.clear' => 'Limpar',
			'common.dismiss' => 'Dispensar',
			'common.copyDetails' => 'Copiar detalhes',
			'common.expand' => 'Expandir',
			'common.collapse' => 'Recolher',
			'common.list.pair' => ({required Object first, required Object second}) => '${first} e ${second}',
			'common.list.more' => ({required Object first, required Object rest}) => '${first}, ${rest}',
			'onboarding.welcomeHeading' => 'Bem-vindo ao Ham2K Power Logger!',
			'onboarding.welcomeBody' => 'Temos algumas perguntas para nos ajudar a responder melhor às suas necessidades.',
			'onboarding.skip' => 'Saltar',
			'onboarding.kContinue' => 'Continuar',
			'onboarding.back' => 'Voltar',
			'onboarding.next' => 'Seguinte',
			'onboarding.done' => 'Concluído',
			'onboarding.callsignTitle' => 'Qual é o seu indicativo?',
			'onboarding.callsignBody' => 'Precisa de uma licença de radioamador para que esta app lhe seja útil',
			'onboarding.callsignLabel' => 'Indicativo do Operador',
			'onboarding.alreadyHaveAccount' => 'Já tem uma conta?',
			'onboarding.foundSiblingTitle' => 'Vincular uma conta existente?',
			'onboarding.foundSiblingBody' => ({required Object app}) => 'Encontrámos ${app} neste dispositivo. Vincule esta app à mesma conta e o seu indicativo e os seus registos passam para cá.',
			'onboarding.foundPoloBody' => 'Encontrámos uma versão mais antiga do Ham2K Portable Logger neste dispositivo. Vincule esta app à mesma conta e o seu indicativo e os seus registos passam para cá.',
			'onboarding.foundSiblingsBody' => 'Encontrámos outras apps Ham2K neste dispositivo. Vincule esta app a uma das contas dessas apps e o seu indicativo e os seus registos passam para cá.',
			'onboarding.linkWithApp' => ({required Object app}) => 'Vincular a ${app}',
			'onboarding.linkWithPolo' => 'Vincular à conta da versão mais antiga',
			'onboarding.setUpFresh' => 'Configurar de raiz',
			'onboarding.activitiesTitle' => 'Atividades Favoritas',
			'onboarding.activitiesBody' => 'Tem interesse em algum destes programas de ativação populares?',
			'onboarding.activitiesFooter' => '(Pode encontrar mais opções nas Configurações)',
			'onboarding.activityPota' => 'Parks On The Air',
			'onboarding.activitySota' => 'Summits On The Air',
			'onboarding.activityWwff' => 'World Wide Flora & Fauna',
			'onboarding.syncTitle' => 'Sincronização na Nuvem',
			'onboarding.syncBody' => 'O Ham2K Log Filer mantém um backup dos seus registos na nuvem e sincroniza-os entre todos os dispositivos onde usa apps Ham2K.',
			'onboarding.syncPricing' => 'É gratuito! Mas uma subscrição paga torna-o mais rápido.',
			'onboarding.syncLabel' => 'Ativar Sincronização na Nuvem',
			'onboarding.syncOffWarning' => 'AVISO: isto aumenta as hipóteses de perder dados de operação, por exemplo se o seu dispositivo avariar ou se perder.',
			'onboarding.notNow' => 'Agora Não',
			'onboarding.consentTitle' => 'Dados e Privacidade',
			'onboarding.consentUsageBody' => 'Para nos ajudar a melhorar a app, gostaríamos de recolher dados de desempenho, falhas e uso da app.',
			'onboarding.consentUsageLabel' => 'Partilhar dados de uso da app',
			'onboarding.consentOperationBody' => 'Algumas funcionalidades podem implicar a partilha dos seus dados de operação com outros utilizadores. Pode desativar esta partilha a qualquer momento.',
			'onboarding.consentOperationLabel' => 'Partilhar Dados de Operação',
			'onboarding.finishingSetupTitle' => 'A concluir a configuração…',
			'onboarding.finishingSetup' => 'A descarregar dados de referência…',
			'startScreen.credits' => 'por KI2D e amigos',
			'testerOverlay.tape' => 'CUIDADO: EM CONSTRUÇÃO',
			'testerOverlay.warningTitle' => 'Esta app é um trabalho em curso',
			'testerOverlay.warningBody' => 'A maioria das funcionalidades tem piso irregular e há perigo de tropeçar por todo o lado. Por favor, verifique regularmente se há atualizações.',
			'testerOverlay.whatsNew' => ({required Object build}) => 'Novidades na build ${build}',
			'testerOverlay.thanks' => 'Obrigado por pôr o seu registo em risco para nos ajudar a melhorar esta app!',
			'extensionsPanel.categoryActivity' => 'Atividades',
			'extensionsPanel.categoryAward' => 'Prémios',
			'extensionsPanel.categoryContest' => 'Concursos',
			'extensionsPanel.categoryLookup' => 'Consultas de Indicativo',
			'extensionsPanel.categorySpots' => 'Fontes de Spot',
			'extensionsPanel.categoryDashboard' => 'Painéis do Dashboard',
			'extensionsPanel.categoryIntegration' => 'Integrações',
			'extensionsPanel.categoryOther' => 'Outras Extensões',
			'extensionsPanel.searchHint' => 'Procurar extensões',
			'extensionsPanel.applying' => 'A ativar as alterações das extensões, isto pode demorar um pouco…',
			'extensionsPanel.noMatches' => 'Nenhuma extensão corresponde ao que procura',
			'extensionsPanel.installFromFile' => 'Instalar a partir de um ficheiro…',
			'extensionsPanel.installVersion' => ({required Object version}) => 'Versão ${version}',
			'extensionsPanel.screenshotLabel' => ({required Object n, required Object count}) => 'Captura de ecrã ${n} de ${count}',
			'extensionsPanel.aboutSection' => 'Sobre esta extensão',
			'extensionsPanel.moreScreenshots' => ({required Object count}) => '+${count}',
			'extensionsPanel.previousScreenshot' => 'Captura de ecrã anterior',
			'extensionsPanel.nextScreenshot' => 'Captura de ecrã seguinte',
			'extensionsPanel.screenshotUnavailable' => 'Captura de ecrã indisponível',
			'extensionsPanel.canReach' => 'Esta extensão pode contactar',
			'extensionsPanel.canHoldConnection' => ({required Object host}) => '${host}, através de uma ligação permanente',
			'extensionsPanel.canHoldLocalConnection' => 'Dispositivos na sua rede local, através de uma ligação permanente',
			'extensionsPanel.canHearProgram' => ({required Object program}) => '${program} na sua rede local, para escutar o que envia',
			'extensionsPanel.canSendProgram' => ({required Object program}) => '${program} na sua rede local, para lhe enviar mensagens',
			'extensionsPanel.canHearAndSendProgram' => ({required Object program}) => '${program} na sua rede local, para escutar o que envia e para lhe enviar mensagens',
			'extensionsPanel.canUseLocation' => 'A sua localização',
			'extensionsPanel.canReadRadio' => 'O seu rádio, comutadores de antenas e rotores, para ler as respetivas configurações',
			'extensionsPanel.canControlRadio' => 'O seu rádio, comutadores de antenas e rotores, para os controlar e para transmitir — sintonia, potência, CW, memórias de voz, PTT, antenas e direções',
			'extensionsPanel.canCommandRadioRaw' => 'O seu rádio, para lhe enviar qualquer comando no protocolo próprio dele — incluindo os que transmitem ou alteram as configurações do rádio',
			'extensionsPanel.canReadCluster' => 'O cluster DX, com sessão iniciada com o seu indicativo, para ler o que ele envia',
			'extensionsPanel.canSpotCluster' => 'O cluster DX, com sessão iniciada com o seu indicativo, para publicar spots em seu nome',
			'extensionsPanel.canCommandCluster' => 'O cluster DX, com sessão iniciada com o seu indicativo, para lhe enviar qualquer comando em seu nome',
			'extensionsPanel.canSetUserAgent' => 'Identificar-se perante os servidores com o nome da própria extensão',
			'extensionsPanel.canChangeSettings' => 'As suas configurações, para alterar qualquer uma delas, através dos comandos da extensão ou por iniciativa própria; através dos comandos, também o modo de desenvolvedor e as experiências',
			'extensionsPanel.canControlLayouts' => 'Os seus esquemas, para mudar entre eles, trazer um painel para a frente e adicionar esquemas próprios',
			'extensionsPanel.canControlTheme' => 'As cores da app, para as alterar, sobrepondo-as às suas, numa vista, num esquema ou num painel, enquanto estiver em execução',
			'extensionsPanel.canDownloadAnyUrl' => 'Ficheiros de dados de qualquer endereço web, como um que lhe indique',
			'extensionsPanel.canChangeDraft' => 'O contacto que está a registar, para alterar qualquer um dos seus campos, incluindo o indicativo, enquanto tecla',
			'extensionsPanel.canCapture' => 'Os seus QSOs capturados, para adicionar contactos registados por outros programas, que se juntam à operação que os recebe, e para os alterar ou eliminar tal como esses programas fazem',
			'extensionsPanel.noCapabilities' => 'Não pede nada fora da app.',
			'extensionsPanel.sandboxNote' => 'As extensões são executadas em isolamento: sem acesso aos seus ficheiros e sem rede além do que está aqui indicado.',
			'extensionsPanel.installAction' => 'Instalar',
			'extensionsPanel.updateAction' => 'Atualizar',
			'extensionsPanel.installFailed' => 'Não foi possível instalar essa extensão',
			'extensionsPanel.uninstallAction' => 'Remover',
			'extensionsPanel.uninstallTitle' => ({required Object name}) => 'Remover ${name}?',
			'extensionsPanel.uninstallBody' => 'Esta extensão e as respetivas configurações serão removidas. Os seus registos ficarão intactos.',
			'extensionsPanel.installedMessage' => ({required Object name}) => '${name} instalada',
			'extensionsPanel.installDownloading' => 'A descarregar…',
			'extensionsPanel.installWaiting' => 'A aguardar a instalação…',
			'extensionsPanel.installInstalling' => 'A instalar…',
			'extensionsPanel.installAwaitingApproval' => 'A aguardar a sua aprovação…',
			'extensionsPanel.installAlreadyRunning' => ({required Object name}) => '${name} já está a ser instalada.',
			'extensionsPanel.updatedTo' => ({required Object version}) => 'Atualizada para ${version}',
			'extensionsPanel.installIncomplete' => ({required Object name}) => 'A instalação de ${name} não terminou. Pode ser necessário instalá-la novamente.',
			'extensionsPanel.uninstallFailed' => ({required Object name}) => 'Não foi possível remover ${name}',
			'extensionsPanel.installedFrom' => ({required Object source}) => 'Descarregada de ${source}',
			'extensionsPanel.secretsTitle' => ({required Object name}) => 'Logins guardados para ${name}',
			'extensionsPanel.secretsQuestion' => ({required Object name, required Object source, required Object installedSource}) => 'Está a instalar ${name} (origem: ${source}), mas a versão que tem veio de outra origem (${installedSource}). Deseja dar-lhe acesso aos logins e palavras-passe que guardou para essa versão?',
			'extensionsPanel.secretsAllow' => 'Permitir',
			'extensionsPanel.secretsRemove' => 'Removê-los',
			'extensionsPanel.sourceHam2k' => 'o catálogo do Ham2K',
			'extensionsPanel.sourceFile' => 'um ficheiro',
			'extensionsPanel.secretsNotRemoved' => ({required Object name}) => 'Não foi possível remover todos os logins guardados para ${name}, por isso não foi instalada. A versão que tem não foi alterada.',
			'extensionsPanel.secretsNotCarried' => ({required Object name}) => 'Não foi possível copiar todos os logins guardados para ${name}, por isso não foi instalada. A extensão que ela substitui não foi alterada.',
			'extensionsPanel.installSourceUnknown' => ({required Object name}) => 'Não foi possível determinar de onde veio a versão instalada de ${name}, por isso não foi atualizada.',
			'extensionsPanel.downloadFailed' => ({required Object source, required Object status}) => '${source} respondeu ${status} para essa extensão.',
			'extensionsPanel.downloadTooLarge' => 'O ficheiro descarregado é demasiado grande para ser uma extensão.',
			'extensionsPanel.downloadNotSecure' => 'Ao descarregar, o pedido foi redirecionado para um local inseguro.',
			'extensionsPanel.catalogLoading' => 'A carregar o catálogo…',
			'extensionsPanel.catalogUnreachable' => 'Catálogo inacessível',
			'extensionsPanel.builtIn' => 'Integrada',
			'extensionsPanel.updateAvailableBadge' => 'Atualização disponível',
			'extensionsPanel.updatesAvailableTitle' => 'Atualizações de extensões',
			'extensionsPanel.updateAvailableFor' => ({required Object name}) => 'Há uma atualização disponível para ${name}.',
			'extensionsPanel.updatesAvailable' => ({required Object names, required Object count}) => '${names} e mais ${count} precisam de ser atualizadas.',
			'extensionsPanel.updatesAvailableFor' => ({required Object names}) => '${names} precisam de ser atualizadas.',
			'extensionsPanel.pendingUpdatesSection' => 'Atualizações Pendentes',
			'extensionsPanel.updateAllAction' => 'Atualizar todas',
			'extensionsPanel.updatesUnderWay' => 'Essas atualizações já estão em curso.',
			'extensionsPanel.updatesNothingLeft' => 'As suas extensões estão atualizadas.',
			'extensionsPanel.updatesNoticeAction' => 'Mais informações',
			'extensionsPanel.updateAllTitle' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Atualizar ${count} extensão?', other: 'Atualizar ${count} extensões?', ), 
			'extensionsPanel.upgradeDoneTitle' => 'As suas extensões estão prontas',
			'extensionsPanel.upgradeDoneBody' => 'Passam agora a vir do catálogo de extensões do Ham2K, por isso podem ser atualizadas sem esperar por uma nova versão da app.',
			'extensionsPanel.upgradeDoneUnserved' => ({required Object names}) => 'Não atualizadas: ${names}.',
			'extensionsPanel.upgradeDoneRefused' => ({required Object names}) => 'Não foi possível executar: ${names}.',
			'extensionsPanel.upgradeDoneRefusedHint' => 'Continuam instaladas e assinaladas em Configurações › Extensões — atualizá-las aí irá trazê-las de volta.',
			'extensionsPanel.upgradeDoneUnservedHint' => 'O catálogo não tem substituto direto para estas, por isso procure lá extensões que cubram o que usava.',
			'extensionsPanel.retiredQp' => 'QSO Parties',
			'extensionsPanel.retiredStateparks' => 'Eventos de Parques Estaduais',
			'extensionsPanel.upgradeDoneMissing' => ({required Object count}) => '${count} das suas extensões ainda não chegaram. Serão descarregadas na próxima vez que for possível contactar o catálogo de extensões.',
			'extensionsPanel.runtimeDeadBody' => 'As suas extensões não arrancaram. Reiniciar a app deve trazê-las de volta.',
			'extensionsPanel.refusedTitle' => 'Não foi possível executar algumas extensões',
			'extensionsPanel.upgradeBusyTitle' => 'Ainda a configurar',
			'extensionsPanel.upgradeRuntimeDeadTitle' => 'As suas extensões não estão em execução',
			'extensionsPanel.restoreTitle' => 'Faltam algumas das suas extensões',
			'extensionsPanel.restoreBody' => 'Estas extensões que instalou não estão neste dispositivo. Podemos descarregá-las novamente do catálogo de extensões do Ham2K:',
			'extensionsPanel.restoreFromFile' => 'Instaladas a partir de um ficheiro. Instale-as novamente a partir dos respetivos ficheiros, ou esqueça-as:',
			'extensionsPanel.restoreOtherCatalog' => 'Instaladas a partir de outro catálogo de extensões, por isso não estão disponíveis aqui:',
			'extensionsPanel.restoreForget' => 'Esquecer',
			'extensionsPanel.restoreInstall' => 'Instalar',
			'extensionsPanel.restoreLater' => 'Mais tarde',
			'extensionsPanel.restoreInstalling' => 'A instalar as suas extensões…',
			'extensionsPanel.restoreDoneTitle' => 'As suas extensões estão de volta',
			'extensionsPanel.restoreDoneBody' => ({required Object names}) => 'Instaladas novamente: ${names}.',
			'extensionsPanel.restorePartialTitle' => 'Não foi possível instalar algumas extensões',
			'extensionsPanel.restoreFailed' => ({required Object names}) => 'Não foi possível instalar: ${names}. Voltaremos a propô-las na próxima vez que abrir a app.',
			'extensionsPanel.restoreBusyBody' => 'A app ainda está a configurar as suas extensões. Voltaremos a propor estas na próxima vez que abrir a app.',
			'extensionsPanel.restoreRuntimeDeadBody' => 'Instalámo-las novamente, mas as suas extensões não arrancaram. Reiniciar a app deve trazê-las de volta.',
			'extensionsPanel.revokedTitle' => ({required Object name}) => '${name} foi retirada',
			'extensionsPanel.revokedBody' => 'O catálogo retirou esta versão, por isso foi desativada.',
			'extensionsPanel.forceDisabledTitle' => ({required Object name}) => '${name} foi desativada',
			'extensionsPanel.forceDisabledBody' => 'O Ham2K desativou esta extensão por agora.',
			'extensionsPanel.replacedTitle' => ({required Object name}) => '${name} foi substituída',
			'extensionsPanel.replacedBody' => ({required Object replacement}) => '${replacement} toma o seu lugar. Pode fazer a mudança em Extensões.',
			'extensionsPanel.replacedBy' => ({required Object name}) => 'Substituída por ${name}',
			'extensionsPanel.replacedByInstalled' => ({required Object name}) => 'Substituída por ${name}, que já tem',
			'extensionsPanel.replaceAction' => 'Substituir',
			'extensionsPanel.replaceInstalledBody' => ({required Object replacement}) => 'As configurações dela passam para ${replacement}, que já tem. Os seus registos ficarão intactos.',
			'extensionsPanel.downloadHashMismatch' => 'O ficheiro descarregado não é a extensão que o catálogo descreveu.',
			'extensionsPanel.catalogVersionUnknown' => ({required Object version, required Object key}) => 'O catálogo não tem a versão ${version} de ${key}.',
			'extensionsPanel.catalogLinkUnknown' => 'Esse link do catálogo não indica uma versão de extensão.',
			'extensionsPanel.catalogNoRelease' => ({required Object key}) => 'O catálogo não tem nenhuma versão de ${key} nesse canal.',
			'extensionsPanel.installFromLink' => 'Instalar a partir de link',
			'extensionsPanel.unstableReleaseWarning' => 'Esta é uma versão instável, que o seu autor ainda não deu por concluída. Pode comportar-se mal e continuará a receber atualizações instáveis.',
			'extensionsPanel.assistantWarning' => 'Isto é um assistente: observa tudo o que faz enquanto opera e age em função disso sem que lho peçam. Os assistentes têm acesso direto às configurações da app, podem controlar os seus esquemas e podem interrompê-lo durante uma operação. Instale um apenas se vier de uma fonte em que confie realmente.',
			'extensionsPanel.bleedingReleaseWarning' => 'Esta é uma versão de vanguarda: trabalho em curso que pode falhar ou perder as respetivas configurações. Continuará a receber atualizações de vanguarda.',
			'extensionsPanel.channelUnstable' => 'Instável',
			'extensionsPanel.channelBleeding' => 'Vanguarda',
			'extensionsPanel.followsUnstable' => 'Recebe versões instáveis e estáveis',
			'extensionsPanel.followsBleeding' => 'Recebe versões de vanguarda, instáveis e estáveis',
			'extensionsPanel.followStableAction' => 'Seguir apenas versões estáveis',
			'extensionsPanel.revokedBadge' => 'Revogada',
			'extensionsPanel.forceDisabledBadge' => 'Desativada pelo Ham2K',
			'extensionsPanel.refusedBadge' => 'Não carregou',
			'extensionsPanel.downloadNotHttps' => 'A ligação para descarregar essa extensão não é segura.',
			'extensionsPanel.downloadUnreachable' => ({required Object source}) => 'Não foi possível contactar ${source} para essa extensão.',
			'extensionsPanel.detailsAction' => 'Detalhes',
			'extensionsPanel.installedFromFile' => 'Instalada a partir de um ficheiro',
			'extensionsPanel.detailsWhatItDoes' => 'Fornece suporte para',
			'extensionsPanel.installedPreloaded' => 'Pré-instalada',
			'extensionsPanel.hookAccount' => 'Login na conta',
			'extensionsPanel.hookCallNotes' => 'Notas sobre o indicativo',
			'extensionsPanel.hookDataFile' => 'Dados offline',
			'extensionsPanel.hookExport' => 'Exportação',
			'extensionsPanel.hookLookup' => 'Consultas de indicativo',
			'extensionsPanel.hookScoring' => 'Pontuação',
			'extensionsPanel.hookSpots' => 'Spots',
			'extensionsPanel.hookHunting' => ({required Object program}) => 'Caça ${program}',
			'extensionsPanel.hookActivating' => ({required Object program}) => 'Ativação ${program}',
			'extensionsPanel.suggestedSection' => 'Sugeridas',
			'extensionsPanel.moreAvailableSection' => ({required Object count}) => 'Mais disponíveis (${count})',
			'home.newOperation' => 'Nova operação',
			'home.stationCallsign' => 'Indicativo da estação',
			'home.titleOptional' => 'Título (opcional)',
			'home.emptyList' => 'Ainda não há operações. Crie uma para começar a registar.',
			'home.quickLookup' => 'Consulta Rápida',
			'home.nav.operations' => 'Operações',
			'home.nav.chase' => 'Caça',
			'home.nav.logs' => 'Registos',
			'home.nav.maps' => 'Mapas',
			'home.nav.settings' => 'Configurações',
			'home.panels.operations' => 'Lista de Operações',
			'home.panels.operationsDescription' => 'As suas operações, as mais recentes primeiro.',
			'home.panels.version' => 'Versão Atual',
			'home.panels.versionDescription' => 'O logótipo Ham2K, o nome desta app e a build que está a executar.',
			'home.toggleNav' => 'Mostrar ou ocultar as etiquetas de navegação',
			'home.logs.title' => 'Registos',
			'home.logs.titleFor' => 'Registos de',
			'home.logs.emptyCallsigns' => 'Ainda não há QSOs registados',
			'home.logs.emptyQsos' => ({required Object call}) => 'Nenhum QSO para ${call}',
			'home.logs.mapNoSelection' => 'Selecione um QSO para o ver no mapa',
			'home.logs.searchHint' => 'Procurar indicativo ou nome',
			'home.logs.noSearchMatches' => 'Nenhum QSO corresponde ao que procura',
			'home.logs.readFailed' => 'Não foi possível ler este registo',
			'home.logs.refreshFailed' => 'Não foi possível atualizar este registo, por isso é mostrado como estava na última leitura',
			'home.logs.exportStale' => 'Não foi possível atualizar este registo, e uma exportação não incluiria o que mudou entretanto',
			'home.logs.unreadable.banner' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Não foi possível ler ${n} QSO deste registo', other: 'Não foi possível ler ${n} QSOs deste registo', ), 
			'home.logs.unreadable.exportRefused' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Não foi possível ler ${n} QSO deste registo, e uma exportação iria deixá-lo de fora', other: 'Não foi possível ler ${n} QSOs deste registo, e uma exportação iria deixá-los de fora', ), 
			'home.logs.unreadable.details' => 'Detalhes…',
			'home.logs.unreadable.title' => 'QSOs que não foi possível ler',
			'home.logs.unreadable.intro' => 'Estes QSOs estão guardados neste dispositivo, mas os seus dados estão danificados, por isso o registo deixa-os de fora. Copie os detalhes para os enviar com um pedido de suporte.',
			'home.logs.unreadable.notJson' => ({required Object detail}) => 'JSON inválido: ${detail}',
			'home.logs.unreadable.notAnObject' => ({required Object detail}) => 'Não é um registo de QSO: os dados são JSON ${detail}',
			'home.logs.unreadable.operation' => ({required Object title}) => 'Operação: ${title}',
			'home.logs.unreadable.unknownOperation' => 'Operação não encontrada neste dispositivo',
			'home.logs.unreadable.operationLookupFailed' => 'Não foi possível consultar a operação',
			'home.logs.unreadable.storedData' => ({required Object count}) => 'Dados armazenados (${count} caracteres)',
			'home.logs.unreadable.copied' => 'Detalhes copiados para a área de transferência',
			'home.logs.unreadable.notCopied' => 'Não foi possível copiar os detalhes',
			'home.logs.titleAll' => 'Todos os Registos',
			'home.logs.allCallsigns' => 'Todos os indicativos',
			'home.logs.noOperation' => 'Não pertence a nenhuma operação',
			'home.logs.unsavedTitle' => 'Alterações não guardadas',
			'home.logs.unsavedBody' => 'Este QSO tem alterações que não guardou.',
			'home.logs.pendingDeleteBody' => 'Este QSO está marcado para eliminação.',
			'home.logs.editGone' => 'Não guardado: esse QSO já não está neste registo.',
			'home.logs.discard' => 'Descartar',
			'home.logs.sheet.callsigns' => 'Indicativos da Estação',
			'home.logs.sheet.groupBy' => 'Agrupar Por',
			'home.logs.sheet.period' => 'Período',
			'home.logs.groupBy.none' => 'Sem agrupamento',
			'home.logs.groupBy.date' => 'Data',
			'home.logs.groupBy.dx' => 'DX',
			'home.logs.groupBy.unknownContinent' => 'Continente desconhecido',
			'home.logs.groupBy.unknownEntity' => 'Entidade desconhecida',
			'home.logs.groupBy.unknownDate' => 'Sem data',
			'home.logs.period.thisMonth' => 'Este mês',
			'home.logs.period.last3Months' => 'Últimos 3 meses',
			'home.logs.period.thisYear' => 'Este ano',
			'home.logs.period.lastYear' => 'Ano passado',
			'home.logs.period.allTime' => 'Desde sempre',
			'home.logs.period.custom' => 'Intervalo personalizado',
			'home.logs.periodTitle.inSpan' => ({required Object span}) => 'em ${span}',
			'home.logs.periodTitle.custom' => 'Intervalo Personalizado',
			'home.logs.columns.date' => 'Data',
			'home.logs.columns.time' => 'Hora',
			'home.logs.columns.freq' => 'Frequência',
			'home.logs.columns.mode' => 'Modo',
			'home.logs.columns.call' => 'Indicativo',
			'home.logs.columns.name' => 'Nome',
			'home.logs.columns.station' => 'Estação',
			'home.logs.columns.band' => 'Banda',
			'home.logs.columns.sent' => 'Enviado',
			'home.logs.columns.rcvd' => 'Recebido',
			'home.logs.columns.grid' => 'Grid',
			'home.logs.columns.state' => 'Estado',
			'home.logs.columns.country' => 'País',
			'home.logs.columns.refs' => 'Refs',
			'home.logs.columns.qsl' => 'QSL',
			'home.logs.imports.title' => 'Importações',
			'home.logs.imports.adif' => 'Importar ADIF…',
			'home.logs.imports.adifDescription' => 'Adicionar os contactos de um ficheiro ADIF aos seus registos',
			'home.logs.imports.pullSection' => 'Obter de Serviços',
			'home.logs.imports.pullFrom' => ({required Object service, required Object destination}) => '${service} · ${destination}',
			'home.logs.imports.lastPulled' => ({required Object date}) => 'Obtido pela última vez ${date}',
			'home.logs.imports.neverPulled' => 'Nunca obtido: a primeira vez traz tudo',
			'home.logs.imports.pullEverything' => 'Obter tudo',
			'home.logs.imports.pulling' => ({required Object service}) => 'A obter de ${service}…',
			'home.logs.imports.pullFailed' => ({required Object service, required Object error}) => 'Não foi possível obter de ${service}: ${error}',
			'home.logs.imports.pullsUnavailable' => 'Os serviços estão indisponíveis neste momento',
			'home.logs.qsl.lotw' => 'LoTW',
			'home.logs.qsl.card' => 'Cartão QSL',
			'home.logs.qsl.qrz' => 'QRZ.com',
			'home.logs.qsl.eqsl' => 'eQSL',
			'home.logs.qsl.clublog' => 'Club Log',
			'home.logs.panels.qsos' => 'Registo de QSOs',
			'home.logs.panels.qsosDescription' => 'Os QSOs do indicativo selecionado, em todas as operações.',
			'home.logs.panels.info' => 'Informações',
			'home.logs.panels.infoDescription' => 'Número total de QSOs, ou a consulta do indicativo do QSO selecionado.',
			'home.logs.panels.map' => 'Mapa',
			'home.logs.panels.mapDescription' => 'A localização do QSO selecionado.',
			'home.logs.import.fileCallsigns' => ({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Indicativo: ${calls}', other: 'Indicativos: ${calls}', ), 
			'home.logs.import.noStationCall' => 'Sem Indicativo da Estação',
			'home.logs.import.date' => ({required Object date}) => 'Data: ${date}',
			'home.logs.import.dateRange' => ({required Object range}) => 'Intervalo de datas: ${range}',
			'home.logs.import.skippedOne' => 'Não foi possível ler 1 registo',
			'home.logs.import.skippedOther' => ({required Object count}) => 'Não foi possível ler ${count} registos',
			'home.logs.import.readingTitle' => 'A ler o ficheiro ADIF…',
			'home.logs.import.parsingTitle' => 'A analisar registos…',
			'home.logs.import.comparingTitle' => 'A comparar com importações anteriores…',
			'home.logs.import.checkingTitle' => 'A verificar duplicados…',
			'home.logs.import.importingTitle' => 'A importar QSOs…',
			'home.logs.import.readingDetail' => ({required Object kb}) => '${kb} Kb',
			'home.logs.import.checkingDetail' => ({required Object done, required Object total}) => '${done} de ${total} verificados',
			'home.logs.import.parsingDetail' => ({required Object done, required Object total}) => '${done} de ${total} Kb',
			'home.logs.import.comparingDetail' => ({required Object done, required Object total}) => '${done} de ${total} comparados',
			'home.logs.import.importingDetail' => ({required Object imported, required Object total}) => '${imported} importados, de ${total}',
			'home.logs.review.sheet' => 'Conjuntos de Revisão',
			'home.logs.review.title' => 'Revisão',
			'home.logs.review.column' => 'Problema',
			'home.logs.review.count' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} QSO para rever', other: '${n} QSOs para rever', ), 
			'home.logs.review.pin' => 'Manter para mais tarde',
			'home.logs.review.unpin' => 'Deixar de manter',
			'home.logs.review.dismissAll' => 'Dispensar todos',
			'home.logs.review.close' => 'Voltar ao registo',
			'home.logs.review.dismiss' => 'Dispensar',
			'home.logs.review.restore' => 'Restaurar',
			'home.logs.review.edited' => 'Editado entretanto',
			'home.logs.review.empty' => 'Nada mais para rever aqui',
			'home.logs.review.gone' => 'Esse conjunto de revisão já não existe',
			'chase.operatorPrefix' => 'op',
			'chase.chasing' => 'a caçar',
			'chase.goalsTwo' => ({required Object first, required Object second}) => '${first} e ${second}',
			'chase.goalsMore' => ({required Object first, required Object second}) => '${first}, ${second} e mais',
			'chase.station.title' => 'Estação de Caça',
			'chase.station.stationLabel' => 'Estação: ',
			'chase.station.operatorLabel' => 'Op: ',
			'chase.station.noLocation' => 'Sem localização',
			'chase.periodInline.today' => 'hoje',
			'chase.periodInline.thisWeek' => 'esta semana',
			'chase.periodInline.last14Days' => 'nos últimos 14 dias',
			'chase.periodInline.thisMonth' => 'este mês',
			'chase.periodStats.today' => 'Estatísticas de hoje',
			'chase.periodStats.thisWeek' => 'Estatísticas desta semana',
			'chase.periodStats.last14Days' => 'Estatísticas dos últimos 14 dias',
			'chase.periodStats.thisMonth' => 'Estatísticas deste mês',
			'chase.period.today' => 'Hoje',
			'chase.period.thisWeek' => 'Esta Semana',
			'chase.period.last14Days' => 'Últimos 14 Dias',
			'chase.period.thisMonth' => 'Este Mês',
			'chase.goals.title' => 'Objetivos de Caça',
			'chase.goals.remove' => ({required Object name}) => 'Deixar de caçar ${name}',
			'chase.goals.extensionsTitle' => 'Mais programas de caça',
			'chase.goals.setSetting' => ({required Object label}) => 'Definir ${label}',
			'chase.goals.settingTitle' => ({required Object program, required Object label}) => '${program} ${label}',
			'chase.goals.invalidGrid' => ({required Object grid}) => '${grid} não é um grid',
			'chase.panels.logging' => 'QSOs',
			'chase.panels.loggingDescription' => 'Controlos de registo por cima dos QSOs caçados no período.',
			'chase.panels.info' => 'Informações',
			'chase.panels.infoDescription' => 'O indicativo que está a ser registado, ou as estatísticas do período.',
			'chase.panels.spots' => 'Spots',
			'chase.panels.spotsDescription' => 'Estações com spots no ar, prontas a caçar.',
			'chase.panels.map' => 'Mapa',
			'chase.panels.mapDescription' => 'Os QSOs do período e a estação que está a ser registada.',
			'chase.claims.checking' => 'A verificar QSOs para a caça',
			'chase.claims.rebuilding' => ({required Object program}) => 'A verificar o registo para ${program}',
			'chase.claims.progress' => ({required Object done, required Object total}) => '${done} de ${total} QSOs',
			'chase.notice.newRef' => ({required Object program}) => 'Novo ${program}',
			'chase.notice.newRefGuess' => ({required Object program}) => 'Provavelmente novo ${program}',
			'chase.notice.newBand' => ({required Object program}) => 'Nova banda ${program}',
			'chase.notice.newBandGuess' => ({required Object program}) => 'Provavelmente nova banda ${program}',
			'chase.notice.newMode' => ({required Object program}) => 'Novo modo ${program}',
			'chase.notice.newModeGuess' => ({required Object program}) => 'Provavelmente novo modo ${program}',
			'chase.notice.unconfirmed' => ({required Object program}) => '${program} não confirmado',
			'chase.notice.programGuess' => ({required Object notice}) => 'Provavelmente ${notice}',
			'chase.alerts.title' => 'Alertas',
			'chase.alerts.newRef' => 'Nova referência',
			'chase.alerts.newBand' => 'Nova banda',
			'chase.alerts.newMode' => 'Novo modo',
			'chase.alerts.unconfirmed' => 'Não confirmado',
			'chase.checklists' => 'Progresso da Caça',
			'chase.imports.importFrom' => ({required Object label}) => 'Importar ${label}',
			'chase.imports.pickTitle' => ({required Object file}) => 'Importar ${file} como',
			'chase.imports.done' => ({required Object count, required Object program, required Object file}) => 'Importadas ${count} entradas ${program} de ${file}',
			'chase.imports.doneSkipped' => ({required Object count, required Object program, required Object file, required Object skipped}) => 'Importadas ${count} entradas ${program} de ${file}, ignoradas ${skipped} que não foi possível ler',
			'chase.imports.nothing' => ({required Object file, required Object program}) => '${file} não tem nada que ${program} possa importar',
			'chase.imports.failed' => ({required Object program, required Object file}) => '${program} não conseguiu ler ${file}',
			'chase.imports.unreadable' => ({required Object program, required Object skipped, required Object file}) => '${program} não conseguiu ler nenhum dos ${skipped} registos em ${file}',
			'chase.imports.noProgram' => ({required Object file}) => 'Nenhum programa de caça importa ${file}',
			'dialogs.operationDetails' => 'Detalhes da operação',
			'dialogs.activities' => 'Atividades',
			'dialogs.stationCallsign' => 'Indicativo da Estação',
			'dialogs.advanced' => 'Avançado',
			'dialogs.operatingPosition' => 'Posição de Operação (multiestação)',
			'dialogs.stationOwnerCall' => 'Indicativo do Proprietário da Estação',
			'dialogs.assistance' => 'Assistência',
			'dialogs.assistanceDescription' => 'Usar serviços de spotting e outras fontes de informação',
			'dialogs.selfSpotting' => 'Self-spotting',
			'dialogs.selfSpottingDescription' => 'Permitir funcionalidades que divulgam informações sobre a sua própria frequência',
			'dialogs.disabledByRules' => ({required Object rules}) => 'Desativado para cumprir as regras de ${rules}',
			'dialogs.lookupDespiteAssistance.title' => 'Consultar online?',
			'dialogs.lookupDespiteAssistance.body' => 'A assistência está desativada para esta operação. Consultar todos os QSOs irá usar serviços online como o QRZ, apenas desta vez.',
			'dialogs.lookupDespiteAssistance.bodyRules' => ({required Object rules}) => 'A assistência está desativada para esta operação para cumprir as regras de ${rules}. Consultar todos os QSOs irá usar serviços online como o QRZ, apenas desta vez.',
			'dialogs.lookupDespiteAssistance.action' => 'Consultar Online',
			'dialogs.notes' => 'Notas',
			'dialogs.deleteOperationTitle' => 'Eliminar Operação',
			'dialogs.purgeTestsTitle' => 'Purgar Operações de Teste',
			'dialogs.purgeTestsBody' => 'Isto elimina permanentemente estas Operações de Teste e os respetivos QSOs. Não pode ser desfeito.',
			'dialogs.purgeTestsLooseQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Mais ${count} contacto de teste que não pertence a nenhuma operação.', other: 'Mais ${count} contactos de teste que não pertencem a nenhuma operação.', ), 
			'dialogs.purgeTestsAction' => 'Purgar',
			'dialogs.syncAllTitle' => 'Substituir o registo deste dispositivo?',
			'dialogs.syncAllBody' => ({required Object qsos}) => 'O SYNCALL faz o backup de ${qsos} e limpa-os deste dispositivo, e depois descarrega novamente o registo da conta a partir do servidor. O backup fica na base de dados deste dispositivo.',
			'dialogs.syncAllUnsynced' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} QSO ainda não foi sincronizado — o servidor nunca o recebeu, e NÃO voltará.', other: '${n} QSOs ainda não foram sincronizados — o servidor nunca os recebeu, e NÃO voltarão.', ), 
			'dialogs.syncAllAction' => 'Eliminar e Ressincronizar',
			'dialogs.receivedPurgesTitle' => 'Operações de Teste Removidas Noutro Local',
			'dialogs.receivedPurgesBody' => 'Estas foram eliminadas como Operações de Teste noutro dispositivo. Removê-las também aqui? Isto elimina-as permanentemente, bem como os respetivos QSOs, e não pode ser desfeito.',
			'dialogs.receivedPurgesAction' => 'Remover',
			'dialogs.callChange.invalidCallsign' => ({required Object call}) => 'Indicativo inválido: ${call}',
			'dialogs.callChange.invalidCallsigns' => ({required Object calls}) => 'Indicativos inválidos: ${calls}',
			'dialogs.callChange.operatorSoFar' => ({required Object previous, required Object typed}) => '${previous} operou até agora. ${typed} será registado nos novos contactos.',
			'dialogs.callChange.operatorNoneSoFar' => ({required Object typed}) => 'Nenhum operador registado até agora. ${typed} será registado nos novos contactos.',
			'dialogs.callChange.operatorSeveral' => ({required Object calls, required Object typed}) => 'Esta operação já tem contactos de ${calls}. ${typed} só será registado nos novos.',
			'dialogs.callChange.operatorRestamp' => ({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Registar também ${typed} como operador do contacto já registado', other: 'Registar também ${typed} como operador de todos os ${count} contactos já registados', ), 
			'dialogs.callChange.operatorSeveralStations' => 'Ao usar várias estações no ar, não há suporte para operadores separados',
			'dialogs.callChange.contactsUnreadable' => 'Não foi possível ler os contactos desta operação, por isso, ao alterar aqui um indicativo, não será proposta a atualização deles',
			'dialogs.callChange.restampFailed' => ({required Object error}) => 'Não foi possível atualizar os contactos já registados, por isso nada foi alterado: ${error}',
			'dialogs.callChange.restampShortfall' => ({required Object written, required Object planned}) => '${written} de ${planned} contactos foram atualizados — os restantes já não estão nesta operação',
			'operation.deletedReadOnly' => 'Esta operação está eliminada. Recupere-a para registar ou fazer alterações.',
			'operation.tabs.qsos' => ({required Object count}) => '${count} QSOs',
			'operation.tabs.info' => 'INFO',
			'operation.tabs.spots' => 'SPOTS',
			'operation.tabs.map' => 'MAPA',
			'operation.tabs.qsosPlain' => 'QSOs',
			'operation.tabs.clock' => 'Relógio',
			'operation.tabs.weather' => 'Meteorologia',
			'operation.tabs.website' => 'Site',
			'operation.tabs.remoteScreen' => 'Ecrã Remoto',
			'operation.tabs.solar' => 'Solar',
			'operation.tabs.radio' => 'Rádio',
			'operation.tabs.summaries' => 'Resumos da Operação',
			'operation.positions.nobodyYet' => 'Ainda não há outras posições de operação a partilhar esta operação.',
			'operation.positions.positionLabel' => ({required Object number}) => 'Pos: ${number}',
			'operation.positions.operatorLabel' => ({required Object call}) => 'Op: ${call}',
			'operation.positions.unnamedPosition' => 'Outra posição',
			'operation.positions.thisDevice' => 'A nossa posição de operação',
			'operation.positions.nameIn' => ' em ',
			'operation.positions.panelTitle' => 'Posições',
			'operation.positions.panelDescription' => 'O que cada posição de operação que partilha esta operação está a registar neste momento.',
			'operation.deleteOperation' => 'Eliminar operação',
			'operation.loggingControlsStale' => 'Os campos da atividade podem estar desatualizados — reabra a operação para os atualizar',
			'operation.scoringQsos' => 'A pontuar QSOs',
			'operation.vfoKeysNoFrequency' => 'Sem frequência de partida para sintonizar — tecle uma, ou ligue um rádio',
			'operation.spotKeysNoneUp' => 'Não há mais spots acima na banda',
			'operation.spotKeysNoneDown' => 'Não há mais spots abaixo na banda',
			'operation.spotKeysNoMultUp' => 'Não há mais multiplicadores novos acima na banda',
			'operation.spotKeysNoMultDown' => 'Não há mais multiplicadores novos abaixo na banda',
			'operation.spotKeysWrappedUp' => 'Deu a volta para o fundo da banda',
			'operation.spotKeysWrappedDown' => 'Deu a volta para o topo da banda',
			'operation.generalOperation' => 'Operação Geral',
			'operation.lifecycle.paused' => 'Em pausa',
			'operation.lifecycle.pausedFor' => ({required Object time}) => 'Em pausa há ${time}',
			'operation.lifecycle.completed' => 'Operação Concluída',
			'operation.lifecycle.start' => 'Marcar o início',
			'operation.lifecycle.pause' => 'Pausar',
			'operation.lifecycle.continueOperation' => 'Continuar',
			'operation.lifecycle.restart' => 'Reiniciar',
			'operation.lifecycle.exports' => 'Exportações',
			'operation.lifecycle.end' => 'Terminar operação',
			'operation.lifecycle.moveFailed' => 'Não foi possível alterar o estado da operação',
			'operation.lifecycle.started' => 'Iniciada',
			'operation.lifecycle.restarted' => 'Reiniciada',
			'operation.lifecycle.restartedAfter' => ({required Object name, required Object time}) => '${name} após ${time}',
			'operation.lifecycle.finished' => 'Terminada',
			'operation.lifecycle.finishedWith' => ({required Object name, required Object qsos, required Object time}) => '${name}, com ${qsos} em ${time}',
			'operation.lifecycle.lastExportAgo' => ({required Object time}) => 'Última exportação\n${time}',
			'operation.lifecycle.lastExportOn' => ({required Object date}) => 'Última exportação em\n${date}',
			'operation.lifecycle.justNow' => 'agora mesmo',
			'operation.lifecycle.minutesAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'há ${count} minuto', other: 'há ${count} minutos', ), 
			'operation.lifecycle.hoursAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'há ${count} hora', other: 'há ${count} horas', ), 
			'operation.titleFor' => ({required Object value}) => 'para ${value}',
			'operation.titleAt' => ({required Object value}) => 'em ${value}',
			'operation.segmentNow' => ({required Object description}) => 'Agora ${description}',
			'operation.testOperationSuffix' => 'Teste',
			'operation.menu.showRstFields' => 'Mostrar campos RST',
			'operation.menu.showStateField' => 'Mostrar campo de Estado',
			'operation.menu.showGridField' => 'Mostrar campo de Grid',
			'operation.menu.showOptionalFields' => 'Mostrar campos de registo opcionais',
			'operation.menu.includeOurExchange' => 'Incluir a nossa troca nos campos de registo',
			'operation.menu.showDeletedQsos' => 'Mostrar QSOs eliminados',
			'operation.menu.showDeletedOps' => 'Mostrar operações eliminadas',
			'operation.menu.showQsoNumbers' => 'Mostrar Números de QSO',
			'operation.menu.lookupAllQsos' => 'Procurar todos os QSOs',
			'operation.menu.loggingSettingsTitle' => 'Configurações de Registo',
			'operation.menu.actionsSection' => 'Ações',
			'operation.layout.title' => 'Adicionar um Painel',
			'operation.layout.availableSection' => 'Painéis disponíveis',
			'operation.layout.panelSettings' => ({required Object panel}) => 'Configurações de ${panel}',
			'operation.layout.panelSettingsAction' => 'Configurações do Painel',
			'operation.layout.panelImportFile' => 'Importar de Ficheiro…',
			'operation.layout.panelExportFile' => 'Exportar para Ficheiro…',
			_ => null,
		} ?? switch (path) {
			'operation.layout.panelFileSaved' => ({required Object location}) => 'Guardado em ${location}',
			'operation.layout.panelFileFailed' => ({required Object error}) => 'Não foi possível guardar o ficheiro: ${error}',
			'operation.layout.panelFileUnreadable' => ({required Object error}) => 'Não foi possível ler esse ficheiro: ${error}',
			'operation.layout.panelImportFailed' => ({required Object panel}) => '${panel} não aceitou esse ficheiro',
			'operation.layout.panelMenuFailed' => ({required Object panel, required Object entry}) => '${panel} não conseguiu executar ${entry}',
			'operation.layout.panelSettingsFailed' => ({required Object panel}) => '${panel} não conseguiu guardar as suas configurações',
			'operation.layout.viewName' => 'Vista da Operação',
			'operation.layout.viewOptions' => 'Opções de esquema da vista',
			'operation.layout.viewTitleBuiltIn' => 'Esta vista faz parte da app, tal como o seu nome',
			'operation.layout.resetOptions' => 'Repor Predefinições',
			'operation.layout.removePane' => 'Remover',
			'operation.layout.resetPaneConfirm' => ({required Object panel}) => 'Repor ${panel} nas predefinições?',
			'operation.layout.resetPaneConfirmBody' => 'O título, o cabeçalho e o tamanho voltam às predefinições. O resto do esquema fica como está.',
			'operation.layout.resetViewConfirm' => 'Repor o esquema predefinido desta vista?',
			'operation.layout.resetViewConfirmBody' => 'Os painéis voltam à disposição predefinida, e as opções da vista e de cada painel voltam às predefinições.',
			'operation.layout.paneOptionsTitle' => ({required Object panel}) => 'Configurações de Esquema de ${panel}',
			'operation.layout.paneTitle' => 'Título',
			'operation.layout.paneShowHeader' => 'Mostrar cabeçalho',
			'operation.layout.paneShowHeaderTabset' => 'Sempre visível enquanto este painel partilha um grupo — é pelo cabeçalho que se chega aos outros',
			'operation.layout.paneInherit' => 'Igual à app',
			'operation.layout.searchHint' => 'Procurar painéis',
			'operation.layout.noPanelsMatch' => 'Nenhum painel corresponde ao que procura.',
			'operation.layout.nothingToAdd' => 'Esta vista já tem todos os painéis possíveis',
			'operation.layout.addPanel' => ({required Object panel}) => 'Adicionar ${panel}',
			'operation.layout.showPreview' => ({required Object panel}) => 'Pré-visualizar ${panel}',
			'operation.layout.missingExtension' => ({required Object name}) => 'Falta a extensão "${name}"',
			'operation.layout.missingExtensionEnable' => 'Ativar',
			'operation.layout.missingExtensionInstall' => 'Instalar…',
			'operation.layout.missingExtensionWontRun' => 'Esta versão não pode ser executada. Atualize-a em Configurações › Extensões.',
			'operation.layout.missingExtensionUnavailable' => 'Não disponível nesta app',
			'operation.layout.missingExtensionNotInCatalog' => 'Não está no catálogo',
			'operation.layout.missingExtensionCatalogUnreachable' => 'Não foi possível contactar o catálogo. Tente novamente',
			'operation.layout.missingExtensionFailed' => 'Não funcionou. Tente novamente',
			'operation.layout.previewUnavailable' => 'Não foi possível mostrar a imagem de pré-visualização deste painel.',
			'operation.layout.nestedPaneTitle' => 'Mais',
			'operation.layout.layouts.defaultName' => 'Predefinido',
			'operation.layout.layouts.untitledName' => ({required Object number}) => 'Esquema ${number}',
			'operation.layout.layouts.switcherLabel' => ({required Object name}) => 'Esquema: ${name}',
			'operation.layout.layouts.menuNew' => 'Novo…',
			'operation.layout.layouts.menuExport' => 'Exportar…',
			'operation.layout.layouts.menuImport' => 'Importar…',
			'operation.layout.layouts.menuTitle' => 'Esquemas',
			'operation.layout.layouts.newTitle' => 'Novo Esquema',
			'operation.layout.layouts.editTitle' => 'Editar Esquema',
			'operation.layout.layouts.edit' => 'Editar',
			'operation.layout.layouts.duplicateCurrent' => 'Duplicar o esquema atual',
			'operation.layout.layouts.startFromDefault' => 'Começar pelo esquema predefinido',
			'operation.layout.layouts.nameLabel' => 'Nome',
			'operation.layout.layouts.descriptionLabel' => 'Descrição',
			'operation.layout.layouts.create' => 'Criar',
			'operation.layout.layouts.leaveEditTitle' => ({required Object name}) => 'Guardar as alterações a "${name}"?',
			'operation.layout.layouts.leaveEditBody' => 'Este esquema tem alterações que não guardou.',
			'operation.layout.layouts.discard' => 'Descartar',
			'operation.layout.layouts.deleteTitle' => 'Eliminar este esquema?',
			'operation.layout.layouts.deleteBody' => ({required Object name}) => 'Tem a certeza de que deseja eliminar o esquema "${name}"?',
			'operation.layout.layouts.exportTitle' => 'Exportar Esquema',
			'operation.layout.layouts.exportPick' => 'Painéis a exportar',
			'operation.layout.layouts.tabSet' => 'Grupo de Separadores',
			'operation.layout.layouts.exportAction' => 'Exportar',
			'operation.layout.layouts.exported' => ({required Object location}) => 'Esquema guardado em ${location}',
			'operation.layout.layouts.exportFailed' => ({required Object error}) => 'Não foi possível exportar o esquema: ${error}',
			'operation.layout.layouts.importTitle' => 'Importar Esquema',
			'operation.layout.layouts.importFromOtherView' => ({required Object view}) => 'Feito para a vista ${view}: os painéis que só essa vista tem ficam de fora.',
			'operation.layout.layouts.viewHome' => 'Início',
			'operation.layout.layouts.viewOperation' => 'Operação',
			'operation.layout.layouts.viewLogs' => 'Registos',
			'operation.layout.layouts.viewChase' => 'Caça',
			'operation.layout.layouts.importAsNew' => 'Como novo esquema',
			'operation.layout.layouts.importReplace' => 'No lugar deste esquema',
			'operation.layout.layouts.importAdd' => 'Adicionado a este esquema',
			'operation.layout.layouts.importAddHint' => 'Os painéis entram numa nova coluna à direita.',
			'operation.layout.layouts.importPick' => 'Painéis a importar',
			'operation.layout.layouts.importReplaceSettings' => 'Substituir as configurações dos painéis já configurados aqui',
			'operation.layout.layouts.importAction' => 'Importar',
			'operation.layout.layouts.importUnreadable' => ({required Object filename, required Object problem}) => '${filename} não é um esquema que esta app consiga ler: ${problem}',
			'operation.layout.layouts.problemNotYaml' => ({required Object line}) => 'o texto não é YAML válido (linha ${line})',
			'operation.layout.layouts.problemNotLayoutFile' => 'não é um ficheiro de esquema do Ham2K',
			'operation.layout.layouts.problemNewerVersion' => 'foi escrito por uma versão mais recente da app',
			'operation.layout.layouts.problemNoArrangement' => 'não contém nenhuma disposição',
			'operation.layout.layouts.problemMalformed' => 'parte dele não segue o formato de esquema',
			'operation.layout.layouts.problemTooLarge' => 'é demasiado grande',
			'operation.layout.layouts.importPickerFailed' => ({required Object error}) => 'Não foi possível abrir o ficheiro: ${error}',
			'operation.layout.layouts.importFailed' => ({required Object error}) => 'Não foi possível importar o esquema: ${error}',
			'operation.layout.layouts.duplicateFailed' => ({required Object error}) => 'Não foi possível copiar o esquema: ${error}',
			'operation.layout.layouts.importNothing' => 'Nenhum painel escolhido, por isso nada foi importado.',
			'operation.layout.layouts.importSkipped' => ({required Object panels}) => 'Ficaram de fora: ${panels}',
			'operation.layout.layouts.importKeptPinned' => ({required Object panels}) => 'Mantido ${panels}: a disposição para ecrãs pequenos não o dispensa.',
			'operation.layout.layouts.notOffered' => 'Não disponível nesta vista',
			'operation.layout.layouts.alreadyPlaced' => 'Já está neste esquema',
			'operation.layout.layouts.needsExtension' => ({required Object name}) => 'Precisa de ${name}',
			'operation.layout.layouts.listRecoveredTitle' => 'Não foi possível ler os nomes dos esquemas',
			'operation.layout.layouts.listRecoveredBody' => 'Não foi possível ler a lista de esquemas desta vista. Todos os esquemas continuam aqui, numerados em vez de terem o seu nome.',
			'operation.layout.editLayout' => 'Editar Esquema',
			'operation.layout.editingLayout' => 'A Editar Esquema',
			'operation.layout.editingLayoutShort' => 'A Editar',
			'operation.layout.revertLayout' => 'Descartar alterações ao esquema',
			'operation.layout.done' => 'Concluído',
			'operation.layout.layoutUnreadableTitle' => 'Não foi possível ler o esquema',
			'operation.layout.layoutUnreadableBody' => 'Não foi possível ler o seu esquema guardado, por isso está a ser mostrada a disposição predefinida. Esta só substituirá o original quando escolher mantê-la.',
			'operation.layout.layoutUnreadableAction' => 'Usar este esquema',
			'operation.layout.panelRenderFailed' => ({required Object panel}) => 'Não foi possível mostrar ${panel}',
			'operation.layout.panelOverCharacters' => ({required Object panel, required Object max}) => 'Não foi possível mostrar ${panel}: enviou mais de ${max} caracteres',
			'operation.layout.panelOverElements' => ({required Object panel, required Object max}) => 'Não foi possível mostrar ${panel}: a sua ilustração tem mais de ${max} elementos',
			'operation.layout.panelOverDepth' => ({required Object panel, required Object max}) => 'Não foi possível mostrar ${panel}: a sua ilustração tem mais de ${max} níveis de aninhamento',
			'operation.layout.panelNotArtwork' => ({required Object panel}) => 'Não foi possível mostrar ${panel}: a sua ilustração não é autocontida',
			'operation.layout.panelOverLayers' => ({required Object panel, required Object max}) => 'Não foi possível mostrar ${panel}: a sua cena tem mais de ${max} camadas',
			'operation.layout.panelOverControls' => ({required Object panel, required Object max}) => 'Não foi possível mostrar ${panel}: a sua cena tem mais de ${max} controlos',
			'operation.layout.panelOverItems' => ({required Object panel, required Object max}) => 'Não foi possível mostrar ${panel}: parte da sua cena tem mais de ${max} entradas',
			'operation.layout.panelOverStringLength' => ({required Object panel, required Object max}) => 'Não foi possível mostrar ${panel}: um texto da cena tem mais de ${max} caracteres',
			'operation.layout.panelOverLayoutDepth' => ({required Object panel, required Object max}) => 'Não foi possível mostrar ${panel}: o seu esquema tem mais de ${max} níveis de aninhamento',
			'operation.layout.panelRenderRetry' => 'Tentar novamente',
			'operation.layout.panelActionFailed' => 'A ação desse painel falhou. Tente novamente.',
			'operation.layout.panels.loggingDescription' => 'O registo e os campos de entrada',
			'operation.layout.panels.infoDescription' => 'O que sabemos sobre a estação a ser trabalhada',
			'operation.layout.panels.infoTheme' => 'Tema',
			'operation.layout.panels.infoThemeApp' => 'Automático',
			'operation.layout.panels.infoThemeGray' => 'Cinzento',
			'operation.layout.panels.infoThemeMuted' => 'Suave',
			'operation.layout.panels.infoThemeContrast' => 'Contraste',
			'operation.layout.panels.infoThemeTeal' => 'Verde-azulado',
			'operation.layout.panels.infoChecklistStyle' => 'Estilo da Lista de Verificação',
			'operation.layout.panels.infoHighlightPending' => 'Destacar pendentes',
			'operation.layout.panels.infoHighlightWorked' => 'Destacar trabalhados',
			'operation.layout.panels.spotsDescription' => 'Spots dos clusters e dos programas de atividades',
			'operation.layout.panels.mapDescription' => 'Onde estão os contactos',
			'operation.layout.panels.summariesDescription' => 'As estatísticas e pontuações da operação, nas secções e pela ordem que escolher',
			'operation.layout.panels.summariesSections' => 'Secções e Ordem',
			'operation.layout.panels.summariesDays' => 'Cada dia',
			'operation.layout.panels.summariesReset' => 'Repor lista',
			'operation.layout.panels.summariesAllHidden' => 'Todas as secções estão ocultas. Escolha as que quer mostrar nas configurações deste painel.',
			'operation.layout.panels.clockDescription' => 'Um mostrador de relógio, em qualquer fuso horário',
			'operation.layout.panels.clockFace' => 'Mostrador',
			'operation.layout.panels.clockFaceLcd' => 'LCD',
			'operation.layout.panels.clockFaceAnalog' => 'Analógico',
			'operation.layout.panels.clockZone' => 'Fuso Horário',
			'operation.layout.panels.clockZoneUtc' => 'UTC',
			'operation.layout.panels.clockZoneDevice' => 'Este dispositivo',
			'operation.layout.panels.clockShowSeconds' => 'Mostrar segundos',
			'operation.layout.panels.weatherDescription' => 'Condições atuais e para as próximas oito horas, no local onde está a operar',
			'operation.layout.panels.weatherUseOperationLocation' => 'Usar a localização da operação',
			'operation.layout.panels.weatherLocation' => 'Localização',
			'operation.layout.panels.weatherLocationDescription' => 'Um grid (FN31pr) ou lat,lon. Ignorado enquanto \'Usar a localização da operação\' estiver selecionado.',
			'operation.layout.panels.weatherNoLocation' => 'Sem localização definida. Indique uma localização nas configurações deste painel, ou coloque-o numa operação que tenha uma.',
			'operation.layout.panels.weatherBadLocation' => ({required Object location}) => 'Não foi possível ler a localização ${location}. Use um grid como FN31pr, ou 42.36,-71.06.',
			'operation.layout.panels.weatherUnreachable' => 'Não foi possível contactar o Open-Meteo — sem rede? Nova tentativa em breve.',
			'operation.layout.panels.weatherUnreadable' => 'O Open-Meteo respondeu, mas com nada que se consiga ler. Nova tentativa em breve.',
			'operation.layout.panels.weatherGusts' => ({required Object speed}) => 'rajadas ${speed}',
			'operation.layout.panels.panelAgeNow' => 'agora mesmo',
			'operation.layout.panels.panelAgeMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'há ${count} min', other: 'há ${count} min', ), 
			'operation.layout.panels.panelAgeHours' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'há ${count} h', other: 'há ${count} h', ), 
			'operation.layout.panels.weatherConditions.unknown' => 'Desconhecido',
			'operation.layout.panels.weatherConditions.sunny' => 'Sol',
			'operation.layout.panels.weatherConditions.clear' => 'Céu Limpo',
			'operation.layout.panels.weatherConditions.mainlySunny' => 'Sol com Poucas Nuvens',
			'operation.layout.panels.weatherConditions.mainlyClear' => 'Céu Pouco Nublado',
			'operation.layout.panels.weatherConditions.partlyCloudy' => 'Parcialmente Nublado',
			'operation.layout.panels.weatherConditions.cloudy' => 'Nublado',
			'operation.layout.panels.weatherConditions.foggy' => 'Nevoeiro',
			'operation.layout.panels.weatherConditions.rimeFog' => 'Nevoeiro Gelado',
			'operation.layout.panels.weatherConditions.lightDrizzle' => 'Chuvisco Fraco',
			'operation.layout.panels.weatherConditions.drizzle' => 'Chuvisco',
			'operation.layout.panels.weatherConditions.heavyDrizzle' => 'Chuvisco Forte',
			'operation.layout.panels.weatherConditions.lightFreezingDrizzle' => 'Chuvisco Gelado Fraco',
			'operation.layout.panels.weatherConditions.freezingDrizzle' => 'Chuvisco Gelado',
			'operation.layout.panels.weatherConditions.lightRain' => 'Chuva Fraca',
			'operation.layout.panels.weatherConditions.rain' => 'Chuva',
			'operation.layout.panels.weatherConditions.heavyRain' => 'Chuva Forte',
			'operation.layout.panels.weatherConditions.lightFreezingRain' => 'Chuva Gelada Fraca',
			'operation.layout.panels.weatherConditions.freezingRain' => 'Chuva Gelada',
			'operation.layout.panels.weatherConditions.lightSnow' => 'Neve Fraca',
			'operation.layout.panels.weatherConditions.snow' => 'Neve',
			'operation.layout.panels.weatherConditions.heavySnow' => 'Neve Forte',
			'operation.layout.panels.weatherConditions.snowGrains' => 'Grãos de Neve',
			'operation.layout.panels.weatherConditions.lightShowers' => 'Aguaceiros Fracos',
			'operation.layout.panels.weatherConditions.showers' => 'Aguaceiros',
			'operation.layout.panels.weatherConditions.heavyShowers' => 'Aguaceiros Fortes',
			'operation.layout.panels.weatherConditions.lightSnowShowers' => 'Aguaceiros de Neve Fracos',
			'operation.layout.panels.weatherConditions.snowShowers' => 'Aguaceiros de Neve',
			'operation.layout.panels.weatherConditions.thunderstorm' => 'Trovoada',
			'operation.layout.panels.weatherConditions.lightThunderstormsWithHail' => 'Trovoada Fraca com Granizo',
			'operation.layout.panels.weatherConditions.thunderstormWithHail' => 'Trovoada com Granizo',
			'operation.layout.panels.websiteDescription' => 'Uma página web à sua escolha, num painel',
			'operation.layout.panels.websiteUrl' => 'Endereço',
			'operation.layout.panels.websiteRefresh' => 'Atualizar',
			'operation.layout.panels.websiteRefreshNever' => 'Nunca',
			'operation.layout.panels.websiteRefresh1' => 'A cada minuto',
			'operation.layout.panels.websiteRefresh5' => 'A cada 5 minutos',
			'operation.layout.panels.websiteRefresh15' => 'A cada 15 minutos',
			'operation.layout.panels.websiteTitle' => 'Nome do Painel',
			'operation.layout.panels.websiteRefreshNow' => 'Atualizar Agora',
			'operation.layout.panels.websiteNoUrl' => 'Ainda sem endereço. Abra as configurações deste painel para escolher uma página.',
			'operation.layout.panels.websiteBadUrl' => 'Isso não parece ser um endereço web. Tem de começar por https://',
			'operation.layout.panels.websiteNotHttps' => 'Aqui só podem ser mostrados endereços https://.',
			'operation.layout.panels.websiteUnsupported' => 'Não é possível mostrar páginas web num painel neste sistema.',
			'operation.layout.panels.websiteOpenExternally' => 'Abrir no Navegador',
			'operation.layout.panels.websiteLoadFailed' => ({required Object reason}) => 'Não foi possível carregar a página: ${reason}',
			'operation.layout.panels.websiteBack' => ({required Object site}) => 'Voltar a ${site}',
			'operation.layout.panels.remoteScreenDescription' => 'Um ecrã, uma app ou uma janela partilhados por outro dos seus dispositivos.',
			'operation.layout.panels.remoteScreenTarget' => 'Ecrã',
			'operation.layout.panels.remoteScreenChoose' => 'Escolher um ecrã…',
			'operation.layout.panels.remoteScreenPickerTitle' => 'Ecrãs Partilhados',
			'operation.layout.panels.remoteScreenPickerEmpty' => 'Nenhum dos seus dispositivos está a partilhar um ecrã. Ative Partilhar ecrãs e janelas em Configurações → Outros Dispositivos, no dispositivo que quer ver.',
			'operation.layout.panels.remoteScreenUnset' => 'Nenhum ecrã escolhido. Abra as configurações deste painel para escolher um que os seus outros dispositivos estejam a partilhar.',
			'operation.layout.panels.remoteScreenConnecting' => 'A ligar…',
			'operation.layout.panels.remoteScreenPeerAway' => 'Esse dispositivo não está ligado neste momento.',
			'operation.layout.panels.remoteScreenNotOffered' => 'Esse dispositivo deixou de partilhar este ecrã.',
			'operation.layout.panels.remoteScreenNoListener' => 'Esse dispositivo não consegue aceitar ligações — verifique a firewall dele.',
			'operation.layout.panels.remoteScreenNoLan' => 'Os ecrãs só são partilhados pela rede local, não por Bluetooth.',
			'operation.layout.panels.remoteScreenRefused' => 'Esse dispositivo recusou-se a partilhar este ecrã.',
			'operation.layout.panels.remoteScreenAdjust' => 'Ajustar Vista',
			'operation.layout.panels.remoteScreenDetail' => 'Detalhe',
			'operation.layout.panels.remoteScreenDetailStandard' => 'Normal',
			'operation.layout.panels.remoteScreenDetailHigh' => 'Alto',
			'operation.layout.panels.remoteScreenDetailMaximum' => 'Máximo',
			'operation.layout.panels.remoteScreenAdjustDone' => 'OK',
			'operation.layout.panels.remoteScreenZoomIn' => 'Ampliar',
			'operation.layout.panels.remoteScreenZoomOut' => 'Reduzir',
			'operation.layout.panels.remoteScreenStopped' => 'Esse ecrã ou janela já não está a ser mostrado.',
			'operation.layout.panels.remoteScreenCaptureFailed' => 'Esse dispositivo não conseguiu capturar esse ecrã — pode precisar da permissão de Gravação de Ecrã.',
			'operation.layout.panels.remoteScreenNoAnswer' => 'Esse dispositivo não respondeu. Pode não ter a partilha de ecrã ativada.',
			'operation.layout.panels.remoteScreenNoMedia' => 'Não foi possível abrir uma ligação para a imagem. Verifique a firewall deste dispositivo.',
			'operation.layout.panels.remoteScreenWrongAddress' => 'Esse dispositivo recusou a ligação para a imagem porque esta veio de outro endereço de rede. Se este dispositivo estiver em mais de uma rede, use apenas uma.',
			'operation.layout.panels.solarDescription' => 'Condições solares e geomagnéticas, com propagação banda a banda',
			'operation.layout.panels.solarUnreachable' => 'Não foi possível contactar hamqsl.com — sem rede? Nova tentativa em breve.',
			'operation.layout.panels.solarUnreadable' => 'hamqsl.com respondeu, mas sem uma leitura que pudéssemos usar. Nova tentativa em breve.',
			'operation.layout.panels.solarAIndex' => 'A',
			'operation.layout.panels.solarKIndex' => 'Kp',
			'operation.layout.panels.solarBandDay' => 'Dia',
			'operation.layout.panels.solarBandNight' => 'Noite',
			'operation.layout.panels.solarBandGood' => 'Boa',
			'operation.layout.panels.solarBandFair' => 'Razoável',
			'operation.layout.panels.solarBandPoor' => 'Fraca',
			'operation.layout.panels.solarSources' => ({required Object primary, required Object secondary}) => 'Fontes: ${primary}, ${secondary}',
			'operation.layout.panels.remoteScreenDegraded' => 'A ligação está com dificuldades — a saltar fotogramas.',
			'operation.layout.panels.remoteScreenStalled' => 'Os fotogramas deixaram de chegar — esta ligação pode ser demasiado lenta.',
			'operation.layout.panels.radioDescription' => 'O painel frontal de um rádio — frequência, modo e potência, sob controlo CAT',
			'operation.layout.panels.radioStyle' => 'Estilo',
			'operation.layout.panels.radioStyleLcd' => 'LCD',
			'operation.layout.panels.radioStyleModern' => 'Moderno',
			'operation.layout.panels.radioRadio' => 'Rádio',
			'operation.layout.panels.radioAutoNamed' => ({required Object name}) => 'VFO A — ${name}',
			'operation.layout.panels.radioAutoNone' => 'VFO A — nenhum rádio designado',
			'operation.layout.panels.radioNoRadio' => 'Nenhum rádio para mostrar. Escolha um nas configurações deste painel, ou adicione um em Configuração da Estação.',
			'operation.layout.panels.radioNotConfigured' => 'Este rádio ainda não está configurado. Escolha a sua porta ou endereço em Configuração da Estação.',
			'operation.layout.panels.radioNoFrequency' => '—',
			'operation.layout.panels.radioOff' => 'Rádio não ligado',
			'operation.layout.panels.radioWatts' => 'W',
			'operation.layout.panels.radioConnect' => 'Ligar este rádio',
			'operation.layout.panels.radioDisconnect' => 'Desligar este rádio',
			'operation.layout.panels.radioStopConnecting' => 'Parar a ligação a este rádio',
			'operation.layout.panels.radioStale' => 'SEM DADOS',
			'operation.layout.panels.radioTransmitting' => 'TX',
			'operation.layout.panels.radioSwr' => 'ROE',
			'operation.layout.panels.radioAlc' => 'ALC',
			'operation.layout.panels.radioComp' => 'COMP',
			'operation.layout.panels.radioVolts' => 'V',
			'operation.layout.panels.radioSwrHigh' => 'ROE alta',
			'operation.layout.panels.rotatorNoRotator' => 'Nenhum rotor para mostrar. Escolha um nas configurações deste painel, ou adicione um em Configuração da Estação.',
			'operation.layout.panels.rotatorNoLocation' => 'Sem localização onde centrar um mapa. Defina uma nas configurações deste painel.',
			'operation.layout.panels.rotatorDisconnected' => 'sem ligação',
			'operation.layout.panels.rotatorNoReading' => '—',
			'operation.layout.panels.rotatorNotResponding' => 'sem resposta',
			'operation.layout.panels.rotatorResetView' => 'Mostrar novamente o mapa inteiro',
			'operation.layout.panels.mapResetView' => 'Voltar à vista própria do painel',
			'operation.layout.panels.rotatorElevation' => ({required Object degrees}) => '${degrees}° el',
			'operation.layout.panels.rotatorNorth' => 'N',
			'operation.layout.panels.rotatorEast' => 'E',
			'operation.layout.panels.rotatorSouth' => 'S',
			'operation.layout.panels.rotatorWest' => 'O',
			'operation.layout.htmlPanelUnsupported' => 'Este painel precisa de uma vista web, que esta plataforma não disponibiliza',
			'operation.layout.htmlPanelUnsupportedOnWeb' => 'Este painel precisa de um ambiente isolado que a versão web não consegue disponibilizar',
			'operation.export.title' => 'Exportações da Operação',
			'operation.export.titleWithCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Exportações da Operação: ${n} QSO', other: 'Exportações da Operação: ${n} QSOs', ), 
			'operation.export.logTitle' => 'Exportações do Registo',
			'operation.export.chaseTitle' => 'Exportações de Caça',
			'operation.export.filesTitle' => 'Exportações de Ficheiros',
			'operation.export.cloudSync' => 'Sincronização na Nuvem Ham2K',
			'operation.export.syncNow' => 'Sincronizar Agora',
			'operation.export.syncOff' => 'A sincronização está desativada',
			'operation.export.syncFailed' => ({required Object error}) => 'A sincronização falhou: ${error}',
			'operation.export.syncNotRun' => 'A sincronização não foi executada. Verifique a Sincronização na Nuvem Ham2K nas Configurações.',
			'operation.export.syncedOperation' => 'A operação está sincronizada',
			'operation.export.unsyncedOperation' => 'A operação tem alterações por sincronizar',
			'operation.export.qsosInOperation' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} QSO nesta operação', other: '${n} QSOs nesta operação', ), 
			'operation.export.qsosToExport' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} QSO para exportar', other: '${n} QSOs para exportar', ), 
			'operation.export.progressTitle' => 'A exportar',
			'operation.export.progressCount' => ({required num count, required Object done, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${done} de ${n} QSO', other: '${done} de ${n} QSOs', ), 
			'operation.export.qsosSynced' => ({required Object total}) => 'Todos os ${total} QSOs estão sincronizados',
			'operation.export.qsosPending' => ({required Object pending, required Object total}) => '${pending} de ${total} QSOs por sincronizar',
			'operation.export.eventsSynced' => ({required Object total}) => '${total} marcadores de evento sincronizados',
			'operation.export.eventsPending' => ({required Object pending, required Object total}) => '${pending} de ${total} marcadores de evento pendentes',
			'operation.export.loading' => 'A carregar opções de exportação…',
			'operation.export.noOptions' => 'Nenhum formato de exportação disponível (o ambiente de execução das extensões ainda está a arrancar?)',
			'operation.export.nothingLogged' => 'Ainda não há nada para exportar — esta operação não tem QSOs.',
			'operation.export.share' => 'Partilhar',
			'operation.export.saveFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Guardar ${n} ficheiro', other: 'Guardar ${n} ficheiros', ), 
			'operation.export.shareFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Partilhar ${n} ficheiro', other: 'Partilhar ${n} ficheiros', ), 
			'operation.export.exportFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Exportar ${n} ficheiro', other: 'Exportar ${n} ficheiros', ), 
			'operation.export.downloadFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Descarregar ${n} ficheiro', other: 'Descarregar ${n} ficheiros', ), 
			'operation.export.saveCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Guardar ${n} ficheiro combinado', other: 'Guardar ${n} ficheiros combinados', ), 
			'operation.export.saveAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Guardar ${n} ficheiro', other: 'Guardar todos os ${n} ficheiros', ), 
			'operation.export.shareCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Partilhar ${n} ficheiro combinado', other: 'Partilhar ${n} ficheiros combinados', ), 
			'operation.export.shareAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Partilhar ${n} ficheiro', other: 'Partilhar todos os ${n} ficheiros', ), 
			'operation.export.exportCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Exportar ${n} ficheiro combinado', other: 'Exportar ${n} ficheiros combinados', ), 
			'operation.export.exportAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Exportar ${n} ficheiro', other: 'Exportar todos os ${n} ficheiros', ), 
			'operation.export.downloadCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Descarregar ${n} ficheiro combinado', other: 'Descarregar ${n} ficheiros combinados', ), 
			'operation.export.downloadAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Descarregar ${n} ficheiro', other: 'Descarregar todos os ${n} ficheiros', ), 
			'operation.export.saveOne' => ({required Object name}) => 'Guardar ${name}',
			'operation.export.shareOne' => ({required Object name}) => 'Partilhar ${name}',
			'operation.export.exportOne' => ({required Object name}) => 'Exportar ${name}',
			'operation.export.downloadOne' => ({required Object name}) => 'Descarregar ${name}',
			'operation.export.stashFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Arquivar ${n} ficheiro', other: 'Arquivar ${n} ficheiros', ), 
			'operation.export.stashCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Arquivar ${n} ficheiro combinado', other: 'Arquivar ${n} ficheiros combinados', ), 
			'operation.export.stashAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Arquivar ${n} ficheiro', other: 'Arquivar todos os ${n} ficheiros', ), 
			'operation.export.settingsButton' => 'Configurações de exportação',
			'operation.export.settingsTitle' => 'Configurações de Exportação',
			'operation.export.compactFileNames.title' => 'Usar nomes compactados de ficheiros',
			'operation.export.compactFileNames.descriptionOn' => 'Nomes curtos, feitos para os serviços de envio, como N0CALL@US-1234-20260727.adi',
			'operation.export.compactFileNames.descriptionOff' => 'Nomes legíveis, como 2026-07-27 N0CALL at US-1234.adi',
			'operation.export.includePrivateData.title' => 'Incluir informações privadas',
			'operation.export.includePrivateData.descriptionOn' => 'Nomes, moradas, emails, grids e notas são incluídos',
			'operation.export.includePrivateData.descriptionOff' => 'Nomes, moradas, emails, grids e notas ficam de fora',
			'operation.export.includePrivateData.note' => 'A Exportação ADIF Completa inclui sempre tudo',
			'operation.export.resultTitle' => 'Exportação concluída',
			'operation.export.resultFailedTitle' => 'A exportação falhou',
			'operation.export.resultPartialTitle' => 'Exportação incompleta',
			'operation.export.replaceTitle' => 'Substituir os ficheiros existentes?',
			'operation.export.replace' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${names} já está nesta pasta. Substituí-lo?', other: '${count} destes ficheiros já estão nesta pasta: ${names}. Substituí-los?', ), 
			'operation.export.replaceConfirm' => 'Substituir',
			'operation.export.notGenerated' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Não foi possível criar este ficheiro:', other: 'Não foi possível criar estes ficheiros:', ), 
			'operation.export.saveSuccess' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} ficheiro exportado para ${path}', other: '${n} ficheiros exportados para ${path}', ), 
			'operation.export.saveSuccessNamed' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} ficheiro exportado: ${path}', other: '${n} ficheiros exportados: ${path}', ), 
			'operation.export.shareSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} ficheiro partilhado', other: '${n} ficheiros partilhados', ), 
			'operation.export.downloadSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} ficheiro descarregado', other: '${n} ficheiros descarregados', ), 
			'operation.export.exportFailed' => ({required Object error}) => 'A exportação falhou: ${error}',
			'operation.export.stash.needsEmailTitle' => 'Adicione primeiro um endereço de email',
			'operation.export.stash.needsEmailBody' => 'O Arquivo de Ficheiros do Ham2K envia os seus ficheiros para o endereço de email da sua conta LoFi, e é com ele que faz login em stash.ham2k.net. A sua conta ainda não tem um endereço confirmado — adicione-o em Configurações › Sincronização na Nuvem.',
			'operation.export.stash.openSyncSettings' => 'Abrir Sincronização na Nuvem',
			'operation.export.stash.replaceTitle' => 'Envio recente será substituído',
			'operation.export.stash.replaceBody' => ({required Object name}) => 'Enviou “${name}” há menos de 6 horas e ainda não foi descarregado. As contas gratuitas mantêm um stash de cada vez, por isso enviar agora substitui-o.',
			'operation.export.stash.replaceConfirm' => 'Enviar assim mesmo',
			'operation.export.stash.failedTitle' => 'Não foi possível enviar para o Arquivo de Ficheiros do Ham2K',
			'operation.export.stash.sentTitle' => 'Enviado para o Arquivo de Ficheiros do Ham2K',
			'operation.export.stash.retrieve' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Pode recuperar este ficheiro visitando **[stash.ham2k.net](https://stash.ham2k.net)** em qualquer navegador.', other: 'Pode recuperar estes ficheiros visitando **[stash.ham2k.net](https://stash.ham2k.net)** em qualquer navegador.', ), 
			'operation.export.stash.mayHaveArrived' => 'Sem resposta do Arquivo de Ficheiros — o ficheiro pode ter chegado na mesma. Verifique stash.ham2k.net antes de enviar novamente',
			'operation.export.stash.notSent' => 'não enviado',
			'operation.export.stash.notArrived' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Este ficheiro não chegou:', other: 'Estes ${n} ficheiros não chegaram:', ), 
			'operation.export.stash.emailOffer' => 'Ou, para sua conveniência, podemos enviar-lhe um e-mail com uma ligação direta.',
			'operation.export.stash.emailMe' => 'Enviar-me um Link por Email',
			'operation.export.stash.emailSent' => 'Enviámos-lhe por email um link para descarregar.',
			'operation.export.stash.emailFailed' => ({required Object error}) => 'Não foi possível enviar o email: ${error}',
			'operation.export.stash.freeTier' => 'As contas gratuitas só podem manter um stash de cada vez. Quem subscrever pode manter quantos quiserem.',
			'operation.export.stash.sentStatus' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} ficheiro enviado para o Arquivo de Ficheiros do Ham2K (stash.ham2k.net)', other: '${n} ficheiros enviados para o Arquivo de Ficheiros do Ham2K (stash.ham2k.net)', ), 
			'operation.export.push.title' => 'Sincronizar e Enviar para Serviços',
			'operation.export.push.pushOnlyTitle' => 'Enviar para Serviços',
			'operation.export.push.toSend' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} QSO por enviar', other: '${n} QSOs por enviar', ), 
			'operation.export.push.toDelete' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} por remover', other: '${n} por remover', ), 
			'operation.export.push.toSendTo' => ({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} QSO por enviar para ${destination}', other: '${n} QSOs por enviar para ${destination}', ), 
			'operation.export.push.allSent' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} QSO enviado', other: 'Todos os ${n} QSOs enviados', ), 
			'operation.export.push.allSentTo' => ({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} QSO enviado para ${destination}', other: 'Todos os ${n} QSOs enviados para ${destination}', ), 
			'operation.export.push.sentSoFar' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} QSO enviado', other: '${n} QSOs enviados', ), 
			'operation.export.push.nothingToSend' => 'Nada para enviar',
			'operation.export.push.done' => 'Concluído',
			'operation.export.push.pending' => ({required Object count}) => '${count} pendentes',
			'operation.export.push.completed' => ({required Object count}) => '${count} concluídos',
			'operation.export.push.button' => 'Enviar',
			'operation.export.push.buttonFor' => ({required Object name}) => 'Enviar: ${name}',
			'operation.export.push.progress' => ({required Object done, required Object total}) => 'A enviar ${done} de ${total}…',
			'operation.export.push.failed' => ({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} falhou: ${error}', other: '${n} falharam, o primeiro: ${error}', ), 
			'operation.export.push.pushFailed' => ({required Object error}) => 'O envio falhou: ${error}',
			'operation.export.push.timedOut' => 'O serviço demorou demasiado a responder, por isso o envio parou. Envie novamente para terminar.',
			'operation.export.push.loadFailed' => ({required Object error}) => 'Não foi possível verificar os serviços: ${error}',
			'operation.export.push.checkFailed' => 'Não foi possível verificar',
			'operation.export.push.review' => 'Rever',
			'operation.export.push.reviewFor' => ({required Object name}) => 'Rever os QSOs que ${name} não aceitou',
			'operation.export.push.reviewNotKept' => 'Por motivos inesperados, não foi possível preparar a lista de revisão dos erros e outros problemas. Envie novamente para tentar outra vez.',
			'operation.spots.empty' => 'Nenhum spot corresponde aos seus filtros',
			'operation.spots.disabledNoLocal' => 'Spots desativados para esta operação, sem entradas manuais',
			'operation.spots.disabledLocalOff' => 'Spots desativados para esta operação, ative Spots Locais em Configurações › Spotting',
			'operation.spots.error' => ({required Object error}) => 'Falha ao carregar spots: ${error}',
			'operation.spots.unknownBand' => 'Outra',
			'operation.spots.auto' => 'Automático',
			'operation.spots.autoValue' => ({required Object value}) => 'Automático (Atualmente ${value})',
			'operation.spots.valueAuto' => ({required Object value}) => '${value} (Auto)',
			'operation.spots.any' => 'Qualquer',
			'operation.spots.allBands' => 'Todas as Bandas',
			'operation.spots.allModes' => 'Todos os Modos',
			'operation.spots.phoneAndCw' => 'Fonia e CW',
			'operation.spots.spotsCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} spot', other: '${count} spots', ), 
			'operation.spots.spotsCountFiltered' => ({required Object count, required Object total}) => 'A mostrar ${count} de ${total} spots',
			'operation.spots.pendingUpdates' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Atualize para ver ${count} atualização', other: 'Atualize para ver ${count} atualizações', ), 
			'operation.spots.ageMinutes' => ({required Object minutes}) => '${minutes} minutos',
			'operation.spots.callsOfNote' => 'Indicativos Notáveis',
			'operation.spots.yourSpots' => 'Os Seus Spots',
			'operation.spots.picks' => 'Escolhas dos Assistentes',
			'operation.spots.hiddenByAssistants' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} spot ocultado por ${names}', other: '${count} spots ocultados por ${names}', ), 
			'operation.spots.showHidden' => 'Mostrar',
			'operation.spots.hideHidden' => 'Ocultar',
			'operation.spots.allSpots' => 'Todos os Spots',
			'operation.spots.continents.af' => 'África',
			'operation.spots.continents.as' => 'Ásia',
			'operation.spots.continents.eu' => 'Europa',
			'operation.spots.continents.na' => 'América do Norte',
			'operation.spots.continents.oc' => 'Oceânia',
			'operation.spots.continents.sa' => 'América do Sul',
			'operation.spots.continents.an' => 'Antártida',
			'operation.spots.filters.title' => 'Filtrar Spots',
			'operation.spots.filters.band' => 'Banda',
			'operation.spots.filters.mode' => 'Modo',
			'operation.spots.filters.age' => 'Antiguidade',
			'operation.spots.filters.sources' => 'Fontes',
			'operation.spots.filters.continent' => 'Continente',
			'operation.spots.filters.sorting' => 'Ordenação',
			'operation.spots.filters.sortByTime' => 'Por Tempo do Spot',
			'operation.spots.filters.sortByFrequency' => 'Por Frequência',
			'operation.spots.filters.sortByWanted' => 'Mais Procurados',
			'operation.spots.filters.groupByBand' => 'Agrupar por Banda',
			'operation.spots.filters.groupCallsWithNotes' => 'Agrupar Indicativos com Observações',
			'operation.spots.filters.alertingOnly' => 'Só Spots com Alertas',
			'operation.spots.filters.sourceNoReply' => 'Sem resposta',
			'operation.spots.filters.sourceError' => 'Erro',
			'operation.spots.filters.sourceLocal' => 'Inseridos aqui',
			'operation.spots.unavailableTitle' => 'Spots indisponíveis',
			'operation.spots.unavailableText' => ({required Object sources}) => 'Sem resposta de ${sources}.',
			'operation.spots.failedTitle' => 'Erro na fonte de spots',
			'operation.spots.failedText' => ({required Object sources}) => 'Erro devolvido por ${sources}.',
			'operation.spots.slideLogIt' => 'Registar',
			'operation.spots.slideIgnore' => 'Ignorar',
			'operation.spots.slideRestore' => 'Restaurar',
			'operation.spots.logConflict.title' => 'O painel de registo está ocupado',
			'operation.spots.logConflict.editingBody' => 'Está a editar um contacto registado. Registar este spot em vez disso, ou voltar e terminar a edição?',
			'operation.spots.logConflict.composingBody' => 'Começou a inserir um contacto. Registar este spot em vez disso, ou voltar e terminar o que estava a teclar?',
			'operation.spots.logConflict.goBack' => 'Voltar',
			'operation.spots.logConflict.clearAndLog' => 'Limpar e registar spot',
			'operation.import.integrationsTitle' => 'Integrações',
			'operation.import.integrationSettingsButton' => ({required Object title}) => 'Configurações de ${title}',
			'operation.import.manageIntegrationExtensions' => 'Gerir as suas extensões de Integração…',
			'operation.import.importAdifAction' => 'Importar QSOs de ADIF',
			'operation.import.protocolStatusReceiving' => 'A receber dados',
			'operation.import.protocolStatusNoData' => 'Sem dados recebidos recentemente',
			'operation.import.protocolBindError' => ({required Object error}) => 'Não foi possível começar a escutar: ${error}',
			'operation.import.protocolPortShared' => 'Porta em uso por outra app',
			'operation.import.captureFailed' => ({required Object error}) => 'Não foi possível guardar os QSOs recebidos; a tentar novamente: ${error}',
			'operation.import.listenFor' => ({required Object program}) => 'Escutar ${program}',
			'operation.import.listenerOffer' => ({required Object program}) => 'Instale a respetiva extensão para capturar os QSOs que o ${program} regista',
			'operation.import.heardSectionTitle' => 'À escuta de QSOs',
			'operation.import.senderThisComputer' => 'Este computador',
			'operation.import.senderNetwork' => 'A rede',
			'operation.import.senderNothingHeard' => 'Ainda nada',
			'operation.import.senderComputer' => ({required Object name, required Object address}) => '${name} (${address})',
			'operation.import.thisDeviceNoAddress' => '(este computador não está em nenhuma rede)',
			'operation.import.senderApps' => ({required Object apps, required Object address}) => '${apps} em ${address}',
			'operation.import.senderAppsThisComputer' => ({required Object apps}) => '${apps} neste computador',
			'operation.import.senderAppsNetwork' => ({required Object apps}) => '${apps} na rede',
			'operation.import.senderAdded' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} QSO adicionado', other: '${count} QSOs adicionados', ), 
			'operation.import.senderWaiting' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} QSO em espera', other: '${count} QSOs em espera', ), 
			'operation.import.senderAddToOperation' => 'Adicionar à operação',
			'operation.import.senderAddToChasing' => 'Adicionar à Caça',
			'operation.import.senderStopAdding' => 'Parar de adicionar',
			'operation.import.stationMismatch' => ({required Object call}) => 'Registado como ${call}, que não é a estação desta operação',
			'operation.import.stationMismatchChasing' => ({required Object call}) => 'Registado como ${call}, que não é a estação de caça',
			'operation.import.discardAction' => 'Descartar',
			'operation.import.waitingStatus' => ({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} novo QSO de ${programs}', other: '${count} novos QSOs de ${programs}', ), 
			'operation.import.gapDialogTitle' => 'Incluir capturas anteriores?',
			'operation.import.gapDialogBody' => ({required Object count}) => 'Foram capturados mais ${count} QSOs anteriormente, antes de uma interrupção nos dados. Incluí-los também?',
			'operation.import.gapDialogRecentOnly' => 'Só os recentes',
			'operation.import.gapDialogIncludeAll' => ({required Object count}) => 'Incluir todos os ${count}',
			'map.outlineIssue.link' => 'Problemas?',
			'map.outlineIssue.title' => 'Reportar um problema num contorno',
			'map.outlineIssue.reference' => 'Que contorno',
			'map.outlineIssue.severity' => 'Quão grave é?',
			'map.outlineIssue.minor' => 'Pormenor',
			'map.outlineIssue.major' => 'Grave',
			'map.outlineIssue.explanation' => 'O que está errado?',
			'map.outlineIssue.explanationHint' => 'O que o contorno tem de errado, e onde',
			'map.outlineIssue.send' => 'Enviar',
			'map.outlineIssue.sending' => 'A enviar o seu relatório — obrigado',
			'map.outlineIssue.copy' => 'Copiar relatório',
			'map.outlineIssue.notSent' => 'Não foi possível enviar o relatório',
			'map.outlineIssue.copied' => 'Relatório copiado',
			'map.outlineIssue.notCopied' => 'Não foi possível copiar o relatório',
			'map.outlinesDisclaimer' => 'Os contornos são apenas para referência. Faça a sua própria pesquisa!',
			'map.outlinesCredit' => ({required Object sources}) => 'Contornos: ${sources}',
			'map.boundariesCredit' => ({required Object sources}) => 'Limites: ${sources}',
			'map.facilitiesCredit' => ({required Object sources}) => 'Instalações: ${sources}',
			'map.fullCredits' => 'Créditos completos dos dados',
			'map.fewerCredits' => 'Menos créditos',
			'map.emptyState' => 'Ainda não há localizações de QSOs.\nOs QSOs com grid, estado ou país aparecem aqui.',
			'map.unavailable' => 'O mapa não está disponível neste momento.',
			'map.qthPopupTitle' => ({required Object grid}) => 'QTH: ${grid}',
			'map.distanceKm' => ({required Object distance}) => '${distance} km',
			'map.distanceMiles' => ({required Object distance}) => '${distance} mi',
			'map.flat' => 'Plano',
			'map.globe' => 'Globo',
			'map.zoomIn' => 'Aproximar',
			'map.zoomOut' => 'Afastar',
			'map.resetNorth' => 'Repor norte para cima',
			'map.postcard.button' => 'Postal da Operação',
			'map.postcard.title' => ({required Object title}) => 'Postal de ${title}',
			'map.postcard.portrait' => 'Vertical',
			'map.postcard.landscape' => 'Horizontal',
			'map.postcard.square' => 'Quadrado',
			'map.postcard.save' => 'Guardar…',
			'map.postcard.download' => 'Descarregar',
			'map.postcard.share' => 'Partilhar',
			'map.postcard.copy' => 'Copiar',
			'map.postcard.copied' => 'Copiado para a área de transferência',
			'map.postcard.saved' => ({required Object path}) => 'Guardado em ${path}',
			'map.postcard.downloaded' => ({required Object name}) => '${name} descarregado',
			'map.postcard.savedMany' => ({required Object count, required Object path}) => '${count} imagens guardadas em ${path}',
			'map.postcard.savedFiles' => ({required Object names}) => 'Guardado: ${names}',
			'map.postcard.savePartial' => ({required Object error, required Object names}) => '${error} — já tinha sido guardado: ${names}',
			_ => null,
		} ?? switch (path) {
			'map.postcard.savePartialFirst' => ({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${error} — a primeira página já tinha sido guardada', other: '${error} — as primeiras ${count} páginas já tinham sido guardadas', ), 
			'map.postcard.saveToPhotos' => 'Guardar em Fotografias',
			'map.postcard.saveToGallery' => 'Guardar na Galeria',
			'map.postcard.saveToFiles' => 'Guardar em Ficheiros…',
			'map.postcard.savedToPhotos' => 'Guardado em Fotografias',
			'map.postcard.savedManyToPhotos' => ({required Object count}) => '${count} imagens guardadas em Fotografias',
			'map.postcard.savedToGallery' => 'Guardado na galeria',
			'map.postcard.savedManyToGallery' => ({required Object count}) => '${count} imagens guardadas na galeria',
			'map.postcard.photosDenied' => 'O acesso a Fotografias está desativado para esta app — permita Adicionar Apenas Fotografias nas Definições',
			'map.postcard.photosRestricted' => 'A adição a Fotografias está restringida neste dispositivo, pelo Tempo de Ecrã ou por um perfil do dispositivo',
			'map.postcard.downloadedMany' => ({required Object count}) => 'A descarregar ${count} imagens — permita-as se o navegador pedir',
			'map.postcard.mapLeftOut' => 'O mapa não carregou, por isso ficou de fora',
			'map.postcard.withMapLeftOut' => ({required Object outcome}) => '${outcome} — o mapa não carregou, por isso ficou de fora',
			'map.postcard.continued' => ({required Object title}) => '${title} (continuação)',
			'map.postcard.previousPage' => 'Página anterior',
			'map.postcard.nextPage' => 'Página seguinte',
			'map.postcard.pageOf' => ({required Object page, required Object count}) => 'Página ${page} de ${count}',
			'map.postcard.bandQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} Q', other: '${count} Qs', ), 
			'map.postcard.options' => 'Opções do Postal',
			'map.postcard.bandLegend' => 'Mostrar legenda de bandas',
			'map.postcard.grayline' => 'Mostrar a linha cinzenta',
			'map.postcard.sectionsAndOrder' => 'Secções e Ordem do Resumo',
			'map.postcard.sectionDays' => 'Cada dia',
			'map.postcard.reset' => 'Repor',
			'map.postcard.failed' => ({required Object error}) => 'Não foi possível criar o postal: ${error}',
			'map.postcard.mapNotReady' => 'O mapa não terminou de carregar. Verifique a ligação e tente novamente.',
			'map.postcard.saveFailed' => ({required Object error}) => 'Não foi possível guardar o postal: ${error}',
			'map.postcard.copyFailed' => 'A área de transferência não aceitou a imagem. Tente novamente.',
			'map.postcard.shareFailed' => 'Não foi possível partilhar o postal. Tente novamente.',
			'map.postcard.fileName' => 'postal',
			'mapsView.title' => 'Mapas',
			'mapsView.searchHint' => 'Procurar parques, cumes e mais',
			'mapsView.activities' => 'Atividades',
			'mapsView.layers' => 'Camadas',
			'mapsView.baseMap' => 'Mapa base',
			'mapsView.satellite' => 'Satélite (Esri)',
			'mapsView.facilities' => 'Instalações dos parques',
			'mapsView.boundaries' => 'Limites',
			'mapsView.currentLocation' => 'Localização atual',
			'mapsView.noMatches' => ({required Object text}) => 'Nada corresponde a “${text}”',
			'mapsView.picksAt' => ({required num count, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} Referência em ${where}', other: '${count} Referências em ${where}', ), 
			'mapsView.startOperation' => 'Iniciar uma operação com estas referências',
			'activitiesView.title' => 'Atividades',
			'activitiesView.activitiesCountZero' => 'Nenhuma Atividade Selecionada',
			'activitiesView.activitiesCountOne' => '1 Atividade',
			'activitiesView.activitiesCountOther' => ({required Object count}) => '${count} Atividades',
			'activitiesView.empty' => 'Ainda não há atividades — use Sugestões e Procura abaixo para adicionar uma',
			'activitiesView.removeActivity' => 'Remover',
			'activitiesView.openReferenceLink' => ({required Object name}) => 'Abrir ${name}',
			'activitiesView.editActivity' => 'Editar atividade',
			'activitiesView.chooseLocation' => 'Escolha em qual das localizações se encontra',
			'activitiesView.changeLocation' => ({required Object location}) => 'Em ${location}. Alterar localização',
			'activitiesView.pickedLocation' => ({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${location} (de ${count} localização)', other: '${location} (de ${count} localizações)', ), 
			'activitiesView.manageExtensions' => 'Gerir Extensões',
			'activitiesView.manage' => 'Gerir',
			'activitiesView.activitiesTitle1' => ({required Object first}) => 'Tipos de Atividade: ${first}',
			'activitiesView.activitiesTitle2' => ({required Object first, required Object second}) => 'Tipos de Atividade: ${first} e ${second}',
			'activitiesView.activitiesTitleMore' => ({required Object first, required Object second, required Object more}) => 'Tipos de Atividade: ${first}, ${second} e mais ${more}',
			'activitiesView.reference' => 'Referência',
			'activitiesView.invalidReference' => 'Inválida',
			'activitiesView.duplicateReference' => 'Já adicionada',
			'activitiesView.gpsOrReference.title' => 'Que localização devemos usar?',
			'activitiesView.gpsOrReference.body' => ({required Object distance, required Object ref}) => 'A sua localização GPS está a ${distance} de ${ref}',
			'activitiesView.gpsOrReference.refBody' => ({required Object ref, required Object distance, required Object other}) => '${ref} está a ${distance} de ${other}',
			'activitiesView.gpsOrReference.gps' => 'Localização GPS',
			'activitiesView.gpsOrReference.currentGps' => 'Localização GPS atual',
			'activitiesView.gpsOrReference.liveGps' => 'Localização GPS em tempo real',
			'activitiesView.gpsOrReference.liveGpsNow' => ({required Object grid}) => '${grid} agora — atualizada a cada 5 minutos',
			'activitiesView.gpsOrReference.liveGpsFailed' => 'Não foi possível alterar a localização GPS em tempo real',
			'activitiesView.searchHint' => 'Procurar por nome, referência ou qualquer outra coisa…',
			'activitiesView.noSuggestions' => 'Nenhuma correspondência',
			'activitiesView.noSuggestionsHint' => 'Procure acima pelo nome ou número da referência',
			'activitiesView.noSuggestionsExample' => '(por exemplo \'trilho\' ou \'4556\')',
			'activitiesView.allOptions' => 'Tipos de Atividade',
			'activitiesView.determiningLocation' => 'A determinar a localização atual…\nA aguardar o GPS para encontrar referências nas proximidades',
			'activitiesView.locationUnavailableTitle' => 'Dados de localização indisponíveis',
			'activitiesView.locationDeniedTitle' => 'Permissão de localização negada',
			'activitiesView.locationBlockedTitle' => 'Permissão de localização bloqueada',
			'activitiesView.noNearbyReason' => 'Não é possível determinar referências nas proximidades',
			'activitiesView.locationManualHint' => ({required Object icon}) => 'Toque em ${icon} para inserir a sua localização manualmente,\nou simplesmente procure referências pelo nome',
			'activitiesView.locationGrantAction' => 'Permitir acesso à localização',
			'activitiesView.locationSettingsAction' => 'Abrir Definições',
			'activitiesView.locationSettingsUnavailable' => 'Permita o acesso à localização nas definições do sistema',
			'activitiesView.locationGrantRefused' => 'Continua sem localização — o sistema voltou a recusar',
			'activitiesView.searchUnavailableTitle' => 'Procura de atividades indisponível',
			'activitiesView.searchUnavailableReason' => 'Uma extensão de atividade não conseguiu responder à procura. Tente novamente daqui a pouco.',
			'activitiesView.emptySheet' => 'Use as sugestões e a procura abaixo para adicionar uma',
			'activitiesView.exports' => 'Exportações',
			'activitiesView.exportLogs' => 'Exportar Registos',
			'activitiesView.tools' => 'Ferramentas',
			'activitiesView.toolsTitle' => 'Ferramentas da Operação',
			'activitiesView.operationDetails' => 'Detalhes da Operação',
			'activitiesView.share' => 'Partilhar',
			'activitiesView.shareOperation' => 'Partilhar Operação…',
			'activitiesView.sharingOperation' => 'A partilhar…',
			'activitiesView.sharedOperation' => 'Operação Partilhada',
			'activitiesView.operatorTitle' => 'Operador',
			'activitiesView.joinCode' => 'Código de Adesão',
			'activitiesView.joinCodeHint' => 'Outras pessoas podem aderir a esta operação com este código',
			'activitiesView.joinCodeNotSynced' => 'Ainda não sincronizado',
			'activitiesView.joinCodeWaiting' => 'O código chega assim que este dispositivo sincronizar.',
			'activitiesView.newJoinCode' => 'Novo Código',
			'activitiesView.copyJoinCode' => 'Copiar código',
			'activitiesView.copiedJoinCode' => 'Código de adesão copiado',
			'activitiesView.sharingAutoAdmit' => 'Aceitar todos os novos pedidos como “observador”',
			'activitiesView.sharingAutoAdmitOn' => 'Qualquer pessoa com o código de adesão é adicionada como “observador”, sem perguntar',
			'activitiesView.sharingAutoAdmitOff' => 'Cada membro tem de ser aprovado manualmente',
			'activitiesView.shareFailed' => 'Não foi possível partilhar esta operação',
			'activitiesView.sharingRequests' => 'Pedidos',
			'activitiesView.sharingMembers' => 'Membros',
			'activitiesView.sharingRemoved' => 'Removidos',
			'activitiesView.sharingDevice' => ({required Object id}) => 'Dispositivo #${id}',
			'activitiesView.sharingDeviceNamed' => ({required Object id, required Object name}) => 'Dispositivo #${id} - ${name}',
			'activitiesView.sharingViewer' => 'Observador',
			'activitiesView.sharingLogger' => 'Registador',
			'activitiesView.sharingEditor' => 'Editor',
			'activitiesView.sharingManager' => 'Gestor',
			'activitiesView.sharingDecline' => 'Recusar',
			'activitiesView.sharingRemove' => 'Remover',
			'activitiesView.sharingLetBackIn' => 'Readmitir',
			'activitiesView.sharingRefusedTitle' => 'Membro não alterado',
			'activitiesView.sharingRefusedText' => 'Outra decisão sobre este membro chegou primeiro.',
			'activitiesView.archive' => 'Arquivar',
			'activitiesView.deleteOperation' => 'Eliminar Operação',
			'activitiesView.undeleteOperation' => 'Recuperar Operação Eliminada',
			'activitiesView.alreadySelected' => 'Já selecionada',
			'activitiesView.selected' => 'Selecionada',
			'activitiesView.pickPosition' => ({required Object index, required Object count}) => '${index} de ${count}',
			'activitiesView.previousPick' => 'Correspondência anterior',
			'activitiesView.nextPick' => 'Correspondência seguinte',
			'activitiesView.retiredReference' => 'Retirada',
			'activitiesView.enableExtension' => ({required Object name}) => 'Ativar ${name}',
			'activitiesView.enableExtensionHint' => 'Esta extensão corresponde à sua procura, mas não está ativada',
			'activitiesView.enableExtensionForRefHint' => 'Esta extensão trata de uma das referências desta operação, mas não está ativada',
			'activitiesView.extensionNotRunning' => ({required Object name}) => '${name} não está em execução',
			'activitiesView.extensionNotRunningHint' => 'Esta extensão foi desativada; abra as Configurações de Extensões para mais informações',
			'activitiesView.installExtension' => ({required Object name}) => 'Instalar ${name}',
			'activitiesView.installExtensionHint' => 'Esta extensão corresponde à sua procura, mas não está instalada',
			'activitiesView.onlyCatalogMatches' => 'Nenhuma correspondência\nAlgumas extensões do catálogo podem ter resultados.\nInstale-as em Tipos de Atividade abaixo.',
			'activitiesView.setupUnavailable' => 'Não foi possível carregar a configuração desta atividade — tente novamente a partir de Gerir',
			'activitiesView.controlsUnavailableTitle' => 'Controlos da atividade indisponíveis',
			'activitiesView.controlsUnavailableReason' => 'As suas referências estão seguras, mas não é possível editá-las neste momento.',
			'activitiesView.controlsUnavailableRetry' => 'Tentar novamente',
			'activitiesView.onlyDisabledMatches' => 'Nenhuma correspondência\nAlgumas extensões disponíveis podem ter resultados.\nAtive-as em Tipos de Atividade abaixo.',
			'activitiesView.onlyNotRunningMatches' => 'Nenhuma correspondência\nAlgumas extensões que podem ter resultados não estão em execução.\nVeja Tipos de Atividade abaixo.',
			'activitiesView.mapToggle' => 'Mapa',
			'activitiesView.searchToggle' => 'Procura',
			'activitiesView.addToOperation' => 'Adicionar à Operação',
			'activitiesView.addToOperationShort' => 'Adicionar à Op.',
			'activitiesView.mapEmptyState' => 'Sem resultados para mostrar no mapa',
			'activitiesView.mapEmptyStateHint' => 'Volte à lista, ou procure outra coisa',
			'activitiesView.integrations' => 'Integrações',
			'loggingControls.timeUtc' => 'Hora (UTC)',
			'loggingControls.timeInvalid' => 'Não é uma hora: tecle-a como 0802 ou 08:02',
			'loggingControls.dateInvalid' => 'Não é uma data: tecle-a como 2026-12-12 ou 20261212',
			'loggingControls.date' => 'Data',
			'loggingControls.now' => 'Agora',
			'loggingControls.manualTimeSettings' => 'Hora Manual',
			'loggingControls.manualTimeIncrement' => 'Incremento por QSO',
			'loggingControls.manualTimeIncrementNone' => 'Nenhum',
			'loggingControls.manualTimeIncrementMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} minuto', other: '${count} minutos', ), 
			'loggingControls.frequency' => 'Frequência',
			'loggingControls.mode' => 'Modo',
			'loggingControls.theirCall' => 'Indicativo',
			'loggingControls.noteField' => 'Nota',
			'loggingControls.todoField' => 'Tarefa',
			'loggingControls.sent' => 'Enviado',
			'loggingControls.rcvd' => 'Recebido',
			'loggingControls.more' => 'Mais',
			'loggingControls.revert' => 'Reverter',
			'loggingControls.undoDelete' => 'Desfazer eliminação',
			'loggingControls.restore' => 'Restaurar',
			'loggingControls.wipe' => 'Limpar',
			'loggingControls.undo' => 'Desfazer',
			'loggingControls.pendingDeleteTapWarning' => 'Toque no caixote do lixo mais uma vez para eliminar este QSO',
			'loggingControls.pendingDeleteClickWarning' => 'Clique no caixote do lixo mais uma vez para eliminar este QSO',
			'loggingControls.deletedQsoWarning' => 'QSO Eliminado',
			'loggingControls.pendingDeleteEventTapWarning' => ({required Object kind}) => 'Toque no caixote do lixo mais uma vez para eliminar: ${kind}',
			'loggingControls.pendingDeleteEventClickWarning' => ({required Object kind}) => 'Clique no caixote do lixo mais uma vez para eliminar: ${kind}',
			'loggingControls.deletedEventWarning' => ({required Object kind}) => 'Eliminado: ${kind}',
			'loggingControls.timeControl' => 'Hora',
			'loggingControls.radioControl' => 'Rádio',
			'loggingControls.powerControl' => 'Potência',
			'loggingControls.notesControl' => 'Notas',
			'loggingControls.operatorControl' => 'Operador',
			'loggingControls.operatorField' => 'Operador',
			'loggingControls.stationCallsOnAir' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} indicativo', other: '${count} indicativos', ), 
			'loggingControls.editStationCalls' => 'Editar lista',
			'loggingControls.stationCallsTitle' => 'Indicativos da Estação',
			'loggingControls.stationCallsHint' => 'Os indicativos adicionados aqui contam a partir do próximo contacto. Um indicativo removido aqui mantém os contactos já registados com ele.',
			'loggingControls.stationCallsAdd' => 'Adicionar um indicativo',
			'loggingControls.stationCallsAddButton' => 'Adicionar',
			'loggingControls.stationCallsRemove' => ({required Object call}) => 'Remover ${call}',
			'loggingControls.stationSaveFailed' => ({required Object error}) => 'Não foi possível alterar o operador ou os indicativos da estação: ${error}',
			'loggingControls.power' => 'Potência',
			'loggingControls.powerUnit' => 'W',
			'loggingControls.controlSettings' => 'Controlos de Registo',
			'loggingControls.spottingControl' => 'Spotting',
			'loggingControls.spottingSelfControl' => 'Self-spotting',
			'loggingControls.spotSelfAt' => ({required Object freq}) => 'Self-spot em ${freq}',
			'loggingControls.spotOtherAt' => ({required Object call, required Object freq}) => 'Spot ${call} em ${freq}',
			'loggingControls.spotTooLate' => ({required Object call}) => 'Tarde demais para spot de ${call}',
			'loggingControls.spotNoFreq' => 'Defina primeiro uma frequência para o spot',
			'loggingControls.selfSpotDisabled' => 'Self-spot desativado',
			'loggingControls.spotComment' => 'Comentário',
			'loggingControls.spottingAutoControl' => 'Re-spot automático',
			'loggingControls.spotAutoEvery' => ({required Object minutes}) => 'Re-spot a cada ${minutes} min',
			'loggingControls.spotAutoNext' => ({required Object time}) => 'Auto em ${time}. Parar?',
			'loggingControls.spotAutoInMinutes' => ({required Object minutes}) => 'Auto em ${minutes}m',
			'loggingControls.spotAutoInSeconds' => ({required Object seconds}) => 'Auto em ${seconds}s',
			'loggingControls.spotAutoInCount' => ({required Object seconds}) => 'Auto em ${seconds}',
			'loggingControls.spotAutoNotStarted' => 'Re-spot automático não iniciado: o spot não foi publicado',
			'loggingControls.spotAutoMoved' => 'Re-spot automático não iniciado: a frequência mudou durante o spot',
			'loggingControls.spotAutoStopped' => 'Re-spot automático parado',
			'loggingControls.spotAutoLeftFreq' => 'Re-spot automático parado: a frequência mudou',
			'loggingControls.spotAutoNoFreq' => 'Re-spot automático parado: o rádio não indica frequência',
			'loggingControls.spotBusy' => 'Ainda está a ser enviado outro spot',
			'loggingControls.bandOrFreqRequired' => 'Defina uma frequência ou banda antes de registar',
			'loggingControls.modeRequired' => 'Escolha um modo antes de registar',
			'loggingControls.localSpotNeedsFrequency' => 'Um spot local precisa de uma frequência',
			'loggingControls.localSpotNeedsLiveTime' => 'Os spots locais só são criados com a hora em tempo real',
			'loggingControls.localSpotsOff' => 'Os spots locais estão desativados em Configurações › Spotting',
			'loggingControls.incompleteExchange' => ({required Object fields}) => 'Preencha ${fields}, ou ponha um ? onde não copiou',
			'loggingControls.incompleteExchangeShift' => ({required Object fields}) => 'Preencha ${fields}, ou ponha um ? onde não copiou. Shift+Enter regista-o tal como está',
			'loggingControls.missingBand' => 'Sem Banda',
			'loggingControls.missingMode' => 'Sem Modo',
			'loggingControls.saveFailed' => ({required Object error}) => 'Não foi possível guardar: ${error}',
			'loggingControls.deleteFailed' => ({required Object error}) => 'Não foi possível eliminar: ${error}',
			'loggingControls.slideNotLogged' => ({required Object call, required Object reason}) => '${call} não registado. ${reason}',
			'loggingControls.slideNotLoggedPlain' => ({required Object call}) => '${call} não registado',
			'loggingControls.slideNoCall' => 'Spot não registado: não tem indicativo',
			'loggingControls.slideEditOpen' => 'Há um contacto aberto para edição',
			'loggingControls.slideEntryInProgress' => 'O painel de registo tem uma entrada em curso',
			'loggingControls.info.noQsos' => 'Ainda não há QSOs… vamos ao ar!',
			'loggingControls.info.qsoCountOne' => '1 QSO',
			'loggingControls.info.qsoCountOther' => ({required Object count}) => '${count} QSOs',
			'loggingControls.info.qsosInTime' => ({required Object count, required Object time}) => '${count} em ${time}',
			'loggingControls.info.ratePerHour' => ({required Object rate}) => '${rate} QSO/h',
			'loggingControls.info.rateWithSplit' => ({required Object rate, required Object paused, required Object active}) => '${rate} (${paused} em pausa, ${active} ativo)',
			'loggingControls.info.ratePerDay' => ({required Object rate}) => '${rate} QSO/dia',
			'loggingControls.info.sinceLast' => ({required Object time}) => '${time} desde o último',
			'loggingControls.info.ratePer10' => ({required Object rate}) => '${rate} Q/h nos últimos 10',
			'loggingControls.info.ratePer100' => ({required Object rate}) => '${rate} Q/h nos últimos 100',
			'loggingControls.info.distanceTo' => ({required Object distance}) => '${distance} até',
			'loggingControls.info.distanceBearingTo' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) até',
			'loggingControls.info.distanceBearingsTo' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) até',
			'loggingControls.info.distanceAway' => ({required Object distance}) => '${distance} de distância',
			'loggingControls.info.distanceBearingAway' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) de distância',
			'loggingControls.info.distanceBearingsAway' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) de distância',
			'loggingControls.info.noticeFromScorer' => ({required Object scorer, required Object notice}) => '${scorer}: ${notice}',
			'loggingControls.info.noticeDupe' => 'Duplicado!',
			'loggingControls.info.noticeNewBand' => 'Nova Banda',
			'loggingControls.info.noticeNewMode' => 'Novo Modo',
			'loggingControls.info.noticeNewDXCC' => 'Novo DXCC',
			'loggingControls.info.noticeNewState' => 'Novo Estado',
			'loggingControls.info.noticeNewProvince' => 'Nova Província',
			'loggingControls.info.noticeNewDay' => 'Novo Dia',
			'loggingControls.info.noticeNewRef' => 'Nova Ref',
			'loggingControls.info.noticeNewMult' => 'Novo Mult',
			'loggingControls.info.noticeNewZone' => 'Nova Zona',
			'loggingControls.info.noticeInvalidMode' => 'Modo Errado',
			'loggingControls.info.noticeInvalidBand' => 'Banda Errada',
			'loggingControls.info.noticeInvalidCategory' => 'Não Trabalhável',
			'loggingControls.info.noticeOverTime' => 'Tempo Esgotado',
			'loggingControls.info.noticeWorkedBefore' => 'Já Trabalhado',
			'loggingControls.info.noticeNewPark' => 'Novo Parque',
			'loggingControls.info.noticeNewSection' => 'Nova Secção',
			'loggingControls.info.noticeBonusStation' => 'Estação Bónus!',
			'loggingControls.info.noticeMissingExchange' => 'Sem Troca',
			'loggingControls.info.noticeInvalidExchange' => 'Troca Inválida',
			'loggingControls.info.noticeUnknownEvent' => 'Evento Desconhecido',
			'loggingControls.info.noticeIncompleteCall' => 'Indicativo Incompleto — Não Pontuado',
			'loggingControls.info.noticeOurGrid' => 'Defina o Nosso Grid',
			'loggingControls.info.noticeRareCounty' => 'Município Raro!',
			'loggingControls.info.noticeOurLocation' => 'Defina o Nosso Município',
			'loggingControls.info.noticeShortGrid' => 'Grid Demasiado Curto',
			'formChrome.untitled' => '(sem título)',
			'formChrome.showMore' => 'Mostrar mais',
			'formChrome.showAll' => 'Mostrar tudo',
			'formChrome.showFewer' => 'Mostrar menos',
			'formChrome.defaults' => 'Predefinições',
			'formChrome.search' => 'Procurar',
			'formChrome.clear' => 'Limpar',
			'formChrome.openPage' => 'Abrir página',
			'formChrome.connected' => 'Ligado',
			'formChrome.notConnected' => 'Não Ligado',
			'formChrome.manage' => 'Gerir',
			'formChrome.connect' => 'Ligar',
			'formChrome.formTitle' => 'Formulário',
			'formChrome.addItem' => ({required Object label}) => 'Adicionar ${label}',
			'formChrome.editItem' => ({required Object label}) => 'Editar ${label}',
			'formChrome.multiselectStatus' => ({required Object shown, required Object total, required Object selected}) => 'A mostrar ${shown} de ${total} (${selected} selecionados)',
			'formChrome.validationError' => ({required Object error}) => 'Erro de validação: ${error}',
			'formChrome.transformationError' => ({required Object error}) => 'Erro de transformação: ${error}',
			'formChrome.notANumber' => 'Não é um número',
			'formChrome.actionError' => ({required Object error}) => 'Erro: ${error}',
			'formChrome.removeItem' => 'Eliminar',
			'formChrome.deleteItemTitle' => ({required Object name}) => 'Eliminar ${name}?',
			'formChrome.storageUnavailable' => 'Logins indisponíveis',
			'formChrome.notSaved' => 'Não guardado: não foi possível armazenar esta alteração',
			'qsoEditForm.title' => 'Editar QSO',
			'qsoEditForm.operatorCall' => 'Operador',
			'qsoEditForm.position' => 'Posição',
			'qsoEditForm.ourGrid' => 'O nosso grid',
			'qsoEditForm.theirName' => 'Nome',
			'qsoEditForm.theirGrid' => 'Grid',
			'qsoEditForm.theirState' => 'Estado',
			'qsoEditForm.band' => 'Banda',
			'qsoEditForm.notes' => 'Notas',
			'qsoEditForm.sectionQso' => 'QSO',
			'qsoEditForm.sectionTheir' => 'Informações deles',
			'qsoEditForm.sectionOur' => 'As nossas informações',
			'qsoEditForm.sectionNotes' => 'Notas',
			'qsoEditForm.theirCity' => 'Cidade',
			'qsoEditForm.theirCounty' => 'Município',
			'qsoEditForm.theirEntity' => 'Entidade',
			'qsoEditForm.theirCqZone' => 'Zona CQ',
			'qsoEditForm.theirItuZone' => 'Zona ITU',
			'qsoEditForm.theirArrlSection' => 'Secção ARRL',
			'qsoEditForm.theirLat' => 'Latitude',
			'qsoEditForm.theirLon' => 'Longitude',
			'qsoEditForm.theirPower' => 'Potência deles',
			'qsoList.empty' => 'Ainda não há QSOs — trabalhe alguém!',
			'qsoList.bandOrModeWarning' => 'Por favor, confirme que a banda e o modo estão corretos',
			'qsoList.today' => 'Hoje',
			'qsoList.yesterday' => 'Ontem',
			'qsoList.tomorrow' => 'Amanhã',
			'qsoList.find.menuItem' => ({required Object shortcut}) => 'Localizar no Registo (${shortcut})',
			'qsoList.find.menuItemNoShortcut' => 'Localizar no Registo',
			'qsoList.find.hint' => 'Número de QSO ou indicativo',
			'qsoList.find.noMatches' => 'Nenhuma correspondência',
			'qsoList.find.noOperationQsos' => 'Nenhum QSO nesta operação',
			'qsoList.find.noPeriodQsos' => 'Nenhum QSO neste período',
			'qsoList.find.outsideQsosOne' => '1 QSO fora desta operação',
			'qsoList.find.outsideQsosOther' => ({required Object count}) => '${count} QSOs fora desta operação',
			'qsoList.find.pastQsosOne' => '1 QSO anterior',
			'qsoList.find.pastQsosOther' => ({required Object count}) => '${count} QSOs anteriores',
			'loggingPanel.stats' => 'Estatísticas da Operação',
			'loggingPanel.scoring' => 'Pontuação',
			'loggingPanel.duplicates' => 'Duplicados',
			'fyi.swrAlert' => ({required Object swr}) => 'ROE alta ${swr}',
			'fyi.swrWarning' => ({required Object swr}) => 'ROE ${swr}',
			'fyi.respotIn' => ({required Object seconds}) => 'Re-spot em ${seconds} s',
			'fyi.spottedBy' => ({required Object spotter}) => 'Spot publicado por ${spotter}',
			'fyi.spottedByOn' => ({required Object spotter, required Object freq}) => 'Spot publicado por ${spotter} em ${freq}',
			'fyi.run' => 'Run',
			'fyi.sp' => 'S&P',
			'callInfo.qrz' => 'QRZ',
			'callInfo.showImage' => 'Mostrar Imagem',
			'callInfo.loadPhotoFrom' => ({required Object host}) => 'Carregar foto de ${host}',
			'callInfo.imageUnavailable' => 'Foto indisponível',
			'callInfo.photo' => 'Foto',
			'callInfo.notes' => 'Notas',
			'callInfo.distanceTo' => ({required Object distance}) => '${distance} até',
			'callInfo.distanceBearingTo' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) até',
			'callInfo.distanceBearingsTo' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) até',
			'callInfo.distanceAway' => ({required Object distance}) => '${distance} de distância',
			'callInfo.distanceBearingAway' => ({required Object distance, required Object bearing}) => '${distance} (${bearing}°) de distância',
			'callInfo.distanceBearingsAway' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance} (${bearing}° / ${reverse}°) de distância',
			'callInfo.awayPortable' => 'Portátil',
			'callInfo.awayMobile' => 'Móvel',
			'callInfo.awayMaritimeMobile' => 'Móvel Marítimo',
			'callInfo.awayAeronauticalMobile' => 'Móvel Aeronáutico',
			'callInfo.awayParachuteMobile' => 'Móvel em Paraquedas',
			'callInfo.withAway' => ({required Object place, required Object away}) => '${place} (${away})',
			'callInfo.thisOpCountOne' => '1 QSO nesta operação',
			'callInfo.thisOpCountOther' => ({required Object count}) => '${count} QSOs nesta operação',
			'callInfo.otherOpsCountOne' => '1 QSO em outras operações',
			'callInfo.otherOpsCountOther' => ({required Object count}) => '${count} QSOs em outras operações',
			'callInfo.andMore' => ({required Object count}) => '… e mais ${count}',
			'callInfo.withCall' => ({required Object call}) => 'com ${call}',
			'callInfo.fromOperation' => ({required Object where}) => 'de ${where}',
			'callInfo.history.last7days' => ({required Object n}) => '${n} nos últimos 7 dias',
			'callInfo.history.today' => ({required Object n}) => '${n} hoje',
			'callInfo.history.qsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} QSO', other: '${n} QSOs', ), 
			'settings.title' => 'Configurações',
			'settings.language' => 'Idioma',
			'settings.languageSystem' => ({required Object language}) => 'Seguir as definições do sistema (${language})',
			'settings.theme.title' => 'Modo do Tema',
			'settings.theme.system' => 'Seguir as definições do sistema',
			'settings.theme.light' => 'Claro',
			'settings.theme.dark' => 'Escuro',
			'settings.themeDescription.system' => 'A seguir as definições do sistema',
			'settings.themeDescription.light' => 'Sempre no Modo Claro',
			'settings.themeDescription.dark' => 'Sempre no Modo Escuro',
			'settings.fontScale' => 'Escala da Fonte',
			'settings.fontScaleOpts.smallestMinusMinus' => 'Mínimo--',
			'settings.fontScaleOpts.smallestMinus' => 'Mínimo-',
			'settings.fontScaleOpts.smallest' => 'Mínimo',
			'settings.fontScaleOpts.smaller' => 'Menor',
			'settings.fontScaleOpts.normal' => 'Normal',
			'settings.fontScaleOpts.larger' => 'Maior',
			'settings.fontScaleOpts.largest' => 'Máximo',
			'settings.fontScaleOpts.largestPlus' => 'Máximo+',
			'settings.fontScaleOpts.largestPlusPlus' => 'Máximo++',
			'settings.keepDeviceAwake.title' => 'Manter o Dispositivo Acordado',
			'settings.keepDeviceAwake.descriptionOn' => 'A manter-se acordado na vista de registo ou durante uma sincronização',
			'settings.keepDeviceAwake.descriptionOff' => 'A suspender como habitualmente',
			'settings.layoutDensity' => 'Densidade do Esquema',
			'settings.layoutDensityOpts.auto' => 'Automática',
			'settings.layoutDensityOpts.densest' => 'Muito densa',
			'settings.layoutDensityOpts.dense' => 'Densa',
			'settings.layoutDensityOpts.normal' => 'Normal',
			'settings.layoutDensityOpts.sparse' => 'Espaçada',
			'settings.layoutDensityOpts.sparsest' => 'Muito espaçada',
			'settings.layoutDensityClamped' => ({required Object effective}) => 'a janela é demasiado baixa, a usar ${effective}',
			'settings.layoutDensityAtLimit' => 'no limite',
			'settings.distanceUnits' => 'Unidades de Distância',
			'settings.distanceUnitsOpts.kilometers' => 'Quilómetros',
			'settings.distanceUnitsOpts.miles' => 'Milhas',
			'settings.userInterface' => 'Interface do Utilizador',
			'settings.logging.title' => 'Registo',
			'settings.logging.leftieMode.title' => 'Modo Canhoto',
			'settings.logging.leftieMode.descriptionOn' => 'A usar o esquema para canhotos',
			'settings.logging.leftieMode.descriptionOff' => 'A usar o esquema para destros',
			'settings.logging.countryFlags.title' => 'Bandeiras dos Países',
			'settings.logging.countryFlags.dx' => 'Mostrar apenas para contactos DX',
			'settings.logging.countryFlags.all' => 'Mostrar bandeiras para todos os contactos',
			'settings.logging.countryFlags.none' => 'Não mostrar bandeiras',
			'settings.logging.countryFlagsDescription.dx' => 'A mostrar bandeiras apenas para contactos DX',
			'settings.logging.countryFlagsDescription.all' => 'A mostrar bandeiras para todos os contactos',
			'settings.logging.countryFlagsDescription.none' => 'A não mostrar bandeiras',
			'settings.logging.suggestDefaultOperator.title' => 'Sugerir Operador',
			'settings.logging.suggestDefaultOperator.descriptionOn' => 'A propor o seu indicativo como operador quando uma operação usa um indicativo de estação diferente',
			'settings.logging.suggestDefaultOperator.descriptionOff' => 'A deixar o operador em branco, a menos que o preencha',
			'settings.logging.showBearing.title' => 'Mostrar Direção',
			'settings.logging.showBearing.descriptionOn' => 'A mostrar a direção estimada para a estação',
			'settings.logging.showBearing.descriptionOff' => 'A não mostrar informação de direção',
			'settings.logging.showReverseBearing.title' => 'Mostrar também direção inversa',
			'settings.logging.showReverseBearing.descriptionOn' => 'A mostrar também a direção a partir da estação, como "45° / 225°"',
			'settings.logging.showReverseBearing.descriptionOff' => 'A mostrar apenas a direção para a estação',
			'settings.logging.swapLoggingFields.title' => 'Trocar a ordem dos campos de registo',
			'settings.logging.swapLoggingFields.oursFirst' => 'Os nossos primeiro',
			'settings.logging.swapLoggingFields.theirsFirst' => 'Os deles primeiro',
			'settings.logging.swapLoggingFields.byStyle' => 'Conforme Run / S&P',
			'settings.logging.swapLoggingFieldsDescription.oursFirst' => 'A mostrar sempre os nossos campos primeiro',
			'settings.logging.swapLoggingFieldsDescription.theirsFirst' => 'A mostrar sempre os campos deles primeiro',
			'settings.logging.swapLoggingFieldsDescription.byStyle' => 'Os campos deles primeiro quando procura e responde (S&P)',
			'settings.logging.trackOpStyle.title' => 'Acompanhar os estilos de operação run / S&P',
			'settings.logging.trackOpStyle.never' => 'Nunca',
			'settings.logging.trackOpStyle.keyer' => 'Ao usar um Keyer',
			'settings.logging.trackOpStyle.always' => 'Sempre',
			'settings.logging.trackOpStyleDescription.never' => 'A não acompanhar se chama CQ (run) ou procura e responde (S&P)',
			'settings.logging.trackOpStyleDescription.keyer' => 'A acompanhar assim que envia uma mensagem com o keyer, ou escolhe Run ou S&P, numa operação',
			'settings.logging.trackOpStyleDescription.always' => 'A acompanhar se chama CQ (run) ou procura e responde (S&P), e a registá-lo em cada contacto',
			'settings.logging.alwaysShowStyle.title' => 'Mostrar sempre o indicador Run/S&P',
			'settings.logging.alwaysShowStyle.descriptionOn' => 'A mostrar em run ou em S&P',
			'settings.logging.alwaysShowStyle.descriptionOff' => 'A mostrar apenas em run',
			'settings.logging.autoAdvanceFields.title' => 'Avançar Campos Automaticamente',
			'settings.logging.autoAdvanceFields.description' => 'Avançar automaticamente quando o valor completo é inserido, apenas em alguns campos (marcados com *)',
			'settings.logging.defaultReport.title' => 'Relatório predefinido — Fonia',
			'settings.logging.defaultReport.description' => 'Usado quando Enviado ou Recebido fica vazio em SSB, FM ou AM',
			'settings.logging.defaultReportCW.title' => 'Relatório predefinido — CW e dados',
			'settings.logging.defaultReportCW.description' => 'Usado quando Enviado ou Recebido fica vazio em CW, RTTY e outros modos de dados',
			'settings.logging.invalidReport' => ({required Object example}) => 'Não é um relatório completo: indique-o em dígitos, como ${example}',
			'settings.logging.defaultReportFT8.title' => 'Relatório predefinido — FT8 e modos de sinais fracos',
			'settings.logging.defaultReportFT8.description' => 'Usado quando Enviado ou Recebido fica vazio em FT8, FT4, JS8, Q65 e nos modos JT',
			'settings.logging.numbersRow.title' => 'Linha de Números',
			'settings.logging.numbersRow.description' => 'Mostrar uma linha de teclas numéricas por cima do teclado durante o registo',
			'settings.logging.numbersRowExtra.title' => 'Tecla de barra e ponto',
			'settings.logging.numbersRowExtra.description' => 'Adiciona uma tecla contextual: “/” para indicativos, “.” para números',
			'settings.logging.numbersRowVibrate.title' => 'Vibrar ao pressionar teclas',
			'settings.logging.numbersRowVibrate.description' => 'Resposta tátil ao tocar numa tecla numérica',
			'settings.logging.bands' => 'Bandas Preferidas',
			'settings.logging.modes' => 'Modos Preferidos',
			'settings.catServer.title' => 'Servidor CAT',
			'settings.catServer.description' => 'Permitir que outras apps (WSJT-X, programas de registo, etc.) controlem o rádio através do Ham2K Power Logger.',
			'settings.catServer.protocol' => 'Protocolo',
			'settings.catServer.protocolOpts.off' => 'Desativado',
			'settings.catServer.protocolOpts.rigctld' => 'Hamlib rigctld',
			'settings.catServer.protocolOpts.flrig' => 'flrig',
			'settings.catServer.protocolOpts.hrd' => 'Ham Radio Deluxe®',
			'settings.catServer.protocolOpts.n3fjp' => 'N3FJP',
			'settings.catServer.port' => 'Porta',
			'settings.catServer.openAccess' => 'Acesso aberto',
			'settings.catServer.openAccessOn' => 'Qualquer computador na rede local pode ligar-se.',
			'settings.catServer.openAccessOff' => 'Só as apps neste computador se podem ligar.',
			'settings.catServer.allowTransmit' => 'Permitir que as apps transmitam',
			'settings.catServer.allowTransmitOn' => ({required Object minutes}) => 'As apps podem acionar o PTT do rádio, até ${minutes} minutos de cada vez.',
			'settings.catServer.allowTransmitOnNetwork' => ({required Object minutes}) => 'As apps em qualquer computador na rede local podem acionar o PTT do rádio, até ${minutes} minutos de cada vez.',
			'settings.catServer.allowTransmitOff' => 'As apps não podem acionar o PTT do rádio. Use VOX ou a configuração de PTT própria delas.',
			'settings.catServer.allowTransmitUnsupported' => 'Não é possível acionar o PTT do rádio do VFO Principal a partir do Ham2K Power Logger, por isso as apps não podem transmitir através dele.',
			'settings.catServer.off' => 'Desativado.',
			'settings.catServer.starting' => ({required Object protocol}) => '${protocol}, a iniciar…',
			'settings.catServer.listening' => ({required Object protocol, required Object port, required Object clients}) => '${protocol} na porta ${port}. Clientes ligados: ${clients}.',
			'settings.catServer.listeningNoRadio' => ({required Object protocol, required Object port}) => '${protocol} na porta ${port}, mas não há nenhum rádio do VFO Principal ligado.',
			'settings.catServer.failed' => ({required Object protocol, required Object port, required Object error}) => '${protocol} não consegue escutar na porta ${port}: ${error}',
			'settings.catServer.portInUse' => ({required Object protocol, required Object port}) => '${protocol} não consegue escutar na porta ${port}: outro programa está a usá-la, muitas vezes o próprio ${protocol}. Feche esse programa ou escolha outra porta.',
			'settings.catServer.portDenied' => ({required Object protocol, required Object port}) => '${protocol} não consegue escutar na porta ${port}: este computador não o permite. Escolha uma porta acima de 1024.',
			'settings.catServer.stopped' => ({required Object protocol, required Object port}) => '${protocol} deixou de escutar na porta ${port}. A tentar novamente…',
			'settings.cluster.title' => 'Cluster DX',
			'settings.cluster.description' => 'O servidor onde as extensões publicam e leem spots, com sessão iniciada como o operador.',
			'settings.cluster.connect' => 'Ligar ao cluster',
			'settings.cluster.connectOn' => 'As extensões ligam-se ao cluster quando precisam',
			'settings.cluster.connectOff' => 'Nada se liga ao cluster',
			'settings.cluster.nodeFilters' => 'Definir filtros no cluster',
			'settings.cluster.nodeFiltersOn' => 'As extensões restringem o que o cluster lhe envia, também para os seus outros programas de cluster',
			'settings.cluster.nodeFiltersOff' => 'O cluster envia tudo o que os filtros dele para o seu indicativo deixarem passar',
			'settings.cluster.console' => 'Mostrar Consola',
			'settings.cluster.consoleDescription' => 'O que o cluster envia, e um lugar para teclar comandos',
			'settings.cluster.consoleTitle' => 'Consola do Cluster',
			'settings.cluster.consoleConnect' => 'Ligar',
			'settings.cluster.consoleDisconnect' => 'Desligar',
			'settings.cluster.consoleCommand' => 'Comando',
			'settings.cluster.consoleEmpty' => 'Ainda nada. Ligue-se, ou espere que uma extensão use o cluster.',
			'settings.cluster.consoleRetry' => ({required Object command}) => 'A enviar novamente: ${command}',
			'settings.cluster.consoleGaveUp' => ({required Object command, required Object reason}) => 'Não enviado: ${command} (${reason})',
			'settings.cluster.server' => 'Servidor do Cluster',
			'settings.cluster.selectServer' => 'Selecionar Servidor',
			'settings.cluster.serverOther' => 'Outro',
			'settings.cluster.serverOtherIncomplete' => ({required Object node}) => 'Ainda não inseriu nenhum servidor, por isso os spots vão para ${node}',
			'settings.cluster.customHost' => 'Servidor',
			_ => null,
		} ?? switch (path) {
			'settings.cluster.customPort' => 'Porta',
			'settings.cluster.password' => 'Palavra-passe',
			'settings.cluster.passwordDescription' => 'Só se for necessária',
			'settings.cluster.passwordStored' => ({required Object node}) => 'Palavra-passe guardada para ${node}',
			'settings.cluster.scrollback' => 'Linhas mantidas',
			'settings.cluster.scrollbackOpt' => ({required Object count}) => '${count} linhas',
			'settings.cluster.connection' => 'Ligação',
			'settings.cluster.statusIdle' => 'Não ligado. Liga-se quando uma extensão precisar. Toque para testar.',
			'settings.cluster.statusConnecting' => ({required Object node}) => 'A ligar a ${node}…',
			'settings.cluster.statusConnected' => ({required Object node, required Object call}) => 'Ligado a ${node} como ${call}.',
			'settings.cluster.statusFailed' => ({required Object node, required Object reason}) => 'Não foi possível ligar a ${node}: ${reason}',
			'settings.cluster.statusUnsupported' => 'Não disponível na versão web.',
			'settings.cluster.statusOff' => 'Desativado. Ative Ligar ao cluster para o usar.',
			'settings.cluster.errors.noCall' => 'sem indicativo de operador para fazer login',
			'settings.cluster.errors.connectFailed' => 'não foi possível contactar o nó',
			'settings.cluster.errors.needsPassword' => 'o nó pede uma palavra-passe e não há nenhuma guardada',
			'settings.cluster.errors.loginFailed' => 'o nó não aceitou o login',
			'settings.cluster.errors.disconnected' => 'o nó fechou a ligação',
			'settings.cluster.errors.timeout' => 'o nó não respondeu',
			'settings.cluster.errors.off' => 'Ligar ao cluster está desativado',
			'settings.spotting.title' => 'Spotting',
			'settings.spotting.respotInterval' => 'Re-spot automático a cada',
			'settings.spotting.minutes' => ({required Object minutes}) => '${minutes} min',
			'settings.spotting.autoRespotByDefault' => 'Re-spot automático por predefinição',
			'settings.spotting.autoRespotByDefaultOn' => 'A ativar o re-spot automático depois de qualquer spot publicado',
			'settings.spotting.autoRespotByDefaultOff' => 'A exigir uma ação do utilizador para ativar o re-spot automático',
			'settings.spotting.pulseBeforeRespot' => 'Pulsar antes de cada re-spot automático',
			'settings.spotting.pulseBeforeRespotOn' => ({required Object seconds}) => 'O indicador de Spotting pulsa a azul durante os ${seconds} segundos antes de cada re-spot',
			'settings.spotting.pulseBeforeRespotOff' => 'Sem pulsar antes de um re-spot automático',
			'settings.spotting.localSpots' => 'Ativar spots locais',
			'settings.spotting.localSpotsDescription' => 'Guardar na lista de spots os indicativos que ouve',
			'settings.spotting.destinations' => 'Destinos',
			'settings.spotting.destinationAll' => 'Todos os spots',
			'settings.spotting.destinationQrvQrt' => 'Apenas QRV e QRT',
			'settings.spotting.destinationExceptAuto' => 'Todos exceto re-spots automáticos',
			'settings.spotting.destinationNone' => 'Não enviar spots',
			'settings.radio.title' => 'Controlo CAT',
			'settings.radio.loggingAndCat' => 'Registo e CAT',
			'settings.radio.tuningSection' => 'Sintonia',
			'settings.radio.keyerSection' => 'Keyer',
			'settings.radio.servicesSection' => 'Serviços',
			'settings.radio.stationConfigurationSection' => 'Configuração da Estação',
			'settings.radio.moreSettings' => 'Mais configurações da estação',
			'settings.radio.units.ms' => 'ms',
			'settings.radio.units.kHz' => 'kHz',
			'settings.radio.units.kHzPerSecond' => 'kHz/s',
			'settings.radio.units.hz' => 'Hz',
			'settings.radio.pttKey.title' => 'Controlar o PTT com o Teclado',
			'settings.radio.pttKey.modes.off' => 'Não',
			'settings.radio.pttKey.modes.toggle' => 'Alternar',
			'settings.radio.pttKey.modes.hold' => 'Manter pressionada',
			'settings.radio.pttKey.descriptions.off' => 'O teclado não aciona o PTT do rádio.',
			'settings.radio.pttKey.descriptions.toggle' => 'Nos modos de fonia, a tecla PTT aciona o PTT do rádio e pressioná-la novamente liberta-o. O PTT é libertado automaticamente ao fim de um minuto.',
			'settings.radio.pttKey.descriptions.hold' => 'Nos modos de fonia, o rádio transmite enquanto a tecla PTT estiver pressionada, durante um minuto no máximo.',
			'settings.radio.pttKey.key' => 'Tecla PTT',
			'settings.radio.pttKey.pill' => 'TX',
			'settings.radio.pttKey.transmitting' => 'A transmitir',
			'settings.radio.smartVfoSnap.title' => 'Arredondamento Inteligente do VFO',
			'settings.radio.smartVfoSnap.descriptionOn' => 'Depois de parar de rodar o VFO, a arredondar a frequência para um passo sensato. Só nos modos de voz.',
			'settings.radio.smartVfoSnap.descriptionOff' => 'A manter a frequência exatamente onde a sintonizou.',
			'settings.radio.snapDebounce.title' => 'Arredondamento: Tempo de espera',
			'settings.radio.snapDebounce.description' => 'Quanto tempo o VFO tem de estar parado antes de a frequência ser arredondada. Mais curto parece imediato; mais longo dá margem a um movimento lento.',
			'settings.radio.snapLongMove.title' => 'Arredondamento: Movimento longo',
			'settings.radio.snapLongMove.description' => 'Mova pelo menos esta distância e a frequência é arredondada para um kHz inteiro, por mais devagar que tenha terminado.',
			'settings.radio.snapMinMove.title' => 'Arredondamento: Movimento mínimo',
			'settings.radio.snapMinMove.description' => 'Mova menos do que isto e a frequência não é arredondada, para não interferir na sintonia fina.',
			'settings.radio.snapMinSpeed.title' => 'Arredondamento: Movimento mais lento',
			'settings.radio.snapMinSpeed.description' => 'Rode o VFO mais devagar do que isto e a frequência não é arredondada, a menos que tenha sido um movimento longo.',
			'settings.radio.enterSends.pillOff' => 'Sem ESM',
			'settings.radio.enterSends.pillRun' => 'ESM Run',
			'settings.radio.enterSends.pillSp' => 'ESM S&P',
			'settings.radio.enterSends.field' => 'Enter envia mensagens',
			'settings.radio.enterSends.off' => 'Desativado',
			'settings.radio.enterSends.run' => 'Run',
			'settings.radio.enterSends.sp' => 'S&P',
			'settings.radio.enterSends.semantics' => ({required Object state}) => 'Enter Envia Mensagens: ${state}. Toque para alterar.',
			'settings.radio.keyerSpeed.title' => 'Velocidade do keyer',
			'settings.radio.keyerSpeed.unit' => 'WPM',
			'settings.radio.keyerSpeed.pill' => ({required Object wpm}) => '${wpm} wpm',
			'settings.radio.cwMessages.title' => 'Mensagens do Keyer de CW',
			'settings.radio.cwMessages.notSupported' => 'O rádio atual não suporta manipulação de CW',
			'settings.radio.cwMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.cwMessages.messageTitle' => ({required Object n}) => 'Mensagem ${n}',
			'settings.radio.cwMessages.labelField' => 'Etiqueta',
			'settings.radio.cwMessages.labelKey' => ({required Object n}) => 'Etiqueta de F${n}',
			'settings.radio.cwMessages.details' => 'Detalhes',
			'settings.radio.cwMessages.empty' => '(vazia)',
			'settings.radio.cwMessages.sets' => 'Conjunto de Mensagens',
			'settings.radio.cwMessages.setDefault' => 'Predefinido',
			'settings.radio.cwMessages.setPota' => 'POTA',
			'settings.radio.cwMessages.setEsm' => 'Mensagens ESM',
			'settings.radio.cwMessages.setSaved' => 'As Minhas Mensagens',
			'settings.radio.cwMessages.setsTitle' => 'Conjuntos de Mensagens de CW',
			'settings.radio.cwMessages.manageSets' => 'Gerir Conjuntos de CW…',
			'settings.radio.cwMessages.fileLabel' => 'Conjunto de mensagens de CW do Ham2K',
			'settings.radio.cwMessages.fileStem' => 'Mensagens de CW',
			'settings.radio.cwMessages.repeat' => 'Repetir Mensagem 1',
			'settings.radio.cwMessages.repeatShort' => 'Repetir M1',
			'settings.radio.cwMessages.cooldown' => 'Intervalo antes de repetir',
			'settings.radio.cwMessages.cooldownSeconds' => ({required Object n}) => '${n} segundos',
			'settings.radio.cwMessages.repeatWait' => 'A repetir',
			'settings.radio.cwMessages.keyboard' => 'Teclar para enviar',
			'settings.radio.cwMessages.keyboardField' => 'Teclar para enviar',
			'settings.radio.cwMessages.help' => 'Ajuda',
			'settings.radio.cwMessages.helpTitle' => 'Escrever Mensagens de CW',
			'settings.radio.cwMessages.helpIntro' => 'As mensagens podem usar modelos com os seguintes valores:',
			'settings.radio.cwMessages.helpOpCall' => 'O seu indicativo',
			'settings.radio.cwMessages.helpQsoCall' => 'O indicativo deles — numa pilha //, o indicativo que será registado',
			'settings.radio.cwMessages.helpQsoFullCall' => 'O indicativo deles, se houver um indicativo válido; em branco para um parcial',
			'settings.radio.cwMessages.helpQsoPartial' => 'Um indicativo parcial; em branco se houver um indicativo completo válido',
			'settings.radio.cwMessages.helpQsoNextCall' => 'Numa pilha //, o indicativo que será selecionado para registar a seguir, se houver um indicativo completo válido',
			'settings.radio.cwMessages.helpQsoNextPartial' => 'Numa pilha //, o parcial seguinte depois de registar o contacto atual',
			'settings.radio.cwMessages.helpQsoName' => 'O nome próprio deles, tal como foi teclado ou, se não, o da consulta',
			'settings.radio.cwMessages.helpQsoState' => 'O estado deles, tal como foi teclado ou, se não, o da consulta',
			'settings.radio.cwMessages.helpKeyerMsg' => 'A mensagem 1 tal como seria enviada, dentro de outra mensagem. Válido para as mensagens 1 a 8',
			'settings.radio.cwMessages.helpQsoRst' => 'O relatório que está a enviar',
			'settings.radio.cwMessages.helpQsoSerial' => 'O seu número de série, num concurso que o envie',
			'settings.radio.cwMessages.helpPad' => 'Preenche com zeros até esse número de dígitos: 7 é enviado como 007',
			'settings.radio.cwMessages.helpCut' => 'Números abreviados, T para 0 e N para 9: 599 é enviado como 5NN',
			'settings.radio.cwMessages.helpCutDigits' => 'Escolhe os dígitos a abreviar, entre aspas — 0 é T, 1 é A, 5 é E, 9 é N',
			'settings.radio.cwMessages.helpFullExample' => 'Exemplo completo:',
			'settings.radio.cwMessages.helpExample' => 'Envia W1AW 5NN TT7',
			'settings.radio.cwMessages.helpEsmIntro' => 'Com Enter Envia Mensagens ativado, o Enter envia as mensagens pela respetiva tecla de função, como faz o N1MM. O conjunto Mensagens ESM começa com estas:',
			'settings.radio.cwMessages.helpEsmCq' => 'Em run, Enter com o campo do indicativo vazio chama CQ',
			'settings.radio.cwMessages.helpEsmExchange' => 'A sua troca: depois do indicativo deles em run, depois de eles responderem em S&P',
			'settings.radio.cwMessages.helpEsmThanks' => 'Agradecimento, depois de o contacto ser registado: qso é o contacto tal como foi registado, next o que vem a seguir',
			'settings.radio.cwMessages.helpEsmMyCall' => 'Em S&P, o seu indicativo para a estação a que está a responder',
			'settings.radio.cwMessages.helpEsmHisCall' => 'Em run, o indicativo deles antes da sua troca',
			'settings.radio.cwMessages.helpEsmAgain' => 'Pede repetição quando nada da troca deles foi copiado',
			'settings.radio.cwMessages.helpEsmStackThanks' => 'F3 sugerido para pilhas //: agradece, depois chama a próxima estação da pilha e envia a sua troca, ou pergunta por um parcial (TU KR?); sem mais nada na pilha, apenas TU',
			'settings.radio.keyerControl.label' => 'Keyer',
			'settings.radio.keyerControl.cw' => 'WPM',
			'settings.radio.keyerControl.cwSpeed' => ({required Object wpm}) => '${wpm} WPM',
			'settings.radio.keyerControl.voice' => 'Voz',
			'settings.radio.voiceMessages.title' => 'Mensagens do Keyer de Fonia',
			'settings.radio.voiceMessages.notSupported' => 'O rádio atual não suporta mensagens de fonia',
			'settings.radio.voiceMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.voiceMessages.message' => ({required Object n}) => 'Mensagem ${n}',
			'settings.radio.voiceMessages.messageTitle' => ({required Object n}) => 'Memória de voz ${n}',
			'settings.radio.voiceMessages.labelField' => 'Etiqueta',
			'settings.radio.voiceMessages.labelKey' => ({required Object n}) => 'Etiqueta da memória de voz ${n}',
			'settings.radio.voiceMessages.durationSeconds' => ({required Object n}) => '${n} s',
			'settings.radio.voiceMessages.emptyOnRadio' => 'Vazia',
			'settings.radio.voiceMessages.notMeasured' => 'Duração desconhecida',
			'settings.radio.voiceMessages.recordButton' => 'Gravar',
			'settings.radio.voiceMessages.stopButton' => 'Parar',
			'settings.radio.voiceMessages.repeat' => 'Repetir Mensagem 1',
			'settings.radio.voiceMessages.recordHelpTitle' => ({required Object model}) => 'Notas sobre o ${model}:',
			'settings.radio.voiceMessages.namedOnDevice' => ({required Object device}) => 'Estas memórias estão no rádio de ${device}. Os seus nomes e durações pertencem a esse dispositivo.',
			'settings.radio.voiceMessages.namedOnRadio' => 'Guardado no rádio, onde os seus outros clientes também o veem.',
			'settings.radio.voiceMessages.recordHelpYaesuDvs' => 'Aguarde pelo indicador [REC] no rádio, depois mantenha o botão PTT pressionado e grave a sua mensagem. Termine-a pressionando o botão PARAR aqui na app antes de soltar o PTT, para evitar cliques indesejados.',
			'settings.radio.voiceMessages.recordHelpFt891' => 'Aguarde até o indicador [REC] piscar pelo menos quatro vezes, depois mantenha o botão PTT pressionado e grave a sua mensagem. Termine-a pressionando o botão PARAR aqui na app antes de soltar o PTT, para evitar cliques indesejados.',
			'settings.radio.voiceMessages.recordHelpK3' => 'Ajuste o ganho MIC para 5 barras de ALC nos picos de voz. Toque em REC (nunca em PTT), depois em M1–M4, fale e toque em REC para parar. Mantenha REC pressionado para alternar entre os dois bancos do rádio.',
			'settings.radio.voiceMessages.pill' => 'Voz',
			'settings.radio.voiceMessages.play' => ({required Object n}) => 'Reproduzir memória ${n}',
			'settings.radio.voiceMessages.stop' => 'Parar',
			'settings.radio.voiceMessages.record' => ({required Object n}) => 'Gravar memória ${n}',
			'settings.radio.voiceMessages.stopRecording' => 'Parar gravação',
			'settings.radio.voiceMessages.playing' => 'A reproduzir…',
			'settings.radio.voiceMessages.recording' => 'A gravar…',
			'settings.radio.voiceMessages.recordingMemory' => ({required Object label}) => 'A gravar ${label}',
			'settings.radio.voiceMessages.doubtful' => 'O rádio reproduziu-a? Indicou de imediato que estava inativo.',
			'settings.radio.voiceMessages.recordOnRadio' => 'Tem de gravar as memórias no próprio rádio.',
			'settings.radio.voiceMessages.sets' => 'Conjunto de Mensagens',
			'settings.radio.voiceMessages.soundFilesSet' => 'Ficheiros de som neste computador',
			'settings.radio.voiceMessages.openFileButton' => 'Abrir Ficheiro',
			'settings.radio.voiceMessages.deleteSetConfirm' => ({required Object name}) => 'Eliminar ${name} e as suas gravações? Isto não pode ser desfeito.',
			'settings.radio.voiceMessages.setsTitle' => 'Conjuntos de Mensagens de Voz',
			'settings.radio.voiceMessages.manageSets' => 'Gerir Conjuntos de Voz…',
			'settings.radio.voiceMessages.fileLabel' => 'Conjunto de mensagens de voz do Ham2K',
			'settings.radio.voiceMessages.fileStem' => 'Mensagens de Voz',
			'settings.radio.voiceMessages.output' => 'Enviar áudio para',
			'settings.radio.voiceMessages.outputFor' => ({required Object radio}) => 'Enviar áudio do Rádio ${radio} para',
			'settings.radio.voiceMessages.input' => 'Gravar de',
			'settings.radio.voiceMessages.outputRadio' => 'Enviar para o rádio pela rede',
			'settings.radio.voiceMessages.inputDefault' => 'Predefinição do sistema',
			'settings.radio.voiceMessages.pickDevice' => 'Escolha um dispositivo de som',
			'settings.radio.voiceMessages.deviceMissing' => ({required Object name}) => '${name} (não ligado)',
			'settings.radio.voiceMessages.lead' => 'Atraso após acionar o PTT',
			'settings.radio.voiceMessages.tail' => 'Atraso antes de libertar o PTT',
			'settings.radio.voiceMessages.millis' => ({required Object n}) => '${n} ms',
			'settings.radio.voiceMessages.listenButton' => 'Escutar',
			'settings.radio.voiceMessages.notRecorded' => 'Não gravada',
			'settings.radio.voiceMessages.unplayable' => 'Não é possível reproduzir este ficheiro',
			'settings.radio.voiceMessages.problemNoOutput' => 'Escolha o dispositivo de som que alimenta o rádio antes de reproduzir uma mensagem.',
			'settings.radio.voiceMessages.problemOutputMissing' => 'O dispositivo de som que alimenta o rádio não está ligado.',
			'settings.radio.voiceMessages.problemInputMissing' => 'O dispositivo de gravação não está ligado.',
			'settings.radio.voiceMessages.problemDeviceFailed' => 'Não foi possível abrir o dispositivo de som.',
			'settings.radio.voiceMessages.problemNotRecorded' => 'Essa mensagem ainda não tem gravação.',
			'settings.radio.voiceMessages.problemRecordingSilent' => 'O dispositivo de gravação não captou nenhum som, por isso a mensagem ficou como estava. Verifique a entrada e se a app tem permissão para usar o microfone.',
			'settings.radio.voiceMessages.problemRadioAudioUnavailable' => 'O rádio não está a aceitar áudio da app neste momento. É necessária uma ligação de rede ao rádio.',
			'settings.radio.voiceMessages.problemSourceRefused' => 'O rádio não mudou o seu áudio de transmissão para a app, por isso a mensagem parou. Configure o rádio para transmitir o áudio da app.',
			'settings.radio.voiceMessages.problemCannotKey' => 'Não é possível acionar o PTT deste rádio por CAT, por isso o computador não consegue reproduzir mensagens através dele.',
			'settings.radio.voiceMessages.problemUnplayable' => 'O ficheiro dessa mensagem não é um ficheiro de som que a app consiga reproduzir. Use um ficheiro WAV, FLAC ou MP3, ou grave-a novamente.',
			'settings.radio.voiceMessages.problemRecordingFailed' => 'A gravação foi interrompida, por isso a mensagem ficou como estava. Verifique se o dispositivo de gravação continua ligado e se há espaço no disco.',
			'settings.radio.voiceMessages.problemFileFailed' => 'Não foi possível guardar a gravação no lugar da mensagem, por isso a mensagem ficou como estava.',
			'settings.radio.voiceMessages.problemWordsMissing' => ({required Object words}) => 'Essa mensagem precisa de palavras que ainda não gravou: ${words}.',
			'settings.radio.voiceMessages.problemTemplateFailed' => ({required Object error}) => 'O modelo dessa mensagem tem um problema: ${error}',
			'settings.radio.voiceMessages.problemNoOperation' => 'As mensagens ditas com as suas palavras são reproduzidas numa operação ou em Caça, onde há um contacto para quem as dizer.',
			'settings.radio.voiceMessages.problemNothingSaid' => 'Essa mensagem não diz nada para este contacto.',
			'settings.radio.voiceMessages.templateField' => 'Dizer com as minhas palavras',
			'settings.radio.voiceMessages.templateHelp' => 'Deixe vazio para reproduzir a gravação. Caso contrário, a mensagem é dita com as palavras que gravou, preenchidas para cada contacto, usando estes valores:',
			'settings.radio.voiceMessages.help' => 'Ajuda',
			'settings.radio.voiceMessages.helpTitle' => 'Dizer Mensagens com as Suas Palavras',
			'settings.radio.voiceMessages.helpFullExample' => 'Uma mensagem completa:',
			'settings.radio.voiceMessages.helpExample' => 'O indicativo deles, o relatório deles e a sua gravação de “QSL?”',
			'settings.radio.voiceMessages.playOnRadio' => 'Reproduzir no Rádio',
			'settings.radio.voiceMessages.templateHelpCall' => 'O indicativo deles',
			'settings.radio.voiceMessages.templateHelpReport' => 'O relatório que lhes dá',
			'settings.radio.voiceMessages.templateHelpMessage' => 'A gravação da Mensagem 2, reproduzida tal como foi gravada',
			'settings.radio.voiceMessages.voiced' => 'Dita com as suas palavras',
			'settings.radio.voiceMessages.willSay' => ({required Object words}) => 'Diz: ${words}',
			'settings.radio.voiceMessages.willSayMissing' => ({required Object words}) => 'Ainda não gravadas: ${words}',
			'settings.radio.voiceMessages.previewNoOperation' => 'Abra uma operação para ver o que será dito.',
			'settings.radio.voiceMessages.wordsDescription' => 'Use a sua própria voz para indicativos, números e mais.',
			'settings.radio.voiceWords.title' => 'Gravações de Palavras',
			'settings.radio.voiceWords.callField' => 'Palavras para o operador',
			'settings.radio.voiceWords.intro' => 'Grave cada palavra ou número três vezes, de seguida e depressa, tal como os diz num indicativo. As frases mais longas gravam-se apenas uma vez. Grave outra leitura, até cinco, e as mensagens misturam-nas, para que nunca soem iguais duas vezes.',
			'settings.radio.voiceWords.recordAnother' => 'Gravar Outra',
			'settings.radio.voiceWords.reading' => ({required Object n}) => 'Gravação ${n}',
			'settings.radio.voiceWords.takeOpening' => ({required Object n}) => 'Repetição inicial ${n}',
			'settings.radio.voiceWords.takeMiddle' => ({required Object n}) => 'Repetição do meio ${n}',
			'settings.radio.voiceWords.takeClosing' => ({required Object n}) => 'Repetição final ${n}',
			'settings.radio.voiceWords.deleteReading' => 'Eliminar gravação',
			'settings.radio.voiceWords.deleteReadingTitle' => ({required Object word}) => 'Eliminar esta gravação de “${word}”?',
			'settings.radio.voiceWords.recordAll' => 'Gravar Tudo',
			'settings.radio.voiceWords.deleteAll' => 'Eliminar Tudo',
			'settings.radio.voiceWords.deleteAllTitle' => ({required Object call}) => 'Eliminar todas as gravações de ${call}?',
			'settings.radio.voiceWords.recordAllIntro' => 'Leia cada uma como o faria no ar e depois pare. Cada palavra que disse é reproduzida separadamente: aceite-a e passe à seguinte, ou grave-a novamente.',
			'settings.radio.voiceWords.recordAllSet' => ({required Object n, required Object missing, required Object total}) => 'Conjunto ${n}: ${missing} de ${total} ainda por gravar',
			'settings.radio.voiceWords.recordAllDone' => 'Todas as palavras têm as cinco gravações de cada repetição.',
			'settings.radio.voiceWords.reRecord' => 'Regravar (Retrocesso)',
			'settings.radio.voiceWords.acceptNext' => 'Seguinte (Espaço)',
			'settings.radio.voiceWords.recordSpace' => 'Gravar (Espaço)',
			'settings.radio.voiceWords.stopSpace' => 'Parar (Espaço)',
			'settings.radio.voiceWords.skip' => 'Saltar',
			'settings.radio.voiceWords.splitWordCount' => 'Não foi possível encontrar todas as palavras. Leia novamente, com um pouco mais de clareza.',
			'settings.radio.voiceWords.recordingOne' => ({required Object word}) => 'Diga “${word} ${word} ${word}” e depois pressione Parar.',
			'settings.radio.voiceWords.recordingOnce' => ({required Object words}) => 'Diga “${words}” e depois pressione Parar.',
			'settings.radio.voiceWords.notRecorded' => 'Não gravada',
			'settings.radio.voiceWords.addPhrase' => 'Adicionar Frase',
			'settings.radio.voiceWords.phraseField' => 'Frase, tal como a escreve numa mensagem',
			'settings.radio.voiceWords.deletePhrase' => 'Eliminar frase',
			'settings.radio.voiceWords.tryField' => 'Experimente dizer',
			'settings.radio.voiceWords.pauseLetters' => 'Pausa entre letras',
			'settings.radio.voiceWords.pauseWords' => 'Pausa entre palavras',
			'settings.radio.voiceWords.pauseValue' => ({required Object ms}) => '${ms} ms',
			'settings.radio.voiceWords.speed' => 'Velocidade',
			'settings.radio.voiceWords.speedValue' => ({required Object speed}) => '${speed}×',
			'settings.radio.voiceWords.advancedSettings' => 'Configurações Avançadas',
			'settings.radio.voiceWords.splitSilent' => 'A gravação está em silêncio.',
			'settings.radio.voiceWords.splitNotThreeTakes' => 'Não foi possível encontrar três repetições. Diga a palavra três vezes, de seguida, e tente novamente.',
			'settings.radio.voiceWords.splitLineCount' => 'Não foi possível encontrar todas as palavras na leitura. Leia cada uma três vezes, com uma pausa para respirar entre palavras.',
			'settings.radio.voiceWords.splitLinesTooClose' => 'Não foi possível distinguir as palavras. Faça uma pausa mais longa para respirar entre palavras.',
			'settings.radio.avoidZeroBeat.title' => 'Evitar Batimento Zero nos Spots',
			'settings.radio.avoidZeroBeat.descriptionOn' => 'Com um rádio ligado, a sintonizar alguns Hz ao lado de um spot de CW, para que nem todos os que lhe respondem chamem na mesma nota.',
			'settings.radio.avoidZeroBeat.descriptionOff' => 'A sintonizar exatamente na frequência do spot.',
			'settings.radio.zeroBeatRange.title' => 'Batimento Zero: Margem de desvio',
			'settings.radio.zeroBeatRange.description' => 'A que distância da frequência do spot ficar, para qualquer um dos lados. O desvio nunca fica perto de zero — isso seria outra vez um batimento zero.',
			'settings.help.title' => 'Ajuda e Recursos',
			'settings.help.description' => 'Comunidade e apoio',
			'settings.help.forums' => 'Fóruns do Ham2K',
			'settings.help.forumsDescription' => 'Encontre ajuda, dê feedback, discuta ideias…',
			'settings.help.chat' => 'Chat do Ham2K',
			'settings.help.chatDescription' => 'O servidor Discord para a nossa comunidade online',
			'settings.help.youtube' => 'YouTube do Ham2K',
			'settings.help.youtubeDescription' => 'Vídeos e transmissões ao vivo',
			'settings.help.instagram' => 'Instagram do Ham2K',
			'settings.help.instagramDescription' => 'Porque nunca há fotos a mais…',
			'settings.help.bluesky' => 'BlueSky do Ham2K',
			'settings.help.blueskyDescription' => 'Siga-nos para notícias e atualizações',
			'settings.help.contact' => 'Contacte-nos',
			'settings.help.contactDescription' => 'help@ham2k.com — mas tente os Fóruns ou o Chat primeiro!',
			'settings.exports.title' => 'Exportações e Importações',
			'settings.exports.fileOptions' => 'Opções de Exportação de Ficheiros',
			'settings.exports.services' => 'Serviços',
			'settings.exports.serviceAccount' => ({required Object account, required Object identity}) => '${account}: ${identity}',
			'settings.assistants.title' => 'Assistentes',
			'settings.assistants.on' => 'A observar enquanto uma operação está aberta',
			'settings.assistants.off' => 'Desativado',
			'settings.assistants.connectedApps' => 'Apps Ligadas',
			'settings.assistants.connectedAppsHint' => 'As apps de agentes neste computador, como o Claude ou o Gemini, podem ligar-se ao Ham2K Power Logger através do comando halo-mcp, com a sua aprovação.',
			'settings.assistants.setupCommand' => 'O comando halo-mcp',
			'settings.assistants.setupClaudeCode' => 'Adicionar ao Claude Code',
			'settings.assistants.setupOtherApps' => 'Adicionar a outra app de agentes',
			'settings.assistants.setupOtherAppsDescription' => 'Copia a entrada mcpServers que o Claude Desktop, o Cursor, o Gemini CLI e outros leem',
			'settings.assistants.setupCopied' => 'Copiado para a área de transferência',
			'settings.assistants.setupNoCommand' => 'Esta build do Ham2K Power Logger não inclui o comando halo-mcp.',
			'settings.assistants.setupMoveApp' => 'O Ham2K Power Logger está a ser executado a partir de uma localização temporária. Mova-o para a pasta Aplicações e abra-o a partir daí para configurar uma app de agentes.',
			'settings.assistants.connectedAppsPortInUse' => ({required Object port}) => 'Outro programa está a usar a porta ${port}, ou o sistema reserva-a, por isso as apps de agentes não se conseguem ligar.',
			'settings.assistants.connectedAppsCannotListen' => ({required Object port}) => 'O Ham2K Power Logger não conseguiu escutar na porta ${port}, por isso as apps de agentes não se conseguem ligar. Continua a tentar.',
			'settings.assistants.appWatch' => 'Apenas observar',
			'settings.assistants.appChange' => 'Observar e fazer alterações',
			'settings.assistants.appRemove' => 'Remover',
			'settings.assistants.appConnected' => ({required Object access}) => '${access} · ligada agora',
			'settings.assistants.appLauncher' => ({required Object name, required Object launcher}) => '${name}, iniciada por ${launcher}',
			'settings.agentLink.title' => ({required Object name}) => 'Permitir ${name}?',
			'settings.agentLink.body' => ({required Object name}) => '${name} está a pedir para usar o Ham2K Power Logger.',
			'settings.agentLink.bodyLauncher' => ({required Object name, required Object launcher}) => '${name}, iniciada por ${launcher}, está a pedir para usar o Ham2K Power Logger.',
			'settings.agentLink.watch' => 'Observar',
			'settings.agentLink.watchDetail' => 'Ler as suas operações e os respetivos QSOs, os spots, o rádio e o seu equipamento, observar o que faz enquanto regista e mostrar mensagens.',
			'settings.agentLink.change' => 'Fazer alterações',
			'settings.agentLink.changeDetail' => 'Preencher o QSO, marcar spots, controlar o rádio e o equipamento e alterar configurações e esquemas.',
			'settings.agentLink.stoppedWaiting' => ({required Object name}) => '${name} deixou de esperar. Se a permitir, entra da próxima vez que se ligar.',
			'settings.agentLink.warning' => 'Permita apenas uma app que tenha sido iniciada por si. O nome é o que a própria app indica, e pode alterar ou remover o que ela pode fazer em Configurações, em Apps Ligadas.',
			'settings.agentLink.deny' => 'Não Permitir',
			'settings.agentLink.allow' => 'Permitir',
			'settings.extensionSections.activities' => 'Atividades',
			'settings.extensionSections.hunting' => 'Caça',
			'settings.extensionSections.contests' => 'Concursos',
			'settings.extensionSections.lookups' => 'Consultas',
			'settings.extensionSections.dashboard' => 'Dashboard',
			'settings.map.title' => 'Mapas',
			'settings.map.style.title' => 'Estilo do Mapa',
			'settings.map.showCallsigns.title' => 'Mostrar Indicativos',
			'settings.map.showCallsigns.description' => 'Cada contacto é uma etiqueta com o seu indicativo, na cor da sua banda',
			'settings.map.showGrayline.title' => 'Mostrar Linha Cinzenta',
			'settings.map.showGrayline.description' => 'Sombreia o lado noturno da Terra, com o crepúsculo em gradiente',
			'settings.map.movement.title' => 'Movimentos do Mapa',
			'settings.map.movement.zoomLine' => 'Zoom na linha do QSO atual',
			'settings.map.movement.zoomLocation' => 'Zoom na localização do QSO atual',
			'settings.map.movement.centerLine' => 'Centrar na linha do QSO atual',
			'settings.map.movement.centerLocation' => 'Centrar na localização do QSO atual',
			'settings.map.movement.none' => 'Não alterar a vista do mapa',
			'settings.map.framing.title' => 'Enquadramento do Mapa',
			'settings.map.framing.allQsos' => 'Enquadrar para mostrar todos os QSOs',
			'settings.map.framing.country' => 'Enquadrar o nosso país',
			'settings.map.framing.continent' => 'Enquadrar o nosso continente',
			'settings.map.framing.world' => 'Enquadrar o mundo inteiro',
			'settings.map.framing.none' => 'Não alterar a vista do mapa',
			'settings.map.styleOpts.automatic' => 'Automático',
			'settings.map.styleOpts.liberty' => 'Liberty',
			'settings.map.styleOpts.bright' => 'Bright',
			'settings.map.styleOpts.positron' => 'Positron',
			'settings.map.styleOpts.voyager' => 'Voyager',
			'settings.map.styleOpts.darkMatter' => 'Dark Matter',
			'settings.integrations.title' => 'Integrações',
			'settings.linkSenders.title' => 'Links de Outras Apps',
			'settings.linkSenders.unknownSender' => 'Quaisquer outras apps',
			'settings.linkSenders.allowed' => 'Permitido',
			'settings.linkSenders.denied' => 'Negado',
			'settings.linkSenders.remove' => 'Remover',
			'settings.privacy.title' => 'Privacidade',
			'settings.privacy.shareAppData.title' => 'Partilhar dados de uso da app',
			'settings.privacy.shareAppData.descriptionOn' => 'A ajudar-nos a melhorar a app partilhando dados de uso, configuração, falhas e desempenho',
			'settings.privacy.shareAppData.descriptionOff' => 'A manter privados os dados de uso da app.\nA equipa Ham2K não poderá detetar falhas ou outros problemas.',
			'settings.privacy.shareOpData.title' => 'Partilhar dados de operação',
			'settings.privacy.shareOpData.descriptionOn' => 'A partilhar alguns dados de operação publicamente e com outros utilizadores',
			'settings.privacy.shareOpData.descriptionOff' => 'A manter os dados de operação privados',
			'settings.privacy.privacyPolicy' => 'Política de Privacidade',
			'settings.privacy.termsOfService' => 'Termos de Serviço',
			'settings.operatorCall' => 'Indicativo do Operador',
			'settings.sync.title' => 'Sincronização na Nuvem',
			'settings.sync.moreSettings' => 'Mais configurações de sincronização',
			'settings.sync.enable' => 'Ativar Sincronização',
			'settings.sync.deviceKey' => 'Chave do Dispositivo',
			'settings.peers.title' => 'Outros Dispositivos',
			'settings.peers.enable' => 'Ligar a outros dispositivos',
			'settings.peers.enableDescription' => 'Permitir partilhar operações, registo, CAT e GPS com outros dispositivos através da rede local',
			'settings.peers.bleEnable' => 'Ligar por Bluetooth',
			'settings.peers.bleDescription' => 'Usar Bluetooth LE para ligar mesmo que não haja rede local',
			'settings.peers.thisDevice' => 'Este Dispositivo',
			'settings.peers.deviceName' => 'Nome',
			'settings.peers.deviceNameHint' => 'Como este dispositivo é visto pelos outros dispositivos',
			'settings.peers.pairedDevices' => 'Dispositivos Vinculados',
			'settings.peers.noPairedDevices' => 'Ainda não há dispositivos vinculados. Ative esta opção noutro dispositivo desta rede para os vincular.',
			'settings.peers.deviceListProblem' => ({required Object error}) => 'Não é possível ler os seus dispositivos vinculados: ${error}',
			'settings.peers.nearby' => 'Nas proximidades',
			'settings.peers.connected' => 'Ligado',
			'settings.peers.viaBluetooth' => 'por Bluetooth',
			'settings.peers.connecting' => 'A ligar…',
			'settings.peers.syncing' => 'A sincronizar…',
			'settings.peers.waitingForThem' => 'A aguardar o outro dispositivo',
			'settings.peers.notConnected' => 'Não ligado',
			'settings.peers.wantsToPair' => 'quer partilhar esta operação',
			'settings.peers.allow' => 'Permitir',
			'settings.peers.link' => 'Vincular',
			'settings.peers.reject' => 'Rejeitar',
			'settings.peers.forget' => 'Esquecer',
			'settings.peers.forgetTitle' => ({required Object name}) => 'Esquecer ${name}?',
			'settings.peers.forgetBody' => 'Deixará de sincronizar com este dispositivo. Pode voltar a permiti-lo mais tarde, e os contactos já registados são mantidos.',
			'settings.peers.pairTitle' => ({required Object name}) => 'Vincular com ${name}',
			'settings.peers.pairBody' => 'Este dispositivo está na sua rede local e quer ligar-se.',
			'settings.peers.pairBodyBle' => 'Este dispositivo está nas proximidades e quer ligar-se por Bluetooth LE.',
			'settings.peers.pairIdLabel' => 'ID do Dispositivo',
			'settings.peers.pairWarning' => 'Vincule apenas dispositivos que reconheça. Qualquer dispositivo nesta rede pode enviar um pedido.',
			'settings.peers.pairWarningBle' => 'Vincule apenas dispositivos que reconheça. Qualquer dispositivo nas proximidades pode enviar um pedido.',
			'settings.peers.problem' => ({required Object error}) => 'Não é possível aceder à rede local: ${error}',
			'settings.peers.bleProblem' => ({required Object error}) => 'Bluetooth: ${error}',
			'settings.peers.statusConnected' => ({required Object device}) => 'Ligado a ${device}',
			'settings.peers.statusLost' => ({required Object device}) => 'Ligação a ${device} perdida',
			'settings.peers.statusLeft' => ({required Object device}) => '${device} saiu',
			'settings.peers.contactsSkipped' => ({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Não foi possível guardar aqui 1 contacto de ${device}. Foi ignorado para que o resto do registo pudesse sincronizar.', other: 'Não foi possível guardar aqui ${formatted} contactos de ${device}. Foram ignorados para que o resto do registo pudesse sincronizar.', ), 
			'settings.peers.statusPerma' => ({required Object connected, required Object linked}) => 'Outros Dispositivos: ${connected} de ${linked} ligados',
			'settings.peers.screenEnable' => 'Partilhar ecrãs e janelas',
			'settings.peers.screenDescription' => 'Permitir que outros dispositivos mostrem ecrãs ou janelas deste computador',
			'settings.peers.screenSources' => 'Ecrãs e Janelas',
			'settings.peers.screenRefresh' => 'Atualizar a lista',
			'settings.peers.screenUnsupportedPlatform' => 'Este dispositivo não pode partilhar o seu ecrã. O macOS pode; qualquer dispositivo pode mostrar um ecrã partilhado por outro.',
			'settings.peers.screenUnsupportedVersion' => 'Partilhar um ecrã requer o macOS 12.3 ou posterior. Este dispositivo pode, ainda assim, mostrar um ecrã partilhado por outro.',
			'settings.peers.screenNeedsPermission' => 'O macOS precisa da sua permissão para gravar o ecrã antes de esta app poder partilhar um.',
			'settings.peers.screenGrantPermission' => 'Pedir permissão',
			'settings.peers.screenRelaunchAfterGranting' => 'Permita-o nas Definições do Sistema, em Privacidade e Segurança → Gravação de Ecrã, depois encerre e volte a abrir esta app — o macOS só informa uma app da alteração no arranque seguinte.',
			'settings.peers.screenProblem' => ({required Object error}) => 'Partilha de ecrã: ${error}',
			'settings.peers.screenChooseTitle' => 'Escolher o Que Partilhar',
			'settings.peers.screenChooseButton' => 'Escolher o que partilhar…',
			'settings.peers.screenTabScreens' => 'Ecrãs',
			'settings.peers.screenTabApps' => 'Apps',
			'settings.peers.screenTabWindows' => 'Janelas',
			'settings.peers.screenTabEmpty' => 'Não foi encontrado nada deste tipo.',
			'settings.peers.screenSharedSummaryNone' => 'Ainda não foi escolhido nada.',
			'settings.peers.screenThisDevice' => 'Este dispositivo',
			'settings.peers.screenSharedTo' => ({required Object devices}) => 'Mostrado em ${devices}',
			'settings.peers.screenSharedToNobody' => 'Não está a ser mostrado',
			'settings.peers.screenStopSharing' => ({required Object name}) => 'Deixar de partilhar ${name}',
			'settings.developerMode' => 'Modo de Desenvolvedor',
			'settings.supporter.isSupporter' => ({required Object call}) => '${call} é um Apoiante do Ham2K',
			'settings.supporter.couldBeSupporter' => ({required Object call}) => '${call} poderia ser um Apoiante do Ham2K',
			'settings.supporter.contribute' => 'Contribuir',
			'settings.supporter.badge' => ({required Object year}) => 'Emblema de Apoiante ${year}',
			'settings.syncPanel.subscription' => 'Subscrição',
			'settings.syncPanel.subscribe' => 'Subscrever',
			'settings.syncPanel.subscribeDescription' => 'O plano gratuito sincroniza os seus últimos 7 dias entre dois dispositivos, a velocidade limitada. Uma subscrição sincroniza todas as suas operações entre todos os seus dispositivos, à velocidade máxima.',
			'settings.syncPanel.subscribed' => 'Subscrito',
			'settings.syncPanel.subscribedDescription' => 'Obrigado por subscrever! Tudo é sincronizado à velocidade máxima entre todos os seus dispositivos. Toque para gerir.',
			'settings.syncPanel.purchasePending' => 'Conclua a compra no seu navegador. Aparecerá aqui quando estiver concluída.',
			'settings.syncPanel.subscriptionRefused' => ({required Object error}) => 'O servidor de sincronização não aceitou a subscrição: ${error}',
			'settings.syncPanel.purchaseUnavailable' => 'As compras ficam associadas à sua conta de sincronização, e não foi possível contactá-la. Tente novamente quando estiver online.',
			'settings.syncPanel.manageUnavailable' => 'Não é possível abrir agora a página de gestão da sua subscrição. Uma subscrição comprada num telemóvel é gerida na loja de apps desse telemóvel.',
			'settings.syncPanel.configuration' => 'Configuração da Sincronização',
			'settings.syncPanel.enableTitle' => 'Sincronizar com o Ham2K Log Filer',
			'settings.syncPanel.enabledDescription' => 'A fazer backup e a sincronizar o seu registo entre dispositivos',
			'settings.syncPanel.disabledDescription' => 'Desativado — a manter o registo apenas neste dispositivo',
			'settings.syncPanel.syncing' => 'A sincronizar',
			'settings.syncPanel.account' => 'Conta',
			'settings.syncPanel.refresh' => 'Atualizar',
			'settings.syncPanel.switchAccounts' => 'Mudar de Conta',
			'settings.syncPanel.switchAccountsDescription' => 'Vincular este dispositivo a outra conta com um código QR ou email',
			'settings.syncPanel.connectionRequests' => 'Pedidos de Ligação',
			'settings.syncPanel.connectionRequestsDescription' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Um dispositivo está à espera de aderir a esta conta', other: '${n} dispositivos estão à espera de aderir a esta conta', ), 
			'settings.syncPanel.accountEmailTitle' => 'Email da conta',
			'settings.syncPanel.accountEmailSent' => ({required Object email}) => 'Confirmação enviada para ${email}. Abra o link nesse email para concluir a alteração.',
			'settings.syncPanel.resendConfirmation' => 'Reenviar Email de Confirmação',
			'settings.syncPanel.resendConfirmationDescription' => ({required Object email}) => 'A aguardar ${email}',
			'settings.syncPanel.accountEmailResent' => ({required Object email}) => 'Enviado novamente para ${email}.',
			'settings.syncPanel.deviceLinked' => 'Esse dispositivo está agora vinculado a esta conta.',
			'settings.syncPanel.checking' => 'A verificar…',
			'settings.syncPanel.notLinked' => 'Ainda não vinculado',
			'settings.syncPanel.linkedAccount' => ({required Object account, required Object id}) => '${account} (#${id})',
			'settings.syncPanel.replaceDialogTitle' => 'Substituir dados locais?',
			'settings.syncPanel.countOperations' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} operação', other: '${n} operações', ), 
			'settings.syncPanel.countQsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} QSO', other: '${n} QSOs', ), 
			'settings.syncPanel.counts' => 'Dados Sincronizados',
			'settings.syncPanel.countsLocal' => ({required Object qsos, required Object operations}) => 'Este dispositivo: ${qsos} · ${operations}',
			'settings.syncPanel.countsPending' => ({required Object items}) => 'A aguardar envio: ${items}',
			'settings.syncPanel.countsServer' => ({required Object qsos, required Object operations}) => 'Servidor: ${qsos} · ${operations}',
			'settings.syncPanel.countsLocalChecking' => 'Este dispositivo: a verificar…',
			'settings.syncPanel.countsServerChecking' => 'Servidor: a verificar…',
			'settings.syncPanel.countsServerUnavailable' => 'Servidor: indisponível',
			'settings.syncPanel.replaceDialogBody' => ({required Object operations, required Object qsos}) => 'Isto faz backup de ${operations} e ${qsos}, limpa-os deste dispositivo e depois descarrega os dados da conta no seu lugar. O backup fica na base de dados deste dispositivo.',
			'settings.syncPanel.replace' => 'Substituir',
			'settings.syncPanel.pendingBannerTitle' => 'Nova conta Ham2K Log Filer detetada',
			'settings.syncPanel.pendingBannerBody' => 'Mantenha as operações e os QSOs existentes neste dispositivo e intercale-os na conta, ou substitua-os pelos dados da conta (em qualquer dos casos, fica um backup neste dispositivo).',
			'settings.syncPanel.combine' => 'Intercalar',
			'settings.syncPanel.authIssueTitle' => 'A sincronização não consegue ligar-se',
			'settings.syncPanel.authIssueText' => 'O Ham2K Log Filer continua a rejeitar este dispositivo. Verifique o seu indicativo nas configurações de Sincronização.',
			'settings.syncPanel.stuckTitle' => ({required Object time}) => 'Registo sem backup desde ${time}',
			'settings.syncPanel.stuckText' => 'A sincronização continua a falhar. O que registar fica neste dispositivo até ela ser bem-sucedida.',
			'settings.syncPanel.openSettings' => 'Abrir configurações de Sincronização',
			'settings.accounts.title' => 'Contas, Serviços e Fontes de Dados',
			'settings.accounts.none' => 'Nenhuma extensão ativa com contas',
			'settings.accounts.notConfigured' => 'Não configurado',
			'settings.accounts.connected' => 'Ligado',
			'settings.accounts.cancelLogin' => 'Cancelar login',
			'settings.accounts.openInBrowser' => 'Abrir no Navegador',
			'settings.accounts.loggedInAs' => ({required Object identity}) => 'Com sessão iniciada como ${identity}',
			'settings.accounts.pressSaveToKeep' => 'Pressione Guardar para manter esta conta ligada.',
			'settings.accounts.connectedTo' => ({required Object label}) => 'Ligado a ${label}',
			'settings.accounts.connect' => 'Ligar',
			'settings.accounts.signsInAt' => ({required Object host, required Object extension}) => 'Faz login em ${host}, para ${extension}',
			'settings.accounts.oauthClientRegisteredTo' => ({required Object owner, required Object extension}) => 'Este login está registado em nome de ${owner}, por isso ${extension} não o pode usar',
			'settings.accounts.oauthAnsweredByAnother' => ({required Object extension}) => 'Outro serviço respondeu ao login de ${extension}, por isso este foi interrompido',
			'settings.accounts.disconnect' => 'Desligar',
			'settings.accounts.connectedAs' => 'Ligado como',
			'settings.accounts.test' => 'Testar',
			'settings.accounts.chooseFile' => 'Escolher Ficheiro…',
			'settings.accounts.removeFile' => 'Remover',
			'settings.accounts.noFileChosen' => 'Nenhum ficheiro escolhido',
			'settings.accounts.fileChosen' => 'Ficheiro escolhido',
			'settings.accounts.fileTooLarge' => ({required Object name, required Object size}) => '${name} é demasiado grande: esta conta aceita um ficheiro de até ${size} KB',
			'settings.accounts.fileTooLargeBytes' => ({required Object name, required Object size}) => '${name} é demasiado grande: esta conta aceita um ficheiro de até ${size} bytes',
			'settings.accounts.fileUnreadable' => ({required Object error}) => 'Não foi possível ler esse ficheiro: ${error}',
			'settings.accounts.fileEmpty' => ({required Object name}) => '${name} está vazio',
			'settings.accounts.certificatePassword' => 'Palavra-passe deste ficheiro de certificado',
			'settings.accounts.certificateWrongPassword' => ({required Object name}) => 'A palavra-passe não abre ${name}',
			'settings.accounts.certificateNoKey' => ({required Object name}) => '${name} não contém nenhuma chave privada, por isso não pode assinar. Guarde novamente o certificado, com a respetiva chave',
			'settings.accounts.certificateNotPkcs12' => ({required Object name}) => '${name} não é um ficheiro de certificado (.p12)',
			'settings.accounts.certificateUnsupported' => ({required Object name}) => '${name} contém um certificado com o qual esta app não consegue assinar',
			'settings.accounts.certificateNotOnDevice' => ({required Object name}) => 'Este dispositivo não tem nenhuma chave para ${name}. Escolha novamente o ficheiro para assinar a partir daqui',
			'settings.accounts.saveFailed' => ({required Object error}) => 'Falha ao guardar: ${error}',
			'settings.accounts.loginFailed' => ({required Object error}) => 'Falha no login: ${error}',
			'settings.accounts.lookupFailed' => 'As contas estão indisponíveis neste momento — tente novamente daqui a pouco',
			'settings.accounts.browserLoginTitle' => 'Conclua o login no seu navegador',
			'settings.accounts.relayLoginWaiting' => 'A aguardar que conclua o login — isto continuará automaticamente quando o fizer.',
			'settings.accounts.loginNoResponse' => 'O login ainda não respondeu a este dispositivo. Se já concluiu no navegador, cancele e tente ligar novamente.',
			'settings.accounts.relayLoginNotOpened' => 'O Ham2K Power Logger não conseguiu abrir o seu navegador automaticamente. Use o botão abaixo para abrir a página de login.',
			'settings.accounts.relayLoginUnavailable' => 'Não foi possível contactar o servidor de sincronização necessário para concluir este login. Verifique a sua ligação e tente novamente.',
			'settings.accounts.loginIncompleteResponse' => 'Essa tentativa de login não foi concluída corretamente. Por favor, tente ligar novamente.',
			'settings.accounts.tokenExchangeFailed' => ({required Object status}) => 'o serviço de login não aceitou trocar o código (HTTP ${status})',
			'settings.accounts.tokenExchangeFailedCode' => ({required Object status, required Object code}) => 'o serviço de login não aceitou trocar o código (HTTP ${status}: ${code})',
			'settings.accounts.tokenReplyUnreadable' => 'o serviço de login respondeu sem os tokens',
			'settings.accounts.noKeyringTitle' => 'Não é possível guardar os logins das contas',
			_ => null,
		} ?? switch (path) {
			'settings.accounts.noKeyringText' => 'O Ham2K Power Logger não consegue aceder a um serviço de porta-chaves neste computador, por isso os logins das contas não podem ser guardados nem lidos — ligar uma conta falhará até isto estar resolvido. Instale e inicie o **gnome-keyring**, o **KWallet** ou o **KeePassXC**, ou desbloqueie o porta-chaves que já tem, e depois reinicie. O registo, as exportações e os ficheiros de dados não são afetados; a sincronização do registo fica desativada enquanto isto durar.',
			'settings.accounts.noKeyringInline' => 'Não é possível guardar os logins: o porta-chaves deste computador está inacessível. Instale e inicie o gnome-keyring, o KWallet ou o KeePassXC, ou desbloqueie o que já tem.',
			'settings.accounts.noSecureStorageInline' => 'Não é possível guardar os logins: o armazenamento seguro deste computador está inacessível.',
			'settings.station.title' => 'Configuração da Estação e Controlo CAT',
			'settings.station.none' => 'Nenhum equipamento configurado',
			'settings.station.add' => 'Adicionar',
			'settings.station.addTitle' => 'Adicionar equipamento',
			'settings.station.searchHint' => 'Procurar equipamento',
			'settings.station.noMatches' => 'Nenhum equipamento corresponde',
			'settings.station.detectedEquipment' => 'Equipamento Detetado',
			'settings.station.discoveryUnavailable' => ({required Object error}) => 'Não é possível escutar à procura de rádios: ${error}',
			'settings.station.edit' => 'Editar equipamento',
			'settings.station.name' => 'Nome',
			'settings.station.nameDescription' => 'Como lhe chama — "Rádio da Esquerda". Opcional.',
			'settings.station.transport' => 'Ligação',
			'settings.station.transportOther' => 'Outra…',
			'settings.station.speExpertNotes' => '- **Feche primeiro o programa Term da SPE.** A porta do amplificador aceita um programa de cada vez, e as suas portas USB e RS-232 não podem ser usadas em simultâneo.\n- **O botão Ligar Amplificador mantém o amplificador ligado.** Levanta a linha DTR da porta e mantém-na alta, como faz o programa da própria SPE, e este amplificador lembra-se disso, pelo que cada ligação volta a levantá-la. Enquanto estiver alta, o interruptor de alimentação do próprio amplificador não o consegue desligar. O botão Desligar Amplificador baixa-a e desliga o amplificador. Sair da app ou retirar o cabo também o pode desligar.\n- **O amplificador escolhe a sua própria banda** a partir do CAT ou dos dados de banda do rádio, tal como faz sem a app. Descer Banda e Subir Banda apenas a mudam à mão, um passo de cada vez.',
			'settings.station.serialTcpNotes' => 'Uma ponte série de rede (ser2net, um servidor de dispositivos série, socat) entrega a porta série do equipamento a um socket TCP, e a app fala com ele através da ponte como se fosse por um cabo. Insira o endereço e a porta da ponte, não os do equipamento.\n\n- **Apenas modo raw.** Uma ponte em modo telnet ou RFC 2217 acrescenta os seus próprios bytes ao fluxo, que o equipamento lê como lixo. No ser2net, defina o accepter da ligação como `tcp` simples, sem `telnet`.\n- **A ponte define a velocidade**, e esta tem de corresponder à do próprio equipamento, como com um cabo. Defina a Velocidade, nas Configurações Avançadas, com o mesmo valor, para que a app ajuste o seu ritmo a essa linha. Uma linha que o equipamento precise de ter mantida, como RTS num Kenwood ou DTR num amplificador SPE, cabe também à ponte mantê-la: a app não a consegue alterar.\n- **Um cliente de cada vez.** A maioria das pontes aceita uma ligação por porta e desliga de imediato qualquer outra. A ligação falha então com o motivo dado pela ponte ou, quando esta não dá nenhum, diz que outra coisa pode estar a usar a porta, como um programa de registo, o WSJT-X ou o rigctld na estação.\n- **A app espera meio segundo depois de ligar** antes de enviar seja o que for, enquanto a ponte abre a porta série: uma ponte descarta o que chegar antes disso.',
			'settings.station.serialTcpBaudRateDescription' => 'A velocidade a que a ponte opera a porta série do rádio: a velocidade CAT do rádio. É a configuração da própria ponte que a define; isto indica à app a rapidez dessa linha.',
			'settings.station.moreBand' => 'Mais',
			'settings.station.host' => 'Endereço',
			'settings.station.hostDescription' => 'O nome de anfitrião ou o endereço IP do rádio na sua rede.',
			'settings.station.port' => 'Porta',
			'settings.station.hostRequired' => 'É necessário um endereço',
			'settings.station.portInvalid' => 'A porta tem de estar entre 1 e 65535',
			'settings.station.listenPort' => 'Escutar na Porta',
			'settings.station.listenPortDescription' => 'A porta para a qual a app que partilha o GPS está configurada para enviar.',
			'settings.station.listeningOn' => ({required Object port}) => 'A escutar na porta ${port}',
			'settings.station.connect' => 'Ligar',
			'settings.station.disconnect' => 'Desligar',
			'settings.station.stopConnecting' => 'Parar tentativa de ligação',
			'settings.station.remove' => 'Remover',
			'settings.station.removeTitle' => ({required Object name}) => 'Remover ${name}?',
			'settings.station.removeMessage' => 'Isto só o remove da app. As configurações do equipamento ficam como estão.',
			'settings.station.unknownType' => ({required Object typeKey}) => 'Tipo de equipamento "${typeKey}" não reconhecido',
			'settings.station.report' => 'Reportar',
			'settings.station.reportTitle' => 'Reportar este rádio',
			'settings.station.reportIntro' => 'Diga-nos que rádio é este na realidade e como correu. O seu relatório torna-se um cartão que a equipa do Ham2K lê, e o que escrever sobre como o pôs a funcionar pode acabar por ajudar o próximo operador com o mesmo rádio.',
			'settings.station.reportManufacturer' => 'Fabricante',
			'settings.station.reportManufacturerDescription' => 'Quem o fabrica — Icom, Yaesu, Kenwood, Elecraft…',
			'settings.station.reportManufacturerRequired' => 'É necessário um fabricante',
			'settings.station.reportModel' => 'Modelo',
			'settings.station.reportModelDescription' => 'O modelo, tal como o próprio rádio lhe chama — "IC-7300", "FT-991A".',
			'settings.station.reportModelRequired' => 'É necessário um modelo',
			'settings.station.reportOutcome' => 'Como correu?',
			'settings.station.reportOutcomeWorks' => 'Funcionou bem',
			'settings.station.reportOutcomeIssues' => 'Funcionou, com problemas',
			'settings.station.reportOutcomeFails' => 'Não funcionou de todo',
			'settings.station.reportOutcomeRequired' => 'Por favor, diga-nos como correu',
			'settings.station.reportComments' => 'Comentários',
			'settings.station.reportCommentsPlaceholder' => 'O que funcionou, o que não funcionou, tudo o que o tenha surpreendido.',
			'settings.station.reportHints' => 'Dicas de resolução de problemas',
			'settings.station.reportHintsPlaceholder' => 'Quer sugerir algumas dicas de resolução de problemas a outros utilizadores?',
			'settings.station.reportSend' => 'Enviar relatório',
			'settings.station.reportSending' => 'A enviar o seu relatório…',
			'settings.station.reportSent' => ({required Object ref}) => 'Obrigado — o seu relatório foi registado como ${ref}.',
			'settings.station.reportSentNoRef' => 'Obrigado — o seu relatório foi enviado.',
			'settings.station.reportFailed' => ({required Object error}) => 'O relatório não foi enviado: ${error}',
			'settings.station.troubleshootingNotes' => 'Notas de Resolução de Problemas',
			'settings.station.mainVfo' => 'VFO Principal',
			'settings.station.serialPort' => 'Porta série',
			'settings.station.serialPortDescription' => 'A porta em que aparece a interface CAT do rádio.',
			'settings.station.serialPortRequired' => 'Escolha uma porta série',
			'settings.station.serialPortOrdinal' => ({required Object n, required Object total}) => 'porta ${n} de ${total}',
			'settings.station.serialPortSuggested' => 'sugerida',
			'settings.station.serialPortJustNow' => 'Ligada recentemente',
			'settings.station.serialPortNoDriver' => 'sem driver',
			'settings.station.serialDeviceRequest' => 'Adicionar um dispositivo USB…',
			'settings.station.bleDevice' => 'Dispositivo Bluetooth LE',
			'settings.station.bleDeviceDescription' => 'A ponte série através da qual o seu rádio está ligado, como um LiNK500MP em Modo 4 ou um adaptador série BLE.',
			'settings.station.bleScan' => 'Procurar dispositivos Bluetooth LE…',
			'settings.station.bleScanNoneFound' => 'Nenhum dispositivo Bluetooth LE encontrado. Verifique se a ponte está ligada, nas proximidades e no seu modo Bluetooth LE (Modo 4 num LiNK500MP).',
			'settings.station.bleScanFailed' => ({required Object reason}) => 'Não foi possível executar a procura de Bluetooth LE: ${reason}',
			'settings.station.bleOff' => 'O Bluetooth está desligado.',
			'settings.station.bleDenied' => 'A permissão de Bluetooth não foi concedida. Permita-a nas definições do sistema e tente novamente.',
			'settings.station.bleUnsupported' => 'Este dispositivo não tem Bluetooth LE.',
			'settings.station.bleStarting' => 'O Bluetooth ainda está a iniciar. Tente novamente daqui a pouco.',
			'settings.station.bleConnectFailed' => 'Não é possível contactar o dispositivo Bluetooth LE. Verifique se está ligado, nas proximidades e sem ligação a outra app.',
			'settings.station.bleNoSerialService' => ({required Object services}) => 'Este dispositivo Bluetooth LE não tem nenhum serviço série que a app reconheça. Por favor, reporte-o com os seus serviços: ${services}',
			'settings.station.baudRate' => 'Velocidade (baud)',
			'settings.station.baudRateDescription' => 'Tem de corresponder ao menu CAT do rádio. Se não corresponder, o rádio devolve lixo e nenhum erro.',
			'settings.station.serialRtsHigh' => 'Manter RTS alto',
			'settings.station.serialRtsHighDescription' => 'Apenas para um rádio que espera pelo RTS antes de responder, como um Yaesu com CAT RTS ativado. Num Digirig, num SignaLink e na maioria dos cabos caseiros, o RTS é o PTT, e mantê-lo alto põe o rádio a transmitir.',
			'settings.station.serialDtrHigh' => 'Manter DTR alto',
			'settings.station.serialDtrHighDescription' => 'Apenas para uma interface CAT alimentada pelo DTR, como alguns cabos RS-232 para o FT-817. Em muitos cabos, o DTR manipula o CW ou aciona o PTT, e mantê-lo alto põe o rádio a transmitir.',
			'settings.station.serialUsbDriver' => 'Driver do chip USB',
			'settings.station.serialUsbDriverDescription' => 'Automático reconhece a maioria dos adaptadores. Escolha o chip apenas para um adaptador que a lista de portas indique não ter driver — a embalagem ou uma lista de dispositivos USB diz qual é.',
			'settings.station.serialUsbDriverAuto' => 'Automático',
			'settings.station.civAddress' => 'Endereço CI-V do rádio',
			'settings.station.civAddressDescription' => 'Em hexadecimal, tal como aparece no menu CI-V do rádio. O IC-705 vem de fábrica com A4.',
			'settings.station.civAddressInvalid' => 'Um endereço CI-V tem dois dígitos hexadecimais, de 01 a FF',
			'settings.station.flexSliceLabel' => ({required Object letter}) => 'Slice ${letter}',
			'settings.station.flexSliceOnThisApp' => ({required Object letter}) => 'Slice ${letter} nesta app',
			'settings.station.flexSliceOnApp' => ({required Object letter, required Object app}) => 'Slice ${letter} em ${app}',
			'settings.station.flexSliceOnAppAt' => ({required Object letter, required Object app, required Object station}) => 'Slice ${letter} em ${app}, em ${station}',
			'settings.station.flexSliceAt' => ({required Object letter, required Object station}) => 'Slice ${letter} em ${station}',
			'settings.station.flexNewSlice' => 'Novo Slice',
			'settings.station.flexNewSliceRefused' => 'O rádio não abriu um novo slice',
			'settings.station.flexCloseSliceRefused' => 'O rádio não fechou o slice',
			'settings.station.flexStationRefused' => 'O rádio recusou esta app como estação',
			'settings.station.flexSliceOtherStation' => ({required Object station}) => 'Sem transmissão: ainda a tentar contactar ${station}, que controla o slice',
			'settings.station.audioProblemOutput' => ({required Object name}) => 'Não é possível escutar aqui: a saída ${name} não está ligada',
			'settings.station.audioProblemOutputOpen' => 'Não é possível escutar aqui: a saída de áudio não abriu',
			'settings.station.audioProblemRoute' => 'Não é possível escutar aqui: esta app não conseguiu encaminhar o seu áudio',
			'settings.station.audioProblemReceiveCard' => ({required Object name}) => 'Não é possível escutar aqui: a placa de som ${name} não está ligada',
			'settings.station.audioProblemReceiveCardOpen' => 'Não é possível escutar aqui: a respetiva placa de som não abriu',
			'settings.station.audioProblemDaxChannels' => 'Não é possível escutar aqui: todos os canais DAX do rádio estão ocupados',
			'settings.station.audioProblemStream' => 'Não é possível escutar aqui: o rádio recusou o seu fluxo de áudio',
			'settings.station.audioProblemStreamUnanswered' => 'Não é possível escutar aqui: o rádio não respondeu ao pedido do seu áudio',
			'settings.station.audioProblemMicrophone' => ({required Object name}) => 'Não é possível falar aqui: o microfone ${name} não está ligado',
			'settings.station.audioProblemMicrophoneOpen' => 'Não é possível falar aqui: o microfone não abriu',
			'settings.station.audioProblemTalkStream' => 'Não é possível falar aqui: o rádio recusou o fluxo do microfone',
			'settings.station.audioProblemTalkCard' => ({required Object name}) => 'Não é possível falar aqui: a placa de som ${name} não está ligada',
			'settings.station.audioProblemTalkCardOpen' => 'Não é possível falar aqui: a respetiva placa de som não abriu',
			'settings.station.audioProblemTalkCardRefused' => 'Não é possível transmitir: o rádio não aceitou o áudio do computador',
			'settings.station.audioProblemTalkNotReady' => 'Ainda não é possível falar aqui: o rádio ainda não aceitou o fluxo do microfone',
			'settings.station.audioProblemIpv4' => 'O áudio não pode passar por este computador: ligue-se ao rádio por um endereço IPv4',
			'settings.station.audioProblemEngine' => 'O áudio não pode passar por este computador: o motor de áudio desta app não arrancou',
			'settings.station.flexStationNameComputer' => 'Nome no SmartSDR para este computador',
			'settings.station.flexStationNameDevice' => 'Nome no SmartSDR para este dispositivo',
			'settings.station.flexStationNameDescription' => 'O nome sob o qual o SmartSDR e as outras estações do rádio listam os slices desta app. Se ficar vazio, é o nome pelo qual este sistema é conhecido.',
			'settings.station.flexCloseSlice' => 'Fechar Slice',
			'settings.station.flexSliceInvalid' => 'Escolha um dos slices do rádio, de A a H',
			'settings.station.flexSliceMissing' => ({required Object letter}) => 'O slice ${letter} não está em uso neste rádio — escolha outro slice, ou crie-o no SmartSDR',
			'settings.station.listenToAudio' => 'Escutar o Áudio',
			'settings.station.fullDuplex' => 'Full Duplex',
			'settings.station.fullDuplexOn' => 'Os outros slices do rádio continuam a receber enquanto ele transmite',
			'settings.station.fullDuplexOff' => 'Os outros slices do rádio ficam silenciados enquanto ele transmite',
			'settings.station.fullDuplexRefused' => 'O rádio não aceitou alterar o Full Duplex',
			'settings.station.audioMixing' => 'Mistura de Áudio',
			'settings.station.audioVolume' => 'Volume',
			'settings.station.audioOutput' => 'Saída',
			'settings.station.audioOutputDefault' => 'A saída predefinida do sistema',
			'settings.station.audioDevicesUnlisted' => ({required Object name}) => '${name} (não foi possível listar os dispositivos)',
			'settings.station.audioOnThisComputer' => 'Neste Computador',
			'settings.station.audioOnThisDevice' => 'Neste Dispositivo',
			'settings.station.audioOnTheRadio' => 'No Rádio',
			'settings.station.audioThroughCard' => ({required Object name}) => 'Através de ${name}',
			'settings.station.audioMixRadioInSet' => ({required Object set, required Object name}) => '${set}: ${name}',
			'settings.station.audioMixRadioChannel' => ({required Object name, required Object channel}) => '${name} ${channel}',
			'settings.station.audioBalanceLeftShort' => 'E',
			'settings.station.audioBalanceRightShort' => 'D',
			'settings.station.audioBalanceOf' => ({required Object name}) => 'Balanço de ${name}',
			'settings.station.audioBalanceCentered' => 'Centrado',
			'settings.station.audioBalanceLeft' => ({required Object percent}) => '${percent}% à esquerda',
			'settings.station.audioBalanceRight' => ({required Object percent}) => '${percent}% à direita',
			'settings.station.audioMute' => ({required Object name}) => 'Silenciar ${name}',
			'settings.station.audioUnmute' => ({required Object name}) => 'Reativar o som de ${name}',
			'settings.station.audioMixAllMuted' => 'Silenciado',
			'settings.station.audioMixMuted' => ({required Object names}) => 'Silenciados: ${names}',
			'settings.station.receiveAudioOutputMissing' => ({required Object name}) => '${name} (não ligado)',
			'settings.station.receiveAudioDelay' => 'Buffer máximo do áudio de receção',
			'settings.station.receiveAudioDelayDescription' => 'Quanto o áudio se pode atrasar em relação ao rádio para aguentar uma rede congestionada. Mais curto é mais imediato, mas tem cortes mais frequentes, sobretudo por Wi-Fi.',
			'settings.station.receiveAudioDelay40' => 'Curto, até 40 ms (rede com fios)',
			'settings.station.receiveAudioDelay100' => 'Médio, até 100 ms',
			'settings.station.receiveAudioDelay250' => 'Longo, até 250 ms (Wi-Fi)',
			'settings.station.receiveAudioDelay500' => 'O mais longo, até 500 ms',
			'settings.station.microphone' => 'Microfone',
			'settings.station.microphoneDefault' => 'A entrada predefinida do sistema',
			'settings.station.channelNotInUse' => 'não está em uso',
			'settings.station.channelHeldByUnknown' => 'em uso por outro programa',
			'settings.station.flexNoSlices' => 'Este rádio não reportou nenhum slice — verifique se o SmartSDR está em execução e se este cliente pode subscrever',
			'settings.station.spectrumUnsupported' => 'Este rádio não envia espectro por CAT',
			'settings.station.spectrumRequiresBaud' => 'Requer CAT a 115200 bps',
			'settings.station.spectrumNoRadio' => 'Nenhum rádio ligado',
			'settings.station.spectrumWaiting' => 'A aguardar o espectro do rádio…',
			'settings.station.spectrumUnavailable' => 'A visualização do espectro não está disponível',
			'settings.station.spectrumScopeUnavailable' => 'Este SDR não está disponível',
			'settings.station.spectrumScopeFollows' => ({required Object radio}) => 'Este SDR está a seguir ${radio}',
			'settings.station.spectrumFlexNoSlice' => 'O Flex não tem nenhum slice livre para mostrar a banda deste rádio',
			'settings.station.spectrumFlexNotConnected' => 'O Flex não está ligado',
			'settings.station.spectrumFlexRefused' => 'O Flex não aceitou abrir um slice para mostrar a banda deste rádio',
			'settings.station.spectrumFlexSliceDisconnected' => 'Um dos slices do Flex está desligado',
			'settings.station.spectrumFlexOwnSlice' => 'Este rádio é um dos slices do próprio Flex, com um scope próprio',
			'settings.station.spectrumNoDaxChannel' => 'Todos os canais DAX IQ deste rádio estão em uso',
			'settings.station.spectrumNoPanadapter' => 'Este slice não tem panadapter no rádio',
			'settings.station.spectrumStreamRefused' => ({required Object code}) => 'O rádio recusou um fluxo DAX IQ (erro ${code})',
			'settings.station.spectrumNoUdp' => 'Os dados de espectro do rádio não conseguem chegar a este dispositivo',
			'settings.station.spectrumTciNoIq' => 'Não está a chegar IQ do servidor TCI. O Thetis envia-o a partir da versão 2.10.3.13.',
			'settings.station.spectrumK4Unavailable' => 'Não é possível receber o espectro do K4 pela rede local. A tentar novamente…',
			'settings.station.spectrumK4RemoteUnavailable' => 'Não é possível receber o espectro remoto do K4',
			'settings.station.spectrumScopeRefused' => 'O rádio recusou os comandos do seu scope',
			'settings.station.spectrumOutOfRange' => 'O scope do rádio está definido fora do intervalo que consegue mostrar',
			'settings.station.spectrumBandUnsupported' => 'O scope do rádio não pode ser mostrado nesta banda',
			'settings.station.spectrumCropped' => ({required Object why}) => 'Recortado de um varrimento mais largo. ${why}',
			'settings.station.spectrumCroppedCap' => ({required Object max}) => 'Já estão em execução ${max} varrimentos mais estreitos deste rádio',
			'settings.station.spectrumNoSweepToSpare' => 'O rádio não tem outro varrimento disponível',
			'settings.station.spectrumSweepFailed' => 'Este varrimento mais estreito deixou de funcionar',
			'settings.station.civScopeAdjust' => 'Ajustar automaticamente o bandscope',
			'settings.station.civScopeAdjustApp' => 'Deixar esta app ajustar o bandscope',
			'settings.station.civScopeAdjustRadio' => 'Usar as configurações de bandscope do rádio tal como estão',
			'settings.station.spectrumSdrNoRadio' => 'A aguardar a frequência do rádio vinculado…',
			'settings.station.spectrumSdrNotConnected' => 'O SDR não está ligado',
			'settings.station.spectrumSdrNoIf' => 'Defina a frequência de FI do rádio nas configurações deste SDR',
			'settings.station.spectrumSdrUnreachable' => 'O SDR não consegue sintonizar onde o rádio está, ou outro programa tem-no sintonizado noutro sítio',
			'settings.station.spectrumSdrServerClosed' => 'A ligação ao servidor SDR terminou. Pode estar ocupado, não ter nenhum recetor ligado ou estar inacessível',
			'settings.station.sdrTuning' => 'Entrada de antena',
			'settings.station.sdrTuningDescription' => 'De onde vem o sinal do recetor. Com antena própria, sintoniza-se sozinho para seguir o rádio; na saída de FI do rádio, fica na FI.',
			'settings.station.sdrTuningIndependent' => 'Antena própria',
			'settings.station.sdrTuningIfTap' => 'A saída de FI do rádio',
			'settings.station.sdrIfHz' => 'Frequência de FI (Hz)',
			'settings.station.sdrIfHzDescription' => 'Só para uma saída de FI: a frequência em que a sintonia do rádio fica na FI, como 68330000 num FT-817.',
			'settings.station.sdrIfInverted' => 'A FI está invertida',
			'settings.station.sdrGainDb' => 'Ganho (dB)',
			'settings.station.sdrGainDbDescription' => 'Deixe em branco para o ganho automático do recetor.',
			'settings.station.sdrOffsetHz' => 'Desvio de frequência (Hz)',
			'settings.station.sdrOffsetHzDescription' => 'Somado a cada frequência enviada ao recetor, para um upconverter: 125000000 para um Ham It Up.',
			'settings.station.sdrPpm' => 'Correção de frequência (ppm)',
			'settings.station.rtlDirectSampling' => 'Amostragem direta',
			'settings.station.rtlDirectSamplingDescription' => 'Para HF num RTL-SDR V3 sem upconverter. Um RTL-SDR V4 chega a HF sem isto.',
			'settings.station.rtlDirectSamplingOff' => 'Desativada',
			'settings.station.rtlDirectSamplingI' => 'Ramo I',
			'settings.station.rtlDirectSamplingQ' => 'Ramo Q',
			'settings.station.rtlTcpNotAServer' => 'Isto não é um servidor rtl_tcp',
			'settings.station.rtlTcpNotes' => 'Isto liga-se a um **servidor rtl_tcp executado por si** no computador onde o dongle está ligado.\n\n- **Inicie-o** com `rtl_tcp -a 0.0.0.0` para que outras máquinas lhe consigam chegar; na mesma máquina, basta `rtl_tcp`.\n- **A porta** é 1234, a menos que o tenha iniciado com `-p`.\n- **Um programa de cada vez:** o rtl_tcp serve um único cliente. A app só se liga enquanto houver uma visualização de espectro no ecrã, e liberta-o alguns segundos depois de esta fechar.\n- **No Android**, a app *SDR driver* executa o mesmo servidor no telemóvel.',
			'settings.station.rspTcpNotes' => 'Isto liga-se a um **servidor rsp_tcp executado por si** no computador onde o RSP está ligado, com a API da SDRplay aí instalada.\n\n- **Inicie-o** com `rsp_tcp -a 0.0.0.0`.\n- **A porta** é 1234, a menos que o tenha iniciado com `-p`.\n- **Um programa de cada vez:** o servidor aceita um único cliente. A app só se liga enquanto houver uma visualização de espectro no ecrã.',
			'settings.station.spyServerNoDevice' => 'O SpyServer não tem nenhum recetor ligado',
			'settings.station.spyServerNotAServer' => 'Isto não é um SpyServer, ou não é uma versão com que esta app consiga comunicar',
			'settings.station.spyServerGarbled' => 'Não foi possível ler o fluxo do SpyServer',
			'settings.station.spyServerNoSpectrum' => 'O SpyServer não está a enviar um espectro',
			'settings.station.spyServerGain' => 'Nível de ganho',
			'settings.station.spyServerGainDescription' => 'De 0 até ao nível mais alto do recetor. Deixe em branco para manter o ganho do próprio servidor. Só o primeiro programa ligado ao servidor o pode alterar.',
			'settings.station.sdrUsbSerial' => 'Número de série',
			'settings.station.sdrUsbSerialDescription' => 'Qual o recetor, quando há mais de um ligado. Deixe em branco para usar o primeiro que for encontrado.',
			'settings.station.sdrUsbGain' => 'Nível de ganho',
			'settings.station.sdrUsbGainDescription' => 'De 0 a 21. Deixe em branco para o ganho automático do recetor.',
			'settings.station.sdrUsbOpenFailed' => ({required Object why}) => 'Não foi possível abrir o recetor: ${why}',
			'settings.station.sdrUsbUnavailable' => 'Esta build da app não consegue usar recetores por USB',
			'settings.station.sdrUsbSdrplayMissing' => 'A API da SDRplay não está instalada. Instale o software da SDRplay para este computador e tente novamente',
			'settings.station.sdrUsbSdrplayOnMac' => 'Num Mac, um recetor SDRplay liga-se através do rsp_tcp: adicione-o como SDRplay na rede',
			'settings.station.sdrUsbLost' => 'O recetor parou. Ainda está ligado?',
			'settings.station.sdrUsbNotes' => 'Isto abre o recetor na porta USB deste computador, sem precisar de outro software em execução.\n\n- **Só um programa o pode usar de cada vez.** Feche primeiro o SDR#, o SDR++ ou o SpyServer.\n- **No Windows**, se não for encontrado, o recetor precisa do driver WinUSB: instale-o com o Zadig, ou com o instalador de drivers que vem com o SDR#.\n- **No Linux**, o recetor precisa de uma regra udev para ser aberto sem root, por exemplo em `/etc/udev/rules.d/52-airspy.rules`:\n  `SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"` para um Airspy R2 ou Mini, e `ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"` para um Airspy HF+. Depois desligue-o e volte a ligá-lo.',
			'settings.station.sdrUsbSdrplayNotes' => 'Isto abre um recetor SDRplay através da **API da SDRplay**, que vem com o software da própria SDRplay para Windows e Linux: instale-o primeiro.\n\n- **Só um programa o pode usar de cada vez.** Feche primeiro o SDRuno, o SDRconnect ou o SDR++.\n- **Num Mac**, ligue antes o recetor através do `rsp_tcp` e adicione-o como SDRplay na rede.\n- Um RSPduo é usado como um único recetor, no seu primeiro sintonizador.',
			'settings.station.spyServerNotes' => 'Isto liga-se ao **SpyServer da Airspy**, em execução no computador onde o recetor está ligado, ou a um servidor público.\n\n- **A porta** é 5555, a menos que o `spyserver.config` do servidor indique outra.\n- **O servidor calcula o espectro** e envia algumas dezenas de kilobytes por segundo, por isso também funciona pela internet.\n- **Só o primeiro programa ligado pode ressintonizar o recetor.** Enquanto houver outro ligado, a visualização mostra apenas aquilo em que o recetor já está sintonizado.\n- **Se a ligação se estabelecer e cair de imediato,** o servidor está cheio ou não tem nenhum recetor ligado.',
			'settings.station.n3fjpNoRig' => 'O N3FJP não tem nenhuma interface de rádio configurada, por isso isto segue o que é teclado no N3FJP, não um rádio',
			'settings.station.winkeyerKeyPort' => 'Saída de manipulação',
			'settings.station.winkeyerKeyPortDescription' => 'Em qual das duas tomadas de saída do keyer está ligado o seu rádio.',
			'settings.station.winkeyerKeyPortLabel' => ({required Object n}) => 'Porta ${n}',
			'settings.station.winkeyerPtt' => 'Usar o PTT do keyer',
			'settings.station.winkeyerPttDescription' => 'Aciona a linha de PTT na mesma tomada, para um amplificador ou um rádio que precise dela. Deixe desativado para um rádio manipulado pela sua tomada de manipulador.',
			'settings.station.winkeyerNoAnswer' => 'Nenhum WinKeyer respondeu nesta porta',
			'settings.station.winkeyerStoppedAnswering' => 'O WinKeyer deixou de responder durante o envio; a mensagem foi descartada',
			'settings.station.icomControlPort' => 'Porta de controlo (UDP)',
			'settings.station.icomControlPortDescription' => 'A Control Port (UDP) do rádio — 50001, a menos que tenha sido alterada nas configurações de rede do rádio, ou reencaminhada para outra.',
			'settings.station.icomSerialPort' => 'Porta série (UDP)',
			'settings.station.icomSerialPortDescription' => 'A Serial Port (UDP) do rádio — 50002, a menos que tenha sido alterada nas configurações de rede do rádio, ou reencaminhada para outra.',
			'settings.station.icomPortsDiffer' => 'As portas de controlo e série têm de ser diferentes',
			'settings.station.radioUser' => 'Nome de utilizador do rádio',
			'settings.station.radioPass' => 'Palavra-passe do rádio',
			'settings.station.radioLoginDescription' => 'O login Network → Remote do rádio, não a palavra-passe do seu WiFi.',
			'settings.station.radioUserRequired' => 'É necessário o nome de utilizador de controlo remoto do rádio',
			'settings.station.connectFailedBridgeClosed' => 'A ponte desligou de imediato. Outro programa na estação pode estar a ocupar a porta do rádio: um programa de registo, o WSJT-X ou o rigctld.',
			'settings.station.connectFailedBridgeSaid' => ({required Object said}) => 'A ponte desligou de imediato, dizendo “${said}”.',
			'settings.station.connectFailedBusy' => 'O dispositivo está em uso',
			'settings.station.connectFailedDenied' => 'Acesso negado',
			'settings.station.connectFailedDevice' => 'Dispositivo não encontrado',
			'settings.station.connectFailedUnsupported' => 'Nenhum driver reconhece o chip deste adaptador USB. Se souber qual é o chip, escolha-o em Driver do chip USB, nas Configurações Avançadas.',
			'settings.station.connectFailedLines' => 'Não foi possível manter o RTS/DTR como definido, por isso a porta foi fechada. Outro programa pode ter deixado o controlo de fluxo por hardware ativado — desligue e volte a ligar o cabo.',
			'settings.station.connectFailedNetwork' => 'Não é possível encontrar o rádio na rede. Verifique o endereço e se o rádio está ligado e acessível.',
			'settings.station.connectFailedListenPort' => ({required Object port}) => 'A porta ${port} neste dispositivo já está em uso. Feche o que mais estiver a escutar nela, ou altere a porta.',
			'settings.station.connectFailedListen' => ({required Object port}) => 'Não foi possível escutar na porta ${port}. Escolha uma porta de 1024 a 65535.',
			'settings.station.connectFailedListenDetail' => ({required Object port, required Object detail}) => 'Não foi possível escutar na porta ${port}: ${detail}',
			'settings.station.gpsdNoDevice' => 'O gpsd não tem nenhum recetor GPS',
			'settings.station.gpsdSaid' => ({required Object message}) => 'O gpsd recusou: ${message}',
			'settings.station.gpsWaiting' => 'A aguardar dados NMEA',
			'settings.station.connectFailedReplyPort' => ({required Object port}) => 'A porta ${port} neste dispositivo já está em uso, e é lá que chegam as respostas. Feche o que mais estiver a escutar nela — incluindo outro nó PstRotator — ou altere a porta.',
			'settings.station.connectFailedTimeout' => 'O rádio não respondeu a tempo. Verifique se está ligado e acessível.',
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
			'settings.station.models.rigctld' => 'Rádio controlado via rigctld',
			'settings.station.models.rigctldNodeName' => 'O Meu Rádio (via rigctld)',
			'settings.station.models.flrig' => 'Rádio controlado via flrig',
			'settings.station.models.flrigNodeName' => 'O Meu Rádio (via flrig)',
			'settings.station.models.hrd' => 'Rádio controlado via Ham Radio Deluxe®',
			'settings.station.models.hrdNodeName' => 'O Meu Rádio (via HRD)',
			'settings.station.models.n3fjp' => 'Rádio controlado via N3FJP',
			'settings.station.models.n3fjpNodeName' => 'O Meu Rádio (via N3FJP)',
			'settings.station.models.commander' => 'Rádio controlado via DXLab Commander',
			'settings.station.models.commanderNodeName' => 'O Meu Rádio (via Commander)',
			'settings.station.models.antenna' => 'Antena',
			'settings.station.models.key' => 'Manipulador de CW',
			'settings.station.models.midiController' => 'Controlador MIDI',
			'settings.station.models.winkeyer' => 'WinKeyer',
			'settings.station.models.nmeaGps' => 'Recetor GPS',
			'settings.station.models.gpsd' => 'gpsd',
			'settings.station.models.placeholderRadio' => 'Rádio Simulado',
			'settings.station.models.placeholderRadioNodeName' => 'Rádio Simulado',
			'settings.station.models.simulatedRotator' => 'Rotor Simulado',
			'settings.station.models.simulatedSwitch' => 'Comutador de Antenas Simulado',
			'settings.station.models.antennaGenius' => '4O3A Antenna Genius',
			'settings.station.models.sierraCoax' => 'Comutador Coaxial Sierra Radio CX-1',
			'settings.station.models.gs232a' => 'Interface de Rotor Yaesu GS-232A',
			'settings.station.models.pstRotator' => 'PstRotator (Controlo UDP)',
			'settings.station.models.buddihex' => 'Rotor de Mastro BuddiHex (MastWerks)',
			'settings.station.models.rotctld' => 'Hamlib rotctld',
			'settings.station.models.everywareServer' => 'Servidor Green Heron Everyware',
			'settings.station.models.everywareRotor' => 'Rotor Green Heron Everyware',
			'settings.station.models.everywareSwitch' => 'Comutador Green Heron Everyware',
			'settings.station.models.everywareDirectional' => 'Comutador direcional Green Heron Everyware',
			'settings.station.models.otrsp' => 'Comutador SO2R (OTRSP)',
			'settings.station.models.rigSelectPro' => 'DX Engineering RigSelect Pro',
			'settings.station.models.ycccSo2r' => 'YCCC SO2R Box',
			'settings.station.models.so2rduino' => 'SO2Rduino',
			'settings.station.models.rtlSdr' => 'RTL-SDR',
			'settings.station.models.nesdr' => 'Nooelec NESDR',
			'settings.station.models.sdrplay' => 'SDRplay RSP',
			'settings.station.models.airspy' => 'Airspy R2 / Mini',
			'settings.station.models.airspyHf' => 'Airspy HF+',
			'settings.station.models.spyServer' => 'SpyServer (qualquer recetor)',
			'settings.station.models.speExpert' => 'SPE Expert 1.3K-FA, 1.5K-FA, 2K-FA',
			'settings.station.models.speExpertNode' => 'SPE Expert',
			'settings.station.transports.network' => 'Rede/WiFi',
			'settings.station.transports.networkListen' => 'Rede/WiFi (Entrada)',
			'settings.station.transports.tci' => 'TCI',
			'settings.station.transports.secureNetwork' => 'Rede/WiFi Segura',
			'settings.station.transports.usbSerial' => 'Série USB',
			'settings.station.transports.wifi' => 'Rede/WiFi',
			'settings.station.transports.bluetoothSerial' => 'Série Bluetooth',
			'settings.station.transports.bleSerial' => 'Bluetooth LE',
			'settings.station.transports.serialTcp' => 'Série sobre TCP',
			'settings.station.transports.placeholder' => 'Simulado',
			'settings.station.transports.usb' => 'USB',
			'settings.station.transports.everywareServer' => 'Através do respetivo servidor Everyware',
			'settings.station.troubleshootingTitle' => 'Se o rádio estabelecer ligação mas não mostrar a frequência',
			'settings.station.ft891Troubleshooting' => 'O rádio está a receber comandos mas não responde. Quase sempre é uma destas causas:\n\n- **CAT RTS desativado no rádio, ou Manter RTS alto ativado.** Com o **CAT RTS** ativado (menu **05-08** do FT-891), o rádio fica em silêncio enquanto o RTS está baixo — pode responder uma vez quando a porta abre, e depois nada. Escolher a porta USB do próprio rádio ativa **Manter RTS alto** em Configurações Avançadas. Num Digirig, SignaLink ou na maioria dos cabos caseiros o RTS é o PTT, e mantê-lo alto aciona o seu transmissor: em vez disso, desative o CAT RTS no rádio.\n- **A velocidade tem de corresponder** ao CAT RATE do rádio (menu **05-06**). Se não corresponder, o rádio devolve lixo ou nada, e nunca um erro.\n- **Outra app pode estar a ocupar a porta**: o WSJT-X, o fldigi e o rigctld mantêm-na todos aberta.',
			'settings.station.yaesuBinaryTroubleshootingTitle' => 'Se o rádio estabelecer ligação mas não mostrar a frequência',
			'settings.station.yaesuBinaryTroubleshooting' => 'Este rádio usa o CAT antigo de cinco bytes da Yaesu, e não responde de todo quando algo está errado. Quase sempre é uma destas causas:\n\n- **O cabo tem de converter níveis.** A tomada CAT na traseira não é RS-232 nem USB; precisa de um CT-62 ou de um adaptador equivalente. Um cabo simples de áudio ou de dados não funciona para CAT.\n- **A velocidade tem de corresponder** ao menu CAT RATE do rádio (**#14** num FT-817, **#19** num FT-857 ou FT-897). Se não corresponder, o rádio não devolve nada, e nunca um erro.\n- **Nunca deixe que nada ponha o RTS ou o DTR em nível alto nesta porta.** Na maioria dos cabos para estes rádios essas linhas são o PTT e a manipulação. Uma interface antiga alimentada pelo DTR é a exceção: para essa, ative **Manter DTR alto** em Configurações Avançadas.\n- **Outra app pode estar a ocupar a porta**: o WSJT-X, o fldigi e o rigctld mantêm-na todos aberta.\n\nEste driver foi escrito a partir da tabela CAT publicada pela Yaesu e ainda não foi testado com um destes rádios. Se funcionar só em parte, vale a pena reportar.',
			'settings.station.tenTecTroubleshootingTitle' => 'Se o rádio estabelecer ligação mas não mostrar a frequência',
			'settings.station.tenTecEagleTroubleshooting' => '- **A porta USB-B na traseira é a ligação CAT.** O rádio aparece como uma porta série USB; no Windows precisa do driver USB to UART da Ten-Tec, que aparece no Gestor de Dispositivos como "USB to UART (COMx)".\n- **Outra app pode estar a ocupar a porta**: o WSJT-X, o fldigi e o rigctld mantêm-na todos aberta, e o atualizador de firmware da Ten-Tec também.\n- **Definir a largura do filtro a partir da app retira-a ao botão BW** até o rádio ser desligado e ligado de novo. É assim que o rádio funciona.\n\nEste driver foi escrito a partir do guia de referência do programador da Ten-Tec. Se funcionar só em parte, vale a pena reportar, com a versão de firmware do menu do rádio.',
			'settings.station.tenTecOrionTroubleshooting' => '- **Use um cabo série DB-9 direto** para a porta SERIAL DATA, não um null-modem.\n- **Esta entrada mantém o RTS alto**, porque o Orion usa o RTS e o CTS como handshake. Numa interface que aciona o PTT a partir do RTS, como um Digirig, desative Manter RTS alto em Configurações Avançadas, ou o rádio transmite assim que a app se liga.\n- **O CW a partir da app precisa do keyer interno do rádio ativado.** Com ele desativado, o rádio ignora o que a app envia.\n- **Outra app pode estar a ocupar a porta**: o WSJT-X, o fldigi e o rigctld mantêm-na todos aberta.\n\nEste driver foi escrito a partir do guia de referência do programador da Ten-Tec e ainda não foi testado com um Orion. Se funcionar só em parte, vale a pena reportar, com a versão de firmware do menu do rádio.',
			'settings.station.tenTecNoCw' => 'O firmware deste rádio não aceita CW da app. A Ten-Tec acrescentou-o no firmware 1.366 do Orion.',
			'settings.station.tenTecKeyerOff' => 'O keyer interno do rádio está desativado, por isso o rádio ignora o CW enviado pela app. Ative o keyer no menu do rádio.',
			'settings.station.guohetecTroubleshootingTitle' => 'Se o rádio estabelecer ligação mas não mostrar a frequência',
			'settings.station.guohetecTroubleshooting' => 'O Q900 tem dois protocolos CAT, e esta entrada usa o nativo em vez da imitação do FT-817. Escolha aqui **Guohetec Q900**, não um FT-817 — a imitação suporta menos comandos, e o rádio não diz qual está a usar.\n\n- **O cabo USB-C é a ligação CAT**, e também liga a placa de som. A velocidade não importa nele; a porta ignora o valor definido.\n- **Nunca deixe que nada ponha o RTS ou o DTR em nível alto nesta porta.** Num cabo série essas linhas são o PTT e a manipulação.\n- **Outra app pode estar a ocupar a porta**: o WSJT-X, o fldigi e o rigctld mantêm-na todos aberta.\n- **Um rádio de segunda geração comporta-se de forma diferente** de um de primeira. Mantenha Menu pressionado, depois About: HW 2.0 é a segunda geração.\n\nEste driver foi escrito a partir do protocolo publicado pelo fabricante e ainda não foi testado com um destes rádios. Se funcionar só em parte, vale a pena reportar.',
			'settings.station.thetisTroubleshootingTitle' => 'Se o rádio não estabelece ligação, ou estabelece mas não acompanha',
			'settings.station.thetisTroubleshooting' => 'Isto liga-se ao **Thetis**, o programa que faz o rádio funcionar, e não ao rádio em si: um ANAN não tem CAT próprio.\n\n- **O servidor CAT do Thetis tem de estar em execução.** No Thetis, em Setup → Serial/Network/Midi CAT → Network, marque **Server Running**. Não é o servidor TCI, que é outra coisa.\n- **A porta** é 13013, a menos que a tenha alterado aí.\n- **A partir de outro computador**, o servidor do Thetis tem de escutar no seu endereço de rede em vez de 127.0.0.1, e a firewall desse computador tem de deixar passar a porta.\n- **A potência nominal** é a que sai com excitação máxima: 100 W na maioria dos ANAN, 200 W no 8000DLE, 10 W no 10E. A app define a potência como uma fração dela.\n- **As mensagens de CW saem pelo keyer CWX do Thetis.** Se alguma não sair, abra a janela CWX no Thetis e tente novamente.\n\nEsta entrada foi escrita a partir da referência CAT publicada do Thetis e ainda não foi testada com um rádio. Se funcionar só em parte, vale a pena reportar.',
			'settings.station.tciTroubleshootingTitle' => 'Se o rádio não estabelece ligação, ou estabelece mas não acompanha',
			'settings.station.thetisTciTroubleshooting' => 'Isto liga-se ao **Thetis**, o programa que faz o rádio funcionar, por **TCI**, e não ao rádio em si: um ANAN não tem CAT próprio. O **servidor TCI** do Thetis tem de estar em execução; configura-se no Setup do Thetis, à parte do seu servidor CAT TCP/IP. O scope de banda precisa do Thetis 2.10.3.13 ou posterior.',
			'settings.station.expertSdrTciTroubleshooting' => 'Isto liga-se ao **ExpertSDR3**, o programa que faz o rádio funcionar, por **TCI**. O **servidor TCI** do ExpertSDR3 tem de estar ativado nas respetivas configurações.',
			'settings.station.tciTroubleshooting' => '- **A porta** é 50001, a menos que a tenha alterado aí. O ExpertSDR2 usava 40001.\n- **A partir de outro computador**, o servidor tem de escutar no seu endereço de rede em vez de 127.0.0.1, e a firewall desse computador tem de deixar passar a porta.\n- **A potência nominal** é a que sai com excitação máxima. A app define a potência como uma fração dela.\n\nEsta entrada foi escrita a partir da especificação TCI e ainda não foi testada com um rádio. Se funcionar só em parte, vale a pena reportar.',
			'settings.station.yaesuTroubleshootingTitle' => 'Se o rádio estabelecer ligação mas não mostrar a frequência',
			'settings.station.yaesuTroubleshooting' => 'O rádio está a receber comandos mas não responde. Quase sempre é uma destas causas:\n\n- **O CAT RTS tem de estar OFF no rádio.** Com ele ativo, o rádio espera por uma linha de handshake que a app mantém em nível baixo. Num Digirig, SignaLink ou na maioria dos cabos caseiros essa mesma linha é o PTT, por isso subi-la poria o seu transmissor a transmitir. Na porta USB do próprio rádio, a alternativa é **Manter RTS alto** em Configurações Avançadas. O local dessa configuração varia consoante o modelo (menu **05-08** num FT-891).\n- **A velocidade tem de corresponder** ao menu CAT RATE do rádio. Se não corresponder, o rádio devolve lixo ou nada, e nunca um erro.\n- **Outra app pode estar a ocupar a porta**: o WSJT-X, o fldigi e o rigctld mantêm-na todos aberta.\n- **Os modos seguem a tabela do FT-891.** A maior parte da gama Yaesu coincide com ela, mas um rádio que numere os modos de outra forma vai mostrar e definir o modo errado nesses casos. A frequência não é afetada.',
			'settings.station.ftdx3000Troubleshooting' => '**O menu 037 CAT SELECT tem de estar em USB** para CAT pela porta USB do rádio; em RS232C, o CAT fica na tomada traseira.\n\nEsta entrada foi escrita a partir de documentação CAT publicada e não foi testada com um FTDX3000. Se funcionar só em parte, vale a pena reportar.',
			'settings.station.yaesuRs232Troubleshooting' => 'O rádio está a receber comandos mas não responde. Quase sempre é uma destas causas:\n\n- **A tomada CAT é RS-232.** Precisa de um adaptador USB-série e de um cabo DB-9 direto — um cabo null-modem troca as linhas, e o rádio nunca recebe nada.\n- **O CAT RTS tem de estar OFF no rádio.** Com ele ativo, o rádio espera por uma linha de handshake que a app mantém em nível baixo, a menos que **Manter RTS alto** esteja ativado em Configurações Avançadas.\n- **A velocidade tem de corresponder** ao menu CAT RATE do rádio. Se não corresponder, o rádio devolve lixo ou nada, e nunca um erro.\n- **Outra app pode estar a ocupar a porta**: o WSJT-X, o fldigi e o rigctld mantêm-na todos aberta.\n\nEsta entrada foi escrita a partir de documentação CAT publicada e não foi testada com um destes rádios. Se funcionar só em parte, vale a pena reportar.',
			'settings.station.yaesuUsbTroubleshooting' => 'O rádio está a receber comandos mas não responde. Quase sempre é uma destas causas:\n\n- **Use a primeira das duas portas USB do rádio.** O CAT está normalmente na primeira (a porta COM **Enhanced** no Windows); a segunda (**Standard**) é para PTT e manipulação. O seletor aponta para a primeira sempre que consegue distinguir as duas.\n- **CAT RTS desativado no rádio, ou Manter RTS alto ativado.** Com o menu **CAT RTS** do rádio ativo, este fica em silêncio enquanto o RTS está baixo — pode responder uma vez quando a porta abre, e depois nada. Escolher a porta USB do próprio rádio ativa **Manter RTS alto** em Configurações Avançadas. Num Digirig, SignaLink ou na maioria dos cabos caseiros o RTS é o PTT, e mantê-lo alto põe o seu transmissor a transmitir: em vez disso, desative o CAT RTS no rádio.\n- **A velocidade tem de corresponder** ao menu CAT RATE do rádio. Se não corresponder, o rádio devolve lixo ou nada, e nunca um erro.\n- **Outra app pode estar a ocupar a porta**: o WSJT-X, o fldigi e o rigctld mantêm-na todos aberta.',
			'settings.station.k4SerialNotes' => 'Ligue a tomada USB-B (PC) traseira do K4. Tanto USB-PC1 como USB-PC2 servem para CAT; escolha uma porta livre e use a mesma velocidade da configuração Serial USB-PCn: Baud Rate do rádio. Esta app preenche 38400; altere se necessário. Outra app tem de usar a outra porta ou a Ethernet.\n\nEsta ligação controla o rádio e os seus keyers; não envia áudio para esta app.',
			'settings.station.k4TcpNotes' => 'Ligue a tomada Ethernet do K4 à sua rede local. Insira o nome de anfitrião ou o endereço IP dele e a porta CAT 9200. Esta app usa o mesmo anfitrião na porta fixa 9201 quando um panadapter ou waterfall está visível; alterar a porta CAT não altera a porta do espectro.\n\nO espectro mostra o recetor principal. Os controlos de zoom, ajuste de referência e velocidade afetam apenas a visualização desta app. O streaming de áudio não é suportado.',
			'settings.station.k4PowerTimeout' => 'A potência do K4 não foi alterada porque o rádio não confirmou a sua gama de potência de saída. Tente novamente.',
			'settings.station.k4RemoteNotes' => 'Ative o acesso remoto no seu K4 e insira a palavra-passe de rede dele. Main e Sub partilham uma única ligação encriptada para controlo do rádio e espectro. A porta predefinida é 9204; insira a sua porta reencaminhada quando ligar remotamente.\n\nA reprodução de áudio e o streaming do microfone não são suportados.',
			'settings.station.k4ReceiverMain' => 'Main',
			'settings.station.k4ReceiverSub' => 'Sub',
			'settings.station.k4SubReceiverOff' => 'O recetor Sub do K4 está desligado',
			'settings.station.k4RemotePasswordRequired' => 'Insira a palavra-passe de rede do K4 para ligar de forma segura.',
			'settings.station.k4RemoteHandshakeFailed' => 'O K4 não conseguiu estabelecer uma ligação segura. Verifique a palavra-passe de rede e as configurações de acesso remoto dele.',
			'settings.station.k4RemoteUnreachable' => 'Não foi possível alcançar a ligação segura do K4. Verifique o endereço, a porta e as configurações de acesso remoto dele.',
			'settings.station.k4PowerRange' => 'A potência do K4 tem de ser de 0,1–110 W, ou de 0,0001–0,01 W quando a saída em miliwatts do transverter está ativa.',
			'settings.station.k3CwVoxOff' => 'O VOX está desativado para CW, por isso o rádio emite apenas o sidetone. Toque em VOX no rádio para ir ao ar.',
			'settings.station.elecraftTroubleshootingTitle' => 'Se o rádio estabelecer ligação mas não mostrar a frequência',
			'settings.station.elecraftTroubleshooting' => 'Os rádios Elecraft falam CAT Kenwood, e tanto um KX2 como um KX3 já foram testados desta forma — VFO nos dois sentidos, mudança de modo e batimento zero em CW, tudo a funcionar.\n\nSe o rádio não responder, quase sempre é uma destas causas:\n\n- **A velocidade tem de corresponder** à definida em **RS232** no menu do rádio. Estes rádios vêm de fábrica a 38400. Se não corresponder, o rádio devolve lixo ou nada, e nunca um erro.\n- **Outra app pode estar a ocupar a porta**: o WSJT-X, o fldigi e o rigctld mantêm-na todos aberta.\n\n**Se a frequência estiver certa mas o modo estiver errado**, diga-nos. As entradas do KX2 e do KX3 leem o modo numa posição da resposta de estado do rádio que fixámos a partir dos rádios que vimos, e um firmware que o coloque noutro sítio só chega até nós através de um relatório.\n\nSobre o K3 ainda não recebemos relatórios, nem num sentido nem no outro, por isso diga-nos o que acontece se usar um. O K4 tem a sua própria entrada.',
			'settings.station.lab599TroubleshootingTitle' => 'Se o rádio estabelecer ligação mas não mostrar a frequência',
			'settings.station.lab599Troubleshooting' => 'A gama TX-500 fala CAT Kenwood. A frequência e o modo foram testados através de um LiNK500MP; a potência e os medidores foram escritos a partir da referência CAT da Lab599, por isso reporte o que acontecer, corra bem ou mal.\n\n- **A velocidade tem de corresponder** à configuração CAT do rádio, 9600 a menos que a tenha alterado. Se não corresponder, o rádio devolve lixo ou nada, e nunca um erro.\n- **Escolha o protocolo CAT no rádio.** TS-2000 cobre frequência, modo e potência. LAB599 permite ainda à app mudar o rádio para DIG, vê-lo transmitir em DIG e ler a tensão de alimentação.\n- **Através de um LiNK500MP**, pressione e mantenha pressionado o botão do VFO durante cerca de três segundos para passar o controlo CAT à interface.\n- **Defina o modo do LiNK500MP para a ligação**: Modo 3 para Bluetooth, Modo 4 para Bluetooth LE. Em qualquer outro modo, uma procura Bluetooth LE não o encontra.\n- **Por Bluetooth**, o LiNK500MP emparelha como duas portas série e só uma transporta o CAT. Se o rádio ficar em silêncio, escolha a outra.',
			'settings.station.lab599TroubleshootingIos' => 'A gama TX-500 fala CAT Kenwood. A frequência e o modo foram testados através de um LiNK500MP; a potência e os medidores foram escritos a partir da referência CAT da Lab599, por isso reporte o que acontecer, corra bem ou mal.\n\n- **Defina o LiNK500MP para o Modo 4**, o seu modo Bluetooth LE, antes de o procurar. Em qualquer outro modo, um iPhone ou iPad não o consegue encontrar.\n- **Passe o controlo CAT ao LiNK500MP**: pressione e mantenha pressionado o botão do VFO do rádio durante cerca de três segundos.\n- **Escolha o protocolo CAT no rádio.** TS-2000 cobre frequência, modo e potência. LAB599 permite ainda à app mudar o rádio para DIG, vê-lo transmitir em DIG e ler a tensão de alimentação.',
			'settings.station.rgoTroubleshootingTitle' => 'Se o rádio estabelecer ligação mas não mostrar a frequência',
			'settings.station.rgoTroubleshooting' => 'O RGO ONE fala CAT Kenwood pela sua porta USB, com firmware 1.11 ou posterior (o menu 37 mostra o seu). A frequência, o modo, a transmissão, a potência, o S-meter e a manipulação de CW foram todos testados no rádio.\n\n- **Use a porta USB.** Aparece como uma porta série e responde a qualquer velocidade: o menu 22 define apenas a velocidade da porta CAT TTL traseira.\n- **Deixe Manter RTS alto e Manter DTR alto desativados** (em Configurações Avançadas). Com os menus 32 e 33 ativos, o rádio manipula CW a partir do DTR e transmite com o RTS.\n- **Outra app pode estar a ocupar a porta**: o WSJT-X, o fldigi e o rigctld mantêm-na todos aberta.',
			'settings.station.kenwoodTroubleshootingTitle' => 'Se o rádio estabelecer ligação mas não mostrar a frequência',
			'settings.station.kenwoodTroubleshooting' => 'Este driver está comprovado com os TS-590SG e TS-480 da Kenwood, os QMX e QCX-mini da QRP Labs, e os KX2 e KX3 da Elecraft. O resto da gama foi escrito a partir de referências CAT publicadas, por isso reporte o que acontecer, corra bem ou mal.\n\nSe o rádio não responder, quase sempre é uma destas causas:\n\n- **A velocidade tem de corresponder** ao menu CAT do rádio. Se não corresponder, o rádio devolve lixo ou nada, e nunca um erro.\n- **Outra app pode estar a ocupar a porta**: o WSJT-X, o fldigi e o rigctld mantêm-na todos aberta.\n- **Alguns rádios precisam de ter o CAT ativado** no menu antes de darem qualquer resposta.\n- **Os rádios Kenwood esperam pelo RTS**: a porta CAT deles usa-o como handshake, por isso Manter RTS alto (em Configurações Avançadas) tem de estar ativado. Uma ligação configurada antes de esta opção passar a estar ativada por predefinição pode tê-la desativada. Num Digirig ou noutro cabo que acione o PTT a partir do RTS, desative-a, ou o rádio transmite.\n\n**Vários front-ends SDR falam este mesmo protocolo**, por isso vale a pena experimentar esta entrada também com eles; os rádios Elecraft estão listados à parte, em Elecraft. Se a frequência estiver certa mas o modo estiver errado ou em falta, essa é a única parte que difere ao longo da gama — a app deduz o modo a partir do rádio e, se não conseguir, pergunta-lhe diretamente, por isso o modo pode simplesmente chegar com atraso.',
			'settings.station.statusConnected' => 'Ligado',
			'settings.station.statusLost' => 'Sem ligação',
			'settings.station.notConfigured' => 'Não configurado',
			'settings.station.currentConfiguration' => 'Configuração Atual',
			'settings.station.so2rRadioName' => ({required Object radio, required Object name}) => '${radio}: ${name}',
			'settings.station.so2rQueueMessages' => 'Mensagens em fila em vez de interromper',
			'settings.station.so2rQueueMessagesDescription' => 'Com dois rádios, uma mensagem para um espera enquanto o outro está a transmitir, em vez de o interromper.',
			'settings.station.so2rSwitch' => 'Comutador SO2R',
			'settings.station.so2rSwitchBuiltIn' => ({required Object radio}) => 'Integrado em ${radio}',
			'settings.station.so2rSwitchComputer' => 'Este Computador',
			'settings.station.so2rSwitchSettings' => 'Configurações do comutador SO2R',
			'settings.station.so2rStereo' => 'Estéreo: Rádio A à esquerda, Rádio B à direita',
			'settings.station.so2rListenWhileTransmitting' => 'Escutar o outro rádio durante a transmissão',
			'settings.station.noRadioBSelected' => 'Nenhum Rádio B selecionado',
			'settings.station.radioMode' => 'Modo do Rádio',
			'settings.station.keyerNotSupported' => 'Não suportado pelo rádio atual',
			'settings.station.catControlPreferences' => 'Preferências do Controlo CAT',
			'settings.station.chooseTransceiver' => 'Escolher rádio',
			'settings.station.configurationSection' => 'Mais detalhes',
			'settings.station.noTransceiverSelected' => 'Nenhum rádio selecionado',
			'settings.station.makeMainVfo' => ({required Object name}) => 'Usar ${name} para o VFO Principal',
			'settings.station.sectionTransceivers' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, zero: 'Nenhum rádio', one: '${count} rádio', other: '${count} rádios', ), 
			'settings.station.sectionAntennas' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} antena', other: '${count} antenas', ), 
			'settings.station.sectionOtherEquipment' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} outro dispositivo', other: '${count} outros dispositivos', ), 
			'settings.station.equipmentInventory' => 'Inventário de Equipamento',
			'settings.station.equipmentInUse' => 'Controlos do Rádio',
			'settings.station.noTransceiver' => 'Nenhum',
			'settings.station.peerRadioNotAvailable' => 'Indisponível',
			'settings.station.peerRadioOnDevice' => ({required Object device}) => 'Em ${device}',
			'settings.station.peerRadioElsewhereTitle' => ({required Object radio}) => '${radio} está noutro dispositivo',
			'settings.station.peerRadioElsewhereMessage' => ({required Object device}) => 'Este rádio está ligado a ${device}. A ligação e as configurações dele são definidas nesse dispositivo.',
			'settings.station.antennaInUse' => 'Antena em Uso',
			'settings.station.loggedKey' => 'Manipulador em Uso',
			'settings.station.chooseLocationSource' => 'Escolher de onde vem a localização',
			'settings.station.locationFromThis' => ({required Object name}) => 'Obter a localização de ${name}',
			'settings.station.systemLocation.windows' => 'Serviços de Localização do Windows',
			'settings.station.systemLocation.macos' => 'Serviços de Localização do macOS',
			'settings.station.systemLocation.linux' => 'Serviços de Localização do Linux',
			'settings.station.systemLocation.browser' => 'Localização do Navegador',
			'settings.station.systemLocation.device' => 'Localização do Dispositivo',
			'settings.station.scopeInUse' => 'Origem do Espectro',
			'settings.station.scopeRadiosOwn' => 'O scope do próprio rádio',
			'settings.station.split' => 'Split',
			'settings.station.splitSwap' => 'Trocar A/B',
			'settings.station.splitCopy' => 'Copiar A para B',
			'settings.station.splitMode' => 'Modo',
			'settings.station.splitNormal' => 'Normal',
			'settings.station.splitNormalDetail' => 'Normal (RX em A, TX e sintonia em B)',
			'settings.station.splitRunning' => 'Em run',
			'settings.station.splitRunningDetail' => 'Em run (RX e sintonia em A, TX em B)',
			'settings.station.secondReceiver' => 'Segundo Recetor',
			'settings.station.secondReceiverFollows' => 'Segundo Recetor Segue',
			'settings.station.secondReceiverFollowsNothing' => 'Nada, sintonizado à parte',
			'settings.station.secondReceiverFollowsReceive' => 'A frequência de receção',
			'settings.station.secondReceiverFollowsTransmit' => 'A frequência de transmissão',
			'settings.station.keyInUse' => 'Manipulação de CW',
			'settings.station.phoneKeying' => 'Manipulação de Fonia',
			'settings.station.phoneKeyingNone' => 'Nenhuma',
			'settings.station.phoneKeyingRadio' => ({required Object radio}) => 'Memórias em ${radio}',
			'settings.station.phoneKeyingComputer' => 'Áudio neste computador',
			'settings.station.phoneKeyingComputerWords' => 'Áudio e palavras neste computador',
			'settings.station.phoneKeyingOff' => 'A manipulação de fonia está desativada',
			'settings.station.computerVoiceSettings' => 'Áudio do Computador',
			'settings.station.cwKeyingOptions' => 'Opções de Manipulação de CW',
			'settings.station.noneSelected' => 'Nenhum',
			'settings.station.moreSettings' => 'Mais Configurações',
			'settings.station.icomCivTroubleshootingTitle' => 'Se aparecerem duas portas série para o mesmo rádio',
			'settings.station.icomCivTroubleshooting' => 'Vários rádios Icom, entre eles o IC-705, apresentam **duas** portas série USB ao mesmo tempo (a Icom chama-lhes Port A e Port B), ambas definidas para CI-V por predefinição. Nem esta app nem o seu sistema operativo as conseguem distinguir além disso: o mesmo ID de fabricante/produto USB aparece simplesmente duas vezes, por vezes marcado aqui com o sufixo `#2`. **A Port A é normalmente a certa** — em geral a primeira que o seu sistema operativo ou navegador lista, e sempre que esta app consegue distinguir as duas portas marca essa como sugerida. Se os comandos saírem e o rádio nunca responder, experimente a seguir a outra porta.',
			'settings.station.civAddressTroubleshootingTitle' => 'Se o rádio nunca responder',
			'settings.station.civAddressTroubleshooting' => '- **O endereço CI-V tem de corresponder** ao menu do rádio. Esta entrada preenche o endereço de fábrica do modelo, mas é precisamente num rádio que partilha um barramento CI-V que esse endereço costuma ser alterado. Uma trama enviada para o endereço errado é ignorada em silêncio, o que parece exatamente um cabo avariado.\n- **A velocidade tem de corresponder** ao CI-V BAUD RATE do rádio (em USB, CI-V USB Baud Rate). Defina no rádio o mesmo número mostrado aqui, **não Auto**. Em Auto alguns rádios, entre eles o IC-7300, estabelecem ligação e depois deixam de responder ao fim de cerca de um minuto.\n- **Outra app pode estar a ocupar a porta**: o WSJT-X, o fldigi e o rigctld mantêm-na todos aberta.',
			'settings.station.civAddressFixedSpeedTroubleshooting' => ({required Object speed}) => '- **O endereço CI-V tem de corresponder** ao menu do rádio. Esta entrada preenche o endereço de fábrica do modelo, mas é precisamente num rádio que partilha um barramento CI-V que esse endereço costuma ser alterado. Uma trama enviada para o endereço errado é ignorada em silêncio, o que parece exatamente um cabo avariado.\n${speed}\n- **Outra app pode estar a ocupar a porta**: o WSJT-X, o fldigi e o rigctld mantêm-na todos aberta.',
			'settings.station.icomUsbSpeedFollows' => '- **Não há velocidade a definir.** Por USB este rádio fala à velocidade que o computador usar, e esta entrada usa sempre 115200, a velocidade de que o scope precisa.',
			'settings.station.ic7610UsbSpeed' => '- **Defina CI-V USB Baud Rate para 115200**, a velocidade que esta entrada usa sempre, porque o scope precisa dela — **não Auto**. Um rádio definido para qualquer outra velocidade responde com silêncio.',
			'settings.station.civTransceiveTitle' => 'Se a app demorar a acompanhar o rádio',
			'settings.station.civTransceive' => 'Se a app demorar vários segundos a mostrar uma mudança de frequência ou de modo feita no rádio, ative a configuração **CI-V Transceive** do rádio (na maioria dos modelos atuais, em SET > Connectors > CI-V). Com ela ativada, o rádio reporta cada mudança no momento em que acontece. Com ela desativada, a app só vê uma mudança na próxima vez que perguntar, de poucos em poucos segundos.',
			'settings.station.ic7300Mk2Note' => '\n- O **IC-7300 MK2** vem de fábrica com o endereço `B6`, não com o `94` aqui preenchido — escolha antes a entrada IC-7300 MK2.',
			'settings.station.ic705PortNote' => '\n- O **IC-705** apresenta duas portas série USB, ambas com o nome do rádio. O CI-V está na **primeira**, para a qual o seletor aponta sempre que consegue distinguir as duas.',
			'settings.station.ic7760PortNote' => '\n- O **IC-7760** fala CI-V na **Port A** das duas portas série USB que apresenta.',
			'settings.station.x6100PortNote' => '\n- O **X6100** fala CI-V na sua porta **DEV** — a segunda das duas portas série que apresenta, e aquela para a qual o seletor aponta.',
			'settings.station.rigctldTroubleshootingTitle' => 'Se a app não conseguir estabelecer ligação',
			'settings.station.rigctldTroubleshooting' => 'Isto liga-se a um **daemon rigctld executado por si**, não diretamente ao rádio — o backend do Hamlib fala com o rádio e suporta centenas de modelos.\n\n- **O daemon já tem de estar em execução**, ex. `rigctld -m 1035 -r /dev/ttyUSB0`. Encontre o número de modelo do seu rádio com `rigctl -l`.\n- **A partir de outra máquina**, inicie-o com `-T 0.0.0.0`: por predefinição o rigctld só aceita ligações da máquina onde está em execução.\n- **A porta** é 4532, a menos que tenha iniciado o daemon com `-t`.\n- Depois de estabelecida a ligação, a falta de frequência normalmente significa que o próprio daemon não consegue chegar ao rádio. Teste-o com `rigctl -m 2 f` na máquina do daemon.',
			'settings.station.flrigTroubleshootingTitle' => 'Se a app não conseguir estabelecer ligação',
			'settings.station.flrigTroubleshooting' => 'Isto liga a um **programa flrig executado por si**, não diretamente ao rádio — o flrig fala com o rádio e suporta a maioria das marcas e modelos.\n\n- **O flrig já tem de estar em execução**, com o rádio configurado e ligado.\n- **A porta** é 12345, a menos que a tenha alterado na configuração do flrig (Config → Setup → Server).\n- **A partir de outra máquina**, certifique-se de que o servidor do flrig está acessível. Escuta em todas as interfaces, mas a sua firewall pode não concordar.\n- Depois de ligado, a falta de frequência significa normalmente que o próprio flrig não consegue comunicar com o rádio. Verifique se o mostrador do flrig acompanha o botão de sintonia.',
			'settings.station.hrdTroubleshootingTitle' => 'Se a app não conseguir estabelecer ligação',
			'settings.station.hrdTroubleshooting' => 'Isto liga ao **Rig Control do Ham Radio Deluxe, em execução no seu computador**, não diretamente ao rádio — é o HRD que fala com o rádio.\n\n- **O Rig Control já tem de estar em execução** e ligado ao rádio.\n- **O respetivo servidor IP tem de estar ativado.** O Rig Control só comunica com outros programas através dele.\n- **A porta** é 7809, a menos que a tenha alterado nas configurações do servidor IP.\n- **A partir de outra máquina**, certifique-se de que a sua firewall deixa passar a ligação.\n\nEsta entrada foi escrita a partir de descrições publicadas do protocolo do HRD e não foi testada com o HRD. Se funcionar só em parte, vale a pena reportar.',
			'settings.station.n3fjpTroubleshootingTitle' => 'Se a app não conseguir estabelecer ligação',
			'settings.station.n3fjpTroubleshooting' => 'Isto liga a **um programa de registo N3FJP em execução no seu computador**, não diretamente ao rádio — é o N3FJP que fala com o rádio.\n\n- **A API do programa tem de estar ativada**: Settings → Application Program Interface, assinale **TCP API Enabled**.\n- **A porta** é 1100, a menos que a tenha alterado aí.\n- **O N3FJP tem de ter uma interface de rádio configurada** para seguir ou sintonizar o rádio. Sem ela, só reporta o que é teclado na sua janela de entrada.\n- O N3FJP só reporta banda, modo e frequência: nem potência, nem estado de transmissão.\n\nEsta entrada foi escrita a partir da API publicada do N3FJP e não foi testada com o N3FJP. Se funcionar só em parte, vale a pena reportar.',
			'settings.station.commanderTroubleshootingTitle' => 'Se a app não conseguir estabelecer ligação',
			'settings.station.commanderTroubleshooting' => 'Isto liga ao **DXLab Commander, em execução no seu computador**, não diretamente ao rádio — é o Commander que fala com o rádio.\n\n- **O Commander já tem de estar em execução** e ligado ao rádio.\n- **O respetivo serviço de rede tem de estar ativado**: o botão **Net Serv** no painel Radio da janela Configuration do Commander.\n- **A porta** é 52002, a terceira porta do bloco que começa na **Base Port** do Net Serv (52000, a menos que a tenha alterado).\n- **A partir de outra máquina**, certifique-se de que a sua firewall deixa passar a ligação.\n\nEsta entrada foi escrita a partir das mensagens TCP publicadas do Commander e não foi testada com o Commander. Se funcionar só em parte, vale a pena reportar.',
			'settings.station.ic705TroubleshootingTitle' => 'Se o rádio nunca responder',
			'settings.station.ic705Troubleshooting' => 'O rádio tem uma **única** sessão de controlo remoto. Quando o login é ignorado, quase sempre há outra coisa a usá-la.\n\n- **Feche qualquer outro cliente.** O wfview ou o RS-BA1 ligado ao mesmo rádio ocupa essa única sessão, e o login aqui é simplesmente ignorado enquanto isso acontecer.\n- **Verifique as configurações de rede do rádio.** A WLAN tem de estar ativada, o rádio tem de estar na mesma rede, e a função de controlo remoto (Network) tem de estar ativada.\n- **As portas têm de corresponder** à Control Port e à Serial Port (UDP) do rádio, ou às portas reencaminhadas para elas. Uma porta errada é recebida com silêncio, tal como um rádio desligado.\n- **Desative e volte a ativar a WLAN do rádio** se continuar bloqueado. Isso limpa de forma fiável uma sessão presa no rádio.\n\nUma **palavra-passe errada é recusada explicitamente**, não é recebida com silêncio. Se chegou aqui em vez de receber uma mensagem de "rejeitado", o problema não é a palavra-passe.',
			'settings.station.icomLanTroubleshooting' => 'O rádio tem uma **única** sessão de controlo remoto. Quando o login é ignorado, quase sempre há outra coisa a usá-la.\n\n- **Feche qualquer outro cliente.** O wfview, o RS-BA1 ou o Remote Utility da Icom ligado ao mesmo rádio ocupa essa única sessão, e o login aqui é simplesmente ignorado enquanto isso acontecer.\n- **Verifique as configurações de rede do rádio.** A porta LAN tem de estar ligada à mesma rede que este dispositivo, o **Network Control** tem de estar ativado, e o utilizador e a palavra-passe têm de estar configurados como utilizador de rede no rádio.\n- **As portas têm de corresponder** à Control Port e à Serial Port (UDP) do rádio, ou às portas reencaminhadas para elas. Uma porta errada é recebida com silêncio, tal como um rádio desligado.\n- **Se ligar mas nunca responder**, o endereço CI-V aqui tem de corresponder ao menu CI-V ADDRESS do rádio. Esta entrada pré-preenche o endereço com que o modelo sai de fábrica.\n- **Desligue e volte a ligar o rádio** se continuar bloqueado.',
			'settings.station.statusStale' => 'Não responde',
			_ => null,
		} ?? switch (path) {
			'settings.station.statusDisconnected' => 'Não ligado',
			'settings.station.statusConnecting' => 'A ligar…',
			'settings.station.statusDisconnecting' => 'A desligar…',
			'settings.station.statusError' => 'A ligação falhou',
			'settings.station.currentRadioSettings' => 'Configurações atuais do rádio',
			'settings.station.antennaBands' => 'Bandas',
			'settings.station.antennaType' => 'Tipo de antena',
			'settings.station.antennaTypeRequired' => 'Escolha um tipo de antena',
			'settings.station.antennaTypes.dipole' => 'Dipolo',
			'settings.station.antennaTypes.vertical' => 'Vertical',
			'settings.station.antennaTypes.yagiBeam' => 'Yagi / Direcional',
			'settings.station.antennaTypes.loop' => 'Loop',
			'settings.station.antennaTypes.longWire' => 'Fio Longo / EFHW',
			'settings.station.antennaTypes.otherType' => 'Outro',
			'settings.station.keyType' => 'Tipo de manipulador',
			'settings.station.keyTypeRequired' => 'Escolha um tipo de manipulador',
			'settings.station.keyTypes.straight' => 'Manipulador Vertical',
			'settings.station.keyTypes.sideswiper' => 'Sideswiper',
			'settings.station.keyTypes.bug' => 'Bug (semiautomático mecânico)',
			'settings.station.keyTypes.fullyAutomatic' => 'Keyer totalmente automático',
			'settings.station.keyTypes.singlePaddle' => 'Paddle Simples',
			'settings.station.keyTypes.dualPaddle' => 'Paddle Duplo',
			'settings.station.keyTypes.computerDriven' => 'Controlado por Computador',
			'settings.station.keyTypes.otherType' => 'Outro',
			'settings.station.softwareIntermediaries' => 'Programas Intermediários',
			'settings.station.otherBrands' => 'Outras Marcas',
			'settings.station.otherEquipment' => 'Outro Equipamento (Antenas, Manipuladores, etc.)',
			'settings.station.developmentTools' => 'Ferramentas de Desenvolvimento',
			'settings.station.newAntenna' => 'Nova Antena',
			'settings.station.newKey' => 'Novo Manipulador',
			'settings.station.newKeyer' => 'WinKeyer (K1EL ou compatível)',
			'settings.station.newMidiController' => 'Controlador MIDI',
			'settings.station.newGpsReceiver' => 'Recetor GPS (USB, Série ou Rede)',
			'settings.station.newGpsd' => 'gpsd (GPS Daemon)',
			'settings.station.midi.name' => 'Nome',
			'settings.station.midi.device' => 'Dispositivo',
			'settings.station.midi.deviceNone' => 'Escolha um dispositivo',
			'settings.station.midi.deviceMissing' => ({required Object name}) => '${name} (não ligado)',
			'settings.station.midi.statusConnected' => 'Ligado',
			'settings.station.midi.statusWaiting' => 'Não ligado — ligue o cabo ou ligue o dispositivo',
			'settings.station.midi.statusNoDevice' => 'Escolha o dispositivo que corresponde a este controlador',
			'settings.station.midi.statusUnavailable' => 'O MIDI não está disponível neste dispositivo',
			'settings.station.midi.statusFailed' => ({required Object message}) => 'Não foi possível abri-lo: ${message}',
			'settings.station.midi.lastMessage' => 'Última mensagem',
			'settings.station.midi.lastNone' => 'Mova um controlo para ver o que envia',
			'settings.station.midi.notMapped' => 'não mapeado',
			'settings.station.midi.shortcut' => ({required Object command}) => 'atalho ${command}',
			'settings.station.midi.sectionRadioA' => 'Rádio A',
			'settings.station.midi.sectionRadioB' => 'Rádio B',
			'settings.station.midi.radioBNeedsSo2r' => 'Os controlos do Rádio B só atuam com o SO2R ativado.',
			'settings.station.midi.sectionKeying' => 'Mensagens',
			'settings.station.midi.learn' => 'Aprender',
			'settings.station.midi.learning' => 'Mova um controlo…',
			'settings.station.midi.clear' => 'Limpar',
			'settings.station.midi.unmapped' => '—',
			'settings.station.midi.needsButton' => 'Precisa de um botão ou pad — experimente outro',
			'settings.station.midi.needsEncoder' => 'Precisa de um botão rotativo que envie CC — experimente outro',
			'settings.station.midi.needsFader' => 'Precisa de um botão rotativo ou cursor deslizante — experimente outro',
			'settings.station.midi.coding' => 'Codificação',
			'settings.station.midi.codings.relative' => 'Relativa (auto)',
			'settings.station.midi.codings.twos' => 'Relativa (complemento para dois)',
			'settings.station.midi.codings.offset64' => 'Relativa (desvio de 64)',
			'settings.station.midi.codings.sign' => 'Relativa (bit de sinal)',
			'settings.station.midi.codings.absolute' => 'Botão rotativo absoluto',
			'settings.station.midi.step' => 'Passo',
			'settings.station.midi.stepCw' => 'Passo em CW',
			'settings.station.midi.pttHold' => 'Manter',
			'settings.station.midi.pttToggle' => 'Alternar',
			'settings.station.midi.pttMode' => 'Modo do PTT',
			'settings.station.midi.settingsFor' => ({required Object target}) => 'Configurações de ${target}',
			'settings.station.midi.control.cc' => ({required Object number, required Object channel}) => 'CC ${number} · canal ${channel}',
			'settings.station.midi.control.note' => ({required Object number, required Object channel}) => 'Nota ${number} · canal ${channel}',
			'settings.station.midi.control.pb' => ({required Object channel}) => 'Pitch bend · canal ${channel}',
			'settings.station.midi.targets.vfoCoarse' => 'VFO Grosso',
			'settings.station.midi.targets.vfoFine' => 'VFO Fino',
			'settings.station.midi.targets.ptt' => 'PTT',
			'settings.station.midi.targets.power' => 'Potência',
			'settings.station.midi.targets.wpm' => 'Velocidade do Keyer',
			'settings.station.midi.targets.bandUp' => 'Subir Banda',
			'settings.station.midi.targets.bandDown' => 'Descer Banda',
			'settings.station.midi.targets.modeNext' => 'Modo Seguinte',
			'settings.station.midi.targets.passbandLow' => 'Limite Inferior da Banda Passante',
			'settings.station.midi.targets.passbandHigh' => 'Limite Superior da Banda Passante',
			'settings.station.midi.targets.afGain' => 'Ganho de AF',
			'settings.station.midi.targets.rfGain' => 'Ganho de RF',
			'settings.station.midi.targets.mute' => 'Silenciar',
			'settings.station.midi.targets.message' => ({required Object n}) => 'Mensagem ${n}',
			'settings.station.midi.targets.stop' => 'Parar a Transmissão',
			'settings.station.midi.ignored.noRadio' => 'sem rádio',
			'settings.station.midi.ignored.so2rOff' => 'o SO2R está desativado',
			'settings.station.midi.ignored.dataMode' => 'sem sintonia num modo Digital',
			'settings.station.midi.ignored.noPtt' => 'este rádio não tem PTT que a app possa acionar',
			'settings.station.midi.ignored.notPhone' => 'o PTT só é acionado em modos de fonia',
			'settings.station.midi.ignored.keyedElsewhere' => 'já acionado por outra via — não foi alterado',
			'settings.station.midi.ignored.unsupported' => 'o rádio não o reporta',
			'settings.station.midi.ignored.noMovement' => 'sem movimento',
			'settings.station.midi.ignored.muteNeedsAf' => 'este rádio silencia através do ganho de AF — mova primeiro o controlo Ganho de AF uma vez',
			'settings.station.keyViaRadio' => ({required Object radio}) => 'Keyer CAT em ${radio}',
			'settings.station.keyOnDevice' => ({required Object device}) => 'Manipulador em ${device}',
			'settings.station.trackStationInfo' => 'Registar Informações da Estação em cada QSO',
			'settings.station.includeStationInfoInAdif' => 'Incluir nas exportações ADIF',
			'settings.station.whatToTrack' => 'O que registar?',
			'settings.station.trackFieldRig' => 'Rádio',
			'settings.station.trackFieldPower' => 'Potência',
			'settings.station.watts' => 'Watts',
			'settings.station.trackFieldAntenna' => 'Antena',
			'settings.station.trackFieldKey' => 'Manipulador de CW',
			'settings.station.placeholderConnectDelay' => 'Atraso de ligação (ms)',
			'settings.station.placeholderConnectDelayDescription' => 'Quanto tempo demora o handshake simulado. Em branco ou 0 liga instantaneamente.',
			'settings.station.placeholderDropAfter' => 'Desligar após (segundos)',
			'settings.station.placeholderDropAfterDescription' => 'Fecha a ligação sozinho, para testar o processo de religação. Em branco ou 0 nunca desliga.',
			'settings.station.placeholderFailConnect' => 'Falhar sempre a ligação',
			'settings.station.placeholderConnectFailure' => 'Este equipamento recebeu instruções para recusar a ligação',
			'settings.station.placeholderFreq' => 'Frequência (kHz)',
			'settings.station.placeholderFreqDescription' => 'Onde este rádio começa. Depois, reporta a frequência para a qual a app o sintonizar.',
			'settings.station.placeholderMode' => 'Modo',
			'settings.station.placeholderModeDescription' => 'O modo em que este rádio começa, ex. USB, CW, FT8.',
			'settings.station.placeholderPower' => 'Potência (watts)',
			'settings.station.placeholderPurpose' => 'Use este rádio para indicar que equipamento está a usar, para efeitos de registo',
			'settings.station.placeholderReplyDelay' => 'Atraso de resposta (ms)',
			'settings.station.placeholderReplyDelayDescription' => 'Quanto tempo este rádio demora a reportar uma alteração. Em branco ou 0 responde de imediato.',
			'settings.station.cwKeyerField' => 'Keyer de CW por CAT',
			'settings.station.cwKeyerFieldDescription' => 'Se este rádio manipula CW a partir de texto por CAT. Desativado para um rádio que a app não conhece.',
			'settings.station.voiceMemories' => 'Memórias de voz',
			'settings.station.voiceMemoriesDescription' => 'Quantas memórias de voz o rádio reproduz por CAT. 0 para nenhuma.',
			'settings.station.voiceMemoriesInvalid' => 'Um número inteiro, 0 ou mais',
			'settings.station.provides' => 'Disponibiliza',
			'settings.station.providesScope' => 'Scope de Banda',
			'settings.station.providesKeyer' => 'Keyer de CW',
			'settings.station.providesVoice' => 'Keyer de Voz',
			'settings.station.providesSwitch' => 'Comutador de Antenas',
			'settings.station.providesRotator' => 'Rotor',
			'settings.station.providesAudioMixer' => 'Misturador de Áudio',
			'settings.station.providesSo2rController' => 'Controlador SO2R',
			'settings.station.providesAntenna' => 'Antena',
			'settings.station.providesKey' => 'Manipulador de CW',
			'settings.station.yaesuMeterCapture' => 'Capturar leituras dos medidores',
			'settings.station.yaesuBinaryMeterCaptureDescription' => 'Lê o medidor de potência de saída e o indicador de ROE alta do rádio durante a transmissão e escreve os valores brutos no registo. Serve para construir a escala que a Yaesu não publica — os valores não são mostrados como medidores.',
			'settings.station.kenwoodMeterCaptureDescription' => 'Lê o S-meter do rádio durante a receção e os medidores de potência, ROE, COMP e ALC durante a transmissão, e escreve os valores brutos no registo. Serve para construir as escalas que a Kenwood não publica.',
			'settings.station.yaesuMeterCaptureDescription' => 'Lê os medidores PO, ROE e ALC do rádio durante a transmissão e escreve os valores brutos no registo. Serve para construir a escala que a Yaesu não publica — os valores não são mostrados como medidores.',
			'settings.station.telemetryInterval' => 'Intervalo de leitura dos medidores (ms)',
			'settings.station.telemetryIntervalDescription' => 'Com que frequência ler os medidores do rádio durante a transmissão. Deixe em branco para o mais rápido que esta ligação suporta, até 200 ms.',
			'settings.station.telemetryIntervalInvalid' => ({required Object min, required Object max}) => 'Um número inteiro de milissegundos, de ${min} a ${max}',
			'settings.station.pollInterval' => 'Intervalo de consulta em repouso (ms)',
			'settings.station.pollIntervalDescription' => ({required Object fallback}) => 'Com que frequência perguntar ao rádio a frequência e o modo enquanto nenhum deles muda. Deixe em branco para ${fallback} ms.',
			'settings.station.pollIntervalInvalid' => ({required Object min, required Object max}) => 'Um número inteiro de milissegundos, de ${min} a ${max}',
			'settings.station.ratedPower' => 'Potência nominal (W)',
			'settings.station.ratedPowerDescription' => 'O que este rádio debita com excitação máxima. O seu programa SDR define a potência como uma fração dela. Deixe em branco para 100 W.',
			'settings.station.ratedPowerInvalid' => ({required Object max}) => 'Um número inteiro de watts, de 1 a ${max}',
			'settings.station.advancedSettings' => 'Configurações Avançadas',
			'settings.station.placeholderSwr' => 'Leitura de ROE',
			'settings.station.placeholderSwrDescription' => 'O que este rádio reporta no medidor de ROE durante a transmissão. Acima de 1,8 o painel avisa.',
			'settings.station.placeholderSwrInvalid' => 'Um número, 1 ou mais',
			'settings.station.keyerNone' => 'Nenhum',
			'settings.station.cwDialect' => 'Dialeto de manipulação de CW',
			'settings.station.cwDialectDescription' => 'Que forma do comando KY este rádio aceita. Nenhum significa sem manipulação de CW por CAT.',
			'settings.station.cwDialectKenwood' => 'Kenwood (KY, preenchido até 24)',
			'settings.station.cwDialectElecraft' => 'Elecraft (KY com texto)',
			'settings.station.voiceDialect' => 'Dialeto do keyer de voz',
			'settings.station.voiceDialectDescription' => 'Como este rádio reproduz as memórias de voz por CAT. Nenhum significa sem memórias de voz por CAT. Com um dialeto e sem número, aplica-se o número predefinido do dialeto.',
			'settings.station.voiceDialectPb' => 'Kenwood (PB, estilo TS-590)',
			'settings.station.voiceDialectK4' => 'Elecraft K4 (PB e DA)',
			'settings.station.voiceDialectKx' => 'Elecraft KX2/KX3 (toques nos botões)',
			'settings.station.voiceDialectK3' => 'Elecraft K3/K3S com KDVR3 (toques nos botões)',
			'settings.station.placeholderDiagnostic' => 'Simulado',
			'settings.station.placeholderWholeNumberInvalid' => 'Tem de ser um número inteiro, 0 ou mais',
			'settings.station.placeholderFreqInvalid' => 'Tem de ser uma frequência em kHz, maior que zero',
			'settings.station.placeholderModeInvalid' => 'Tem de ser o nome de um modo, ex. USB, CW, FT8',
			'settings.station.simulatedSwitchAntennas' => 'Antenas',
			'settings.station.simulatedSwitchRadios' => 'Portas de rádio',
			'settings.station.simulatedSwitchCountInvalid' => ({required Object min, required Object max}) => 'Um número inteiro, de ${min} a ${max}',
			'settings.station.switchLayout' => 'Esquema',
			'settings.station.switchLayoutDescription' => 'Em que lado do comutador estão ligados os seus rádios.',
			'settings.station.switchLayoutRequired' => 'Escolha como o comutador está cablado',
			'settings.station.switchCommandRefused' => ({required Object command, required Object code}) => 'O comutador recusou "${command}" (erro ${code})',
			'settings.station.switchBusyTransmitting' => 'Essa porta está a transmitir — antena não alterada',
			'settings.station.switchNoAntenna' => 'Nenhuma',
			'settings.station.switchLayoutSides' => ({required Object antennas, required Object radios}) => '${antennas} Antenas, ${radios} Rádios',
			'settings.station.switchLayoutSidesOneRadio' => ({required Object antennas}) => '${antennas} Antenas, 1 Rádio',
			'settings.station.switchLayoutSidesOneAntenna' => ({required Object radios}) => '1 Antena, ${radios} Rádios',
			'settings.station.switchCommonPort' => 'Comum',
			'settings.station.dcnAddress' => 'Endereço do dispositivo',
			'settings.station.dcnAddressDescription' => 'O endereço definido nos interruptores DIP do módulo. Um módulo de relé coaxial sai de fábrica com o endereço 2.',
			'settings.station.dcnAddressRequired' => 'Tem de ser um endereço de dispositivo de 1 a 99',
			'settings.station.switchPortLabel' => ({required Object port}) => 'Porta ${port}',
			'settings.station.switchPortAutoHint' => 'segue os dados de banda',
			'settings.station.switchPortTransmittingHint' => 'a transmitir — não pode ser alterada agora',
			'settings.station.switchCurrentStateHeader' => 'Estado Atual',
			'settings.station.switchCurrentStateDescription' => 'Em que antena está cada porta de rádio neste momento. As alterações têm efeito imediato.',
			'settings.station.switchWiringHeader' => 'Cablagem',
			'settings.station.switchWiringDescription' => 'Dê a cada porta de antena o nome pelo qual a conhece e escolha qual das suas antenas está ligada a ela.',
			'settings.station.switchPortNamePlaceholder' => 'O nome que lhe dá',
			'settings.station.switchPortAntenna' => 'Antena',
			'settings.station.switchPortInhibitedHint' => 'transmissão inibida',
			'settings.station.rotatorAxes' => 'Eixos',
			'settings.station.rotatorAxesDescription' => 'Se o rotor roda só em azimute, ou também em elevação (um G-5500 ou semelhante).',
			'settings.station.rotatorAxesAzimuth' => 'Só azimute',
			'settings.station.rotatorAxesAzimuthElevation' => 'Azimute e elevação',
			'settings.station.rotatorAzimuthOffset' => 'Desvio de azimute',
			'settings.station.rotatorAzimuthOffsetDescription' => 'Graus a somar à leitura do controlador, quando o zero dele não é o norte verdadeiro. As rotações são corrigidas em conformidade.',
			'settings.station.rotatorElevationOffset' => 'Desvio de elevação',
			'settings.station.rotatorAzimuthMin' => 'Azimute mínimo',
			'settings.station.rotatorAzimuthMax' => 'Azimute máximo',
			'settings.station.rotatorAzimuthMaxDescription' => 'Nos graus do próprio controlador. Acima de 360 para um rotor com sobreposição, que passa então a fazer a rotação mais curta.',
			'settings.station.rotatorElevationMin' => 'Elevação mínima',
			'settings.station.rotatorElevationMax' => 'Elevação máxima',
			'settings.station.rotatorElevationMaxDescription' => 'Nos graus do próprio controlador. Acima de 90 para um rotor que passa além da vertical.',
			'settings.station.rotatorDegreesInvalid' => ({required Object min, required Object max}) => 'Graus inteiros, de ${min} a ${max}',
			'settings.station.rotatorLimitsInvalid' => 'O limite mínimo tem de ser inferior ao máximo',
			'settings.station.rotatorPollInterval' => 'Intervalo de consulta (ms)',
			'settings.station.rotatorPollIntervalDescription' => ({required Object fallback}) => 'Com que frequência perguntar ao rotor para onde aponta. Deixe em branco para ${fallback} ms.',
			'settings.station.rotatorAxesRequired' => 'Escolha em que eixos o rotor roda',
			'settings.station.rotatorRefused' => 'O controlador recusou um comando. Verifique se está no modo GS-232.',
			'settings.station.buddihexStuck' => 'O mastro parou de rodar antes de chegar aonde foi enviado da última vez. Verifique se há algo no caminho e depois rode-o mais de 5° em relação à posição atual para limpar este aviso.',
			'settings.station.buddihexCompassMissing' => 'O controlador do rotor não encontra a sua bússola. Verifique as ligações da bússola à placa do controlador.',
			'settings.station.buddihexCompassNotReady' => 'A bússola do rotor ainda não está pronta. Desligue e volte a ligar o controlador se isto não passar.',
			'settings.station.buddihexCompassCalibration' => 'A bússola do rotor falhou a verificação de calibração quando o controlador arrancou. Desligue e volte a ligar o controlador para a verificar novamente.',
			'settings.station.buddihexFault' => 'O controlador do rotor reporta uma avaria na sua bússola.',
			'settings.station.buddihexTroubleshooting' => 'O controlador do rotor BuddiHex responde por WiFi, na porta UDP 4210:\n\n- **Na sua própria rede WiFi**, a que ele cria até ser configurado (com o nome ESP- e seis letras e dígitos), o endereço dele é 192.168.4.1. Ligue primeiro este dispositivo a essa rede.\n- **No seu WiFi**, depois de o ter inserido na página web do controlador, use o endereço que o seu router lhe atribuiu: a lista de dispositivos do router mostra o controlador como ESP- e as mesmas seis letras e dígitos.\n- **Calibre a direção depois de cada arranque**: aponte a antena para o norte verdadeiro e depois pressione Calibrate North na página web do controlador. Ele esquece a calibração quando é desligado, e até lá reporta a direção magnética da bússola.\n- **Num Mac, iPhone ou iPad**, o Ham2K Power Logger precisa de acesso à Rede Local (Definições → Privacidade e Segurança → Rede Local).',
			'settings.station.rotctldRefused' => ({required Object code}) => 'O rotctld recusou o comando (erro Hamlib ${code}).',
			'settings.station.rotctldReadFailed' => ({required Object code}) => 'O rotctld não conseguiu ler para onde o rotor aponta (erro Hamlib ${code}).',
			'settings.station.rotctldPastLimits' => ({required Object code}) => 'O rotctld recusou essa direção por estar além dos limites do rotor (erro Hamlib ${code}). Verifique os limites com que o rotctld foi iniciado.',
			'settings.station.rotctldTimedOut' => ({required Object code}) => 'O rotctld não obteve resposta do rotor (erro Hamlib ${code}). Verifique a ligação do rotor ao computador que executa o rotctld.',
			'settings.station.rotctldUnreadable' => 'Algo responde nesta porta, mas não como o rotctld. Verifique o host e a porta.',
			'settings.station.rotctldTroubleshooting' => 'Isto liga a um **daemon rotctld executado por si**, não diretamente ao rotor — é o backend do Hamlib que fala com o controlador, e suporta a maioria deles.\n\n- **O daemon já tem de estar em execução**, ex. `rotctld -m 601 -r /dev/ttyUSB0` para um GS-232A. Encontre o número de modelo do seu controlador com `rotctl -l`.\n- **A partir de outra máquina**, permita a porta 4533 na firewall dessa máquina. O rotctld escuta em todos os endereços, a menos que seja iniciado com `-T`.\n- **A porta** é 4533, a menos que tenha iniciado o daemon com `-t`.\n- **O PstRotator** também responde, com **Gpredict** selecionado como tracker e o Tracking ativado.\n- As rotações só vão até aos limites que o rotctld impõe, e que ele próprio reporta — defina-os com `-C min_az=…,max_az=…` ao iniciá-lo. Os desvios aqui servem para um controlador cujo zero não é o norte verdadeiro.',
			'settings.station.connectionRouted' => ({required Object port, required Object antenna}) => '${port}: ${antenna}',
			'settings.station.connectionDevices' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} dispositivo', other: '${count} dispositivos', ), 
			'settings.station.gpsFix' => ({required Object grid, required Object satellites}) => '${grid} · ${satellites}',
			'settings.station.gpsSearching' => 'A procurar satélites',
			'settings.station.gpsSearchingWith' => ({required Object satellites}) => 'A procurar · ${satellites}',
			'settings.station.gpsSatellites' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} satélite', other: '${count} satélites', ), 
			'settings.station.everywareUser' => 'Utilizador',
			'settings.station.everywareUserDescription' => 'Só quando o servidor pede login. Caso contrário, deixe em branco.',
			'settings.station.everywarePassword' => 'Palavra-passe',
			'settings.station.everywareNeedsLogin' => 'Este servidor pede utilizador e palavra-passe.',
			'settings.station.everywareLoginRefused' => 'O servidor recusou este utilizador e palavra-passe.',
			'settings.station.everywareServerOffline' => 'Ligue primeiro o respetivo servidor Everyware.',
			'settings.station.everywareRotorUnreachable' => 'O servidor não consegue comunicar com o controlador deste rotor.',
			'settings.station.everywareDeviceGone' => 'O servidor já não tem este dispositivo.',
			'settings.station.everywareNoDirectionOpen' => 'Todas as direções estão bloqueadas por outro comutador.',
			'settings.station.everywarePositionLocked' => ({required Object position}) => 'A posição ${position} está bloqueada por outro comutador.',
			'settings.station.everywareDevicesHeader' => 'Dispositivos',
			'settings.station.everywareDevicesDescription' => 'Cada um que for ativado passa a ser um equipamento próprio, nesta lista e em todos os painéis. Desativá-lo remove-o.',
			'settings.station.everywareDevicesDisconnected' => 'Ligue para ver os rotores e comutadores deste servidor.',
			'settings.station.everywareDevicesLastSeen' => 'Não ligado: estes são os que o servidor tinha na última ligação.',
			'settings.station.everywareKindRotor' => 'Rotor',
			'settings.station.everywareKindSwitch' => 'Comutador',
			'settings.station.everywareKindMap' => 'Comutador direcional',
			'settings.station.everywareKindBand' => 'Comutador de banda',
			'settings.station.everywareKindBank' => 'Banco de interruptores ligar/desligar, ainda não suportado',
			'settings.station.everywareKindStack' => 'Stack, ainda não suportado',
			'settings.station.everywareFollowHeader' => 'Comutação Automática',
			'settings.station.everywareFollowRadio' => 'Rádio a seguir',
			'settings.station.everywareFollowRadioA' => 'Rádio A',
			'settings.station.everywareFollowRadioB' => 'Rádio B (SO2R)',
			'settings.station.everywareFollowBand' => 'Seguir a banda do rádio',
			'settings.station.everywareFollowBandDescription' => 'Escolhe a posição que cobre a frequência do rádio principal sempre que esta muda. Os outros que partilham a estação também veem a comutação.',
			'settings.station.everywareFollowBearing' => 'Apontar para a estação que está a ser trabalhada',
			'settings.station.everywareFollowBearingDescription' => 'Escolhe a direção mais próxima da estação que está no campo do indicativo sempre que este muda. Os outros que partilham a estação também veem a comutação.',
			'settings.station.everywareTroubleshooting' => 'Isto liga-se a um **servidor GH Everyware**, o programa que partilha pela rede os rotores e comutadores Green Heron de uma estação.\n\n- **A porta** é a 17220, a menos que o servidor tenha sido configurado noutra. A partir de fora da rede da estação, o router tem de reencaminhar essa porta para o computador do servidor.\n- **Utilizador e palavra-passe** só quando o servidor tem a autenticação de utilizadores ativada. Caso contrário, deixe ambos em branco.\n- **O servidor aceita um número limitado de clientes**, quatro a menos que tenha sido definido outro. Quando estiver cheio, feche outro cliente e ligue novamente.\n- Depois de ligado, assinale os rotores e comutadores que pretende em **Dispositivos**. Cada um passa a ser um equipamento próprio, nesta lista e em todos os painéis.\n- **Outros operadores podem partilhar a estação.** Rodar um rotor ou comutar uma antena aqui move-o para todos.',
			'settings.station.pstRotatorTroubleshooting' => 'O PstRotator só responde depois de configurado para isso, e de outro modo não diz absolutamente nada:\n\n- **Ative o UDP Control** no menu Setup do PstRotator.\n- **Faça corresponder a porta**: Communication → UDP Control Port, 12000 a menos que tenha sido alterada. O PstRotator responde na porta seguinte (12001), que tem de estar livre neste dispositivo.\n- **Ligue o PstRotator ao seu controlador.** Até lá, não responde nada por UDP.\n- **Deixe-o passar na firewall** do PC onde o PstRotator está em execução, e neste dispositivo, que fica à escuta das respostas.\n- **Num Mac, iPhone ou iPad**, o Ham2K Power Logger precisa de acesso à Rede Local (Definições → Privacidade e Segurança → Rede Local).',
			'settings.station.rotatorCurrentStateHeader' => ({required Object position}) => 'Estado Atual: ${position}',
			'settings.station.rotatorDisconnected' => 'sem ligação',
			'settings.station.rotatorAzimuthReading' => ({required Object degrees}) => '${degrees}° de azimute',
			'settings.station.rotatorAzimuthReadingShort' => ({required Object degrees}) => '${degrees}° az',
			'settings.station.rotatorElevationReading' => ({required Object degrees}) => '${degrees}° de elevação',
			'settings.station.rotatorElevationReadingShort' => ({required Object degrees}) => '${degrees}° el',
			'settings.station.rotatorNoReading' => 'A aguardar que o controlador reporte a sua posição…',
			'settings.station.rotatorNotResponding' => 'sem resposta',
			'settings.station.rotatorHeldAtLimit' => ({required Object heading}) => 'A rodar para ${heading}, até onde os limites deste rotor permitem',
			'settings.station.rotatorTargetAzimuth' => 'Rodar para azimute',
			'settings.station.rotatorTargetAzimuthShort' => 'Rodar para az',
			'settings.station.rotatorTargetElevation' => 'Rodar para elevação',
			'settings.station.rotatorTargetElevationShort' => 'Rodar para el',
			'settings.station.rotatorAzimuthInvalid' => 'Tem de ser de 0 a 360',
			'settings.station.rotatorElevationInvalid' => 'Tem de ser de 0 a 180',
			'settings.station.rotatorTurn' => 'Rodar',
			'settings.station.rotatorStop' => 'Parar',
			'settings.station.amplifierDisconnected' => 'Sem ligação',
			'settings.station.amplifierOperate' => 'Operar',
			'settings.station.amplifierStandby' => 'Standby',
			'settings.station.amplifierAntenna' => ({required Object port}) => 'Ant ${port}',
			'settings.station.amplifierLevelLow' => 'Baixo',
			'settings.station.amplifierLevelMid' => 'Médio',
			'settings.station.amplifierLevelHigh' => 'Alto',
			'settings.station.amplifierOnAir' => ({required Object watts, required Object swr}) => '${watts} W, ROE ${swr}',
			'settings.station.amplifierTemperature' => ({required Object degrees}) => '${degrees}°',
			'settings.station.amplifierNoBand' => 'sem banda',
			'settings.station.amplifierAlarmLine' => ({required Object alarm}) => 'Alarme: ${alarm}',
			'settings.station.amplifierModelLine' => ({required Object model, required Object reading}) => '${model}: ${reading}',
			'settings.station.amplifierOff' => 'Desligado, ou sem resposta',
			'settings.station.amplifierWaiting' => 'A aguardar informações do amplificador…',
			'settings.station.amplifierHeldOn' => 'Mantido ligado por este computador. O interruptor do próprio amplificador não o consegue desligar enquanto isto durar: use Desligar Amplificador.',
			'settings.station.amplifierKeyOperate' => 'Operar',
			'settings.station.amplifierKeyStandby' => 'Standby',
			'settings.station.amplifierKeyTune' => 'Sintonizar',
			'settings.station.amplifierKeyAntenna' => 'Antena',
			'settings.station.amplifierKeyInput' => 'Entrada',
			'settings.station.amplifierKeyLevel' => 'Nível de Potência',
			'settings.station.amplifierKeyBandDown' => 'Descer Banda',
			'settings.station.amplifierKeyBandUp' => 'Subir Banda',
			'settings.station.amplifierPowerOn' => 'Ligar Amplificador',
			'settings.station.amplifierPowerOff' => 'Desligar Amplificador',
			'settings.station.amplifierPowerUnsupported' => 'Esta ligação não consegue ligar o amplificador. É necessária a linha DTR da porta do próprio amplificador, num computador.',
			'settings.station.amplifierPowerFailed' => 'A porta não alterou a sua linha DTR.',
			'settings.station.amplifierPowerDisconnected' => 'Sem ligação, por isso nada foi enviado para o amplificador.',
			'settings.station.amplifierWarnings.amplifierAlarm' => 'Alarme do amplificador',
			'settings.station.amplifierWarnings.noAntenna' => 'Nenhuma antena selecionada',
			'settings.station.amplifierWarnings.antennaSwr' => 'ROE alta na antena',
			'settings.station.amplifierWarnings.noBand' => 'Sem banda válida',
			'settings.station.amplifierWarnings.powerLimit' => 'Limite de potência excedido',
			'settings.station.amplifierWarnings.overheating' => 'Sobreaquecimento',
			'settings.station.amplifierWarnings.tunerUnavailable' => 'Sintonizador de antena indisponível',
			'settings.station.amplifierWarnings.tuningWithoutPower' => 'Sintonia sem potência',
			'settings.station.amplifierWarnings.tunerBypassed' => 'Sintonizador de antena em bypass',
			'settings.station.amplifierWarnings.heldByRemote' => 'Mantido ligado remotamente',
			'settings.station.amplifierWarnings.combinerOverheating' => 'Sobreaquecimento do combinador',
			'settings.station.amplifierWarnings.combinerFault' => 'Avaria no combinador',
			'settings.station.amplifierWarnings.generic' => 'Aviso',
			'settings.station.amplifierAlarms.swr' => 'ROE acima do limite',
			'settings.station.amplifierAlarms.protection' => 'Proteção disparada',
			'settings.station.amplifierAlarms.overdrive' => 'Excitação excessiva na entrada',
			'settings.station.amplifierAlarms.overheating' => 'Sobreaquecimento',
			'settings.station.amplifierAlarms.combinerFault' => 'Avaria no combinador',
			'settings.station.amplifierAlarms.generic' => 'Disparado',
			'settings.station.configUnreadable' => 'Não foi possível ler as configurações guardadas deste rádio. Abra as configurações do rádio e insira-as novamente, ou remova-o e volte a adicioná-lo.',
			'settings.station.serialUnavailableHere' => 'As portas série não estão disponíveis no iPhone nem no iPad. Ligue este rádio por Bluetooth ou pela rede.',
			'settings.station.transportUnavailableHere' => 'A ligação deste rádio não está disponível neste dispositivo.',
			'settings.station.autoConnectHeld' => 'Esta app deixou de responder da última vez que se ligou a este rádio, por isso desta vez não se ligou sozinha. Pressione Ligar para tentar novamente.',
			'settings.offlineData.title' => 'Dados Offline',
			'settings.offlineData.noFiles' => 'Nenhum ficheiro de dados',
			'settings.offlineData.noFilesDescription' => 'Ative extensões de atividades ou de consulta para descarregar aqui os seus dados offline.',
			'settings.offlineData.refresh' => 'Atualizar',
			'settings.offlineData.refreshing' => 'A atualizar…',
			'settings.offlineData.updateAll' => 'Atualizar Todos',
			'settings.offlineData.updatingAll' => 'A atualizar todos os ficheiros de dados…',
			'settings.offlineData.neverDownloaded' => 'Nunca descarregado',
			'settings.offlineData.updatedJustNow' => 'Atualizado agora mesmo',
			'settings.offlineData.updatedDaysAgo' => ({required Object days}) => 'Atualizado há ${days}d',
			'settings.offlineData.updatedDaysHoursAgo' => ({required Object days, required Object hours}) => 'Atualizado há ${days}d ${hours}h',
			'settings.offlineData.updatedHoursAgo' => ({required Object hours}) => 'Atualizado há ${hours}h',
			'settings.offlineData.updatedHoursMinutesAgo' => ({required Object hours, required Object minutes}) => 'Atualizado há ${hours}h ${minutes}m',
			'settings.offlineData.updatedMinutesAgo' => ({required Object minutes}) => 'Atualizado há ${minutes}m',
			'settings.offlineData.lastDownloadRefused' => ({required Object imported, required Object existing}) => 'Da última vez só foram descarregados ${imported} de ${existing} registos, que não foram usados. Atualize para os aceitar.',
			'settings.offlineData.extensionsSection' => 'Extensões',
			'settings.profiles.notSet' => 'Não definido',
			'settings.profiles.personalInfo' => 'Informações Pessoais',
			'settings.profiles.personalInfoNote' => 'Pode ser incluído nos registos gerados quando for relevante para submissões',
			'settings.profiles.name' => 'Nome',
			'settings.profiles.email' => 'Email',
			'settings.profiles.club' => 'Clube',
			'settings.profiles.arrlSection' => 'Secção ARRL',
			'settings.profiles.racSection' => 'Secção RAC',
			'settings.profiles.section' => 'Secção',
			'settings.search.clear' => 'Limpar',
			'settings.search.hint' => 'Procurar preferências',
			'settings.developer.developerModeDescription' => 'Ativar avisos de desenvolvedor, registos de depuração e ferramentas.',
			'settings.developer.experiments' => 'Experiências',
			'settings.developer.showIdleMetrics' => 'Mostrar métricas de inatividade',
			'settings.developer.showIdleMetricsDescription' => 'Mostrar na barra de estado quão inativo esteve o motor de extensões no último segundo. Toque para ver as médias de 10 e 60 segundos.',
			'settings.developer.idleMetricsReadout' => ({required Object percent}) => '${percent}% inativo',
			'settings.developer.idleMetricsAverages' => 'Inatividade média:',
			'settings.developer.idleMetricsWindow' => ({required Object seconds, required Object percent}) => '${seconds}s ${percent}%',
			'settings.developer.experimentsEnabled' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} ativada', other: '${count} ativadas', ), 
			'settings.developer.patchTrack' => 'Canal de Code Push',
			'settings.developer.patchTrackDescription' => 'Qual o anel de code push remoto que este dispositivo segue. Os anéis mais aventureiros recebem as correções mais cedo, e menos testadas. Os code pushes são aplicados no próximo arranque.',
			'settings.developer.trackStable' => 'Estável',
			'settings.developer.trackUnstable' => 'Instável',
			'settings.developer.trackBleeding' => 'Vanguarda',
			'settings.developer.checkingTrack' => ({required Object track}) => 'A verificar se há um code push em "${track}"…',
			'settings.developer.patchDownloaded' => 'Code push descarregado — reinicie a app para o aplicar.',
			'settings.developer.noNewPatch' => ({required Object track}) => 'Nenhum code push novo em "${track}".',
			'settings.developer.noPatchInstalled' => 'Nenhum code push instalado — a executar o binário de lançamento.',
			'settings.developer.runningPatch' => ({required Object patch}) => 'A executar o code push #${patch}.',
			'settings.developer.deepLinks' => 'Deep links',
			'settings.developer.registerUrlSchemes' => 'Registar esquemas de URL',
			'settings.developer.registerUrlSchemesDescription' => 'Permitir que os links com.ham2k:// abram esta cópia da app',
			'settings.developer.registerUrlSchemesDone' => 'Esta cópia abre agora os links com.ham2k://',
			'settings.developer.registerUrlSchemesFailed' => ({required Object error}) => 'Não foi possível registar: ${error}',
			'settings.developer.diagnostics' => 'Diagnóstico',
			'settings.developer.importExport' => 'Importar / Exportar',
			'settings.developer.systemInformation' => 'Informações do Sistema',
			'settings.developer.appVersion' => 'Versão da App',
			'settings.developer.dataFolder' => 'Pasta de Dados',
			'settings.developer.worktree' => 'Worktree',
			'settings.developer.launchedAt' => 'Iniciada',
			'settings.developer.loading' => '(a carregar…)',
			'settings.developer.panelLoadFailed' => 'Não foi possível carregar este painel de configurações.',
			'settings.developer.extDevServer' => 'Servidor de Desenvolvimento de Extensões',
			'settings.developer.extensionSettings' => 'Configurações de Extensões',
			'settings.developer.extDevServerDescription' => 'Carregar extensões a partir de um servidor de desenvolvimento na sua rede, e recarregá-las à medida que guarda.',
			'settings.developer.extDevServerAddress' => 'Endereço do servidor',
			'settings.developer.extDevServerHint' => '192.168.1.20:8787',
			'settings.developer.extDevServerConnect' => 'Ligar',
			'settings.developer.extDevServerDisconnect' => 'Desligar',
			'settings.developer.extDevServerConnecting' => 'A ligar…',
			'settings.developer.extDevServerConnected' => ({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'A servir ${count} extensão: ${keys}', other: 'A servir ${count} extensões: ${keys}', ), 
			'settings.developer.extDevServerDisconnected' => 'Não ligado',
			'settings.developer.extDevServerLastReload' => ({required Object key, required Object time}) => 'Último recarregamento: ${key} às ${time}',
			'settings.developer.extDevServerBuildErrors' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} extensão com falha na compilação', other: '${count} extensões com falha na compilação', ), 
			'settings.developer.extDevServerRefused' => ({required Object reasons}) => 'Não carregadas do servidor: ${reasons}',
			'settings.developer.extDevLink' => 'Ferramentas de desenvolvimento neste computador',
			'settings.developer.extDevLinkListening' => ({required Object port}) => 'O h2kext-dev, executado na pasta de uma extensão, pede aqui para a carregar (porta ${port}).',
			'settings.developer.extDevLinkStarting' => 'A preparar a escuta das ferramentas de desenvolvimento…',
			'settings.developer.extDevLinkUnavailable' => ({required Object ports}) => 'As ferramentas de desenvolvimento não conseguem chegar a esta app: as portas ${ports} estão todas ocupadas.',
			'settings.developer.extDevLinkPortTaken' => ({required Object port}) => 'As ferramentas de desenvolvimento não conseguem chegar a esta app: a porta ${port} está ocupada.',
			'settings.developer.extDevLinkFailed' => ({required Object error}) => 'As ferramentas de desenvolvimento não conseguem chegar a esta app: ${error}',
			'settings.developer.extDevLinkConnection' => ({required Object tool, required Object keys}) => '${tool}: ${keys}',
			'settings.developer.extDevLinkTitle' => ({required Object tool}) => 'Executar uma extensão a partir de ${tool}?',
			'settings.developer.extDevLinkBody' => ({required Object tool, required Object keys, required Object dir}) => '${tool} está a pedir para carregar ${keys} a partir de ${dir}, e para a recarregar à medida que guarda.',
			'settings.developer.extDevLinkWarning' => 'Fica em execução até a app fechar, com tudo o que uma extensão instalada pode fazer. Permita apenas se tiver sido o próprio a iniciá-lo.',
			'settings.developer.extDevLinkAllow' => 'Permitir',
			'settings.developer.extDevLinkDeny' => 'Não Permitir',
			'settings.developer.catalog' => 'Catálogo de Extensões',
			'settings.developer.catalogSearchTracks' => 'Canais de Procura do Catálogo',
			'settings.developer.catalogSearchStable' => 'Só Estável',
			'settings.developer.catalogSearchUnstable' => 'Instável ou melhor',
			'settings.developer.catalogSearchBleeding' => 'Vanguarda ou melhor',
			'settings.about.notices' => 'Avisos e Mensagens',
			'settings.about.noticesDescription' => 'Anúncios e mensagens de estado',
			'settings.about.releaseNotes' => 'Notas de Versão',
			'settings.about.copiedVersion' => 'Detalhes da versão copiados para a área de transferência',
			'settings.about.credits' => 'Créditos',
			'settings.about.creditsDescription' => 'As pessoas que fazem esta app',
			'settings.credits.title' => 'Créditos',
			'settings.credits.createdBy' => ({required Object callsign}) => 'Criado por ${callsign}',
			'settings.credits.openSource' => ({required Object app}) => '${app} é Open Source',
			'settings.credits.checkOutCode' => 'Confira o código e contribua no GitHub!',
			'settings.credits.teamPoLo' => 'Equipa PoLo',
			'settings.credits.creator' => 'Criador e Desenvolvedor Líder',
			'settings.credits.developer' => 'Desenvolvedor',
			'settings.credits.leadSupport' => 'Apoio Técnico e Documentação Principal',
			'settings.credits.moreContributors' => 'Mais colaboradores',
			'settings.credits.codeContributor' => ({required Object contributions}) => 'Colaborador de Código: ${contributions}',
			'settings.credits.documentation' => 'Documentação',
			'settings.panels.settings' => 'Preferências da App',
			'settings.panels.settingsDescription' => 'Faça a app funcionar como quer',
			'settings.panels.commonSettings' => 'Preferências Comuns',
			'settings.panels.syncDescription' => 'Faça backup e sincronize os seus registos entre dispositivos',
			'settings.panels.accountsDescription' => 'Credenciais de serviços, dados offline e mais',
			'settings.panels.extensions' => 'Extensões e Funcionalidades',
			'settings.panels.extensionsDescription' => 'Atividades, Concursos, Painéis do Dashboard e mais funcionalidades',
			'settings.panels.profilesDescription' => 'Indicativo do operador e perfil da estação',
			'settings.panels.stationProfiles' => 'Perfis de Estação',
			'settings.panels.developerSettings' => 'Configurações do Desenvolvedor',
			'settings.panels.developerSettingsDescription' => 'Ferramentas de depuração e desenvolvimento',
			'settings.panels.about' => 'Sobre',
			'settings.panels.aboutDescription' => 'Versão, créditos e informações legais',
			'settings.panels.unavailableTitle' => 'Algumas configurações estão indisponíveis',
			'settings.panels.unavailableText' => 'O ambiente de execução das extensões não arrancou, por isso faltam as configurações fornecidas pelas extensões.',
			'settings.panels.station' => 'Configuração da Estação',
			'settings.panels.stationDescription' => 'Controlo CAT e mais opções',
			'settings.panels.peers' => 'Outros Dispositivos',
			'settings.panels.peersDescription' => 'Ligar a outros dispositivos nas proximidades',
			'settings.showMoreSettings' => 'Mostrar mais configurações',
			'settings.gridPrecision' => 'Precisão do Grid',
			'settings.gridPrecisionOpts.six' => '6 dígitos (FN31pr)',
			'settings.gridPrecisionOpts.eight' => '8 dígitos (FN31pr55)',
			'settings.gridPrecisionDescription.six' => '6 dígitos',
			'settings.gridPrecisionDescription.eight' => '8 dígitos',
			'settings.systemLists.currentRadio' => 'Rádio Atual',
			'settings.systemLists.radioForPosition' => ({required Object position}) => 'Rádio da Posição ${position}',
			'settings.systemLists.currentRadioPhrase' => 'o rádio principal configurado',
			'settings.systemLists.radioForPositionPhrase' => ({required Object position}) => 'o rádio selecionado para a posição ${position}',
			'commands.enableSyncFirst' => 'Ative primeiro a sincronização nas Configurações.',
			'commands.fullResyncStarted' => 'Ressincronização completa iniciada — foi feito primeiro um backup dos dados locais.',
			'commands.noDataFilesMatched' => ({required Object target}) => 'Nenhum ficheiro de dados corresponde a "${target}".',
			'commands.reloadFailed' => ({required Object error}) => 'O recarregamento falhou: ${error}',
			'commands.reloadingAll' => 'A recarregar todos os ficheiros de dados…',
			'commands.reloadingTarget' => ({required Object target}) => 'A recarregar os ficheiros de dados de ${target}…',
			'commands.updatingAllDataFiles' => 'A verificar atualizações de todos os ficheiros de dados…',
			'commands.updatingDataFiles' => ({required Object names}) => 'A verificar atualizações de ${names}…',
			'commands.updateDataFilesFailed' => ({required Object error}) => 'A atualização falhou: ${error}',
			'commands.appUpdatesNotChecked' => 'Esta build não verifica atualizações',
			'commands.appUpToDate' => 'A app está atualizada',
			'commands.appUpdateCheckFailed' => 'Não foi possível verificar atualizações da app',
			'commands.appUpdateNotOpened' => 'Há uma atualização disponível, mas a respetiva página da loja não abriu',
			'commands.noCatalogExtensions' => 'Nenhuma extensão instalada a partir do catálogo',
			'commands.extensionCheckFailed' => 'Não foi possível contactar o catálogo de extensões',
			'commands.extensionCheckUnderWay' => 'O catálogo de extensões já está a ser verificado — tente novamente dentro de momentos',
			'commands.extensionsUpToDate' => 'As extensões estão atualizadas',
			'commands.extensionsReplaced' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Uma extensão instalada foi substituída — veja o respetivo aviso', other: '${count} extensões instaladas foram substituídas — veja os respetivos avisos', ), 
			'commands.extensionUpdatesFound' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} atualização de extensão encontrada', other: '${count} atualizações de extensões encontradas', ), 
			'commands.unknownExperiment' => ({required Object token}) => 'Experiência desconhecida "${token}"',
			'commands.experimentEnabled' => ({required Object name}) => '${name} ativada',
			'commands.experimentDisabled' => ({required Object name}) => '${name} desativada',
			'commands.sentryTestSent' => 'Relatório de erro de teste enviado para o Sentry',
			'commands.idleMetricsEnabled' => 'Métricas de inatividade ativadas na barra de estado',
			'commands.idleMetricsDisabled' => 'Métricas de inatividade desativadas',
			'commands.sentryTestLocalOnly' => 'O Sentry está desativado nesta build — erro de teste registado apenas localmente',
			'commands.noOperationOpen' => 'Esse comando precisa de uma operação aberta',
			'commands.notInChasing' => 'Caça regista fora de qualquer operação, por isso esse comando não tem nada para alterar',
			'commands.operatorNotInChasing' => 'Caça regista fora de qualquer operação: defina o operador em Estação de Caça',
			'commands.unknownSegmentKind' => ({required Object kind}) => 'Não sei como marcar um \'${kind}\'',
			'commands.goUnavailable' => ({required Object place}) => '${place} não está ativado nesta app',
			'commands.goUnknown' => ({required Object to}) => 'Não sei como ir para \'${to}\'',
			'commands.goBlocked' => 'Feche primeiro o diálogo aberto',
			'commands.operationAlreadyStarted' => 'Esta operação já tem um marcador de início',
			'commands.couldNotOpenLocation' => 'A pausa foi adicionada, mas não foi possível abrir o ecrã de localização',
			'commands.noTestOperations' => 'Nenhuma Operação de Teste para purgar',
			'commands.purgeTestsUnavailable' => 'O PURGETESTS precisa de mostrar um diálogo de confirmação, que não está disponível aqui',
			'commands.syncAllUnavailable' => 'O SYNCALL precisa de mostrar um diálogo de confirmação, que não está disponível aqui',
			'commands.testOperationsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} Operação de Teste purgada', other: '${count} Operações de Teste purgadas', ), 
			'commands.purgeTestsSomeFailed' => ({required Object purged, required Object total}) => '${purged} de ${total} Operações de Teste purgadas — as restantes falharam; tente PURGETESTS novamente',
			'commands.testContactsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} contacto de teste sem operação purgado', other: '${count} contactos de teste sem operação purgados', ), 
			'commands.purgeTestsContactsFailed' => 'As Operações de Teste foram purgadas, mas os contactos de teste sem operação falharam; tente PURGETESTS novamente',
			'commands.purgeTestsNothingToDo' => 'Nada foi purgado',
			'commands.receivedPurgesSomeFailed' => ({required Object removed, required Object total}) => '${removed} de ${total} Operações de Teste removidas — as restantes falharam; tente Rever novamente',
			'commands.receivedPurgesFailed' => 'Não foi possível remover essas Operações de Teste — tente Rever novamente',
			'commands.receivedPurgesPending' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} Operação de Teste foi removida noutro dispositivo', other: '${count} Operações de Teste foram removidas noutro dispositivo', ), 
			'commands.receivedPurgesReview' => 'Rever',
			'commands.settingOn' => 'Ativado',
			_ => null,
		} ?? switch (path) {
			'commands.settingOff' => 'Desativado',
			'commands.settingEmpty' => '(vazio)',
			'commands.settingSecretSet' => '(definido)',
			'commands.settingSecretUnset' => '(não definido)',
			'commands.settingSelectedCount' => ({required Object count}) => '${count} selecionados',
			'commands.settingExpectsOnOff' => 'on ou off',
			'commands.settingExpectsOneOf' => ({required Object choices}) => 'um de: ${choices}',
			'commands.settingExpectsNumber' => 'um número',
			'commands.settingVanished' => ({required Object label}) => '“${label}” já não está disponível',
			'commands.noCwKeyer' => 'Nenhum rádio ligado consegue manipular CW',
			'commands.noKeyer' => 'Nenhum rádio ligado consegue manipular CW nem reproduzir memórias de voz',
			'commands.keyerNeedsOperation' => 'Abra uma operação para usar o keyer de CW',
			'commands.esmExperimentOff' => 'Enter Envia Mensagens está desativado — ative-o com EXP ESM',
			'commands.cwSending' => ({required Object text}) => 'A enviar CW: ${text}',
			'commands.cwMessageError' => ({required Object n, required Object error}) => 'Mensagem de CW F${n}: ${error}',
			'commands.cwMessageNotRendered' => ({required Object n}) => 'A mensagem de CW F${n} não foi enviada: as extensões não estão prontas',
			'commands.voiceMessageError' => ({required Object n, required Object error}) => 'Mensagem de fonia M${n}: ${error}',
			'commands.voiceMessageNotRendered' => 'as extensões não estão prontas',
			'commands.so2rRadioCannotKey' => ({required Object radio}) => 'Nada enviado: o Rádio ${radio} não consegue enviar isso',
			'commands.opStyleUnknown' => ({required Object opStyle}) => 'Não é um estilo de operação: ${opStyle}',
			'commands.opStyleTrackingOff' => 'O acompanhamento de Run/S&P está desativado — ative-o em Configurações › Registo',
			'commands.opStyleNeedsOperation' => 'Abra uma operação para definir Run ou S&P',
			'commands.so2rNoRadioB' => 'Nada enviado: escolha um Rádio B em Configuração da Estação para enviar a partir deste conjunto',
			'commands.swapExperimentOff' => 'SO2R está desativado — ative-o com EXP SO2R',
			'commands.swapNeedsOperation' => 'Abra uma operação para trocar os rádios',
			'commands.swapNoRadioB' => 'Nada trocado: escolha um Rádio B em Configuração da Estação',
			'commands.swapEditing' => 'Nada trocado: termine primeiro a edição do contacto',
			'commands.swapOnAir' => ({required Object radio}) => 'Nada trocado: o Rádio ${radio} está no ar',
			'commands.swapKeyerBusy' => ({required Object radio}) => 'Nada trocado: o Rádio ${radio} tem mensagens em envio ou em espera',
			'commands.swapLocked' => 'Nada trocado: esta operação não aceita alterações neste momento',
			'commands.swapDone' => 'Rádios A e B trocados',
			'commands.swapNotConnected' => ({required Object radio}) => 'Trocados, mas o Rádio ${radio} não está ligado e não mudou',
			'commands.swapNoneConnected' => 'Trocados, mas nenhum dos rádios está ligado, por isso nenhum mudou',
			'commands.swapSplitDone' => 'A e B trocados',
			'commands.swapSplitOnAir' => 'Nada trocado: o rádio está no ar',
			'commands.swapNothing' => 'Nada para trocar: o split está desativado',
			'commands.settingNotStored' => ({required Object label}) => '“${label}” não aceitou esse valor',
			'commandDialog.hint' => 'Procure indicativos ou tecle um comando',
			'commandDialog.noResults' => ({required Object text}) => 'Nada corresponde a “${text}”',
			'commandDialog.sectionCommands' => 'Comandos',
			'commandDialog.sectionGoTo' => 'Ir para',
			'commandDialog.sectionOperations' => 'Operações',
			'commandDialog.goHome' => 'Início',
			'commandDialog.goSettings' => 'Configurações',
			'commandDialog.goNewOperation' => 'Nova operação',
			'commandDialog.sectionSuggestions' => 'Experimente',
			'commandDialog.lookingUp' => 'A consultar indicativo…',
			'commandDialog.blockedByPane' => 'Não é possível usar comandos com um painel ou diálogo aberto',
			'sets.newFolder' => 'Nova Pasta',
			'sets.deleteFolder' => 'Eliminar Pasta',
			'sets.deleteFolderConfirm' => ({required Object name}) => 'Eliminar a pasta ${name}? O que está dentro dela sobe um nível.',
			'sets.rename' => 'Renomear',
			'sets.duplicate' => 'Duplicar',
			'sets.duplicateName' => ({required Object name}) => '${name} - cópia',
			'sets.duplicateFailed' => ({required Object name, required Object error}) => 'Não foi possível duplicar ${name}: ${error}',
			'sets.moveTo' => 'Mover para…',
			'sets.moveTitle' => ({required Object name}) => 'Mover ${name} para',
			'sets.topLevel' => 'Nível superior',
			'sets.export' => 'Exportar…',
			'sets.import' => 'Importar…',
			'sets.delete' => 'Eliminar…',
			'sets.deleteSet' => 'Eliminar Conjunto',
			'sets.deleteConfirm' => ({required Object name}) => 'Eliminar ${name}? Isto não pode ser desfeito.',
			'sets.deleteFailed' => ({required Object name, required Object error}) => 'Não foi possível eliminar ${name}: ${error}',
			'sets.inUse' => 'Em uso',
			'sets.actions' => ({required Object name}) => 'Ações para ${name}',
			'sets.empty' => 'Pasta vazia',
			'sets.exported' => ({required Object location}) => 'Guardado em ${location}',
			'sets.exportedNamed' => ({required Object names}) => 'Guardado: ${names}',
			'sets.exportFailed' => ({required Object error}) => 'Não foi possível exportar: ${error}',
			'sets.importPickerFailed' => ({required Object error}) => 'Não foi possível abrir o ficheiro: ${error}',
			'sets.importFailed' => ({required Object filename, required Object error}) => 'Não foi possível importar ${filename}: ${error}',
			'sets.imported' => ({required Object name}) => '${name} importado',
			'sets.importUnreadable' => ({required Object filename, required Object problem}) => '${filename} não é um conjunto que esta app consiga ler: ${problem}',
			'sets.problemUnreadable' => 'não é um ficheiro de conjunto',
			'sets.problemWrongKind' => 'contém um tipo de conjunto diferente',
			'sets.problemNewerVersion' => 'foi escrito por uma versão mais recente da app',
			'sets.problemMalformed' => 'partes dele estão danificadas',
			'sets.extensionsFolder' => 'Extensões',
			'sets.offeredLocked' => ({required Object name, required Object extension, required Object manage}) => '${name} vem da extensão ${extension}.\nPara fazer alterações, duplique-o em ${manage} e use a cópia.',
			'sets.importedWithProblems' => ({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${name} importado, com ${n} problema', other: '${name} importado, com ${n} problemas', ), 
			'sets.problems' => 'Problemas…',
			'sets.problemsTitle' => ({required Object name}) => 'Problemas em ${name}',
			'sets.problemCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} problema', other: '${n} problemas', ), 
			'themes.label' => 'Tema de Cores',
			'themes.title' => 'Temas',
			'themes.manage' => 'Gerir Temas…',
			'themes.builtIn' => 'Ham2K',
			'themes.starterName' => 'O Meu Tema',
			'themes.fileLabel' => 'Tema Ham2K',
			'themes.fileStem' => 'Tema',
			'themes.missing' => 'Este tema não está neste dispositivo',
			'themes.modeFixed.light' => 'Este tema está sempre no Modo Claro',
			'themes.modeFixed.dark' => 'Este tema está sempre no Modo Escuro',
			'themes.replaceTitle' => 'Substituir Tema',
			'themes.replaceText' => ({required Object name}) => 'Já tem ${name}. Substituí-lo por este ficheiro, ou manter ambos?',
			'themes.replace' => 'Substituir',
			'themes.keepBoth' => 'Manter Ambos',
			'themes.allLayouts' => 'Tema de Cores para Todos os Esquemas',
			'themes.overrideOption' => 'Sobrepor…',
			'themes.overrideEdit' => 'Editar Sobreposição…',
			'themes.overrideTitle' => ({required Object name}) => 'Sobreposição de Tema: ${name}',
			'themes.overrideColors' => 'Cores',
			'themes.overrideColorsHelp' => 'Defina cores e ajuste-as como faz um ficheiro de tema, por cima do tema e do modo escolhidos acima.',
			'themes.overrideUnreadable' => 'Não é possível ler uma sobreposição a partir deste texto.',
			'keyboardShortcuts.title' => 'Atalhos de Teclado',
			'keyboardShortcuts.description' => 'Personalizar as combinações de teclas',
			'keyboardShortcuts.search' => 'Procurar comandos e teclas',
			'keyboardShortcuts.sets.label' => 'Conjunto de Atalhos',
			'keyboardShortcuts.sets.title' => 'Conjuntos de Atalhos de Teclado',
			'keyboardShortcuts.sets.manage' => 'Gerir Conjuntos de Atalhos…',
			'keyboardShortcuts.sets.appDefaults' => 'Predefinições da App',
			'keyboardShortcuts.sets.carriedName' => 'Os Meus Atalhos',
			'keyboardShortcuts.sets.appDefaultsLocked' => 'As Predefinições da App são as teclas da própria app. Para as alterar, duplique Predefinições da App em Gerir Conjuntos de Atalhos… e use a cópia.',
			'keyboardShortcuts.sets.fileLabel' => 'Atalhos de teclado Ham2K',
			'keyboardShortcuts.sets.fileStem' => 'Atalhos de Teclado',
			'keyboardShortcuts.resetAll' => 'Repor Tudo',
			'keyboardShortcuts.resetAllTitle' => 'Repor todos os atalhos?',
			'keyboardShortcuts.resetAllBody' => 'Todos os comandos voltam às suas teclas predefinidas, e as teclas atribuídas a comandos teclados são removidas.',
			'keyboardShortcuts.resetAllKeepsMidi' => 'Os comandos mantêm os controlos MIDI que lhes estão atribuídos.',
			'keyboardShortcuts.reset' => 'Repor',
			'keyboardShortcuts.noKey' => 'Sem tecla',
			'keyboardShortcuts.changed' => 'Alterado',
			'keyboardShortcuts.conflict' => ({required Object keys, required Object commands}) => '${keys} também está atribuído a ${commands}',
			'keyboardShortcuts.groupApp' => 'App',
			'keyboardShortcuts.groupKeying' => 'Manipulação',
			'keyboardShortcuts.groupStation' => 'Estação',
			'keyboardShortcuts.groupLogging' => 'Registo',
			'keyboardShortcuts.groupCommands' => 'Comandos',
			'keyboardShortcuts.groupFixed' => 'Teclas Fixas',
			'keyboardShortcuts.contextApp' => 'Em qualquer lado',
			'keyboardShortcuts.contextLogView' => 'Vistas de Operação, Caça e Registos',
			'keyboardShortcuts.contextOperation' => 'Vista da Operação, a manipular um rádio CAT',
			'keyboardShortcuts.contextLogging' => 'No painel de registo',
			'keyboardShortcuts.contextStation' => 'Vistas de Operação e Caça',
			'keyboardShortcuts.addCommand' => 'Adicionar um Comando…',
			'keyboardShortcuts.unknownCommand' => ({required Object command}) => 'Comando desconhecido: ${command}',
			'keyboardShortcuts.command.commandDialog' => 'Abrir o diálogo de comandos',
			'keyboardShortcuts.command.toggleTheme' => 'Alternar entre claro e escuro',
			'keyboardShortcuts.command.toggleLanguage' => 'Alternar entre inglês e espanhol',
			'keyboardShortcuts.command.fontScaleUp' => 'Texto maior',
			'keyboardShortcuts.command.fontScaleDown' => 'Texto menor',
			'keyboardShortcuts.command.fontScaleReset' => 'Tamanho de texto normal',
			'keyboardShortcuts.command.densityLooser' => 'Esquema mais espaçoso',
			'keyboardShortcuts.command.densityDenser' => 'Esquema mais denso',
			'keyboardShortcuts.command.densityAuto' => 'Densidade automática do esquema',
			'keyboardShortcuts.command.find' => 'Procurar no registo',
			'keyboardShortcuts.command.keyerMessage' => ({required Object n}) => 'Enviar mensagem ${n}',
			'keyboardShortcuts.command.keyboardMode' => 'Ativar ou desativar o modo de teclado',
			'keyboardShortcuts.command.stopKeying' => 'Parar o envio',
			'keyboardShortcuts.command.toggleStyle' => 'Alternar entre Run e S&P',
			'keyboardShortcuts.command.ptt' => 'Pressionar para falar (PTT)',
			'keyboardShortcuts.command.so2rStereo' => 'SO2R: escutar ambos os rádios, ou só o que tem o foco',
			'keyboardShortcuts.command.wipe' => 'Limpar o contacto que está a ser registado',
			'keyboardShortcuts.command.nextSuggestion' => 'Indicativo sugerido seguinte',
			'keyboardShortcuts.command.previousSuggestion' => 'Indicativo sugerido anterior',
			'keyboardShortcuts.command.vfoFineUp' => 'Subir o VFO um passo fino',
			'keyboardShortcuts.command.vfoFineDown' => 'Descer o VFO um passo fino',
			'keyboardShortcuts.command.vfoCoarseUp' => 'Subir o VFO um passo largo',
			'keyboardShortcuts.command.vfoCoarseDown' => 'Descer o VFO um passo largo',
			'keyboardShortcuts.command.spotsNext' => 'Spot seguinte, a subir na banda',
			'keyboardShortcuts.command.spotsPrevious' => 'Spot seguinte, a descer na banda',
			'keyboardShortcuts.command.spotsNextMult' => 'Novo multiplicador seguinte, a subir na banda',
			'keyboardShortcuts.command.spotsPreviousMult' => 'Novo multiplicador seguinte, a descer na banda',
			'keyboardShortcuts.fixed.callsign' => 'Teclar indicativos',
			'keyboardShortcuts.fixed.escape' => 'Parar o envio, recuar um passo ou fechar',
			'keyboardShortcuts.fixed.enter' => 'Registar o contacto',
			'keyboardShortcuts.fixed.space' => 'Campo seguinte',
			'keyboardShortcuts.fixed.tab' => 'Campo seguinte ou anterior',
			'keyboardShortcuts.fixed.arrows' => 'Mover entre campos, controlos e o registo',
			'keyboardShortcuts.fixed.walk' => 'Percorrer o registo página a página, ou ir para os seus extremos',
			'keyboardShortcuts.fixed.undo' => 'Desfazer uma limpeza ou uma eliminação',
			'keyboardShortcuts.editor.addShortcut' => 'Adicionar Atalho',
			'keyboardShortcuts.editor.listening' => 'Pressione as teclas do atalho…',
			'keyboardShortcuts.editor.listeningHint' => 'Esc termina a escuta',
			'keyboardShortcuts.editor.addMidi' => 'Adicionar Controlo MIDI',
			'keyboardShortcuts.editor.listeningMidi' => 'Pressione um botão no seu controlador MIDI…',
			'keyboardShortcuts.editor.midiNoController' => 'Nenhum controlador MIDI está ligado. Adicione um em Configuração da Estação.',
			'keyboardShortcuts.editor.midiMappedInController' => ({required Object controller}) => 'Esse controlo está mapeado nas configurações do próprio ${controller}, que prevalecem sobre um atalho.',
			'keyboardShortcuts.editor.midiAlready' => 'Esse controlo já está aqui.',
			'keyboardShortcuts.editor.midiMoves' => ({required Object command}) => 'Acionou ${command}; guardar move-o para aqui.',
			'keyboardShortcuts.editor.midiCap' => ({required Object control}) => 'MIDI ${control}',
			'keyboardShortcuts.editor.add' => 'Adicionar',
			'keyboardShortcuts.editor.refusedFixed' => ({required Object keys}) => '${keys} pertence aos campos de registo ou a um diálogo, e não pode ser alterado.',
			'keyboardShortcuts.editor.refusedCallsign' => ({required Object keys}) => '${keys} é como se teclam os indicativos. Mantenha Cmd, Ctrl ou Alt pressionado em conjunto.',
			'keyboardShortcuts.editor.reserved' => ({required Object keys}) => 'O sistema pode intercetar ${keys} antes de a app o ver.',
			'keyboardShortcuts.editor.callField' => ({required Object keys}) => '${keys} também se tecla no campo do indicativo, para os comandos de hora e as etiquetas de banda. Se for atribuído, o atalho prevalece aí.',
			'keyboardShortcuts.editor.already' => ({required Object keys}) => '${keys} já é uma das teclas deste comando.',
			'keyboardShortcuts.editor.takeIt' => ({required Object keys, required Object command}) => 'Tirar ${keys} a “${command}”',
			'keyboardShortcuts.editor.resetDefault' => 'Repor Predefinição',
			'keyboardShortcuts.editor.remove' => 'Remover',
			'keyboardShortcuts.editor.commandLabel' => 'Comando',
			'keyboardShortcuts.editor.commandHint' => 'Insira qualquer comando válido, ou vários comandos separados por ";"',
			'keyboardShortcuts.editor.removeCommand' => 'Remover Comando',
			'keyboardShortcuts.editor.commandUnknown' => ({required Object text}) => 'Nenhum comando corresponde a “${text}”',
			'keyboardShortcuts.editor.noShortcuts' => 'Ainda sem tecla',
			'keyboardShortcuts.file.importTitle' => 'Importar Atalhos',
			'keyboardShortcuts.file.writtenOn' => ({required Object platform}) => 'Escrito em ${platform}.',
			'keyboardShortcuts.file.writtenOnUnknown' => 'O ficheiro não indica em que teclado foi escrito.',
			'keyboardShortcuts.file.translate' => 'A que deve corresponder cada uma destas teclas neste teclado?',
			'keyboardShortcuts.file.leaveOut' => 'Deixar esses atalhos de fora',
			'keyboardShortcuts.file.unknown' => ({required Object commands}) => 'Desconhecidos nesta versão, por isso ficaram de fora: ${commands}',
			'keyboardShortcuts.file.unreadableChords' => ({required Object chords}) => 'Não são atalhos, por isso ficaram de fora: ${chords}',
			'keyboardShortcuts.file.refusedChords' => ({required Object chords}) => 'Teclas que a app reserva para si, por isso ficaram de fora: ${chords}',
			'keyboardShortcuts.file.conflicts' => ({required Object keys}) => 'Atribuídas a mais de um comando após a importação: ${keys}',
			'keyboardShortcuts.file.importAction' => 'Importar',
			'keyboardShortcuts.modifier.cmd' => '⌘ Command',
			'keyboardShortcuts.modifier.ctrl' => 'Ctrl',
			'keyboardShortcuts.modifier.meta' => 'Windows / Super',
			'keyboardShortcuts.platform.macos' => 'macOS',
			'keyboardShortcuts.platform.ios' => 'iPadOS',
			'keyboardShortcuts.platform.windows' => 'Windows',
			'keyboardShortcuts.platform.linux' => 'Linux',
			'keyboardShortcuts.platform.android' => 'Android',
			'expiredBuild.title' => 'Esta build expirou',
			'expiredBuild.body' => 'Por favor, visite ham2k.com e obtenha uma versão mais recente.',
			'expiredBuild.visit' => 'Visitar ham2k.com',
			'expiredBuild.dismiss' => 'Continuar mesmo assim',
			'staleness.codePushFloorTitle' => 'Há uma atualização importante à espera',
			'staleness.codePushFloorBody' => 'Esta versão inclui uma correção que ainda não tem.',
			'staleness.restartToApply' => 'Reinicie a app para a aplicar.',
			'staleness.quitAndReopen' => 'Saia da app e abra-a novamente para a aplicar.',
			'staleness.reopenToApply' => 'Feche a app e abra-a novamente para a aplicar.',
			'staleness.ignoreForNow' => 'Ignorar por agora',
			'spotting.noQsoYet' => 'Ainda não há nenhum QSO registado para publicar spot.',
			'spotting.setFrequencyFirst' => 'Primeiro defina uma frequência.',
			'spotting.nothingToSpot' => 'Nada para spot — nenhuma extensão oferece spotting aqui.',
			'spotting.noSuchSource' => ({required Object source, required Object sources}) => 'Nenhuma fonte de spots corresponde a "${source}" — instaladas: ${sources}.',
			'spotting.sourceNotOffered' => ({required Object source, required Object sources}) => '"${source}" não publica spots aqui — disponíveis: ${sources}.',
			'spotting.selfSpotTo' => ({required Object sources}) => 'Fazer self-spot em ${sources}?',
			'spotting.selfSpotToWithComment' => ({required Object sources, required Object comment}) => 'Fazer self-spot em ${sources} com "${comment}"?',
			'spotting.selfSpottingTo' => ({required Object sources}) => 'A fazer self-spot em ${sources}…',
			'spotting.selfSpottingToComment' => ({required Object sources, required Object comment}) => 'A fazer self-spot em ${sources}: ${comment}',
			'spotting.spotLastTo' => ({required Object sources}) => 'Publicar em ${sources} um spot do último QSO registado?',
			'spotting.spotLastToWithComment' => ({required Object sources, required Object comment}) => 'Publicar em ${sources} um spot do último QSO registado com "${comment}"?',
			'spotting.spottingLastTo' => ({required Object sources}) => 'A publicar spot do último QSO em ${sources}…',
			'spotting.spottingLastToComment' => ({required Object sources, required Object comment}) => 'A publicar spot do último QSO em ${sources}: ${comment}',
			'spotting.spotCallTo' => ({required Object call, required Object sources}) => 'Publicar spot de ${call} em ${sources}?',
			'spotting.spotCallToWithComment' => ({required Object call, required Object sources, required Object comment}) => 'Publicar spot de ${call} em ${sources} com "${comment}"?',
			'spotting.spottingCallTo' => ({required Object call, required Object sources}) => 'A publicar spot de ${call} em ${sources}…',
			'spotting.spottingCallToComment' => ({required Object call, required Object sources, required Object comment}) => 'A publicar spot de ${call} em ${sources}: ${comment}',
			'spotting.incompleteCall' => 'Não é possível publicar spot de um indicativo incompleto — termine primeiro o indicativo.',
			'spotting.notACall' => ({required Object call}) => 'Não é possível publicar spot de ${call} — não é um indicativo.',
			'spotting.needsLiveTime' => 'Os spots só são criados com a hora em tempo real.',
			'spotting.spotFailed' => ({required Object source, required Object message}) => '${source} falhou: ${message}',
			'spotting.unknownError' => 'erro desconhecido',
			'spotting.notSent' => 'Spot não enviado.',
			'spotting.allSkipped' => 'Spot não enviado: todas as fontes de spots o ignoraram.',
			'spotting.notRefreshedOffline' => 'Sem ligação — os spots não foram atualizados',
			'spotting.noDestination' => 'Spot não enviado: nenhum destino o aceita — consulte Destinos nas configurações de Spotting.',
			'spotting.noAutoDestination' => 'Nenhum destino aceita re-spots automáticos — consulte Destinos nas configurações de Spotting.',
			'dataFiles.downloading' => 'A descarregar…',
			'dataFiles.upToDate' => 'Já está atualizado',
			'dataFiles.downloadFailedTitle' => ({required Object name}) => 'Não foi possível descarregar ${name}',
			'dataFiles.downloadFailedWebHint' => 'Pode ser um problema de rede, ou o servidor deste link pode não permitir descarregar diretamente a partir de um navegador. Experimente a app para computador ou para telemóvel, ou outro local de alojamento.',
			'dataFiles.downloadTimedOut' => 'O servidor demorou demasiado a responder. Tente novamente mais tarde.',
			'dataFiles.downloadServerError' => ({required Object host, required Object status}) => '${host} respondeu com um erro (HTTP ${status}). Tente novamente mais tarde.',
			'dataFiles.downloadNotAvailable' => ({required Object host, required Object status}) => '${host} não conseguiu fornecer este ficheiro (HTTP ${status}). Verifique se o endereço ainda está certo.',
			'dataFiles.downloadRefused' => ({required Object host}) => '${host} não é um endereço de onde esta extensão possa descarregar.',
			'dataFiles.downloadNotADatabase' => ({required Object host}) => '${host} respondeu com algo que não é o ficheiro — muitas vezes é a página de login de uma rede Wi-Fi. Tente novamente quando estiver online.',
			'dataFiles.n1mmHistoryNoMatch' => ({required Object stem}) => 'O N1MM não tem nenhum ficheiro de histórico de indicativos para ${stem}.',
			'dataFiles.n1mmHistoryUnavailable' => ({required Object stem}) => 'Não foi possível descarregar o histórico de indicativos do N1MM para ${stem}. Tente novamente mais tarde.',
			'dataFiles.processingFailedTitle' => ({required Object name}) => 'Não foi possível processar ${name}',
			'dataFiles.importTooSmall' => ({required Object imported, required Object existing}) => 'O ficheiro descarregado tinha apenas ${imported} dos ${existing} registos deste dispositivo, por isso os que ficaram de fora foram mantidos. Se o atualizar em Configurações › Dados Offline, é aceite mesmo assim.',
			'dataFiles.importedRecords' => ({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} registo importado para ${label}.', other: '${count} registos importados para ${label}.', ), 
			'dataFiles.importedData' => ({required Object label}) => 'Dados importados para ${label}.',
			'dataFiles.cleanedUpTitle' => 'Dados de extensões limpos',
			'dataFiles.removedData' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Removidos os dados de ${count} ficheiro de dados de extensões que já não estão instaladas.', other: 'Removidos os dados de ${count} ficheiros de dados de extensões que já não estão instaladas.', ), 
			'dataFiles.recordsProgress' => ({required Object end, required Object total}) => '${end} / ${total} registos',
			'dataFiles.recordsSoFar' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} registo', other: '${count} registos', ), 
			'dataFiles.definitionUnavailable' => 'A origem do ficheiro não forneceu uma definição — a extensão pode estar a reiniciar ou mal configurada. Tente novamente daqui a pouco.',
			'updates.updateAvailable' => 'Atualização disponível',
			'updates.newVersionAvailable' => ({required Object version}) => 'Está disponível uma nova versão (${version}).',
			'updates.getIt' => 'Obter',
			'updates.ok' => 'OK',
			'updates.updateReady' => 'Atualização pronta',
			'updates.restartToApply' => 'Foi descarregada uma atualização. Reinicie para a aplicar.',
			'updates.appliesNextLaunch' => 'Foi descarregada uma atualização. Será aplicada da próxima vez que abrir a app.',
			'updates.restartNow' => 'Reiniciar agora',
			'updates.reloadToUpdate' => 'Está disponível uma versão mais recente desta página. Recarregue para a obter.',
			'updates.reloadNow' => 'Recarregar agora',
			'updates.checkForUpdates' => 'Procurar Atualizações',
			'updates.checkingForUpdates' => 'A verificar atualizações…',
			'updates.upToDate' => 'Atualizado',
			'updates.checkFailed' => 'Não foi possível verificar atualizações',
			'updates.automaticChecks' => 'Verificar automaticamente',
			'updates.automaticChecksDescription' => 'Procurar novas versões em segundo plano, a partir da próxima vez que iniciar a app',
			'extensionService.runtimeNotReady' => 'O ambiente de execução das extensões não está pronto.',
			'extensionService.testFailed' => ({required Object error}) => 'O teste falhou: ${error}',
			'extensionService.connectedAs' => ({required Object identity}) => 'Ligado como ${identity}',
			'extensionService.invalidFieldConfiguration' => 'Configuração de campo inválida',
			'extensionService.invalidValue' => 'Valor inválido',
			'extensionService.validationError' => ({required Object error}) => 'Erro de validação: ${error}',
			'extensionService.actionFailed' => ({required Object error}) => 'A ação falhou: ${error}',
			'extensionService.commandFailed' => 'Não foi possível executar o comando',
			'extensionService.commandMayNotChangeSettings' => ({required Object name}) => '${name} não pode alterar configurações: não o pediu na instalação',
			'extensionService.commandMayNotControlRadio' => ({required Object name}) => '${name} não pode controlar o rádio: não o pediu na instalação',
			'extensionService.commandDeveloperOnly' => ({required Object name}) => '${name} não pode executar isso: é um dos comandos de desenvolvedor da própria app',
			'extensionService.changedSetting' => ({required Object name, required Object setting, required Object value}) => '${name} definiu ${setting} como ${value}',
			'extensionService.switchedLayout' => ({required Object name, required Object layout}) => '${name} mudou para o esquema ${layout}',
			'extensionService.addedLayout' => ({required Object name, required Object layout}) => '${name} adicionou o esquema ${layout}',
			'extensionService.changedLayout' => ({required Object name, required Object layout}) => '${name} alterou o esquema ${layout}',
			'extensionService.removedLayout' => ({required Object name, required Object layout}) => '${name} removeu o esquema ${layout}',
			'extensionService.changedTheme' => ({required Object name}) => '${name} alterou as cores',
			'extensionService.restoredTheme' => ({required Object name}) => '${name} repôs as suas cores',
			'extensionService.settingChangeFailed' => ({required Object name}) => '${name} não conseguiu alterar uma configuração',
			'extensionService.layoutChangeFailed' => ({required Object name}) => '${name} não conseguiu alterar os esquemas',
			'extensionService.themeChangeFailed' => ({required Object name}) => '${name} não conseguiu alterar as cores',
			'extensionService.commandDescribeBy' => ({required Object describe, required Object extension}) => '${describe} · ${extension}',
			'extensionService.reportUnavailable' => 'Não é possível enviar relatórios neste momento',
			'extensionService.stashUnavailable' => 'Não é possível aceder ao Arquivo de Ficheiros do Ham2K neste momento',
			'extensionService.activitySearchSourcesFailed' => ({required Object names}) => 'Sem resposta de ${names} à procura de atividades, por isso podem faltar alguns resultados.',
			'extensionService.activitySearchSomeSourcesFailed' => 'Algumas extensões de atividades não responderam à procura, por isso podem faltar alguns resultados.',
			'extensionService.timersSuspendedBudget' => ({required Object name}) => '${name} gastou demasiado tempo nos seus temporizadores. Ficam parados até as extensões reiniciarem.',
			'extensionService.timersSuspendedFailures' => ({required Object name}) => 'Os temporizadores de ${name} continuaram a falhar. Ficam parados até as extensões reiniciarem.',
			'extensionService.timersSuspendedInterrupted' => ({required Object name}) => '${name} ficou bloqueado num temporizador. Os seus temporizadores ficam parados até as extensões reiniciarem.',
			'gpsFollower.noPermissionTitle' => 'A localização GPS em tempo real está em pausa',
			'gpsFollower.noPermission' => 'Não é possível determinar a localização deste dispositivo. Permita o acesso à localização para manter a localização da operação atualizada em tempo real.',
			'operationLocationScreen.title' => 'Localização da Operação',
			'operationLocationScreen.selectedLocation' => 'Localização Selecionada',
			'operationLocationScreen.gridSquare' => 'Localizador de Maidenhead Grid',
			'operationLocationScreen.gridInvalid' => 'Precisa de 4, 6, 8 ou 10 caracteres, como FN31pr',
			'operationLocationScreen.suggestedLocations' => 'Localizações Sugeridas',
			'operationLocationScreen.deviceGps' => 'GPS do Dispositivo',
			'operationLocationScreen.peerGps' => ({required Object device}) => 'GPS de ${device}',
			'operationLocationScreen.receiverGps' => ({required Object receiver}) => 'GPS de ${receiver}',
			'operationLocationScreen.liveGps' => 'Localização GPS em tempo real',
			'operationLocationScreen.liveGpsNow' => ({required Object grid}) => '${grid} agora — atualizada a cada 5 minutos',
			'operationLocationScreen.locating' => 'A localizar…',
			'operationLocationScreen.gpsUnavailable' => 'Localização indisponível',
			'operationLocationScreen.permissionDenied' => 'Permissão de localização negada',
			'operationLocationScreen.permissionBlocked' => 'Permissão de localização bloqueada',
			'operationLocationScreen.moreDetails' => 'Mais Detalhes',
			'operationLocationScreen.stateOrProvince' => 'Estado ou Província (opcional)',
			'operationLocationScreen.controlsUnavailableTitle' => 'Controlos da atividade indisponíveis',
			'operationLocationScreen.controlsUnavailableReason' => 'Estas referências continuam utilizáveis; apenas não foi possível contactar as respetivas atividades.',
			'operationLocationScreen.controlsUnavailableRetry' => 'Tentar novamente',
			'operationLocationScreen.county' => 'Município (opcional)',
			'versionLabel.version' => ({required Object version}) => 'Versão ${version}',
			'versionLabel.patch' => ({required Object patch}) => 'Patch ${patch}',
			'versionLabel.build' => ({required Object build}) => 'build ${build}',
			'notices.emptyHistory' => 'Ainda não há avisos',
			'notices.webStorageInMemory' => 'Este navegador não conseguiu fornecer armazenamento persistente — o registo fica apenas em memória e será PERDIDO quando este separador for fechado. Use uma versão atual do Chrome, Firefox, Safari ou Edge.',
			'notices.webStorageUnreliable' => 'Este navegador está a usar um armazenamento alternativo que não é seguro com vários separadores — mantenha apenas um separador aberto, e mantenha a sincronização ativada.',
			'notices.logFromNewerBuildTitle' => 'Este registo precisa de uma versão mais recente',
			'notices.logFromNewerBuild' => ({required Object storage, required Object understood, required Object location}) => 'O seu registo foi escrito por uma versão mais recente desta app (versão de armazenamento ${storage}; esta entende ${understood}), por isso não pode ser aberto, e os novos contactos não serão guardados. Instale novamente a versão mais recente — ou, se pretendia executar esta build, aponte-a para outra pasta de dados. O registo está em ${location}',
			'notices.logFromNewerBuildNoLocation' => ({required Object storage, required Object understood}) => 'O seu registo foi escrito por uma versão mais recente desta app (versão de armazenamento ${storage}; esta entende ${understood}), por isso não pode ser aberto, e os novos contactos não serão guardados. Abra antes este registo com essa versão mais recente.',
			'notices.uncleanQuit' => 'Da última vez, esta app fechou antes de terminar de guardar, por isso as suas alterações mais recentes podem estar em falta.',
			'notices.unfinishedImportTitle' => 'Uma importação não foi concluída',
			'notices.unfinishedImport' => ({required Object filename, required Object total}) => 'Esta app fechou antes de terminar de importar ${filename}, por isso podem faltar alguns dos seus ${total} contactos. Importe o ficheiro novamente para adicionar os restantes: os contactos que já estão no registo são reconhecidos, não são adicionados duas vezes.',
			'notices.quitDuringImportTitle' => 'Ainda está a decorrer uma importação',
			'notices.quitDuringImport' => ({required Object filename, required Object written, required Object total}) => '${filename} ainda está a ser importado (${written} de ${total} contactos). Se sair agora, a importação para nesse ponto.',
			'notices.quitDuringImportKeep' => 'Continuar a importar',
			'notices.quitDuringImportQuit' => 'Sair mesmo assim',
			'notices.preferencesRestoredTitle' => 'Configurações restauradas a partir de um backup',
			'notices.preferencesRestored' => 'Não foi possível ler o ficheiro de configurações, por isso a app restaurou a última cópia válida. O que alterou na sessão anterior pode ter de ser definido novamente. O ficheiro ilegível fica guardado ao lado, com o nome shared_preferences.corrupt-….json.',
			'notices.preferencesResetTitle' => 'Configurações repostas',
			'notices.preferencesReset' => 'Não foi possível ler o ficheiro de configurações e não havia nenhum backup a que recorrer, por isso a app arrancou com as predefinições. O ficheiro ilegível fica guardado na pasta de dados da app, com o nome shared_preferences.corrupt-….json.',
			'notices.autoConnectHeldTitle' => ({required Object name}) => '${name} não foi ligado automaticamente',
			'notices.autoConnectHeld' => ({required Object name}) => 'Esta app deixou de responder da última vez que começou a ligar-se a ${name}, por isso desta vez não lhe tocou, para não arriscar que voltasse a acontecer. Verifique se o rádio está ligado e se o cabo está encaixado, e depois pressione Ligar nesse rádio nas Configurações.',
			'notices.keychainMoveTitle' => 'Não foi possível mover algumas palavras-passe',
			'notices.keychainMove' => 'O Ham2K Power Logger guarda agora as palavras-passe e os logins no porta-chaves com o seu próprio nome, mas ainda não foi possível mover para lá alguns dos seus. Até escolher, continua a usá-los onde estão. Escolha Tentar novamente para repetir a tentativa — o macOS pode pedir a palavra-passe do seu porta-chaves de início de sessão — ou continue sem eles e insira-os novamente onde for necessário.',
			'notices.keychainMoveRetry' => 'Tentar novamente',
			'notices.keychainMoveContinue' => 'Continuar sem eles',
			'notices.syncAccountReplacedTitle' => 'Este Mac está a sincronizar com uma nova conta',
			'notices.so2rSplit' => ({required Object radio}) => 'O rádio ${radio} está a operar em split com SO2R.',
			'notices.so2rSplitEnd' => 'Terminar split',
			'notices.syncAccountReplaced' => ({required Object account, required Object previous}) => 'A app não conseguiu trazer a identidade de sincronização deste Mac quando moveu as palavras-passe no porta-chaves, por isso o servidor de sincronização colocou-o numa nova conta (#${account}) e o seu registo está agora a sincronizar com ela. Para sincronizar antes com a sua conta anterior (#${previous}), vincule novamente este Mac a essa conta nas configurações de Sincronização.',
			'syncAccount.anonymous' => ({required Object id}) => 'Conta Anónima (#${id})',
			'syncAccount.pendingConfirmation' => ({required Object email}) => '${email} (confirmação pendente)',
			'syncAccount.pendingConfirmationWithId' => ({required Object email, required Object id}) => '${email} (confirmação pendente - #${id})',
			'deepLink.needsAnOperation' => 'Inicie primeiro uma operação, depois envie esse contacto novamente',
			'deepLink.waitingInOperation' => 'Esse contacto está à espera na operação por trás deste ecrã',
			'deepLink.waitingInChasing' => 'Esse contacto está à espera em Caça, atrás deste ecrã',
			'deepLink.unknownActivities' => ({required Object refs}) => 'Este dispositivo não tem nenhuma atividade para ${refs}, por isso essas referências ficaram de fora',
			'deepLink.activitiesUnavailable' => ({required Object refs}) => 'Não foi possível contactar as suas atividades, por isso ${refs} ficou de fora — tente esse link novamente',
			'deepLink.askTitle' => ({required Object sender}) => 'Link de ${sender}',
			'deepLink.askTitleUnknown' => 'Link de outra app',
			'deepLink.askTune' => ({required Object where}) => 'Sintonizar o rádio em ${where}?',
			'deepLink.askQso' => ({required Object calls}) => 'Preencher um contacto com ${calls}?',
			'deepLink.askQsoTuned' => ({required Object calls, required Object where}) => 'Preencher um contacto com ${calls} e sintonizar o rádio em ${where}?',
			'deepLink.askOperation' => ({required Object refs}) => 'Abrir a operação de ${refs}, ou iniciar uma se for necessário?',
			'deepLink.askJoin' => 'Pedir para aderir à operação partilhada a que este link se refere?',
			'deepLink.askRemember' => ({required Object sender}) => 'Não voltar a perguntar para links de ${sender}',
			'deepLink.askRememberUnknown' => 'Não voltar a perguntar para links de quaisquer outras apps',
			'deepLink.allow' => 'Permitir',
			'deepLink.deny' => 'Recusar',
			'confirmDevice.title' => 'Confirmar um Dispositivo',
			'confirmDevice.codePrompt' => 'Insira o código mostrado no dispositivo que quer aderir a esta conta.',
			'confirmDevice.code' => 'Código',
			'confirmDevice.lookUp' => 'Consultar',
			'confirmDevice.codeNotFound' => 'Nenhum pedido corresponde a esse código. Os códigos expiram ao fim de 10 minutos — peça um novo ao outro dispositivo.',
			'confirmDevice.linkExpired' => 'Esse link expirou. Peça ao outro dispositivo que mostre um novo código QR.',
			'confirmDevice.areYouSure' => ({required Object device}) => 'Vincular ${device} a esta conta?',
			'confirmDevice.unnamedDevice' => 'um dispositivo sem nome',
			'confirmDevice.grantWarning' => 'Poderá ler e alterar todas as operações e QSOs desta conta.',
			'confirmDevice.needsSyncTitle' => 'Este dispositivo ainda não sincroniza',
			'confirmDevice.needsSyncText' => 'Ative a sincronização do Ham2K Log Filer e vincule este dispositivo a uma conta antes de este poder admitir outro.',
			'confirmDevice.malformedRequest' => 'O servidor de sincronização enviou um pedido que esta app não conseguiu ler. Peça ao outro dispositivo que tente novamente.',
			'confirmDevice.linkIt' => 'Vincular Dispositivo',
			'switchAccounts.noAccountDetails' => 'Ainda não há detalhes da conta',
			'switchAccounts.currentAccount' => 'Conta atual',
			'switchAccounts.otherAccounts' => 'Outras contas',
			'switchAccounts.linkToAnother' => 'Vincular a outra conta',
			'switchAccounts.linkWithSibling' => 'Vincular com outra App Ham2K',
			'switchAccounts.linkWithPolo' => 'Vincular à conta da versão mais antiga',
			'switchAccounts.linkWithSiblingDescription' => 'Tem outra app Ham2K instalada. Vincule com a conta que ela usa.',
			'switchAccounts.siblingPrompt' => ({required Object app}) => 'Aprove o pedido em ${app}, depois volte aqui.',
			'switchAccounts.openSiblingAgain' => ({required Object app}) => 'Abrir ${app} novamente',
			'switchAccounts.siblingNoGrant' => 'Não funcionou? Abra-a novamente, ou volte atrás e vincule de outra forma.',
			'switchAccounts.siblingOpenFailed' => ({required Object app}) => 'Não foi possível abrir ${app}.',
			'switchAccounts.siblingLinkRenewed' => ({required Object app}) => 'O link expirou e há um novo pronto — abra ${app} novamente.',
			'switchAccounts.tryAgain' => 'Tentar novamente',
			'switchAccounts.linkWithQr' => 'Vincular com um código QR',
			'switchAccounts.linkWithQrDescription' => 'Leia-o com um dispositivo que já usa a conta',
			'switchAccounts.linkWithEmail' => 'Vincular com um endereço de email',
			'switchAccounts.linkWithEmailDescription' => 'Confirme com um código ou um link por email',
			'switchAccounts.enterEmailPrompt' => 'Insira o endereço de email da conta que quer que este dispositivo use.',
			'switchAccounts.emailAddress' => 'Endereço de email',
			'switchAccounts.linkAccount' => 'Vincular conta',
			'switchAccounts.copiedCode' => 'Código copiado para a área de transferência',
			'switchAccounts.copyCode' => 'Copiar código',
			'switchAccounts.codePrompt' => ({required Object email}) => 'Abra a app Ham2K num dispositivo já vinculado a ${email} e insira este código para aprovar o pedido:',
			'switchAccounts.waitingForConfirmation' => 'A aguardar confirmação…',
			'switchAccounts.sendEmailInstead' => 'Enviar antes um email de confirmação',
			'switchAccounts.emailSent' => ({required Object email}) => 'Foi enviado um email para ${email}. Abra-o e confirme o pedido para vincular este dispositivo.',
			'switchAccounts.resendEmail' => 'Reenviar email',
			'switchAccounts.qrPrompt' => 'Leia este código QR com um dispositivo já vinculado à conta que pretende — por exemplo, com uma app Ham2K no seu telemóvel.',
			'switchAccounts.serverUnreachable' => 'Não foi possível contactar o servidor de sincronização. Tente novamente mais tarde.',
			'switchAccounts.emailRequired' => 'Insira um endereço de email para vincular.',
			'switchAccounts.noAccountForEmail' => ({required Object email}) => 'Nenhuma conta encontrada para ${email}.',
			'switchAccounts.serverRejected' => ({required Object error}) => 'O servidor de sincronização rejeitou o pedido: ${error}',
			'switchAccounts.noLinkCode' => 'O servidor de sincronização não devolveu um código de vinculação. Tente novamente mais tarde.',
			'switchAccounts.noConfirmationCode' => 'O servidor de sincronização não enviou um código de confirmação. Tente novamente mais tarde.',
			'switchAccounts.switchNotAccepted' => 'Essa conta não aceitou a mudança. Tente antes vinculá-la com um endereço de email.',
			'switchAccounts.requestFailed' => 'Ocorreu um erro ao comunicar com o servidor de sincronização. Tente novamente mais tarde.',
			'switchAccounts.qsoCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} QSO', other: '${count} QSOs', ), 
			'switchAccounts.operationCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} operação', other: '${count} operações', ), 
			'qsonImport.title' => 'Importar Operação QSON',
			'qsonImport.description' => 'Criar uma nova operação a partir de um ficheiro QSON, tal como o Modo de Desenvolvedor o exporta aqui ou no PoLo.',
			'qsonImport.importing' => ({required Object filename}) => 'A importar ${filename}…',
			'qsonImport.failed' => ({required Object filename, required Object error}) => 'Não foi possível importar ${filename}: ${error}',
			'qsonImport.pickerFailed' => ({required Object error}) => 'Não foi possível abrir um ficheiro para importar: ${error}',
			'qsonImport.notUtf8' => ({required Object filename}) => '${filename} não é texto UTF-8, por isso não é um ficheiro QSON',
			'qsonImport.notJson' => ({required Object filename}) => '${filename} não é um ficheiro JSON, por isso não é um ficheiro QSON',
			'qsonImport.notOperation' => ({required Object filename}) => '${filename} não contém uma operação QSON',
			'qsonImport.busy' => 'Já está a decorrer uma importação. Aguarde que termine antes de iniciar outra.',
			'adifImport.title' => 'Importar QSOs de ADIF',
			'adifImport.reading' => ({required Object filename}) => 'A ler ${filename}…',
			'adifImport.comparing' => ({required Object filename}) => 'A comparar ${filename} com importações anteriores…',
			'adifImport.totalInFile' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} registo', other: '${formatted} registos', ), 
			'adifImport.totalInFileUnique' => ({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${total} registos, ${unique} QSO único', other: '${total} registos, ${unique} QSOs únicos', ), 
			'adifImport.alreadyLogged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} já no seu registo', other: '${formatted} já no seu registo', ), 
			'adifImport.importedBefore' => ({required Object date}) => 'Este ficheiro já foi importado em ${date}',
			'adifImport.downloadCopy' => 'Descarregá-lo',
			'adifImport.copyUnavailable' => ({required Object filename}) => 'Não foi possível descarregar a cópia de ${filename}.',
			'adifImport.noCopyKept' => ({required Object filename}) => 'Não há nenhuma cópia guardada de ${filename}.',
			'adifImport.copySaved' => ({required Object location}) => 'Guardado em ${location}',
			'adifImport.copySavedNamed' => ({required Object names}) => 'Guardado: ${names}',
			'adifImport.deletedSkipped' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} eliminado do seu registo, por isso não volta a ser importado', other: '${formatted} eliminados do seu registo, por isso não voltam a ser importados', ), 
			'adifImport.stationCallTitle' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} QSO não indica com que indicativo foi feito', other: '${formatted} QSOs não indicam com que indicativo foram feitos', ), 
			'adifImport.stationCallLabel' => 'Importá-los como',
			'adifImport.stationCallConfirm' => 'Continuar',
			'adifImport.willImport' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} será importado', other: '${formatted} serão importados', ), 
			'adifImport.newContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} contacto novo', other: '${formatted} contactos novos', ), 
			'adifImport.merging' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} será intercalado com um contacto existente', other: '${formatted} serão intercalados com contactos existentes', ), 
			'adifImport.showChanges' => 'Mostrar alterações',
			'adifImport.hideChanges' => 'Ocultar alterações',
			'adifImport.replacedValue' => ({required Object field, required Object was, required Object now}) => '${field}: ${was} → ${now}',
			'adifImport.emptyValue' => '(vazio)',
			'adifImport.filledFields' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} campo vazio preenchido', other: '${formatted} campos vazios preenchidos', ), 
			'adifImport.moreContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'e mais ${count} contacto', other: 'e mais ${formatted} contactos', ), 
			'adifImport.noReplacements' => 'Nada no seu registo é substituído',
			'adifImport.unusable' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} não pode ser importado (sem indicativo)', other: '${formatted} não podem ser importados (sem indicativo)', ), 
			'adifImport.flagged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} precisa de uma análise mais atenta', other: '${formatted} precisam de uma análise mais atenta', ), 
			'adifImport.missingRefs' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Não foi possível ler as referências e confirmações de ${count} contacto', other: 'Não foi possível ler as referências e confirmações de ${formatted} contactos', ), 
			'adifImport.partialRefs' => ({required num count, required Object programs, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'As referências ou confirmações de ${programs} podem estar incompletas em ${count} contacto', other: 'As referências ou confirmações de ${programs} podem estar incompletas em ${formatted} contactos', ), 
			'adifImport.stackingTypesUnknown' => 'Os contactos intercalados podem perder uma referência — as atividades não conseguiram indicar que tipos se acumulam. Cancele e tente novamente para evitar isto.',
			'adifImport.nothingToImport' => 'Nada neste ficheiro pode ser importado',
			'adifImport.confirm' => 'Importar',
			'adifImport.importing' => ({required Object filename}) => 'A importar ${filename}…',
			'adifImport.imported' => ({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} contacto importado de ${filename}', other: '${formatted} contactos importados de ${filename}', ), 
			'adifImport.failed' => ({required Object filename, required Object error}) => 'Não foi possível importar ${filename}: ${error}',
			'adifImport.notAdif' => ({required Object filename}) => '${filename} não parece ser um ficheiro ADIF',
			'adifImport.needsManage' => 'Só o proprietário ou um gestor desta operação partilhada pode importar ficheiros para ela',
			'adifImport.needsAccountManage' => 'Só o proprietário ou um gestor desta conta pode importar ficheiros para ela',
			'adifImport.stationWarning' => ({required Object calls, required Object station}) => 'Aviso: este ADIF tem QSOs de ${calls}, mas serão importados como ${station} se continuar.',
			'adifImport.stationCallJoin' => ' e ',
			'adifImport.noDate' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} não tem data e não pode ser importado', other: '${formatted} não têm data e não podem ser importados', ), 
			'adifImport.activationFound' => ({required Object refs}) => 'Este ficheiro regista uma ativação de ${refs}.',
			'adifImport.addActivation' => 'Adicioná-la a esta operação',
			'adifImport.recordFailed' => ({required Object filename}) => 'Não foi possível guardar o registo da importação de ${filename}, por isso, ao importá-lo novamente, não será indicado que já tinha sido importado.',
			'adifImport.shortfall' => ({required Object written, required Object planned}) => 'Só foi possível aplicar ${written} de ${planned} — o registo mudou enquanto decidia.',
			'adifImport.busy' => 'Já está a decorrer uma importação. Aguarde que termine antes de iniciar outra.',
			'adifImport.tooMany' => ({required Object filename, required Object limit}) => '${filename} tem mais de ${limit} QSOs, o máximo que uma operação pode importar de uma vez.',
			'adifImport.tooManyDeveloper' => ({required Object filename, required Object limit}) => '${filename} tem mais de ${limit} QSOs. Importar um ADIF para uma operação destina-se a adicionar alguns QSOs, não a trazer um registo grande — para isso use a vista de Registos. O modo de desenvolvedor permite importá-lo mesmo assim, se tiver a certeza.',
			'adifImport.importAnyway' => 'Importar mesmo assim',
			'offline.statusOffline' => 'Internet: OFFLINE',
			'offline.statusOnline' => 'Internet: ligada',
			'offline.noRoute' => 'Sem qualquer ligação de rede.',
			'offline.unreachable' => 'A rede está a funcionar, mas nenhum servidor responde — muitas vezes é sinal de uma página de login à espera num navegador.',
			'offline.reachable' => 'Todos os serviços estão a responder como esperado.',
			'offline.whatStops' => 'As consultas, os spots e os ficheiros de dados estão em pausa. O registo e a sincronização nas proximidades não.',
			'offline.servicesTitle' => 'Serviços',
			'offline.noServices' => 'Ainda nenhum serviço comunicou o seu estado.',
			'offline.lastSuccess' => ({required Object when}) => 'Respondeu pela última vez há ${when}',
			'offline.neverSucceeded' => 'Ainda não respondeu',
			'offline.nextAttempt' => ({required Object when}) => 'Próxima tentativa daqui a ${when}',
			'offline.nextAttemptNow' => 'Próxima tentativa iminente',
			'offline.retry' => 'Tentar agora',
			'offline.retrying' => 'A tentar…',
			'offline.retryReached' => 'Novamente online.',
			_ => null,
		} ?? switch (path) {
			'offline.retryUnreachable' => 'Continua sem resposta.',
			'offline.retryNotAttempted' => 'Nada para enviar neste momento.',
			'offline.retryThrottled' => 'Tentativa feita agora mesmo — aguarde um momento.',
			'offline.retryDisabled' => 'A sincronização está desativada, por isso não há nada com que testar a ligação.',
			'offline.syncService' => 'Sincronização Ham2K LoFi',
			'offline.retryInFlight' => 'Tentativa já em curso — aguarde.',
			'exportSettings.defaultsDescription' => 'Configurações base para todas as exportações, com modelos de nome de ficheiro e de título separados para atividades de referência e outras atividades. Cada tipo de exportação pode ter as suas próprias predefinições ou configurações personalizadas.',
			'exportSettings.referenceActivities' => 'Atividades de Referência',
			'exportSettings.otherActivities' => 'Outras Atividades',
			'exportSettings.adifFields' => 'Campos ADIF',
			'exportSettings.loadFailed' => 'Não foi possível carregar as configurações de exportação.',
			'exportSettings.retry' => 'Tentar novamente',
			'exportSettings.compactFileNamesDescriptionOn' => 'Nomes de ficheiro compactos, como N0CALL@US-1234-20260715.adi.',
			'exportSettings.compactFileNamesDescriptionOff' => 'Nomes de ficheiro descritivos, como 2026-07-15 N0CALL at US-1234.adi.',
			'exportSettings.includePrivateDataDescriptionOn' => 'A incluir nomes, moradas, emails, notas e localizações precisas nos ficheiros ADIF.',
			'exportSettings.includePrivateDataDescriptionOff' => 'A omitir nomes, moradas, emails e notas; a limitar as localizações a grids de seis caracteres.',
			'exportSettings.includeLookupDataDescriptionOn' => 'A incluir informações de serviços de consulta de indicativos.',
			'exportSettings.includeLookupDataDescriptionOff' => 'A omitir informações de serviços de consulta de indicativos; a manter os valores inseridos manualmente.',
			'exportSettings.customTemplatesDescriptionOn' => 'Os seus modelos personalizados estão ativos e podem ser editados abaixo.',
			'exportSettings.customTemplatesDescriptionOff' => 'Os modelos predefinidos estão ativos. Os seus modelos personalizados ficam guardados para mais tarde.',
			'exportSettings.type' => 'Tipo de exportação',
			'exportSettings.defaults' => 'Predefinições',
			'exportSettings.includeLookupData' => 'Incluir dados de consulta',
			'exportSettings.customTemplates' => 'Modelos personalizados',
			'exportSettings.filenameTemplate' => 'Modelo de nome de ficheiro',
			'exportSettings.compactFilenameTemplate' => 'Modelo de nome de ficheiro compacto',
			'exportSettings.titleTemplate' => 'Modelo de título',
			'exportSettings.adifNotesTemplate' => 'Notas de ADIF QSO',
			'exportSettings.adifCommentTemplate' => 'Comentários de ADIF QSO',
			'exportSettings.adifQslMessageTemplate' => 'Mensagem de QSL ADIF',
			'exportSettings.shared' => 'As configurações aplicam-se a todas as extensões que usam este tipo de exportação.',
			'templateEditor.previewLabel' => 'Pré-visualização:',
			'templateEditor.reset' => 'Repor',
			'templateEditor.docs' => 'Documentação de Modelos',
			'templateEditor.preview' => 'Pré-visualização de exemplo',
			'templateEditor.reference' => 'Referência de modelos',
			'templateEditor.attributes' => 'Atributos Disponíveis',
			'templateEditor.filters' => 'Filtros',
			'templateEditor.flowControl' => 'Controlo de Fluxo',
			'templateEditor.unavailable' => 'A pré-visualização fica indisponível até as extensões estarem prontas.',
			'templateEditor.empty' => '(resultado vazio)',
			'fileOpen.dropHint' => 'Largue o seu ficheiro aqui',
			'fileOpen.chooseTitle' => ({required Object filename}) => 'Abrir ${filename}',
			'fileOpen.cannotOpen' => ({required Object filename}) => 'Não é possível abrir ${filename}',
			'fileOpen.cannotOpenDetail' => 'Não reconhecemos o conteúdo deste ficheiro',
			'fileOpen.installExtension' => 'Instalar a extensão',
			'fileOpen.importKeyboardShortcuts' => 'Importar como conjunto de atalhos de teclado',
			'fileOpen.importCwMessages' => 'Importar como conjunto de mensagens de CW',
			'fileOpen.importVoiceMessages' => 'Importar como conjunto de mensagens de voz',
			'fileOpen.importTheme' => 'Importar como tema',
			'fileOpen.importIntoLogs' => 'Importar para Registos',
			'fileOpen.importInto' => ({required Object name}) => 'Importar para ${name}',
			'fileOpen.importAsOperation' => 'Importar como nova operação',
			'fileOpen.importLayoutInto' => ({required Object view}) => 'Importar como esquema de ${view}',
			'fileOpen.importChaseClaims' => 'Importar para Caça',
			'sharedOperations.joined' => 'Aderiu a uma operação partilhada',
			'sharedOperations.joinedFor' => ({required Object owner}) => 'Aderiu a uma operação partilhada de ${owner}',
			'sharedOperations.asked' => 'Pediu para aderir. O proprietário ou um gestor decidirá',
			'sharedOperations.askedTo' => ({required Object title, required Object owner}) => 'Pediu para aderir a ${title}. ${owner} ou um gestor decidirá',
			'sharedOperations.unknownCode' => 'Nenhuma operação partilhada tem esse código de adesão',
			'sharedOperations.removed' => 'Este dispositivo foi removido dessa operação',
			'sharedOperations.rateLimited' => 'Demasiadas tentativas. Tente novamente mais tarde',
			'sharedOperations.rateLimitedFor' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Demasiadas tentativas. Tente novamente daqui a ${count} minuto', other: 'Demasiadas tentativas. Tente novamente daqui a ${count} minutos', ), 
			'sharedOperations.ownOperation' => 'Essa é uma das suas operações',
			'sharedOperations.unexpected' => 'Não foi possível aderir: a resposta não foi compreendida',
			'sharedOperations.noAccount' => 'Ative a sincronização nas Configurações para aderir a uma operação partilhada',
			'sharedOperations.failed' => ({required Object error}) => 'Não foi possível aderir: ${error}',
			'sharedOperations.unavailable' => 'Não foi possível contactar o servidor de sincronização para aderir',
			'sharedOperations.noNearby' => 'Nenhum dispositivo nas proximidades tem esse código de adesão, e não é possível contactar o servidor de sincronização',
			'sharedOperations.request' => ({required Object call}) => '${call} pede para aderir',
			'sharedOperations.requestTo' => ({required Object call, required Object title}) => '${call} pede para aderir a ${title}',
			'sharedOperations.requestOpen' => 'Abrir',
			'sharedOperations.joinedTo' => ({required Object title}) => 'Aderiu a ${title}',
			'sharedOperations.declinedFor' => ({required Object owner}) => 'O seu pedido para aderir à operação partilhada de ${owner} foi recusado',
			'sharedOperations.declined' => 'O seu pedido para aderir a uma operação partilhada foi recusado',
			'sharedOperations.recoverFrom' => ({required Object title, required Object device}) => 'Recuperar ${title} a partir de ${device}?',
			'sharedOperations.recoverAnyFrom' => ({required Object device}) => 'Recuperar a sua operação partilhada a partir de ${device}?',
			'sharedOperations.recover' => 'Recuperar',
			'sharedOperations.recoverLater' => 'Agora Não',
			'sharedOperations.proposed.kept' => ({required Object title}) => 'Os membros guardaram ${title} enquanto os seus dispositivos estavam ausentes',
			'sharedOperations.proposed.keptAny' => 'Os membros guardaram uma das suas operações partilhadas enquanto os seus dispositivos estavam ausentes',
			'sharedOperations.proposed.review' => 'Rever',
			'sharedOperations.proposed.title' => 'O que os membros guardaram',
			'sharedOperations.proposed.body' => 'Enquanto os seus dispositivos estavam ausentes, os dispositivos dos membros guardaram esta operação partilhada. Aceite para a adicionar aos seus registos com tudo o que eles guardaram.',
			'sharedOperations.proposed.station' => ({required Object call}) => 'Estação: ${call}',
			'sharedOperations.proposed.qsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} contacto', other: '${count} contactos', ), 
			'sharedOperations.proposed.members' => ({required Object calls}) => 'Guardada por ${calls}',
			'sharedOperations.proposed.accept' => 'Aceitar',
			'sharedOperations.proposed.unreadable' => 'Não foi possível ler o que os membros guardaram. Tente novamente mais tarde',
			'sharedOperations.proposed.gone' => 'Já não há nada pendente para esta operação',
			'sharedOperations.proposed.notTaken' => 'Não foi possível adicionar esta operação aos seus registos',
			'sharedOperations.proposed.noRecord' => 'Os membros guardaram contactos, mas não a operação em si. Tente novamente quando eles tiverem sincronizado',
			'sharedOperations.ended.offer' => ({required Object title}) => '${title} terminou. Guardar uma cópia nos seus registos?',
			'sharedOperations.ended.offerAny' => 'Uma operação partilhada terminou. Guardar uma cópia nos seus registos?',
			'sharedOperations.ended.keep' => 'Guardar uma cópia',
			'sharedOperations.ended.noThanks' => 'Não, obrigado',
			'sharedOperations.ended.notKept' => ({required Object title}) => 'Não foi possível guardar uma cópia de ${title}. Tentar novamente?',
			'sharedOperations.ended.untitled' => 'uma operação partilhada',
			'sharedOperations.ended.purgedEnded' => ({required Object title}) => 'Removemos ${title} deste dispositivo: a partilha terminou',
			'sharedOperations.ended.purgedRemoved' => ({required Object title}) => 'Removemos ${title} deste dispositivo: foi removido dessa operação',
			'sharedOperations.ended.purgedLeft' => ({required Object title}) => 'Removemos ${title} deste dispositivo: saiu dessa operação',
			'sharedOperations.noAnswer' => 'O dispositivo nas proximidades com esse código de adesão não respondeu. Tente novamente',
			'sharedOperations.refused.title' => 'Alteração não guardada',
			'sharedOperations.refused.sharingEnded' => 'Esta operação partilhada terminou. Ainda pode lê-la, mas não alterá-la',
			'sharedOperations.refused.notAdmitted' => 'Este dispositivo não está a participar nesta operação partilhada neste momento, por isso não a pode alterar',
			'sharedOperations.refused.noMaker' => 'A sincronização tem de estar ativada e ligada à sua conta para registar contactos nesta operação partilhada',
			'sharedOperations.refused.viewOnly' => 'Pode ver esta operação partilhada, mas não registar contactos nela',
			'sharedOperations.refused.notOwnContact' => 'Nesta operação partilhada, só pode alterar os contactos que este dispositivo registou',
			'sharedOperations.refused.needsManage' => 'Só o proprietário ou um gestor desta operação partilhada pode alterar isso',
			'sharedOperations.refused.needsOwner' => 'Só o proprietário desta operação partilhada pode alterar isso',
			'diagInfo.title' => 'Informações de Diagnóstico',
			'diagInfo.gathering' => 'A recolher informações de diagnóstico…',
			'diagInfo.copy' => 'Copiar',
			'diagInfo.copied' => 'Informações de diagnóstico copiadas para a área de transferência',
			'diagInfo.send' => 'Enviar para o servidor',
			'diagInfo.sent' => 'Enviado. Obrigado!',
			'diagInfo.notSent' => 'Esta build não pode enviar relatórios. Em alternativa, copie o texto e envie-o para nós',
			'diagInfo.sendFailed' => 'Não foi possível enviar. Em alternativa, copie o texto e envie-o para nós',
			'diagInfo.offline' => 'Está offline. Em alternativa, copie o texto e envie-o para nós',
			'diagInfo.copyFailed' => 'Não foi possível copiar. Em alternativa, selecione o texto e copie-o',
			'wrapped.title' => ({required Object year}) => 'Wrapped ${year}',
			'wrapped.close' => 'Fechar o Wrapped',
			'wrapped.previous' => 'Diapositivo anterior',
			'wrapped.next' => 'Diapositivo seguinte',
			'wrapped.shareMessage' => ({required Object year}) => 'O meu ${year} no ar, com o Ham2K Power Logger #Ham2KWrapped',
			'wrapped.fileName' => ({required Object year, required Object slide}) => 'wrapped-${year}-${slide}',
			'wrapped.shareFailed' => 'Não foi possível partilhar o diapositivo. Tente novamente.',
			'wrapped.saveFailed' => ({required Object error}) => 'Não foi possível guardar o diapositivo: ${error}',
			'wrapped.copyFailed' => 'A área de transferência não aceitou a imagem. Tente novamente.',
			'wrapped.footer.whose' => ({required Object call}) => '${call} em',
			'wrapped.intro.kicker' => 'O seu',
			'wrapped.intro.onTheAir' => 'no ar',
			'wrapped.intro.counting' => ({required Object percent}) => 'A sintonizar… ${percent}%',
			'wrapped.intro.error' => 'Não foi possível ler o seu registo',
			'wrapped.intro.notEnough' => ({required Object count, required Object year}) => 'O Wrapped precisa de ${count} QSOs em ${year}',
			'wrapped.intro.swipe' => 'Deslize para cima para desembrulhar o seu ano!',
			'wrapped.intro.swipeDesktop' => 'Desloque-se para baixo para desembrulhar o seu ano!',
			'wrapped.totals.kicker' => 'Este ano registou',
			'wrapped.totals.qsos' => 'QSOs',
			'wrapped.totals.operations' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'em ${fmtCount} operação', other: 'em ${fmtCount} operações', ), 
			'wrapped.totals.days' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'em ${fmtCount} dia', other: 'em ${fmtCount} dias diferentes', ), 
			'wrapped.totals.hours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'ao longo de uma hora no ar', other: 'ao longo de ${fmtCount} horas no ar', ), 
			'wrapped.totals.minutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'ao longo de um minuto no ar', other: 'ao longo de ${fmtCount} minutos no ar', ), 
			'wrapped.totals.everyMinutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${fmtCount} minuto', other: '${fmtCount} minutos', ), 
			'wrapped.totals.everyHours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${fmtCount} hora', other: '${fmtCount} horas', ), 
			'wrapped.totals.every' => ({required Object every}) => 'É um QSO a cada ${every},',
			'wrapped.totals.allYear' => 'o ano inteiro.',
			'wrapped.bandsModes.kicker' => 'A sua casa no dial foi',
			'wrapped.bandsModes.busiest' => ({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${freq} · ${fmtCount} QSO', other: '${freq} · ${fmtCount} QSOs', ), 
			'wrapped.bandsModes.cwLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${fmtCount} QSO em CW faz de si', other: '${fmtCount} QSOs em CW fazem de si', ), 
			'wrapped.bandsModes.phoneLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${fmtCount} QSO em fonia faz de si', other: '${fmtCount} QSOs em fonia fazem de si', ), 
			'wrapped.bandsModes.dataLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${fmtCount} QSO digital faz de si', other: '${fmtCount} QSOs digitais fazem de si', ), 
			'wrapped.bandsModes.cwPersona' => 'um fino apreciador de CW',
			'wrapped.bandsModes.phonePersona' => 'uma voz do éter',
			'wrapped.bandsModes.dataPersona' => 'um encantador de modos digitais',
			'wrapped.activations.kicker' => 'Foi para o terreno e ativou',
			'wrapped.activations.countLine' => ({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'em ${fmtCount} ativação ${program} completa', other: 'em ${fmtCount} ativações ${program} completas', ), 
			'wrapped.activations.favorite' => 'O seu local favorito',
			'wrapped.activations.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${fmtCount} ativação', other: '${fmtCount} ativações', ), 
			'wrapped.hunting.kicker' => 'Do outro lado, caçou',
			'wrapped.hunting.countLine' => ({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'em ${fmtCount} QSO ${program}', other: 'em ${fmtCount} QSOs ${program}', ), 
			'wrapped.hunting.favorite' => 'A referência a que voltou sempre',
			'wrapped.hunting.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${fmtCount} QSO', other: '${fmtCount} QSOs', ), 
			'wrapped.programRefs' => ({required Object unit, required Object program}) => '${unit} ${program}',
			'wrapped.programs.pota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'parque', other: 'parques', ), 
			'wrapped.programs.sota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'cume', other: 'cumes', ), 
			'wrapped.programs.wwff' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'reserva natural', other: 'reservas naturais', ), 
			'wrapped.programs.gma' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'cume', other: 'cumes', ), 
			'wrapped.programs.wwbota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'bunker', other: 'bunkers', ), 
			'wrapped.programs.blha' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'farol', other: 'faróis', ), 
			'wrapped.programs.ela' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'farol', other: 'faróis', ), 
			'wrapped.programs.bca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'castelo', other: 'castelos', ), 
			'wrapped.programs.eca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'castelo', other: 'castelos', ), 
			'wrapped.programs.wca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'castelo', other: 'castelos', ), 
			'wrapped.programs.llota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'lago', other: 'lagos', ), 
			'wrapped.programs.siota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'silo', other: 'silos', ), 
			'wrapped.programs.tota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'torre', other: 'torres', ), 
			'wrapped.programs.mota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'moinho', other: 'moinhos', ), 
			'wrapped.programs.zlota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'local', other: 'locais', ), 
			'wrapped.programs.pga' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'gmina', other: 'gminas', ), 
			'wrapped.programs.generic' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'referência', other: 'referências', ), 
			'wrapped.people.kicker' => 'Trabalhou',
			'wrapped.people.stations' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'estação diferente', other: 'estações diferentes', ), 
			'wrapped.people.once' => ({required Object fmtCount}) => '${fmtCount} delas apenas uma vez',
			'wrapped.people.bestie' => 'O seu melhor amigo no ar',
			'wrapped.people.together' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${fmtCount} QSO juntos', other: '${fmtCount} QSOs juntos', ), 
			'wrapped.people.regulars' => 'Também na sua marcação rápida',
			'wrapped.people.qsos' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${fmtCount} QSO', other: '${fmtCount} QSOs', ), 
			'wrapped.dxcc.kicker' => 'Os seus sinais chegaram a',
			'wrapped.dxcc.entities' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'entidade DXCC', other: 'entidades DXCC', ), 
			'wrapped.dxcc.continents' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'em ${fmtCount} continente', other: 'em ${fmtCount} continentes', ), 
			'wrapped.dxcc.newToLog' => ({required Object fmtCount}) => 'Novas no seu registo: ${fmtCount}',
			'wrapped.dxcc.andMore' => ({required Object fmtCount}) => 'e mais ${fmtCount}',
			'wrapped.dxcc.mostWorked' => 'Mais trabalhadas',
			'wrapped.map.kicker' => 'Onde chegaram os seus QSOs',
			'wrapped.map.gridSquares' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'grid', other: 'grids', ), 
			'wrapped.map.fields' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'em ${fmtCount} campo Maidenhead', other: 'em ${fmtCount} campos Maidenhead', ), 
			'wrapped.map.ours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'e operou a partir de ${fmtCount} grid', other: 'e operou a partir de ${fmtCount} grids', ), 
			'wrapped.distance.kicker' => 'Os seus sinais percorreram',
			'wrapped.distance.km' => 'quilómetros',
			'wrapped.distance.miles' => 'milhas',
			'wrapped.distance.moon' => ({required Object fmtCount}) => 'Isso dá ${fmtCount} viagens à Lua',
			'wrapped.distance.laps' => ({required Object fmtCount}) => 'Isso dá ${fmtCount} voltas à Terra',
			'wrapped.distance.partLap' => ({required Object percent}) => 'Isso é ${percent}% de uma volta à Terra',
			'wrapped.distance.longest' => 'O seu QSO mais longo alcançou',
			'wrapped.time.kicker' => 'As suas horas de operação dizem',
			'wrapped.time.nightOwl' => 'Ave Noturna',
			'wrapped.time.nightOwlLine' => 'As bandas são melhores depois de escurecer',
			'wrapped.time.earlyBird' => 'Patrulha da Alvorada',
			'wrapped.time.earlyBirdLine' => 'No ar antes do pequeno-almoço',
			'wrapped.time.lunchBreak' => 'Operador da Hora de Almoço',
			'wrapped.time.lunchBreakLine' => 'Sandes numa mão, microfone na outra',
			'wrapped.time.weekendWarrior' => 'Guerreiro de Fim de Semana',
			'wrapped.time.weekendWarriorLine' => 'Os sábados e domingos são para fazer rádio',
			'wrapped.time.anytime' => 'Operador a Qualquer Hora',
			'wrapped.time.anytimeLine' => 'Qualquer hora é boa para fazer rádio',
			'wrapped.time.bestHour' => ({required num count, required Object fmtCount, required Object date, required Object time}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Melhor hora: ${fmtCount} QSO, ${date} às ${time}', other: 'Melhor hora: ${fmtCount} QSOs, ${date} às ${time}', ), 
			'wrapped.time.busiestDay' => ({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Dia mais movimentado: ${date}, ${fmtCount} QSO', other: 'Dia mais movimentado: ${date}, ${fmtCount} QSOs', ), 
			'wrapped.endings.kicker' => 'Trabalhou indicativos terminados em',
			'wrapped.endings.kickerAll' => 'Indicativos terminados em todas as letras,',
			'wrapped.endings.aToZ' => 'de A a Z',
			'wrapped.endings.ofLetters' => ({required Object total}) => 'de ${total} letras',
			'wrapped.endings.all' => 'Todas, sem exceção.',
			'wrapped.endings.missing' => ({required Object letters}) => 'Ainda em falta: ${letters}',
			'wrapped.endings.missingCount' => ({required Object fmtCount}) => '${fmtCount} letras ainda por encontrar',
			'wrapped.endings.nextYear' => 'Algo para caçar no próximo ano',
			'wrapped.support.weWantTo' => 'Queremos dizer',
			'wrapped.support.thankYou' => 'Obrigado',
			'wrapped.support.trusting' => 'por confiar todos esses QSOs ao Ham2K!',
			'wrapped.support.isSupporter' => ({required Object year}) => 'e obrigado por ser um apoiante de ${year}!',
			'wrapped.support.moreHelp' => 'Mas mais ajuda é sempre bem-vinda para manter este projeto em andamento.',
			'wrapped.support.isSubscriber' => 'e obrigado por ser subscritor!',
			'wrapped.support.badgeToo' => ({required Object year}) => 'Quer também o emblema de ${year}?',
			'wrapped.support.lastChance' => ({required Object year}) => 'Esta é a sua última oportunidade de obter o emblema de ${year}',
			'wrapped.support.openSource' => 'Esta app é gratuita e Open Source.',
			'wrapped.support.relyOnYou' => 'Dependemos do apoio de utilizadores como si para manter este projeto em andamento!',
			'wrapped.support.sharingHelps' => 'Hoje não? Partilhar o seu Wrapped também ajuda.',
			'wrapped.support.become' => ({required Object year}) => 'Tornar-se Apoiante de ${year}',
			'wrapped.support.contributeMore' => 'Contribuir mais',
			'wrapped.notice.title' => 'É hora de refletir',
			'wrapped.notice.text' => ({required Object year}) => 'sobre o seu ${year}',
			'wrapped.notice.go' => 'Vamos lá!',
			'wrapped.settingsRow.title' => ({required Object year}) => 'Wrapped ${year}',
			'wrapped.settingsRow.description' => 'O seu ano no radioamadorismo!',
			_ => null,
		};
	}
}
