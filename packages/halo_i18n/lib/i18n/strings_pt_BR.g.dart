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
import 'strings_pt.g.dart';

// Path: <root>
class TranslationsPtBr extends TranslationsPt with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsPtBr({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ptBr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <pt-BR>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsPtBr _root = this; // ignore: unused_field

	@override 
	TranslationsPtBr $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsPtBr(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$pt_BR common = _Translations$common$pt_BR._(_root);
	@override late final _Translations$onboarding$pt_BR onboarding = _Translations$onboarding$pt_BR._(_root);
	@override late final _Translations$startScreen$pt_BR startScreen = _Translations$startScreen$pt_BR._(_root);
	@override late final _Translations$testerOverlay$pt_BR testerOverlay = _Translations$testerOverlay$pt_BR._(_root);
	@override late final _Translations$extensionsPanel$pt_BR extensionsPanel = _Translations$extensionsPanel$pt_BR._(_root);
	@override late final _Translations$home$pt_BR home = _Translations$home$pt_BR._(_root);
	@override late final _Translations$chase$pt_BR chase = _Translations$chase$pt_BR._(_root);
	@override late final _Translations$dialogs$pt_BR dialogs = _Translations$dialogs$pt_BR._(_root);
	@override late final _Translations$operation$pt_BR operation = _Translations$operation$pt_BR._(_root);
	@override late final _Translations$map$pt_BR map = _Translations$map$pt_BR._(_root);
	@override late final _Translations$mapsView$pt_BR mapsView = _Translations$mapsView$pt_BR._(_root);
	@override late final _Translations$activitiesView$pt_BR activitiesView = _Translations$activitiesView$pt_BR._(_root);
	@override late final _Translations$loggingControls$pt_BR loggingControls = _Translations$loggingControls$pt_BR._(_root);
	@override late final _Translations$formChrome$pt_BR formChrome = _Translations$formChrome$pt_BR._(_root);
	@override late final _Translations$qsoEditForm$pt_BR qsoEditForm = _Translations$qsoEditForm$pt_BR._(_root);
	@override late final _Translations$qsoList$pt_BR qsoList = _Translations$qsoList$pt_BR._(_root);
	@override late final _Translations$loggingPanel$pt_BR loggingPanel = _Translations$loggingPanel$pt_BR._(_root);
	@override late final _Translations$fyi$pt_BR fyi = _Translations$fyi$pt_BR._(_root);
	@override late final _Translations$callInfo$pt_BR callInfo = _Translations$callInfo$pt_BR._(_root);
	@override late final _Translations$settings$pt_BR settings = _Translations$settings$pt_BR._(_root);
	@override late final _Translations$commands$pt_BR commands = _Translations$commands$pt_BR._(_root);
	@override late final _Translations$commandDialog$pt_BR commandDialog = _Translations$commandDialog$pt_BR._(_root);
	@override late final _Translations$sets$pt_BR sets = _Translations$sets$pt_BR._(_root);
	@override late final _Translations$themes$pt_BR themes = _Translations$themes$pt_BR._(_root);
	@override late final _Translations$keyboardShortcuts$pt_BR keyboardShortcuts = _Translations$keyboardShortcuts$pt_BR._(_root);
	@override late final _Translations$expiredBuild$pt_BR expiredBuild = _Translations$expiredBuild$pt_BR._(_root);
	@override late final _Translations$staleness$pt_BR staleness = _Translations$staleness$pt_BR._(_root);
	@override late final _Translations$spotting$pt_BR spotting = _Translations$spotting$pt_BR._(_root);
	@override late final _Translations$dataFiles$pt_BR dataFiles = _Translations$dataFiles$pt_BR._(_root);
	@override late final _Translations$updates$pt_BR updates = _Translations$updates$pt_BR._(_root);
	@override late final _Translations$extensionService$pt_BR extensionService = _Translations$extensionService$pt_BR._(_root);
	@override late final _Translations$gpsFollower$pt_BR gpsFollower = _Translations$gpsFollower$pt_BR._(_root);
	@override late final _Translations$operationLocationScreen$pt_BR operationLocationScreen = _Translations$operationLocationScreen$pt_BR._(_root);
	@override late final _Translations$versionLabel$pt_BR versionLabel = _Translations$versionLabel$pt_BR._(_root);
	@override late final _Translations$notices$pt_BR notices = _Translations$notices$pt_BR._(_root);
	@override late final _Translations$syncAccount$pt_BR syncAccount = _Translations$syncAccount$pt_BR._(_root);
	@override late final _Translations$deepLink$pt_BR deepLink = _Translations$deepLink$pt_BR._(_root);
	@override late final _Translations$confirmDevice$pt_BR confirmDevice = _Translations$confirmDevice$pt_BR._(_root);
	@override late final _Translations$switchAccounts$pt_BR switchAccounts = _Translations$switchAccounts$pt_BR._(_root);
	@override late final _Translations$qsonImport$pt_BR qsonImport = _Translations$qsonImport$pt_BR._(_root);
	@override late final _Translations$adifImport$pt_BR adifImport = _Translations$adifImport$pt_BR._(_root);
	@override late final _Translations$offline$pt_BR offline = _Translations$offline$pt_BR._(_root);
	@override late final _Translations$exportSettings$pt_BR exportSettings = _Translations$exportSettings$pt_BR._(_root);
	@override late final _Translations$templateEditor$pt_BR templateEditor = _Translations$templateEditor$pt_BR._(_root);
	@override late final _Translations$fileOpen$pt_BR fileOpen = _Translations$fileOpen$pt_BR._(_root);
	@override late final _Translations$sharedOperations$pt_BR sharedOperations = _Translations$sharedOperations$pt_BR._(_root);
	@override late final _Translations$diagInfo$pt_BR diagInfo = _Translations$diagInfo$pt_BR._(_root);
	@override late final _Translations$wrapped$pt_BR wrapped = _Translations$wrapped$pt_BR._(_root);
}

// Path: common
class _Translations$common$pt_BR extends Translations$common$pt {
	_Translations$common$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get save => 'Salvar';
	@override String get ok => 'OK';
	@override String get cancel => 'Cancelar';
	@override String get delete => 'Excluir';
	@override String get create => 'Criar';
	@override String get error => 'Erro';
	@override String get close => 'Fechar';
	@override String get done => 'Concluído';
	@override String get revert => 'Reverter';
	@override String get callsign => 'Indicativo';
	@override String get clear => 'Apagar';
	@override String get dismiss => 'Dispensar';
	@override String get copyDetails => 'Copiar detalhes';
	@override String get expand => 'Expandir';
	@override String get collapse => 'Recolher';
	@override late final _Translations$common$list$pt_BR list = _Translations$common$list$pt_BR._(_root);
}

// Path: onboarding
class _Translations$onboarding$pt_BR extends Translations$onboarding$pt {
	_Translations$onboarding$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get welcomeHeading => 'Bem-vindo ao Ham2K Power Logger!';
	@override String get welcomeBody => 'Temos algumas perguntas para atender melhor às suas necessidades.';
	@override String get skip => 'Pular';
	@override String get kContinue => 'Continuar';
	@override String get back => 'Voltar';
	@override String get next => 'Avançar';
	@override String get done => 'Concluído';
	@override String get callsignTitle => 'Qual é o seu indicativo?';
	@override String get callsignBody => 'Você precisa de uma licença de radioamador para que este app seja útil';
	@override String get callsignLabel => 'Indicativo do Operador';
	@override String get alreadyHaveAccount => 'Já tem uma conta?';
	@override String get foundSiblingTitle => 'Vincular uma conta existente?';
	@override String foundSiblingBody({required Object app}) => 'Encontramos o ${app} neste dispositivo. Vincule este app à mesma conta e seu indicativo e seus logs virão junto.';
	@override String get foundPoloBody => 'Encontramos uma versão antiga do Ham2K Portable Logger neste dispositivo. Vincule este app à mesma conta e seu indicativo e seus logs virão junto.';
	@override String get foundSiblingsBody => 'Encontramos outros apps Ham2K neste dispositivo. Vincule este app à conta de um deles e seu indicativo e seus logs virão junto.';
	@override String linkWithApp({required Object app}) => 'Vincular com ${app}';
	@override String get linkWithPolo => 'Vincular com a conta da versão antiga';
	@override String get setUpFresh => 'Começar do zero';
	@override String get activitiesTitle => 'Atividades Favoritas';
	@override String get activitiesBody => 'Você tem interesse em algum destes programas de ativação populares?';
	@override String get activitiesFooter => '(Você encontra mais opções nas Configurações)';
	@override String get activityPota => 'Parks On The Air';
	@override String get activitySota => 'Summits On The Air';
	@override String get activityWwff => 'World Wide Flora & Fauna';
	@override String get syncTitle => 'Sincronização na Nuvem';
	@override String get syncBody => 'O Ham2K Log Filer mantém um backup dos seus logs na nuvem e os sincroniza entre todos os dispositivos em que você usa apps Ham2K.';
	@override String get syncPricing => 'É grátis! Mas uma assinatura paga deixa tudo mais rápido.';
	@override String get syncLabel => 'Habilitar Sincronização na Nuvem';
	@override String get syncOffWarning => 'AVISO: isso aumenta suas chances de perder dados de operação, por exemplo, se o seu dispositivo falhar ou for perdido.';
	@override String get notNow => 'Agora não';
	@override String get consentTitle => 'Dados e Privacidade';
	@override String get consentUsageBody => 'Para nos ajudar a melhorar o app, gostaríamos de coletar dados de desempenho, falhas e uso do app.';
	@override String get consentUsageLabel => 'Compartilhar dados de uso do app';
	@override String get consentOperationBody => 'Algumas funcionalidades podem envolver o compartilhamento dos seus dados de operação com outros usuários. Você pode desabilitar isso a qualquer momento.';
	@override String get consentOperationLabel => 'Compartilhar Dados de Operação';
	@override String get finishingSetupTitle => 'Concluindo a configuração…';
	@override String get finishingSetup => 'Baixando dados de referência…';
}

// Path: startScreen
class _Translations$startScreen$pt_BR extends Translations$startScreen$pt {
	_Translations$startScreen$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get credits => 'por KI2D e amigos';
}

// Path: testerOverlay
class _Translations$testerOverlay$pt_BR extends Translations$testerOverlay$pt {
	_Translations$testerOverlay$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get tape => 'ATENÇÃO: EM OBRAS';
	@override String get warningTitle => 'Este app ainda está em desenvolvimento';
	@override String get warningBody => 'A maioria das funcionalidades tem piso irregular e há risco de tropeço por toda parte. Por favor, verifique regularmente se há atualizações.';
	@override String whatsNew({required Object build}) => 'Novidades da build ${build}';
	@override String get thanks => 'Obrigado por colocar seu log em risco para nos ajudar a melhorar este app!';
}

// Path: extensionsPanel
class _Translations$extensionsPanel$pt_BR extends Translations$extensionsPanel$pt {
	_Translations$extensionsPanel$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get categoryActivity => 'Atividades';
	@override String get categoryAward => 'Diplomas';
	@override String get categoryContest => 'Concursos';
	@override String get categoryLookup => 'Consultas de Indicativo';
	@override String get categorySpots => 'Origem dos Spots';
	@override String get categoryDashboard => 'Painéis do Dashboard';
	@override String get categoryIntegration => 'Integrações';
	@override String get categoryOther => 'Outras Extensões';
	@override String get searchHint => 'Pesquisar extensões';
	@override String get applying => 'Ativando alterações de extensões, isso pode levar alguns instantes…';
	@override String get noMatches => 'Nenhuma extensão corresponde à sua pesquisa';
	@override String get installFromFile => 'Instalar de um arquivo…';
	@override String installVersion({required Object version}) => 'Versão ${version}';
	@override String screenshotLabel({required Object n, required Object count}) => 'Captura de tela ${n} de ${count}';
	@override String get aboutSection => 'Sobre esta extensão';
	@override String moreScreenshots({required Object count}) => '+${count}';
	@override String get previousScreenshot => 'Captura de tela anterior';
	@override String get nextScreenshot => 'Próxima captura de tela';
	@override String get screenshotUnavailable => 'Captura de tela indisponível';
	@override String get canReach => 'Esta extensão pode acessar';
	@override String canHoldConnection({required Object host}) => '${host}, por uma conexão permanente';
	@override String get canHoldLocalConnection => 'Dispositivos na sua rede local, por uma conexão permanente';
	@override String canHearProgram({required Object program}) => '${program} na sua rede local, para escutar o que ele envia';
	@override String canSendProgram({required Object program}) => '${program} na sua rede local, para enviar mensagens a ele';
	@override String canHearAndSendProgram({required Object program}) => '${program} na sua rede local, para escutar o que ele envia e enviar mensagens a ele';
	@override String get canUseLocation => 'Sua localização';
	@override String get canReadRadio => 'Seu rádio, chaves de antenas e rotores, para ler as configurações deles';
	@override String get canControlRadio => 'Seu rádio, chaves de antenas e rotores, para controlá-los e transmitir — sintonia, potência, CW, memórias de voz, PTT, antenas e direções';
	@override String get canCommandRadioRaw => 'Seu rádio, para enviar a ele qualquer comando no protocolo dele — inclusive os que transmitem ou mudam suas configurações';
	@override String get canReadCluster => 'O cluster DX, com o seu login, para ler o que ele envia';
	@override String get canSpotCluster => 'O cluster DX, com o seu login, para postar spots em seu nome';
	@override String get canCommandCluster => 'O cluster DX, com o seu login, para enviar a ele qualquer comando em seu nome';
	@override String get canSetUserAgent => 'Identificar-se aos servidores com o próprio nome';
	@override String get canChangeSettings => 'Suas configurações, para mudar qualquer uma delas, pelos comandos dela ou por conta própria; pelos comandos dela, também o modo desenvolvedor e os experimentos';
	@override String get canControlLayouts => 'Seus layouts, para alternar entre eles, trazer um painel para a frente e adicionar layouts próprios';
	@override String get canControlTheme => 'As cores do app, para mudá-las por cima das suas em uma visualização, um layout ou um painel, enquanto ela estiver em execução';
	@override String get canDownloadAnyUrl => 'Arquivos de dados de qualquer endereço web, como um que você informar a ela';
	@override String get canChangeDraft => 'O contato que você está registrando, para mudar qualquer um dos campos, inclusive o indicativo, enquanto você digita';
	@override String get canCapture => 'Seus QSOs capturados, para adicionar contatos registrados por outros programas, que entram na operação que os estiver recebendo, e mudá-los ou excluí-los conforme esses programas fizerem';
	@override String get noCapabilities => 'Ela não pede nada fora do app.';
	@override String get sandboxNote => 'As extensões são executadas em sandbox: sem acesso aos seus arquivos e sem rede além do que está listado aqui.';
	@override String get installAction => 'Instalar';
	@override String get updateAction => 'Atualizar';
	@override String get installFailed => 'Não foi possível instalar essa extensão';
	@override String get uninstallAction => 'Remover';
	@override String uninstallTitle({required Object name}) => 'Remover ${name}?';
	@override String get uninstallBody => 'Esta extensão e suas configurações serão removidas. Seus logs permanecerão intactos.';
	@override String installedMessage({required Object name}) => '${name} instalada';
	@override String get installDownloading => 'Baixando…';
	@override String get installWaiting => 'Aguardando para instalar…';
	@override String get installInstalling => 'Instalando…';
	@override String get installAwaitingApproval => 'Aguardando sua aprovação…';
	@override String installAlreadyRunning({required Object name}) => '${name} já está sendo instalada.';
	@override String updatedTo({required Object version}) => 'Atualizada para ${version}';
	@override String installIncomplete({required Object name}) => 'A instalação de ${name} não foi concluída. Talvez seja preciso instalá-la novamente.';
	@override String uninstallFailed({required Object name}) => 'Não foi possível remover ${name}';
	@override String installedFrom({required Object source}) => 'Origem do download: ${source}';
	@override String secretsTitle({required Object name}) => 'Logins salvos de ${name}';
	@override String secretsQuestion({required Object name, required Object source, required Object installedSource}) => 'Você está instalando ${name} usando ${source}, mas a versão que você tem foi instalada usando ${installedSource}. Deseja dar a ela acesso aos logins e senhas que você salvou para essa versão?';
	@override String get secretsAllow => 'Permitir';
	@override String get secretsRemove => 'Removê-los';
	@override String get sourceHam2k => 'o catálogo do Ham2K';
	@override String get sourceFile => 'um arquivo';
	@override String secretsNotRemoved({required Object name}) => 'Não foi possível remover todos os logins salvos de ${name}, então ela não foi instalada. A versão que você tem continua como estava.';
	@override String secretsNotCarried({required Object name}) => 'Não foi possível copiar todos os logins salvos para ${name}, então ela não foi instalada. A extensão que ela substitui continua como estava.';
	@override String installSourceUnknown({required Object name}) => 'Não foi possível saber de onde veio a versão instalada de ${name}, então ela não foi atualizada.';
	@override String downloadFailed({required Object source, required Object status}) => '${source} retornou ${status} para essa extensão.';
	@override String get downloadTooLarge => 'Esse download é grande demais para ser uma extensão.';
	@override String get downloadNotSecure => 'Esse download foi redirecionado para um local inseguro.';
	@override String get catalogLoading => 'Carregando o catálogo…';
	@override String get catalogUnreachable => 'Catálogo inacessível';
	@override String get builtIn => 'Integrada';
	@override String get updateAvailableBadge => 'Atualização disponível';
	@override String get updatesAvailableTitle => 'Atualizações de extensões';
	@override String updateAvailableFor({required Object name}) => 'Há uma atualização disponível para ${name}.';
	@override String updatesAvailable({required Object names, required Object count}) => '${names} e mais ${count} precisam ser atualizadas.';
	@override String updatesAvailableFor({required Object names}) => '${names} precisam ser atualizadas.';
	@override String get pendingUpdatesSection => 'Atualizações Pendentes';
	@override String get updateAllAction => 'Atualizar todas';
	@override String get updatesUnderWay => 'Essas atualizações já estão em andamento.';
	@override String get updatesNothingLeft => 'Suas extensões estão atualizadas.';
	@override String get updatesNoticeAction => 'Mais informações';
	@override String updateAllTitle({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Atualizar ${count} extensão?',
		other: 'Atualizar ${count} extensões?',
	);
	@override String get upgradeDoneTitle => 'Suas extensões estão prontas';
	@override String get upgradeDoneBody => 'Agora elas vêm do catálogo de extensões do Ham2K, então podem ser atualizadas sem esperar por uma nova versão do app.';
	@override String upgradeDoneUnserved({required Object names}) => 'Não atualizadas: ${names}.';
	@override String upgradeDoneRefused({required Object names}) => 'Não puderam ser executadas: ${names}.';
	@override String get upgradeDoneRefusedHint => 'Elas continuam instaladas e marcadas em Configurações › Extensões — atualizá-las por lá as trará de volta.';
	@override String get upgradeDoneUnservedHint => 'O catálogo não tem substituto direto para estas, então procure lá extensões que cubram o que você usava.';
	@override String get retiredQp => 'QSO Parties';
	@override String get retiredStateparks => 'Eventos de Parques Estaduais';
	@override String upgradeDoneMissing({required Object count}) => '${count} das suas extensões ainda não chegaram. Elas serão baixadas na próxima vez que o catálogo de extensões estiver acessível.';
	@override String get runtimeDeadBody => 'Suas extensões não iniciaram. Reiniciar o app deve trazê-las de volta.';
	@override String get refusedTitle => 'Algumas extensões não puderam ser executadas';
	@override String get upgradeBusyTitle => 'Ainda configurando';
	@override String get upgradeRuntimeDeadTitle => 'Suas extensões não estão em execução';
	@override String get restoreTitle => 'Algumas das suas extensões estão faltando';
	@override String get restoreBody => 'Estas extensões que você instalou não estão neste dispositivo. Podemos baixá-las novamente do catálogo de extensões do Ham2K:';
	@override String get restoreFromFile => 'Instaladas de um arquivo. Instale-as novamente a partir dos arquivos ou esqueça-as:';
	@override String get restoreOtherCatalog => 'Instaladas de outro catálogo de extensões, por isso não estão disponíveis aqui:';
	@override String get restoreForget => 'Esquecer';
	@override String get restoreInstall => 'Instalar';
	@override String get restoreLater => 'Mais tarde';
	@override String get restoreInstalling => 'Instalando suas extensões…';
	@override String get restoreDoneTitle => 'Suas extensões estão de volta';
	@override String restoreDoneBody({required Object names}) => 'Instaladas novamente: ${names}.';
	@override String get restorePartialTitle => 'Não foi possível instalar algumas extensões';
	@override String restoreFailed({required Object names}) => 'Não foi possível instalar: ${names}. Vamos oferecê-las novamente na próxima vez que você abrir o app.';
	@override String get restoreBusyBody => 'O app ainda está configurando suas extensões. Vamos oferecer estas novamente na próxima vez que você abrir o app.';
	@override String get restoreRuntimeDeadBody => 'Nós as instalamos novamente, mas suas extensões não iniciaram. Reiniciar o app deve trazê-las de volta.';
	@override String revokedTitle({required Object name}) => '${name} foi retirada';
	@override String get revokedBody => 'O catálogo retirou esta versão, por isso ela foi desabilitada.';
	@override String forceDisabledTitle({required Object name}) => '${name} foi desabilitada';
	@override String get forceDisabledBody => 'O Ham2K desabilitou esta extensão por enquanto.';
	@override String replacedTitle({required Object name}) => '${name} foi substituída';
	@override String replacedBody({required Object replacement}) => '${replacement} toma o lugar dela. Você pode fazer a troca em Extensões.';
	@override String replacedBy({required Object name}) => 'Substituída por ${name}';
	@override String replacedByInstalled({required Object name}) => 'Substituída por ${name}, que você já tem';
	@override String get replaceAction => 'Substituir';
	@override String replaceInstalledBody({required Object replacement}) => 'As configurações dela passam para ${replacement}, que você já tem. Seus logs permanecerão intactos.';
	@override String get downloadHashMismatch => 'Esse download não é a extensão que o catálogo descreveu.';
	@override String catalogVersionUnknown({required Object version, required Object key}) => 'O catálogo não tem a versão ${version} de ${key}.';
	@override String get catalogLinkUnknown => 'Esse link do catálogo não indica uma versão de extensão.';
	@override String catalogNoRelease({required Object key}) => 'O catálogo não tem nenhuma versão de ${key} nesse canal.';
	@override String get installFromLink => 'Instalar de um link';
	@override String get unstableReleaseWarning => 'Esta é uma versão instável: quem a publica ainda não a considera pronta. Ela pode se comportar mal e continuará recebendo atualizações instáveis.';
	@override String get assistantWarning => 'Este é um assistente: ele observa tudo o que você faz enquanto opera e age com base nisso sem que você peça. Os assistentes têm acesso direto às configurações do app, podem controlar seus layouts e podem interromper você durante uma operação. Só instale um que venha de uma fonte em que você realmente confia.';
	@override String get bleedingReleaseWarning => 'Esta é uma versão experimental: trabalho em andamento que pode quebrar ou perder suas configurações. Ela continuará recebendo atualizações experimentais.';
	@override String get channelUnstable => 'Instável';
	@override String get channelBleeding => 'Experimental';
	@override String get followsUnstable => 'Recebe versões instáveis e estáveis';
	@override String get followsBleeding => 'Recebe versões experimentais, instáveis e estáveis';
	@override String get followStableAction => 'Seguir apenas versões estáveis';
	@override String get revokedBadge => 'Revogada';
	@override String get forceDisabledBadge => 'Desabilitada pelo Ham2K';
	@override String get refusedBadge => 'Não carregou';
	@override String get downloadNotHttps => 'Esse download não usa uma conexão segura.';
	@override String downloadUnreachable({required Object source}) => 'Não foi possível acessar ${source} para essa extensão.';
	@override String get detailsAction => 'Detalhes';
	@override String get installedFromFile => 'Instalada de um arquivo';
	@override String get detailsWhatItDoes => 'Oferece suporte para';
	@override String get installedPreloaded => 'Pré-instalada';
	@override String get hookAccount => 'Login de conta';
	@override String get hookCallNotes => 'Notas de indicativo';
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
class _Translations$home$pt_BR extends Translations$home$pt {
	_Translations$home$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get newOperation => 'Nova operação';
	@override String get stationCallsign => 'Indicativo da estação';
	@override String get titleOptional => 'Título (opcional)';
	@override String get emptyList => 'Nenhuma operação ainda. Crie uma para começar a registrar.';
	@override String get quickLookup => 'Consulta Rápida';
	@override late final _Translations$home$nav$pt_BR nav = _Translations$home$nav$pt_BR._(_root);
	@override late final _Translations$home$panels$pt_BR panels = _Translations$home$panels$pt_BR._(_root);
	@override String get toggleNav => 'Mostrar ou ocultar os rótulos de navegação';
	@override late final _Translations$home$logs$pt_BR logs = _Translations$home$logs$pt_BR._(_root);
}

// Path: chase
class _Translations$chase$pt_BR extends Translations$chase$pt {
	_Translations$chase$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get operatorPrefix => 'op';
	@override String get chasing => 'caçando';
	@override String goalsTwo({required Object first, required Object second}) => '${first} e ${second}';
	@override String goalsMore({required Object first, required Object second}) => '${first}, ${second} e mais';
	@override late final _Translations$chase$station$pt_BR station = _Translations$chase$station$pt_BR._(_root);
	@override late final _Translations$chase$periodInline$pt_BR periodInline = _Translations$chase$periodInline$pt_BR._(_root);
	@override late final _Translations$chase$periodStats$pt_BR periodStats = _Translations$chase$periodStats$pt_BR._(_root);
	@override late final _Translations$chase$period$pt_BR period = _Translations$chase$period$pt_BR._(_root);
	@override late final _Translations$chase$goals$pt_BR goals = _Translations$chase$goals$pt_BR._(_root);
	@override late final _Translations$chase$panels$pt_BR panels = _Translations$chase$panels$pt_BR._(_root);
	@override late final _Translations$chase$claims$pt_BR claims = _Translations$chase$claims$pt_BR._(_root);
	@override late final _Translations$chase$notice$pt_BR notice = _Translations$chase$notice$pt_BR._(_root);
	@override late final _Translations$chase$alerts$pt_BR alerts = _Translations$chase$alerts$pt_BR._(_root);
	@override String get checklists => 'Progresso da Caça';
	@override late final _Translations$chase$imports$pt_BR imports = _Translations$chase$imports$pt_BR._(_root);
}

// Path: dialogs
class _Translations$dialogs$pt_BR extends Translations$dialogs$pt {
	_Translations$dialogs$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get operationDetails => 'Detalhes da operação';
	@override String get activities => 'Atividades';
	@override String get stationCallsign => 'Indicativo da Estação';
	@override String get advanced => 'Avançado';
	@override String get operatingPosition => 'Posição de Operação (multiestação)';
	@override String get stationOwnerCall => 'Indicativo do Proprietário da Estação';
	@override String get assistance => 'Assistência';
	@override String get assistanceDescription => 'Use serviços de spots e outras fontes de informação';
	@override String get selfSpotting => 'Auto-spot';
	@override String get selfSpottingDescription => 'Permita funcionalidades que informam sua própria frequência';
	@override String disabledByRules({required Object rules}) => 'Desabilitado para cumprir as regras de ${rules}';
	@override late final _Translations$dialogs$lookupDespiteAssistance$pt_BR lookupDespiteAssistance = _Translations$dialogs$lookupDespiteAssistance$pt_BR._(_root);
	@override String get notes => 'Notas';
	@override String get deleteOperationTitle => 'Excluir Operação';
	@override String get purgeTestsTitle => 'Eliminar Operações de Teste';
	@override String get purgeTestsBody => 'Estas Operações de Teste e seus QSOs serão excluídos permanentemente. Isso não pode ser desfeito.';
	@override String purgeTestsLooseQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Mais ${count} contato de teste que não pertence a nenhuma operação.',
		other: 'Mais ${count} contatos de teste que não pertencem a nenhuma operação.',
	);
	@override String get purgeTestsAction => 'Eliminar';
	@override String get syncAllTitle => 'Substituir o log deste dispositivo?';
	@override String syncAllBody({required Object qsos}) => 'SYNCALL faz backup e apaga ${qsos} deste dispositivo, depois baixa novamente o log da conta do servidor. O backup fica no banco de dados deste dispositivo.';
	@override String syncAllUnsynced({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} QSO ainda não foi sincronizado — o servidor nunca o recebeu e ele NÃO voltará.',
		other: '${n} QSOs ainda não foram sincronizados — o servidor nunca os recebeu e eles NÃO voltarão.',
	);
	@override String get syncAllAction => 'Apagar e Ressincronizar';
	@override String get receivedPurgesTitle => 'Operações de Teste Removidas em Outro Lugar';
	@override String get receivedPurgesBody => 'Estas foram excluídas como Operações de Teste em outro dispositivo. Removê-las aqui também? Isso as exclui permanentemente, junto com seus QSOs, e não pode ser desfeito.';
	@override String get receivedPurgesAction => 'Remover';
	@override late final _Translations$dialogs$callChange$pt_BR callChange = _Translations$dialogs$callChange$pt_BR._(_root);
}

// Path: operation
class _Translations$operation$pt_BR extends Translations$operation$pt {
	_Translations$operation$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get deletedReadOnly => 'Esta operação foi excluída. Restaure-a para registrar ou fazer alterações.';
	@override late final _Translations$operation$tabs$pt_BR tabs = _Translations$operation$tabs$pt_BR._(_root);
	@override late final _Translations$operation$positions$pt_BR positions = _Translations$operation$positions$pt_BR._(_root);
	@override String get deleteOperation => 'Excluir operação';
	@override String get loggingControlsStale => 'Os campos de atividade podem estar desatualizados — reabra a operação para atualizá-los';
	@override String get scoringQsos => 'Pontuando QSOs';
	@override String get vfoKeysNoFrequency => 'Nenhuma frequência a partir da qual sintonizar — digite uma ou conecte um rádio';
	@override String get spotKeysNoneUp => 'Nenhum outro spot acima na banda';
	@override String get spotKeysNoneDown => 'Nenhum outro spot abaixo na banda';
	@override String get spotKeysNoMultUp => 'Nenhum outro multiplicador novo acima na banda';
	@override String get spotKeysNoMultDown => 'Nenhum outro multiplicador novo abaixo na banda';
	@override String get spotKeysWrappedUp => 'Deu a volta para o extremo inferior da banda';
	@override String get spotKeysWrappedDown => 'Deu a volta para o extremo superior da banda';
	@override String get generalOperation => 'Operação Geral';
	@override late final _Translations$operation$lifecycle$pt_BR lifecycle = _Translations$operation$lifecycle$pt_BR._(_root);
	@override String titleFor({required Object value}) => 'para ${value}';
	@override String titleAt({required Object value}) => 'em ${value}';
	@override String segmentNow({required Object description}) => 'Agora ${description}';
	@override String get testOperationSuffix => 'Teste';
	@override late final _Translations$operation$menu$pt_BR menu = _Translations$operation$menu$pt_BR._(_root);
	@override late final _Translations$operation$layout$pt_BR layout = _Translations$operation$layout$pt_BR._(_root);
	@override late final _Translations$operation$export$pt_BR export = _Translations$operation$export$pt_BR._(_root);
	@override late final _Translations$operation$spots$pt_BR spots = _Translations$operation$spots$pt_BR._(_root);
	@override late final _Translations$operation$import$pt_BR import = _Translations$operation$import$pt_BR._(_root);
}

// Path: map
class _Translations$map$pt_BR extends Translations$map$pt {
	_Translations$map$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override late final _Translations$map$outlineIssue$pt_BR outlineIssue = _Translations$map$outlineIssue$pt_BR._(_root);
	@override String get outlinesDisclaimer => 'Os contornos são apenas para referência. Faça sua própria pesquisa!';
	@override String outlinesCredit({required Object sources}) => 'Contornos: ${sources}';
	@override String boundariesCredit({required Object sources}) => 'Limites: ${sources}';
	@override String facilitiesCredit({required Object sources}) => 'Instalações: ${sources}';
	@override String get fullCredits => 'Créditos completos dos dados';
	@override String get fewerCredits => 'Menos créditos';
	@override String get emptyState => 'Nenhuma localização de QSO ainda.\nQSOs com grid, estado ou país aparecerão aqui.';
	@override String get unavailable => 'O mapa não está disponível no momento.';
	@override String qthPopupTitle({required Object grid}) => 'QTH: ${grid}';
	@override String distanceKm({required Object distance}) => '${distance} km';
	@override String distanceMiles({required Object distance}) => '${distance} mi';
	@override String get flat => 'Plano';
	@override String get globe => 'Globo';
	@override String get zoomIn => 'Aumentar zoom';
	@override String get zoomOut => 'Diminuir zoom';
	@override String get resetNorth => 'Voltar ao norte para cima';
	@override late final _Translations$map$postcard$pt_BR postcard = _Translations$map$postcard$pt_BR._(_root);
}

// Path: mapsView
class _Translations$mapsView$pt_BR extends Translations$mapsView$pt {
	_Translations$mapsView$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mapas';
	@override String get searchHint => 'Pesquisar parques, picos e mais';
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
class _Translations$activitiesView$pt_BR extends Translations$activitiesView$pt {
	_Translations$activitiesView$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Atividades';
	@override String get activitiesCountZero => 'Nenhuma Atividade Selecionada';
	@override String get activitiesCountOne => '1 Atividade';
	@override String activitiesCountOther({required Object count}) => '${count} Atividades';
	@override String get empty => 'Nenhuma atividade ainda — use Sugestões e Pesquisa abaixo para adicionar uma';
	@override String get removeActivity => 'Remover';
	@override String openReferenceLink({required Object name}) => 'Abrir ${name}';
	@override String get editActivity => 'Editar atividade';
	@override String get chooseLocation => 'Escolha em qual das localizações dela você está';
	@override String changeLocation({required Object location}) => 'Em ${location}. Mudar localização';
	@override String pickedLocation({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${location} (de ${count} localização)',
		other: '${location} (de ${count} localizações)',
	);
	@override String get manageExtensions => 'Gerenciar Extensões';
	@override String get manage => 'Gerenciar';
	@override String activitiesTitle1({required Object first}) => 'Tipos de Atividade: ${first}';
	@override String activitiesTitle2({required Object first, required Object second}) => 'Tipos de Atividade: ${first} e ${second}';
	@override String activitiesTitleMore({required Object first, required Object second, required Object more}) => 'Tipos de Atividade: ${first}, ${second} e ${more} mais';
	@override String get reference => 'Referência';
	@override String get invalidReference => 'Inválida';
	@override String get duplicateReference => 'Já adicionada';
	@override late final _Translations$activitiesView$gpsOrReference$pt_BR gpsOrReference = _Translations$activitiesView$gpsOrReference$pt_BR._(_root);
	@override String get searchHint => 'Pesquisar por nome, referência ou qualquer outra coisa…';
	@override String get noSuggestions => 'Nenhuma correspondência';
	@override String get noSuggestionsHint => 'Pesquise pelo nome ou número da referência acima';
	@override String get noSuggestionsExample => '(por exemplo \'trilha\' ou \'4556\')';
	@override String get allOptions => 'Tipos de Atividade';
	@override String get determiningLocation => 'Determinando a localização atual…\nAguardando o sinal de GPS para encontrar referências próximas';
	@override String get locationUnavailableTitle => 'Dados de localização indisponíveis';
	@override String get locationDeniedTitle => 'Permissão de localização negada';
	@override String get locationBlockedTitle => 'Permissão de localização bloqueada';
	@override String get noNearbyReason => 'Não é possível determinar referências próximas';
	@override String locationManualHint({required Object icon}) => 'Toque em ${icon} para inserir sua localização manualmente,\nou simplesmente pesquise referências pelo nome';
	@override String get locationGrantAction => 'Permitir acesso à localização';
	@override String get locationSettingsAction => 'Abrir Configurações';
	@override String get locationSettingsUnavailable => 'Permita o acesso à localização nas configurações do sistema';
	@override String get locationGrantRefused => 'Ainda sem localização — o sistema negou novamente';
	@override String get searchUnavailableTitle => 'Pesquisa de atividades indisponível';
	@override String get searchUnavailableReason => 'Uma extensão de atividade não conseguiu responder à pesquisa. Tente novamente em instantes.';
	@override String get emptySheet => 'Use sugestões e pesquisa abaixo para adicionar uma';
	@override String get exports => 'Exportações';
	@override String get exportLogs => 'Exportar Logs';
	@override String get tools => 'Ferramentas';
	@override String get toolsTitle => 'Ferramentas da Operação';
	@override String get operationDetails => 'Detalhes da Operação';
	@override String get share => 'Compartilhar';
	@override String get shareOperation => 'Compartilhar Operação…';
	@override String get sharingOperation => 'Compartilhando…';
	@override String get sharedOperation => 'Operação Compartilhada';
	@override String get operatorTitle => 'Operador';
	@override String get joinCode => 'Código de Entrada';
	@override String get joinCodeHint => 'Outras pessoas podem entrar nesta operação usando este código';
	@override String get joinCodeNotSynced => 'Ainda não sincronizado';
	@override String get joinCodeWaiting => 'O código chega assim que este dispositivo sincronizar.';
	@override String get newJoinCode => 'Novo Código';
	@override String get copyJoinCode => 'Copiar código';
	@override String get copiedJoinCode => 'Código de entrada copiado';
	@override String get sharingAutoAdmit => 'Aceitar todas as novas solicitações como “visualizador”';
	@override String get sharingAutoAdmitOn => 'Qualquer pessoa com o código de entrada é adicionada como “visualizador”, sem perguntar';
	@override String get sharingAutoAdmitOff => 'Cada membro precisa ser aprovado manualmente';
	@override String get shareFailed => 'Não foi possível compartilhar esta operação';
	@override String get sharingRequests => 'Solicitações';
	@override String get sharingMembers => 'Membros';
	@override String get sharingRemoved => 'Removidos';
	@override String sharingDevice({required Object id}) => 'Dispositivo #${id}';
	@override String sharingDeviceNamed({required Object id, required Object name}) => 'Dispositivo #${id} - ${name}';
	@override String get sharingViewer => 'Visualizador';
	@override String get sharingLogger => 'Registrador';
	@override String get sharingEditor => 'Editor';
	@override String get sharingManager => 'Gerente';
	@override String get sharingDecline => 'Recusar';
	@override String get sharingRemove => 'Remover';
	@override String get sharingLetBackIn => 'Readmitir';
	@override String get sharingRefusedTitle => 'Membro não alterado';
	@override String get sharingRefusedText => 'Outra decisão sobre este membro chegou primeiro.';
	@override String get archive => 'Arquivar';
	@override String get deleteOperation => 'Excluir Operação';
	@override String get undeleteOperation => 'Restaurar Operação';
	@override String get alreadySelected => 'Já selecionada';
	@override String get selected => 'Selecionada';
	@override String pickPosition({required Object index, required Object count}) => '${index} de ${count}';
	@override String get previousPick => 'Correspondência anterior';
	@override String get nextPick => 'Próxima correspondência';
	@override String get retiredReference => 'Desativada';
	@override String enableExtension({required Object name}) => 'Habilitar ${name}';
	@override String get enableExtensionHint => 'Esta extensão corresponde à sua pesquisa, mas não está habilitada no momento';
	@override String get enableExtensionForRefHint => 'Esta extensão cuida de uma das referências desta operação, mas não está habilitada no momento';
	@override String extensionNotRunning({required Object name}) => '${name} não está em execução';
	@override String get extensionNotRunningHint => 'Esta extensão foi desabilitada, abra as Configurações de Extensões para mais informações';
	@override String installExtension({required Object name}) => 'Instalar ${name}';
	@override String get installExtensionHint => 'Esta extensão corresponde à sua pesquisa, mas não está instalada';
	@override String get onlyCatalogMatches => 'Nenhuma correspondência\nAlgumas extensões do catálogo podem ter resultados.\nInstale-as em Tipos de Atividade abaixo.';
	@override String get setupUnavailable => 'Não foi possível carregar a configuração desta atividade — tente novamente em Gerenciar';
	@override String get controlsUnavailableTitle => 'Controles da atividade indisponíveis';
	@override String get controlsUnavailableReason => 'Suas referências estão seguras, mas não é possível editá-las no momento.';
	@override String get controlsUnavailableRetry => 'Tentar novamente';
	@override String get onlyDisabledMatches => 'Nenhuma correspondência\nAlgumas extensões disponíveis podem ter resultados.\nHabilite-as em Tipos de Atividade abaixo.';
	@override String get onlyNotRunningMatches => 'Nenhuma correspondência\nAlgumas extensões que podem ter resultados não estão em execução.\nVeja Tipos de Atividade abaixo.';
	@override String get mapToggle => 'Mapa';
	@override String get searchToggle => 'Pesquisa';
	@override String get addToOperation => 'Adicionar à Operação';
	@override String get addToOperationShort => 'Adicionar à Op.';
	@override String get mapEmptyState => 'Nenhum resultado para mostrar no mapa';
	@override String get mapEmptyStateHint => 'Volte para a lista, ou pesquise outra coisa';
	@override String get integrations => 'Integrações';
}

// Path: loggingControls
class _Translations$loggingControls$pt_BR extends Translations$loggingControls$pt {
	_Translations$loggingControls$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get timeUtc => 'Hora (UTC)';
	@override String get timeInvalid => 'Hora inválida: digite como 0802 ou 08:02';
	@override String get dateInvalid => 'Data inválida: digite como 2026-12-12 ou 20261212';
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
	@override String get theirCall => 'Indicativo deles';
	@override String get noteField => 'Nota';
	@override String get todoField => 'Tarefa';
	@override String get sent => 'Enviado';
	@override String get rcvd => 'Recebido';
	@override String get more => 'Mais';
	@override String get revert => 'Reverter';
	@override String get undoDelete => 'Desfazer exclusão';
	@override String get restore => 'Restaurar';
	@override String get wipe => 'Apagar';
	@override String get undo => 'Desfazer';
	@override String get pendingDeleteTapWarning => 'Toque na lixeira mais uma vez para excluir este QSO';
	@override String get pendingDeleteClickWarning => 'Clique na lixeira mais uma vez para excluir este QSO';
	@override String get deletedQsoWarning => 'QSO Excluído';
	@override String pendingDeleteEventTapWarning({required Object kind}) => 'Toque na lixeira mais uma vez para excluir: ${kind}';
	@override String pendingDeleteEventClickWarning({required Object kind}) => 'Clique na lixeira mais uma vez para excluir: ${kind}';
	@override String deletedEventWarning({required Object kind}) => 'Excluído: ${kind}';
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
	@override String get stationCallsHint => 'Os indicativos adicionados aqui valem a partir do próximo contato. Um indicativo removido aqui mantém os contatos já registrados com ele.';
	@override String get stationCallsAdd => 'Adicionar um indicativo';
	@override String get stationCallsAddButton => 'Adicionar';
	@override String stationCallsRemove({required Object call}) => 'Remover ${call}';
	@override String stationSaveFailed({required Object error}) => 'Não foi possível mudar o operador ou os indicativos da estação: ${error}';
	@override String get power => 'Potência';
	@override String get powerUnit => 'W';
	@override String get controlSettings => 'Controles de Registro';
	@override String get spottingControl => 'Spotting';
	@override String get spottingSelfControl => 'Auto-spot';
	@override String spotSelfAt({required Object freq}) => 'Auto-spot em ${freq}';
	@override String spotOtherAt({required Object call, required Object freq}) => 'Spot ${call} em ${freq}';
	@override String spotTooLate({required Object call}) => 'Tarde demais para spotar ${call}';
	@override String get spotNoFreq => 'Primeiro, defina uma frequência para spotar';
	@override String get selfSpotDisabled => 'Auto-spot desabilitado';
	@override String get spotComment => 'Comentário';
	@override String get spottingAutoControl => 'Auto-re-spot';
	@override String spotAutoEvery({required Object minutes}) => 'Re-spot a cada ${minutes} min';
	@override String spotAutoNext({required Object time}) => 'Auto em ${time}. Parar?';
	@override String spotAutoInMinutes({required Object minutes}) => 'Auto em ${minutes}m';
	@override String spotAutoInSeconds({required Object seconds}) => 'Auto em ${seconds}s';
	@override String spotAutoInCount({required Object seconds}) => 'Auto em ${seconds}';
	@override String get spotAutoNotStarted => 'Auto-re-spot não iniciado: o spot não foi enviado';
	@override String get spotAutoMoved => 'Auto-re-spot não iniciado: a frequência mudou durante o envio do spot';
	@override String get spotAutoStopped => 'Auto-re-spot parado';
	@override String get spotAutoLeftFreq => 'Auto-re-spot parado: a frequência mudou';
	@override String get spotAutoNoFreq => 'Auto-re-spot parado: o rádio não informa a frequência';
	@override String get spotBusy => 'Outro spot ainda está sendo enviado';
	@override String get bandOrFreqRequired => 'Defina uma frequência ou banda antes de registrar';
	@override String get modeRequired => 'Escolha um modo antes de registrar';
	@override String get localSpotNeedsFrequency => 'Um spot local precisa de uma frequência';
	@override String get localSpotNeedsLiveTime => 'Spots locais só são criados com a hora em tempo real';
	@override String get localSpotsOff => 'Os spots locais estão desligados em Configurações › Spotting';
	@override String incompleteExchange({required Object fields}) => 'Preencha ${fields}, ou coloque um ? onde você não copiou';
	@override String incompleteExchangeShift({required Object fields}) => 'Preencha ${fields}, ou coloque um ? onde você não copiou. Shift+Enter registra como está';
	@override String get missingBand => 'Sem Banda';
	@override String get missingMode => 'Sem Modo';
	@override String saveFailed({required Object error}) => 'Não foi possível salvar: ${error}';
	@override String deleteFailed({required Object error}) => 'Não foi possível excluir: ${error}';
	@override String slideNotLogged({required Object call, required Object reason}) => '${call} não registrado. ${reason}';
	@override String slideNotLoggedPlain({required Object call}) => '${call} não registrado';
	@override String get slideNoCall => 'Spot não registrado: ele não tem indicativo';
	@override String get slideEditOpen => 'Um contato está aberto para edição';
	@override String get slideEntryInProgress => 'O painel de registro tem uma entrada em andamento';
	@override late final _Translations$loggingControls$info$pt_BR info = _Translations$loggingControls$info$pt_BR._(_root);
}

// Path: formChrome
class _Translations$formChrome$pt_BR extends Translations$formChrome$pt {
	_Translations$formChrome$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get untitled => '(sem título)';
	@override String get showMore => 'Mostrar mais';
	@override String get showAll => 'Mostrar tudo';
	@override String get showFewer => 'Mostrar menos';
	@override String get defaults => 'Padrões';
	@override String get search => 'Pesquisar';
	@override String get clear => 'Apagar';
	@override String get openPage => 'Abrir página';
	@override String get connected => 'Conectado';
	@override String get notConnected => 'Não Conectado';
	@override String get manage => 'Gerenciar';
	@override String get connect => 'Conectar';
	@override String get formTitle => 'Formulário';
	@override String addItem({required Object label}) => 'Adicionar ${label}';
	@override String editItem({required Object label}) => 'Editar ${label}';
	@override String multiselectStatus({required Object shown, required Object total, required Object selected}) => 'Mostrando ${shown} de ${total} (${selected} selecionados)';
	@override String validationError({required Object error}) => 'Erro de validação: ${error}';
	@override String transformationError({required Object error}) => 'Erro de transformação: ${error}';
	@override String get notANumber => 'Não é um número';
	@override String actionError({required Object error}) => 'Erro: ${error}';
	@override String get removeItem => 'Excluir';
	@override String deleteItemTitle({required Object name}) => 'Excluir ${name}?';
	@override String get storageUnavailable => 'Logins indisponíveis';
	@override String get notSaved => 'Não salvo: não foi possível gravar esta alteração';
}

// Path: qsoEditForm
class _Translations$qsoEditForm$pt_BR extends Translations$qsoEditForm$pt {
	_Translations$qsoEditForm$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Editar QSO';
	@override String get operatorCall => 'Operador';
	@override String get position => 'Posição';
	@override String get ourGrid => 'Nosso grid';
	@override String get theirName => 'Nome';
	@override String get theirGrid => 'Grid';
	@override String get theirState => 'Estado';
	@override String get band => 'Banda';
	@override String get notes => 'Notas';
	@override String get sectionQso => 'QSO';
	@override String get sectionTheir => 'Informações deles';
	@override String get sectionOur => 'Nossas informações';
	@override String get sectionNotes => 'Notas';
	@override String get theirCity => 'Cidade';
	@override String get theirCounty => 'Condado';
	@override String get theirEntity => 'Entidade';
	@override String get theirCqZone => 'Zona CQ';
	@override String get theirItuZone => 'Zona ITU';
	@override String get theirArrlSection => 'Seção ARRL';
	@override String get theirLat => 'Latitude';
	@override String get theirLon => 'Longitude';
	@override String get theirPower => 'Potência deles';
}

// Path: qsoList
class _Translations$qsoList$pt_BR extends Translations$qsoList$pt {
	_Translations$qsoList$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get empty => 'Nenhum QSO ainda — trabalhe alguém!';
	@override String get bandOrModeWarning => 'Por favor, verifique se a banda e o modo estão corretos';
	@override String get today => 'Hoje';
	@override String get yesterday => 'Ontem';
	@override String get tomorrow => 'Amanhã';
	@override late final _Translations$qsoList$find$pt_BR find = _Translations$qsoList$find$pt_BR._(_root);
}

// Path: loggingPanel
class _Translations$loggingPanel$pt_BR extends Translations$loggingPanel$pt {
	_Translations$loggingPanel$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get stats => 'Estatísticas da Operação';
	@override String get scoring => 'Pontuação';
	@override String get duplicates => 'Duplicados';
}

// Path: fyi
class _Translations$fyi$pt_BR extends Translations$fyi$pt {
	_Translations$fyi$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String swrAlert({required Object swr}) => 'ROE alta ${swr}';
	@override String swrWarning({required Object swr}) => 'ROE ${swr}';
	@override String respotIn({required Object seconds}) => 'Re-spot em ${seconds} s';
	@override String spottedBy({required Object spotter}) => 'Spotado por ${spotter}';
	@override String spottedByOn({required Object spotter, required Object freq}) => 'Spotado por ${spotter} em ${freq}';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
}

// Path: callInfo
class _Translations$callInfo$pt_BR extends Translations$callInfo$pt {
	_Translations$callInfo$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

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
	@override String andMore({required Object count}) => '… e ${count} mais';
	@override String withCall({required Object call}) => 'com ${call}';
	@override String fromOperation({required Object where}) => 'de ${where}';
	@override late final _Translations$callInfo$history$pt_BR history = _Translations$callInfo$history$pt_BR._(_root);
}

// Path: settings
class _Translations$settings$pt_BR extends Translations$settings$pt {
	_Translations$settings$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Configurações';
	@override String get language => 'Idioma';
	@override String languageSystem({required Object language}) => 'Seguir as configurações do sistema (${language})';
	@override late final _Translations$settings$theme$pt_BR theme = _Translations$settings$theme$pt_BR._(_root);
	@override late final _Translations$settings$themeDescription$pt_BR themeDescription = _Translations$settings$themeDescription$pt_BR._(_root);
	@override String get fontScale => 'Escala da Fonte';
	@override late final _Translations$settings$fontScaleOpts$pt_BR fontScaleOpts = _Translations$settings$fontScaleOpts$pt_BR._(_root);
	@override late final _Translations$settings$keepDeviceAwake$pt_BR keepDeviceAwake = _Translations$settings$keepDeviceAwake$pt_BR._(_root);
	@override String get layoutDensity => 'Densidade do Layout';
	@override late final _Translations$settings$layoutDensityOpts$pt_BR layoutDensityOpts = _Translations$settings$layoutDensityOpts$pt_BR._(_root);
	@override String layoutDensityClamped({required Object effective}) => 'a janela é baixa demais, usando ${effective}';
	@override String get layoutDensityAtLimit => 'no limite';
	@override String get distanceUnits => 'Unidades de Distância';
	@override late final _Translations$settings$distanceUnitsOpts$pt_BR distanceUnitsOpts = _Translations$settings$distanceUnitsOpts$pt_BR._(_root);
	@override String get userInterface => 'Interface do Usuário';
	@override late final _Translations$settings$logging$pt_BR logging = _Translations$settings$logging$pt_BR._(_root);
	@override late final _Translations$settings$catServer$pt_BR catServer = _Translations$settings$catServer$pt_BR._(_root);
	@override late final _Translations$settings$cluster$pt_BR cluster = _Translations$settings$cluster$pt_BR._(_root);
	@override late final _Translations$settings$spotting$pt_BR spotting = _Translations$settings$spotting$pt_BR._(_root);
	@override late final _Translations$settings$radio$pt_BR radio = _Translations$settings$radio$pt_BR._(_root);
	@override late final _Translations$settings$help$pt_BR help = _Translations$settings$help$pt_BR._(_root);
	@override late final _Translations$settings$exports$pt_BR exports = _Translations$settings$exports$pt_BR._(_root);
	@override late final _Translations$settings$assistants$pt_BR assistants = _Translations$settings$assistants$pt_BR._(_root);
	@override late final _Translations$settings$agentLink$pt_BR agentLink = _Translations$settings$agentLink$pt_BR._(_root);
	@override late final _Translations$settings$extensionSections$pt_BR extensionSections = _Translations$settings$extensionSections$pt_BR._(_root);
	@override late final _Translations$settings$map$pt_BR map = _Translations$settings$map$pt_BR._(_root);
	@override late final _Translations$settings$integrations$pt_BR integrations = _Translations$settings$integrations$pt_BR._(_root);
	@override late final _Translations$settings$linkSenders$pt_BR linkSenders = _Translations$settings$linkSenders$pt_BR._(_root);
	@override late final _Translations$settings$privacy$pt_BR privacy = _Translations$settings$privacy$pt_BR._(_root);
	@override String get operatorCall => 'Indicativo do Operador';
	@override late final _Translations$settings$sync$pt_BR sync = _Translations$settings$sync$pt_BR._(_root);
	@override late final _Translations$settings$peers$pt_BR peers = _Translations$settings$peers$pt_BR._(_root);
	@override String get developerMode => 'Modo Desenvolvedor';
	@override late final _Translations$settings$supporter$pt_BR supporter = _Translations$settings$supporter$pt_BR._(_root);
	@override late final _Translations$settings$syncPanel$pt_BR syncPanel = _Translations$settings$syncPanel$pt_BR._(_root);
	@override late final _Translations$settings$accounts$pt_BR accounts = _Translations$settings$accounts$pt_BR._(_root);
	@override late final _Translations$settings$station$pt_BR station = _Translations$settings$station$pt_BR._(_root);
	@override late final _Translations$settings$offlineData$pt_BR offlineData = _Translations$settings$offlineData$pt_BR._(_root);
	@override late final _Translations$settings$profiles$pt_BR profiles = _Translations$settings$profiles$pt_BR._(_root);
	@override late final _Translations$settings$search$pt_BR search = _Translations$settings$search$pt_BR._(_root);
	@override late final _Translations$settings$developer$pt_BR developer = _Translations$settings$developer$pt_BR._(_root);
	@override late final _Translations$settings$about$pt_BR about = _Translations$settings$about$pt_BR._(_root);
	@override late final _Translations$settings$credits$pt_BR credits = _Translations$settings$credits$pt_BR._(_root);
	@override late final _Translations$settings$panels$pt_BR panels = _Translations$settings$panels$pt_BR._(_root);
	@override String get showMoreSettings => 'Mostrar mais configurações';
	@override String get gridPrecision => 'Precisão do Grid';
	@override late final _Translations$settings$gridPrecisionOpts$pt_BR gridPrecisionOpts = _Translations$settings$gridPrecisionOpts$pt_BR._(_root);
	@override late final _Translations$settings$gridPrecisionDescription$pt_BR gridPrecisionDescription = _Translations$settings$gridPrecisionDescription$pt_BR._(_root);
	@override late final _Translations$settings$systemLists$pt_BR systemLists = _Translations$settings$systemLists$pt_BR._(_root);
}

// Path: commands
class _Translations$commands$pt_BR extends Translations$commands$pt {
	_Translations$commands$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get enableSyncFirst => 'Habilite a sincronização nas Configurações primeiro.';
	@override String get fullResyncStarted => 'Ressincronização completa iniciada — antes, foi feito um backup dos dados locais.';
	@override String noDataFilesMatched({required Object target}) => 'Nenhum arquivo de dados corresponde a "${target}".';
	@override String reloadFailed({required Object error}) => 'Falha ao recarregar: ${error}';
	@override String get reloadingAll => 'Recarregando todos os arquivos de dados…';
	@override String reloadingTarget({required Object target}) => 'Recarregando arquivos de dados de ${target}…';
	@override String get updatingAllDataFiles => 'Verificando atualizações de todos os arquivos de dados…';
	@override String updatingDataFiles({required Object names}) => 'Verificando atualizações de ${names}…';
	@override String updateDataFilesFailed({required Object error}) => 'Falha ao atualizar: ${error}';
	@override String get appUpdatesNotChecked => 'Esta build não verifica atualizações';
	@override String get appUpToDate => 'O app está atualizado';
	@override String get appUpdateCheckFailed => 'Não foi possível verificar atualizações do app';
	@override String get appUpdateNotOpened => 'Há uma atualização disponível, mas a página dela na loja não abriu';
	@override String get noCatalogExtensions => 'Nenhuma extensão instalada pelo catálogo';
	@override String get extensionCheckFailed => 'Não foi possível acessar o catálogo de extensões';
	@override String get extensionCheckUnderWay => 'O catálogo de extensões já está sendo verificado — tente novamente em instantes';
	@override String get extensionsUpToDate => 'As extensões estão atualizadas';
	@override String extensionsReplaced({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Uma extensão instalada foi substituída — veja o aviso dela',
		other: '${count} extensões instaladas foram substituídas — veja os avisos delas',
	);
	@override String extensionUpdatesFound({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} atualização de extensão encontrada',
		other: '${count} atualizações de extensões encontradas',
	);
	@override String unknownExperiment({required Object token}) => 'Experimento desconhecido "${token}"';
	@override String experimentEnabled({required Object name}) => '${name} habilitado';
	@override String experimentDisabled({required Object name}) => '${name} desabilitado';
	@override String get sentryTestSent => 'Relato de erro de teste enviado ao Sentry';
	@override String get idleMetricsEnabled => 'Métricas de ociosidade habilitadas na barra de status';
	@override String get idleMetricsDisabled => 'Métricas de ociosidade desabilitadas';
	@override String get sentryTestLocalOnly => 'O Sentry está desabilitado nesta build — erro de teste registrado apenas localmente';
	@override String get noOperationOpen => 'Esse comando precisa de uma operação aberta';
	@override String get notInChasing => 'Caça registra fora de qualquer operação, então esse comando não tem nada para alterar';
	@override String get operatorNotInChasing => 'Caça registra fora de qualquer operação: defina o operador em Estação de Caça';
	@override String unknownSegmentKind({required Object kind}) => 'Não sei como marcar \'${kind}\'';
	@override String goUnavailable({required Object place}) => '${place} não está ligado neste app';
	@override String goUnknown({required Object to}) => 'Não sei como ir para \'${to}\'';
	@override String get goBlocked => 'Feche o diálogo aberto primeiro';
	@override String get operationAlreadyStarted => 'Esta operação já tem um marcador de início';
	@override String get couldNotOpenLocation => 'O intervalo foi adicionado, mas não foi possível abrir a tela de localização';
	@override String get noTestOperations => 'Nenhuma Operação de Teste para eliminar';
	@override String get purgeTestsUnavailable => 'PURGETESTS precisa mostrar um diálogo de confirmação, que não está disponível aqui';
	@override String get syncAllUnavailable => 'SYNCALL precisa mostrar um diálogo de confirmação, que não está disponível aqui';
	@override String testOperationsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} Operação de Teste eliminada',
		other: '${count} Operações de Teste eliminadas',
	);
	@override String purgeTestsSomeFailed({required Object purged, required Object total}) => '${purged} de ${total} Operações de Teste eliminadas — as demais falharam; tente PURGETESTS novamente';
	@override String testContactsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} contato de teste sem operação eliminado',
		other: '${count} contatos de teste sem operação eliminados',
	);
	@override String get purgeTestsContactsFailed => 'As Operações de Teste foram eliminadas, mas os contatos de teste sem operação falharam; tente PURGETESTS novamente';
	@override String get purgeTestsNothingToDo => 'Nada foi eliminado';
	@override String receivedPurgesSomeFailed({required Object removed, required Object total}) => '${removed} de ${total} Operações de Teste removidas — as demais falharam; tente Revisar novamente';
	@override String get receivedPurgesFailed => 'Não foi possível remover essas Operações de Teste — tente Revisar novamente';
	@override String receivedPurgesPending({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} Operação de Teste foi removida em outro dispositivo',
		other: '${count} Operações de Teste foram removidas em outro dispositivo',
	);
	@override String get receivedPurgesReview => 'Revisar';
	@override String get settingOn => 'Ligado';
	@override String get settingOff => 'Desligado';
	@override String get settingEmpty => '(vazio)';
	@override String get settingSecretSet => '(definido)';
	@override String get settingSecretUnset => '(não definido)';
	@override String settingSelectedCount({required Object count}) => '${count} selecionados';
	@override String get settingExpectsOnOff => 'on ou off';
	@override String settingExpectsOneOf({required Object choices}) => 'um destes: ${choices}';
	@override String get settingExpectsNumber => 'um número';
	@override String settingVanished({required Object label}) => '“${label}” não está mais disponível';
	@override String get noCwKeyer => 'Nenhum rádio conectado pode manipular CW';
	@override String get noKeyer => 'Nenhum rádio conectado pode manipular CW ou reproduzir memórias de voz';
	@override String get keyerNeedsOperation => 'Abra uma operação para usar o keyer de CW';
	@override String get esmExperimentOff => 'Enter Envia Mensagens está desligado — ligue com EXP ESM';
	@override String cwSending({required Object text}) => 'Enviando CW: ${text}';
	@override String cwMessageError({required Object n, required Object error}) => 'Mensagem de CW F${n}: ${error}';
	@override String cwMessageNotRendered({required Object n}) => 'A mensagem de CW F${n} não foi enviada: as extensões não estão prontas';
	@override String voiceMessageError({required Object n, required Object error}) => 'Mensagem de fonia M${n}: ${error}';
	@override String get voiceMessageNotRendered => 'as extensões não estão prontas';
	@override String so2rRadioCannotKey({required Object radio}) => 'Nada enviado: o Rádio ${radio} não consegue manipular isso';
	@override String opStyleUnknown({required Object opStyle}) => 'Não é um estilo de operação: ${opStyle}';
	@override String get opStyleTrackingOff => 'O acompanhamento de Run/S&P está desligado — ligue em Configurações › Registro';
	@override String get opStyleNeedsOperation => 'Abra uma operação para definir Run ou S&P';
	@override String get so2rNoRadioB => 'Nada enviado: escolha um Rádio B em Configuração da Estação para manipular a partir deste conjunto';
	@override String get swapExperimentOff => 'SO2R está desligado — ligue com EXP SO2R';
	@override String get swapNeedsOperation => 'Abra uma operação para trocar os rádios';
	@override String get swapNoRadioB => 'Nada trocado: escolha um Rádio B em Configuração da Estação';
	@override String get swapEditing => 'Nada trocado: termine de editar o contato primeiro';
	@override String swapOnAir({required Object radio}) => 'Nada trocado: o Rádio ${radio} está no ar';
	@override String swapKeyerBusy({required Object radio}) => 'Nada trocado: o Rádio ${radio} tem mensagens em envio ou na fila';
	@override String get swapLocked => 'Nada trocado: esta operação não pode receber alterações agora';
	@override String get swapDone => 'Rádios A e B trocados';
	@override String swapNotConnected({required Object radio}) => 'Trocados, mas o Rádio ${radio} não está conectado e não mudou';
	@override String get swapNoneConnected => 'Trocados, mas nenhum dos rádios está conectado, então nenhum mudou';
	@override String get swapSplitDone => 'A e B trocados';
	@override String get swapSplitOnAir => 'Nada trocado: o rádio está no ar';
	@override String get swapNothing => 'Nada para trocar: o split está desligado';
	@override String settingNotStored({required Object label}) => '“${label}” não aceitou esse valor';
}

// Path: commandDialog
class _Translations$commandDialog$pt_BR extends Translations$commandDialog$pt {
	_Translations$commandDialog$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get hint => 'Pesquise indicativos ou digite um comando';
	@override String noResults({required Object text}) => 'Nada corresponde a “${text}”';
	@override String get sectionCommands => 'Comandos';
	@override String get sectionGoTo => 'Ir para';
	@override String get sectionOperations => 'Operações';
	@override String get goHome => 'Início';
	@override String get goSettings => 'Configurações';
	@override String get goNewOperation => 'Nova operação';
	@override String get sectionSuggestions => 'Experimente';
	@override String get lookingUp => 'Consultando indicativo…';
	@override String get blockedByPane => 'Não é possível usar comandos enquanto um painel ou diálogo está aberto';
}

// Path: sets
class _Translations$sets$pt_BR extends Translations$sets$pt {
	_Translations$sets$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get newFolder => 'Nova Pasta';
	@override String get deleteFolder => 'Excluir Pasta';
	@override String deleteFolderConfirm({required Object name}) => 'Excluir a pasta ${name}? O que está nela sobe um nível.';
	@override String get rename => 'Renomear';
	@override String get duplicate => 'Duplicar';
	@override String duplicateName({required Object name}) => '${name} cópia';
	@override String duplicateFailed({required Object name, required Object error}) => 'Não foi possível duplicar ${name}: ${error}';
	@override String get moveTo => 'Mover para…';
	@override String moveTitle({required Object name}) => 'Mover ${name} para';
	@override String get topLevel => 'Nível principal';
	@override String get export => 'Exportar…';
	@override String get import => 'Importar…';
	@override String get delete => 'Excluir…';
	@override String get deleteSet => 'Excluir Conjunto';
	@override String deleteConfirm({required Object name}) => 'Excluir ${name}? Isso não pode ser desfeito.';
	@override String deleteFailed({required Object name, required Object error}) => 'Não foi possível excluir ${name}: ${error}';
	@override String get inUse => 'Em uso';
	@override String actions({required Object name}) => 'Ações para ${name}';
	@override String get empty => 'Pasta vazia';
	@override String exported({required Object location}) => 'Salvo em ${location}';
	@override String exportedNamed({required Object names}) => 'Salvo: ${names}';
	@override String exportFailed({required Object error}) => 'Não foi possível exportar: ${error}';
	@override String importPickerFailed({required Object error}) => 'Não foi possível abrir o arquivo: ${error}';
	@override String importFailed({required Object filename, required Object error}) => 'Não foi possível importar ${filename}: ${error}';
	@override String imported({required Object name}) => 'Importado: ${name}';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename} não é um conjunto que este app consiga ler: ${problem}';
	@override String get problemUnreadable => 'não é um arquivo de conjunto';
	@override String get problemWrongKind => 'contém outro tipo de conjunto';
	@override String get problemNewerVersion => 'foi criado por uma versão mais nova do app';
	@override String get problemMalformed => 'partes dele estão danificadas';
	@override String get extensionsFolder => 'Extensões';
	@override String offeredLocked({required Object name, required Object extension, required Object manage}) => '${name} vem da extensão ${extension}.\nPara fazer alterações, duplique esse item em ${manage} e use a cópia.';
	@override String importedWithProblems({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Importado: ${name}, com ${n} problema',
		other: 'Importado: ${name}, com ${n} problemas',
	);
	@override String get problems => 'Problemas…';
	@override String problemsTitle({required Object name}) => 'Problemas em ${name}';
	@override String problemCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} problema',
		other: '${n} problemas',
	);
}

// Path: themes
class _Translations$themes$pt_BR extends Translations$themes$pt {
	_Translations$themes$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get label => 'Tema de Cores';
	@override String get title => 'Temas';
	@override String get manage => 'Gerenciar Temas…';
	@override String get builtIn => 'Ham2K';
	@override String get starterName => 'Meu Tema';
	@override String get fileLabel => 'Tema do Ham2K';
	@override String get fileStem => 'Tema';
	@override String get missing => 'Este tema não está neste dispositivo';
	@override late final _Translations$themes$modeFixed$pt_BR modeFixed = _Translations$themes$modeFixed$pt_BR._(_root);
	@override String get replaceTitle => 'Substituir Tema';
	@override String replaceText({required Object name}) => 'Você já tem ${name}. Substituir por este arquivo ou manter os dois?';
	@override String get replace => 'Substituir';
	@override String get keepBoth => 'Manter os Dois';
	@override String get allLayouts => 'Tema de Cores para Todos os Layouts';
	@override String get overrideOption => 'Sobrepor…';
	@override String get overrideEdit => 'Editar Sobreposição…';
	@override String overrideTitle({required Object name}) => 'Sobreposição de Tema: ${name}';
	@override String get overrideColors => 'Cores';
	@override String get overrideColorsHelp => 'Defina cores e ajuste-as como faz um arquivo de tema, por cima do tema e do modo escolhidos acima.';
	@override String get overrideUnreadable => 'Não é possível ler uma sobreposição a partir deste texto.';
}

// Path: keyboardShortcuts
class _Translations$keyboardShortcuts$pt_BR extends Translations$keyboardShortcuts$pt {
	_Translations$keyboardShortcuts$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Atalhos de Teclado';
	@override String get description => 'Personalize os mapeamentos de teclas';
	@override String get search => 'Pesquisar comandos e teclas';
	@override late final _Translations$keyboardShortcuts$sets$pt_BR sets = _Translations$keyboardShortcuts$sets$pt_BR._(_root);
	@override String get resetAll => 'Redefinir Tudo';
	@override String get resetAllTitle => 'Redefinir todos os atalhos?';
	@override String get resetAllBody => 'Todos os comandos voltam às suas teclas padrão, e as teclas atribuídas a comandos digitados são removidas.';
	@override String get resetAllKeepsMidi => 'Os comandos mantêm os controles MIDI atribuídos a eles.';
	@override String get reset => 'Redefinir';
	@override String get noKey => 'Nenhuma tecla';
	@override String get changed => 'Alterado';
	@override String conflict({required Object keys, required Object commands}) => '${keys} também está atribuído a ${commands}';
	@override String get groupApp => 'App';
	@override String get groupKeying => 'Manipulação';
	@override String get groupStation => 'Estação';
	@override String get groupLogging => 'Registro';
	@override String get groupCommands => 'Comandos';
	@override String get groupFixed => 'Teclas Fixas';
	@override String get contextApp => 'Em qualquer lugar';
	@override String get contextLogView => 'Visualizações Operação, Caça e Logs';
	@override String get contextOperation => 'Visualização Operação, manipulando um rádio CAT';
	@override String get contextLogging => 'No painel de registro';
	@override String get contextStation => 'Visualizações Operação e Caça';
	@override String get addCommand => 'Adicionar um Comando…';
	@override String unknownCommand({required Object command}) => 'Comando desconhecido: ${command}';
	@override late final _Translations$keyboardShortcuts$command$pt_BR command = _Translations$keyboardShortcuts$command$pt_BR._(_root);
	@override late final _Translations$keyboardShortcuts$fixed$pt_BR fixed = _Translations$keyboardShortcuts$fixed$pt_BR._(_root);
	@override late final _Translations$keyboardShortcuts$editor$pt_BR editor = _Translations$keyboardShortcuts$editor$pt_BR._(_root);
	@override late final _Translations$keyboardShortcuts$file$pt_BR file = _Translations$keyboardShortcuts$file$pt_BR._(_root);
	@override late final _Translations$keyboardShortcuts$modifier$pt_BR modifier = _Translations$keyboardShortcuts$modifier$pt_BR._(_root);
	@override late final _Translations$keyboardShortcuts$platform$pt_BR platform = _Translations$keyboardShortcuts$platform$pt_BR._(_root);
}

// Path: expiredBuild
class _Translations$expiredBuild$pt_BR extends Translations$expiredBuild$pt {
	_Translations$expiredBuild$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Esta build expirou';
	@override String get body => 'Por favor, visite ham2k.com e obtenha uma versão mais nova.';
	@override String get visit => 'Visitar ham2k.com';
	@override String get dismiss => 'Continuar mesmo assim';
}

// Path: staleness
class _Translations$staleness$pt_BR extends Translations$staleness$pt {
	_Translations$staleness$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get codePushFloorTitle => 'Uma atualização importante está aguardando';
	@override String get codePushFloorBody => 'Esta versão tem uma correção que você ainda não tem.';
	@override String get restartToApply => 'Reinicie o app para aplicá-la.';
	@override String get quitAndReopen => 'Saia do app e abra-o novamente para aplicá-la.';
	@override String get reopenToApply => 'Feche o app e abra-o novamente para aplicá-la.';
	@override String get ignoreForNow => 'Ignorar por enquanto';
}

// Path: spotting
class _Translations$spotting$pt_BR extends Translations$spotting$pt {
	_Translations$spotting$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get noQsoYet => 'Nenhum QSO registrado ainda para spotar.';
	@override String get setFrequencyFirst => 'Defina uma frequência primeiro.';
	@override String get nothingToSpot => 'Nada para spotar — nenhuma extensão oferece spots aqui.';
	@override String noSuchSource({required Object source, required Object sources}) => 'Nenhuma origem de spots corresponde a "${source}" — instaladas: ${sources}.';
	@override String sourceNotOffered({required Object source, required Object sources}) => '"${source}" não oferece spots aqui — disponíveis: ${sources}.';
	@override String selfSpotTo({required Object sources}) => 'Enviar auto-spot para ${sources}?';
	@override String selfSpotToWithComment({required Object sources, required Object comment}) => 'Enviar auto-spot para ${sources} com "${comment}"?';
	@override String selfSpottingTo({required Object sources}) => 'Enviando auto-spot para ${sources}…';
	@override String selfSpottingToComment({required Object sources, required Object comment}) => 'Enviando auto-spot para ${sources}: ${comment}';
	@override String spotLastTo({required Object sources}) => 'Spotar em ${sources} o último QSO registrado?';
	@override String spotLastToWithComment({required Object sources, required Object comment}) => 'Spotar em ${sources} o último QSO registrado com "${comment}"?';
	@override String spottingLastTo({required Object sources}) => 'Spotando o último QSO em ${sources}…';
	@override String spottingLastToComment({required Object sources, required Object comment}) => 'Spotando o último QSO em ${sources}: ${comment}';
	@override String spotCallTo({required Object call, required Object sources}) => 'Spotar ${call} em ${sources}?';
	@override String spotCallToWithComment({required Object call, required Object sources, required Object comment}) => 'Spotar ${call} em ${sources} com "${comment}"?';
	@override String spottingCallTo({required Object call, required Object sources}) => 'Spotando ${call} em ${sources}…';
	@override String spottingCallToComment({required Object call, required Object sources, required Object comment}) => 'Spotando ${call} em ${sources}: ${comment}';
	@override String get incompleteCall => 'Não é possível spotar um indicativo incompleto — complete o indicativo primeiro.';
	@override String notACall({required Object call}) => 'Não é possível spotar ${call} — não é um indicativo.';
	@override String get needsLiveTime => 'Spots só são enviados com a hora em tempo real.';
	@override String spotFailed({required Object source, required Object message}) => '${source} falhou: ${message}';
	@override String get unknownError => 'erro desconhecido';
	@override String get notSent => 'Spot não enviado.';
	@override String get allSkipped => 'Spot não enviado: todas as origens de spots o ignoraram.';
	@override String get notRefreshedOffline => 'Sem conexão — os spots não foram atualizados';
	@override String get noDestination => 'Spot não enviado: nenhum destino o aceita — veja Destinos nas configurações de Spotting.';
	@override String get noAutoDestination => 'Nenhum destino aceita auto-re-spots — veja Destinos nas configurações de Spotting.';
}

// Path: dataFiles
class _Translations$dataFiles$pt_BR extends Translations$dataFiles$pt {
	_Translations$dataFiles$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get downloading => 'Baixando…';
	@override String get upToDate => 'Já está atualizado';
	@override String downloadFailedTitle({required Object name}) => 'Não foi possível baixar ${name}';
	@override String get downloadFailedWebHint => 'Pode ser um problema de rede, ou o servidor deste link pode não permitir downloads diretos de um navegador. Experimente o app para desktop ou celular, ou outro local de hospedagem.';
	@override String get downloadTimedOut => 'O servidor demorou demais para responder. Tente novamente mais tarde.';
	@override String downloadServerError({required Object host, required Object status}) => '${host} respondeu com um erro (HTTP ${status}). Tente novamente mais tarde.';
	@override String downloadNotAvailable({required Object host, required Object status}) => '${host} não conseguiu fornecer este arquivo (HTTP ${status}). Verifique se o endereço ainda está correto.';
	@override String downloadRefused({required Object host}) => '${host} não é um endereço do qual esta extensão pode baixar.';
	@override String downloadNotADatabase({required Object host}) => '${host} respondeu com algo que não é o arquivo — muitas vezes a página de login de uma rede Wi-Fi. Tente novamente quando estiver online.';
	@override String n1mmHistoryNoMatch({required Object stem}) => 'O N1MM não tem arquivo de histórico de indicativos para ${stem}.';
	@override String n1mmHistoryUnavailable({required Object stem}) => 'O download do histórico de indicativos do N1MM para ${stem} não funcionou. Tente novamente mais tarde.';
	@override String processingFailedTitle({required Object name}) => 'Não foi possível processar ${name}';
	@override String importTooSmall({required Object imported, required Object existing}) => 'O download tinha apenas ${imported} dos ${existing} registros deste dispositivo, então os que ficaram de fora foram mantidos. Atualizá-lo em Configurações › Dados Offline o aceita mesmo assim.';
	@override String importedRecords({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} registro importado para ${label}.',
		other: '${count} registros importados para ${label}.',
	);
	@override String importedData({required Object label}) => 'Dados importados para ${label}.';
	@override String get cleanedUpTitle => 'Dados de extensões limpos';
	@override String removedData({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Dados removidos de ${count} arquivo de dados de extensões que não estão mais instaladas.',
		other: 'Dados removidos de ${count} arquivos de dados de extensões que não estão mais instaladas.',
	);
	@override String recordsProgress({required Object end, required Object total}) => '${end} / ${total} registros';
	@override String recordsSoFar({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} registro',
		other: '${count} registros',
	);
	@override String get definitionUnavailable => 'A origem do arquivo não forneceu uma definição — a extensão pode estar reiniciando ou mal configurada. Tente novamente em instantes.';
}

// Path: updates
class _Translations$updates$pt_BR extends Translations$updates$pt {
	_Translations$updates$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get updateAvailable => 'Atualização disponível';
	@override String newVersionAvailable({required Object version}) => 'Uma nova versão (${version}) está disponível.';
	@override String get getIt => 'Obter';
	@override String get ok => 'OK';
	@override String get updateReady => 'Atualização pronta';
	@override String get restartToApply => 'Uma atualização foi baixada. Reinicie para aplicá-la.';
	@override String get appliesNextLaunch => 'Uma atualização foi baixada. Ela será aplicada na próxima vez que você abrir o app.';
	@override String get restartNow => 'Reiniciar agora';
	@override String get reloadToUpdate => 'Uma versão mais nova desta página está disponível. Recarregue para obtê-la.';
	@override String get reloadNow => 'Recarregar agora';
	@override String get checkForUpdates => 'Verificar Atualizações';
	@override String get checkingForUpdates => 'Verificando atualizações…';
	@override String get upToDate => 'Atualizado';
	@override String get checkFailed => 'Não foi possível verificar atualizações';
	@override String get automaticChecks => 'Verificar automaticamente';
	@override String get automaticChecksDescription => 'Procura novas versões em segundo plano, a partir da próxima vez que você iniciar o app';
}

// Path: extensionService
class _Translations$extensionService$pt_BR extends Translations$extensionService$pt {
	_Translations$extensionService$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get runtimeNotReady => 'O ambiente de execução das extensões não está pronto.';
	@override String testFailed({required Object error}) => 'O teste falhou: ${error}';
	@override String connectedAs({required Object identity}) => 'Conectado como ${identity}';
	@override String get invalidFieldConfiguration => 'Configuração de campo inválida';
	@override String get invalidValue => 'Valor inválido';
	@override String validationError({required Object error}) => 'Erro de validação: ${error}';
	@override String actionFailed({required Object error}) => 'A ação falhou: ${error}';
	@override String get commandFailed => 'O comando não pôde ser executado';
	@override String commandMayNotChangeSettings({required Object name}) => '${name} não pode alterar configurações: não pediu isso na instalação';
	@override String commandMayNotControlRadio({required Object name}) => '${name} não pode controlar o rádio: não pediu isso na instalação';
	@override String commandDeveloperOnly({required Object name}) => '${name} não pode executar isso: é um dos comandos de desenvolvedor do próprio app';
	@override String changedSetting({required Object name, required Object setting, required Object value}) => '${name} definiu ${setting} para ${value}';
	@override String switchedLayout({required Object name, required Object layout}) => '${name} mudou para o layout ${layout}';
	@override String addedLayout({required Object name, required Object layout}) => '${name} adicionou o layout ${layout}';
	@override String changedLayout({required Object name, required Object layout}) => '${name} alterou o layout ${layout}';
	@override String removedLayout({required Object name, required Object layout}) => '${name} removeu o layout ${layout}';
	@override String changedTheme({required Object name}) => '${name} alterou as cores';
	@override String restoredTheme({required Object name}) => '${name} restaurou suas cores';
	@override String settingChangeFailed({required Object name}) => '${name} não conseguiu alterar uma configuração';
	@override String layoutChangeFailed({required Object name}) => '${name} não conseguiu alterar os layouts';
	@override String themeChangeFailed({required Object name}) => '${name} não conseguiu alterar as cores';
	@override String commandDescribeBy({required Object describe, required Object extension}) => '${describe} · ${extension}';
	@override String get reportUnavailable => 'Não é possível enviar relatos agora';
	@override String get stashUnavailable => 'Não é possível acessar o Armazenamento de arquivos do Ham2K agora';
	@override String activitySearchSourcesFailed({required Object names}) => 'Sem resposta de ${names} à pesquisa de atividades, então alguns resultados podem estar faltando.';
	@override String get activitySearchSomeSourcesFailed => 'Algumas extensões de atividade não responderam à pesquisa, então alguns resultados podem estar faltando.';
	@override String timersSuspendedBudget({required Object name}) => '${name} gastou tempo demais nos seus timers. Eles estão parados até as extensões reiniciarem.';
	@override String timersSuspendedFailures({required Object name}) => 'Os timers de ${name} continuaram falhando. Eles estão parados até as extensões reiniciarem.';
	@override String timersSuspendedInterrupted({required Object name}) => '${name} travou em um timer. Seus timers estão parados até as extensões reiniciarem.';
}

// Path: gpsFollower
class _Translations$gpsFollower$pt_BR extends Translations$gpsFollower$pt {
	_Translations$gpsFollower$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get noPermissionTitle => 'A localização GPS em tempo real está pausada';
	@override String get noPermission => 'Não é possível determinar a localização deste dispositivo. Permita o acesso à localização para manter a localização da operação em tempo real.';
}

// Path: operationLocationScreen
class _Translations$operationLocationScreen$pt_BR extends Translations$operationLocationScreen$pt {
	_Translations$operationLocationScreen$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Local da Operação';
	@override String get selectedLocation => 'Local Selecionado';
	@override String get gridSquare => 'Grid Square';
	@override String get gridInvalid => 'Precisa ter 4, 6, 8 ou 10 caracteres, como FN31pr';
	@override String get suggestedLocations => 'Locais Sugeridos';
	@override String get deviceGps => 'GPS do Dispositivo';
	@override String peerGps({required Object device}) => 'GPS de ${device}';
	@override String receiverGps({required Object receiver}) => 'GPS de ${receiver}';
	@override String get liveGps => 'Localização GPS em tempo real';
	@override String liveGpsNow({required Object grid}) => '${grid} agora — atualizado a cada 5 minutos';
	@override String get locating => 'Localizando…';
	@override String get gpsUnavailable => 'Localização indisponível';
	@override String get permissionDenied => 'Permissão de localização negada';
	@override String get permissionBlocked => 'Permissão de localização bloqueada';
	@override String get moreDetails => 'Mais Detalhes';
	@override String get stateOrProvince => 'Estado ou Província (opcional)';
	@override String get controlsUnavailableTitle => 'Controles da atividade indisponíveis';
	@override String get controlsUnavailableReason => 'Estas referências continuam utilizáveis; apenas não foi possível acessar as atividades delas.';
	@override String get controlsUnavailableRetry => 'Tentar novamente';
	@override String get county => 'Município (opcional)';
}

// Path: versionLabel
class _Translations$versionLabel$pt_BR extends Translations$versionLabel$pt {
	_Translations$versionLabel$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String version({required Object version}) => 'Versão ${version}';
	@override String patch({required Object patch}) => 'Atualização ${patch}';
	@override String build({required Object build}) => 'build ${build}';
}

// Path: notices
class _Translations$notices$pt_BR extends Translations$notices$pt {
	_Translations$notices$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get emptyHistory => 'Nenhum aviso ainda';
	@override String get webStorageInMemory => 'Este navegador não conseguiu fornecer armazenamento persistente — o log fica apenas na memória e será PERDIDO quando esta aba for fechada. Use uma versão atual do Chrome, Firefox, Safari ou Edge.';
	@override String get webStorageUnreliable => 'Este navegador está usando um armazenamento alternativo que não é seguro com várias abas — mantenha uma única aba aberta e deixe a sincronização ligada.';
	@override String get logFromNewerBuildTitle => 'Este log precisa de uma versão mais nova';
	@override String logFromNewerBuild({required Object storage, required Object understood, required Object location}) => 'Seu log foi gravado por uma versão mais nova deste app (versão de armazenamento ${storage}; esta entende ${understood}), então não pode ser aberto, e novos contatos não serão salvos. Instale a versão mais nova novamente — ou, se você pretendia executar esta build, aponte-a para outra pasta de dados. O log está em ${location}';
	@override String logFromNewerBuildNoLocation({required Object storage, required Object understood}) => 'Seu log foi gravado por uma versão mais nova deste app (versão de armazenamento ${storage}; esta entende ${understood}), então não pode ser aberto, e novos contatos não serão salvos. Abra este log com essa versão mais nova.';
	@override String get uncleanQuit => 'Este app fechou antes de terminar de salvar da última vez, então suas alterações mais recentes podem estar faltando.';
	@override String get unfinishedImportTitle => 'Uma importação não foi concluída';
	@override String unfinishedImport({required Object filename, required Object total}) => 'Este app fechou antes de terminar de importar ${filename}, então alguns dos ${total} contatos do arquivo podem estar faltando. Importe o arquivo novamente para adicionar o restante: os contatos que já estão no log são reconhecidos, não adicionados duas vezes.';
	@override String get quitDuringImportTitle => 'Uma importação ainda está em andamento';
	@override String quitDuringImport({required Object filename, required Object written, required Object total}) => '${filename} ainda está sendo importado (${written} de ${total} contatos). Sair agora interrompe a importação nesse ponto.';
	@override String get quitDuringImportKeep => 'Continuar importando';
	@override String get quitDuringImportQuit => 'Sair mesmo assim';
	@override String get preferencesRestoredTitle => 'Configurações restauradas de um backup';
	@override String get preferencesRestored => 'Não foi possível ler o arquivo de configurações, então o app restaurou a última cópia boa dele. O que você alterou na sessão anterior pode precisar ser definido novamente. O arquivo ilegível é mantido ao lado dele, com o nome shared_preferences.corrupt-….json.';
	@override String get preferencesResetTitle => 'Configurações redefinidas';
	@override String get preferencesReset => 'Não foi possível ler o arquivo de configurações e não havia backup ao qual recorrer, então o app iniciou com as configurações padrão. O arquivo ilegível é mantido na pasta de dados do app, com o nome shared_preferences.corrupt-….json.';
	@override String autoConnectHeldTitle({required Object name}) => '${name} não foi conectado automaticamente';
	@override String autoConnectHeld({required Object name}) => 'Este app parou de responder na última vez que começou a se conectar a ${name}, então desta vez não tentou, para não arriscar que aconteça de novo. Verifique se o rádio está ligado e se o cabo está conectado, depois pressione Conectar nele em Configurações.';
	@override String get keychainMoveTitle => 'Não foi possível mover algumas senhas';
	@override String get keychainMove => 'O Ham2K Power Logger agora guarda as senhas e os logins no chaveiro do macOS sob o próprio nome, mas ainda não foi possível mover alguns dos seus para lá. Até você escolher, ele continua usando-os onde estão. Tente novamente — o macOS pode pedir a senha do seu chaveiro de início de sessão — ou continue sem eles e insira-os novamente onde for necessário.';
	@override String get keychainMoveRetry => 'Tentar novamente';
	@override String get keychainMoveContinue => 'Continuar sem eles';
	@override String get syncAccountReplacedTitle => 'Este Mac está sincronizando com uma nova conta';
	@override String so2rSplit({required Object radio}) => 'O rádio ${radio} está operando em split no SO2R.';
	@override String get so2rSplitEnd => 'Encerrar split';
	@override String syncAccountReplaced({required Object account, required Object previous}) => 'O app não conseguiu levar a identidade de sincronização deste Mac ao mover as senhas no chaveiro do macOS, então o servidor de sincronização o colocou em uma nova conta (#${account}) e seu log agora está sincronizando lá. Para sincronizar com sua conta anterior (#${previous}), vincule este Mac a ela novamente nas configurações de Sincronização.';
}

// Path: syncAccount
class _Translations$syncAccount$pt_BR extends Translations$syncAccount$pt {
	_Translations$syncAccount$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String anonymous({required Object id}) => 'Conta Anônima (#${id})';
	@override String pendingConfirmation({required Object email}) => '${email} (pendente de confirmação)';
	@override String pendingConfirmationWithId({required Object email, required Object id}) => '${email} (pendente de confirmação - #${id})';
}

// Path: deepLink
class _Translations$deepLink$pt_BR extends Translations$deepLink$pt {
	_Translations$deepLink$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get needsAnOperation => 'Inicie uma operação primeiro e depois envie esse contato novamente';
	@override String get waitingInOperation => 'Esse contato está aguardando na operação por trás desta tela';
	@override String get waitingInChasing => 'Esse contato está esperando em Caça, atrás desta tela';
	@override String unknownActivities({required Object refs}) => 'Este dispositivo não tem atividade para ${refs}, então essas referências ficaram de fora';
	@override String activitiesUnavailable({required Object refs}) => 'Não foi possível acessar suas atividades, então ${refs} ficou de fora — tente esse link novamente';
	@override String askTitle({required Object sender}) => 'Link de ${sender}';
	@override String get askTitleUnknown => 'Link de outro app';
	@override String askTune({required Object where}) => 'Sintonizar o rádio em ${where}?';
	@override String askQso({required Object calls}) => 'Preencher um contato com ${calls}?';
	@override String askQsoTuned({required Object calls, required Object where}) => 'Preencher um contato com ${calls} e sintonizar o rádio em ${where}?';
	@override String askOperation({required Object refs}) => 'Abrir a operação para ${refs}, iniciando uma se necessário?';
	@override String get askJoin => 'Pedir para entrar na operação compartilhada deste link?';
	@override String askRemember({required Object sender}) => 'Não perguntar novamente para links de ${sender}';
	@override String get askRememberUnknown => 'Não perguntar novamente para links de qualquer outro app';
	@override String get allow => 'Permitir';
	@override String get deny => 'Negar';
}

// Path: confirmDevice
class _Translations$confirmDevice$pt_BR extends Translations$confirmDevice$pt {
	_Translations$confirmDevice$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Confirmar um Dispositivo';
	@override String get codePrompt => 'Insira o código mostrado no dispositivo que quer entrar nesta conta.';
	@override String get code => 'Código';
	@override String get lookUp => 'Consultar';
	@override String get codeNotFound => 'Nenhuma solicitação corresponde a esse código. Os códigos expiram após 10 minutos — peça um novo ao outro dispositivo.';
	@override String get linkExpired => 'Esse link expirou. Peça ao outro dispositivo para mostrar um novo código QR.';
	@override String areYouSure({required Object device}) => 'Vincular ${device} a esta conta?';
	@override String get unnamedDevice => 'um dispositivo sem nome';
	@override String get grantWarning => 'Ele poderá ler e alterar todas as operações e QSOs desta conta.';
	@override String get needsSyncTitle => 'Este dispositivo ainda não sincroniza';
	@override String get needsSyncText => 'Ligue a sincronização do Ham2K Log Filer e vincule este dispositivo a uma conta antes que ele possa admitir outro.';
	@override String get malformedRequest => 'O servidor de sincronização enviou uma solicitação que este app não conseguiu ler. Peça ao outro dispositivo para tentar novamente.';
	@override String get linkIt => 'Vincular Dispositivo';
}

// Path: switchAccounts
class _Translations$switchAccounts$pt_BR extends Translations$switchAccounts$pt {
	_Translations$switchAccounts$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get noAccountDetails => 'Nenhum detalhe da conta ainda';
	@override String get currentAccount => 'Conta atual';
	@override String get otherAccounts => 'Outras contas';
	@override String get linkToAnother => 'Vincular a outra conta';
	@override String get linkWithSibling => 'Vincular com outro app Ham2K';
	@override String get linkWithPolo => 'Vincular com a conta da versão antiga';
	@override String get linkWithSiblingDescription => 'Você tem outro app Ham2K instalado. Vincule com a conta usada nele.';
	@override String siblingPrompt({required Object app}) => 'Aprove a solicitação no ${app} e depois volte aqui.';
	@override String openSiblingAgain({required Object app}) => 'Abrir ${app} novamente';
	@override String get siblingNoGrant => 'Não funcionou? Abra-o novamente ou volte e vincule de outra forma.';
	@override String siblingOpenFailed({required Object app}) => 'Não foi possível abrir ${app}.';
	@override String siblingLinkRenewed({required Object app}) => 'O link expirou e um novo está pronto — abra ${app} novamente.';
	@override String get tryAgain => 'Tentar novamente';
	@override String get linkWithQr => 'Vincular com um código QR';
	@override String get linkWithQrDescription => 'Escaneie-o com um dispositivo que já usa a conta';
	@override String get linkWithEmail => 'Vincular com um endereço de email';
	@override String get linkWithEmailDescription => 'Confirme com um código ou um link por email';
	@override String get enterEmailPrompt => 'Insira o endereço de email da conta que você quer que este dispositivo use.';
	@override String get emailAddress => 'Endereço de e-mail';
	@override String get linkAccount => 'Vincular conta';
	@override String get copiedCode => 'Código copiado para a área de transferência';
	@override String get copyCode => 'Copiar código';
	@override String codePrompt({required Object email}) => 'Abra o app Ham2K em um dispositivo já vinculado a ${email} e insira este código para aprovar a solicitação:';
	@override String get waitingForConfirmation => 'Aguardando confirmação…';
	@override String get sendEmailInstead => 'Enviar um email de confirmação em vez disso';
	@override String emailSent({required Object email}) => 'Um email foi enviado para ${email}. Abra-o e confirme a solicitação para vincular este dispositivo.';
	@override String get resendEmail => 'Reenviar email';
	@override String get qrPrompt => 'Escaneie este código QR com um dispositivo já vinculado à conta que você quer — por exemplo, com um app Ham2K no seu celular.';
	@override String get serverUnreachable => 'Não foi possível acessar o servidor de sincronização. Tente novamente mais tarde.';
	@override String get emailRequired => 'Insira um endereço de email para vincular.';
	@override String noAccountForEmail({required Object email}) => 'Nenhuma conta encontrada para ${email}.';
	@override String serverRejected({required Object error}) => 'O servidor de sincronização rejeitou a solicitação: ${error}';
	@override String get noLinkCode => 'O servidor de sincronização não retornou um código de vínculo. Tente novamente mais tarde.';
	@override String get noConfirmationCode => 'O servidor de sincronização não enviou um código de confirmação. Tente novamente mais tarde.';
	@override String get switchNotAccepted => 'Essa conta não aceitou a mudança. Tente vinculá-la com um endereço de email.';
	@override String get requestFailed => 'Algo deu errado na comunicação com o servidor de sincronização. Tente novamente mais tarde.';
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
class _Translations$qsonImport$pt_BR extends Translations$qsonImport$pt {
	_Translations$qsonImport$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Importar Operação QSON';
	@override String get description => 'Crie uma nova operação a partir de um arquivo QSON, como o Modo Desenvolvedor exporta aqui ou no PoLo.';
	@override String importing({required Object filename}) => 'Importando ${filename}…';
	@override String failed({required Object filename, required Object error}) => 'Não foi possível importar ${filename}: ${error}';
	@override String pickerFailed({required Object error}) => 'Não foi possível abrir um arquivo para importar: ${error}';
	@override String notUtf8({required Object filename}) => '${filename} não é texto UTF-8, então não é um arquivo QSON';
	@override String notJson({required Object filename}) => '${filename} não é um arquivo JSON, então não é um arquivo QSON';
	@override String notOperation({required Object filename}) => '${filename} não contém uma operação QSON';
	@override String get busy => 'Uma importação já está em andamento. Aguarde a conclusão antes de iniciar outra.';
}

// Path: adifImport
class _Translations$adifImport$pt_BR extends Translations$adifImport$pt {
	_Translations$adifImport$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Importar QSOs de ADIF';
	@override String reading({required Object filename}) => 'Lendo ${filename}…';
	@override String comparing({required Object filename}) => 'Comparando ${filename} com importações anteriores…';
	@override String totalInFile({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} registro',
		other: '${formatted} registros',
	);
	@override String totalInFileUnique({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${total} registros, ${unique} QSO único',
		other: '${total} registros, ${unique} QSOs únicos',
	);
	@override String alreadyLogged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} já está no seu log',
		other: '${formatted} já estão no seu log',
	);
	@override String importedBefore({required Object date}) => 'Este arquivo já foi importado em ${date}';
	@override String get downloadCopy => 'Baixá-lo';
	@override String copyUnavailable({required Object filename}) => 'Não foi possível baixar a cópia de ${filename}.';
	@override String noCopyKept({required Object filename}) => 'Nenhuma cópia de ${filename} foi guardada.';
	@override String copySaved({required Object location}) => 'Salvo em ${location}';
	@override String copySavedNamed({required Object names}) => 'Salvo como ${names}';
	@override String deletedSkipped({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} foi excluído do seu log, então não será importado novamente',
		other: '${formatted} foram excluídos do seu log, então não serão importados novamente',
	);
	@override String stationCallTitle({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} QSO não informa com qual indicativo foi feito',
		other: '${formatted} QSOs não informam com qual indicativo foram feitos',
	);
	@override String get stationCallLabel => 'Importá-los como';
	@override String get stationCallConfirm => 'Continuar';
	@override String willImport({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} será importado',
		other: '${formatted} serão importados',
	);
	@override String newContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} contato novo',
		other: '${formatted} contatos novos',
	);
	@override String merging({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} será mesclado com um contato existente',
		other: '${formatted} serão mesclados com contatos existentes',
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
		one: 'e mais ${count} contato',
		other: 'e mais ${formatted} contatos',
	);
	@override String get noReplacements => 'Nada no seu log é substituído';
	@override String unusable({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} não pode ser importado (sem indicativo)',
		other: '${formatted} não podem ser importados (sem indicativo)',
	);
	@override String flagged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} precisa de uma análise mais detalhada',
		other: '${formatted} precisam de uma análise mais detalhada',
	);
	@override String missingRefs({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Não foi possível ler as referências e confirmações de ${count} contato',
		other: 'Não foi possível ler as referências e confirmações de ${formatted} contatos',
	);
	@override String partialRefs({required num count, required Object programs, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'As referências ou confirmações de ${programs} podem estar incompletas para ${count} contato',
		other: 'As referências ou confirmações de ${programs} podem estar incompletas para ${formatted} contatos',
	);
	@override String get stackingTypesUnknown => 'Contatos combinados podem perder uma referência — as atividades não informaram quais tipos se acumulam. Cancele e tente novamente para evitar isso.';
	@override String get nothingToImport => 'Nada neste arquivo pode ser importado';
	@override String get confirm => 'Importar';
	@override String importing({required Object filename}) => 'Importando ${filename}…';
	@override String imported({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} contato importado de ${filename}',
		other: '${formatted} contatos importados de ${filename}',
	);
	@override String failed({required Object filename, required Object error}) => 'Não foi possível importar ${filename}: ${error}';
	@override String notAdif({required Object filename}) => '${filename} não parece ser um arquivo ADIF';
	@override String get needsManage => 'Apenas o proprietário ou um gerente desta operação compartilhada pode importar arquivos para ela';
	@override String get needsAccountManage => 'Apenas o proprietário ou um gerente desta conta pode importar arquivos para ela';
	@override String stationWarning({required Object calls, required Object station}) => 'Aviso: este ADIF tem QSOs de ${calls}, mas eles serão importados como ${station} se você continuar.';
	@override String get stationCallJoin => ' e ';
	@override String noDate({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} não tem data e não pode ser importado',
		other: '${formatted} não têm data e não podem ser importados',
	);
	@override String activationFound({required Object refs}) => 'Este arquivo registra uma ativação de ${refs}.';
	@override String get addActivation => 'Adicioná-la a esta operação';
	@override String recordFailed({required Object filename}) => 'Não foi possível salvar o registro da importação de ${filename}, então, ao importá-lo novamente, não haverá aviso de que já foi importado.';
	@override String shortfall({required Object written, required Object planned}) => 'Apenas ${written} de ${planned} puderam ser aplicados — o log mudou enquanto você decidia.';
	@override String get busy => 'Uma importação já está em andamento. Aguarde a conclusão antes de iniciar outra.';
	@override String tooMany({required Object filename, required Object limit}) => '${filename} tem mais de ${limit} QSOs, o máximo que uma operação pode importar de uma vez.';
	@override String tooManyDeveloper({required Object filename, required Object limit}) => '${filename} tem mais de ${limit} QSOs. Importar um ADIF para uma operação serve para acrescentar alguns QSOs, não para trazer um log grande — use a visualização Logs para isso. O modo desenvolvedor permite importar mesmo assim, se você tiver certeza.';
	@override String get importAnyway => 'Importar mesmo assim';
}

// Path: offline
class _Translations$offline$pt_BR extends Translations$offline$pt {
	_Translations$offline$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get statusOffline => 'Internet: OFFLINE';
	@override String get statusOnline => 'Internet: conectada';
	@override String get noRoute => 'Nenhuma conexão de rede.';
	@override String get unreachable => 'A rede está funcionando, mas nenhum servidor responde — muitas vezes é sinal de uma página de login esperando em um navegador.';
	@override String get reachable => 'Todos os serviços respondendo normalmente.';
	@override String get whatStops => 'Consultas, spots e arquivos de dados estão pausados. O registro e a sincronização com dispositivos próximos, não.';
	@override String get servicesTitle => 'Serviços';
	@override String get noServices => 'Nenhum serviço se manifestou ainda.';
	@override String lastSuccess({required Object when}) => 'Última resposta ${when} atrás';
	@override String get neverSucceeded => 'Ainda não respondeu';
	@override String nextAttempt({required Object when}) => 'Próxima tentativa em ${when}';
	@override String get nextAttemptNow => 'Próxima tentativa pendente';
	@override String get retry => 'Tentar agora';
	@override String get retrying => 'Tentando…';
	@override String get retryReached => 'Online novamente.';
	@override String get retryUnreachable => 'Ainda sem resposta.';
	@override String get retryNotAttempted => 'Nada para enviar agora.';
	@override String get retryThrottled => 'Acabou de tentar — aguarde um momento.';
	@override String get retryDisabled => 'A sincronização está desligada, então não há com o que testar.';
	@override String get syncService => 'Sincronização Ham2K LoFi';
	@override String get retryInFlight => 'Já está tentando — aguarde.';
}

// Path: exportSettings
class _Translations$exportSettings$pt_BR extends Translations$exportSettings$pt {
	_Translations$exportSettings$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get defaultsDescription => 'Configurações base para todas as exportações, com modelos separados de nome de arquivo e título para atividades de referência e outras atividades. Cada tipo de exportação pode fornecer seus próprios padrões ou configurações personalizadas.';
	@override String get referenceActivities => 'Atividades de Referência';
	@override String get otherActivities => 'Outras Atividades';
	@override String get adifFields => 'Campos ADIF';
	@override String get loadFailed => 'Não foi possível carregar as configurações de exportação.';
	@override String get retry => 'Tentar novamente';
	@override String get compactFileNamesDescriptionOn => 'Nomes de arquivo compactos, como N0CALL@US-1234-20260715.adi.';
	@override String get compactFileNamesDescriptionOff => 'Nomes de arquivo descritivos, como 2026-07-15 N0CALL at US-1234.adi.';
	@override String get includePrivateDataDescriptionOn => 'Incluindo nomes, endereços, emails, notas e localizações precisas nos arquivos ADIF.';
	@override String get includePrivateDataDescriptionOff => 'Omitindo nomes, endereços, emails e notas; limitando localizações a grids de seis caracteres.';
	@override String get includeLookupDataDescriptionOn => 'Incluindo informações de serviços de consulta de indicativos.';
	@override String get includeLookupDataDescriptionOff => 'Omitindo informações de serviços de consulta de indicativos; mantendo os valores inseridos manualmente.';
	@override String get customTemplatesDescriptionOn => 'Seus modelos personalizados estão ativos e podem ser editados abaixo.';
	@override String get customTemplatesDescriptionOff => 'Os modelos padrão estão ativos. Seus modelos personalizados ficam guardados para depois.';
	@override String get type => 'Tipo de exportação';
	@override String get defaults => 'Padrões';
	@override String get includeLookupData => 'Incluir dados de consulta';
	@override String get customTemplates => 'Modelos personalizados';
	@override String get filenameTemplate => 'Modelo de nome de arquivo';
	@override String get compactFilenameTemplate => 'Modelo de nome de arquivo compacto';
	@override String get titleTemplate => 'Modelo de título';
	@override String get adifNotesTemplate => 'Notas QSO ADIF';
	@override String get adifCommentTemplate => 'Comentários QSO ADIF';
	@override String get adifQslMessageTemplate => 'Mensagem QSL ADIF';
	@override String get shared => 'As configurações valem para todas as extensões que usam este tipo de exportação.';
}

// Path: templateEditor
class _Translations$templateEditor$pt_BR extends Translations$templateEditor$pt {
	_Translations$templateEditor$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get previewLabel => 'Pré-visualização:';
	@override String get reset => 'Redefinir';
	@override String get docs => 'Documentação de Modelos';
	@override String get preview => 'Pré-visualização de exemplo';
	@override String get reference => 'Referência de modelos';
	@override String get attributes => 'Atributos Disponíveis';
	@override String get filters => 'Filtros';
	@override String get flowControl => 'Controle de Fluxo';
	@override String get unavailable => 'A pré-visualização fica indisponível até as extensões estarem prontas.';
	@override String get empty => '(saída vazia)';
}

// Path: fileOpen
class _Translations$fileOpen$pt_BR extends Translations$fileOpen$pt {
	_Translations$fileOpen$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get dropHint => 'Solte seu arquivo aqui';
	@override String chooseTitle({required Object filename}) => 'Abrir ${filename}';
	@override String cannotOpen({required Object filename}) => 'Não é possível abrir ${filename}';
	@override String get cannotOpenDetail => 'Não reconhecemos o conteúdo deste arquivo';
	@override String get installExtension => 'Instalar a extensão';
	@override String get importKeyboardShortcuts => 'Importar como conjunto de atalhos de teclado';
	@override String get importCwMessages => 'Importar como conjunto de mensagens de CW';
	@override String get importVoiceMessages => 'Importar como conjunto de mensagens de voz';
	@override String get importTheme => 'Importar como tema';
	@override String get importIntoLogs => 'Importar para Logs';
	@override String importInto({required Object name}) => 'Importar para ${name}';
	@override String get importAsOperation => 'Importar como nova operação';
	@override String importLayoutInto({required Object view}) => 'Importar como layout de ${view}';
	@override String get importChaseClaims => 'Importar para Caça';
}

// Path: sharedOperations
class _Translations$sharedOperations$pt_BR extends Translations$sharedOperations$pt {
	_Translations$sharedOperations$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get joined => 'Você entrou em uma operação compartilhada';
	@override String joinedFor({required Object owner}) => 'Você entrou em uma operação compartilhada de ${owner}';
	@override String get asked => 'Você pediu para entrar. O proprietário ou um gerente decidirá';
	@override String askedTo({required Object title, required Object owner}) => 'Você pediu para entrar em ${title}. ${owner} ou um gerente decidirá';
	@override String get unknownCode => 'Nenhuma operação compartilhada tem esse código de entrada';
	@override String get removed => 'Este dispositivo foi removido dessa operação';
	@override String get rateLimited => 'Muitas tentativas. Tente novamente mais tarde';
	@override String rateLimitedFor({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Muitas tentativas. Tente novamente em ${count} minuto',
		other: 'Muitas tentativas. Tente novamente em ${count} minutos',
	);
	@override String get ownOperation => 'Essa é uma das suas operações';
	@override String get unexpected => 'Não foi possível entrar: a resposta não foi compreendida';
	@override String get noAccount => 'Ligue a sincronização em Configurações para entrar em uma operação compartilhada';
	@override String failed({required Object error}) => 'Não foi possível entrar: ${error}';
	@override String get unavailable => 'Não foi possível acessar o servidor de sincronização para entrar';
	@override String get noNearby => 'Nenhum dispositivo próximo tem esse código de entrada, e não é possível acessar o servidor de sincronização';
	@override String request({required Object call}) => '${call} pede para entrar';
	@override String requestTo({required Object call, required Object title}) => '${call} pede para entrar em ${title}';
	@override String get requestOpen => 'Abrir';
	@override String joinedTo({required Object title}) => 'Você entrou em ${title}';
	@override String declinedFor({required Object owner}) => 'Sua solicitação para entrar na operação compartilhada de ${owner} foi recusada';
	@override String get declined => 'Sua solicitação para entrar em uma operação compartilhada foi recusada';
	@override String recoverFrom({required Object title, required Object device}) => 'Recuperar ${title} de ${device}?';
	@override String recoverAnyFrom({required Object device}) => 'Recuperar sua operação compartilhada de ${device}?';
	@override String get recover => 'Recuperar';
	@override String get recoverLater => 'Agora não';
	@override late final _Translations$sharedOperations$proposed$pt_BR proposed = _Translations$sharedOperations$proposed$pt_BR._(_root);
	@override late final _Translations$sharedOperations$ended$pt_BR ended = _Translations$sharedOperations$ended$pt_BR._(_root);
	@override String get noAnswer => 'O dispositivo próximo com esse código de entrada não respondeu. Tente novamente';
	@override late final _Translations$sharedOperations$refused$pt_BR refused = _Translations$sharedOperations$refused$pt_BR._(_root);
}

// Path: diagInfo
class _Translations$diagInfo$pt_BR extends Translations$diagInfo$pt {
	_Translations$diagInfo$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Informações de Diagnóstico';
	@override String get gathering => 'Coletando informações de diagnóstico…';
	@override String get copy => 'Copiar';
	@override String get copied => 'Informações de diagnóstico copiadas para a área de transferência';
	@override String get send => 'Enviar ao servidor';
	@override String get sent => 'Enviado. Obrigado!';
	@override String get notSent => 'Esta build não pode enviar relatos. Copie o texto e envie para nós';
	@override String get sendFailed => 'Não foi possível enviar. Copie o texto e envie para nós';
	@override String get offline => 'Você está offline. Copie o texto e envie para nós';
	@override String get copyFailed => 'Não foi possível copiar. Selecione o texto e copie manualmente';
}

// Path: wrapped
class _Translations$wrapped$pt_BR extends Translations$wrapped$pt {
	_Translations$wrapped$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => 'Wrapped ${year}';
	@override String get close => 'Fechar Wrapped';
	@override String get previous => 'Slide anterior';
	@override String get next => 'Próximo slide';
	@override String shareMessage({required Object year}) => 'Meu ${year} no ar, com o Ham2K Power Logger #Ham2KWrapped';
	@override String fileName({required Object year, required Object slide}) => 'wrapped-${year}-${slide}';
	@override String get shareFailed => 'Não foi possível compartilhar o slide. Tente novamente.';
	@override String saveFailed({required Object error}) => 'Não foi possível salvar o slide: ${error}';
	@override String get copyFailed => 'A área de transferência não aceitou a imagem. Tente novamente.';
	@override late final _Translations$wrapped$footer$pt_BR footer = _Translations$wrapped$footer$pt_BR._(_root);
	@override late final _Translations$wrapped$intro$pt_BR intro = _Translations$wrapped$intro$pt_BR._(_root);
	@override late final _Translations$wrapped$totals$pt_BR totals = _Translations$wrapped$totals$pt_BR._(_root);
	@override late final _Translations$wrapped$bandsModes$pt_BR bandsModes = _Translations$wrapped$bandsModes$pt_BR._(_root);
	@override late final _Translations$wrapped$activations$pt_BR activations = _Translations$wrapped$activations$pt_BR._(_root);
	@override late final _Translations$wrapped$hunting$pt_BR hunting = _Translations$wrapped$hunting$pt_BR._(_root);
	@override String programRefs({required Object unit, required Object program}) => '${unit} ${program}';
	@override late final _Translations$wrapped$programs$pt_BR programs = _Translations$wrapped$programs$pt_BR._(_root);
	@override late final _Translations$wrapped$people$pt_BR people = _Translations$wrapped$people$pt_BR._(_root);
	@override late final _Translations$wrapped$dxcc$pt_BR dxcc = _Translations$wrapped$dxcc$pt_BR._(_root);
	@override late final _Translations$wrapped$map$pt_BR map = _Translations$wrapped$map$pt_BR._(_root);
	@override late final _Translations$wrapped$distance$pt_BR distance = _Translations$wrapped$distance$pt_BR._(_root);
	@override late final _Translations$wrapped$time$pt_BR time = _Translations$wrapped$time$pt_BR._(_root);
	@override late final _Translations$wrapped$endings$pt_BR endings = _Translations$wrapped$endings$pt_BR._(_root);
	@override late final _Translations$wrapped$support$pt_BR support = _Translations$wrapped$support$pt_BR._(_root);
	@override late final _Translations$wrapped$notice$pt_BR notice = _Translations$wrapped$notice$pt_BR._(_root);
	@override late final _Translations$wrapped$settingsRow$pt_BR settingsRow = _Translations$wrapped$settingsRow$pt_BR._(_root);
}

// Path: common.list
class _Translations$common$list$pt_BR extends Translations$common$list$pt {
	_Translations$common$list$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String pair({required Object first, required Object second}) => '${first} e ${second}';
	@override String more({required Object first, required Object rest}) => '${first}, ${rest}';
}

// Path: home.nav
class _Translations$home$nav$pt_BR extends Translations$home$nav$pt {
	_Translations$home$nav$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get operations => 'Operações';
	@override String get chase => 'Caça';
	@override String get logs => 'Logs';
	@override String get maps => 'Mapas';
	@override String get settings => 'Configurações';
}

// Path: home.panels
class _Translations$home$panels$pt_BR extends Translations$home$panels$pt {
	_Translations$home$panels$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get operations => 'Lista de Operações';
	@override String get operationsDescription => 'Suas operações, as mais recentes primeiro.';
	@override String get version => 'Versão Atual';
	@override String get versionDescription => 'A marca Ham2K, o nome deste app e qual build você está executando.';
}

// Path: home.logs
class _Translations$home$logs$pt_BR extends Translations$home$logs$pt {
	_Translations$home$logs$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Logs';
	@override String get titleFor => 'Logs de';
	@override String get emptyCallsigns => 'Nenhum QSO registrado ainda';
	@override String emptyQsos({required Object call}) => 'Nenhum QSO de ${call}';
	@override String get mapNoSelection => 'Selecione um QSO para vê-lo no mapa';
	@override String get searchHint => 'Pesquisar indicativo ou nome';
	@override String get noSearchMatches => 'Nenhum QSO corresponde à sua pesquisa';
	@override String get readFailed => 'Não foi possível ler este log';
	@override String get refreshFailed => 'Não foi possível atualizar este log, então ele aparece como estava na última leitura';
	@override String get exportStale => 'Não foi possível atualizar este log, e uma exportação deixaria de fora o que mudou desde então';
	@override late final _Translations$home$logs$unreadable$pt_BR unreadable = _Translations$home$logs$unreadable$pt_BR._(_root);
	@override String get titleAll => 'Todos os Logs';
	@override String get allCallsigns => 'Todos os indicativos';
	@override String get noOperation => 'Não faz parte de uma operação';
	@override String get unsavedTitle => 'Alterações não salvas';
	@override String get unsavedBody => 'Este QSO tem alterações que você não salvou.';
	@override String get pendingDeleteBody => 'Este QSO está marcado para exclusão.';
	@override String get editGone => 'Não salvo: esse QSO não está mais neste log.';
	@override String get discard => 'Descartar';
	@override late final _Translations$home$logs$sheet$pt_BR sheet = _Translations$home$logs$sheet$pt_BR._(_root);
	@override late final _Translations$home$logs$groupBy$pt_BR groupBy = _Translations$home$logs$groupBy$pt_BR._(_root);
	@override late final _Translations$home$logs$period$pt_BR period = _Translations$home$logs$period$pt_BR._(_root);
	@override late final _Translations$home$logs$periodTitle$pt_BR periodTitle = _Translations$home$logs$periodTitle$pt_BR._(_root);
	@override late final _Translations$home$logs$columns$pt_BR columns = _Translations$home$logs$columns$pt_BR._(_root);
	@override late final _Translations$home$logs$imports$pt_BR imports = _Translations$home$logs$imports$pt_BR._(_root);
	@override late final _Translations$home$logs$qsl$pt_BR qsl = _Translations$home$logs$qsl$pt_BR._(_root);
	@override late final _Translations$home$logs$panels$pt_BR panels = _Translations$home$logs$panels$pt_BR._(_root);
	@override late final _Translations$home$logs$import$pt_BR import = _Translations$home$logs$import$pt_BR._(_root);
	@override late final _Translations$home$logs$review$pt_BR review = _Translations$home$logs$review$pt_BR._(_root);
}

// Path: chase.station
class _Translations$chase$station$pt_BR extends Translations$chase$station$pt {
	_Translations$chase$station$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Estação de Caça';
	@override String get stationLabel => 'Estação: ';
	@override String get operatorLabel => 'Op: ';
	@override String get noLocation => 'Nenhuma localização';
}

// Path: chase.periodInline
class _Translations$chase$periodInline$pt_BR extends Translations$chase$periodInline$pt {
	_Translations$chase$periodInline$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get today => 'hoje';
	@override String get thisWeek => 'esta semana';
	@override String get last14Days => 'nos últimos 14 dias';
	@override String get thisMonth => 'este mês';
}

// Path: chase.periodStats
class _Translations$chase$periodStats$pt_BR extends Translations$chase$periodStats$pt {
	_Translations$chase$periodStats$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get today => 'Estatísticas de hoje';
	@override String get thisWeek => 'Estatísticas desta semana';
	@override String get last14Days => 'Estatísticas dos últimos 14 dias';
	@override String get thisMonth => 'Estatísticas deste mês';
}

// Path: chase.period
class _Translations$chase$period$pt_BR extends Translations$chase$period$pt {
	_Translations$chase$period$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get today => 'Hoje';
	@override String get thisWeek => 'Esta Semana';
	@override String get last14Days => 'Últimos 14 Dias';
	@override String get thisMonth => 'Este Mês';
}

// Path: chase.goals
class _Translations$chase$goals$pt_BR extends Translations$chase$goals$pt {
	_Translations$chase$goals$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Metas de Caça';
	@override String remove({required Object name}) => 'Parar de caçar ${name}';
	@override String get extensionsTitle => 'Mais programas de caça';
	@override String setSetting({required Object label}) => 'Definir ${label}';
	@override String settingTitle({required Object program, required Object label}) => '${program} ${label}';
	@override String invalidGrid({required Object grid}) => '${grid} não é um grid';
}

// Path: chase.panels
class _Translations$chase$panels$pt_BR extends Translations$chase$panels$pt {
	_Translations$chase$panels$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get logging => 'QSOs';
	@override String get loggingDescription => 'Controles de registro acima dos QSOs caçados no período.';
	@override String get info => 'Informações';
	@override String get infoDescription => 'O indicativo sendo registrado ou as estatísticas do período.';
	@override String get spots => 'Spots';
	@override String get spotsDescription => 'Estações spotadas no ar, prontas para caçar.';
	@override String get map => 'Mapa';
	@override String get mapDescription => 'Os QSOs do período e a estação sendo registrada.';
}

// Path: chase.claims
class _Translations$chase$claims$pt_BR extends Translations$chase$claims$pt {
	_Translations$chase$claims$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get checking => 'Verificando QSOs para a caça';
	@override String rebuilding({required Object program}) => 'Verificando o log para ${program}';
	@override String progress({required Object done, required Object total}) => '${done} de ${total} QSOs';
}

// Path: chase.notice
class _Translations$chase$notice$pt_BR extends Translations$chase$notice$pt {
	_Translations$chase$notice$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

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
class _Translations$chase$alerts$pt_BR extends Translations$chase$alerts$pt {
	_Translations$chase$alerts$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Alertas';
	@override String get newRef => 'Nova referência';
	@override String get newBand => 'Nova banda';
	@override String get newMode => 'Novo modo';
	@override String get unconfirmed => 'Não confirmado';
}

// Path: chase.imports
class _Translations$chase$imports$pt_BR extends Translations$chase$imports$pt {
	_Translations$chase$imports$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String importFrom({required Object label}) => 'Importar ${label}';
	@override String pickTitle({required Object file}) => 'Importar ${file} como';
	@override String done({required Object count, required Object program, required Object file}) => '${count} entradas do ${program} importadas de ${file}';
	@override String doneSkipped({required Object count, required Object program, required Object file, required Object skipped}) => '${count} entradas do ${program} importadas de ${file}; ${skipped} não puderam ser lidas e foram ignoradas';
	@override String nothing({required Object file, required Object program}) => '${file} não tem nada que o ${program} possa importar';
	@override String failed({required Object program, required Object file}) => 'O ${program} não conseguiu ler ${file}';
	@override String unreadable({required Object program, required Object skipped, required Object file}) => 'O ${program} não conseguiu ler nenhum dos ${skipped} registros em ${file}';
	@override String noProgram({required Object file}) => 'Nenhum programa de caça importa ${file}';
}

// Path: dialogs.lookupDespiteAssistance
class _Translations$dialogs$lookupDespiteAssistance$pt_BR extends Translations$dialogs$lookupDespiteAssistance$pt {
	_Translations$dialogs$lookupDespiteAssistance$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Consultar online?';
	@override String get body => 'A assistência está desabilitada para esta operação. Consultar todos os QSOs vai usar serviços online como o QRZ só desta vez.';
	@override String bodyRules({required Object rules}) => 'A assistência está desabilitada para esta operação para cumprir as regras de ${rules}. Consultar todos os QSOs vai usar serviços online como o QRZ só desta vez.';
	@override String get action => 'Consultar Online';
}

// Path: dialogs.callChange
class _Translations$dialogs$callChange$pt_BR extends Translations$dialogs$callChange$pt {
	_Translations$dialogs$callChange$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String invalidCallsign({required Object call}) => 'Indicativo inválido: ${call}';
	@override String invalidCallsigns({required Object calls}) => 'Indicativos inválidos: ${calls}';
	@override String operatorSoFar({required Object previous, required Object typed}) => '${previous} operou até agora. ${typed} será registrado para os novos contatos.';
	@override String operatorNoneSoFar({required Object typed}) => 'Nenhum operador registrado até agora. ${typed} será registrado para os novos contatos.';
	@override String operatorSeveral({required Object calls, required Object typed}) => 'Esta operação já tem contatos feitos por ${calls}. ${typed} só será registrado para os novos.';
	@override String operatorRestamp({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Registrar também ${typed} como operador do contato já registrado',
		other: 'Registrar também ${typed} como operador de todos os ${count} contatos já registrados',
	);
	@override String get operatorSeveralStations => 'Ao usar várias estações no ar, não há suporte para operadores separados';
	@override String get contactsUnreadable => 'Não foi possível ler os contatos desta operação, então mudar um indicativo aqui não vai oferecer a atualização deles';
	@override String restampFailed({required Object error}) => 'Não foi possível atualizar os contatos já registrados, então nenhuma alteração foi feita: ${error}';
	@override String restampShortfall({required Object written, required Object planned}) => '${written} de ${planned} contatos foram atualizados — o restante não está mais nesta operação';
}

// Path: operation.tabs
class _Translations$operation$tabs$pt_BR extends Translations$operation$tabs$pt {
	_Translations$operation$tabs$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String qsos({required Object count}) => '${count} QSOs';
	@override String get info => 'INFO';
	@override String get spots => 'SPOTS';
	@override String get map => 'MAPA';
	@override String get qsosPlain => 'QSOs';
	@override String get clock => 'Relógio';
	@override String get weather => 'Clima';
	@override String get website => 'Site';
	@override String get remoteScreen => 'Tela Remota';
	@override String get solar => 'Solar';
	@override String get radio => 'Rádio';
	@override String get summaries => 'Resumos da Operação';
}

// Path: operation.positions
class _Translations$operation$positions$pt_BR extends Translations$operation$positions$pt {
	_Translations$operation$positions$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get nobodyYet => 'Nenhuma outra posição de operação está compartilhando esta operação ainda.';
	@override String positionLabel({required Object number}) => 'Pos: ${number}';
	@override String operatorLabel({required Object call}) => 'Op: ${call}';
	@override String get unnamedPosition => 'Outra posição';
	@override String get thisDevice => 'Nossa posição de operação';
	@override String get nameIn => ' em ';
	@override String get panelTitle => 'Posições';
	@override String get panelDescription => 'O que cada posição de operação que compartilha esta operação está registrando agora.';
}

// Path: operation.lifecycle
class _Translations$operation$lifecycle$pt_BR extends Translations$operation$lifecycle$pt {
	_Translations$operation$lifecycle$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get paused => 'Pausada';
	@override String pausedFor({required Object time}) => 'Pausada há ${time}';
	@override String get completed => 'Operação Concluída';
	@override String get start => 'Marcar o início';
	@override String get pause => 'Pausar';
	@override String get continueOperation => 'Continuar';
	@override String get restart => 'Reiniciar';
	@override String get exports => 'Exportações';
	@override String get end => 'Finalizar operação';
	@override String get moveFailed => 'Não foi possível mudar o estado da operação';
	@override String get started => 'Iniciada';
	@override String get restarted => 'Reiniciada';
	@override String restartedAfter({required Object name, required Object time}) => '${name} após ${time}';
	@override String get finished => 'Finalizada';
	@override String finishedWith({required Object name, required Object qsos, required Object time}) => '${name}, com ${qsos} em ${time}';
	@override String lastExportAgo({required Object time}) => 'Última exportação\n${time}';
	@override String lastExportOn({required Object date}) => 'Última exportação em\n${date}';
	@override String get justNow => 'agora mesmo';
	@override String minutesAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} minuto atrás',
		other: '${count} minutos atrás',
	);
	@override String hoursAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} hora atrás',
		other: '${count} horas atrás',
	);
}

// Path: operation.menu
class _Translations$operation$menu$pt_BR extends Translations$operation$menu$pt {
	_Translations$operation$menu$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get showRstFields => 'Mostrar campos RST';
	@override String get showStateField => 'Mostrar campo de Estado';
	@override String get showGridField => 'Mostrar campo de Grid';
	@override String get showOptionalFields => 'Mostrar campos de registro opcionais';
	@override String get includeOurExchange => 'Incluir nosso reporte nos campos de registro';
	@override String get showDeletedQsos => 'Mostrar QSOs excluídos';
	@override String get showDeletedOps => 'Mostrar operações excluídas';
	@override String get showQsoNumbers => 'Mostrar Números dos QSOs';
	@override String get lookupAllQsos => 'Buscar todos os QSOs';
	@override String get loggingSettingsTitle => 'Configurações de Registro';
	@override String get actionsSection => 'Ações';
}

// Path: operation.layout
class _Translations$operation$layout$pt_BR extends Translations$operation$layout$pt {
	_Translations$operation$layout$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Adicionar um Painel';
	@override String get availableSection => 'Painéis disponíveis';
	@override String panelSettings({required Object panel}) => 'Configurações de ${panel}';
	@override String get panelSettingsAction => 'Configurações do Painel';
	@override String get panelImportFile => 'Importar de Arquivo…';
	@override String get panelExportFile => 'Exportar para Arquivo…';
	@override String panelFileSaved({required Object location}) => 'Salvo em ${location}';
	@override String panelFileFailed({required Object error}) => 'Não foi possível salvar o arquivo: ${error}';
	@override String panelFileUnreadable({required Object error}) => 'Não foi possível ler esse arquivo: ${error}';
	@override String panelImportFailed({required Object panel}) => '${panel} não pôde aceitar esse arquivo';
	@override String panelMenuFailed({required Object panel, required Object entry}) => '${panel} não pôde executar ${entry}';
	@override String panelSettingsFailed({required Object panel}) => '${panel} não pôde manter suas configurações';
	@override String get viewName => 'Visualização da Operação';
	@override String get viewOptions => 'Opções de layout da visualização';
	@override String get viewTitleBuiltIn => 'Esta visualização é integrada ao app, assim como o nome dela';
	@override String get resetOptions => 'Restaurar Padrões';
	@override String get removePane => 'Remover';
	@override String resetPaneConfirm({required Object panel}) => 'Restaurar ${panel} aos padrões?';
	@override String get resetPaneConfirmBody => 'O título, o cabeçalho e o tamanho voltam aos padrões. O resto do layout fica como está.';
	@override String get resetViewConfirm => 'Restaurar esta visualização ao layout padrão?';
	@override String get resetViewConfirmBody => 'Os painéis voltam à disposição padrão, e as opções da visualização e de cada painel voltam aos padrões.';
	@override String paneOptionsTitle({required Object panel}) => 'Configurações de Layout de ${panel}';
	@override String get paneTitle => 'Título';
	@override String get paneShowHeader => 'Mostrar cabeçalho';
	@override String get paneShowHeaderTabset => 'Sempre mostrado enquanto este painel compartilha um grupo — é pelo cabeçalho que se chega aos outros';
	@override String get paneInherit => 'Igual ao app';
	@override String get searchHint => 'Pesquisar painéis';
	@override String get noPanelsMatch => 'Nenhum painel corresponde à sua pesquisa.';
	@override String get nothingToAdd => 'Esta visualização já tem todos os painéis possíveis';
	@override String addPanel({required Object panel}) => 'Adicionar ${panel}';
	@override String showPreview({required Object panel}) => 'Pré-visualizar ${panel}';
	@override String missingExtension({required Object name}) => 'Falta a extensão "${name}"';
	@override String get missingExtensionEnable => 'Habilitar';
	@override String get missingExtensionInstall => 'Instalar…';
	@override String get missingExtensionWontRun => 'Esta versão não pode ser executada. Atualize-a em Configurações › Extensões.';
	@override String get missingExtensionUnavailable => 'Não disponível neste app';
	@override String get missingExtensionNotInCatalog => 'Não está no catálogo';
	@override String get missingExtensionCatalogUnreachable => 'Não foi possível acessar o catálogo. Tente novamente';
	@override String get missingExtensionFailed => 'Isso não funcionou. Tente novamente';
	@override String get previewUnavailable => 'Não foi possível mostrar a imagem de pré-visualização deste painel.';
	@override String get nestedPaneTitle => 'Mais';
	@override late final _Translations$operation$layout$layouts$pt_BR layouts = _Translations$operation$layout$layouts$pt_BR._(_root);
	@override String get editLayout => 'Editar Layout';
	@override String get editingLayout => 'Editando Layout';
	@override String get editingLayoutShort => 'Editando';
	@override String get revertLayout => 'Descartar alterações do layout';
	@override String get done => 'Concluído';
	@override String get layoutUnreadableTitle => 'Não foi possível ler o layout';
	@override String get layoutUnreadableBody => 'Não foi possível ler seu layout salvo, então a disposição padrão está sendo mostrada no lugar. Ela não será salva por cima do original até você escolher mantê-la.';
	@override String get layoutUnreadableAction => 'Usar este layout';
	@override String panelRenderFailed({required Object panel}) => 'Não foi possível exibir ${panel}';
	@override String panelOverCharacters({required Object panel, required Object max}) => 'Não foi possível exibir ${panel}: ele enviou mais de ${max} caracteres';
	@override String panelOverElements({required Object panel, required Object max}) => 'Não foi possível exibir ${panel}: a arte dele tem mais de ${max} elementos';
	@override String panelOverDepth({required Object panel, required Object max}) => 'Não foi possível exibir ${panel}: a arte dele tem mais de ${max} níveis de aninhamento';
	@override String panelNotArtwork({required Object panel}) => 'Não foi possível exibir ${panel}: a arte dele não é autocontida';
	@override String panelOverLayers({required Object panel, required Object max}) => 'Não foi possível exibir ${panel}: a cena dele tem mais de ${max} camadas';
	@override String panelOverControls({required Object panel, required Object max}) => 'Não foi possível exibir ${panel}: a cena dele tem mais de ${max} controles';
	@override String panelOverItems({required Object panel, required Object max}) => 'Não foi possível exibir ${panel}: parte da cena dele tem mais de ${max} entradas';
	@override String panelOverStringLength({required Object panel, required Object max}) => 'Não foi possível exibir ${panel}: um texto da cena tem mais de ${max} caracteres';
	@override String panelOverLayoutDepth({required Object panel, required Object max}) => 'Não foi possível exibir ${panel}: o layout dele tem mais de ${max} níveis de aninhamento';
	@override String get panelRenderRetry => 'Tentar novamente';
	@override String get panelActionFailed => 'Essa ação do painel falhou. Tente novamente.';
	@override late final _Translations$operation$layout$panels$pt_BR panels = _Translations$operation$layout$panels$pt_BR._(_root);
	@override String get htmlPanelUnsupported => 'Este painel precisa de uma web view, que esta plataforma não oferece';
	@override String get htmlPanelUnsupportedOnWeb => 'Este painel precisa de um sandbox que a versão web não oferece';
}

// Path: operation.export
class _Translations$operation$export$pt_BR extends Translations$operation$export$pt {
	_Translations$operation$export$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Exportações da Operação';
	@override String titleWithCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Exportações da Operação: ${n} QSO',
		other: 'Exportações da Operação: ${n} QSOs',
	);
	@override String get logTitle => 'Exportações do Log';
	@override String get chaseTitle => 'Exportações de Caça';
	@override String get filesTitle => 'Exportações de Arquivos';
	@override String get cloudSync => 'Sincronização na Nuvem Ham2K';
	@override String get syncNow => 'Sincronizar Agora';
	@override String get syncOff => 'A sincronização está desligada';
	@override String syncFailed({required Object error}) => 'Falha na sincronização: ${error}';
	@override String get syncNotRun => 'A sincronização não foi executada. Verifique a Sincronização na Nuvem Ham2K nas Configurações.';
	@override String get syncedOperation => 'A operação está sincronizada';
	@override String get unsyncedOperation => 'A operação tem alterações não sincronizadas';
	@override String qsosInOperation({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} QSO nesta operação',
		other: '${n} QSOs nesta operação',
	);
	@override String qsosToExport({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} QSO para exportar',
		other: '${n} QSOs para exportar',
	);
	@override String get progressTitle => 'Exportando';
	@override String progressCount({required num count, required Object done, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${done} de ${n} QSO',
		other: '${done} de ${n} QSOs',
	);
	@override String qsosSynced({required Object total}) => 'Todos os ${total} QSOs estão sincronizados';
	@override String qsosPending({required Object pending, required Object total}) => '${pending} de ${total} QSOs com sincronização pendente';
	@override String eventsSynced({required Object total}) => '${total} marcadores de evento sincronizados';
	@override String eventsPending({required Object pending, required Object total}) => '${pending} de ${total} marcadores de evento pendentes';
	@override String get loading => 'Carregando opções de exportação…';
	@override String get noOptions => 'Nenhum formato de exportação disponível (o ambiente de execução das extensões ainda está iniciando?)';
	@override String get nothingLogged => 'Nada para exportar ainda — esta operação não tem QSOs.';
	@override String get share => 'Compartilhar';
	@override String saveFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Salvar ${n} arquivo',
		other: 'Salvar ${n} arquivos',
	);
	@override String shareFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Compartilhar ${n} arquivo',
		other: 'Compartilhar ${n} arquivos',
	);
	@override String exportFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Exportar ${n} arquivo',
		other: 'Exportar ${n} arquivos',
	);
	@override String downloadFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Baixar ${n} arquivo',
		other: 'Baixar ${n} arquivos',
	);
	@override String saveCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Salvar ${n} arquivo combinado',
		other: 'Salvar ${n} arquivos combinados',
	);
	@override String saveAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Salvar ${n} arquivo',
		other: 'Salvar todos os ${n} arquivos',
	);
	@override String shareCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Compartilhar ${n} arquivo combinado',
		other: 'Compartilhar ${n} arquivos combinados',
	);
	@override String shareAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Compartilhar ${n} arquivo',
		other: 'Compartilhar todos os ${n} arquivos',
	);
	@override String exportCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Exportar ${n} arquivo combinado',
		other: 'Exportar ${n} arquivos combinados',
	);
	@override String exportAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Exportar ${n} arquivo',
		other: 'Exportar todos os ${n} arquivos',
	);
	@override String downloadCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Baixar ${n} arquivo combinado',
		other: 'Baixar ${n} arquivos combinados',
	);
	@override String downloadAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Baixar ${n} arquivo',
		other: 'Baixar todos os ${n} arquivos',
	);
	@override String saveOne({required Object name}) => 'Salvar ${name}';
	@override String shareOne({required Object name}) => 'Compartilhar ${name}';
	@override String exportOne({required Object name}) => 'Exportar ${name}';
	@override String downloadOne({required Object name}) => 'Baixar ${name}';
	@override String stashFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Armazenar ${n} arquivo',
		other: 'Armazenar ${n} arquivos',
	);
	@override String stashCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Armazenar ${n} arquivo combinado',
		other: 'Armazenar ${n} arquivos combinados',
	);
	@override String stashAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Armazenar ${n} arquivo',
		other: 'Armazenar todos os ${n} arquivos',
	);
	@override String get settingsButton => 'Configurações de exportação';
	@override String get settingsTitle => 'Configurações de Exportação';
	@override late final _Translations$operation$export$compactFileNames$pt_BR compactFileNames = _Translations$operation$export$compactFileNames$pt_BR._(_root);
	@override late final _Translations$operation$export$includePrivateData$pt_BR includePrivateData = _Translations$operation$export$includePrivateData$pt_BR._(_root);
	@override String get resultTitle => 'Exportação concluída';
	@override String get resultFailedTitle => 'Falha na exportação';
	@override String get resultPartialTitle => 'Exportação incompleta';
	@override String get replaceTitle => 'Substituir arquivos existentes?';
	@override String replace({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${names} já está nesta pasta. Substituí-lo?',
		other: '${count} destes arquivos já estão nesta pasta: ${names}. Substituí-los?',
	);
	@override String get replaceConfirm => 'Substituir';
	@override String notGenerated({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Não foi possível criar este arquivo:',
		other: 'Não foi possível criar estes arquivos:',
	);
	@override String saveSuccess({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} arquivo exportado para ${path}',
		other: '${n} arquivos exportados para ${path}',
	);
	@override String saveSuccessNamed({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} arquivo exportado: ${path}',
		other: '${n} arquivos exportados: ${path}',
	);
	@override String shareSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} arquivo compartilhado',
		other: '${n} arquivos compartilhados',
	);
	@override String downloadSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} arquivo baixado',
		other: '${n} arquivos baixados',
	);
	@override String exportFailed({required Object error}) => 'Falha na exportação: ${error}';
	@override late final _Translations$operation$export$stash$pt_BR stash = _Translations$operation$export$stash$pt_BR._(_root);
	@override late final _Translations$operation$export$push$pt_BR push = _Translations$operation$export$push$pt_BR._(_root);
}

// Path: operation.spots
class _Translations$operation$spots$pt_BR extends Translations$operation$spots$pt {
	_Translations$operation$spots$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get empty => 'Nenhum spot corresponde aos seus filtros';
	@override String get disabledNoLocal => 'Spots desabilitados para esta operação, nenhuma entrada manual';
	@override String get disabledLocalOff => 'Spots desabilitados para esta operação, habilite Spots Locais em Configurações › Spotting';
	@override String error({required Object error}) => 'Falha ao carregar spots: ${error}';
	@override String get unknownBand => 'Outra';
	@override String get auto => 'Automático';
	@override String autoValue({required Object value}) => 'Automático (Atual ${value})';
	@override String valueAuto({required Object value}) => '${value} (Auto)';
	@override String get any => 'Qualquer';
	@override String get allBands => 'Todas as Bandas';
	@override String get allModes => 'Todos os Modos';
	@override String get phoneAndCw => 'Fonia e CW';
	@override String spotsCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} spot',
		other: '${count} spots',
	);
	@override String spotsCountFiltered({required Object count, required Object total}) => 'Mostrando ${count} de ${total} spots';
	@override String pendingUpdates({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Atualize para ver ${count} novidade',
		other: 'Atualize para ver ${count} novidades',
	);
	@override String ageMinutes({required Object minutes}) => '${minutes} minutos';
	@override String get callsOfNote => 'Indicativos com Notas';
	@override String get yourSpots => 'Seus Spots';
	@override String get picks => 'Escolhas dos Assistentes';
	@override String hiddenByAssistants({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} spot oculto por ${names}',
		other: '${count} spots ocultos por ${names}',
	);
	@override String get showHidden => 'Mostrar';
	@override String get hideHidden => 'Ocultar';
	@override String get allSpots => 'Todos os Spots';
	@override late final _Translations$operation$spots$continents$pt_BR continents = _Translations$operation$spots$continents$pt_BR._(_root);
	@override late final _Translations$operation$spots$filters$pt_BR filters = _Translations$operation$spots$filters$pt_BR._(_root);
	@override String get unavailableTitle => 'Spots indisponíveis';
	@override String unavailableText({required Object sources}) => 'Nenhuma resposta de ${sources}.';
	@override String get failedTitle => 'Erro na origem de spots';
	@override String failedText({required Object sources}) => 'Erro retornado por ${sources}.';
	@override String get slideLogIt => 'Registrar';
	@override String get slideIgnore => 'Ignorar';
	@override String get slideRestore => 'Restaurar';
	@override late final _Translations$operation$spots$logConflict$pt_BR logConflict = _Translations$operation$spots$logConflict$pt_BR._(_root);
}

// Path: operation.import
class _Translations$operation$import$pt_BR extends Translations$operation$import$pt {
	_Translations$operation$import$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get integrationsTitle => 'Integrações';
	@override String integrationSettingsButton({required Object title}) => 'Configurações de ${title}';
	@override String get manageIntegrationExtensions => 'Gerenciar suas extensões de Integração…';
	@override String get importAdifAction => 'Importar QSOs de ADIF';
	@override String get protocolStatusReceiving => 'Recebendo dados';
	@override String get protocolStatusNoData => 'Nenhum dado recebido recentemente';
	@override String protocolBindError({required Object error}) => 'Não foi possível começar a escutar: ${error}';
	@override String get protocolPortShared => 'Porta em uso por outro app';
	@override String captureFailed({required Object error}) => 'Não foi possível salvar os QSOs recebidos; tentando novamente: ${error}';
	@override String listenFor({required Object program}) => 'Escutar ${program}';
	@override String listenerOffer({required Object program}) => 'Instale a extensão dele para capturar os QSOs que o ${program} registra';
	@override String get heardSectionTitle => 'Escutando QSOs';
	@override String get senderThisComputer => 'Este computador';
	@override String get senderNetwork => 'A rede';
	@override String get senderNothingHeard => 'Nada ainda';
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
		one: '${count} QSO aguardando',
		other: '${count} QSOs aguardando',
	);
	@override String get senderAddToOperation => 'Adicionar à operação';
	@override String get senderAddToChasing => 'Adicionar à Caça';
	@override String get senderStopAdding => 'Parar de adicionar';
	@override String stationMismatch({required Object call}) => 'Registrado como ${call}, não como a estação desta operação';
	@override String stationMismatchChasing({required Object call}) => 'Registrado como ${call}, não como a estação de caça';
	@override String get discardAction => 'Descartar';
	@override String waitingStatus({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} novo QSO de ${programs}',
		other: '${count} novos QSOs de ${programs}',
	);
	@override String get gapDialogTitle => 'Incluir capturas anteriores?';
	@override String gapDialogBody({required Object count}) => 'Outros ${count} QSOs foram capturados mais cedo, antes de uma lacuna nos dados. Incluí-los também?';
	@override String get gapDialogRecentOnly => 'Só os recentes';
	@override String gapDialogIncludeAll({required Object count}) => 'Incluir todos os ${count}';
}

// Path: map.outlineIssue
class _Translations$map$outlineIssue$pt_BR extends Translations$map$outlineIssue$pt {
	_Translations$map$outlineIssue$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get link => 'Problemas?';
	@override String get title => 'Relatar um problema no contorno';
	@override String get reference => 'Qual contorno';
	@override String get severity => 'Qual a gravidade?';
	@override String get minor => 'Detalhe pequeno';
	@override String get major => 'Problema grave';
	@override String get explanation => 'O que está errado?';
	@override String get explanationHint => 'O que o contorno erra, e onde';
	@override String get send => 'Enviar';
	@override String get sending => 'Enviando seu relato — obrigado';
	@override String get copy => 'Copiar relato';
	@override String get notSent => 'Não foi possível enviar o relato';
	@override String get copied => 'Relato copiado';
	@override String get notCopied => 'Não foi possível copiar o relato';
}

// Path: map.postcard
class _Translations$map$postcard$pt_BR extends Translations$map$postcard$pt {
	_Translations$map$postcard$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get button => 'Cartão-Postal da Operação';
	@override String title({required Object title}) => 'Cartão-postal de ${title}';
	@override String get portrait => 'Retrato';
	@override String get landscape => 'Paisagem';
	@override String get square => 'Quadrado';
	@override String get save => 'Salvar…';
	@override String get download => 'Baixar';
	@override String get share => 'Compartilhar';
	@override String get copy => 'Copiar';
	@override String get copied => 'Copiado para a área de transferência';
	@override String saved({required Object path}) => 'Salvo em ${path}';
	@override String downloaded({required Object name}) => '${name} baixado';
	@override String savedMany({required Object count, required Object path}) => '${count} imagens salvas em ${path}';
	@override String savedFiles({required Object names}) => '${names} salvos';
	@override String savePartial({required Object error, required Object names}) => '${error} — ${names} já tinham sido salvos';
	@override String savePartialFirst({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${error} — a primeira página já tinha sido salva',
		other: '${error} — as primeiras ${count} páginas já tinham sido salvas',
	);
	@override String get saveToPhotos => 'Salvar em Fotos';
	@override String get saveToGallery => 'Salvar na Galeria';
	@override String get saveToFiles => 'Salvar em Arquivos…';
	@override String get savedToPhotos => 'Salvo em Fotos';
	@override String savedManyToPhotos({required Object count}) => '${count} imagens salvas em Fotos';
	@override String get savedToGallery => 'Salvo na galeria';
	@override String savedManyToGallery({required Object count}) => '${count} imagens salvas na galeria';
	@override String get photosDenied => 'O acesso a Fotos está desligado para este app — permita Adicionar Apenas Fotos nos Ajustes';
	@override String get photosRestricted => 'Adicionar a Fotos está restrito neste dispositivo, pelo Tempo de Uso ou por um perfil do dispositivo';
	@override String downloadedMany({required Object count}) => 'Baixando ${count} imagens — permita se o navegador pedir';
	@override String get mapLeftOut => 'O mapa não carregou, então ficou de fora';
	@override String withMapLeftOut({required Object outcome}) => '${outcome} — o mapa não carregou, então ficou de fora';
	@override String continued({required Object title}) => '${title} (continuação)';
	@override String get previousPage => 'Página anterior';
	@override String get nextPage => 'Próxima página';
	@override String pageOf({required Object page, required Object count}) => 'Página ${page} de ${count}';
	@override String bandQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} Q',
		other: '${count} Qs',
	);
	@override String get options => 'Opções do Cartão-Postal';
	@override String get bandLegend => 'Mostrar legenda de bandas';
	@override String get grayline => 'Mostrar grayline';
	@override String get sectionsAndOrder => 'Seções e Ordem do Resumo';
	@override String get sectionDays => 'Cada dia';
	@override String get reset => 'Redefinir';
	@override String failed({required Object error}) => 'Não foi possível criar o cartão-postal: ${error}';
	@override String get mapNotReady => 'O mapa não terminou de carregar. Verifique a conexão e tente novamente.';
	@override String saveFailed({required Object error}) => 'Não foi possível salvar o cartão-postal: ${error}';
	@override String get copyFailed => 'A área de transferência não aceitou a imagem. Tente novamente.';
	@override String get shareFailed => 'Não foi possível compartilhar o cartão-postal. Tente novamente.';
	@override String get fileName => 'cartao-postal';
}

// Path: activitiesView.gpsOrReference
class _Translations$activitiesView$gpsOrReference$pt_BR extends Translations$activitiesView$gpsOrReference$pt {
	_Translations$activitiesView$gpsOrReference$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Qual localização devemos usar?';
	@override String body({required Object distance, required Object ref}) => 'Sua localização GPS está a ${distance} de ${ref}';
	@override String refBody({required Object ref, required Object distance, required Object other}) => '${ref} está a ${distance} de ${other}';
	@override String get gps => 'Localização GPS';
	@override String get currentGps => 'Localização GPS atual';
	@override String get liveGps => 'Localização GPS em tempo real';
	@override String liveGpsNow({required Object grid}) => '${grid} agora — atualizado a cada 5 minutos';
	@override String get liveGpsFailed => 'Não foi possível mudar a localização GPS em tempo real';
}

// Path: loggingControls.info
class _Translations$loggingControls$info$pt_BR extends Translations$loggingControls$info$pt {
	_Translations$loggingControls$info$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get noQsos => 'Nenhum QSO ainda… vamos para o ar!';
	@override String get qsoCountOne => '1 QSO';
	@override String qsoCountOther({required Object count}) => '${count} QSOs';
	@override String qsosInTime({required Object count, required Object time}) => '${count} em ${time}';
	@override String ratePerHour({required Object rate}) => '${rate} QSO/h';
	@override String rateWithSplit({required Object rate, required Object paused, required Object active}) => '${rate} (${paused} em pausa, ${active} em atividade)';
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
	@override String get noticeDupe => 'Dupe!';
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
	@override String get noticeInvalidCategory => 'Contato Não Válido';
	@override String get noticeOverTime => 'Tempo Esgotado';
	@override String get noticeWorkedBefore => 'Já Trabalhado';
	@override String get noticeNewPark => 'Novo Parque';
	@override String get noticeNewSection => 'Nova Seção';
	@override String get noticeBonusStation => 'Estação Bônus!';
	@override String get noticeMissingExchange => 'Sem Reporte';
	@override String get noticeInvalidExchange => 'Reporte Inválido';
	@override String get noticeUnknownEvent => 'Evento Desconhecido';
	@override String get noticeIncompleteCall => 'Indicativo Incompleto — Não Pontuado';
	@override String get noticeOurGrid => 'Defina Nosso Grid';
	@override String get noticeRareCounty => 'Condado Raro!';
	@override String get noticeOurLocation => 'Defina Nosso Condado';
	@override String get noticeShortGrid => 'Grid Muito Curto';
}

// Path: qsoList.find
class _Translations$qsoList$find$pt_BR extends Translations$qsoList$find$pt {
	_Translations$qsoList$find$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String menuItem({required Object shortcut}) => 'Localizar no Log (${shortcut})';
	@override String get menuItemNoShortcut => 'Localizar no Log';
	@override String get hint => 'Número do QSO ou indicativo';
	@override String get noMatches => 'Nenhuma correspondência';
	@override String get noOperationQsos => 'Nenhum QSO nesta operação';
	@override String get noPeriodQsos => 'Nenhum QSO neste período';
	@override String get outsideQsosOne => '1 QSO fora desta operação';
	@override String outsideQsosOther({required Object count}) => '${count} QSOs fora desta operação';
	@override String get pastQsosOne => '1 QSO anterior';
	@override String pastQsosOther({required Object count}) => '${count} QSOs anteriores';
}

// Path: callInfo.history
class _Translations$callInfo$history$pt_BR extends Translations$callInfo$history$pt {
	_Translations$callInfo$history$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String last7days({required Object n}) => '${n} nos últimos 7 dias';
	@override String today({required Object n}) => '${n} hoje';
	@override String qsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} QSO',
		other: '${n} QSOs',
	);
}

// Path: settings.theme
class _Translations$settings$theme$pt_BR extends Translations$settings$theme$pt {
	_Translations$settings$theme$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Modo do Tema';
	@override String get system => 'Seguir as configurações do sistema';
	@override String get light => 'Claro';
	@override String get dark => 'Escuro';
}

// Path: settings.themeDescription
class _Translations$settings$themeDescription$pt_BR extends Translations$settings$themeDescription$pt {
	_Translations$settings$themeDescription$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get system => 'Seguindo as configurações do sistema';
	@override String get light => 'Sempre no Modo Claro';
	@override String get dark => 'Sempre no Modo Escuro';
}

// Path: settings.fontScaleOpts
class _Translations$settings$fontScaleOpts$pt_BR extends Translations$settings$fontScaleOpts$pt {
	_Translations$settings$fontScaleOpts$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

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
class _Translations$settings$keepDeviceAwake$pt_BR extends Translations$settings$keepDeviceAwake$pt {
	_Translations$settings$keepDeviceAwake$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Manter Dispositivo Ativo';
	@override String get descriptionOn => 'Mantendo o dispositivo ativo enquanto você está na visualização de registro ou há uma sincronização em andamento';
	@override String get descriptionOff => 'Entrando em repouso normalmente';
}

// Path: settings.layoutDensityOpts
class _Translations$settings$layoutDensityOpts$pt_BR extends Translations$settings$layoutDensityOpts$pt {
	_Translations$settings$layoutDensityOpts$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get auto => 'Automática';
	@override String get densest => 'Mais densa';
	@override String get dense => 'Densa';
	@override String get normal => 'Normal';
	@override String get sparse => 'Espaçada';
	@override String get sparsest => 'Mais espaçada';
}

// Path: settings.distanceUnitsOpts
class _Translations$settings$distanceUnitsOpts$pt_BR extends Translations$settings$distanceUnitsOpts$pt {
	_Translations$settings$distanceUnitsOpts$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get kilometers => 'Quilômetros';
	@override String get miles => 'Milhas';
}

// Path: settings.logging
class _Translations$settings$logging$pt_BR extends Translations$settings$logging$pt {
	_Translations$settings$logging$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Registro';
	@override late final _Translations$settings$logging$leftieMode$pt_BR leftieMode = _Translations$settings$logging$leftieMode$pt_BR._(_root);
	@override late final _Translations$settings$logging$countryFlags$pt_BR countryFlags = _Translations$settings$logging$countryFlags$pt_BR._(_root);
	@override late final _Translations$settings$logging$countryFlagsDescription$pt_BR countryFlagsDescription = _Translations$settings$logging$countryFlagsDescription$pt_BR._(_root);
	@override late final _Translations$settings$logging$suggestDefaultOperator$pt_BR suggestDefaultOperator = _Translations$settings$logging$suggestDefaultOperator$pt_BR._(_root);
	@override late final _Translations$settings$logging$showBearing$pt_BR showBearing = _Translations$settings$logging$showBearing$pt_BR._(_root);
	@override late final _Translations$settings$logging$showReverseBearing$pt_BR showReverseBearing = _Translations$settings$logging$showReverseBearing$pt_BR._(_root);
	@override late final _Translations$settings$logging$swapLoggingFields$pt_BR swapLoggingFields = _Translations$settings$logging$swapLoggingFields$pt_BR._(_root);
	@override late final _Translations$settings$logging$swapLoggingFieldsDescription$pt_BR swapLoggingFieldsDescription = _Translations$settings$logging$swapLoggingFieldsDescription$pt_BR._(_root);
	@override late final _Translations$settings$logging$trackOpStyle$pt_BR trackOpStyle = _Translations$settings$logging$trackOpStyle$pt_BR._(_root);
	@override late final _Translations$settings$logging$trackOpStyleDescription$pt_BR trackOpStyleDescription = _Translations$settings$logging$trackOpStyleDescription$pt_BR._(_root);
	@override late final _Translations$settings$logging$alwaysShowStyle$pt_BR alwaysShowStyle = _Translations$settings$logging$alwaysShowStyle$pt_BR._(_root);
	@override late final _Translations$settings$logging$autoAdvanceFields$pt_BR autoAdvanceFields = _Translations$settings$logging$autoAdvanceFields$pt_BR._(_root);
	@override late final _Translations$settings$logging$defaultReport$pt_BR defaultReport = _Translations$settings$logging$defaultReport$pt_BR._(_root);
	@override late final _Translations$settings$logging$defaultReportCW$pt_BR defaultReportCW = _Translations$settings$logging$defaultReportCW$pt_BR._(_root);
	@override String invalidReport({required Object example}) => 'Reporte incompleto: informe um em dígitos, como ${example}';
	@override late final _Translations$settings$logging$defaultReportFT8$pt_BR defaultReportFT8 = _Translations$settings$logging$defaultReportFT8$pt_BR._(_root);
	@override late final _Translations$settings$logging$numbersRow$pt_BR numbersRow = _Translations$settings$logging$numbersRow$pt_BR._(_root);
	@override late final _Translations$settings$logging$numbersRowExtra$pt_BR numbersRowExtra = _Translations$settings$logging$numbersRowExtra$pt_BR._(_root);
	@override late final _Translations$settings$logging$numbersRowVibrate$pt_BR numbersRowVibrate = _Translations$settings$logging$numbersRowVibrate$pt_BR._(_root);
	@override String get bands => 'Bandas Preferidas';
	@override String get modes => 'Modos Preferidos';
}

// Path: settings.catServer
class _Translations$settings$catServer$pt_BR extends Translations$settings$catServer$pt {
	_Translations$settings$catServer$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Servidor CAT';
	@override String get description => 'Permite que outros apps (WSJT-X, programas de registro, etc.) controlem o rádio através do Ham2K Power Logger.';
	@override String get protocol => 'Protocolo';
	@override late final _Translations$settings$catServer$protocolOpts$pt_BR protocolOpts = _Translations$settings$catServer$protocolOpts$pt_BR._(_root);
	@override String get port => 'Porta';
	@override String get openAccess => 'Acesso aberto';
	@override String get openAccessOn => 'Qualquer computador na rede local pode se conectar.';
	@override String get openAccessOff => 'Apenas apps neste computador podem se conectar.';
	@override String get allowTransmit => 'Permitir que apps transmitam';
	@override String allowTransmitOn({required Object minutes}) => 'Os apps podem acionar o PTT do rádio, por até ${minutes} minutos de cada vez.';
	@override String allowTransmitOnNetwork({required Object minutes}) => 'Apps em qualquer computador da rede local podem acionar o PTT do rádio, por até ${minutes} minutos de cada vez.';
	@override String get allowTransmitOff => 'Os apps não podem acionar o PTT do rádio. Use VOX ou a configuração de PTT própria deles.';
	@override String get allowTransmitUnsupported => 'O PTT do rádio do VFO Principal não pode ser acionado pelo Ham2K Power Logger, então os apps não podem transmitir por ele.';
	@override String get off => 'Desligado.';
	@override String starting({required Object protocol}) => '${protocol}, iniciando…';
	@override String listening({required Object protocol, required Object port, required Object clients}) => '${protocol} na porta ${port}. Clientes conectados: ${clients}.';
	@override String listeningNoRadio({required Object protocol, required Object port}) => '${protocol} na porta ${port}, mas nenhum rádio do VFO Principal está conectado.';
	@override String failed({required Object protocol, required Object port, required Object error}) => '${protocol} não consegue escutar na porta ${port}: ${error}';
	@override String portInUse({required Object protocol, required Object port}) => '${protocol} não consegue escutar na porta ${port}: outro programa a está usando, muitas vezes o próprio ${protocol}. Feche esse programa ou escolha outra porta.';
	@override String portDenied({required Object protocol, required Object port}) => '${protocol} não consegue escutar na porta ${port}: este computador não permite. Escolha uma porta acima de 1024.';
	@override String stopped({required Object protocol, required Object port}) => '${protocol} parou de escutar na porta ${port}. Tentando novamente…';
}

// Path: settings.cluster
class _Translations$settings$cluster$pt_BR extends Translations$settings$cluster$pt {
	_Translations$settings$cluster$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Cluster DX';
	@override String get description => 'O servidor em que as extensões postam e leem spots, com o login do operador.';
	@override String get connect => 'Conectar ao cluster';
	@override String get connectOn => 'As extensões se conectam ao cluster quando precisam';
	@override String get connectOff => 'Nada se conecta ao cluster';
	@override String get nodeFilters => 'Definir filtros no cluster';
	@override String get nodeFiltersOn => 'As extensões restringem o que o cluster envia para você, inclusive para seus outros programas de cluster';
	@override String get nodeFiltersOff => 'O cluster envia tudo o que os filtros dele para o seu indicativo deixam passar';
	@override String get console => 'Mostrar Console';
	@override String get consoleDescription => 'O que o cluster envia, e um lugar para digitar comandos';
	@override String get consoleTitle => 'Console do Cluster';
	@override String get consoleConnect => 'Conectar';
	@override String get consoleDisconnect => 'Desconectar';
	@override String get consoleCommand => 'Comando';
	@override String get consoleEmpty => 'Nada ainda. Conecte, ou aguarde uma extensão usar o cluster.';
	@override String consoleRetry({required Object command}) => 'Enviando novamente: ${command}';
	@override String consoleGaveUp({required Object command, required Object reason}) => 'Não enviado: ${command} (${reason})';
	@override String get server => 'Servidor do Cluster';
	@override String get selectServer => 'Selecionar Servidor';
	@override String get serverOther => 'Outro';
	@override String serverOtherIncomplete({required Object node}) => 'Nenhum host inserido ainda, então os spots vão para ${node}';
	@override String get customHost => 'Servidor';
	@override String get customPort => 'Porta';
	@override String get password => 'Senha';
	@override String get passwordDescription => 'Só se necessário';
	@override String passwordStored({required Object node}) => 'Senha salva para ${node}';
	@override String get scrollback => 'Linhas mantidas';
	@override String scrollbackOpt({required Object count}) => '${count} linhas';
	@override String get connection => 'Conexão';
	@override String get statusIdle => 'Não conectado. Conecta quando uma extensão precisa. Toque para testar.';
	@override String statusConnecting({required Object node}) => 'Conectando a ${node}…';
	@override String statusConnected({required Object node, required Object call}) => 'Conectado a ${node} como ${call}.';
	@override String statusFailed({required Object node, required Object reason}) => 'Não foi possível conectar a ${node}: ${reason}';
	@override String get statusUnsupported => 'Não disponível na versão web.';
	@override String get statusOff => 'Desligado. Ligue Conectar ao cluster para usá-lo.';
	@override late final _Translations$settings$cluster$errors$pt_BR errors = _Translations$settings$cluster$errors$pt_BR._(_root);
}

// Path: settings.spotting
class _Translations$settings$spotting$pt_BR extends Translations$settings$spotting$pt {
	_Translations$settings$spotting$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Spotting';
	@override String get respotInterval => 'Auto-re-spot a cada';
	@override String minutes({required Object minutes}) => '${minutes} min';
	@override String get autoRespotByDefault => 'Auto-re-spot por padrão';
	@override String get autoRespotByDefaultOn => 'Habilitando o auto-re-spot depois que qualquer spot é postado';
	@override String get autoRespotByDefaultOff => 'Exigindo ação do usuário para habilitar o auto-re-spot';
	@override String get pulseBeforeRespot => 'Pulsar antes de cada auto-re-spot';
	@override String pulseBeforeRespotOn({required Object seconds}) => 'A etiqueta Spotting pulsa em azul durante os ${seconds} segundos antes de cada re-spot';
	@override String get pulseBeforeRespotOff => 'Não pulsando antes de um auto-re-spot';
	@override String get localSpots => 'Habilitar spots locais';
	@override String get localSpotsDescription => 'Salve na lista de spots os indicativos que você escuta';
	@override String get destinations => 'Destinos';
	@override String get destinationAll => 'Todos os spots';
	@override String get destinationQrvQrt => 'Apenas QRV e QRT';
	@override String get destinationExceptAuto => 'Todos, exceto auto-re-spots';
	@override String get destinationNone => 'Não enviar spots';
}

// Path: settings.radio
class _Translations$settings$radio$pt_BR extends Translations$settings$radio$pt {
	_Translations$settings$radio$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Controle CAT';
	@override String get loggingAndCat => 'Registro e CAT';
	@override String get tuningSection => 'Sintonia';
	@override String get keyerSection => 'Keyer';
	@override String get servicesSection => 'Serviços';
	@override String get stationConfigurationSection => 'Configuração da Estação';
	@override String get moreSettings => 'Mais configurações da estação';
	@override late final _Translations$settings$radio$units$pt_BR units = _Translations$settings$radio$units$pt_BR._(_root);
	@override late final _Translations$settings$radio$pttKey$pt_BR pttKey = _Translations$settings$radio$pttKey$pt_BR._(_root);
	@override late final _Translations$settings$radio$smartVfoSnap$pt_BR smartVfoSnap = _Translations$settings$radio$smartVfoSnap$pt_BR._(_root);
	@override late final _Translations$settings$radio$snapDebounce$pt_BR snapDebounce = _Translations$settings$radio$snapDebounce$pt_BR._(_root);
	@override late final _Translations$settings$radio$snapLongMove$pt_BR snapLongMove = _Translations$settings$radio$snapLongMove$pt_BR._(_root);
	@override late final _Translations$settings$radio$snapMinMove$pt_BR snapMinMove = _Translations$settings$radio$snapMinMove$pt_BR._(_root);
	@override late final _Translations$settings$radio$snapMinSpeed$pt_BR snapMinSpeed = _Translations$settings$radio$snapMinSpeed$pt_BR._(_root);
	@override late final _Translations$settings$radio$enterSends$pt_BR enterSends = _Translations$settings$radio$enterSends$pt_BR._(_root);
	@override late final _Translations$settings$radio$keyerSpeed$pt_BR keyerSpeed = _Translations$settings$radio$keyerSpeed$pt_BR._(_root);
	@override late final _Translations$settings$radio$cwMessages$pt_BR cwMessages = _Translations$settings$radio$cwMessages$pt_BR._(_root);
	@override late final _Translations$settings$radio$keyerControl$pt_BR keyerControl = _Translations$settings$radio$keyerControl$pt_BR._(_root);
	@override late final _Translations$settings$radio$voiceMessages$pt_BR voiceMessages = _Translations$settings$radio$voiceMessages$pt_BR._(_root);
	@override late final _Translations$settings$radio$voiceWords$pt_BR voiceWords = _Translations$settings$radio$voiceWords$pt_BR._(_root);
	@override late final _Translations$settings$radio$avoidZeroBeat$pt_BR avoidZeroBeat = _Translations$settings$radio$avoidZeroBeat$pt_BR._(_root);
	@override late final _Translations$settings$radio$zeroBeatRange$pt_BR zeroBeatRange = _Translations$settings$radio$zeroBeatRange$pt_BR._(_root);
}

// Path: settings.help
class _Translations$settings$help$pt_BR extends Translations$settings$help$pt {
	_Translations$settings$help$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ajuda e Recursos';
	@override String get description => 'Comunidade e suporte';
	@override String get forums => 'Fóruns Ham2K';
	@override String get forumsDescription => 'Encontre ajuda, dê feedback, discuta ideias…';
	@override String get chat => 'Chat Ham2K';
	@override String get chatDescription => 'O servidor Discord para nossa comunidade online';
	@override String get youtube => 'YouTube Ham2K';
	@override String get youtubeDescription => 'Vídeos e transmissões ao vivo';
	@override String get instagram => 'Instagram Ham2K';
	@override String get instagramDescription => 'Porque você nunca pode ter fotos demais…';
	@override String get bluesky => 'Ham2K BlueSky';
	@override String get blueskyDescription => 'Siga-nos para novidades e atualizações';
	@override String get contact => 'Contate-nos';
	@override String get contactDescription => 'help@ham2k.com — mas tente os Fóruns ou Chat primeiro!';
}

// Path: settings.exports
class _Translations$settings$exports$pt_BR extends Translations$settings$exports$pt {
	_Translations$settings$exports$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Exportações e Importações';
	@override String get fileOptions => 'Opções de Exportação de Arquivos';
	@override String get services => 'Serviços';
	@override String serviceAccount({required Object account, required Object identity}) => '${account}: ${identity}';
}

// Path: settings.assistants
class _Translations$settings$assistants$pt_BR extends Translations$settings$assistants$pt {
	_Translations$settings$assistants$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Assistentes';
	@override String get on => 'Observando enquanto uma operação está aberta';
	@override String get off => 'Desligado';
	@override String get connectedApps => 'Apps Conectados';
	@override String get connectedAppsHint => 'Apps de agente neste computador, como Claude ou Gemini, podem se conectar ao Ham2K Power Logger pelo comando halo-mcp, com a sua aprovação.';
	@override String get setupCommand => 'O comando halo-mcp';
	@override String get setupClaudeCode => 'Adicionar ao Claude Code';
	@override String get setupOtherApps => 'Adicionar a outro app de agente';
	@override String get setupOtherAppsDescription => 'Copia a entrada mcpServers que o Claude Desktop, o Cursor, o Gemini CLI e outros leem';
	@override String get setupCopied => 'Copiado para a área de transferência';
	@override String get setupNoCommand => 'Esta build do Ham2K Power Logger não inclui o comando halo-mcp.';
	@override String get setupMoveApp => 'O Ham2K Power Logger está em execução a partir de um local temporário. Mova-o para a pasta Aplicativos e abra-o de lá para configurar um app de agente.';
	@override String connectedAppsPortInUse({required Object port}) => 'Outro programa está usando a porta ${port}, ou o sistema a reserva, então os apps de agente não conseguem se conectar.';
	@override String connectedAppsCannotListen({required Object port}) => 'O Ham2K Power Logger não conseguiu escutar na porta ${port}, então os apps de agente não conseguem se conectar. Ele continua tentando.';
	@override String get appWatch => 'Apenas observar';
	@override String get appChange => 'Observar e fazer alterações';
	@override String get appRemove => 'Remover';
	@override String appConnected({required Object access}) => '${access} · conectado agora';
	@override String appLauncher({required Object name, required Object launcher}) => '${name}, iniciado por ${launcher}';
}

// Path: settings.agentLink
class _Translations$settings$agentLink$pt_BR extends Translations$settings$agentLink$pt {
	_Translations$settings$agentLink$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String title({required Object name}) => 'Permitir ${name}?';
	@override String body({required Object name}) => '${name} está pedindo para usar o Ham2K Power Logger.';
	@override String bodyLauncher({required Object name, required Object launcher}) => '${name}, iniciado por ${launcher}, está pedindo para usar o Ham2K Power Logger.';
	@override String get watch => 'Observar';
	@override String get watchDetail => 'Ler suas operações e os QSOs delas, os spots, o rádio e seu equipamento, observar o que você faz enquanto registra e mostrar mensagens.';
	@override String get change => 'Fazer alterações';
	@override String get changeDetail => 'Preencher o QSO, marcar spots, controlar o rádio e o equipamento e mudar configurações e layouts.';
	@override String stoppedWaiting({required Object name}) => '${name} parou de esperar. Se você permitir, ele entra na próxima vez que se conectar.';
	@override String get warning => 'Permita apenas um app que você mesmo iniciou. O nome é o que o próprio app informa, e você pode mudar ou remover o que ele pode fazer em Configurações, em Apps Conectados.';
	@override String get deny => 'Não Permitir';
	@override String get allow => 'Permitir';
}

// Path: settings.extensionSections
class _Translations$settings$extensionSections$pt_BR extends Translations$settings$extensionSections$pt {
	_Translations$settings$extensionSections$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get activities => 'Atividades';
	@override String get hunting => 'Caça';
	@override String get contests => 'Concursos';
	@override String get lookups => 'Consultas';
	@override String get dashboard => 'Dashboard';
}

// Path: settings.map
class _Translations$settings$map$pt_BR extends Translations$settings$map$pt {
	_Translations$settings$map$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mapas';
	@override late final _Translations$settings$map$style$pt_BR style = _Translations$settings$map$style$pt_BR._(_root);
	@override late final _Translations$settings$map$showCallsigns$pt_BR showCallsigns = _Translations$settings$map$showCallsigns$pt_BR._(_root);
	@override late final _Translations$settings$map$showGrayline$pt_BR showGrayline = _Translations$settings$map$showGrayline$pt_BR._(_root);
	@override late final _Translations$settings$map$movement$pt_BR movement = _Translations$settings$map$movement$pt_BR._(_root);
	@override late final _Translations$settings$map$framing$pt_BR framing = _Translations$settings$map$framing$pt_BR._(_root);
	@override late final _Translations$settings$map$styleOpts$pt_BR styleOpts = _Translations$settings$map$styleOpts$pt_BR._(_root);
}

// Path: settings.integrations
class _Translations$settings$integrations$pt_BR extends Translations$settings$integrations$pt {
	_Translations$settings$integrations$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Integrações';
}

// Path: settings.linkSenders
class _Translations$settings$linkSenders$pt_BR extends Translations$settings$linkSenders$pt {
	_Translations$settings$linkSenders$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Links de Outros Apps';
	@override String get unknownSender => 'Quaisquer outros apps';
	@override String get allowed => 'Permitido';
	@override String get denied => 'Negado';
	@override String get remove => 'Remover';
}

// Path: settings.privacy
class _Translations$settings$privacy$pt_BR extends Translations$settings$privacy$pt {
	_Translations$settings$privacy$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Privacidade';
	@override late final _Translations$settings$privacy$shareAppData$pt_BR shareAppData = _Translations$settings$privacy$shareAppData$pt_BR._(_root);
	@override late final _Translations$settings$privacy$shareOpData$pt_BR shareOpData = _Translations$settings$privacy$shareOpData$pt_BR._(_root);
	@override String get privacyPolicy => 'Política de Privacidade';
	@override String get termsOfService => 'Termos de Serviço';
}

// Path: settings.sync
class _Translations$settings$sync$pt_BR extends Translations$settings$sync$pt {
	_Translations$settings$sync$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sincronização na Nuvem';
	@override String get moreSettings => 'Mais configurações de sincronização';
	@override String get enable => 'Habilitar Sincronização';
	@override String get deviceKey => 'Chave do Dispositivo';
}

// Path: settings.peers
class _Translations$settings$peers$pt_BR extends Translations$settings$peers$pt {
	_Translations$settings$peers$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Outros Dispositivos';
	@override String get enable => 'Conectar a outros dispositivos';
	@override String get enableDescription => 'Permita compartilhar operações, registro, CAT e GPS com outros dispositivos pela rede local';
	@override String get bleEnable => 'Conectar por Bluetooth';
	@override String get bleDescription => 'Use o Bluetooth LE para conectar mesmo que não haja rede local';
	@override String get thisDevice => 'Este Dispositivo';
	@override String get deviceName => 'Nome';
	@override String get deviceNameHint => 'Como este dispositivo é visto pelos outros dispositivos';
	@override String get pairedDevices => 'Dispositivos Vinculados';
	@override String get noPairedDevices => 'Nenhum dispositivo vinculado ainda. Ligue isto em outro dispositivo nesta rede para vinculá-los.';
	@override String deviceListProblem({required Object error}) => 'Não é possível ler seus dispositivos vinculados: ${error}';
	@override String get nearby => 'Próximos';
	@override String get connected => 'Conectado';
	@override String get viaBluetooth => 'via Bluetooth';
	@override String get connecting => 'Conectando…';
	@override String get syncing => 'Sincronizando…';
	@override String get waitingForThem => 'Aguardando o outro dispositivo';
	@override String get notConnected => 'Não conectado';
	@override String get wantsToPair => 'quer compartilhar esta operação';
	@override String get allow => 'Permitir';
	@override String get link => 'Vincular';
	@override String get reject => 'Rejeitar';
	@override String get forget => 'Esquecer';
	@override String forgetTitle({required Object name}) => 'Esquecer ${name}?';
	@override String get forgetBody => 'Ele deixará de sincronizar com este dispositivo. Você pode permiti-lo novamente mais tarde, e os contatos já registrados são mantidos.';
	@override String pairTitle({required Object name}) => 'Vincular com ${name}';
	@override String get pairBody => 'Este dispositivo está na sua rede local e quer se conectar.';
	@override String get pairBodyBle => 'Este dispositivo está próximo e quer se conectar por Bluetooth LE.';
	@override String get pairIdLabel => 'ID do Dispositivo';
	@override String get pairWarning => 'Vincule apenas dispositivos que você reconhece. Qualquer dispositivo nesta rede pode enviar uma solicitação.';
	@override String get pairWarningBle => 'Vincule apenas dispositivos que você reconhece. Qualquer dispositivo próximo pode enviar uma solicitação.';
	@override String problem({required Object error}) => 'Não é possível acessar a rede local: ${error}';
	@override String bleProblem({required Object error}) => 'Bluetooth: ${error}';
	@override String statusConnected({required Object device}) => 'Conectado a ${device}';
	@override String statusLost({required Object device}) => 'Conexão com ${device} perdida';
	@override String statusLeft({required Object device}) => '${device} saiu';
	@override String contactsSkipped({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '1 contato de ${device} não pôde ser salvo aqui. Ele foi ignorado para que o restante do log pudesse sincronizar.',
		other: '${formatted} contatos de ${device} não puderam ser salvos aqui. Eles foram ignorados para que o restante do log pudesse sincronizar.',
	);
	@override String statusPerma({required Object connected, required Object linked}) => 'Outros Dispositivos: ${connected} de ${linked} conectados';
	@override String get screenEnable => 'Compartilhar telas e janelas';
	@override String get screenDescription => 'Permita que outros dispositivos mostrem telas ou janelas deste computador';
	@override String get screenSources => 'Telas e Janelas';
	@override String get screenRefresh => 'Atualizar a lista';
	@override String get screenUnsupportedPlatform => 'Este dispositivo não pode compartilhar a tela. O macOS pode; qualquer dispositivo pode mostrar uma tela compartilhada por outro.';
	@override String get screenUnsupportedVersion => 'Compartilhar uma tela requer o macOS 12.3 ou posterior. Este dispositivo ainda pode mostrar uma tela compartilhada por outro.';
	@override String get screenNeedsPermission => 'O macOS precisa da sua permissão para gravar a tela antes que este app possa compartilhar uma.';
	@override String get screenGrantPermission => 'Pedir permissão';
	@override String get screenRelaunchAfterGranting => 'Permita em Ajustes do Sistema, em Privacidade e Segurança → Gravação de Tela, depois encerre e reabra este app — o macOS só informa a mudança a um app na próxima vez que ele é aberto.';
	@override String screenProblem({required Object error}) => 'Compartilhamento de tela: ${error}';
	@override String get screenChooseTitle => 'Escolher o que Compartilhar';
	@override String get screenChooseButton => 'Escolher o que compartilhar…';
	@override String get screenTabScreens => 'Telas';
	@override String get screenTabApps => 'Apps';
	@override String get screenTabWindows => 'Janelas';
	@override String get screenTabEmpty => 'Nada deste tipo foi encontrado.';
	@override String get screenSharedSummaryNone => 'Nada escolhido ainda.';
	@override String get screenThisDevice => 'Este dispositivo';
	@override String screenSharedTo({required Object devices}) => 'Mostrado em ${devices}';
	@override String get screenSharedToNobody => 'Não está sendo mostrado';
	@override String screenStopSharing({required Object name}) => 'Parar de compartilhar ${name}';
}

// Path: settings.supporter
class _Translations$settings$supporter$pt_BR extends Translations$settings$supporter$pt {
	_Translations$settings$supporter$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String isSupporter({required Object call}) => '${call} é um Apoiador do Ham2K';
	@override String couldBeSupporter({required Object call}) => '${call} poderia ser um Apoiador do Ham2K';
	@override String get contribute => 'Contribuir';
	@override String badge({required Object year}) => 'Selo de Apoiador ${year}';
}

// Path: settings.syncPanel
class _Translations$settings$syncPanel$pt_BR extends Translations$settings$syncPanel$pt {
	_Translations$settings$syncPanel$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get subscription => 'Assinatura';
	@override String get subscribe => 'Assine';
	@override String get subscribeDescription => 'O plano gratuito sincroniza seus últimos 7 dias entre dois dispositivos, com velocidade limitada. Uma assinatura sincroniza todas as suas operações entre todos os seus dispositivos, em velocidade máxima.';
	@override String get subscribed => 'Assinante';
	@override String get subscribedDescription => 'Obrigado por assinar! Tudo é sincronizado em velocidade máxima entre todos os seus dispositivos. Toque para gerenciar.';
	@override String get purchasePending => 'Conclua a compra no seu navegador. Ela aparecerá aqui quando estiver concluída.';
	@override String subscriptionRefused({required Object error}) => 'O servidor de sincronização não aceitou a assinatura: ${error}';
	@override String get purchaseUnavailable => 'As compras vão para a sua conta de sincronização, e não foi possível acessá-la. Tente novamente quando estiver online.';
	@override String get manageUnavailable => 'Não é possível abrir a página de gerenciamento da sua assinatura agora. Uma assinatura comprada em um celular é gerenciada na loja de apps desse celular.';
	@override String get configuration => 'Configuração de Sincronização';
	@override String get enableTitle => 'Sincronizar com o Ham2K Log Filer';
	@override String get enabledDescription => 'Fazendo backup e sincronizando seu log entre dispositivos';
	@override String get disabledDescription => 'Desligado — ficando apenas neste dispositivo';
	@override String get syncing => 'Sincronizando';
	@override String get account => 'Conta';
	@override String get refresh => 'Atualizar';
	@override String get switchAccounts => 'Mudar de Conta';
	@override String get switchAccountsDescription => 'Vincule este dispositivo a outra conta com um código QR ou email';
	@override String get connectionRequests => 'Solicitações de Conexão';
	@override String connectionRequestsDescription({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Um dispositivo está aguardando para entrar nesta conta',
		other: '${n} dispositivos estão aguardando para entrar nesta conta',
	);
	@override String get accountEmailTitle => 'Email da conta';
	@override String accountEmailSent({required Object email}) => 'Confirmação enviada para ${email}. Abra o link que está lá para concluir a alteração.';
	@override String get resendConfirmation => 'Reenviar Email de Confirmação';
	@override String resendConfirmationDescription({required Object email}) => 'Aguardando ${email}';
	@override String accountEmailResent({required Object email}) => 'Enviado novamente para ${email}.';
	@override String get deviceLinked => 'Esse dispositivo agora está vinculado a esta conta.';
	@override String get checking => 'Verificando…';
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
	@override String countsPending({required Object items}) => 'Aguardando envio: ${items}';
	@override String countsServer({required Object qsos, required Object operations}) => 'Servidor: ${qsos} · ${operations}';
	@override String get countsLocalChecking => 'Este dispositivo: verificando…';
	@override String get countsServerChecking => 'Servidor: verificando…';
	@override String get countsServerUnavailable => 'Servidor: indisponível';
	@override String replaceDialogBody({required Object operations, required Object qsos}) => 'Isso faz backup de ${operations} e ${qsos} e os apaga deste dispositivo, depois baixa os dados da conta no lugar. O backup fica no banco de dados deste dispositivo.';
	@override String get replace => 'Substituir';
	@override String get pendingBannerTitle => 'Nova conta do Ham2K Log Filer detectada';
	@override String get pendingBannerBody => 'Mantenha as operações e os QSOs existentes deste dispositivo e combine-os com os da conta, ou substitua-os pelos dados da conta (um backup fica neste dispositivo de qualquer forma).';
	@override String get combine => 'Combinar';
	@override String get authIssueTitle => 'A sincronização não consegue conectar';
	@override String get authIssueText => 'O Ham2K Log Filer continua rejeitando este dispositivo. Verifique seu indicativo nas configurações de sincronização.';
	@override String stuckTitle({required Object time}) => 'Log sem backup desde ${time}';
	@override String get stuckText => 'A sincronização continua falhando. O que você registrar fica neste dispositivo até ela funcionar.';
	@override String get openSettings => 'Abrir configurações de sincronização';
}

// Path: settings.accounts
class _Translations$settings$accounts$pt_BR extends Translations$settings$accounts$pt {
	_Translations$settings$accounts$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Contas, Serviços e Fontes de Dados';
	@override String get none => 'Nenhuma extensão ativa com contas';
	@override String get notConfigured => 'Não configurado';
	@override String get connected => 'Conectado';
	@override String get cancelLogin => 'Cancelar login';
	@override String get openInBrowser => 'Abrir no Navegador';
	@override String loggedInAs({required Object identity}) => 'Autenticado como ${identity}';
	@override String get pressSaveToKeep => 'Pressione Salvar para manter esta conta conectada.';
	@override String connectedTo({required Object label}) => 'Conectado a ${label}';
	@override String get connect => 'Conectar';
	@override String signsInAt({required Object host, required Object extension}) => 'Faz login em ${host}, para ${extension}';
	@override String oauthClientRegisteredTo({required Object owner, required Object extension}) => 'Este login está registrado para ${owner}, então ${extension} não pode usá-lo';
	@override String oauthAnsweredByAnother({required Object extension}) => 'Outro serviço respondeu ao login de ${extension}, então ele foi interrompido';
	@override String get disconnect => 'Desconectar';
	@override String get connectedAs => 'Conectado como';
	@override String get test => 'Testar';
	@override String get chooseFile => 'Escolher Arquivo…';
	@override String get removeFile => 'Remover';
	@override String get noFileChosen => 'Nenhum arquivo escolhido';
	@override String get fileChosen => 'Arquivo escolhido';
	@override String fileTooLarge({required Object name, required Object size}) => '${name} é grande demais: esta conta aceita um arquivo de até ${size} KB';
	@override String fileTooLargeBytes({required Object name, required Object size}) => '${name} é grande demais: esta conta aceita um arquivo de até ${size} bytes';
	@override String fileUnreadable({required Object error}) => 'Não foi possível ler esse arquivo: ${error}';
	@override String fileEmpty({required Object name}) => '${name} está vazio';
	@override String get certificatePassword => 'Senha deste arquivo de certificado';
	@override String certificateWrongPassword({required Object name}) => 'A senha não abre ${name}';
	@override String certificateNoKey({required Object name}) => '${name} não contém chave privada, então não pode assinar. Salve o certificado novamente, com a chave dele';
	@override String certificateNotPkcs12({required Object name}) => '${name} não é um arquivo de certificado (.p12)';
	@override String certificateUnsupported({required Object name}) => '${name} contém um certificado com o qual este app não consegue assinar';
	@override String certificateNotOnDevice({required Object name}) => 'Este dispositivo não tem nenhuma chave para ${name}. Escolha o arquivo novamente para assinar a partir daqui';
	@override String saveFailed({required Object error}) => 'Falha ao salvar: ${error}';
	@override String loginFailed({required Object error}) => 'Falha no login: ${error}';
	@override String get lookupFailed => 'As contas não estão disponíveis agora — tente novamente em instantes';
	@override String get browserLoginTitle => 'Conclua o login no seu navegador';
	@override String get relayLoginWaiting => 'Aguardando você concluir o login — isso continuará automaticamente quando você terminar.';
	@override String get loginNoResponse => 'O login ainda não respondeu a este dispositivo. Se você já concluiu no navegador, cancele e tente conectar novamente.';
	@override String get relayLoginNotOpened => 'O Ham2K Power Logger não conseguiu abrir seu navegador automaticamente. Use o botão abaixo para abrir você mesmo a página de login.';
	@override String get relayLoginUnavailable => 'Não foi possível acessar o servidor de sincronização necessário para concluir este login. Verifique sua conexão e tente novamente.';
	@override String get loginIncompleteResponse => 'Essa tentativa de login não foi concluída corretamente. Por favor, tente conectar novamente.';
	@override String tokenExchangeFailed({required Object status}) => 'o serviço de login se recusou a trocar o código (HTTP ${status})';
	@override String tokenExchangeFailedCode({required Object status, required Object code}) => 'o serviço de login se recusou a trocar o código (HTTP ${status}: ${code})';
	@override String get tokenReplyUnreadable => 'o serviço de login respondeu sem os tokens';
	@override String get noKeyringTitle => 'Os logins de contas não podem ser salvos';
	@override String get noKeyringText => 'O Ham2K Power Logger não consegue acessar um serviço de chaveiro neste computador, então os logins de contas não podem ser armazenados nem lidos — conectar uma conta vai falhar até isso ser resolvido. Instale e inicie o **gnome-keyring**, o **KWallet** ou o **KeePassXC**, ou desbloqueie o chaveiro que você já tem, e depois reinicie. O registro, as exportações e os arquivos de dados não são afetados; a sincronização do log fica desligada enquanto isso durar.';
	@override String get noKeyringInline => 'Os logins não podem ser salvos: não é possível acessar o chaveiro deste computador. Instale e inicie o gnome-keyring, o KWallet ou o KeePassXC, ou desbloqueie o que você já tem.';
	@override String get noSecureStorageInline => 'Os logins não podem ser salvos: não é possível acessar o armazenamento seguro deste computador.';
}

// Path: settings.station
class _Translations$settings$station$pt_BR extends Translations$settings$station$pt {
	_Translations$settings$station$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Configuração da Estação e Controle CAT';
	@override String get none => 'Nenhum equipamento configurado';
	@override String get add => 'Adicionar';
	@override String get addTitle => 'Adicionar equipamento';
	@override String get searchHint => 'Pesquisar equipamento';
	@override String get noMatches => 'Nenhum equipamento correspondente';
	@override String get detectedEquipment => 'Equipamentos Detectados';
	@override String discoveryUnavailable({required Object error}) => 'Não é possível escutar em busca de rádios: ${error}';
	@override String get edit => 'Editar equipamento';
	@override String get name => 'Nome';
	@override String get nameDescription => 'Como você o chama — "Rádio da Esquerda". Opcional.';
	@override String get transport => 'Conexão';
	@override String get transportOther => 'Outra…';
	@override String get speExpertNotes => '- **Feche primeiro o programa Term da SPE.** A porta do amplificador aceita um programa por vez, e as portas USB e RS-232 dele não podem ser usadas ao mesmo tempo.\n- **Ligar mantém o amplificador ligado.** Ele sobe a linha DTR da porta e a mantém alta, como faz o programa da própria SPE, e este amplificador se lembra disso, então cada conexão volta a subi-la. Enquanto ela estiver alta, a chave liga/desliga do próprio amplificador não consegue desligá-lo. Desligar a abaixa e desliga o amplificador. Sair do app ou desconectar o cabo também pode desligá-lo.\n- **O amplificador escolhe a própria banda** a partir do CAT ou dos dados de banda do rádio, como faz sem o app. Banda Abaixo e Banda Acima apenas a mudam passo a passo, manualmente.';
	@override String get serialTcpNotes => 'Uma ponte serial de rede (ser2net, um servidor de dispositivos seriais, socat) entrega a porta serial do equipamento a um socket TCP, e o app fala com ele pela ponte como se fosse por um cabo. Insira o endereço e a porta da ponte, não os do equipamento.\n\n- **Somente modo raw.** Uma ponte em modo telnet ou RFC 2217 acrescenta bytes próprios ao fluxo de dados, que o equipamento lê como lixo. No ser2net, faça o accepter da conexão ser `tcp` puro, sem `telnet`.\n- **A ponte define a velocidade**, e ela deve ser igual à taxa do próprio equipamento, como com um cabo. Defina Velocidade, em Configurações Avançadas, com o mesmo valor, para que o app ajuste seu ritmo a essa linha. Um sinal que o equipamento precisa que fique mantido, como o RTS em um Kenwood ou o DTR em um amplificador SPE, também fica por conta da ponte: o app não consegue movê-lo.\n- **Um cliente por vez.** A maioria das pontes aceita uma conexão por porta e derruba qualquer outra na hora. A conexão então falha com o motivo dado pela ponte ou, quando ela não dá nenhum, diz que outra coisa pode estar com a porta, como um programa de registro, o WSJT-X ou o rigctld na estação.\n- **O app espera meio segundo depois de conectar** antes de enviar qualquer coisa, enquanto a ponte abre a porta serial: uma ponte descarta o que chega antes disso.';
	@override String get serialTcpBaudRateDescription => 'A velocidade em que a ponte opera a porta serial do rádio: a taxa CAT do rádio. É a configuração da própria ponte que a define; isto informa ao app a velocidade dessa linha.';
	@override String get moreBand => 'Mais';
	@override String get host => 'Endereço';
	@override String get hostDescription => 'O nome de host ou endereço IP do rádio na sua rede.';
	@override String get port => 'Porta';
	@override String get hostRequired => 'O endereço é obrigatório';
	@override String get portInvalid => 'A porta deve estar entre 1 e 65535';
	@override String get listenPort => 'Escutar na Porta';
	@override String get listenPortDescription => 'A porta para a qual o app que compartilha o GPS está configurado para enviar.';
	@override String listeningOn({required Object port}) => 'Escutando na porta ${port}';
	@override String get connect => 'Conectar';
	@override String get disconnect => 'Desconectar';
	@override String get stopConnecting => 'Parar de conectar';
	@override String get remove => 'Remover';
	@override String removeTitle({required Object name}) => 'Remover ${name}?';
	@override String get removeMessage => 'Isso apenas o remove do app. As configurações do equipamento continuam como estão.';
	@override String unknownType({required Object typeKey}) => 'Tipo de equipamento "${typeKey}" não reconhecido';
	@override String get report => 'Relatar';
	@override String get reportTitle => 'Relatar este rádio';
	@override String get reportIntro => 'Conte para nós que rádio é este de verdade e como foi. Seu relato vira um cartão que a equipe do Ham2K lê, e o que você escrever sobre como fez para ele funcionar pode acabar ajudando o próximo operador com o mesmo rádio.';
	@override String get reportManufacturer => 'Fabricante';
	@override String get reportManufacturerDescription => 'Quem o fabrica — Icom, Yaesu, Kenwood, Elecraft…';
	@override String get reportManufacturerRequired => 'O fabricante é obrigatório';
	@override String get reportModel => 'Modelo';
	@override String get reportModelDescription => 'O modelo, como o próprio rádio o chama — "IC-7300", "FT-991A".';
	@override String get reportModelRequired => 'O modelo é obrigatório';
	@override String get reportOutcome => 'Como foi?';
	@override String get reportOutcomeWorks => 'Funcionou bem';
	@override String get reportOutcomeIssues => 'Funcionou, com problemas';
	@override String get reportOutcomeFails => 'Não funcionou de jeito nenhum';
	@override String get reportOutcomeRequired => 'Por favor, conte para nós como foi';
	@override String get reportComments => 'Comentários';
	@override String get reportCommentsPlaceholder => 'O que funcionou, o que não funcionou, qualquer coisa que tenha surpreendido você.';
	@override String get reportHints => 'Dicas de solução de problemas';
	@override String get reportHintsPlaceholder => 'Quer sugerir algumas dicas de solução de problemas para outros usuários?';
	@override String get reportSend => 'Enviar relato';
	@override String get reportSending => 'Enviando seu relato…';
	@override String reportSent({required Object ref}) => 'Obrigado — seu relato foi registrado como ${ref}.';
	@override String get reportSentNoRef => 'Obrigado — seu relato foi enviado.';
	@override String reportFailed({required Object error}) => 'O relato não foi enviado: ${error}';
	@override String get troubleshootingNotes => 'Notas de Solução de Problemas';
	@override String get mainVfo => 'VFO Principal';
	@override String get serialPort => 'Porta serial';
	@override String get serialPortDescription => 'A porta em que a interface CAT do rádio aparece.';
	@override String get serialPortRequired => 'Escolha uma porta serial';
	@override String serialPortOrdinal({required Object n, required Object total}) => 'porta ${n} de ${total}';
	@override String get serialPortSuggested => 'sugerida';
	@override String get serialPortJustNow => 'Conectada recentemente';
	@override String get serialPortNoDriver => 'sem driver';
	@override String get serialDeviceRequest => 'Adicionar um dispositivo USB…';
	@override String get bleDevice => 'Dispositivo Bluetooth LE';
	@override String get bleDeviceDescription => 'A ponte serial pela qual seu rádio está conectado, como um LiNK500MP no Modo 4 ou um adaptador serial BLE.';
	@override String get bleScan => 'Procurar dispositivos Bluetooth LE…';
	@override String get bleScanNoneFound => 'Nenhum dispositivo Bluetooth LE encontrado. Verifique se a ponte está ligada, próxima e no modo Bluetooth LE dela (Modo 4 em um LiNK500MP).';
	@override String bleScanFailed({required Object reason}) => 'Não foi possível executar a procura por Bluetooth LE: ${reason}';
	@override String get bleOff => 'O Bluetooth está desligado.';
	@override String get bleDenied => 'A permissão de Bluetooth não foi concedida. Permita nas configurações do sistema e tente novamente.';
	@override String get bleUnsupported => 'Este dispositivo não tem Bluetooth LE.';
	@override String get bleStarting => 'O Bluetooth ainda está iniciando. Tente novamente em instantes.';
	@override String get bleConnectFailed => 'Não é possível acessar o dispositivo Bluetooth LE. Verifique se ele está ligado, próximo e não conectado a outro app.';
	@override String bleNoSerialService({required Object services}) => 'Este dispositivo Bluetooth LE não tem nenhum serviço serial que o app reconheça. Por favor, relate-o com os serviços dele: ${services}';
	@override String get baudRate => 'Velocidade (baud)';
	@override String get baudRateDescription => 'Deve ser igual à do menu CAT do rádio. Se for diferente, o rádio devolve lixo e nenhum erro.';
	@override String get serialRtsHigh => 'Manter RTS alto';
	@override String get serialRtsHighDescription => 'Apenas para um rádio que espera o RTS antes de responder, como um Yaesu com CAT RTS ligado. Em um Digirig, SignaLink e na maioria dos cabos caseiros, o RTS é o PTT, e mantê-lo alto transmite.';
	@override String get serialDtrHigh => 'Manter DTR alto';
	@override String get serialDtrHighDescription => 'Apenas para uma interface CAT que tira sua alimentação do DTR, como alguns cabos RS-232 para o FT-817. Em muitos cabos o DTR manipula o CW ou aciona o PTT, e mantê-lo alto transmite.';
	@override String get serialUsbDriver => 'Driver do chip USB';
	@override String get serialUsbDriverDescription => 'Automático reconhece a maioria dos adaptadores. Escolha o chip só para um adaptador que a lista de portas diga estar sem driver — a embalagem dele ou uma lista de dispositivos USB informa qual é.';
	@override String get serialUsbDriverAuto => 'Automático';
	@override String get civAddress => 'Endereço CI-V do rádio';
	@override String get civAddressDescription => 'Hexadecimal, como mostrado no menu CI-V do rádio. O IC-705 vem de fábrica com A4.';
	@override String get civAddressInvalid => 'Um endereço CI-V tem dois dígitos hexadecimais, de 01 a FF';
	@override String flexSliceLabel({required Object letter}) => 'Slice ${letter}';
	@override String flexSliceOnThisApp({required Object letter}) => 'Slice ${letter} neste app';
	@override String flexSliceOnApp({required Object letter, required Object app}) => 'Slice ${letter} em ${app}';
	@override String flexSliceOnAppAt({required Object letter, required Object app, required Object station}) => 'Slice ${letter} em ${app}, em ${station}';
	@override String flexSliceAt({required Object letter, required Object station}) => 'Slice ${letter} em ${station}';
	@override String get flexNewSlice => 'Novo Slice';
	@override String get flexNewSliceRefused => 'O rádio não abriu um novo slice';
	@override String get flexCloseSliceRefused => 'O rádio não fechou o slice';
	@override String get flexStationRefused => 'O rádio recusou este app como estação';
	@override String flexSliceOtherStation({required Object station}) => 'PTT não acionado: ainda tentando acessar ${station}, que controla o slice';
	@override String audioProblemOutput({required Object name}) => 'Não é possível escutar aqui: a saída ${name} não está conectada';
	@override String get audioProblemOutputOpen => 'Não é possível escutar aqui: a saída de áudio não abriu';
	@override String get audioProblemRoute => 'Não é possível escutar aqui: este app não conseguiu rotear o próprio áudio';
	@override String audioProblemReceiveCard({required Object name}) => 'Não é possível escutar aqui: a placa de som ${name} não está conectada';
	@override String get audioProblemReceiveCardOpen => 'Não é possível escutar aqui: a placa de som dele não abriu';
	@override String get audioProblemDaxChannels => 'Não é possível escutar aqui: todos os canais DAX do rádio estão ocupados';
	@override String get audioProblemStream => 'Não é possível escutar aqui: o rádio recusou o stream de áudio';
	@override String get audioProblemStreamUnanswered => 'Não é possível escutar aqui: o rádio não respondeu ao pedido de áudio';
	@override String audioProblemMicrophone({required Object name}) => 'Não é possível falar aqui: o microfone ${name} não está conectado';
	@override String get audioProblemMicrophoneOpen => 'Não é possível falar aqui: o microfone não abriu';
	@override String get audioProblemTalkStream => 'Não é possível falar aqui: o rádio recusou o stream do microfone';
	@override String audioProblemTalkCard({required Object name}) => 'Não é possível falar aqui: a placa de som ${name} não está conectada';
	@override String get audioProblemTalkCardOpen => 'Não é possível falar aqui: a placa de som dele não abriu';
	@override String get audioProblemTalkCardRefused => 'Não é possível transmitir: o rádio não aceitou o áudio do computador';
	@override String get audioProblemTalkNotReady => 'Ainda não é possível falar aqui: o rádio não aceitou o stream do microfone';
	@override String get audioProblemIpv4 => 'O áudio não pode passar por este computador: acesse o rádio por um endereço IPv4';
	@override String get audioProblemEngine => 'O áudio não pode passar por este computador: o motor de áudio deste app não iniciou';
	@override String get flexStationNameComputer => 'Nome no SmartSDR para este computador';
	@override String get flexStationNameDevice => 'Nome no SmartSDR para este dispositivo';
	@override String get flexStationNameDescription => 'O nome sob o qual o SmartSDR e as outras estações do rádio listam os slices deste app. Se ficar vazio, é o nome pelo qual este sistema é conhecido.';
	@override String get flexCloseSlice => 'Fechar Slice';
	@override String get flexSliceInvalid => 'Escolha um dos slices do rádio, de A a H';
	@override String flexSliceMissing({required Object letter}) => 'O slice ${letter} não está em uso neste rádio — escolha outro slice ou crie-o no SmartSDR';
	@override String get listenToAudio => 'Escutar o Áudio';
	@override String get fullDuplex => 'Full Duplex';
	@override String get fullDuplexOn => 'Os outros slices do rádio continuam recebendo enquanto ele transmite';
	@override String get fullDuplexOff => 'Os outros slices do rádio ficam silenciados enquanto ele transmite';
	@override String get fullDuplexRefused => 'O rádio não aceitou mudar o Full Duplex';
	@override String get audioMixing => 'Mixagem de Áudio';
	@override String get audioVolume => 'Volume';
	@override String get audioOutput => 'Saída';
	@override String get audioOutputDefault => 'A saída padrão do sistema';
	@override String audioDevicesUnlisted({required Object name}) => '${name} (não foi possível listar os dispositivos)';
	@override String get audioOnThisComputer => 'Neste Computador';
	@override String get audioOnThisDevice => 'Neste Dispositivo';
	@override String get audioOnTheRadio => 'No Rádio';
	@override String audioThroughCard({required Object name}) => 'Via ${name}';
	@override String audioMixRadioInSet({required Object set, required Object name}) => '${set}: ${name}';
	@override String audioMixRadioChannel({required Object name, required Object channel}) => '${name} ${channel}';
	@override String get audioBalanceLeftShort => 'E';
	@override String get audioBalanceRightShort => 'D';
	@override String audioBalanceOf({required Object name}) => 'Balanço de ${name}';
	@override String get audioBalanceCentered => 'Centralizado';
	@override String audioBalanceLeft({required Object percent}) => '${percent}% à esquerda';
	@override String audioBalanceRight({required Object percent}) => '${percent}% à direita';
	@override String audioMute({required Object name}) => 'Silenciar ${name}';
	@override String audioUnmute({required Object name}) => 'Reativar o som de ${name}';
	@override String get audioMixAllMuted => 'Silenciado';
	@override String audioMixMuted({required Object names}) => 'Silenciados: ${names}';
	@override String receiveAudioOutputMissing({required Object name}) => '${name} (não conectado)';
	@override String get receiveAudioDelay => 'Buffer máximo do áudio de recepção';
	@override String get receiveAudioDelayDescription => 'O quanto o áudio pode se atrasar em relação ao rádio para aguentar uma rede congestionada. Mais curto é mais imediato, mas tem cortes com mais frequência, especialmente em Wi-Fi.';
	@override String get receiveAudioDelay40 => 'Curto, até 40 ms (rede cabeada)';
	@override String get receiveAudioDelay100 => 'Médio, até 100 ms';
	@override String get receiveAudioDelay250 => 'Longo, até 250 ms (Wi-Fi)';
	@override String get receiveAudioDelay500 => 'O mais longo, até 500 ms';
	@override String get microphone => 'Microfone';
	@override String get microphoneDefault => 'A entrada padrão do sistema';
	@override String get channelNotInUse => 'sem uso';
	@override String get channelHeldByUnknown => 'em uso por outro programa';
	@override String get flexNoSlices => 'Este rádio não informou nenhum slice — verifique se o SmartSDR está em execução e se este cliente pode se inscrever';
	@override String get spectrumUnsupported => 'Este rádio não envia espectro via CAT';
	@override String get spectrumRequiresBaud => 'Requer CAT a 115200 bps';
	@override String get spectrumNoRadio => 'Nenhum rádio conectado';
	@override String get spectrumWaiting => 'Aguardando o espectro do rádio…';
	@override String get spectrumUnavailable => 'A exibição do espectro não está disponível';
	@override String get spectrumScopeUnavailable => 'Este SDR não está disponível';
	@override String spectrumScopeFollows({required Object radio}) => 'Este SDR está seguindo ${radio}';
	@override String get spectrumFlexNoSlice => 'O Flex não tem nenhum slice livre para mostrar a banda deste rádio';
	@override String get spectrumFlexNotConnected => 'O Flex não está conectado';
	@override String get spectrumFlexRefused => 'O Flex não aceitou abrir um slice para mostrar a banda deste rádio';
	@override String get spectrumFlexSliceDisconnected => 'Um dos slices do Flex está desconectado';
	@override String get spectrumFlexOwnSlice => 'Este rádio é um dos slices do próprio Flex, com um scope próprio';
	@override String get spectrumNoDaxChannel => 'Todos os canais DAX IQ deste rádio estão em uso';
	@override String get spectrumNoPanadapter => 'Este slice não tem panadapter no rádio';
	@override String spectrumStreamRefused({required Object code}) => 'O rádio recusou um stream DAX IQ (erro ${code})';
	@override String get spectrumNoUdp => 'Os dados de espectro do rádio não conseguem chegar a este dispositivo';
	@override String get spectrumTciNoIq => 'Nenhum IQ está chegando do servidor TCI. O Thetis o envia a partir da versão 2.10.3.13.';
	@override String get spectrumK4Unavailable => 'Não é possível receber o espectro do K4 pela LAN. Tentando novamente…';
	@override String get spectrumK4RemoteUnavailable => 'Não é possível receber o espectro remoto do K4';
	@override String get spectrumScopeRefused => 'O rádio recusou os comandos de scope';
	@override String get spectrumOutOfRange => 'O scope do rádio está ajustado fora da faixa de frequências que ele consegue mostrar';
	@override String get spectrumBandUnsupported => 'O scope do rádio não pode ser mostrado nesta banda';
	@override String spectrumCropped({required Object why}) => 'Recortado de uma varredura mais larga. ${why}';
	@override String spectrumCroppedCap({required Object max}) => '${max} varreduras mais estreitas deste rádio já estão em execução';
	@override String get spectrumNoSweepToSpare => 'O rádio não tem outra varredura sobrando';
	@override String get spectrumSweepFailed => 'Esta varredura mais estreita parou de funcionar';
	@override String get civScopeAdjust => 'Ajustar o bandscope automaticamente';
	@override String get civScopeAdjustApp => 'Deixar este app ajustar o bandscope';
	@override String get civScopeAdjustRadio => 'Usar as configurações de bandscope do rádio como estão';
	@override String get spectrumSdrNoRadio => 'Aguardando a frequência do rádio vinculado…';
	@override String get spectrumSdrNotConnected => 'O SDR não está conectado';
	@override String get spectrumSdrNoIf => 'Defina a frequência de FI do rádio nas configurações deste SDR';
	@override String get spectrumSdrUnreachable => 'O SDR não consegue sintonizar onde o rádio está, ou outro programa o deixou sintonizado em outro lugar';
	@override String get spectrumSdrServerClosed => 'A conexão com o servidor SDR foi encerrada. Ele pode estar ocupado, sem receptor conectado ou fora de alcance';
	@override String get sdrTuning => 'Entrada de antena';
	@override String get sdrTuningDescription => 'De onde vem o sinal do receptor. Na própria antena, ele se sintoniza para acompanhar o rádio; na saída de FI do rádio, fica na FI.';
	@override String get sdrTuningIndependent => 'A própria antena';
	@override String get sdrTuningIfTap => 'A saída de FI do rádio';
	@override String get sdrIfHz => 'Frequência de FI (Hz)';
	@override String get sdrIfHzDescription => 'Só para uma saída de FI: a frequência em que o dial do rádio fica na FI, como 68330000 em um FT-817.';
	@override String get sdrIfInverted => 'A FI é invertida';
	@override String get sdrGainDb => 'Ganho (dB)';
	@override String get sdrGainDbDescription => 'Deixe em branco para o ganho automático do receptor.';
	@override String get sdrOffsetHz => 'Deslocamento de frequência (Hz)';
	@override String get sdrOffsetHzDescription => 'Somado a toda frequência enviada ao receptor, para um upconverter: 125000000 para um Ham It Up.';
	@override String get sdrPpm => 'Correção de frequência (ppm)';
	@override String get rtlDirectSampling => 'Amostragem direta';
	@override String get rtlDirectSamplingDescription => 'Para HF em um RTL-SDR V3 sem upconverter. Um RTL-SDR V4 chega ao HF sem isso.';
	@override String get rtlDirectSamplingOff => 'Desligado';
	@override String get rtlDirectSamplingI => 'Ramo I';
	@override String get rtlDirectSamplingQ => 'Ramo Q';
	@override String get rtlTcpNotAServer => 'Isto não é um servidor rtl_tcp';
	@override String get rtlTcpNotes => 'Isto se conecta a um **servidor rtl_tcp que você mesmo executa** no computador em que o dongle está conectado.\n\n- **Inicie-o** com `rtl_tcp -a 0.0.0.0` para que outras máquinas o alcancem; na mesma máquina, `rtl_tcp` sozinho basta.\n- **A porta** é 1234, a menos que você o tenha iniciado com `-p`.\n- **Um programa por vez:** o rtl_tcp atende um único cliente. O app só se conecta enquanto uma exibição de espectro está visível, e libera a conexão alguns segundos depois que ela é fechada.\n- **No Android**, o app *SDR driver* executa o mesmo servidor no telefone.';
	@override String get rspTcpNotes => 'Isto se conecta a um **servidor rsp_tcp que você mesmo executa** no computador em que o RSP está conectado, com a API da SDRplay instalada nele.\n\n- **Inicie-o** com `rsp_tcp -a 0.0.0.0`.\n- **A porta** é 1234, a menos que você o tenha iniciado com `-p`.\n- **Um programa por vez:** o servidor atende um único cliente. O app só se conecta enquanto uma exibição de espectro está visível.';
	@override String get spyServerNoDevice => 'O SpyServer não tem nenhum receptor conectado';
	@override String get spyServerNotAServer => 'Isto não é um SpyServer, ou não é uma versão com a qual este app consiga se comunicar';
	@override String get spyServerGarbled => 'Não foi possível ler o stream do SpyServer';
	@override String get spyServerNoSpectrum => 'O SpyServer não está enviando um espectro';
	@override String get spyServerGain => 'Passo de ganho';
	@override String get spyServerGainDescription => 'De 0 até o passo mais alto do receptor. Deixe em branco para manter o ganho do próprio servidor. Só o primeiro programa conectado ao servidor pode alterá-lo.';
	@override String get sdrUsbSerial => 'Número de série';
	@override String get sdrUsbSerialDescription => 'Qual receptor, quando há mais de um conectado. Deixe em branco para usar o primeiro encontrado.';
	@override String get sdrUsbGain => 'Passo de ganho';
	@override String get sdrUsbGainDescription => 'De 0 a 21. Deixe em branco para o ganho automático do receptor.';
	@override String sdrUsbOpenFailed({required Object why}) => 'Não foi possível abrir o receptor: ${why}';
	@override String get sdrUsbUnavailable => 'Esta build do app não consegue usar receptores via USB';
	@override String get sdrUsbSdrplayMissing => 'A API da SDRplay não está instalada. Instale o software da SDRplay para este computador e tente novamente';
	@override String get sdrUsbSdrplayOnMac => 'Em um Mac, um receptor SDRplay se conecta via rsp_tcp: adicione-o como SDRplay na rede';
	@override String get sdrUsbLost => 'O receptor parou. Ele ainda está conectado?';
	@override String get sdrUsbNotes => 'Isto abre o receptor pela USB deste computador, sem nenhum outro software em execução.\n\n- **Só um programa pode usá-lo por vez.** Feche antes o SDR#, o SDR++ ou o SpyServer.\n- **No Windows**, se ele não for encontrado, o receptor precisa do driver WinUSB: instale-o com o Zadig ou com o instalador de drivers que acompanha o SDR#.\n- **No Linux**, o receptor precisa de uma regra udev para ser aberto sem root, por exemplo em `/etc/udev/rules.d/52-airspy.rules`:\n  `SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"` para um Airspy R2 ou Mini, e `ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"` para um Airspy HF+. Depois desconecte-o e conecte-o novamente.';
	@override String get sdrUsbSdrplayNotes => 'Isto abre um receptor SDRplay por meio da **API da SDRplay**, que vem com o software da própria SDRplay para Windows e Linux: instale-o primeiro.\n\n- **Só um programa pode usá-lo por vez.** Feche antes o SDRuno, o SDRconnect ou o SDR++.\n- **Em um Mac**, conecte o receptor via `rsp_tcp` e adicione-o como SDRplay na rede.\n- Um RSPduo é usado como um único receptor, no seu primeiro sintonizador.';
	@override String get spyServerNotes => 'Isto se conecta ao **SpyServer da Airspy**, em execução no computador em que o receptor está conectado, ou a um servidor público.\n\n- **A porta** é 5555, a menos que o `spyserver.config` do servidor diga outra coisa.\n- **O servidor calcula o espectro** e envia algumas dezenas de quilobytes por segundo, então funciona também pela internet.\n- **Só o primeiro programa conectado pode ressintonizar o receptor.** Enquanto outro estiver conectado, a exibição mostra apenas aquilo em que o receptor já está sintonizado.\n- **Se ele conecta e cai em seguida,** o servidor está cheio ou não tem receptor conectado.';
	@override String get n3fjpNoRig => 'O N3FJP não tem interface de rádio configurada, então isto segue o que é digitado no N3FJP, não um rádio';
	@override String get winkeyerKeyPort => 'Saída de manipulação';
	@override String get winkeyerKeyPortDescription => 'Em qual das duas saídas do keyer o seu rádio está conectado.';
	@override String winkeyerKeyPortLabel({required Object n}) => 'Porta ${n}';
	@override String get winkeyerPtt => 'Usar o PTT do keyer';
	@override String get winkeyerPttDescription => 'Aciona a linha de PTT na mesma saída, para um amplificador ou um rádio que precise dela. Deixe desligado para um rádio manipulado pela entrada de manipulador.';
	@override String get winkeyerNoAnswer => 'Nenhum WinKeyer respondeu nesta porta';
	@override String get winkeyerStoppedAnswering => 'O WinKeyer parou de responder durante o envio; a mensagem foi descartada';
	@override String get icomControlPort => 'Porta de controle (UDP)';
	@override String get icomControlPortDescription => 'A Control Port (UDP) do rádio — 50001, a menos que alterada nas configurações de rede dele, ou redirecionada para outra.';
	@override String get icomSerialPort => 'Porta serial (UDP)';
	@override String get icomSerialPortDescription => 'A Serial Port (UDP) do rádio — 50002, a menos que alterada nas configurações de rede dele, ou redirecionada para outra.';
	@override String get icomPortsDiffer => 'As portas de controle e serial devem ser diferentes';
	@override String get radioUser => 'Nome de usuário do rádio';
	@override String get radioPass => 'Senha do rádio';
	@override String get radioLoginDescription => 'O login de Network → Remote do rádio, não a senha do seu WiFi.';
	@override String get radioUserRequired => 'O nome de usuário de controle remoto do rádio é obrigatório';
	@override String get connectFailedBridgeClosed => 'A ponte encerrou a conexão imediatamente. Outro programa na estação pode estar usando a porta do rádio: um programa de registro, o WSJT-X ou o rigctld.';
	@override String connectFailedBridgeSaid({required Object said}) => 'A ponte encerrou a conexão imediatamente, dizendo “${said}”.';
	@override String get connectFailedBusy => 'O dispositivo está em uso';
	@override String get connectFailedDenied => 'Acesso negado';
	@override String get connectFailedDevice => 'Dispositivo não encontrado';
	@override String get connectFailedUnsupported => 'Nenhum driver reconhece o chip deste adaptador USB. Se você sabe qual é o chip, escolha-o em Driver do chip USB, nas Configurações Avançadas.';
	@override String get connectFailedLines => 'Não foi possível manter RTS/DTR como definido, então a porta foi fechada. Outro programa pode ter deixado o handshake por hardware ligado — desconecte e reconecte o cabo.';
	@override String get connectFailedNetwork => 'Não é possível encontrar o rádio na rede. Verifique o endereço e se ele está ligado e acessível.';
	@override String connectFailedListenPort({required Object port}) => 'A porta ${port} neste dispositivo já está em uso. Feche o que mais estiver escutando nela, ou mude a porta.';
	@override String connectFailedListen({required Object port}) => 'Não foi possível escutar na porta ${port}. Escolha uma porta de 1024 a 65535.';
	@override String connectFailedListenDetail({required Object port, required Object detail}) => 'Não foi possível escutar na porta ${port}: ${detail}';
	@override String get gpsdNoDevice => 'O gpsd não tem nenhum receptor GPS';
	@override String gpsdSaid({required Object message}) => 'O gpsd recusou: ${message}';
	@override String get gpsWaiting => 'Aguardando dados NMEA';
	@override String connectFailedReplyPort({required Object port}) => 'A porta ${port} neste dispositivo já está em uso, e as respostas chegam por ela. Feche o que mais estiver escutando nela — inclusive outro nó do PstRotator — ou mude a porta.';
	@override String get connectFailedTimeout => 'O rádio não respondeu a tempo. Verifique se ele está ligado e acessível.';
	@override late final _Translations$settings$station$models$pt_BR models = _Translations$settings$station$models$pt_BR._(_root);
	@override late final _Translations$settings$station$transports$pt_BR transports = _Translations$settings$station$transports$pt_BR._(_root);
	@override String get troubleshootingTitle => 'Se o rádio conecta mas não mostra frequência';
	@override String get ft891Troubleshooting => 'O rádio está recebendo comandos, mas não responde. Quase sempre é um destes casos:\n\n- **CAT RTS desligado no rádio, ou Manter RTS alto ligado.** Com o **CAT RTS** ligado (menu **05-08** do FT-891), o rádio fica em silêncio enquanto o RTS está baixo — pode responder uma vez quando a porta abre, e depois nada. Escolher a porta USB do próprio rádio liga **Manter RTS alto** nas Configurações Avançadas. Em um Digirig, SignaLink ou na maioria dos cabos caseiros o RTS é o PTT, e mantê-lo alto aciona seu transmissor: nesse caso, desligue o CAT RTS no rádio.\n- **A velocidade deve corresponder** ao CAT RATE do rádio (menu **05-06**). Se não corresponder, o rádio devolve lixo ou nada, e nunca um erro.\n- **Outro app pode estar usando a porta**: o WSJT-X, o fldigi e o rigctld a mantêm aberta.';
	@override String get yaesuBinaryTroubleshootingTitle => 'Se o rádio conecta mas não mostra frequência';
	@override String get yaesuBinaryTroubleshooting => 'Este rádio usa o CAT antigo de cinco bytes da Yaesu e não responde nada quando algo está errado. Quase sempre é um destes casos:\n\n- **O cabo precisa converter os níveis.** O conector CAT traseiro não é RS-232 nem USB; ele precisa de um CT-62 ou de um adaptador equivalente. Um cabo simples de áudio ou de dados não funciona para CAT.\n- **A velocidade deve corresponder** ao menu CAT RATE do rádio (**#14** em um FT-817, **#19** em um FT-857 ou FT-897). Se não corresponder, o rádio não devolve nada, e nunca um erro.\n- **Nunca deixe nada elevar RTS ou DTR nesta porta.** Na maioria dos cabos para estes rádios essas linhas são PTT e manipulação. Uma interface antiga alimentada pelo DTR é a exceção: para ela, ligue **Manter DTR alto** nas Configurações Avançadas.\n- **Outro app pode estar usando a porta**: o WSJT-X, o fldigi e o rigctld a mantêm aberta.\n\nEste driver foi escrito a partir da tabela CAT publicada pela Yaesu e ainda não foi testado com um destes rádios. Se funcionar só em parte, vale a pena relatar.';
	@override String get tenTecTroubleshootingTitle => 'Se o rádio conecta mas não mostra frequência';
	@override String get tenTecEagleTroubleshooting => '- **A porta USB-B traseira é a conexão CAT.** O rádio aparece como uma porta serial USB; no Windows ele precisa do driver USB to UART da Ten-Tec, que aparece no Gerenciador de Dispositivos como "USB to UART (COMx)".\n- **Outro app pode estar usando a porta**: o WSJT-X, o fldigi e o rigctld a mantêm aberta, e o atualizador de firmware da Ten-Tec também.\n- **Definir a largura do filtro pelo app tira esse controle do botão BW** até o rádio ser desligado e ligado de novo. É assim que o rádio funciona.\n\nEste driver foi escrito a partir do guia de referência do programador da Ten-Tec. Se funcionar só em parte, vale a pena relatar, com a versão do firmware que aparece no menu do rádio.';
	@override String get tenTecOrionTroubleshooting => '- **Use um cabo serial DB-9 direto** na porta SERIAL DATA, não um null-modem.\n- **Esta entrada mantém o RTS alto**, porque o Orion usa RTS e CTS como handshake. Em uma interface que aciona o PTT pelo RTS, como um Digirig, desligue Manter RTS alto nas Configurações Avançadas, ou o rádio transmite assim que o app conecta.\n- **CW pelo app precisa do keyer interno do rádio ligado.** Com ele desligado, o rádio ignora o que o app envia.\n- **Outro app pode estar usando a porta**: o WSJT-X, o fldigi e o rigctld a mantêm aberta.\n\nEste driver foi escrito a partir do guia de referência do programador da Ten-Tec e ainda não foi testado com um Orion. Se funcionar só em parte, vale a pena relatar, com a versão do firmware que aparece no menu do rádio.';
	@override String get tenTecNoCw => 'O firmware deste rádio não aceita CW do app. A Ten-Tec acrescentou isso no firmware 1.366 do Orion.';
	@override String get tenTecKeyerOff => 'O keyer interno do rádio está desligado, então ele ignora o CW enviado pelo app. Ligue o keyer no menu do rádio.';
	@override String get guohetecTroubleshootingTitle => 'Se o rádio conecta mas não mostra frequência';
	@override String get guohetecTroubleshooting => 'O Q900 tem dois protocolos CAT, e esta entrada usa o nativo em vez da imitação do FT-817. Escolha **Guohetec Q900** aqui, não um FT-817 — a imitação aceita menos comandos, e o rádio não diz qual está usando.\n\n- **O cabo USB-C é a conexão CAT**, e também conecta a placa de som. A velocidade não importa nele; a porta ignora o valor definido.\n- **Nunca deixe nada elevar RTS ou DTR nesta porta.** Em um cabo serial essas linhas são PTT e manipulação.\n- **Outro app pode estar usando a porta**: o WSJT-X, o fldigi e o rigctld a mantêm aberta.\n- **Um rádio de segunda geração se comporta de forma diferente** de um de primeira. Mantenha Menu pressionado e depois vá em About: HW 2.0 é a segunda geração.\n\nEste driver foi escrito a partir do protocolo publicado pelo fabricante e ainda não foi testado com um destes rádios. Se funcionar só em parte, vale a pena relatar.';
	@override String get thetisTroubleshootingTitle => 'Se o rádio não conecta, ou conecta mas não acompanha';
	@override String get thetisTroubleshooting => 'Isto se conecta ao **Thetis**, o programa que controla o rádio, não ao rádio em si: um ANAN não tem CAT próprio.\n\n- **O servidor CAT do Thetis precisa estar em execução.** No Thetis, em Setup → Serial/Network/Midi CAT → Network, marque **Server Running**. Não é o servidor TCI, que é outra coisa.\n- **A porta** é 13013, a menos que você a tenha alterado lá.\n- **De outro computador**, o servidor do Thetis precisa escutar no endereço de rede dele em vez de 127.0.0.1, e o firewall dele precisa liberar a porta.\n- **A potência nominal** é o que o rádio entrega com excitação máxima: 100 W na maioria dos ANANs, 200 W no 8000DLE, 10 W no 10E. O app define a potência como uma fração dela.\n- **As mensagens de CW saem pelo keyer CWX do Thetis.** Se alguma não sair, abra a janela CWX no Thetis e tente novamente.\n\nEsta entrada foi escrita a partir da referência CAT publicada do Thetis e ainda não foi testada com um rádio. Se funcionar só em parte, vale a pena relatar.';
	@override String get tciTroubleshootingTitle => 'Se o rádio não conecta, ou conecta mas não acompanha';
	@override String get thetisTciTroubleshooting => 'Isto se conecta ao **Thetis**, o programa que controla o rádio, via **TCI**, não ao rádio em si: um ANAN não tem CAT próprio. O **servidor TCI** do Thetis precisa estar em execução; ele é configurado no Setup do Thetis, separado do servidor CAT TCP/IP. O band scope precisa do Thetis 2.10.3.13 ou mais recente.';
	@override String get expertSdrTciTroubleshooting => 'Isto se conecta ao **ExpertSDR3**, o programa que controla o rádio, via **TCI**. O **servidor TCI** do ExpertSDR3 precisa estar ligado nas configurações dele.';
	@override String get tciTroubleshooting => '- **A porta** é 50001, a menos que você a tenha alterado lá. O ExpertSDR2 usava 40001.\n- **De outro computador**, o servidor precisa escutar no endereço de rede dele em vez de 127.0.0.1, e o firewall dele precisa liberar a porta.\n- **A potência nominal** é o que o rádio entrega com excitação máxima. O app define a potência como uma fração dela.\n\nEsta entrada foi escrita a partir da especificação TCI e ainda não foi testada com um rádio. Se funcionar só em parte, vale a pena relatar.';
	@override String get yaesuTroubleshootingTitle => 'Se o rádio conecta mas não mostra frequência';
	@override String get yaesuTroubleshooting => 'O rádio está recebendo comandos, mas não responde. Quase sempre é um destes casos:\n\n- **O CAT RTS deve estar em OFF no rádio.** Com ele ligado, o rádio espera uma linha de handshake que o app mantém baixa. Em um Digirig, SignaLink ou na maioria dos cabos caseiros essa mesma linha é o PTT, então elevá-la acionaria seu transmissor. Na porta USB do próprio rádio, **Manter RTS alto** nas Configurações Avançadas é a alternativa. O local dessa configuração varia conforme o modelo (menu **05-08** em um FT-891).\n- **A velocidade deve ser a mesma** do menu CAT RATE do rádio. Se for diferente, o rádio devolve lixo ou nada, e nunca um erro.\n- **Outro app pode estar usando a porta**: WSJT-X, fldigi e rigctld a mantêm aberta.\n- **Os modos seguem a tabela do FT-891.** A maior parte da linha Yaesu segue a mesma tabela, mas um rádio que numera seus modos de outra forma vai mostrar e definir o modo errado nesses casos. A frequência não é afetada.';
	@override String get ftdx3000Troubleshooting => '**O menu 037 CAT SELECT deve estar em USB** para CAT pela porta USB do rádio; em RS232C, o CAT fica no conector traseiro.\n\nEsta entrada foi escrita a partir da documentação CAT publicada e ainda não foi testada com um FTDX3000. Se funcionar só em parte, vale a pena relatar.';
	@override String get yaesuRs232Troubleshooting => 'O rádio está recebendo comandos, mas não responde. Quase sempre é um destes casos:\n\n- **O conector CAT é RS-232.** Ele precisa de um adaptador USB-serial e de um cabo DB-9 direto — um cabo null-modem inverte as linhas, e o rádio nunca recebe nada.\n- **O CAT RTS deve estar em OFF no rádio.** Com ele ligado, o rádio espera uma linha de handshake que o app mantém baixa, a menos que **Manter RTS alto** esteja ligado nas Configurações Avançadas.\n- **A velocidade deve ser a mesma** do menu CAT RATE do rádio. Se for diferente, o rádio devolve lixo ou nada, e nunca um erro.\n- **Outro app pode estar usando a porta**: WSJT-X, fldigi e rigctld a mantêm aberta.\n\nEsta entrada foi escrita a partir da documentação CAT publicada e ainda não foi testada com um destes rádios. Se funcionar só em parte, vale a pena relatar.';
	@override String get yaesuUsbTroubleshooting => 'O rádio está recebendo comandos, mas não responde. Quase sempre é um destes casos:\n\n- **Use a primeira das duas portas USB do rádio.** O CAT normalmente fica na primeira (a porta COM **Enhanced** no Windows); a segunda (**Standard**) é para PTT e manipulação. O seletor aponta para a primeira sempre que consegue distinguir as duas.\n- **CAT RTS desligado no rádio, ou Manter RTS alto ligado.** Com o menu **CAT RTS** do rádio ligado, ele fica em silêncio enquanto o RTS está baixo — pode responder uma vez quando a porta abre, e depois nada. Escolher a porta USB do próprio rádio liga **Manter RTS alto** nas Configurações Avançadas. Em um Digirig, SignaLink ou na maioria dos cabos caseiros o RTS é o PTT, e mantê-lo alto aciona seu transmissor: nesse caso, desligue o CAT RTS no rádio.\n- **A velocidade deve ser a mesma** do menu CAT RATE do rádio. Se for diferente, o rádio devolve lixo ou nada, e nunca um erro.\n- **Outro app pode estar usando a porta**: WSJT-X, fldigi e rigctld a mantêm aberta.';
	@override String get k4SerialNotes => 'Conecte a entrada USB-B (PC) traseira do K4. Tanto USB-PC1 quanto USB-PC2 servem para CAT; escolha uma porta que não esteja em uso e use a mesma velocidade da configuração Serial USB-PCn: Baud Rate dela no rádio. Este app já preenche 38400; mude se necessário. Outro app deve usar a outra porta ou a Ethernet.\n\nEsta conexão controla o rádio e seus keyers; ela não envia áudio para este app.';
	@override String get k4TcpNotes => 'Conecte a entrada Ethernet do K4 à sua rede local. Insira o nome de host ou o endereço IP dele e a porta CAT 9200. Este app usa o mesmo host na porta fixa 9201 quando um panadapter ou waterfall está visível; mudar a porta CAT não muda a porta do espectro.\n\nO espectro mostra o receptor principal. Os controles de zoom, ajuste de referência e velocidade afetam apenas a exibição neste app. Streaming de áudio não é suportado.';
	@override String get k4PowerTimeout => 'A potência do K4 não foi alterada porque o rádio não confirmou sua faixa de potência de saída. Tente novamente.';
	@override String get k4RemoteNotes => 'Habilite o acesso remoto no seu K4 e insira a senha de rede dele. Main e Sub compartilham uma única conexão criptografada para controle do rádio e espectro. A porta padrão é 9204; insira sua porta redirecionada ao conectar remotamente.\n\nReprodução de áudio e streaming de microfone não são suportados.';
	@override String get k4ReceiverMain => 'Main';
	@override String get k4ReceiverSub => 'Sub';
	@override String get k4SubReceiverOff => 'O receptor Sub do K4 está desligado';
	@override String get k4RemotePasswordRequired => 'Insira a senha de rede do K4 para conectar com segurança.';
	@override String get k4RemoteHandshakeFailed => 'O K4 não conseguiu estabelecer uma conexão segura. Verifique a senha de rede e as configurações de acesso remoto dele.';
	@override String get k4RemoteUnreachable => 'Não foi possível acessar a conexão segura do K4. Verifique o endereço, a porta e as configurações de acesso remoto dele.';
	@override String get k4PowerRange => 'A potência do K4 deve ser de 0,1–110 W, ou de 0,0001–0,01 W quando a saída em miliwatts do transverter estiver ativa.';
	@override String get k3CwVoxOff => 'O VOX está desligado para CW, então o rádio só emite o sidetone. Toque em VOX no rádio para ir para o ar.';
	@override String get elecraftTroubleshootingTitle => 'Se o rádio conecta mas não mostra frequência';
	@override String get elecraftTroubleshooting => 'Os rádios Elecraft usam o CAT da Kenwood, e um KX2 e um KX3 já foram testados assim — VFO nos dois sentidos, mudança de modo e batimento zero em CW, tudo funcionando.\n\nSe o rádio não responder, quase sempre é um destes casos:\n\n- **A velocidade deve ser a mesma** da taxa definida em **RS232** no menu do rádio. Eles vêm de fábrica em 38400. Se for diferente, o rádio devolve lixo ou nada, e nunca um erro.\n- **Outro app pode estar usando a porta**: WSJT-X, fldigi e rigctld a mantêm aberta.\n\n**Se a frequência estiver certa mas o modo errado**, avise a gente. As entradas do KX2 e do KX3 leem o modo de uma posição na resposta de status do rádio que fixamos com base nos rádios que vimos, e um firmware que o coloque em outro lugar só chega ao nosso conhecimento por um relato.\n\nDo K3 ainda não recebemos nenhum relato, de que funciona ou de que não funciona, então, por favor, conte o que acontece se você usar um. O K4 tem sua própria entrada.';
	@override String get lab599TroubleshootingTitle => 'Se o rádio conecta mas não mostra frequência';
	@override String get lab599Troubleshooting => 'A linha TX-500 usa o CAT da Kenwood. Frequência e modo foram testados através de um LiNK500MP; potência e medidores foram escritos a partir da referência CAT da Lab599, então, por favor, relate o que acontecer, funcionando ou não.\n\n- **A velocidade deve ser a mesma** da configuração CAT do rádio, 9600 a menos que você tenha mudado. Se for diferente, o rádio devolve lixo ou nada, e nunca um erro.\n- **Escolha o protocolo CAT no rádio.** TS-2000 cobre frequência, modo e potência. LAB599 também permite que o app mude o rádio para DIG, veja-o transmitir em DIG e leia a tensão de alimentação dele.\n- **Através de um LiNK500MP**, mantenha pressionado o botão do VFO por cerca de três segundos para passar o controle CAT à interface.\n- **Defina o modo do LiNK500MP para a conexão**: Modo 3 para Bluetooth, Modo 4 para Bluetooth LE. Em qualquer outro modo, uma busca por Bluetooth LE não o encontra.\n- **Por Bluetooth**, o LiNK500MP pareia como duas portas seriais e só uma delas leva o CAT. Se o rádio ficar em silêncio, escolha a outra.';
	@override String get lab599TroubleshootingIos => 'A linha TX-500 usa o CAT da Kenwood. Frequência e modo foram testados através de um LiNK500MP; potência e medidores foram escritos a partir da referência CAT da Lab599, então, por favor, relate o que acontecer, funcionando ou não.\n\n- **Coloque o LiNK500MP no Modo 4**, o modo Bluetooth LE dele, antes de procurá-lo. Em qualquer outro modo, um iPhone ou iPad não consegue encontrá-lo.\n- **Passe o controle CAT ao LiNK500MP**: mantenha pressionado o botão do VFO do rádio por cerca de três segundos.\n- **Escolha o protocolo CAT no rádio.** TS-2000 cobre frequência, modo e potência. LAB599 também permite que o app mude o rádio para DIG, veja-o transmitir em DIG e leia a tensão de alimentação dele.';
	@override String get rgoTroubleshootingTitle => 'Se o rádio conecta mas não mostra frequência';
	@override String get rgoTroubleshooting => 'O RGO ONE usa o CAT da Kenwood pela porta USB, com firmware 1.11 ou posterior (o menu 37 mostra o seu). Frequência, modo, transmissão, potência, S-meter e manipulação de CW foram todos testados no rádio.\n\n- **Use a porta USB.** Ela aparece como uma porta serial e responde em qualquer velocidade: o menu 22 define a velocidade apenas da porta CAT TTL traseira.\n- **Deixe Manter RTS alto e Manter DTR alto desligados** (nas Configurações Avançadas). Com os menus 32 e 33 ligados, o rádio manipula CW pelo DTR e transmite pelo RTS.\n- **Outro app pode estar usando a porta**: WSJT-X, fldigi e rigctld a mantêm aberta.';
	@override String get kenwoodTroubleshootingTitle => 'Se o rádio conecta mas não mostra frequência';
	@override String get kenwoodTroubleshooting => 'Este driver foi comprovado com o TS-590SG e o TS-480 da Kenwood, o QMX e o QCX-mini da QRP Labs e o KX2 e o KX3 da Elecraft. O resto da linha foi escrito a partir de referências CAT publicadas, então, por favor, relate o que acontecer, funcionando ou não.\n\nSe o rádio não responder, quase sempre é um destes casos:\n\n- **A velocidade deve ser a mesma** do menu CAT do rádio. Se for diferente, o rádio devolve lixo ou nada, e nunca um erro.\n- **Outro app pode estar usando a porta**: WSJT-X, fldigi e rigctld a mantêm aberta.\n- **Alguns rádios precisam do CAT habilitado** no menu antes de responder qualquer coisa.\n- **Rádios Kenwood esperam pelo RTS**: a porta CAT deles o usa como handshake, então Manter RTS alto (nas Configurações Avançadas) precisa estar ligado. Uma conexão criada antes de essa opção vir ligada por padrão pode estar com ela desligada. Em um Digirig ou outro cabo que aciona o PTT pelo RTS, desligue-a, ou o rádio transmite.\n\n**Vários front-ends SDR usam este mesmo protocolo**, então vale a pena tentar esta entrada para eles também; os rádios Elecraft estão listados à parte, em Elecraft. Se a frequência estiver certa mas o modo estiver errado ou faltando, essa é a única parte que varia ao longo da linha — o app deduz o modo a partir do rádio e, se não conseguir, pergunta diretamente, então o modo pode simplesmente demorar a aparecer.';
	@override String get statusConnected => 'Conectado';
	@override String get statusLost => 'Desconectado';
	@override String get notConfigured => 'Não configurado';
	@override String get currentConfiguration => 'Configuração Atual';
	@override String so2rRadioName({required Object radio, required Object name}) => '${radio}: ${name}';
	@override String get so2rQueueMessages => 'Mensagens entram na fila em vez de interromper';
	@override String get so2rQueueMessagesDescription => 'Com dois rádios, uma mensagem para um deles espera enquanto o outro está transmitindo, em vez de interrompê-lo.';
	@override String get so2rSwitch => 'Chave SO2R';
	@override String so2rSwitchBuiltIn({required Object radio}) => 'Integrada em ${radio}';
	@override String get so2rSwitchComputer => 'Este Computador';
	@override String get so2rSwitchSettings => 'Configurações da chave SO2R';
	@override String get so2rStereo => 'Estéreo: Rádio A à esquerda, Rádio B à direita';
	@override String get so2rListenWhileTransmitting => 'Escutar o outro rádio durante a transmissão';
	@override String get noRadioBSelected => 'Nenhum Rádio B selecionado';
	@override String get radioMode => 'Modo do Rádio';
	@override String get keyerNotSupported => 'Não suportado pelo rádio atual';
	@override String get catControlPreferences => 'Preferências de Controle CAT';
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
	@override String get equipmentInventory => 'Inventário de Equipamentos';
	@override String get equipmentInUse => 'Controles de Rádio';
	@override String get noTransceiver => 'Nenhum';
	@override String get peerRadioNotAvailable => 'Indisponível';
	@override String peerRadioOnDevice({required Object device}) => 'Em ${device}';
	@override String peerRadioElsewhereTitle({required Object radio}) => '${radio} está em outro dispositivo';
	@override String peerRadioElsewhereMessage({required Object device}) => 'Este rádio está conectado a ${device}. A conexão e as configurações dele são definidas nesse dispositivo.';
	@override String get antennaInUse => 'Antena em Uso';
	@override String get loggedKey => 'Manipulador em Uso';
	@override String get chooseLocationSource => 'Escolher de onde vem a localização';
	@override String locationFromThis({required Object name}) => 'Obter a localização de ${name}';
	@override late final _Translations$settings$station$systemLocation$pt_BR systemLocation = _Translations$settings$station$systemLocation$pt_BR._(_root);
	@override String get scopeInUse => 'Origem do Espectro';
	@override String get scopeRadiosOwn => 'O scope do próprio rádio';
	@override String get split => 'Split';
	@override String get splitSwap => 'Trocar A/B';
	@override String get splitCopy => 'Copiar A para B';
	@override String get splitMode => 'Modo';
	@override String get splitNormal => 'Normal';
	@override String get splitNormalDetail => 'Normal (RX em A, TX e sintonia em B)';
	@override String get splitRunning => 'Run';
	@override String get splitRunningDetail => 'Run (RX e sintonia em A, TX em B)';
	@override String get secondReceiver => 'Segundo Receptor';
	@override String get secondReceiverFollows => 'Segundo Receptor Segue';
	@override String get secondReceiverFollowsNothing => 'Nada, sintonizado à parte';
	@override String get secondReceiverFollowsReceive => 'A frequência de recepção';
	@override String get secondReceiverFollowsTransmit => 'A frequência de transmissão';
	@override String get keyInUse => 'Manipulação de CW';
	@override String get phoneKeying => 'Manipulação de Fonia';
	@override String get phoneKeyingNone => 'Nenhuma';
	@override String phoneKeyingRadio({required Object radio}) => 'Memórias em ${radio}';
	@override String get phoneKeyingComputer => 'Áudio neste computador';
	@override String get phoneKeyingComputerWords => 'Áudio e palavras neste computador';
	@override String get phoneKeyingOff => 'A manipulação de fonia está desligada';
	@override String get computerVoiceSettings => 'Áudio do Computador';
	@override String get cwKeyingOptions => 'Opções de Manipulação de CW';
	@override String get noneSelected => 'Nenhum';
	@override String get moreSettings => 'Mais Configurações';
	@override String get icomCivTroubleshootingTitle => 'Se aparecerem duas portas seriais para o mesmo rádio';
	@override String get icomCivTroubleshooting => 'Vários rádios Icom, entre eles o IC-705, apresentam **duas** portas seriais USB ao mesmo tempo (a Icom as chama de Port A e Port B), ambas configuradas como CI-V por padrão. Nem este app nem seu sistema operacional conseguem distingui-las além disso: o mesmo ID de fabricante/produto USB simplesmente aparece duas vezes, às vezes marcado aqui com o sufixo `#2`. **A Port A costuma ser a certa** — normalmente a primeira que seu sistema operacional ou navegador lista, e quando este app consegue distinguir as duas portas, ele marca essa como sugerida. Se os comandos saem e o rádio nunca responde, tente a outra porta em seguida.';
	@override String get civAddressTroubleshootingTitle => 'Se o rádio nunca responde';
	@override String get civAddressTroubleshooting => '- **O endereço CI-V deve ser o mesmo** do menu do rádio. Esta entrada já preenche o endereço de fábrica do modelo, mas é justamente em um rádio que compartilha um barramento CI-V que ele costuma ser alterado. Um quadro enviado ao endereço errado é ignorado em silêncio, o que parece exatamente um cabo com defeito.\n- **A velocidade deve ser a mesma** do CI-V BAUD RATE do rádio (no USB, CI-V USB Baud Rate). Coloque no rádio o mesmo número mostrado aqui, **não Auto**. Em Auto, alguns rádios, entre eles o IC-7300, conectam e depois param de responder após cerca de um minuto.\n- **Outro app pode estar usando a porta**: WSJT-X, fldigi e rigctld a mantêm aberta.';
	@override String civAddressFixedSpeedTroubleshooting({required Object speed}) => '- **O endereço CI-V deve ser o mesmo** do menu do rádio. Esta entrada já preenche o endereço de fábrica do modelo, mas é justamente em um rádio que compartilha um barramento CI-V que ele costuma ser alterado. Um quadro enviado ao endereço errado é ignorado em silêncio, o que parece exatamente um cabo com defeito.\n${speed}\n- **Outro app pode estar usando a porta**: WSJT-X, fldigi e rigctld a mantêm aberta.';
	@override String get icomUsbSpeedFollows => '- **Não há velocidade a definir.** Por USB, este rádio fala na velocidade que o computador usar, e esta entrada sempre usa 115200, a velocidade de que o scope precisa.';
	@override String get ic7610UsbSpeed => '- **Defina CI-V USB Baud Rate para 115200**, a velocidade que esta entrada sempre usa, já que o scope precisa dela — **não Auto**. Um rádio em qualquer outra velocidade responde com silêncio.';
	@override String get civTransceiveTitle => 'Se o app demora a acompanhar o rádio';
	@override String get civTransceive => 'Se o app leva vários segundos para mostrar uma mudança de frequência ou modo feita no rádio, ligue a configuração **CI-V Transceive** do rádio (na maioria dos modelos atuais, em SET > Connectors > CI-V). Com ela ligada, o rádio informa cada mudança no momento em que ela acontece. Com ela desligada, o app só vê uma mudança na próxima vez que pergunta, a cada poucos segundos.';
	@override String get ic7300Mk2Note => '\n- O **IC-7300 MK2** vem de fábrica no endereço `B6`, não no `94` preenchido aqui — escolha a entrada IC-7300 MK2.';
	@override String get ic705PortNote => '\n- O **IC-705** apresenta duas portas seriais USB, ambas com o nome do rádio. O CI-V fica na **primeira** delas, para a qual o seletor aponta sempre que consegue distinguir as duas.';
	@override String get ic7760PortNote => '\n- O **IC-7760** usa CI-V na **Port A** das duas portas seriais USB que apresenta.';
	@override String get x6100PortNote => '\n- O **X6100** usa CI-V na porta **DEV** — a segunda das duas portas seriais que apresenta, e é para ela que o seletor aponta.';
	@override String get rigctldTroubleshootingTitle => 'Se o app não consegue conectar';
	@override String get rigctldTroubleshooting => 'Isto conecta a um **daemon rigctld que você mesmo executa**, não diretamente ao rádio — o backend do Hamlib fala com o rádio e suporta centenas de modelos.\n\n- **O daemon já deve estar em execução**, ex. `rigctld -m 1035 -r /dev/ttyUSB0`. Encontre o número do modelo do seu rádio com `rigctl -l`.\n- **De outra máquina**, inicie-o com `-T 0.0.0.0`: por padrão o rigctld só aceita conexões da máquina em que está em execução.\n- **A porta** é 4532, a menos que você tenha iniciado o daemon com `-t`.\n- Depois de conectado, uma frequência ausente geralmente significa que o próprio daemon não consegue acessar o rádio. Teste com `rigctl -m 2 f` na máquina do daemon.';
	@override String get flrigTroubleshootingTitle => 'Se o app não consegue conectar';
	@override String get flrigTroubleshooting => 'Isto conecta a um **programa flrig que você mesmo executa**, não diretamente ao rádio — o flrig conversa com o rádio e suporta a maioria das marcas e modelos.\n\n- **O flrig já deve estar em execução**, com o rádio dele configurado e conectado.\n- **A porta** é 12345, a menos que você a tenha mudado na configuração do flrig (Config → Setup → Server).\n- **De outra máquina**, verifique se o servidor do flrig está acessível. Ele escuta em todas as interfaces, mas seu firewall pode não concordar.\n- Depois de conectado, uma frequência ausente geralmente significa que o próprio flrig não consegue acessar o rádio. Verifique se o display do flrig está acompanhando o dial.';
	@override String get hrdTroubleshootingTitle => 'Se o app não consegue conectar';
	@override String get hrdTroubleshooting => 'Isto conecta ao **Rig Control do Ham Radio Deluxe, em execução no seu computador**, não diretamente ao rádio — o HRD conversa com o rádio.\n\n- **O Rig Control já deve estar em execução** e conectado ao rádio.\n- **O servidor IP dele deve estar habilitado.** O Rig Control só conversa com outros programas por meio dele.\n- **A porta** é 7809, a menos que você a tenha mudado nas configurações do servidor IP.\n- **De outra máquina**, verifique se seu firewall deixa a conexão passar.\n\nEsta entrada foi escrita a partir de descrições publicadas do protocolo do HRD e não foi testada com o HRD. Se funcionar só em parte, vale a pena relatar.';
	@override String get n3fjpTroubleshootingTitle => 'Se o app não consegue conectar';
	@override String get n3fjpTroubleshooting => 'Isto conecta a **um programa de registro N3FJP em execução no seu computador**, não diretamente ao rádio — o N3FJP conversa com o rádio.\n\n- **A API do programa deve estar ligada**: em Settings → Application Program Interface, marque **TCP API Enabled**.\n- **A porta** é 1100, a menos que você a tenha mudado lá.\n- **O N3FJP precisa ter uma interface de rádio configurada** para acompanhar ou sintonizar o rádio. Sem ela, ele informa apenas o que é digitado na janela de entrada dele.\n- O N3FJP informa apenas banda, modo e frequência: nada de potência nem de estado de transmissão.\n\nEsta entrada foi escrita a partir da API publicada do N3FJP e não foi testada com o N3FJP. Se funcionar só em parte, vale a pena relatar.';
	@override String get commanderTroubleshootingTitle => 'Se o app não consegue conectar';
	@override String get commanderTroubleshooting => 'Isto conecta ao **DXLab Commander, em execução no seu computador**, não diretamente ao rádio — o Commander conversa com o rádio.\n\n- **O Commander já deve estar em execução** e conectado ao rádio.\n- **O serviço de rede dele deve estar ligado**: o botão **Net Serv** no painel Radio da janela Configuration do Commander.\n- **A porta** é 52002, a terceira porta do bloco que começa na **Base Port** do Net Serv (52000, a menos que você a tenha mudado).\n- **De outra máquina**, verifique se seu firewall deixa a conexão passar.\n\nEsta entrada foi escrita a partir das mensagens TCP publicadas do Commander e não foi testada com o Commander. Se funcionar só em parte, vale a pena relatar.';
	@override String get ic705TroubleshootingTitle => 'Se o rádio nunca responde';
	@override String get ic705Troubleshooting => 'O rádio tem uma **única** sessão de controle remoto. Quando o login é ignorado, quase sempre há outra coisa usando essa sessão.\n\n- **Feche qualquer outro cliente.** O wfview ou o RS-BA1 conectado ao mesmo rádio ocupa essa única sessão, e o login aqui é simplesmente ignorado enquanto isso.\n- **Verifique as configurações de rede do rádio.** O WLAN deve estar ligado, o rádio deve estar na mesma rede e a função de controle remoto (Network) dele deve estar habilitada.\n- **As portas devem corresponder** à Control Port e à Serial Port (UDP) do rádio, ou às portas redirecionadas para elas. Uma porta errada é recebida com silêncio, igual a um rádio desligado.\n- **Desligue e ligue o WLAN do rádio** se ele continuar travado. Isso resolve de forma confiável uma sessão presa no rádio.\n\nUma **senha errada é recusada explicitamente**, não recebida com silêncio. Se você chegou aqui em vez de ver uma mensagem de "rejeitado", o problema não é a senha.';
	@override String get icomLanTroubleshooting => 'O rádio tem uma **única** sessão de controle remoto. Quando o login é ignorado, quase sempre há outra coisa usando essa sessão.\n\n- **Feche qualquer outro cliente.** O wfview, o RS-BA1 ou o Remote Utility da Icom conectado ao mesmo rádio ocupa essa única sessão, e o login aqui é simplesmente ignorado enquanto isso.\n- **Verifique as configurações de rede do rádio.** A porta LAN dele deve estar conectada à mesma rede deste dispositivo, o **Network Control** deve estar ligado, e o nome de usuário e a senha devem estar configurados como um usuário de rede no rádio.\n- **As portas devem corresponder** à Control Port e à Serial Port (UDP) do rádio, ou às portas redirecionadas para elas. Uma porta errada é recebida com silêncio, igual a um rádio desligado.\n- **Se conectar mas nunca responder**, o endereço CI-V aqui deve corresponder ao menu CI-V ADDRESS do rádio. Esta entrada já vem preenchida com o endereço de fábrica do modelo.\n- **Desligue e ligue o rádio** se ele continuar travado.';
	@override String get statusStale => 'Sem resposta';
	@override String get statusDisconnected => 'Não conectado';
	@override String get statusConnecting => 'Conectando…';
	@override String get statusDisconnecting => 'Desconectando…';
	@override String get statusError => 'Falha na conexão';
	@override String get currentRadioSettings => 'Configurações atuais do rádio';
	@override String get antennaBands => 'Bandas';
	@override String get antennaType => 'Tipo de antena';
	@override String get antennaTypeRequired => 'Escolha um tipo de antena';
	@override late final _Translations$settings$station$antennaTypes$pt_BR antennaTypes = _Translations$settings$station$antennaTypes$pt_BR._(_root);
	@override String get keyType => 'Tipo de manipulador';
	@override String get keyTypeRequired => 'Escolha um tipo de manipulador';
	@override late final _Translations$settings$station$keyTypes$pt_BR keyTypes = _Translations$settings$station$keyTypes$pt_BR._(_root);
	@override String get softwareIntermediaries => 'Programas Intermediários';
	@override String get otherBrands => 'Outras Marcas';
	@override String get otherEquipment => 'Outros Equipamentos (Antenas, Manipuladores, etc.)';
	@override String get developmentTools => 'Ferramentas de Desenvolvimento';
	@override String get newAntenna => 'Nova Antena';
	@override String get newKey => 'Novo Manipulador';
	@override String get newKeyer => 'WinKeyer (K1EL ou compatível)';
	@override String get newMidiController => 'Controlador MIDI';
	@override String get newGpsReceiver => 'Receptor GPS (USB, Serial ou Rede)';
	@override String get newGpsd => 'gpsd (GPS Daemon)';
	@override late final _Translations$settings$station$midi$pt_BR midi = _Translations$settings$station$midi$pt_BR._(_root);
	@override String keyViaRadio({required Object radio}) => 'Keyer CAT em ${radio}';
	@override String keyOnDevice({required Object device}) => 'Manipulador em ${device}';
	@override String get trackStationInfo => 'Registrar Informações da Estação em cada QSO';
	@override String get includeStationInfoInAdif => 'Incluir nas exportações ADIF';
	@override String get whatToTrack => 'O que registrar?';
	@override String get trackFieldRig => 'Rádio';
	@override String get trackFieldPower => 'Potência';
	@override String get watts => 'Watts';
	@override String get trackFieldAntenna => 'Antena';
	@override String get trackFieldKey => 'Manipulador de CW';
	@override String get placeholderConnectDelay => 'Atraso de conexão (ms)';
	@override String get placeholderConnectDelayDescription => 'Quanto tempo leva o handshake simulado. Em branco ou 0 conecta na hora.';
	@override String get placeholderDropAfter => 'Cair após (segundos)';
	@override String get placeholderDropAfterDescription => 'Fecha a conexão sozinho, para testar o caminho de reconexão. Em branco ou 0 nunca cai.';
	@override String get placeholderFailConnect => 'Sempre falhar ao conectar';
	@override String get placeholderConnectFailure => 'Este equipamento foi instruído a recusar a conexão';
	@override String get placeholderFreq => 'Frequência (kHz)';
	@override String get placeholderFreqDescription => 'Onde este rádio começa. Depois, ele informa de volta o que o app sintonizar nele.';
	@override String get placeholderMode => 'Modo';
	@override String get placeholderModeDescription => 'O modo em que este rádio começa, ex. USB, CW, FT8.';
	@override String get placeholderPower => 'Potência (watts)';
	@override String get placeholderPurpose => 'Use este rádio para registrar nos logs qual rádio você está usando';
	@override String get placeholderReplyDelay => 'Atraso de resposta (ms)';
	@override String get placeholderReplyDelayDescription => 'Quanto tempo este rádio leva para informar de volta uma alteração. Em branco ou 0 responde na hora.';
	@override String get cwKeyerField => 'Keyer de CW via CAT';
	@override String get cwKeyerFieldDescription => 'Se este rádio manipula CW a partir de texto via CAT. Desligado para um rádio que o app não conhece.';
	@override String get voiceMemories => 'Memórias de voz';
	@override String get voiceMemoriesDescription => 'Quantas memórias de voz o rádio reproduz via CAT. 0 para nenhuma.';
	@override String get voiceMemoriesInvalid => 'Um número inteiro, 0 ou mais';
	@override String get provides => 'Fornece';
	@override String get providesScope => 'Scope de Banda';
	@override String get providesKeyer => 'Keyer de CW';
	@override String get providesVoice => 'Keyer de Voz';
	@override String get providesSwitch => 'Chave de Antenas';
	@override String get providesRotator => 'Rotor';
	@override String get providesAudioMixer => 'Mixer de Áudio';
	@override String get providesSo2rController => 'Controlador SO2R';
	@override String get providesAntenna => 'Antena';
	@override String get providesKey => 'Manipulador de CW';
	@override String get yaesuMeterCapture => 'Capturar leituras dos medidores';
	@override String get yaesuBinaryMeterCaptureDescription => 'Lê o medidor de potência de saída e o indicador de ROE alta do rádio durante a transmissão e grava os valores brutos no log. Serve para montar a escala que a Yaesu não publica — os valores não são mostrados como medidores.';
	@override String get kenwoodMeterCaptureDescription => 'Lê o S-meter do rádio durante a recepção e os medidores de potência, ROE, COMP e ALC durante a transmissão, e grava os valores brutos no log. Serve para montar as escalas que a Kenwood não publica.';
	@override String get yaesuMeterCaptureDescription => 'Lê os medidores de PO, ROE e ALC do rádio durante a transmissão e grava os valores brutos no log. Serve para montar a escala que a Yaesu não publica — os valores não são mostrados como medidores.';
	@override String get telemetryInterval => 'Intervalo de leitura dos medidores (ms)';
	@override String get telemetryIntervalDescription => 'Com que frequência ler os medidores do rádio enquanto ele transmite. Deixe em branco para o mais rápido que esta conexão suporta, até 200 ms.';
	@override String telemetryIntervalInvalid({required Object min, required Object max}) => 'Um número inteiro de milissegundos, de ${min} a ${max}';
	@override String get pollInterval => 'Intervalo de consulta em repouso (ms)';
	@override String pollIntervalDescription({required Object fallback}) => 'Com que frequência perguntar ao rádio a frequência e o modo enquanto nenhum dos dois muda. Deixe em branco para ${fallback} ms.';
	@override String pollIntervalInvalid({required Object min, required Object max}) => 'Um número inteiro de milissegundos, de ${min} a ${max}';
	@override String get ratedPower => 'Potência nominal (W)';
	@override String get ratedPowerDescription => 'O que este rádio entrega com excitação máxima. O programa SDR dele define a potência como uma fração desse valor. Deixe em branco para 100 W.';
	@override String ratedPowerInvalid({required Object max}) => 'Um número inteiro de watts, de 1 a ${max}';
	@override String get advancedSettings => 'Configurações Avançadas';
	@override String get placeholderSwr => 'Leitura de ROE';
	@override String get placeholderSwrDescription => 'O que este rádio informa no medidor de ROE durante a transmissão. Acima de 1,8, o painel avisa.';
	@override String get placeholderSwrInvalid => 'Um número, 1 ou mais';
	@override String get keyerNone => 'Nenhum';
	@override String get cwDialect => 'Dialeto de manipulação CW';
	@override String get cwDialectDescription => 'Qual formato do comando KY este rádio aceita. Nenhum significa sem manipulação CW via CAT.';
	@override String get cwDialectKenwood => 'Kenwood (KY, preenchido até 24)';
	@override String get cwDialectElecraft => 'Elecraft (KY texto)';
	@override String get voiceDialect => 'Dialeto do keyer de voz';
	@override String get voiceDialectDescription => 'Como este rádio reproduz suas memórias de voz via CAT. Nenhum significa sem memórias de voz via CAT. Com um dialeto e sem quantidade, vale a quantidade padrão do dialeto.';
	@override String get voiceDialectPb => 'Kenwood (PB, estilo TS-590)';
	@override String get voiceDialectK4 => 'Elecraft K4 (PB e DA)';
	@override String get voiceDialectKx => 'Elecraft KX2/KX3 (toques de botão)';
	@override String get voiceDialectK3 => 'Elecraft K3/K3S com KDVR3 (toques de botão)';
	@override String get placeholderDiagnostic => 'Simulado';
	@override String get placeholderWholeNumberInvalid => 'Deve ser um número inteiro, 0 ou mais';
	@override String get placeholderFreqInvalid => 'Deve ser uma frequência em kHz, maior que zero';
	@override String get placeholderModeInvalid => 'Deve ser um nome de modo, ex. USB, CW, FT8';
	@override String get simulatedSwitchAntennas => 'Antenas';
	@override String get simulatedSwitchRadios => 'Portas de rádio';
	@override String simulatedSwitchCountInvalid({required Object min, required Object max}) => 'Um número inteiro, de ${min} a ${max}';
	@override String get switchLayout => 'Layout';
	@override String get switchLayoutDescription => 'Em qual lado da chave seus rádios estão conectados.';
	@override String get switchLayoutRequired => 'Escolha como a chave está ligada';
	@override String switchCommandRefused({required Object command, required Object code}) => 'A chave recusou "${command}" (erro ${code})';
	@override String get switchBusyTransmitting => 'Essa porta está transmitindo — antena não alterada';
	@override String get switchNoAntenna => 'Nenhuma';
	@override String switchLayoutSides({required Object antennas, required Object radios}) => '${antennas} Antenas, ${radios} Rádios';
	@override String switchLayoutSidesOneRadio({required Object antennas}) => '${antennas} Antenas, 1 Rádio';
	@override String switchLayoutSidesOneAntenna({required Object radios}) => '1 Antena, ${radios} Rádios';
	@override String get switchCommonPort => 'Comum';
	@override String get dcnAddress => 'Endereço do dispositivo';
	@override String get dcnAddressDescription => 'O endereço definido nas chaves DIP do módulo. Um módulo de relé coaxial sai de fábrica com 2.';
	@override String get dcnAddressRequired => 'Deve ser um endereço de dispositivo de 1 a 99';
	@override String switchPortLabel({required Object port}) => 'Porta ${port}';
	@override String get switchPortAutoHint => 'segue os dados de banda';
	@override String get switchPortTransmittingHint => 'transmitindo — não é possível mudar agora';
	@override String get switchCurrentStateHeader => 'Estado Atual';
	@override String get switchCurrentStateDescription => 'Em qual antena cada porta de rádio está agora. As alterações têm efeito imediato.';
	@override String get switchWiringHeader => 'Ligações';
	@override String get switchWiringDescription => 'Dê a cada porta de antena o nome pelo qual você a conhece e escolha qual das suas antenas está nela.';
	@override String get switchPortNamePlaceholder => 'O nome que você dá a ela';
	@override String get switchPortAntenna => 'Antena';
	@override String get switchPortInhibitedHint => 'transmissão inibida';
	@override String get rotatorAxes => 'Eixos';
	@override String get rotatorAxesDescription => 'Se o rotor gira só em azimute, ou também em elevação (um G-5500 ou similar).';
	@override String get rotatorAxesAzimuth => 'Só azimute';
	@override String get rotatorAxesAzimuthElevation => 'Azimute e elevação';
	@override String get rotatorAzimuthOffset => 'Deslocamento de azimute';
	@override String get rotatorAzimuthOffsetDescription => 'Graus a somar ao que o controlador lê, quando o zero dele não é o norte verdadeiro. Os giros são corrigidos de acordo.';
	@override String get rotatorElevationOffset => 'Deslocamento de elevação';
	@override String get rotatorAzimuthMin => 'Azimute mínimo';
	@override String get rotatorAzimuthMax => 'Azimute máximo';
	@override String get rotatorAzimuthMaxDescription => 'Nos graus do próprio controlador. Acima de 360 para um rotor com sobreposição, que então faz o giro mais curto.';
	@override String get rotatorElevationMin => 'Elevação mínima';
	@override String get rotatorElevationMax => 'Elevação máxima';
	@override String get rotatorElevationMaxDescription => 'Nos graus do próprio controlador. Acima de 90 para um rotor que passa do zênite.';
	@override String rotatorDegreesInvalid({required Object min, required Object max}) => 'Graus inteiros, de ${min} a ${max}';
	@override String get rotatorLimitsInvalid => 'O limite mínimo tem que ser menor que o máximo';
	@override String get rotatorPollInterval => 'Intervalo de consulta (ms)';
	@override String rotatorPollIntervalDescription({required Object fallback}) => 'Com que frequência perguntar ao rotor para onde ele aponta. Deixe em branco para ${fallback} ms.';
	@override String get rotatorAxesRequired => 'Escolha em quais eixos o rotor gira';
	@override String get rotatorRefused => 'O controlador recusou um comando. Verifique se ele está no modo GS-232.';
	@override String get buddihexStuck => 'O mastro parou de girar antes de chegar aonde foi enviado por último. Verifique se há algo no caminho e depois gire-o mais de 5° de onde está para que este aviso desapareça.';
	@override String get buddihexCompassMissing => 'O controlador do rotor não encontra a bússola dele. Verifique a ligação da bússola à placa do controlador.';
	@override String get buddihexCompassNotReady => 'A bússola do rotor ainda não está pronta. Desligue e ligue o controlador se isso não se resolver.';
	@override String get buddihexCompassCalibration => 'A bússola do rotor falhou na verificação de calibração quando o controlador iniciou. Desligue e ligue o controlador para verificá-la novamente.';
	@override String get buddihexFault => 'O controlador do rotor informa uma falha na bússola dele.';
	@override String get buddihexTroubleshooting => 'O controlador do rotor BuddiHex responde por WiFi, na porta UDP 4210:\n\n- **Na rede WiFi própria dele**, a que ele cria até ser configurado (com o nome ESP- e seis letras e dígitos), o endereço dele é 192.168.4.1. Entre nessa rede com este dispositivo primeiro.\n- **No seu WiFi**, depois de inseri-lo na página web do controlador, use o endereço que seu roteador deu a ele: a lista de dispositivos do roteador mostra o controlador como ESP- e as mesmas seis letras e dígitos.\n- **Calibre a direção dele sempre que ligá-lo**: aponte a antena para o norte verdadeiro e pressione Calibrate North na página web do controlador. Ele esquece a calibração quando é desligado e, até ser calibrado, informa a direção magnética da bússola.\n- **Em um Mac, iPhone ou iPad**, o Ham2K Power Logger precisa de acesso à Rede Local (Ajustes → Privacidade e Segurança → Rede Local).';
	@override String rotctldRefused({required Object code}) => 'O rotctld recusou o comando (erro ${code} do Hamlib).';
	@override String rotctldReadFailed({required Object code}) => 'O rotctld não conseguiu ler para onde o rotor aponta (erro ${code} do Hamlib).';
	@override String rotctldPastLimits({required Object code}) => 'O rotctld recusou essa direção por estar além dos limites do rotor (erro ${code} do Hamlib). Verifique os limites com que o rotctld foi iniciado.';
	@override String rotctldTimedOut({required Object code}) => 'O rotctld não recebeu resposta do rotor (erro ${code} do Hamlib). Verifique a conexão do rotor com o computador que executa o rotctld.';
	@override String get rotctldUnreadable => 'Algo responde nesta porta, mas não como o rotctld. Verifique o host e a porta.';
	@override String get rotctldTroubleshooting => 'Isto conecta a um **daemon rotctld que você mesmo executa**, não diretamente ao rotor — o backend do Hamlib conversa com o controlador e suporta a maioria deles.\n\n- **O daemon já deve estar em execução**, ex. `rotctld -m 601 -r /dev/ttyUSB0` para um GS-232A. Descubra o número do modelo do seu controlador com `rotctl -l`.\n- **De outra máquina**, libere a porta 4533 no firewall dessa máquina. O rotctld escuta em todos os endereços, a menos que seja iniciado com `-T`.\n- **A porta** é 4533, a menos que você tenha iniciado o daemon com `-t`.\n- **O PstRotator** também responde, com o **Gpredict** selecionado como tracker e o Tracking ligado.\n- Os giros vão só até os limites que o rotctld impõe, e que ele mesmo informa — defina-os com `-C min_az=…,max_az=…` ao iniciá-lo. Os deslocamentos aqui são para um controlador cujo zero não é o norte verdadeiro.';
	@override String connectionRouted({required Object port, required Object antenna}) => '${port}: ${antenna}';
	@override String connectionDevices({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} dispositivo',
		other: '${count} dispositivos',
	);
	@override String gpsFix({required Object grid, required Object satellites}) => '${grid} · ${satellites}';
	@override String get gpsSearching => 'Procurando satélites';
	@override String gpsSearchingWith({required Object satellites}) => 'Procurando · ${satellites}';
	@override String gpsSatellites({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} satélite',
		other: '${count} satélites',
	);
	@override String get everywareUser => 'Usuário';
	@override String get everywareUserDescription => 'Só quando o servidor pede login. Caso contrário, deixe em branco.';
	@override String get everywarePassword => 'Senha';
	@override String get everywareNeedsLogin => 'Este servidor pede usuário e senha.';
	@override String get everywareLoginRefused => 'O servidor recusou este usuário e senha.';
	@override String get everywareServerOffline => 'Conecte primeiro o servidor Everyware dele.';
	@override String get everywareRotorUnreachable => 'O servidor não consegue acessar o controlador deste rotor.';
	@override String get everywareDeviceGone => 'O servidor não tem mais este dispositivo.';
	@override String get everywareNoDirectionOpen => 'Todas as direções estão bloqueadas por outra chave.';
	@override String everywarePositionLocked({required Object position}) => 'Outra chave está bloqueando ${position}.';
	@override String get everywareDevicesHeader => 'Dispositivos';
	@override String get everywareDevicesDescription => 'Cada um que for ligado vira um equipamento próprio, nesta lista e em todos os painéis. Desligar um o remove.';
	@override String get everywareDevicesDisconnected => 'Conecte para ver os rotores e as chaves deste servidor.';
	@override String get everywareDevicesLastSeen => 'Não conectado: estes são os que o servidor tinha na última conexão.';
	@override String get everywareKindRotor => 'Rotor';
	@override String get everywareKindSwitch => 'Chave';
	@override String get everywareKindMap => 'Chave direcional';
	@override String get everywareKindBand => 'Chave de banda';
	@override String get everywareKindBank => 'Banco de chaves liga/desliga, ainda não suportado';
	@override String get everywareKindStack => 'Stack, ainda sem suporte';
	@override String get everywareFollowHeader => 'Comutação Automática';
	@override String get everywareFollowRadio => 'Seguindo';
	@override String get everywareFollowRadioA => 'Rádio A';
	@override String get everywareFollowRadioB => 'Rádio B (SO2R)';
	@override String get everywareFollowBand => 'Seguir a banda do rádio';
	@override String get everywareFollowBandDescription => 'Escolhe a posição que cobre a frequência do rádio principal sempre que ela muda. Quem compartilha a estação também vê a comutação.';
	@override String get everywareFollowBearing => 'Apontar para a estação sendo trabalhada';
	@override String get everywareFollowBearingDescription => 'Escolhe a direção mais próxima da estação no campo de indicativo sempre que ele muda. Quem compartilha a estação também vê a comutação.';
	@override String get everywareTroubleshooting => 'Isto se conecta a um **servidor GH Everyware**, o programa que compartilha pela rede os rotores e as chaves de antenas Green Heron de uma estação.\n\n- **Porta** é 17220, a menos que o servidor tenha sido configurado em outra. De fora da rede da estação, o roteador precisa encaminhar essa porta para o computador do servidor.\n- **Usuário e senha** só quando o servidor está com a autenticação de usuários ligada. Caso contrário, deixe os dois em branco.\n- **O servidor aceita um número limitado de clientes**, quatro, a menos que configurado de outra forma. Quando ele estiver cheio, feche outro cliente e conecte novamente.\n- Depois de conectado, marque os rotores e as chaves que você quer em **Dispositivos**. Cada um se torna um equipamento próprio, nesta lista e em todos os painéis.\n- **Outros operadores podem compartilhar a estação.** Girar um rotor ou comutar uma antena aqui muda para todos.';
	@override String get pstRotatorTroubleshooting => 'O PstRotator só responde depois de configurado para isso e, caso contrário, não diz absolutamente nada:\n\n- **Ligue o UDP Control** no menu Setup do PstRotator.\n- **Use a mesma porta**: Communication → UDP Control Port, 12000 a menos que tenha sido alterada. O PstRotator responde na porta seguinte (12001), que precisa estar livre neste dispositivo.\n- **Conecte o PstRotator ao controlador dele.** Enquanto isso não acontece, ele não responde nada por UDP.\n- **Libere-o no firewall** do PC que executa o PstRotator, e neste dispositivo, que escuta as respostas.\n- **Em um Mac, iPhone ou iPad**, o Ham2K Power Logger precisa de acesso à Rede Local (Ajustes → Privacidade e Segurança → Rede Local).';
	@override String rotatorCurrentStateHeader({required Object position}) => 'Estado Atual: ${position}';
	@override String get rotatorDisconnected => 'desconectado';
	@override String rotatorAzimuthReading({required Object degrees}) => '${degrees}° de azimute';
	@override String rotatorAzimuthReadingShort({required Object degrees}) => '${degrees}° az';
	@override String rotatorElevationReading({required Object degrees}) => '${degrees}° de elevação';
	@override String rotatorElevationReadingShort({required Object degrees}) => '${degrees}° el';
	@override String get rotatorNoReading => 'Aguardando o controlador informar a posição…';
	@override String get rotatorNotResponding => 'sem resposta';
	@override String rotatorHeldAtLimit({required Object heading}) => 'Girando para ${heading}, até onde os limites deste rotor permitem';
	@override String get rotatorTargetAzimuth => 'Girar para o azimute';
	@override String get rotatorTargetAzimuthShort => 'Girar para az';
	@override String get rotatorTargetElevation => 'Girar para a elevação';
	@override String get rotatorTargetElevationShort => 'Girar para el';
	@override String get rotatorAzimuthInvalid => 'Deve ser de 0 a 360';
	@override String get rotatorElevationInvalid => 'Deve ser de 0 a 180';
	@override String get rotatorTurn => 'Girar';
	@override String get rotatorStop => 'Parar';
	@override String get amplifierDisconnected => 'Desconectado';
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
	@override String get amplifierWaiting => 'Aguardando informações do amplificador…';
	@override String get amplifierHeldOn => 'Mantido ligado por este computador. A chave de energia dele não consegue desligá-lo enquanto isso durar: use Desligar.';
	@override String get amplifierKeyOperate => 'Operar';
	@override String get amplifierKeyStandby => 'Standby';
	@override String get amplifierKeyTune => 'Sintonizar';
	@override String get amplifierKeyAntenna => 'Antena';
	@override String get amplifierKeyInput => 'Entrada';
	@override String get amplifierKeyLevel => 'Nível de Potência';
	@override String get amplifierKeyBandDown => 'Banda Abaixo';
	@override String get amplifierKeyBandUp => 'Banda Acima';
	@override String get amplifierPowerOn => 'Ligar';
	@override String get amplifierPowerOff => 'Desligar';
	@override String get amplifierPowerUnsupported => 'Esta conexão não consegue ligar o amplificador. Para isso é preciso a linha DTR da porta do próprio amplificador, em um computador.';
	@override String get amplifierPowerFailed => 'A porta não deixou mudar a linha DTR.';
	@override String get amplifierPowerDisconnected => 'Não conectado, então nada foi enviado ao amplificador.';
	@override late final _Translations$settings$station$amplifierWarnings$pt_BR amplifierWarnings = _Translations$settings$station$amplifierWarnings$pt_BR._(_root);
	@override late final _Translations$settings$station$amplifierAlarms$pt_BR amplifierAlarms = _Translations$settings$station$amplifierAlarms$pt_BR._(_root);
	@override String get configUnreadable => 'Não foi possível ler as configurações salvas deste rádio. Abra as configurações dele e insira-as novamente, ou remova-o e adicione-o de novo.';
	@override String get serialUnavailableHere => 'As portas seriais não estão disponíveis no iPhone nem no iPad. Conecte este rádio por Bluetooth ou pela rede.';
	@override String get transportUnavailableHere => 'A conexão deste rádio não está disponível neste dispositivo.';
	@override String get autoConnectHeld => 'Este app parou de responder na última vez que se conectou a este rádio, então desta vez não se conectou sozinho. Pressione Conectar para tentar novamente.';
}

// Path: settings.offlineData
class _Translations$settings$offlineData$pt_BR extends Translations$settings$offlineData$pt {
	_Translations$settings$offlineData$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Dados Offline';
	@override String get noFiles => 'Nenhum arquivo de dados';
	@override String get noFilesDescription => 'Habilite extensões de atividade ou de consulta para baixar os dados offline delas aqui.';
	@override String get refresh => 'Atualizar';
	@override String get refreshing => 'Atualizando…';
	@override String get updateAll => 'Atualizar Todos';
	@override String get updatingAll => 'Atualizando todos os arquivos de dados…';
	@override String get neverDownloaded => 'Nunca baixado';
	@override String get updatedJustNow => 'Atualizado agora mesmo';
	@override String updatedDaysAgo({required Object days}) => 'Atualizado ${days}d atrás';
	@override String updatedDaysHoursAgo({required Object days, required Object hours}) => 'Atualizado ${days}d ${hours}h atrás';
	@override String updatedHoursAgo({required Object hours}) => 'Atualizado ${hours}h atrás';
	@override String updatedHoursMinutesAgo({required Object hours, required Object minutes}) => 'Atualizado ${hours}h ${minutes}min atrás';
	@override String updatedMinutesAgo({required Object minutes}) => 'Atualizado ${minutes}min atrás';
	@override String lastDownloadRefused({required Object imported, required Object existing}) => 'O último download tinha apenas ${imported} de ${existing} registros e não foi usado. Atualize para aceitá-lo.';
	@override String get extensionsSection => 'Extensões';
}

// Path: settings.profiles
class _Translations$settings$profiles$pt_BR extends Translations$settings$profiles$pt {
	_Translations$settings$profiles$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get notSet => 'Não definido';
	@override String get personalInfo => 'Informações Pessoais';
	@override String get personalInfoNote => 'Isto pode ser incluído nos logs gerados quando for relevante para envios';
	@override String get name => 'Nome';
	@override String get email => 'Email';
	@override String get club => 'Clube';
	@override String get arrlSection => 'Seção ARRL';
	@override String get racSection => 'Seção RAC';
	@override String get section => 'Seção';
}

// Path: settings.search
class _Translations$settings$search$pt_BR extends Translations$settings$search$pt {
	_Translations$settings$search$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get clear => 'Apagar';
	@override String get hint => 'Pesquisar preferências';
}

// Path: settings.developer
class _Translations$settings$developer$pt_BR extends Translations$settings$developer$pt {
	_Translations$settings$developer$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get developerModeDescription => 'Habilite avisos de desenvolvedor, logs de depuração e ferramentas.';
	@override String get experiments => 'Experimentos';
	@override String get showIdleMetrics => 'Mostrar métricas de ociosidade';
	@override String get showIdleMetricsDescription => 'Mostre na barra de status o quanto o motor de extensões ficou ocioso no último segundo. Toque nela para ver as médias de 10 e 60 segundos.';
	@override String idleMetricsReadout({required Object percent}) => '${percent}% ocioso';
	@override String get idleMetricsAverages => 'Média de ociosidade:';
	@override String idleMetricsWindow({required Object seconds, required Object percent}) => '${seconds}s ${percent}%';
	@override String experimentsEnabled({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} habilitado',
		other: '${count} habilitados',
	);
	@override String get patchTrack => 'Canal de Patches de Código';
	@override String get patchTrackDescription => 'Qual canal de patches de código, distribuídos pela internet, este dispositivo segue. Canais mais ousados recebem as correções antes, e menos testadas. Os patches de código são aplicados na próxima reinicialização.';
	@override String get trackStable => 'Estável';
	@override String get trackUnstable => 'Instável';
	@override String get trackBleeding => 'Experimental';
	@override String checkingTrack({required Object track}) => 'Verificando se há patch de código em "${track}"…';
	@override String get patchDownloaded => 'Patch de código baixado — reinicie o app para aplicá-lo.';
	@override String noNewPatch({required Object track}) => 'Nenhum patch de código novo em "${track}".';
	@override String get noPatchInstalled => 'Nenhum patch de código instalado — executando o binário original da build.';
	@override String runningPatch({required Object patch}) => 'Executando o patch de código #${patch}.';
	@override String get deepLinks => 'Deep links';
	@override String get registerUrlSchemes => 'Registrar esquemas de URL';
	@override String get registerUrlSchemesDescription => 'Permita que links com.ham2k:// abram esta cópia do app';
	@override String get registerUrlSchemesDone => 'Esta cópia agora abre links com.ham2k://';
	@override String registerUrlSchemesFailed({required Object error}) => 'Não foi possível registrar: ${error}';
	@override String get diagnostics => 'Diagnósticos';
	@override String get importExport => 'Importar / Exportar';
	@override String get systemInformation => 'Informações do Sistema';
	@override String get appVersion => 'Versão do App';
	@override String get dataFolder => 'Pasta de Dados';
	@override String get worktree => 'Worktree';
	@override String get launchedAt => 'Iniciado';
	@override String get loading => '(carregando…)';
	@override String get panelLoadFailed => 'Não foi possível carregar este painel de configurações.';
	@override String get extDevServer => 'Servidor de Desenvolvimento de Extensões';
	@override String get extensionSettings => 'Configurações de Extensões';
	@override String get extDevServerDescription => 'Carregue extensões de um servidor de desenvolvimento na sua rede e recarregue-as conforme você salva.';
	@override String get extDevServerAddress => 'Endereço do servidor';
	@override String get extDevServerHint => '192.168.1.20:8787';
	@override String get extDevServerConnect => 'Conectar';
	@override String get extDevServerDisconnect => 'Desconectar';
	@override String get extDevServerConnecting => 'Conectando…';
	@override String extDevServerConnected({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Servindo ${count} extensão: ${keys}',
		other: 'Servindo ${count} extensões: ${keys}',
	);
	@override String get extDevServerDisconnected => 'Não conectado';
	@override String extDevServerLastReload({required Object key, required Object time}) => 'Última recarga: ${key} às ${time}';
	@override String extDevServerBuildErrors({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} extensão com falha na build',
		other: '${count} extensões com falha na build',
	);
	@override String extDevServerRefused({required Object reasons}) => 'Não carregado do servidor: ${reasons}';
	@override String get extDevLink => 'Ferramentas de desenvolvimento neste computador';
	@override String extDevLinkListening({required Object port}) => 'O h2kext-dev, executado na pasta de uma extensão, pede aqui para carregá-la (porta ${port}).';
	@override String get extDevLinkStarting => 'Preparando para escutar as ferramentas de desenvolvimento…';
	@override String extDevLinkUnavailable({required Object ports}) => 'As ferramentas de desenvolvimento não conseguem acessar este app: as portas ${ports} estão todas ocupadas.';
	@override String extDevLinkPortTaken({required Object port}) => 'As ferramentas de desenvolvimento não conseguem acessar este app: a porta ${port} está ocupada.';
	@override String extDevLinkFailed({required Object error}) => 'As ferramentas de desenvolvimento não conseguem acessar este app: ${error}';
	@override String extDevLinkConnection({required Object tool, required Object keys}) => '${tool}: ${keys}';
	@override String extDevLinkTitle({required Object tool}) => 'Executar uma extensão a partir de ${tool}?';
	@override String extDevLinkBody({required Object tool, required Object keys, required Object dir}) => '${tool} está pedindo para carregar ${keys} de ${dir}, e recarregar conforme você salva.';
	@override String get extDevLinkWarning => 'Ela fica em execução até o app ser fechado, com tudo o que uma extensão instalada pode fazer. Permita apenas se foi você quem a iniciou.';
	@override String get extDevLinkAllow => 'Permitir';
	@override String get extDevLinkDeny => 'Não Permitir';
	@override String get catalog => 'Catálogo de Extensões';
	@override String get catalogSearchTracks => 'Canais de Pesquisa do Catálogo';
	@override String get catalogSearchStable => 'Apenas Estável';
	@override String get catalogSearchUnstable => 'Instável ou melhor';
	@override String get catalogSearchBleeding => 'Experimental ou melhor';
}

// Path: settings.about
class _Translations$settings$about$pt_BR extends Translations$settings$about$pt {
	_Translations$settings$about$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get notices => 'Avisos e Mensagens';
	@override String get noticesDescription => 'Anúncios e mensagens de status';
	@override String get releaseNotes => 'Notas de Versão';
	@override String get copiedVersion => 'Detalhes da versão copiados para a área de transferência';
	@override String get credits => 'Créditos';
	@override String get creditsDescription => 'As pessoas que fazem este app';
}

// Path: settings.credits
class _Translations$settings$credits$pt_BR extends Translations$settings$credits$pt {
	_Translations$settings$credits$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Créditos';
	@override String createdBy({required Object callsign}) => 'Criado por ${callsign}';
	@override String openSource({required Object app}) => '${app} é Código Aberto';
	@override String get checkOutCode => 'Confira o código e contribua no GitHub!';
	@override String get teamPoLo => 'Equipe PoLo';
	@override String get creator => 'Criador & Desenvolvedor Principal';
	@override String get developer => 'Desenvolvedor';
	@override String get leadSupport => 'Líder de Suporte e Documentação';
	@override String get moreContributors => 'Mais colaboradores';
	@override String codeContributor({required Object contributions}) => 'Contribuinte de Código: ${contributions}';
	@override String get documentation => 'Documentação';
}

// Path: settings.panels
class _Translations$settings$panels$pt_BR extends Translations$settings$panels$pt {
	_Translations$settings$panels$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get settings => 'Preferências do App';
	@override String get settingsDescription => 'Faça o app funcionar do seu jeito';
	@override String get commonSettings => 'Preferências Comuns';
	@override String get syncDescription => 'Faça backup e sincronize seus logs entre dispositivos';
	@override String get accountsDescription => 'Credenciais de serviços, dados offline e mais';
	@override String get extensions => 'Extensões e Funcionalidades';
	@override String get extensionsDescription => 'Atividades, Concursos, Painéis do Dashboard e mais funcionalidades';
	@override String get profilesDescription => 'Indicativo do operador e perfil da estação';
	@override String get stationProfiles => 'Perfis de Estação';
	@override String get developerSettings => 'Configurações de Desenvolvedor';
	@override String get developerSettingsDescription => 'Ferramentas de depuração e desenvolvimento';
	@override String get about => 'Sobre';
	@override String get aboutDescription => 'Versão, créditos e informações legais';
	@override String get unavailableTitle => 'Algumas configurações estão indisponíveis';
	@override String get unavailableText => 'O ambiente de execução das extensões não iniciou, então faltam as configurações fornecidas por extensões.';
	@override String get station => 'Configuração da Estação';
	@override String get stationDescription => 'Controle CAT e mais opções';
	@override String get peers => 'Outros Dispositivos';
	@override String get peersDescription => 'Conecte-se a outros dispositivos próximos';
}

// Path: settings.gridPrecisionOpts
class _Translations$settings$gridPrecisionOpts$pt_BR extends Translations$settings$gridPrecisionOpts$pt {
	_Translations$settings$gridPrecisionOpts$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get six => '6 dígitos (FN31pr)';
	@override String get eight => '8 dígitos (FN31pr55)';
}

// Path: settings.gridPrecisionDescription
class _Translations$settings$gridPrecisionDescription$pt_BR extends Translations$settings$gridPrecisionDescription$pt {
	_Translations$settings$gridPrecisionDescription$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get six => '6 dígitos';
	@override String get eight => '8 dígitos';
}

// Path: settings.systemLists
class _Translations$settings$systemLists$pt_BR extends Translations$settings$systemLists$pt {
	_Translations$settings$systemLists$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get currentRadio => 'Rádio Atual';
	@override String radioForPosition({required Object position}) => 'Rádio da Posição ${position}';
	@override String get currentRadioPhrase => 'o rádio principal configurado';
	@override String radioForPositionPhrase({required Object position}) => 'o rádio selecionado para a posição ${position}';
}

// Path: themes.modeFixed
class _Translations$themes$modeFixed$pt_BR extends Translations$themes$modeFixed$pt {
	_Translations$themes$modeFixed$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get light => 'Este tema está sempre no Modo Claro';
	@override String get dark => 'Este tema está sempre no Modo Escuro';
}

// Path: keyboardShortcuts.sets
class _Translations$keyboardShortcuts$sets$pt_BR extends Translations$keyboardShortcuts$sets$pt {
	_Translations$keyboardShortcuts$sets$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get label => 'Conjunto de Atalhos';
	@override String get title => 'Conjuntos de Atalhos de Teclado';
	@override String get manage => 'Gerenciar Conjuntos de Atalhos…';
	@override String get appDefaults => 'Padrões do App';
	@override String get carriedName => 'Meus Atalhos';
	@override String get appDefaultsLocked => 'Padrões do App são as teclas do próprio app. Para alterá-las, duplique Padrões do App em Gerenciar Conjuntos de Atalhos… e use a cópia.';
	@override String get fileLabel => 'Atalhos de teclado do Ham2K';
	@override String get fileStem => 'Atalhos de Teclado';
}

// Path: keyboardShortcuts.command
class _Translations$keyboardShortcuts$command$pt_BR extends Translations$keyboardShortcuts$command$pt {
	_Translations$keyboardShortcuts$command$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get commandDialog => 'Abrir o diálogo de comandos';
	@override String get toggleTheme => 'Alternar entre claro e escuro';
	@override String get toggleLanguage => 'Alternar entre inglês e espanhol';
	@override String get fontScaleUp => 'Texto maior';
	@override String get fontScaleDown => 'Texto menor';
	@override String get fontScaleReset => 'Tamanho normal do texto';
	@override String get densityLooser => 'Layout mais espaçado';
	@override String get densityDenser => 'Layout mais denso';
	@override String get densityAuto => 'Densidade automática do layout';
	@override String get find => 'Localizar no log';
	@override String keyerMessage({required Object n}) => 'Enviar mensagem ${n}';
	@override String get keyboardMode => 'Ligar ou desligar o modo teclado';
	@override String get stopKeying => 'Parar o envio';
	@override String get toggleStyle => 'Alternar entre Run e S&P';
	@override String get ptt => 'Pressionar para falar (PTT)';
	@override String get so2rStereo => 'SO2R: escutar os dois rádios, ou só o que está em foco';
	@override String get wipe => 'Apagar o contato sendo registrado';
	@override String get nextSuggestion => 'Próximo indicativo sugerido';
	@override String get previousSuggestion => 'Indicativo sugerido anterior';
	@override String get vfoFineUp => 'Subir o VFO um passo fino';
	@override String get vfoFineDown => 'Descer o VFO um passo fino';
	@override String get vfoCoarseUp => 'Subir o VFO um passo grosso';
	@override String get vfoCoarseDown => 'Descer o VFO um passo grosso';
	@override String get spotsNext => 'Próximo spot acima na banda';
	@override String get spotsPrevious => 'Próximo spot abaixo na banda';
	@override String get spotsNextMult => 'Próximo multiplicador novo acima na banda';
	@override String get spotsPreviousMult => 'Próximo multiplicador novo abaixo na banda';
}

// Path: keyboardShortcuts.fixed
class _Translations$keyboardShortcuts$fixed$pt_BR extends Translations$keyboardShortcuts$fixed$pt {
	_Translations$keyboardShortcuts$fixed$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get callsign => 'Digitar indicativos';
	@override String get escape => 'Parar o envio, voltar um passo ou fechar';
	@override String get enter => 'Registrar o contato';
	@override String get space => 'Próximo campo';
	@override String get tab => 'Campo seguinte ou anterior';
	@override String get arrows => 'Mover entre campos, controles e o log';
	@override String get walk => 'Paginar pelo log, ou ir até o início ou o fim';
	@override String get undo => 'Desfazer um apagamento ou uma exclusão';
}

// Path: keyboardShortcuts.editor
class _Translations$keyboardShortcuts$editor$pt_BR extends Translations$keyboardShortcuts$editor$pt {
	_Translations$keyboardShortcuts$editor$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get addShortcut => 'Adicionar Atalho';
	@override String get listening => 'Pressione as teclas do atalho…';
	@override String get listeningHint => 'Esc encerra a escuta';
	@override String get addMidi => 'Adicionar Controle MIDI';
	@override String get listeningMidi => 'Pressione um botão no seu controlador MIDI…';
	@override String get midiNoController => 'Nenhum controlador MIDI está conectado. Adicione um em Configuração da Estação.';
	@override String midiMappedInController({required Object controller}) => 'Esse controle está mapeado nas configurações do próprio ${controller}, que têm prioridade sobre um atalho.';
	@override String get midiAlready => 'Esse controle já está aqui.';
	@override String midiMoves({required Object command}) => 'Ele acionava ${command}; ao salvar, ele passa para cá.';
	@override String midiCap({required Object control}) => 'MIDI ${control}';
	@override String get add => 'Adicionar';
	@override String refusedFixed({required Object keys}) => '${keys} pertence aos campos de registro ou a um diálogo, e não pode ser alterado.';
	@override String refusedCallsign({required Object keys}) => '${keys} é como os indicativos são digitados. Mantenha Cmd, Ctrl ou Alt pressionado junto.';
	@override String reserved({required Object keys}) => 'O sistema pode capturar ${keys} antes que o app o veja.';
	@override String callField({required Object keys}) => '${keys} também é digitado no campo de indicativo, para os comandos de hora e as tags de banda. Se atribuído, o atalho tem prioridade ali.';
	@override String already({required Object keys}) => '${keys} já é uma das teclas deste comando.';
	@override String takeIt({required Object keys, required Object command}) => 'Tirar ${keys} de “${command}”';
	@override String get resetDefault => 'Redefinir para o Padrão';
	@override String get remove => 'Remover';
	@override String get commandLabel => 'Comando';
	@override String get commandHint => 'Insira qualquer comando válido, ou vários comandos separados por ";"';
	@override String get removeCommand => 'Remover Comando';
	@override String commandUnknown({required Object text}) => 'Não existe o comando “${text}”';
	@override String get noShortcuts => 'Nenhuma tecla ainda';
}

// Path: keyboardShortcuts.file
class _Translations$keyboardShortcuts$file$pt_BR extends Translations$keyboardShortcuts$file$pt {
	_Translations$keyboardShortcuts$file$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get importTitle => 'Importar Atalhos';
	@override String writtenOn({required Object platform}) => 'Gravado no ${platform}.';
	@override String get writtenOnUnknown => 'O arquivo não diz em qual teclado foi gravado.';
	@override String get translate => 'O que cada uma destas teclas deve ser neste teclado?';
	@override String get leaveOut => 'Deixar esses atalhos de fora';
	@override String unknown({required Object commands}) => 'Desconhecidos nesta versão, então deixados de fora: ${commands}';
	@override String unreadableChords({required Object chords}) => 'Não são atalhos, então deixados de fora: ${chords}';
	@override String refusedChords({required Object chords}) => 'Teclas que o app reserva para si, então deixadas de fora: ${chords}';
	@override String conflicts({required Object keys}) => 'Atribuídas a mais de um comando depois da importação: ${keys}';
	@override String get importAction => 'Importar';
}

// Path: keyboardShortcuts.modifier
class _Translations$keyboardShortcuts$modifier$pt_BR extends Translations$keyboardShortcuts$modifier$pt {
	_Translations$keyboardShortcuts$modifier$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get cmd => '⌘ Command';
	@override String get ctrl => 'Ctrl';
	@override String get meta => 'Windows / Super';
}

// Path: keyboardShortcuts.platform
class _Translations$keyboardShortcuts$platform$pt_BR extends Translations$keyboardShortcuts$platform$pt {
	_Translations$keyboardShortcuts$platform$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get macos => 'macOS';
	@override String get ios => 'iPadOS';
	@override String get windows => 'Windows';
	@override String get linux => 'Linux';
	@override String get android => 'Android';
}

// Path: sharedOperations.proposed
class _Translations$sharedOperations$proposed$pt_BR extends Translations$sharedOperations$proposed$pt {
	_Translations$sharedOperations$proposed$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String kept({required Object title}) => 'Os membros guardaram ${title} enquanto seus dispositivos estavam ausentes';
	@override String get keptAny => 'Os membros guardaram uma das suas operações compartilhadas enquanto seus dispositivos estavam ausentes';
	@override String get review => 'Revisar';
	@override String get title => 'O que os membros guardaram';
	@override String get body => 'Enquanto seus dispositivos estavam ausentes, os dispositivos dos membros guardaram esta operação compartilhada. Aceite para adicioná-la aos seus logs com tudo o que eles guardaram.';
	@override String station({required Object call}) => 'Estação: ${call}';
	@override String qsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} contato',
		other: '${count} contatos',
	);
	@override String members({required Object calls}) => 'Guardada por ${calls}';
	@override String get accept => 'Aceitar';
	@override String get unreadable => 'Não foi possível ler o que os membros guardaram. Tente novamente mais tarde';
	@override String get gone => 'Não há mais nada pendente para esta operação';
	@override String get notTaken => 'Não foi possível adicionar esta operação aos seus logs';
	@override String get noRecord => 'Os membros guardaram os contatos, mas não a operação em si. Tente novamente depois que eles sincronizarem';
}

// Path: sharedOperations.ended
class _Translations$sharedOperations$ended$pt_BR extends Translations$sharedOperations$ended$pt {
	_Translations$sharedOperations$ended$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String offer({required Object title}) => '${title} terminou. Guardar uma cópia nos seus logs?';
	@override String get offerAny => 'Uma operação compartilhada terminou. Guardar uma cópia nos seus logs?';
	@override String get keep => 'Guardar uma cópia';
	@override String get noThanks => 'Não, obrigado';
	@override String notKept({required Object title}) => 'Não foi possível guardar uma cópia de ${title}. Tentar novamente?';
	@override String get untitled => 'uma operação compartilhada';
	@override String purgedEnded({required Object title}) => 'Removemos ${title} deste dispositivo: o compartilhamento terminou';
	@override String purgedRemoved({required Object title}) => 'Removemos ${title} deste dispositivo: você foi removido dela';
	@override String purgedLeft({required Object title}) => 'Removemos ${title} deste dispositivo: você saiu dela';
}

// Path: sharedOperations.refused
class _Translations$sharedOperations$refused$pt_BR extends Translations$sharedOperations$refused$pt {
	_Translations$sharedOperations$refused$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Alteração não salva';
	@override String get sharingEnded => 'Esta operação compartilhada terminou. Você ainda pode lê-la, mas não alterá-la';
	@override String get notAdmitted => 'Este dispositivo não está participando desta operação compartilhada no momento, então não pode alterá-la';
	@override String get noMaker => 'A sincronização precisa estar ligada e conectada à sua conta para registrar nesta operação compartilhada';
	@override String get viewOnly => 'Você pode ver esta operação compartilhada, mas não registrar nela';
	@override String get notOwnContact => 'Nesta operação compartilhada, você só pode alterar os contatos que este dispositivo registrou';
	@override String get needsManage => 'Só o proprietário ou um gerente desta operação compartilhada pode alterar isso';
	@override String get needsOwner => 'Só o proprietário desta operação compartilhada pode alterar isso';
}

// Path: wrapped.footer
class _Translations$wrapped$footer$pt_BR extends Translations$wrapped$footer$pt {
	_Translations$wrapped$footer$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String whose({required Object call}) => '${call} em';
}

// Path: wrapped.intro
class _Translations$wrapped$intro$pt_BR extends Translations$wrapped$intro$pt {
	_Translations$wrapped$intro$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Seu';
	@override String get onTheAir => 'no ar';
	@override String counting({required Object percent}) => 'Sintonizando… ${percent}%';
	@override String get error => 'Não foi possível ler seu log';
	@override String notEnough({required Object count, required Object year}) => 'O Wrapped precisa de ${count} QSOs em ${year}';
	@override String get swipe => 'Deslize para cima para desembrulhar seu ano!';
	@override String get swipeDesktop => 'Role para baixo para desembrulhar seu ano!';
}

// Path: wrapped.totals
class _Translations$wrapped$totals$pt_BR extends Translations$wrapped$totals$pt {
	_Translations$wrapped$totals$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Este ano você registrou';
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
		one: 'em mais de uma hora no ar',
		other: 'em mais de ${fmtCount} horas no ar',
	);
	@override String minutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'em mais de um minuto no ar',
		other: 'em mais de ${fmtCount} minutos no ar',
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
class _Translations$wrapped$bandsModes$pt_BR extends Translations$wrapped$bandsModes$pt {
	_Translations$wrapped$bandsModes$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Sua casa no dial foi';
	@override String busiest({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${freq} · ${fmtCount} QSO',
		other: '${freq} · ${fmtCount} QSOs',
	);
	@override String cwLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${fmtCount} QSO em CW faz de você',
		other: '${fmtCount} QSOs em CW fazem de você',
	);
	@override String phoneLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${fmtCount} QSO em fonia faz de você',
		other: '${fmtCount} QSOs em fonia fazem de você',
	);
	@override String dataLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${fmtCount} QSO digital faz de você',
		other: '${fmtCount} QSOs digitais fazem de você',
	);
	@override String get cwPersona => 'um fino apreciador de CW';
	@override String get phonePersona => 'uma voz das ondas do rádio';
	@override String get dataPersona => 'um encantador de modos digitais';
}

// Path: wrapped.activations
class _Translations$wrapped$activations$pt_BR extends Translations$wrapped$activations$pt {
	_Translations$wrapped$activations$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Você saiu a campo e ativou';
	@override String countLine({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'em ${fmtCount} ativação ${program} completa',
		other: 'em ${fmtCount} ativações ${program} completas',
	);
	@override String get favorite => 'Seu lugar favorito';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${fmtCount} ativação',
		other: '${fmtCount} ativações',
	);
}

// Path: wrapped.hunting
class _Translations$wrapped$hunting$pt_BR extends Translations$wrapped$hunting$pt {
	_Translations$wrapped$hunting$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Do outro lado, você caçou';
	@override String countLine({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'em ${fmtCount} QSO ${program}',
		other: 'em ${fmtCount} QSOs ${program}',
	);
	@override String get favorite => 'Para onde você sempre voltou';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${fmtCount} QSO',
		other: '${fmtCount} QSOs',
	);
}

// Path: wrapped.programs
class _Translations$wrapped$programs$pt_BR extends Translations$wrapped$programs$pt {
	_Translations$wrapped$programs$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String pota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'parque',
		other: 'parques',
	);
	@override String sota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'pico',
		other: 'picos',
	);
	@override String wwff({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'reserva natural',
		other: 'reservas naturais',
	);
	@override String gma({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'pico',
		other: 'picos',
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
		one: 'lugar',
		other: 'lugares',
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
class _Translations$wrapped$people$pt_BR extends Translations$wrapped$people$pt {
	_Translations$wrapped$people$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Você trabalhou';
	@override String stations({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'estação diferente',
		other: 'estações diferentes',
	);
	@override String once({required Object fmtCount}) => '${fmtCount} delas apenas uma vez';
	@override String get bestie => 'Seu melhor amigo no ar';
	@override String together({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${fmtCount} QSO juntos',
		other: '${fmtCount} QSOs juntos',
	);
	@override String get regulars => 'Também na sua discagem rápida';
	@override String qsos({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${fmtCount} QSO',
		other: '${fmtCount} QSOs',
	);
}

// Path: wrapped.dxcc
class _Translations$wrapped$dxcc$pt_BR extends Translations$wrapped$dxcc$pt {
	_Translations$wrapped$dxcc$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Seus sinais chegaram a';
	@override String entities({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'entidade DXCC',
		other: 'entidades DXCC',
	);
	@override String continents({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'em ${fmtCount} continente',
		other: 'em ${fmtCount} continentes',
	);
	@override String newToLog({required Object fmtCount}) => 'Novas no seu log: ${fmtCount}';
	@override String andMore({required Object fmtCount}) => 'e ${fmtCount} mais';
	@override String get mostWorked => 'Mais trabalhadas';
}

// Path: wrapped.map
class _Translations$wrapped$map$pt_BR extends Translations$wrapped$map$pt {
	_Translations$wrapped$map$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Onde seus QSOs foram parar';
	@override String gridSquares({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'grid',
		other: 'grids',
	);
	@override String fields({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'em ${fmtCount} campo Maidenhead',
		other: 'em ${fmtCount} campos Maidenhead',
	);
	@override String ours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'e você operou de ${fmtCount} grid',
		other: 'e você operou de ${fmtCount} grids',
	);
}

// Path: wrapped.distance
class _Translations$wrapped$distance$pt_BR extends Translations$wrapped$distance$pt {
	_Translations$wrapped$distance$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Seus sinais viajaram';
	@override String get km => 'quilômetros';
	@override String get miles => 'milhas';
	@override String moon({required Object fmtCount}) => 'Isso dá ${fmtCount} viagens à Lua';
	@override String laps({required Object fmtCount}) => 'Isso dá ${fmtCount} voltas ao redor da Terra';
	@override String partLap({required Object percent}) => 'Isso dá ${percent}% de uma volta ao redor da Terra';
	@override String get longest => 'Seu QSO mais distante chegou a';
}

// Path: wrapped.time
class _Translations$wrapped$time$pt_BR extends Translations$wrapped$time$pt {
	_Translations$wrapped$time$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Seus horários de operação dizem';
	@override String get nightOwl => 'Coruja Noturna';
	@override String get nightOwlLine => 'As bandas são melhores depois que escurece';
	@override String get earlyBird => 'Patrulha do Amanhecer';
	@override String get earlyBirdLine => 'No ar antes do café da manhã';
	@override String get lunchBreak => 'Operador da Hora do Almoço';
	@override String get lunchBreakLine => 'Sanduíche em uma mão, microfone na outra';
	@override String get weekendWarrior => 'Guerreiro de Fim de Semana';
	@override String get weekendWarriorLine => 'Sábados e domingos são do rádio';
	@override String get anytime => 'Operador de Qualquer Hora';
	@override String get anytimeLine => 'Toda hora é hora de rádio';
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
class _Translations$wrapped$endings$pt_BR extends Translations$wrapped$endings$pt {
	_Translations$wrapped$endings$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'Você trabalhou indicativos terminados em';
	@override String get kickerAll => 'Indicativos terminados em todas as letras,';
	@override String get aToZ => 'de A a Z';
	@override String ofLetters({required Object total}) => 'de ${total} letras';
	@override String get all => 'Todas, sem exceção.';
	@override String missing({required Object letters}) => 'Ainda faltando: ${letters}';
	@override String missingCount({required Object fmtCount}) => '${fmtCount} letras ainda por encontrar';
	@override String get nextYear => 'Algo para caçar no ano que vem';
}

// Path: wrapped.support
class _Translations$wrapped$support$pt_BR extends Translations$wrapped$support$pt {
	_Translations$wrapped$support$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get weWantTo => 'Queremos dizer';
	@override String get thankYou => 'Obrigado';
	@override String get trusting => 'por confiar todos esses QSOs ao Ham2K!';
	@override String isSupporter({required Object year}) => 'e obrigado por ser um apoiador de ${year}!';
	@override String get moreHelp => 'Mas toda ajuda a mais é bem-vinda para manter este projeto em andamento.';
	@override String get isSubscriber => 'e obrigado por ser assinante!';
	@override String badgeToo({required Object year}) => 'Quer o selo de ${year} também?';
	@override String lastChance({required Object year}) => 'Esta é sua última chance de conseguir o selo de ${year}';
	@override String get openSource => 'Este app é gratuito e de código aberto.';
	@override String get relyOnYou => 'Contamos com o apoio de usuários como você para manter este projeto em andamento!';
	@override String get sharingHelps => 'Hoje não? Compartilhar seu Wrapped também ajuda.';
	@override String become({required Object year}) => 'Tornar-se Apoiador de ${year}';
	@override String get contributeMore => 'Contribuir mais';
}

// Path: wrapped.notice
class _Translations$wrapped$notice$pt_BR extends Translations$wrapped$notice$pt {
	_Translations$wrapped$notice$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'É hora de refletir';
	@override String text({required Object year}) => 'sobre o seu ${year}';
	@override String get go => 'Vamos lá!';
}

// Path: wrapped.settingsRow
class _Translations$wrapped$settingsRow$pt_BR extends Translations$wrapped$settingsRow$pt {
	_Translations$wrapped$settingsRow$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => 'Wrapped ${year}';
	@override String get description => 'Seu ano no radioamadorismo!';
}

// Path: home.logs.unreadable
class _Translations$home$logs$unreadable$pt_BR extends Translations$home$logs$unreadable$pt {
	_Translations$home$logs$unreadable$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String banner({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} QSO deste log não pôde ser lido',
		other: '${n} QSOs deste log não puderam ser lidos',
	);
	@override String exportRefused({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} QSO deste log não pôde ser lido, e uma exportação o deixaria de fora',
		other: '${n} QSOs deste log não puderam ser lidos, e uma exportação os deixaria de fora',
	);
	@override String get details => 'Detalhes…';
	@override String get title => 'QSOs que não puderam ser lidos';
	@override String get intro => 'Estes QSOs estão armazenados neste dispositivo, mas seus dados estão danificados, então o log os deixa de fora. Copie os detalhes para enviá-los com um pedido de suporte.';
	@override String notJson({required Object detail}) => 'JSON inválido: ${detail}';
	@override String notAnObject({required Object detail}) => 'Não é um registro de QSO: os dados são JSON ${detail}';
	@override String operation({required Object title}) => 'Operação: ${title}';
	@override String get unknownOperation => 'Operação não encontrada neste dispositivo';
	@override String get operationLookupFailed => 'Não foi possível consultar a operação';
	@override String storedData({required Object count}) => 'Dados armazenados (${count} caracteres)';
	@override String get copied => 'Detalhes copiados para a área de transferência';
	@override String get notCopied => 'Não foi possível copiar os detalhes';
}

// Path: home.logs.sheet
class _Translations$home$logs$sheet$pt_BR extends Translations$home$logs$sheet$pt {
	_Translations$home$logs$sheet$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get callsigns => 'Indicativos da Estação';
	@override String get groupBy => 'Agrupar por';
	@override String get period => 'Período';
}

// Path: home.logs.groupBy
class _Translations$home$logs$groupBy$pt_BR extends Translations$home$logs$groupBy$pt {
	_Translations$home$logs$groupBy$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get none => 'Sem agrupamento';
	@override String get date => 'Data';
	@override String get dx => 'DX';
	@override String get unknownContinent => 'Continente desconhecido';
	@override String get unknownEntity => 'Entidade desconhecida';
	@override String get unknownDate => 'Sem data';
}

// Path: home.logs.period
class _Translations$home$logs$period$pt_BR extends Translations$home$logs$period$pt {
	_Translations$home$logs$period$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get thisMonth => 'Este mês';
	@override String get last3Months => 'Últimos 3 meses';
	@override String get thisYear => 'Este ano';
	@override String get lastYear => 'Ano passado';
	@override String get allTime => 'Todo o período';
	@override String get custom => 'Período personalizado';
}

// Path: home.logs.periodTitle
class _Translations$home$logs$periodTitle$pt_BR extends Translations$home$logs$periodTitle$pt {
	_Translations$home$logs$periodTitle$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String inSpan({required Object span}) => 'em ${span}';
	@override String get custom => 'Período Personalizado';
}

// Path: home.logs.columns
class _Translations$home$logs$columns$pt_BR extends Translations$home$logs$columns$pt {
	_Translations$home$logs$columns$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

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
class _Translations$home$logs$imports$pt_BR extends Translations$home$logs$imports$pt {
	_Translations$home$logs$imports$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Importações';
	@override String get adif => 'Importar ADIF…';
	@override String get adifDescription => 'Adicione os contatos de um arquivo ADIF aos seus logs';
	@override String get pullSection => 'Baixar de Serviços';
	@override String pullFrom({required Object service, required Object destination}) => '${service} · ${destination}';
	@override String lastPulled({required Object date}) => 'Último download: ${date}';
	@override String get neverPulled => 'Nunca baixado: o primeiro download traz tudo';
	@override String get pullEverything => 'Baixar tudo';
	@override String pulling({required Object service}) => 'Baixando de ${service}…';
	@override String pullFailed({required Object service, required Object error}) => 'Não foi possível baixar de ${service}: ${error}';
	@override String get pullsUnavailable => 'Os serviços estão indisponíveis no momento';
}

// Path: home.logs.qsl
class _Translations$home$logs$qsl$pt_BR extends Translations$home$logs$qsl$pt {
	_Translations$home$logs$qsl$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get lotw => 'LoTW';
	@override String get card => 'Cartão QSL';
	@override String get qrz => 'QRZ.com';
	@override String get eqsl => 'eQSL';
	@override String get clublog => 'Club Log';
}

// Path: home.logs.panels
class _Translations$home$logs$panels$pt_BR extends Translations$home$logs$panels$pt {
	_Translations$home$logs$panels$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get qsos => 'Log de QSOs';
	@override String get qsosDescription => 'Os QSOs do indicativo selecionado, em todas as operações.';
	@override String get info => 'Informações';
	@override String get infoDescription => 'Total de QSOs ou a consulta do indicativo do QSO selecionado.';
	@override String get map => 'Mapa';
	@override String get mapDescription => 'A localização do QSO selecionado.';
}

// Path: home.logs.import
class _Translations$home$logs$import$pt_BR extends Translations$home$logs$import$pt {
	_Translations$home$logs$import$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String fileCallsigns({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Indicativo: ${calls}',
		other: 'Indicativos: ${calls}',
	);
	@override String get noStationCall => 'Nenhum Indicativo de Estação';
	@override String date({required Object date}) => 'Data: ${date}';
	@override String dateRange({required Object range}) => 'Período: ${range}';
	@override String get skippedOne => '1 registro não pôde ser lido';
	@override String skippedOther({required Object count}) => '${count} registros não puderam ser lidos';
	@override String get readingTitle => 'Lendo arquivo ADIF…';
	@override String get parsingTitle => 'Analisando registros…';
	@override String get comparingTitle => 'Comparando com importações anteriores…';
	@override String get checkingTitle => 'Verificando duplicados…';
	@override String get importingTitle => 'Importando QSOs…';
	@override String readingDetail({required Object kb}) => '${kb} Kb';
	@override String checkingDetail({required Object done, required Object total}) => '${done} de ${total} verificados';
	@override String parsingDetail({required Object done, required Object total}) => '${done} de ${total} Kb';
	@override String comparingDetail({required Object done, required Object total}) => '${done} de ${total} comparados';
	@override String importingDetail({required Object imported, required Object total}) => '${imported} importados de ${total}';
}

// Path: home.logs.review
class _Translations$home$logs$review$pt_BR extends Translations$home$logs$review$pt {
	_Translations$home$logs$review$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get sheet => 'Conjuntos de Revisão';
	@override String get title => 'Revisão';
	@override String get column => 'Problema';
	@override String count({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} QSO para revisar',
		other: '${n} QSOs para revisar',
	);
	@override String get pin => 'Guardar para depois';
	@override String get unpin => 'Deixar de guardar';
	@override String get dismissAll => 'Dispensar todos';
	@override String get close => 'Voltar ao log';
	@override String get dismiss => 'Dispensar';
	@override String get restore => 'Restaurar';
	@override String get edited => 'Editado depois';
	@override String get empty => 'Nada mais para revisar aqui';
	@override String get gone => 'Esse conjunto de revisão não existe mais';
}

// Path: operation.layout.layouts
class _Translations$operation$layout$layouts$pt_BR extends Translations$operation$layout$layouts$pt {
	_Translations$operation$layout$layouts$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get defaultName => 'Padrão';
	@override String untitledName({required Object number}) => 'Layout ${number}';
	@override String switcherLabel({required Object name}) => 'Layout: ${name}';
	@override String get menuNew => 'Novo…';
	@override String get menuExport => 'Exportar…';
	@override String get menuImport => 'Importar…';
	@override String get menuTitle => 'Layouts';
	@override String get newTitle => 'Novo Layout';
	@override String get editTitle => 'Editar Layout';
	@override String get edit => 'Editar';
	@override String get duplicateCurrent => 'Duplicar o layout atual';
	@override String get startFromDefault => 'Começar a partir do layout padrão';
	@override String get nameLabel => 'Nome';
	@override String get descriptionLabel => 'Descrição';
	@override String get create => 'Criar';
	@override String leaveEditTitle({required Object name}) => 'Salvar alterações em "${name}"?';
	@override String get leaveEditBody => 'Este layout tem alterações que você não salvou.';
	@override String get discard => 'Descartar';
	@override String get deleteTitle => 'Excluir este layout?';
	@override String deleteBody({required Object name}) => 'Tem certeza de que deseja excluir este layout "${name}"?';
	@override String get exportTitle => 'Exportar Layout';
	@override String get exportPick => 'Painéis para exportar';
	@override String get tabSet => 'Grupo de Abas';
	@override String get exportAction => 'Exportar';
	@override String exported({required Object location}) => 'Layout salvo em ${location}';
	@override String exportFailed({required Object error}) => 'Não foi possível exportar o layout: ${error}';
	@override String get importTitle => 'Importar Layout';
	@override String importFromOtherView({required Object view}) => 'Feito para a visualização ${view}: os painéis que só ela tem ficam de fora.';
	@override String get viewHome => 'Início';
	@override String get viewOperation => 'Operação';
	@override String get viewLogs => 'Logs';
	@override String get viewChase => 'Caça';
	@override String get importAsNew => 'Como um novo layout';
	@override String get importReplace => 'No lugar deste layout';
	@override String get importAdd => 'Adicionado a este layout';
	@override String get importAddHint => 'Os painéis entram em uma nova coluna à direita.';
	@override String get importPick => 'Painéis para importar';
	@override String get importReplaceSettings => 'Substituir as configurações dos painéis já configurados aqui';
	@override String get importAction => 'Importar';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename} não é um layout que este app consiga ler: ${problem}';
	@override String problemNotYaml({required Object line}) => 'o texto não é YAML válido (linha ${line})';
	@override String get problemNotLayoutFile => 'não é um arquivo de layout do Ham2K';
	@override String get problemNewerVersion => 'foi criado por uma versão mais nova do app';
	@override String get problemNoArrangement => 'não contém nenhuma disposição';
	@override String get problemMalformed => 'parte dele não segue o formato de layout';
	@override String get problemTooLarge => 'é grande demais';
	@override String importPickerFailed({required Object error}) => 'Não foi possível abrir o arquivo: ${error}';
	@override String importFailed({required Object error}) => 'Não foi possível importar o layout: ${error}';
	@override String duplicateFailed({required Object error}) => 'Não foi possível copiar o layout: ${error}';
	@override String get importNothing => 'Nenhum painel escolhido, então nada foi importado.';
	@override String importSkipped({required Object panels}) => 'Ficaram de fora: ${panels}';
	@override String importKeptPinned({required Object panels}) => '${panels} foi mantido: a disposição para telas pequenas não funciona sem ele.';
	@override String get notOffered => 'Não disponível nesta visualização';
	@override String get alreadyPlaced => 'Já está neste layout';
	@override String needsExtension({required Object name}) => 'Precisa de ${name}';
	@override String get listRecoveredTitle => 'Não foi possível ler os nomes dos layouts';
	@override String get listRecoveredBody => 'Não foi possível ler a lista de layouts desta visualização. Todos os layouts continuam aqui, numerados no lugar do nome.';
}

// Path: operation.layout.panels
class _Translations$operation$layout$panels$pt_BR extends Translations$operation$layout$panels$pt {
	_Translations$operation$layout$panels$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get loggingDescription => 'O log e os campos de entrada';
	@override String get infoDescription => 'O que sabemos sobre a estação que está sendo trabalhada';
	@override String get infoTheme => 'Tema';
	@override String get infoThemeApp => 'Automático';
	@override String get infoThemeGray => 'Cinza';
	@override String get infoThemeMuted => 'Suave';
	@override String get infoThemeContrast => 'Contraste';
	@override String get infoThemeTeal => 'Verde-azulado';
	@override String get infoChecklistStyle => 'Estilo da Lista de Verificação';
	@override String get infoHighlightPending => 'Destacar pendentes';
	@override String get infoHighlightWorked => 'Destacar trabalhados';
	@override String get spotsDescription => 'Spots dos clusters e dos programas de atividades';
	@override String get mapDescription => 'Onde estão os contatos';
	@override String get summariesDescription => 'As estatísticas e pontuações da operação, nas seções e na ordem que você escolher';
	@override String get summariesSections => 'Seções e Ordem';
	@override String get summariesDays => 'Cada dia';
	@override String get summariesReset => 'Redefinir lista';
	@override String get summariesAllHidden => 'Todas as seções estão ocultas. Escolha as que quer mostrar nas configurações deste painel.';
	@override String get clockDescription => 'Um mostrador de relógio, em qualquer fuso horário';
	@override String get clockFace => 'Mostrador';
	@override String get clockFaceLcd => 'LCD';
	@override String get clockFaceAnalog => 'Analógico';
	@override String get clockZone => 'Fuso Horário';
	@override String get clockZoneUtc => 'UTC';
	@override String get clockZoneDevice => 'Este dispositivo';
	@override String get clockShowSeconds => 'Mostrar segundos';
	@override String get weatherDescription => 'Condições de agora e das próximas oito horas, onde você está operando';
	@override String get weatherUseOperationLocation => 'Usar a localização da operação';
	@override String get weatherLocation => 'Localização';
	@override String get weatherLocationDescription => 'Um grid (FN31pr) ou lat,lon. Ignorado enquanto \'Usar a localização da operação\' estiver marcado.';
	@override String get weatherNoLocation => 'Nenhuma localização definida. Dê uma localização a este painel nas configurações dele ou coloque-o em uma operação que tenha uma.';
	@override String weatherBadLocation({required Object location}) => 'Não foi possível ler a localização ${location}. Use um grid como FN31pr ou 42.36,-71.06.';
	@override String get weatherUnreachable => 'Não foi possível acessar o Open-Meteo — sem rede? Tentaremos novamente em breve.';
	@override String get weatherUnreadable => 'O Open-Meteo respondeu, mas não com algo legível. Tentaremos novamente em breve.';
	@override String weatherGusts({required Object speed}) => 'rajadas de ${speed}';
	@override String get panelAgeNow => 'agora mesmo';
	@override String panelAgeMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} min atrás',
		other: '${count} min atrás',
	);
	@override String panelAgeHours({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${count} h atrás',
		other: '${count} h atrás',
	);
	@override late final _Translations$operation$layout$panels$weatherConditions$pt_BR weatherConditions = _Translations$operation$layout$panels$weatherConditions$pt_BR._(_root);
	@override String get websiteDescription => 'Uma página web à sua escolha, em um painel';
	@override String get websiteUrl => 'Endereço';
	@override String get websiteRefresh => 'Atualizar';
	@override String get websiteRefreshNever => 'Nunca';
	@override String get websiteRefresh1 => 'A cada minuto';
	@override String get websiteRefresh5 => 'A cada 5 minutos';
	@override String get websiteRefresh15 => 'A cada 15 minutos';
	@override String get websiteTitle => 'Nome do Painel';
	@override String get websiteRefreshNow => 'Atualizar Agora';
	@override String get websiteNoUrl => 'Nenhum endereço ainda. Abra as configurações deste painel para escolher uma página.';
	@override String get websiteBadUrl => 'Isso não parece um endereço web. Ele precisa começar com https://';
	@override String get websiteNotHttps => 'Apenas endereços https:// podem ser mostrados aqui.';
	@override String get websiteUnsupported => 'Páginas web não podem ser mostradas em um painel neste sistema.';
	@override String get websiteOpenExternally => 'Abrir no Navegador';
	@override String websiteLoadFailed({required Object reason}) => 'Não foi possível carregar a página: ${reason}';
	@override String websiteBack({required Object site}) => 'Voltar para ${site}';
	@override String get remoteScreenDescription => 'Uma tela, app ou janela compartilhada por outro dos seus dispositivos.';
	@override String get remoteScreenTarget => 'Tela';
	@override String get remoteScreenChoose => 'Escolher uma tela…';
	@override String get remoteScreenPickerTitle => 'Telas Compartilhadas';
	@override String get remoteScreenPickerEmpty => 'Nenhum dos seus dispositivos está compartilhando uma tela. Ligue Compartilhar telas e janelas em Configurações → Outros Dispositivos, no dispositivo que você quer ver.';
	@override String get remoteScreenUnset => 'Nenhuma tela escolhida. Abra as configurações deste painel para escolher uma que seus outros dispositivos estejam compartilhando.';
	@override String get remoteScreenConnecting => 'Conectando…';
	@override String get remoteScreenPeerAway => 'Esse dispositivo não está conectado no momento.';
	@override String get remoteScreenNotOffered => 'Esse dispositivo parou de compartilhar esta tela.';
	@override String get remoteScreenNoListener => 'Esse dispositivo não consegue aceitar conexões — verifique o firewall dele.';
	@override String get remoteScreenNoLan => 'As telas só são compartilhadas pela rede local, não por Bluetooth.';
	@override String get remoteScreenRefused => 'Esse dispositivo se recusou a compartilhar esta tela.';
	@override String get remoteScreenAdjust => 'Ajustar Visualização';
	@override String get remoteScreenDetail => 'Detalhe';
	@override String get remoteScreenDetailStandard => 'Padrão';
	@override String get remoteScreenDetailHigh => 'Alto';
	@override String get remoteScreenDetailMaximum => 'Máximo';
	@override String get remoteScreenAdjustDone => 'OK';
	@override String get remoteScreenZoomIn => 'Aumentar zoom';
	@override String get remoteScreenZoomOut => 'Diminuir zoom';
	@override String get remoteScreenStopped => 'Essa tela ou janela não está mais sendo mostrada.';
	@override String get remoteScreenCaptureFailed => 'Esse dispositivo não conseguiu capturar essa tela — talvez ele precise da permissão de Gravação de Tela.';
	@override String get remoteScreenNoAnswer => 'Esse dispositivo não respondeu. Talvez o compartilhamento de tela não esteja ligado nele.';
	@override String get remoteScreenNoMedia => 'Não foi possível abrir uma conexão para a imagem. Verifique o firewall deste dispositivo.';
	@override String get remoteScreenWrongAddress => 'Esse dispositivo recusou a conexão para a imagem porque ela veio de outro endereço de rede. Se este dispositivo estiver em mais de uma rede, use apenas uma.';
	@override String get solarDescription => 'Condições solares e geomagnéticas, com propagação banda a banda';
	@override String get solarUnreachable => 'Não foi possível acessar o hamqsl.com — sem rede? Tentaremos novamente em breve.';
	@override String get solarUnreadable => 'O hamqsl.com respondeu, mas não com uma leitura que pudéssemos usar. Tentaremos novamente em breve.';
	@override String get solarAIndex => 'A';
	@override String get solarKIndex => 'Kp';
	@override String get solarBandDay => 'Dia';
	@override String get solarBandNight => 'Noite';
	@override String get solarBandGood => 'Boa';
	@override String get solarBandFair => 'Regular';
	@override String get solarBandPoor => 'Ruim';
	@override String solarSources({required Object primary, required Object secondary}) => 'Fontes: ${primary}, ${secondary}';
	@override String get remoteScreenDegraded => 'A conexão está com dificuldades — pulando quadros.';
	@override String get remoteScreenStalled => 'Os quadros pararam de chegar — esta conexão pode ser lenta demais.';
	@override String get radioDescription => 'O painel frontal de um rádio — frequência, modo e potência, sob controle CAT';
	@override String get radioStyle => 'Estilo';
	@override String get radioStyleLcd => 'LCD';
	@override String get radioStyleModern => 'Moderno';
	@override String get radioRadio => 'Rádio';
	@override String radioAutoNamed({required Object name}) => 'VFO A — ${name}';
	@override String get radioAutoNone => 'VFO A — nenhum rádio designado';
	@override String get radioNoRadio => 'Nenhum rádio para mostrar. Escolha um nas configurações deste painel ou adicione um em Configuração da Estação.';
	@override String get radioNotConfigured => 'Este rádio ainda não está configurado. Escolha a porta ou o endereço dele em Configuração da Estação.';
	@override String get radioNoFrequency => '—';
	@override String get radioOff => 'Rádio não conectado';
	@override String get radioWatts => 'W';
	@override String get radioConnect => 'Conectar este rádio';
	@override String get radioDisconnect => 'Desconectar este rádio';
	@override String get radioStopConnecting => 'Parar de conectar este rádio';
	@override String get radioStale => 'SEM DADOS';
	@override String get radioTransmitting => 'TX';
	@override String get radioSwr => 'ROE';
	@override String get radioAlc => 'ALC';
	@override String get radioComp => 'COMP';
	@override String get radioVolts => 'V';
	@override String get radioSwrHigh => 'ROE alta';
	@override String get rotatorNoRotator => 'Nenhum rotor para mostrar. Escolha um nas configurações deste painel ou adicione um em Configuração da Estação.';
	@override String get rotatorNoLocation => 'Nenhuma localização para centralizar o mapa. Defina uma nas configurações deste painel.';
	@override String get rotatorDisconnected => 'desconectado';
	@override String get rotatorNoReading => '—';
	@override String get rotatorNotResponding => 'sem resposta';
	@override String get rotatorResetView => 'Mostrar o mapa inteiro novamente';
	@override String get mapResetView => 'Voltar à visualização própria do painel';
	@override String rotatorElevation({required Object degrees}) => '${degrees}° el';
	@override String get rotatorNorth => 'N';
	@override String get rotatorEast => 'L';
	@override String get rotatorSouth => 'S';
	@override String get rotatorWest => 'O';
}

// Path: operation.export.compactFileNames
class _Translations$operation$export$compactFileNames$pt_BR extends Translations$operation$export$compactFileNames$pt {
	_Translations$operation$export$compactFileNames$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Usar nomes de arquivos compactos';
	@override String get descriptionOn => 'Nomes curtos, feitos para envio de logs, como N0CALL@US-1234-20260727.adi';
	@override String get descriptionOff => 'Nomes legíveis, como 2026-07-27 N0CALL at US-1234.adi';
}

// Path: operation.export.includePrivateData
class _Translations$operation$export$includePrivateData$pt_BR extends Translations$operation$export$includePrivateData$pt {
	_Translations$operation$export$includePrivateData$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Incluir informações privadas';
	@override String get descriptionOn => 'Nomes, endereços, emails, grids e notas são incluídos';
	@override String get descriptionOff => 'Nomes, endereços, emails, grids e notas ficam de fora';
	@override String get note => 'A Exportação ADIF Completa sempre inclui tudo';
}

// Path: operation.export.stash
class _Translations$operation$export$stash$pt_BR extends Translations$operation$export$stash$pt {
	_Translations$operation$export$stash$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get needsEmailTitle => 'Adicione um endereço de email primeiro';
	@override String get needsEmailBody => 'O Armazenamento de arquivos do Ham2K envia seus arquivos para o endereço de email da sua conta LoFi, e é com ele que você faz login em stash.ham2k.net. Sua conta ainda não tem um endereço confirmado — adicione-o em Configurações › Sincronização na Nuvem.';
	@override String get openSyncSettings => 'Abrir Sincronização na Nuvem';
	@override String get replaceTitle => 'O stash recente será substituído';
	@override String replaceBody({required Object name}) => 'Você enviou “${name}” há menos de 6 horas e ele ainda não foi baixado. Contas gratuitas mantêm um stash por vez, então enviar agora vai substituí-lo.';
	@override String get replaceConfirm => 'Enviar mesmo assim';
	@override String get failedTitle => 'Não foi possível enviar para o Armazenamento de arquivos do Ham2K';
	@override String get sentTitle => 'Enviado para o Armazenamento de arquivos do Ham2K';
	@override String retrieve({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Você pode recuperar este arquivo acessando **[stash.ham2k.net](https://stash.ham2k.net)** em qualquer navegador.',
		other: 'Você pode recuperar estes arquivos acessando **[stash.ham2k.net](https://stash.ham2k.net)** em qualquer navegador.',
	);
	@override String get mayHaveArrived => 'Nenhuma resposta do armazenamento — o arquivo pode ter chegado mesmo assim. Verifique stash.ham2k.net antes de enviar novamente';
	@override String get notSent => 'não enviado';
	@override String notArrived({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: 'Este arquivo não chegou:',
		other: 'Estes ${n} arquivos não chegaram:',
	);
	@override String get emailOffer => 'Ou, para sua conveniência, podemos enviar um e-mail com um link direto.';
	@override String get emailMe => 'Me envie email com o link';
	@override String get emailSent => 'Enviamos um link de download para seu email.';
	@override String emailFailed({required Object error}) => 'Não foi possível enviar o email: ${error}';
	@override String get freeTier => 'Contas gratuitas só podem manter um stash por vez. Assinantes podem manter quantos quiserem.';
	@override String sentStatus({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} arquivo enviado para o Armazenamento de arquivos do Ham2K (stash.ham2k.net)',
		other: '${n} arquivos enviados para o Armazenamento de arquivos do Ham2K (stash.ham2k.net)',
	);
}

// Path: operation.export.push
class _Translations$operation$export$push$pt_BR extends Translations$operation$export$push$pt {
	_Translations$operation$export$push$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sincronizar e Enviar para Serviços';
	@override String get pushOnlyTitle => 'Enviar para Serviços';
	@override String toSend({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} QSO para enviar',
		other: '${n} QSOs para enviar',
	);
	@override String toDelete({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} para remover',
		other: '${n} para remover',
	);
	@override String toSendTo({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} QSO para enviar a ${destination}',
		other: '${n} QSOs para enviar a ${destination}',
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
	@override String pending({required Object count}) => 'Pendentes: ${count}';
	@override String completed({required Object count}) => 'Concluídos: ${count}';
	@override String get button => 'Enviar';
	@override String buttonFor({required Object name}) => 'Enviar: ${name}';
	@override String progress({required Object done, required Object total}) => 'Enviando ${done} de ${total}…';
	@override String failed({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count,
		one: '${n} falhou: ${error}',
		other: '${n} falharam, o primeiro: ${error}',
	);
	@override String pushFailed({required Object error}) => 'Falha no envio: ${error}';
	@override String get timedOut => 'O serviço demorou demais para responder, então o envio parou. Envie novamente para concluir.';
	@override String loadFailed({required Object error}) => 'Não foi possível verificar os serviços: ${error}';
	@override String get checkFailed => 'Não foi possível verificar';
	@override String get review => 'Revisar';
	@override String reviewFor({required Object name}) => 'Revisar os QSOs que ${name} não aceitou';
	@override String get reviewNotKept => 'Por motivos inesperados, não foi possível preparar a lista de erros e outros problemas para revisão. Envie novamente para tentar mais uma vez.';
}

// Path: operation.spots.continents
class _Translations$operation$spots$continents$pt_BR extends Translations$operation$spots$continents$pt {
	_Translations$operation$spots$continents$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get af => 'África';
	@override String get as => 'Ásia';
	@override String get eu => 'Europa';
	@override String get na => 'América do Norte';
	@override String get oc => 'Oceania';
	@override String get sa => 'América do Sul';
	@override String get an => 'Antártida';
}

// Path: operation.spots.filters
class _Translations$operation$spots$filters$pt_BR extends Translations$operation$spots$filters$pt {
	_Translations$operation$spots$filters$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Filtrar Spots';
	@override String get band => 'Banda';
	@override String get mode => 'Modo';
	@override String get age => 'Idade';
	@override String get sources => 'Origens';
	@override String get continent => 'Continente';
	@override String get sorting => 'Ordenação';
	@override String get sortByTime => 'Por Tempo de Spot';
	@override String get sortByFrequency => 'Por Frequência';
	@override String get sortByWanted => 'Mais Procurados';
	@override String get groupByBand => 'Agrupar por Banda';
	@override String get groupCallsWithNotes => 'Agrupar Indicativos com Notas';
	@override String get alertingOnly => 'Apenas Spots com Alertas';
	@override String get sourceNoReply => 'Sem resposta';
	@override String get sourceError => 'Erro';
	@override String get sourceLocal => 'Inseridos aqui';
}

// Path: operation.spots.logConflict
class _Translations$operation$spots$logConflict$pt_BR extends Translations$operation$spots$logConflict$pt {
	_Translations$operation$spots$logConflict$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'O painel de registro está ocupado';
	@override String get editingBody => 'Você está editando um contato registrado. Registrar este spot no lugar dele ou voltar e terminar a edição?';
	@override String get composingBody => 'Você começou a inserir um contato. Registrar este spot no lugar dele ou voltar e terminar o que estava digitando?';
	@override String get goBack => 'Voltar';
	@override String get clearAndLog => 'Apagar e registrar spot';
}

// Path: settings.logging.leftieMode
class _Translations$settings$logging$leftieMode$pt_BR extends Translations$settings$logging$leftieMode$pt {
	_Translations$settings$logging$leftieMode$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Modo Canhoto';
	@override String get descriptionOn => 'Usando o layout para canhotos';
	@override String get descriptionOff => 'Usando o layout para destros';
}

// Path: settings.logging.countryFlags
class _Translations$settings$logging$countryFlags$pt_BR extends Translations$settings$logging$countryFlags$pt {
	_Translations$settings$logging$countryFlags$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bandeiras de Países';
	@override String get dx => 'Mostrar apenas para contatos DX';
	@override String get all => 'Mostrar bandeiras para todos os contatos';
	@override String get none => 'Não mostrar nenhuma bandeira';
}

// Path: settings.logging.countryFlagsDescription
class _Translations$settings$logging$countryFlagsDescription$pt_BR extends Translations$settings$logging$countryFlagsDescription$pt {
	_Translations$settings$logging$countryFlagsDescription$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get dx => 'Mostrando bandeiras apenas para contatos DX';
	@override String get all => 'Mostrando bandeiras para todos os contatos';
	@override String get none => 'Não mostrando nenhuma bandeira';
}

// Path: settings.logging.suggestDefaultOperator
class _Translations$settings$logging$suggestDefaultOperator$pt_BR extends Translations$settings$logging$suggestDefaultOperator$pt {
	_Translations$settings$logging$suggestDefaultOperator$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sugerir Operador';
	@override String get descriptionOn => 'Oferecendo seu indicativo como operador quando uma operação usa um indicativo de estação diferente';
	@override String get descriptionOff => 'Deixando o operador em branco, a menos que você o preencha';
}

// Path: settings.logging.showBearing
class _Translations$settings$logging$showBearing$pt_BR extends Translations$settings$logging$showBearing$pt {
	_Translations$settings$logging$showBearing$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mostrar Azimute';
	@override String get descriptionOn => 'Mostrando azimute estimado para a estação';
	@override String get descriptionOff => 'Não mostrando informações de azimute';
}

// Path: settings.logging.showReverseBearing
class _Translations$settings$logging$showReverseBearing$pt_BR extends Translations$settings$logging$showReverseBearing$pt {
	_Translations$settings$logging$showReverseBearing$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mostrar também azimute reverso';
	@override String get descriptionOn => 'Mostrando também o azimute a partir da estação, como "45° / 225°"';
	@override String get descriptionOff => 'Mostrando apenas o azimute para a estação';
}

// Path: settings.logging.swapLoggingFields
class _Translations$settings$logging$swapLoggingFields$pt_BR extends Translations$settings$logging$swapLoggingFields$pt {
	_Translations$settings$logging$swapLoggingFields$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Inverter campos de registro';
	@override String get oursFirst => 'Os nossos primeiro';
	@override String get theirsFirst => 'Os deles primeiro';
	@override String get byStyle => 'Conforme Run / S&P';
}

// Path: settings.logging.swapLoggingFieldsDescription
class _Translations$settings$logging$swapLoggingFieldsDescription$pt_BR extends Translations$settings$logging$swapLoggingFieldsDescription$pt {
	_Translations$settings$logging$swapLoggingFieldsDescription$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get oursFirst => 'Sempre mostrando os nossos campos primeiro';
	@override String get theirsFirst => 'Sempre mostrando os campos deles primeiro';
	@override String get byStyle => 'Mostrando os campos deles primeiro ao operar em S&P';
}

// Path: settings.logging.trackOpStyle
class _Translations$settings$logging$trackOpStyle$pt_BR extends Translations$settings$logging$trackOpStyle$pt {
	_Translations$settings$logging$trackOpStyle$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Acompanhar os estilos de operação Run / S&P';
	@override String get never => 'Nunca';
	@override String get keyer => 'Ao usar um keyer';
	@override String get always => 'Sempre';
}

// Path: settings.logging.trackOpStyleDescription
class _Translations$settings$logging$trackOpStyleDescription$pt_BR extends Translations$settings$logging$trackOpStyleDescription$pt {
	_Translations$settings$logging$trackOpStyleDescription$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get never => 'Não acompanhando se você opera em Run ou em S&P';
	@override String get keyer => 'Acompanhando a partir do momento em que você transmite uma mensagem pelo keyer, ou escolhe Run ou S&P por conta própria, em uma operação';
	@override String get always => 'Acompanhando se você opera em Run ou em S&P, e registrando isso em cada contato';
}

// Path: settings.logging.alwaysShowStyle
class _Translations$settings$logging$alwaysShowStyle$pt_BR extends Translations$settings$logging$alwaysShowStyle$pt {
	_Translations$settings$logging$alwaysShowStyle$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Sempre mostrar o indicador Run/S&P';
	@override String get descriptionOn => 'Mostrando em Run ou em S&P';
	@override String get descriptionOff => 'Mostrando apenas em Run';
}

// Path: settings.logging.autoAdvanceFields
class _Translations$settings$logging$autoAdvanceFields$pt_BR extends Translations$settings$logging$autoAdvanceFields$pt {
	_Translations$settings$logging$autoAdvanceFields$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Avançar Campos Automaticamente';
	@override String get description => 'Avançar automaticamente quando o valor completo for inserido, apenas em alguns campos (marcados com *)';
}

// Path: settings.logging.defaultReport
class _Translations$settings$logging$defaultReport$pt_BR extends Translations$settings$logging$defaultReport$pt {
	_Translations$settings$logging$defaultReport$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Reporte padrão — Fonia';
	@override String get description => 'Usado quando Enviado ou Recebido fica vazio em SSB, FM ou AM';
}

// Path: settings.logging.defaultReportCW
class _Translations$settings$logging$defaultReportCW$pt_BR extends Translations$settings$logging$defaultReportCW$pt {
	_Translations$settings$logging$defaultReportCW$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Reporte padrão — CW e modos digitais';
	@override String get description => 'Usado quando Enviado ou Recebido fica vazio em CW, RTTY e outros modos digitais';
}

// Path: settings.logging.defaultReportFT8
class _Translations$settings$logging$defaultReportFT8$pt_BR extends Translations$settings$logging$defaultReportFT8$pt {
	_Translations$settings$logging$defaultReportFT8$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Reporte padrão — FT8 e modos de sinais fracos';
	@override String get description => 'Usado quando Enviado ou Recebido fica vazio em FT8, FT4, JS8, Q65 e nos modos JT';
}

// Path: settings.logging.numbersRow
class _Translations$settings$logging$numbersRow$pt_BR extends Translations$settings$logging$numbersRow$pt {
	_Translations$settings$logging$numbersRow$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Linha de Números';
	@override String get description => 'Mostrar uma linha de teclas numéricas acima do teclado durante o registro';
}

// Path: settings.logging.numbersRowExtra
class _Translations$settings$logging$numbersRowExtra$pt_BR extends Translations$settings$logging$numbersRowExtra$pt {
	_Translations$settings$logging$numbersRowExtra$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Tecla de barra e ponto';
	@override String get description => 'Adiciona uma tecla contextual: “/” para indicativos, “.” para números';
}

// Path: settings.logging.numbersRowVibrate
class _Translations$settings$logging$numbersRowVibrate$pt_BR extends Translations$settings$logging$numbersRowVibrate$pt {
	_Translations$settings$logging$numbersRowVibrate$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Vibrar ao pressionar teclas';
	@override String get description => 'Resposta tátil quando você toca em uma tecla numérica';
}

// Path: settings.catServer.protocolOpts
class _Translations$settings$catServer$protocolOpts$pt_BR extends Translations$settings$catServer$protocolOpts$pt {
	_Translations$settings$catServer$protocolOpts$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get off => 'Desabilitado';
	@override String get rigctld => 'Hamlib rigctld';
	@override String get flrig => 'flrig';
	@override String get hrd => 'Ham Radio Deluxe®';
	@override String get n3fjp => 'N3FJP';
}

// Path: settings.cluster.errors
class _Translations$settings$cluster$errors$pt_BR extends Translations$settings$cluster$errors$pt {
	_Translations$settings$cluster$errors$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get noCall => 'nenhum indicativo do operador para fazer login';
	@override String get connectFailed => 'não foi possível acessar o nó';
	@override String get needsPassword => 'o nó pede uma senha, e nenhuma está salva';
	@override String get loginFailed => 'o nó não aceitou o login';
	@override String get disconnected => 'o nó encerrou a conexão';
	@override String get timeout => 'o nó não respondeu';
	@override String get off => 'Conectar ao cluster está desligado';
}

// Path: settings.radio.units
class _Translations$settings$radio$units$pt_BR extends Translations$settings$radio$units$pt {
	_Translations$settings$radio$units$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get ms => 'ms';
	@override String get kHz => 'kHz';
	@override String get kHzPerSecond => 'kHz/s';
	@override String get hz => 'Hz';
}

// Path: settings.radio.pttKey
class _Translations$settings$radio$pttKey$pt_BR extends Translations$settings$radio$pttKey$pt {
	_Translations$settings$radio$pttKey$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Controlar o PTT pelo Teclado';
	@override late final _Translations$settings$radio$pttKey$modes$pt_BR modes = _Translations$settings$radio$pttKey$modes$pt_BR._(_root);
	@override late final _Translations$settings$radio$pttKey$descriptions$pt_BR descriptions = _Translations$settings$radio$pttKey$descriptions$pt_BR._(_root);
	@override String get key => 'Tecla PTT';
	@override String get pill => 'TX';
	@override String get transmitting => 'Transmitindo';
}

// Path: settings.radio.smartVfoSnap
class _Translations$settings$radio$smartVfoSnap$pt_BR extends Translations$settings$radio$smartVfoSnap$pt {
	_Translations$settings$radio$smartVfoSnap$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ajuste Inteligente do VFO';
	@override String get descriptionOn => 'Arredondando a frequência para um passo razoável depois que você para de girar o dial. Apenas nos modos de voz.';
	@override String get descriptionOff => 'Ficando exatamente onde você sintonizou.';
}

// Path: settings.radio.snapDebounce
class _Translations$settings$radio$snapDebounce$pt_BR extends Translations$settings$radio$snapDebounce$pt {
	_Translations$settings$radio$snapDebounce$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ajuste Inteligente: Tempo de espera';
	@override String get description => 'Quanto tempo o dial precisa ficar parado antes de a frequência ser arredondada. Mais curto parece imediato; mais longo dá margem para um movimento lento.';
}

// Path: settings.radio.snapLongMove
class _Translations$settings$radio$snapLongMove$pt_BR extends Translations$settings$radio$snapLongMove$pt {
	_Translations$settings$radio$snapLongMove$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ajuste Inteligente: Movimento longo';
	@override String get description => 'Mova pelo menos esta distância e a frequência é arredondada para um kHz inteiro, por mais devagar que você tenha terminado.';
}

// Path: settings.radio.snapMinMove
class _Translations$settings$radio$snapMinMove$pt_BR extends Translations$settings$radio$snapMinMove$pt {
	_Translations$settings$radio$snapMinMove$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ajuste Inteligente: Menor movimento';
	@override String get description => 'Mova menos que isto e a frequência não é arredondada, assim a sintonia fina não é alterada.';
}

// Path: settings.radio.snapMinSpeed
class _Translations$settings$radio$snapMinSpeed$pt_BR extends Translations$settings$radio$snapMinSpeed$pt {
	_Translations$settings$radio$snapMinSpeed$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ajuste Inteligente: Movimento mais lento';
	@override String get description => 'Gire o dial mais devagar que isto e a frequência não é arredondada, a menos que tenha sido um movimento longo.';
}

// Path: settings.radio.enterSends
class _Translations$settings$radio$enterSends$pt_BR extends Translations$settings$radio$enterSends$pt {
	_Translations$settings$radio$enterSends$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get pillOff => 'ESM Desligado';
	@override String get pillRun => 'ESM Run';
	@override String get pillSp => 'ESM S&P';
	@override String get field => 'Enter envia mensagens';
	@override String get off => 'Desligado';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
	@override String semantics({required Object state}) => 'Enter Envia Mensagens: ${state}. Toque para mudar.';
}

// Path: settings.radio.keyerSpeed
class _Translations$settings$radio$keyerSpeed$pt_BR extends Translations$settings$radio$keyerSpeed$pt {
	_Translations$settings$radio$keyerSpeed$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Velocidade do keyer';
	@override String get unit => 'WPM';
	@override String pill({required Object wpm}) => '${wpm} wpm';
}

// Path: settings.radio.cwMessages
class _Translations$settings$radio$cwMessages$pt_BR extends Translations$settings$radio$cwMessages$pt {
	_Translations$settings$radio$cwMessages$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mensagens do Keyer de CW';
	@override String get notSupported => 'O rádio atual não suporta manipulação de CW';
	@override String key({required Object n}) => 'M${n}';
	@override String messageTitle({required Object n}) => 'Mensagem ${n}';
	@override String get labelField => 'Rótulo';
	@override String labelKey({required Object n}) => 'Rótulo de F${n}';
	@override String get details => 'Detalhes';
	@override String get empty => '(vazia)';
	@override String get sets => 'Conjunto de Mensagens';
	@override String get setDefault => 'Padrão';
	@override String get setPota => 'POTA';
	@override String get setEsm => 'Mensagens ESM';
	@override String get setSaved => 'Minhas Mensagens';
	@override String get setsTitle => 'Conjuntos de Mensagens de CW';
	@override String get manageSets => 'Gerenciar Conjuntos de CW…';
	@override String get fileLabel => 'Conjunto de mensagens de CW do Ham2K';
	@override String get fileStem => 'Mensagens de CW';
	@override String get repeat => 'Repetir Mensagem 1';
	@override String get repeatShort => 'Repetir M1';
	@override String get cooldown => 'Pausa antes de repetir';
	@override String cooldownSeconds({required Object n}) => '${n} segundos';
	@override String get repeatWait => 'Repetindo';
	@override String get keyboard => 'Digite para enviar';
	@override String get keyboardField => 'Digite para enviar';
	@override String get help => 'Ajuda';
	@override String get helpTitle => 'Escrevendo Mensagens de CW';
	@override String get helpIntro => 'As mensagens podem usar modelos com os seguintes valores:';
	@override String get helpOpCall => 'Seu indicativo';
	@override String get helpQsoCall => 'O indicativo deles — em uma pilha //, o indicativo que será registrado';
	@override String get helpQsoFullCall => 'O indicativo deles, se houver um indicativo válido; em branco para um parcial';
	@override String get helpQsoPartial => 'Um indicativo parcial; em branco se houver um indicativo completo válido';
	@override String get helpQsoNextCall => 'Em uma pilha //, o indicativo que será selecionado para registrar em seguida, se houver um indicativo completo válido';
	@override String get helpQsoNextPartial => 'Em uma pilha //, o próximo parcial depois de registrar o contato atual';
	@override String get helpQsoName => 'O primeiro nome deles, como digitado ou, na falta disso, o da consulta';
	@override String get helpQsoState => 'O estado deles, como digitado ou, na falta disso, o da consulta';
	@override String get helpKeyerMsg => 'A mensagem 1 como seria enviada, dentro de outra mensagem. Válido para as mensagens de 1 a 8';
	@override String get helpQsoRst => 'O reporte que você está enviando';
	@override String get helpQsoSerial => 'Seu número de série, em um concurso que envia um';
	@override String get helpPad => 'Completa com zeros até esse número de dígitos: 7 é enviado como 007';
	@override String get helpCut => 'Números abreviados, T para 0 e N para 9: 599 é enviado como 5NN';
	@override String get helpCutDigits => 'Escolhe os dígitos a abreviar, entre aspas — 0 é T, 1 é A, 5 é E, 9 é N';
	@override String get helpFullExample => 'Exemplo completo:';
	@override String get helpExample => 'Envia W1AW 5NN TT7';
	@override String get helpEsmIntro => 'Com Enter Envia Mensagens ligado, o Enter envia as mensagens pela tecla de função de cada uma, como faz o N1MM. O conjunto Mensagens ESM começa com estas:';
	@override String get helpEsmCq => 'Em Run, Enter com o campo de indicativo vazio chama CQ';
	@override String get helpEsmExchange => 'Seu reporte: depois do indicativo deles em Run, depois que eles respondem em S&P';
	@override String get helpEsmThanks => 'Agradecimento, depois que o contato foi registrado: qso é o contato como registrado, next é o próximo da fila';
	@override String get helpEsmMyCall => 'Em S&P, seu indicativo para a estação que você está respondendo';
	@override String get helpEsmHisCall => 'Em Run, o indicativo deles antes do seu reporte';
	@override String get helpEsmAgain => 'Pede de novo quando nada do reporte deles foi copiado';
	@override String get helpEsmStackThanks => 'F3 sugerido para pilhas //: agradece, depois chama a próxima estação da pilha e envia seu reporte, ou pede o retorno de um parcial (TU KR?); sem mais ninguém, apenas TU';
}

// Path: settings.radio.keyerControl
class _Translations$settings$radio$keyerControl$pt_BR extends Translations$settings$radio$keyerControl$pt {
	_Translations$settings$radio$keyerControl$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get label => 'Keyer';
	@override String get cw => 'WPM';
	@override String cwSpeed({required Object wpm}) => '${wpm} WPM';
	@override String get voice => 'Voz';
}

// Path: settings.radio.voiceMessages
class _Translations$settings$radio$voiceMessages$pt_BR extends Translations$settings$radio$voiceMessages$pt {
	_Translations$settings$radio$voiceMessages$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mensagens do Keyer de Fonia';
	@override String get notSupported => 'O rádio atual não suporta mensagens de Fonia';
	@override String key({required Object n}) => 'M${n}';
	@override String message({required Object n}) => 'Mensagem ${n}';
	@override String messageTitle({required Object n}) => 'Memória de voz ${n}';
	@override String get labelField => 'Rótulo';
	@override String labelKey({required Object n}) => 'Rótulo da memória de voz ${n}';
	@override String durationSeconds({required Object n}) => '${n} s';
	@override String get emptyOnRadio => 'Vazia';
	@override String get notMeasured => 'Duração desconhecida';
	@override String get recordButton => 'Gravar';
	@override String get stopButton => 'Parar';
	@override String get repeat => 'Repetir Mensagem 1';
	@override String recordHelpTitle({required Object model}) => 'Notas do ${model}:';
	@override String namedOnDevice({required Object device}) => 'Estas memórias estão no rádio de ${device}. Os nomes e as durações delas pertencem a esse dispositivo.';
	@override String get namedOnRadio => 'Salvo no rádio, onde os outros clientes dele também o veem.';
	@override String get recordHelpYaesuDvs => 'Aguarde o indicador [REC] no rádio, depois mantenha o botão PTT pressionado e grave sua mensagem. Termine pressionando o botão PARAR aqui no app antes de soltar o PTT, para evitar cliques indesejados.';
	@override String get recordHelpFt891 => 'Aguarde o indicador [REC] piscar pelo menos quatro vezes, depois mantenha o botão PTT pressionado e grave sua mensagem. Termine pressionando o botão PARAR aqui no app antes de soltar o PTT, para evitar cliques indesejados.';
	@override String get recordHelpK3 => 'Ajuste o ganho de MIC para 5 barras de ALC nos picos de voz. Toque em REC (nunca no PTT), depois em M1–M4, fale e toque em REC para parar. Mantenha REC pressionado para alternar entre os dois bancos do rádio.';
	@override String get pill => 'Voz';
	@override String play({required Object n}) => 'Reproduzir memória ${n}';
	@override String get stop => 'Parar';
	@override String record({required Object n}) => 'Gravar memória ${n}';
	@override String get stopRecording => 'Parar gravação';
	@override String get playing => 'Reproduzindo…';
	@override String get recording => 'Gravando…';
	@override String recordingMemory({required Object label}) => 'Gravando ${label}';
	@override String get doubtful => 'O rádio reproduziu? Ele informou logo em seguida que estava ocioso.';
	@override String get recordOnRadio => 'Você precisa gravar as memórias no próprio rádio.';
	@override String get sets => 'Conjunto de Mensagens';
	@override String get soundFilesSet => 'Arquivos de som neste computador';
	@override String get openFileButton => 'Abrir Arquivo';
	@override String deleteSetConfirm({required Object name}) => 'Excluir ${name} e suas gravações? Isso não pode ser desfeito.';
	@override String get setsTitle => 'Conjuntos de Mensagens de Voz';
	@override String get manageSets => 'Gerenciar Conjuntos de Voz…';
	@override String get fileLabel => 'Conjunto de mensagens de voz do Ham2K';
	@override String get fileStem => 'Mensagens de Voz';
	@override String get output => 'Enviar áudio para';
	@override String outputFor({required Object radio}) => 'Enviar áudio do Rádio ${radio} para';
	@override String get input => 'Gravar de';
	@override String get outputRadio => 'Enviar ao rádio pela rede';
	@override String get inputDefault => 'Padrão do sistema';
	@override String get pickDevice => 'Escolha um dispositivo de som';
	@override String deviceMissing({required Object name}) => '${name} (não conectado)';
	@override String get lead => 'Atraso ao acionar';
	@override String get tail => 'Atraso ao soltar';
	@override String millis({required Object n}) => '${n} ms';
	@override String get listenButton => 'Escutar';
	@override String get notRecorded => 'Não gravada';
	@override String get unplayable => 'Não é possível reproduzir este arquivo';
	@override String get problemNoOutput => 'Escolha o dispositivo de som que alimenta o rádio antes de reproduzir uma mensagem.';
	@override String get problemOutputMissing => 'O dispositivo de som que alimenta o rádio não está conectado.';
	@override String get problemInputMissing => 'O dispositivo de gravação não está conectado.';
	@override String get problemDeviceFailed => 'Não foi possível abrir o dispositivo de som.';
	@override String get problemNotRecorded => 'Essa mensagem ainda não tem gravação.';
	@override String get problemRecordingSilent => 'O dispositivo de gravação não captou nenhum som, então a mensagem ficou como estava. Verifique a entrada e se o app tem permissão para usar o microfone.';
	@override String get problemRadioAudioUnavailable => 'O rádio não está aceitando áudio do app no momento. É necessária uma conexão de rede com o rádio.';
	@override String get problemSourceRefused => 'O rádio não mudou o áudio de transmissão para o app, então a mensagem parou. Configure o rádio para transmitir o áudio do app.';
	@override String get problemCannotKey => 'O PTT deste rádio não pode ser acionado por CAT, então o computador não consegue reproduzir mensagens nele.';
	@override String get problemUnplayable => 'O arquivo dessa mensagem não é um arquivo de som que o app consiga reproduzir. Use um arquivo WAV, FLAC ou MP3, ou grave-a novamente.';
	@override String get problemRecordingFailed => 'A gravação foi interrompida, então a mensagem ficou como estava. Verifique se o dispositivo de gravação ainda está conectado e se há espaço no disco.';
	@override String get problemFileFailed => 'Não foi possível salvar a gravação no lugar da mensagem, então a mensagem ficou como estava.';
	@override String problemWordsMissing({required Object words}) => 'Essa mensagem precisa de palavras que você ainda não gravou: ${words}.';
	@override String problemTemplateFailed({required Object error}) => 'O modelo dessa mensagem tem um problema: ${error}';
	@override String get problemNoOperation => 'Mensagens ditas com suas palavras são reproduzidas em uma operação ou em Caça, onde há um contato para quem dizê-las.';
	@override String get problemNothingSaid => 'Essa mensagem não diz nada para este contato.';
	@override String get templateField => 'Dizer com minhas palavras';
	@override String get templateHelp => 'Deixe vazio para reproduzir a gravação. Caso contrário, a mensagem é dita com as palavras que você gravou, preenchidas para cada contato, usando estes valores:';
	@override String get help => 'Ajuda';
	@override String get helpTitle => 'Dizendo Mensagens com Suas Palavras';
	@override String get helpFullExample => 'Uma mensagem inteira:';
	@override String get helpExample => 'O indicativo deles, o reporte deles e sua gravação de “QSL?”';
	@override String get playOnRadio => 'Reproduzir no Rádio';
	@override String get templateHelpCall => 'Indicativo deles';
	@override String get templateHelpReport => 'O reporte que você dá a eles';
	@override String get templateHelpMessage => 'A gravação da mensagem 2, reproduzida como foi gravada';
	@override String get voiced => 'Dita com suas palavras';
	@override String willSay({required Object words}) => 'Diz: ${words}';
	@override String willSayMissing({required Object words}) => 'Ainda não gravadas: ${words}';
	@override String get previewNoOperation => 'Abra uma operação para ver o que será dito.';
	@override String get wordsDescription => 'Use sua própria voz para indicativos, números e mais.';
}

// Path: settings.radio.voiceWords
class _Translations$settings$radio$voiceWords$pt_BR extends Translations$settings$radio$voiceWords$pt {
	_Translations$settings$radio$voiceWords$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Gravações de Palavras';
	@override String get callField => 'Palavras para o operador';
	@override String get intro => 'Grave cada palavra ou número três vezes, emendadas rapidamente, do jeito que você fala em um indicativo. Frases mais longas são gravadas só uma vez. Grave outra leitura, até cinco, e as mensagens as misturam, para nunca soarem iguais duas vezes.';
	@override String get recordAnother => 'Gravar Outra';
	@override String reading({required Object n}) => 'Gravação ${n}';
	@override String takeOpening({required Object n}) => 'Repetição inicial ${n}';
	@override String takeMiddle({required Object n}) => 'Repetição do meio ${n}';
	@override String takeClosing({required Object n}) => 'Repetição final ${n}';
	@override String get deleteReading => 'Excluir gravação';
	@override String deleteReadingTitle({required Object word}) => 'Excluir esta gravação de “${word}”?';
	@override String get recordAll => 'Gravar Tudo';
	@override String get deleteAll => 'Excluir Tudo';
	@override String deleteAllTitle({required Object call}) => 'Excluir todas as gravações de ${call}?';
	@override String get recordAllIntro => 'Leia cada uma como você falaria no ar e depois pare. Cada palavra que você disse é reproduzida separadamente: aceite-a e siga para a próxima, ou grave-a de novo.';
	@override String recordAllSet({required Object n, required Object missing, required Object total}) => 'Conjunto ${n}: ${missing} de ${total} ainda por gravar';
	@override String get recordAllDone => 'Todas as palavras têm as cinco gravações de cada repetição.';
	@override String get reRecord => 'Regravar (Backspace)';
	@override String get acceptNext => 'Próxima (Espaço)';
	@override String get recordSpace => 'Gravar (Espaço)';
	@override String get stopSpace => 'Parar (Espaço)';
	@override String get skip => 'Pular';
	@override String get splitWordCount => 'Não foi possível encontrar todas as palavras. Leia de novo, com um pouco mais de clareza.';
	@override String recordingOne({required Object word}) => 'Diga “${word} ${word} ${word}” e depois pressione Parar.';
	@override String recordingOnce({required Object words}) => 'Diga “${words}” e depois pressione Parar.';
	@override String get notRecorded => 'Não gravada';
	@override String get addPhrase => 'Adicionar Frase';
	@override String get phraseField => 'Frase, como você a escreve em uma mensagem';
	@override String get deletePhrase => 'Excluir frase';
	@override String get tryField => 'Experimente dizer';
	@override String get pauseLetters => 'Pausa entre letras';
	@override String get pauseWords => 'Pausa entre palavras';
	@override String pauseValue({required Object ms}) => '${ms} ms';
	@override String get speed => 'Velocidade';
	@override String speedValue({required Object speed}) => '${speed}×';
	@override String get advancedSettings => 'Configurações Avançadas';
	@override String get splitSilent => 'A gravação está em silêncio.';
	@override String get splitNotThreeTakes => 'Não foi possível encontrar três repetições. Diga a palavra três vezes, emendadas, e tente novamente.';
	@override String get splitLineCount => 'Não foi possível encontrar todas as palavras na leitura. Leia cada uma três vezes, respirando entre as palavras.';
	@override String get splitLinesTooClose => 'Não foi possível distinguir as palavras. Faça uma pausa mais longa para respirar entre as palavras.';
}

// Path: settings.radio.avoidZeroBeat
class _Translations$settings$radio$avoidZeroBeat$pt_BR extends Translations$settings$radio$avoidZeroBeat$pt {
	_Translations$settings$radio$avoidZeroBeat$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Evitar Batimento Zero em Spots';
	@override String get descriptionOn => 'Com um rádio conectado, sintonizando alguns Hz fora de um spot de CW, para que nem todos que respondem chamem na mesma nota.';
	@override String get descriptionOff => 'Sintonizando exatamente na frequência do spot.';
}

// Path: settings.radio.zeroBeatRange
class _Translations$settings$radio$zeroBeatRange$pt_BR extends Translations$settings$radio$zeroBeatRange$pt {
	_Translations$settings$radio$zeroBeatRange$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Batimento Zero: Margem de desvio';
	@override String get description => 'A que distância da frequência do spot parar, para qualquer lado. O desvio nunca fica perto de zero — isso seria batimento zero de novo.';
}

// Path: settings.map.style
class _Translations$settings$map$style$pt_BR extends Translations$settings$map$style$pt {
	_Translations$settings$map$style$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Estilo do Mapa';
}

// Path: settings.map.showCallsigns
class _Translations$settings$map$showCallsigns$pt_BR extends Translations$settings$map$showCallsigns$pt {
	_Translations$settings$map$showCallsigns$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mostrar Indicativos';
	@override String get description => 'Cada contato é uma etiqueta com seu indicativo, na cor da sua banda';
}

// Path: settings.map.showGrayline
class _Translations$settings$map$showGrayline$pt_BR extends Translations$settings$map$showGrayline$pt {
	_Translations$settings$map$showGrayline$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mostrar Grayline';
	@override String get description => 'Escurece o lado noturno da Terra, com o crepúsculo em gradiente';
}

// Path: settings.map.movement
class _Translations$settings$map$movement$pt_BR extends Translations$settings$map$movement$pt {
	_Translations$settings$map$movement$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Movimentos do Mapa';
	@override String get zoomLine => 'Zoom na linha do QSO atual';
	@override String get zoomLocation => 'Zoom na localização do QSO atual';
	@override String get centerLine => 'Centralizar na linha do QSO atual';
	@override String get centerLocation => 'Centralizar na localização do QSO atual';
	@override String get none => 'Não mudar a visualização do mapa';
}

// Path: settings.map.framing
class _Translations$settings$map$framing$pt_BR extends Translations$settings$map$framing$pt {
	_Translations$settings$map$framing$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Enquadramento do Mapa';
	@override String get allQsos => 'Enquadrar para mostrar todos os QSOs';
	@override String get country => 'Enquadrar para caber nosso país';
	@override String get continent => 'Enquadrar para caber nosso continente';
	@override String get world => 'Enquadrar o mundo inteiro';
	@override String get none => 'Não mudar a visualização do mapa';
}

// Path: settings.map.styleOpts
class _Translations$settings$map$styleOpts$pt_BR extends Translations$settings$map$styleOpts$pt {
	_Translations$settings$map$styleOpts$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get automatic => 'Automático';
	@override String get liberty => 'Liberty';
	@override String get bright => 'Bright';
	@override String get positron => 'Positron';
	@override String get voyager => 'Voyager';
	@override String get darkMatter => 'Dark Matter';
}

// Path: settings.privacy.shareAppData
class _Translations$settings$privacy$shareAppData$pt_BR extends Translations$settings$privacy$shareAppData$pt {
	_Translations$settings$privacy$shareAppData$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Compartilhar dados de uso do app';
	@override String get descriptionOn => 'Compartilhando dados de uso, configuração, falhas e desempenho para nos ajudar a melhorar o app';
	@override String get descriptionOff => 'Mantendo privados os dados de uso do aplicativo.\nA equipe do Ham2K não poderá detectar falhas ou outros problemas.';
}

// Path: settings.privacy.shareOpData
class _Translations$settings$privacy$shareOpData$pt_BR extends Translations$settings$privacy$shareOpData$pt {
	_Translations$settings$privacy$shareOpData$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Compartilhar dados de operação';
	@override String get descriptionOn => 'Compartilhando alguns dados de operação publicamente e com outros usuários';
	@override String get descriptionOff => 'Mantendo os dados de operação privados';
}

// Path: settings.station.models
class _Translations$settings$station$models$pt_BR extends Translations$settings$station$models$pt {
	_Translations$settings$station$models$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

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
	@override String get rigctldNodeName => 'Meu Rádio (via rigctld)';
	@override String get flrig => 'Rádio controlado via flrig';
	@override String get flrigNodeName => 'Meu Rádio (via flrig)';
	@override String get hrd => 'Rádio controlado via Ham Radio Deluxe®';
	@override String get hrdNodeName => 'Meu Rádio (via HRD)';
	@override String get n3fjp => 'Rádio controlado via N3FJP';
	@override String get n3fjpNodeName => 'Meu Rádio (via N3FJP)';
	@override String get commander => 'Rádio controlado via DXLab Commander';
	@override String get commanderNodeName => 'Meu Rádio (via Commander)';
	@override String get antenna => 'Antena';
	@override String get key => 'Manipulador de CW';
	@override String get midiController => 'Controlador MIDI';
	@override String get winkeyer => 'WinKeyer';
	@override String get nmeaGps => 'Receptor GPS';
	@override String get gpsd => 'gpsd';
	@override String get placeholderRadio => 'Rádio Simulado';
	@override String get placeholderRadioNodeName => 'Rádio Simulado';
	@override String get simulatedRotator => 'Rotor Simulado';
	@override String get simulatedSwitch => 'Chave de Antenas Simulada';
	@override String get antennaGenius => '4O3A Antenna Genius';
	@override String get sierraCoax => 'Chave Coaxial Sierra Radio CX-1';
	@override String get gs232a => 'Interface de Rotor Yaesu GS-232A';
	@override String get pstRotator => 'PstRotator (Controle UDP)';
	@override String get buddihex => 'Rotor de Mastro BuddiHex (MastWerks)';
	@override String get rotctld => 'Hamlib rotctld';
	@override String get everywareServer => 'Servidor Green Heron Everyware';
	@override String get everywareRotor => 'Rotor Green Heron Everyware';
	@override String get everywareSwitch => 'Chave Green Heron Everyware';
	@override String get everywareDirectional => 'Chave direcional Green Heron Everyware';
	@override String get otrsp => 'Chave SO2R (OTRSP)';
	@override String get rigSelectPro => 'DX Engineering RigSelect Pro';
	@override String get ycccSo2r => 'YCCC SO2R Box';
	@override String get so2rduino => 'SO2Rduino';
	@override String get rtlSdr => 'RTL-SDR';
	@override String get nesdr => 'Nooelec NESDR';
	@override String get sdrplay => 'SDRplay RSP';
	@override String get airspy => 'Airspy R2 / Mini';
	@override String get airspyHf => 'Airspy HF+';
	@override String get spyServer => 'SpyServer (qualquer receptor)';
	@override String get speExpert => 'SPE Expert 1.3K-FA, 1.5K-FA, 2K-FA';
	@override String get speExpertNode => 'SPE Expert';
}

// Path: settings.station.transports
class _Translations$settings$station$transports$pt_BR extends Translations$settings$station$transports$pt {
	_Translations$settings$station$transports$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get network => 'Rede/WiFi';
	@override String get networkListen => 'Rede/WiFi (Entrada)';
	@override String get tci => 'TCI';
	@override String get secureNetwork => 'Rede/WiFi Segura';
	@override String get usbSerial => 'Serial USB';
	@override String get wifi => 'Rede/WiFi';
	@override String get bluetoothSerial => 'Serial Bluetooth';
	@override String get bleSerial => 'Bluetooth LE';
	@override String get serialTcp => 'Serial via TCP';
	@override String get placeholder => 'Provisório';
	@override String get usb => 'USB';
	@override String get everywareServer => 'Pelo servidor Everyware dele';
}

// Path: settings.station.systemLocation
class _Translations$settings$station$systemLocation$pt_BR extends Translations$settings$station$systemLocation$pt {
	_Translations$settings$station$systemLocation$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get windows => 'Serviços de Localização do Windows';
	@override String get macos => 'Serviços de Localização do macOS';
	@override String get linux => 'Serviços de Localização do Linux';
	@override String get browser => 'Localização do Navegador';
	@override String get device => 'Localização do Dispositivo';
}

// Path: settings.station.antennaTypes
class _Translations$settings$station$antennaTypes$pt_BR extends Translations$settings$station$antennaTypes$pt {
	_Translations$settings$station$antennaTypes$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get dipole => 'Dipolo';
	@override String get vertical => 'Vertical';
	@override String get yagiBeam => 'Yagi / Direcional';
	@override String get loop => 'Loop';
	@override String get longWire => 'Fio Longo / EFHW';
	@override String get otherType => 'Outro';
}

// Path: settings.station.keyTypes
class _Translations$settings$station$keyTypes$pt_BR extends Translations$settings$station$keyTypes$pt {
	_Translations$settings$station$keyTypes$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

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
class _Translations$settings$station$midi$pt_BR extends Translations$settings$station$midi$pt {
	_Translations$settings$station$midi$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get name => 'Nome';
	@override String get device => 'Dispositivo';
	@override String get deviceNone => 'Escolha um dispositivo';
	@override String deviceMissing({required Object name}) => '${name} (não conectado)';
	@override String get statusConnected => 'Conectado';
	@override String get statusWaiting => 'Não conectado — conecte-o ou ligue-o';
	@override String get statusNoDevice => 'Escolha qual dispositivo é este controlador';
	@override String get statusUnavailable => 'O MIDI não está disponível neste dispositivo';
	@override String statusFailed({required Object message}) => 'Não foi possível abri-lo: ${message}';
	@override String get lastMessage => 'Última mensagem';
	@override String get lastNone => 'Mova um controle para ver o que ele envia';
	@override String get notMapped => 'não mapeado';
	@override String shortcut({required Object command}) => 'atalho ${command}';
	@override String get sectionRadioA => 'Rádio A';
	@override String get sectionRadioB => 'Rádio B';
	@override String get radioBNeedsSo2r => 'Os controles do Rádio B só atuam enquanto o SO2R está ligado.';
	@override String get sectionKeying => 'Mensagens';
	@override String get learn => 'Aprender';
	@override String get learning => 'Mova um controle…';
	@override String get clear => 'Apagar';
	@override String get unmapped => '—';
	@override String get needsButton => 'Precisa de um botão ou pad — tente outro';
	@override String get needsEncoder => 'Precisa de um knob que envie CC — tente outro';
	@override String get needsFader => 'Precisa de um knob ou controle deslizante — tente outro';
	@override String get coding => 'Codificação';
	@override late final _Translations$settings$station$midi$codings$pt_BR codings = _Translations$settings$station$midi$codings$pt_BR._(_root);
	@override String get step => 'Passo';
	@override String get stepCw => 'Passo em CW';
	@override String get pttHold => 'Manter pressionado';
	@override String get pttToggle => 'Alternar';
	@override String get pttMode => 'Modo do PTT';
	@override String settingsFor({required Object target}) => 'Configurações de ${target}';
	@override late final _Translations$settings$station$midi$control$pt_BR control = _Translations$settings$station$midi$control$pt_BR._(_root);
	@override late final _Translations$settings$station$midi$targets$pt_BR targets = _Translations$settings$station$midi$targets$pt_BR._(_root);
	@override late final _Translations$settings$station$midi$ignored$pt_BR ignored = _Translations$settings$station$midi$ignored$pt_BR._(_root);
}

// Path: settings.station.amplifierWarnings
class _Translations$settings$station$amplifierWarnings$pt_BR extends Translations$settings$station$amplifierWarnings$pt {
	_Translations$settings$station$amplifierWarnings$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get amplifierAlarm => 'Alarme do amplificador';
	@override String get noAntenna => 'Nenhuma antena selecionada';
	@override String get antennaSwr => 'ROE alta na antena';
	@override String get noBand => 'Nenhuma banda válida';
	@override String get powerLimit => 'Limite de potência excedido';
	@override String get overheating => 'Superaquecimento';
	@override String get tunerUnavailable => 'Acoplador indisponível';
	@override String get tuningWithoutPower => 'Sintonia sem potência';
	@override String get tunerBypassed => 'Acoplador em bypass';
	@override String get heldByRemote => 'Mantido ligado remotamente';
	@override String get combinerOverheating => 'Superaquecimento do combinador';
	@override String get combinerFault => 'Falha no combinador';
	@override String get generic => 'Aviso';
}

// Path: settings.station.amplifierAlarms
class _Translations$settings$station$amplifierAlarms$pt_BR extends Translations$settings$station$amplifierAlarms$pt {
	_Translations$settings$station$amplifierAlarms$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get swr => 'ROE acima do limite';
	@override String get protection => 'Proteção acionada';
	@override String get overdrive => 'Excitação excessiva na entrada';
	@override String get overheating => 'Superaquecimento';
	@override String get combinerFault => 'Falha no combinador';
	@override String get generic => 'Desarmado';
}

// Path: operation.layout.panels.weatherConditions
class _Translations$operation$layout$panels$weatherConditions$pt_BR extends Translations$operation$layout$panels$weatherConditions$pt {
	_Translations$operation$layout$panels$weatherConditions$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get unknown => 'Desconhecido';
	@override String get sunny => 'Ensolarado';
	@override String get clear => 'Céu Limpo';
	@override String get mainlySunny => 'Predominantemente Ensolarado';
	@override String get mainlyClear => 'Predominantemente Limpo';
	@override String get partlyCloudy => 'Parcialmente Nublado';
	@override String get cloudy => 'Nublado';
	@override String get foggy => 'Neblina';
	@override String get rimeFog => 'Neblina com Geada';
	@override String get lightDrizzle => 'Garoa Fraca';
	@override String get drizzle => 'Garoa';
	@override String get heavyDrizzle => 'Garoa Forte';
	@override String get lightFreezingDrizzle => 'Garoa Congelante Fraca';
	@override String get freezingDrizzle => 'Garoa Congelante';
	@override String get lightRain => 'Chuva Fraca';
	@override String get rain => 'Chuva';
	@override String get heavyRain => 'Chuva Forte';
	@override String get lightFreezingRain => 'Chuva Congelante Fraca';
	@override String get freezingRain => 'Chuva Congelante';
	@override String get lightSnow => 'Neve Fraca';
	@override String get snow => 'Neve';
	@override String get heavySnow => 'Neve Forte';
	@override String get snowGrains => 'Grãos de Neve';
	@override String get lightShowers => 'Pancadas de Chuva Fracas';
	@override String get showers => 'Pancadas de Chuva';
	@override String get heavyShowers => 'Pancadas de Chuva Fortes';
	@override String get lightSnowShowers => 'Pancadas de Neve Fracas';
	@override String get snowShowers => 'Pancadas de Neve';
	@override String get thunderstorm => 'Tempestade';
	@override String get lightThunderstormsWithHail => 'Tempestades Fracas com Granizo';
	@override String get thunderstormWithHail => 'Tempestade com Granizo';
}

// Path: settings.radio.pttKey.modes
class _Translations$settings$radio$pttKey$modes$pt_BR extends Translations$settings$radio$pttKey$modes$pt {
	_Translations$settings$radio$pttKey$modes$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get off => 'Não';
	@override String get toggle => 'Alternar';
	@override String get hold => 'Manter pressionado';
}

// Path: settings.radio.pttKey.descriptions
class _Translations$settings$radio$pttKey$descriptions$pt_BR extends Translations$settings$radio$pttKey$descriptions$pt {
	_Translations$settings$radio$pttKey$descriptions$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get off => 'O teclado não aciona o PTT do rádio.';
	@override String get toggle => 'Nos modos de Fonia, a tecla PTT aciona o PTT do rádio e pressioná-la de novo o solta. O PTT é solto sozinho depois de um minuto.';
	@override String get hold => 'Nos modos de Fonia, o rádio transmite enquanto a tecla PTT é mantida pressionada, por até um minuto.';
}

// Path: settings.station.midi.codings
class _Translations$settings$station$midi$codings$pt_BR extends Translations$settings$station$midi$codings$pt {
	_Translations$settings$station$midi$codings$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get relative => 'Relativo (auto)';
	@override String get twos => 'Relativo (complemento de dois)';
	@override String get offset64 => 'Relativo (deslocamento 64)';
	@override String get sign => 'Relativo (bit de sinal)';
	@override String get absolute => 'Knob absoluto';
}

// Path: settings.station.midi.control
class _Translations$settings$station$midi$control$pt_BR extends Translations$settings$station$midi$control$pt {
	_Translations$settings$station$midi$control$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String cc({required Object number, required Object channel}) => 'CC ${number} · canal ${channel}';
	@override String note({required Object number, required Object channel}) => 'Nota ${number} · canal ${channel}';
	@override String pb({required Object channel}) => 'Pitch bend · canal ${channel}';
}

// Path: settings.station.midi.targets
class _Translations$settings$station$midi$targets$pt_BR extends Translations$settings$station$midi$targets$pt {
	_Translations$settings$station$midi$targets$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get vfoCoarse => 'VFO Grosso';
	@override String get vfoFine => 'VFO Fino';
	@override String get ptt => 'PTT';
	@override String get power => 'Potência';
	@override String get wpm => 'Velocidade do Keyer';
	@override String get bandUp => 'Banda Acima';
	@override String get bandDown => 'Banda Abaixo';
	@override String get modeNext => 'Próximo Modo';
	@override String get passbandLow => 'Borda Inferior da Banda Passante';
	@override String get passbandHigh => 'Borda Superior da Banda Passante';
	@override String get afGain => 'Ganho de AF';
	@override String get rfGain => 'Ganho de RF';
	@override String get mute => 'Mudo';
	@override String message({required Object n}) => 'Mensagem ${n}';
	@override String get stop => 'Parar Transmissão';
}

// Path: settings.station.midi.ignored
class _Translations$settings$station$midi$ignored$pt_BR extends Translations$settings$station$midi$ignored$pt {
	_Translations$settings$station$midi$ignored$pt_BR._(TranslationsPtBr root) : this._root = root, super.internal(root);

	final TranslationsPtBr _root; // ignore: unused_field

	// Translations
	@override String get noRadio => 'nenhum rádio';
	@override String get so2rOff => 'o SO2R está desligado';
	@override String get dataMode => 'não sintoniza em modo Digital';
	@override String get noPtt => 'este rádio não tem PTT que o app possa acionar';
	@override String get notPhone => 'o PTT só é acionado em modos de Fonia';
	@override String get keyedElsewhere => 'já acionado por outra origem — deixado como está';
	@override String get unsupported => 'o rádio não informa isso';
	@override String get noMovement => 'nenhum movimento';
	@override String get muteNeedsAf => 'este rádio silencia pelo ganho de AF — mova antes o controle Ganho de AF uma vez';
}

/// The flat map containing all translations for locale <pt-BR>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsPtBr {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.save' => 'Salvar',
			'common.ok' => 'OK',
			'common.cancel' => 'Cancelar',
			'common.delete' => 'Excluir',
			'common.create' => 'Criar',
			'common.error' => 'Erro',
			'common.close' => 'Fechar',
			'common.done' => 'Concluído',
			'common.revert' => 'Reverter',
			'common.callsign' => 'Indicativo',
			'common.clear' => 'Apagar',
			'common.dismiss' => 'Dispensar',
			'common.copyDetails' => 'Copiar detalhes',
			'common.expand' => 'Expandir',
			'common.collapse' => 'Recolher',
			'common.list.pair' => ({required Object first, required Object second}) => '${first} e ${second}',
			'common.list.more' => ({required Object first, required Object rest}) => '${first}, ${rest}',
			'onboarding.welcomeHeading' => 'Bem-vindo ao Ham2K Power Logger!',
			'onboarding.welcomeBody' => 'Temos algumas perguntas para atender melhor às suas necessidades.',
			'onboarding.skip' => 'Pular',
			'onboarding.kContinue' => 'Continuar',
			'onboarding.back' => 'Voltar',
			'onboarding.next' => 'Avançar',
			'onboarding.done' => 'Concluído',
			'onboarding.callsignTitle' => 'Qual é o seu indicativo?',
			'onboarding.callsignBody' => 'Você precisa de uma licença de radioamador para que este app seja útil',
			'onboarding.callsignLabel' => 'Indicativo do Operador',
			'onboarding.alreadyHaveAccount' => 'Já tem uma conta?',
			'onboarding.foundSiblingTitle' => 'Vincular uma conta existente?',
			'onboarding.foundSiblingBody' => ({required Object app}) => 'Encontramos o ${app} neste dispositivo. Vincule este app à mesma conta e seu indicativo e seus logs virão junto.',
			'onboarding.foundPoloBody' => 'Encontramos uma versão antiga do Ham2K Portable Logger neste dispositivo. Vincule este app à mesma conta e seu indicativo e seus logs virão junto.',
			'onboarding.foundSiblingsBody' => 'Encontramos outros apps Ham2K neste dispositivo. Vincule este app à conta de um deles e seu indicativo e seus logs virão junto.',
			'onboarding.linkWithApp' => ({required Object app}) => 'Vincular com ${app}',
			'onboarding.linkWithPolo' => 'Vincular com a conta da versão antiga',
			'onboarding.setUpFresh' => 'Começar do zero',
			'onboarding.activitiesTitle' => 'Atividades Favoritas',
			'onboarding.activitiesBody' => 'Você tem interesse em algum destes programas de ativação populares?',
			'onboarding.activitiesFooter' => '(Você encontra mais opções nas Configurações)',
			'onboarding.activityPota' => 'Parks On The Air',
			'onboarding.activitySota' => 'Summits On The Air',
			'onboarding.activityWwff' => 'World Wide Flora & Fauna',
			'onboarding.syncTitle' => 'Sincronização na Nuvem',
			'onboarding.syncBody' => 'O Ham2K Log Filer mantém um backup dos seus logs na nuvem e os sincroniza entre todos os dispositivos em que você usa apps Ham2K.',
			'onboarding.syncPricing' => 'É grátis! Mas uma assinatura paga deixa tudo mais rápido.',
			'onboarding.syncLabel' => 'Habilitar Sincronização na Nuvem',
			'onboarding.syncOffWarning' => 'AVISO: isso aumenta suas chances de perder dados de operação, por exemplo, se o seu dispositivo falhar ou for perdido.',
			'onboarding.notNow' => 'Agora não',
			'onboarding.consentTitle' => 'Dados e Privacidade',
			'onboarding.consentUsageBody' => 'Para nos ajudar a melhorar o app, gostaríamos de coletar dados de desempenho, falhas e uso do app.',
			'onboarding.consentUsageLabel' => 'Compartilhar dados de uso do app',
			'onboarding.consentOperationBody' => 'Algumas funcionalidades podem envolver o compartilhamento dos seus dados de operação com outros usuários. Você pode desabilitar isso a qualquer momento.',
			'onboarding.consentOperationLabel' => 'Compartilhar Dados de Operação',
			'onboarding.finishingSetupTitle' => 'Concluindo a configuração…',
			'onboarding.finishingSetup' => 'Baixando dados de referência…',
			'startScreen.credits' => 'por KI2D e amigos',
			'testerOverlay.tape' => 'ATENÇÃO: EM OBRAS',
			'testerOverlay.warningTitle' => 'Este app ainda está em desenvolvimento',
			'testerOverlay.warningBody' => 'A maioria das funcionalidades tem piso irregular e há risco de tropeço por toda parte. Por favor, verifique regularmente se há atualizações.',
			'testerOverlay.whatsNew' => ({required Object build}) => 'Novidades da build ${build}',
			'testerOverlay.thanks' => 'Obrigado por colocar seu log em risco para nos ajudar a melhorar este app!',
			'extensionsPanel.categoryActivity' => 'Atividades',
			'extensionsPanel.categoryAward' => 'Diplomas',
			'extensionsPanel.categoryContest' => 'Concursos',
			'extensionsPanel.categoryLookup' => 'Consultas de Indicativo',
			'extensionsPanel.categorySpots' => 'Origem dos Spots',
			'extensionsPanel.categoryDashboard' => 'Painéis do Dashboard',
			'extensionsPanel.categoryIntegration' => 'Integrações',
			'extensionsPanel.categoryOther' => 'Outras Extensões',
			'extensionsPanel.searchHint' => 'Pesquisar extensões',
			'extensionsPanel.applying' => 'Ativando alterações de extensões, isso pode levar alguns instantes…',
			'extensionsPanel.noMatches' => 'Nenhuma extensão corresponde à sua pesquisa',
			'extensionsPanel.installFromFile' => 'Instalar de um arquivo…',
			'extensionsPanel.installVersion' => ({required Object version}) => 'Versão ${version}',
			'extensionsPanel.screenshotLabel' => ({required Object n, required Object count}) => 'Captura de tela ${n} de ${count}',
			'extensionsPanel.aboutSection' => 'Sobre esta extensão',
			'extensionsPanel.moreScreenshots' => ({required Object count}) => '+${count}',
			'extensionsPanel.previousScreenshot' => 'Captura de tela anterior',
			'extensionsPanel.nextScreenshot' => 'Próxima captura de tela',
			'extensionsPanel.screenshotUnavailable' => 'Captura de tela indisponível',
			'extensionsPanel.canReach' => 'Esta extensão pode acessar',
			'extensionsPanel.canHoldConnection' => ({required Object host}) => '${host}, por uma conexão permanente',
			'extensionsPanel.canHoldLocalConnection' => 'Dispositivos na sua rede local, por uma conexão permanente',
			'extensionsPanel.canHearProgram' => ({required Object program}) => '${program} na sua rede local, para escutar o que ele envia',
			'extensionsPanel.canSendProgram' => ({required Object program}) => '${program} na sua rede local, para enviar mensagens a ele',
			'extensionsPanel.canHearAndSendProgram' => ({required Object program}) => '${program} na sua rede local, para escutar o que ele envia e enviar mensagens a ele',
			'extensionsPanel.canUseLocation' => 'Sua localização',
			'extensionsPanel.canReadRadio' => 'Seu rádio, chaves de antenas e rotores, para ler as configurações deles',
			'extensionsPanel.canControlRadio' => 'Seu rádio, chaves de antenas e rotores, para controlá-los e transmitir — sintonia, potência, CW, memórias de voz, PTT, antenas e direções',
			'extensionsPanel.canCommandRadioRaw' => 'Seu rádio, para enviar a ele qualquer comando no protocolo dele — inclusive os que transmitem ou mudam suas configurações',
			'extensionsPanel.canReadCluster' => 'O cluster DX, com o seu login, para ler o que ele envia',
			'extensionsPanel.canSpotCluster' => 'O cluster DX, com o seu login, para postar spots em seu nome',
			'extensionsPanel.canCommandCluster' => 'O cluster DX, com o seu login, para enviar a ele qualquer comando em seu nome',
			'extensionsPanel.canSetUserAgent' => 'Identificar-se aos servidores com o próprio nome',
			'extensionsPanel.canChangeSettings' => 'Suas configurações, para mudar qualquer uma delas, pelos comandos dela ou por conta própria; pelos comandos dela, também o modo desenvolvedor e os experimentos',
			'extensionsPanel.canControlLayouts' => 'Seus layouts, para alternar entre eles, trazer um painel para a frente e adicionar layouts próprios',
			'extensionsPanel.canControlTheme' => 'As cores do app, para mudá-las por cima das suas em uma visualização, um layout ou um painel, enquanto ela estiver em execução',
			'extensionsPanel.canDownloadAnyUrl' => 'Arquivos de dados de qualquer endereço web, como um que você informar a ela',
			'extensionsPanel.canChangeDraft' => 'O contato que você está registrando, para mudar qualquer um dos campos, inclusive o indicativo, enquanto você digita',
			'extensionsPanel.canCapture' => 'Seus QSOs capturados, para adicionar contatos registrados por outros programas, que entram na operação que os estiver recebendo, e mudá-los ou excluí-los conforme esses programas fizerem',
			'extensionsPanel.noCapabilities' => 'Ela não pede nada fora do app.',
			'extensionsPanel.sandboxNote' => 'As extensões são executadas em sandbox: sem acesso aos seus arquivos e sem rede além do que está listado aqui.',
			'extensionsPanel.installAction' => 'Instalar',
			'extensionsPanel.updateAction' => 'Atualizar',
			'extensionsPanel.installFailed' => 'Não foi possível instalar essa extensão',
			'extensionsPanel.uninstallAction' => 'Remover',
			'extensionsPanel.uninstallTitle' => ({required Object name}) => 'Remover ${name}?',
			'extensionsPanel.uninstallBody' => 'Esta extensão e suas configurações serão removidas. Seus logs permanecerão intactos.',
			'extensionsPanel.installedMessage' => ({required Object name}) => '${name} instalada',
			'extensionsPanel.installDownloading' => 'Baixando…',
			'extensionsPanel.installWaiting' => 'Aguardando para instalar…',
			'extensionsPanel.installInstalling' => 'Instalando…',
			'extensionsPanel.installAwaitingApproval' => 'Aguardando sua aprovação…',
			'extensionsPanel.installAlreadyRunning' => ({required Object name}) => '${name} já está sendo instalada.',
			'extensionsPanel.updatedTo' => ({required Object version}) => 'Atualizada para ${version}',
			'extensionsPanel.installIncomplete' => ({required Object name}) => 'A instalação de ${name} não foi concluída. Talvez seja preciso instalá-la novamente.',
			'extensionsPanel.uninstallFailed' => ({required Object name}) => 'Não foi possível remover ${name}',
			'extensionsPanel.installedFrom' => ({required Object source}) => 'Origem do download: ${source}',
			'extensionsPanel.secretsTitle' => ({required Object name}) => 'Logins salvos de ${name}',
			'extensionsPanel.secretsQuestion' => ({required Object name, required Object source, required Object installedSource}) => 'Você está instalando ${name} usando ${source}, mas a versão que você tem foi instalada usando ${installedSource}. Deseja dar a ela acesso aos logins e senhas que você salvou para essa versão?',
			'extensionsPanel.secretsAllow' => 'Permitir',
			'extensionsPanel.secretsRemove' => 'Removê-los',
			'extensionsPanel.sourceHam2k' => 'o catálogo do Ham2K',
			'extensionsPanel.sourceFile' => 'um arquivo',
			'extensionsPanel.secretsNotRemoved' => ({required Object name}) => 'Não foi possível remover todos os logins salvos de ${name}, então ela não foi instalada. A versão que você tem continua como estava.',
			'extensionsPanel.secretsNotCarried' => ({required Object name}) => 'Não foi possível copiar todos os logins salvos para ${name}, então ela não foi instalada. A extensão que ela substitui continua como estava.',
			'extensionsPanel.installSourceUnknown' => ({required Object name}) => 'Não foi possível saber de onde veio a versão instalada de ${name}, então ela não foi atualizada.',
			'extensionsPanel.downloadFailed' => ({required Object source, required Object status}) => '${source} retornou ${status} para essa extensão.',
			'extensionsPanel.downloadTooLarge' => 'Esse download é grande demais para ser uma extensão.',
			'extensionsPanel.downloadNotSecure' => 'Esse download foi redirecionado para um local inseguro.',
			'extensionsPanel.catalogLoading' => 'Carregando o catálogo…',
			'extensionsPanel.catalogUnreachable' => 'Catálogo inacessível',
			'extensionsPanel.builtIn' => 'Integrada',
			'extensionsPanel.updateAvailableBadge' => 'Atualização disponível',
			'extensionsPanel.updatesAvailableTitle' => 'Atualizações de extensões',
			'extensionsPanel.updateAvailableFor' => ({required Object name}) => 'Há uma atualização disponível para ${name}.',
			'extensionsPanel.updatesAvailable' => ({required Object names, required Object count}) => '${names} e mais ${count} precisam ser atualizadas.',
			'extensionsPanel.updatesAvailableFor' => ({required Object names}) => '${names} precisam ser atualizadas.',
			'extensionsPanel.pendingUpdatesSection' => 'Atualizações Pendentes',
			'extensionsPanel.updateAllAction' => 'Atualizar todas',
			'extensionsPanel.updatesUnderWay' => 'Essas atualizações já estão em andamento.',
			'extensionsPanel.updatesNothingLeft' => 'Suas extensões estão atualizadas.',
			'extensionsPanel.updatesNoticeAction' => 'Mais informações',
			'extensionsPanel.updateAllTitle' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Atualizar ${count} extensão?', other: 'Atualizar ${count} extensões?', ), 
			'extensionsPanel.upgradeDoneTitle' => 'Suas extensões estão prontas',
			'extensionsPanel.upgradeDoneBody' => 'Agora elas vêm do catálogo de extensões do Ham2K, então podem ser atualizadas sem esperar por uma nova versão do app.',
			'extensionsPanel.upgradeDoneUnserved' => ({required Object names}) => 'Não atualizadas: ${names}.',
			'extensionsPanel.upgradeDoneRefused' => ({required Object names}) => 'Não puderam ser executadas: ${names}.',
			'extensionsPanel.upgradeDoneRefusedHint' => 'Elas continuam instaladas e marcadas em Configurações › Extensões — atualizá-las por lá as trará de volta.',
			'extensionsPanel.upgradeDoneUnservedHint' => 'O catálogo não tem substituto direto para estas, então procure lá extensões que cubram o que você usava.',
			'extensionsPanel.retiredQp' => 'QSO Parties',
			'extensionsPanel.retiredStateparks' => 'Eventos de Parques Estaduais',
			'extensionsPanel.upgradeDoneMissing' => ({required Object count}) => '${count} das suas extensões ainda não chegaram. Elas serão baixadas na próxima vez que o catálogo de extensões estiver acessível.',
			'extensionsPanel.runtimeDeadBody' => 'Suas extensões não iniciaram. Reiniciar o app deve trazê-las de volta.',
			'extensionsPanel.refusedTitle' => 'Algumas extensões não puderam ser executadas',
			'extensionsPanel.upgradeBusyTitle' => 'Ainda configurando',
			'extensionsPanel.upgradeRuntimeDeadTitle' => 'Suas extensões não estão em execução',
			'extensionsPanel.restoreTitle' => 'Algumas das suas extensões estão faltando',
			'extensionsPanel.restoreBody' => 'Estas extensões que você instalou não estão neste dispositivo. Podemos baixá-las novamente do catálogo de extensões do Ham2K:',
			'extensionsPanel.restoreFromFile' => 'Instaladas de um arquivo. Instale-as novamente a partir dos arquivos ou esqueça-as:',
			'extensionsPanel.restoreOtherCatalog' => 'Instaladas de outro catálogo de extensões, por isso não estão disponíveis aqui:',
			'extensionsPanel.restoreForget' => 'Esquecer',
			'extensionsPanel.restoreInstall' => 'Instalar',
			'extensionsPanel.restoreLater' => 'Mais tarde',
			'extensionsPanel.restoreInstalling' => 'Instalando suas extensões…',
			'extensionsPanel.restoreDoneTitle' => 'Suas extensões estão de volta',
			'extensionsPanel.restoreDoneBody' => ({required Object names}) => 'Instaladas novamente: ${names}.',
			'extensionsPanel.restorePartialTitle' => 'Não foi possível instalar algumas extensões',
			'extensionsPanel.restoreFailed' => ({required Object names}) => 'Não foi possível instalar: ${names}. Vamos oferecê-las novamente na próxima vez que você abrir o app.',
			'extensionsPanel.restoreBusyBody' => 'O app ainda está configurando suas extensões. Vamos oferecer estas novamente na próxima vez que você abrir o app.',
			'extensionsPanel.restoreRuntimeDeadBody' => 'Nós as instalamos novamente, mas suas extensões não iniciaram. Reiniciar o app deve trazê-las de volta.',
			'extensionsPanel.revokedTitle' => ({required Object name}) => '${name} foi retirada',
			'extensionsPanel.revokedBody' => 'O catálogo retirou esta versão, por isso ela foi desabilitada.',
			'extensionsPanel.forceDisabledTitle' => ({required Object name}) => '${name} foi desabilitada',
			'extensionsPanel.forceDisabledBody' => 'O Ham2K desabilitou esta extensão por enquanto.',
			'extensionsPanel.replacedTitle' => ({required Object name}) => '${name} foi substituída',
			'extensionsPanel.replacedBody' => ({required Object replacement}) => '${replacement} toma o lugar dela. Você pode fazer a troca em Extensões.',
			'extensionsPanel.replacedBy' => ({required Object name}) => 'Substituída por ${name}',
			'extensionsPanel.replacedByInstalled' => ({required Object name}) => 'Substituída por ${name}, que você já tem',
			'extensionsPanel.replaceAction' => 'Substituir',
			'extensionsPanel.replaceInstalledBody' => ({required Object replacement}) => 'As configurações dela passam para ${replacement}, que você já tem. Seus logs permanecerão intactos.',
			'extensionsPanel.downloadHashMismatch' => 'Esse download não é a extensão que o catálogo descreveu.',
			'extensionsPanel.catalogVersionUnknown' => ({required Object version, required Object key}) => 'O catálogo não tem a versão ${version} de ${key}.',
			'extensionsPanel.catalogLinkUnknown' => 'Esse link do catálogo não indica uma versão de extensão.',
			'extensionsPanel.catalogNoRelease' => ({required Object key}) => 'O catálogo não tem nenhuma versão de ${key} nesse canal.',
			'extensionsPanel.installFromLink' => 'Instalar de um link',
			'extensionsPanel.unstableReleaseWarning' => 'Esta é uma versão instável: quem a publica ainda não a considera pronta. Ela pode se comportar mal e continuará recebendo atualizações instáveis.',
			'extensionsPanel.assistantWarning' => 'Este é um assistente: ele observa tudo o que você faz enquanto opera e age com base nisso sem que você peça. Os assistentes têm acesso direto às configurações do app, podem controlar seus layouts e podem interromper você durante uma operação. Só instale um que venha de uma fonte em que você realmente confia.',
			'extensionsPanel.bleedingReleaseWarning' => 'Esta é uma versão experimental: trabalho em andamento que pode quebrar ou perder suas configurações. Ela continuará recebendo atualizações experimentais.',
			'extensionsPanel.channelUnstable' => 'Instável',
			'extensionsPanel.channelBleeding' => 'Experimental',
			'extensionsPanel.followsUnstable' => 'Recebe versões instáveis e estáveis',
			'extensionsPanel.followsBleeding' => 'Recebe versões experimentais, instáveis e estáveis',
			'extensionsPanel.followStableAction' => 'Seguir apenas versões estáveis',
			'extensionsPanel.revokedBadge' => 'Revogada',
			'extensionsPanel.forceDisabledBadge' => 'Desabilitada pelo Ham2K',
			'extensionsPanel.refusedBadge' => 'Não carregou',
			'extensionsPanel.downloadNotHttps' => 'Esse download não usa uma conexão segura.',
			'extensionsPanel.downloadUnreachable' => ({required Object source}) => 'Não foi possível acessar ${source} para essa extensão.',
			'extensionsPanel.detailsAction' => 'Detalhes',
			'extensionsPanel.installedFromFile' => 'Instalada de um arquivo',
			'extensionsPanel.detailsWhatItDoes' => 'Oferece suporte para',
			'extensionsPanel.installedPreloaded' => 'Pré-instalada',
			'extensionsPanel.hookAccount' => 'Login de conta',
			'extensionsPanel.hookCallNotes' => 'Notas de indicativo',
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
			'home.emptyList' => 'Nenhuma operação ainda. Crie uma para começar a registrar.',
			'home.quickLookup' => 'Consulta Rápida',
			'home.nav.operations' => 'Operações',
			'home.nav.chase' => 'Caça',
			'home.nav.logs' => 'Logs',
			'home.nav.maps' => 'Mapas',
			'home.nav.settings' => 'Configurações',
			'home.panels.operations' => 'Lista de Operações',
			'home.panels.operationsDescription' => 'Suas operações, as mais recentes primeiro.',
			'home.panels.version' => 'Versão Atual',
			'home.panels.versionDescription' => 'A marca Ham2K, o nome deste app e qual build você está executando.',
			'home.toggleNav' => 'Mostrar ou ocultar os rótulos de navegação',
			'home.logs.title' => 'Logs',
			'home.logs.titleFor' => 'Logs de',
			'home.logs.emptyCallsigns' => 'Nenhum QSO registrado ainda',
			'home.logs.emptyQsos' => ({required Object call}) => 'Nenhum QSO de ${call}',
			'home.logs.mapNoSelection' => 'Selecione um QSO para vê-lo no mapa',
			'home.logs.searchHint' => 'Pesquisar indicativo ou nome',
			'home.logs.noSearchMatches' => 'Nenhum QSO corresponde à sua pesquisa',
			'home.logs.readFailed' => 'Não foi possível ler este log',
			'home.logs.refreshFailed' => 'Não foi possível atualizar este log, então ele aparece como estava na última leitura',
			'home.logs.exportStale' => 'Não foi possível atualizar este log, e uma exportação deixaria de fora o que mudou desde então',
			'home.logs.unreadable.banner' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} QSO deste log não pôde ser lido', other: '${n} QSOs deste log não puderam ser lidos', ), 
			'home.logs.unreadable.exportRefused' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} QSO deste log não pôde ser lido, e uma exportação o deixaria de fora', other: '${n} QSOs deste log não puderam ser lidos, e uma exportação os deixaria de fora', ), 
			'home.logs.unreadable.details' => 'Detalhes…',
			'home.logs.unreadable.title' => 'QSOs que não puderam ser lidos',
			'home.logs.unreadable.intro' => 'Estes QSOs estão armazenados neste dispositivo, mas seus dados estão danificados, então o log os deixa de fora. Copie os detalhes para enviá-los com um pedido de suporte.',
			'home.logs.unreadable.notJson' => ({required Object detail}) => 'JSON inválido: ${detail}',
			'home.logs.unreadable.notAnObject' => ({required Object detail}) => 'Não é um registro de QSO: os dados são JSON ${detail}',
			'home.logs.unreadable.operation' => ({required Object title}) => 'Operação: ${title}',
			'home.logs.unreadable.unknownOperation' => 'Operação não encontrada neste dispositivo',
			'home.logs.unreadable.operationLookupFailed' => 'Não foi possível consultar a operação',
			'home.logs.unreadable.storedData' => ({required Object count}) => 'Dados armazenados (${count} caracteres)',
			'home.logs.unreadable.copied' => 'Detalhes copiados para a área de transferência',
			'home.logs.unreadable.notCopied' => 'Não foi possível copiar os detalhes',
			'home.logs.titleAll' => 'Todos os Logs',
			'home.logs.allCallsigns' => 'Todos os indicativos',
			'home.logs.noOperation' => 'Não faz parte de uma operação',
			'home.logs.unsavedTitle' => 'Alterações não salvas',
			'home.logs.unsavedBody' => 'Este QSO tem alterações que você não salvou.',
			'home.logs.pendingDeleteBody' => 'Este QSO está marcado para exclusão.',
			'home.logs.editGone' => 'Não salvo: esse QSO não está mais neste log.',
			'home.logs.discard' => 'Descartar',
			'home.logs.sheet.callsigns' => 'Indicativos da Estação',
			'home.logs.sheet.groupBy' => 'Agrupar por',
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
			'home.logs.period.allTime' => 'Todo o período',
			'home.logs.period.custom' => 'Período personalizado',
			'home.logs.periodTitle.inSpan' => ({required Object span}) => 'em ${span}',
			'home.logs.periodTitle.custom' => 'Período Personalizado',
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
			'home.logs.imports.adifDescription' => 'Adicione os contatos de um arquivo ADIF aos seus logs',
			'home.logs.imports.pullSection' => 'Baixar de Serviços',
			'home.logs.imports.pullFrom' => ({required Object service, required Object destination}) => '${service} · ${destination}',
			'home.logs.imports.lastPulled' => ({required Object date}) => 'Último download: ${date}',
			'home.logs.imports.neverPulled' => 'Nunca baixado: o primeiro download traz tudo',
			'home.logs.imports.pullEverything' => 'Baixar tudo',
			'home.logs.imports.pulling' => ({required Object service}) => 'Baixando de ${service}…',
			'home.logs.imports.pullFailed' => ({required Object service, required Object error}) => 'Não foi possível baixar de ${service}: ${error}',
			'home.logs.imports.pullsUnavailable' => 'Os serviços estão indisponíveis no momento',
			'home.logs.qsl.lotw' => 'LoTW',
			'home.logs.qsl.card' => 'Cartão QSL',
			'home.logs.qsl.qrz' => 'QRZ.com',
			'home.logs.qsl.eqsl' => 'eQSL',
			'home.logs.qsl.clublog' => 'Club Log',
			'home.logs.panels.qsos' => 'Log de QSOs',
			'home.logs.panels.qsosDescription' => 'Os QSOs do indicativo selecionado, em todas as operações.',
			'home.logs.panels.info' => 'Informações',
			'home.logs.panels.infoDescription' => 'Total de QSOs ou a consulta do indicativo do QSO selecionado.',
			'home.logs.panels.map' => 'Mapa',
			'home.logs.panels.mapDescription' => 'A localização do QSO selecionado.',
			'home.logs.import.fileCallsigns' => ({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Indicativo: ${calls}', other: 'Indicativos: ${calls}', ), 
			'home.logs.import.noStationCall' => 'Nenhum Indicativo de Estação',
			'home.logs.import.date' => ({required Object date}) => 'Data: ${date}',
			'home.logs.import.dateRange' => ({required Object range}) => 'Período: ${range}',
			'home.logs.import.skippedOne' => '1 registro não pôde ser lido',
			'home.logs.import.skippedOther' => ({required Object count}) => '${count} registros não puderam ser lidos',
			'home.logs.import.readingTitle' => 'Lendo arquivo ADIF…',
			'home.logs.import.parsingTitle' => 'Analisando registros…',
			'home.logs.import.comparingTitle' => 'Comparando com importações anteriores…',
			'home.logs.import.checkingTitle' => 'Verificando duplicados…',
			'home.logs.import.importingTitle' => 'Importando QSOs…',
			'home.logs.import.readingDetail' => ({required Object kb}) => '${kb} Kb',
			'home.logs.import.checkingDetail' => ({required Object done, required Object total}) => '${done} de ${total} verificados',
			'home.logs.import.parsingDetail' => ({required Object done, required Object total}) => '${done} de ${total} Kb',
			'home.logs.import.comparingDetail' => ({required Object done, required Object total}) => '${done} de ${total} comparados',
			'home.logs.import.importingDetail' => ({required Object imported, required Object total}) => '${imported} importados de ${total}',
			'home.logs.review.sheet' => 'Conjuntos de Revisão',
			'home.logs.review.title' => 'Revisão',
			'home.logs.review.column' => 'Problema',
			'home.logs.review.count' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} QSO para revisar', other: '${n} QSOs para revisar', ), 
			'home.logs.review.pin' => 'Guardar para depois',
			'home.logs.review.unpin' => 'Deixar de guardar',
			'home.logs.review.dismissAll' => 'Dispensar todos',
			'home.logs.review.close' => 'Voltar ao log',
			'home.logs.review.dismiss' => 'Dispensar',
			'home.logs.review.restore' => 'Restaurar',
			'home.logs.review.edited' => 'Editado depois',
			'home.logs.review.empty' => 'Nada mais para revisar aqui',
			'home.logs.review.gone' => 'Esse conjunto de revisão não existe mais',
			'chase.operatorPrefix' => 'op',
			'chase.chasing' => 'caçando',
			'chase.goalsTwo' => ({required Object first, required Object second}) => '${first} e ${second}',
			'chase.goalsMore' => ({required Object first, required Object second}) => '${first}, ${second} e mais',
			'chase.station.title' => 'Estação de Caça',
			'chase.station.stationLabel' => 'Estação: ',
			'chase.station.operatorLabel' => 'Op: ',
			'chase.station.noLocation' => 'Nenhuma localização',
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
			'chase.goals.title' => 'Metas de Caça',
			'chase.goals.remove' => ({required Object name}) => 'Parar de caçar ${name}',
			'chase.goals.extensionsTitle' => 'Mais programas de caça',
			'chase.goals.setSetting' => ({required Object label}) => 'Definir ${label}',
			'chase.goals.settingTitle' => ({required Object program, required Object label}) => '${program} ${label}',
			'chase.goals.invalidGrid' => ({required Object grid}) => '${grid} não é um grid',
			'chase.panels.logging' => 'QSOs',
			'chase.panels.loggingDescription' => 'Controles de registro acima dos QSOs caçados no período.',
			'chase.panels.info' => 'Informações',
			'chase.panels.infoDescription' => 'O indicativo sendo registrado ou as estatísticas do período.',
			'chase.panels.spots' => 'Spots',
			'chase.panels.spotsDescription' => 'Estações spotadas no ar, prontas para caçar.',
			'chase.panels.map' => 'Mapa',
			'chase.panels.mapDescription' => 'Os QSOs do período e a estação sendo registrada.',
			'chase.claims.checking' => 'Verificando QSOs para a caça',
			'chase.claims.rebuilding' => ({required Object program}) => 'Verificando o log para ${program}',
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
			'chase.imports.done' => ({required Object count, required Object program, required Object file}) => '${count} entradas do ${program} importadas de ${file}',
			'chase.imports.doneSkipped' => ({required Object count, required Object program, required Object file, required Object skipped}) => '${count} entradas do ${program} importadas de ${file}; ${skipped} não puderam ser lidas e foram ignoradas',
			'chase.imports.nothing' => ({required Object file, required Object program}) => '${file} não tem nada que o ${program} possa importar',
			'chase.imports.failed' => ({required Object program, required Object file}) => 'O ${program} não conseguiu ler ${file}',
			'chase.imports.unreadable' => ({required Object program, required Object skipped, required Object file}) => 'O ${program} não conseguiu ler nenhum dos ${skipped} registros em ${file}',
			'chase.imports.noProgram' => ({required Object file}) => 'Nenhum programa de caça importa ${file}',
			'dialogs.operationDetails' => 'Detalhes da operação',
			'dialogs.activities' => 'Atividades',
			'dialogs.stationCallsign' => 'Indicativo da Estação',
			'dialogs.advanced' => 'Avançado',
			'dialogs.operatingPosition' => 'Posição de Operação (multiestação)',
			'dialogs.stationOwnerCall' => 'Indicativo do Proprietário da Estação',
			'dialogs.assistance' => 'Assistência',
			'dialogs.assistanceDescription' => 'Use serviços de spots e outras fontes de informação',
			'dialogs.selfSpotting' => 'Auto-spot',
			'dialogs.selfSpottingDescription' => 'Permita funcionalidades que informam sua própria frequência',
			'dialogs.disabledByRules' => ({required Object rules}) => 'Desabilitado para cumprir as regras de ${rules}',
			'dialogs.lookupDespiteAssistance.title' => 'Consultar online?',
			'dialogs.lookupDespiteAssistance.body' => 'A assistência está desabilitada para esta operação. Consultar todos os QSOs vai usar serviços online como o QRZ só desta vez.',
			'dialogs.lookupDespiteAssistance.bodyRules' => ({required Object rules}) => 'A assistência está desabilitada para esta operação para cumprir as regras de ${rules}. Consultar todos os QSOs vai usar serviços online como o QRZ só desta vez.',
			'dialogs.lookupDespiteAssistance.action' => 'Consultar Online',
			'dialogs.notes' => 'Notas',
			'dialogs.deleteOperationTitle' => 'Excluir Operação',
			'dialogs.purgeTestsTitle' => 'Eliminar Operações de Teste',
			'dialogs.purgeTestsBody' => 'Estas Operações de Teste e seus QSOs serão excluídos permanentemente. Isso não pode ser desfeito.',
			'dialogs.purgeTestsLooseQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Mais ${count} contato de teste que não pertence a nenhuma operação.', other: 'Mais ${count} contatos de teste que não pertencem a nenhuma operação.', ), 
			'dialogs.purgeTestsAction' => 'Eliminar',
			'dialogs.syncAllTitle' => 'Substituir o log deste dispositivo?',
			'dialogs.syncAllBody' => ({required Object qsos}) => 'SYNCALL faz backup e apaga ${qsos} deste dispositivo, depois baixa novamente o log da conta do servidor. O backup fica no banco de dados deste dispositivo.',
			'dialogs.syncAllUnsynced' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} QSO ainda não foi sincronizado — o servidor nunca o recebeu e ele NÃO voltará.', other: '${n} QSOs ainda não foram sincronizados — o servidor nunca os recebeu e eles NÃO voltarão.', ), 
			'dialogs.syncAllAction' => 'Apagar e Ressincronizar',
			'dialogs.receivedPurgesTitle' => 'Operações de Teste Removidas em Outro Lugar',
			'dialogs.receivedPurgesBody' => 'Estas foram excluídas como Operações de Teste em outro dispositivo. Removê-las aqui também? Isso as exclui permanentemente, junto com seus QSOs, e não pode ser desfeito.',
			'dialogs.receivedPurgesAction' => 'Remover',
			'dialogs.callChange.invalidCallsign' => ({required Object call}) => 'Indicativo inválido: ${call}',
			'dialogs.callChange.invalidCallsigns' => ({required Object calls}) => 'Indicativos inválidos: ${calls}',
			'dialogs.callChange.operatorSoFar' => ({required Object previous, required Object typed}) => '${previous} operou até agora. ${typed} será registrado para os novos contatos.',
			'dialogs.callChange.operatorNoneSoFar' => ({required Object typed}) => 'Nenhum operador registrado até agora. ${typed} será registrado para os novos contatos.',
			'dialogs.callChange.operatorSeveral' => ({required Object calls, required Object typed}) => 'Esta operação já tem contatos feitos por ${calls}. ${typed} só será registrado para os novos.',
			'dialogs.callChange.operatorRestamp' => ({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Registrar também ${typed} como operador do contato já registrado', other: 'Registrar também ${typed} como operador de todos os ${count} contatos já registrados', ), 
			'dialogs.callChange.operatorSeveralStations' => 'Ao usar várias estações no ar, não há suporte para operadores separados',
			'dialogs.callChange.contactsUnreadable' => 'Não foi possível ler os contatos desta operação, então mudar um indicativo aqui não vai oferecer a atualização deles',
			'dialogs.callChange.restampFailed' => ({required Object error}) => 'Não foi possível atualizar os contatos já registrados, então nenhuma alteração foi feita: ${error}',
			'dialogs.callChange.restampShortfall' => ({required Object written, required Object planned}) => '${written} de ${planned} contatos foram atualizados — o restante não está mais nesta operação',
			'operation.deletedReadOnly' => 'Esta operação foi excluída. Restaure-a para registrar ou fazer alterações.',
			'operation.tabs.qsos' => ({required Object count}) => '${count} QSOs',
			'operation.tabs.info' => 'INFO',
			'operation.tabs.spots' => 'SPOTS',
			'operation.tabs.map' => 'MAPA',
			'operation.tabs.qsosPlain' => 'QSOs',
			'operation.tabs.clock' => 'Relógio',
			'operation.tabs.weather' => 'Clima',
			'operation.tabs.website' => 'Site',
			'operation.tabs.remoteScreen' => 'Tela Remota',
			'operation.tabs.solar' => 'Solar',
			'operation.tabs.radio' => 'Rádio',
			'operation.tabs.summaries' => 'Resumos da Operação',
			'operation.positions.nobodyYet' => 'Nenhuma outra posição de operação está compartilhando esta operação ainda.',
			'operation.positions.positionLabel' => ({required Object number}) => 'Pos: ${number}',
			'operation.positions.operatorLabel' => ({required Object call}) => 'Op: ${call}',
			'operation.positions.unnamedPosition' => 'Outra posição',
			'operation.positions.thisDevice' => 'Nossa posição de operação',
			'operation.positions.nameIn' => ' em ',
			'operation.positions.panelTitle' => 'Posições',
			'operation.positions.panelDescription' => 'O que cada posição de operação que compartilha esta operação está registrando agora.',
			'operation.deleteOperation' => 'Excluir operação',
			'operation.loggingControlsStale' => 'Os campos de atividade podem estar desatualizados — reabra a operação para atualizá-los',
			'operation.scoringQsos' => 'Pontuando QSOs',
			'operation.vfoKeysNoFrequency' => 'Nenhuma frequência a partir da qual sintonizar — digite uma ou conecte um rádio',
			'operation.spotKeysNoneUp' => 'Nenhum outro spot acima na banda',
			'operation.spotKeysNoneDown' => 'Nenhum outro spot abaixo na banda',
			'operation.spotKeysNoMultUp' => 'Nenhum outro multiplicador novo acima na banda',
			'operation.spotKeysNoMultDown' => 'Nenhum outro multiplicador novo abaixo na banda',
			'operation.spotKeysWrappedUp' => 'Deu a volta para o extremo inferior da banda',
			'operation.spotKeysWrappedDown' => 'Deu a volta para o extremo superior da banda',
			'operation.generalOperation' => 'Operação Geral',
			'operation.lifecycle.paused' => 'Pausada',
			'operation.lifecycle.pausedFor' => ({required Object time}) => 'Pausada há ${time}',
			'operation.lifecycle.completed' => 'Operação Concluída',
			'operation.lifecycle.start' => 'Marcar o início',
			'operation.lifecycle.pause' => 'Pausar',
			'operation.lifecycle.continueOperation' => 'Continuar',
			'operation.lifecycle.restart' => 'Reiniciar',
			'operation.lifecycle.exports' => 'Exportações',
			'operation.lifecycle.end' => 'Finalizar operação',
			'operation.lifecycle.moveFailed' => 'Não foi possível mudar o estado da operação',
			'operation.lifecycle.started' => 'Iniciada',
			'operation.lifecycle.restarted' => 'Reiniciada',
			'operation.lifecycle.restartedAfter' => ({required Object name, required Object time}) => '${name} após ${time}',
			'operation.lifecycle.finished' => 'Finalizada',
			'operation.lifecycle.finishedWith' => ({required Object name, required Object qsos, required Object time}) => '${name}, com ${qsos} em ${time}',
			'operation.lifecycle.lastExportAgo' => ({required Object time}) => 'Última exportação\n${time}',
			'operation.lifecycle.lastExportOn' => ({required Object date}) => 'Última exportação em\n${date}',
			'operation.lifecycle.justNow' => 'agora mesmo',
			'operation.lifecycle.minutesAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} minuto atrás', other: '${count} minutos atrás', ), 
			'operation.lifecycle.hoursAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} hora atrás', other: '${count} horas atrás', ), 
			'operation.titleFor' => ({required Object value}) => 'para ${value}',
			'operation.titleAt' => ({required Object value}) => 'em ${value}',
			'operation.segmentNow' => ({required Object description}) => 'Agora ${description}',
			'operation.testOperationSuffix' => 'Teste',
			'operation.menu.showRstFields' => 'Mostrar campos RST',
			'operation.menu.showStateField' => 'Mostrar campo de Estado',
			'operation.menu.showGridField' => 'Mostrar campo de Grid',
			'operation.menu.showOptionalFields' => 'Mostrar campos de registro opcionais',
			'operation.menu.includeOurExchange' => 'Incluir nosso reporte nos campos de registro',
			'operation.menu.showDeletedQsos' => 'Mostrar QSOs excluídos',
			'operation.menu.showDeletedOps' => 'Mostrar operações excluídas',
			'operation.menu.showQsoNumbers' => 'Mostrar Números dos QSOs',
			'operation.menu.lookupAllQsos' => 'Buscar todos os QSOs',
			'operation.menu.loggingSettingsTitle' => 'Configurações de Registro',
			'operation.menu.actionsSection' => 'Ações',
			'operation.layout.title' => 'Adicionar um Painel',
			'operation.layout.availableSection' => 'Painéis disponíveis',
			'operation.layout.panelSettings' => ({required Object panel}) => 'Configurações de ${panel}',
			'operation.layout.panelSettingsAction' => 'Configurações do Painel',
			'operation.layout.panelImportFile' => 'Importar de Arquivo…',
			'operation.layout.panelExportFile' => 'Exportar para Arquivo…',
			_ => null,
		} ?? switch (path) {
			'operation.layout.panelFileSaved' => ({required Object location}) => 'Salvo em ${location}',
			'operation.layout.panelFileFailed' => ({required Object error}) => 'Não foi possível salvar o arquivo: ${error}',
			'operation.layout.panelFileUnreadable' => ({required Object error}) => 'Não foi possível ler esse arquivo: ${error}',
			'operation.layout.panelImportFailed' => ({required Object panel}) => '${panel} não pôde aceitar esse arquivo',
			'operation.layout.panelMenuFailed' => ({required Object panel, required Object entry}) => '${panel} não pôde executar ${entry}',
			'operation.layout.panelSettingsFailed' => ({required Object panel}) => '${panel} não pôde manter suas configurações',
			'operation.layout.viewName' => 'Visualização da Operação',
			'operation.layout.viewOptions' => 'Opções de layout da visualização',
			'operation.layout.viewTitleBuiltIn' => 'Esta visualização é integrada ao app, assim como o nome dela',
			'operation.layout.resetOptions' => 'Restaurar Padrões',
			'operation.layout.removePane' => 'Remover',
			'operation.layout.resetPaneConfirm' => ({required Object panel}) => 'Restaurar ${panel} aos padrões?',
			'operation.layout.resetPaneConfirmBody' => 'O título, o cabeçalho e o tamanho voltam aos padrões. O resto do layout fica como está.',
			'operation.layout.resetViewConfirm' => 'Restaurar esta visualização ao layout padrão?',
			'operation.layout.resetViewConfirmBody' => 'Os painéis voltam à disposição padrão, e as opções da visualização e de cada painel voltam aos padrões.',
			'operation.layout.paneOptionsTitle' => ({required Object panel}) => 'Configurações de Layout de ${panel}',
			'operation.layout.paneTitle' => 'Título',
			'operation.layout.paneShowHeader' => 'Mostrar cabeçalho',
			'operation.layout.paneShowHeaderTabset' => 'Sempre mostrado enquanto este painel compartilha um grupo — é pelo cabeçalho que se chega aos outros',
			'operation.layout.paneInherit' => 'Igual ao app',
			'operation.layout.searchHint' => 'Pesquisar painéis',
			'operation.layout.noPanelsMatch' => 'Nenhum painel corresponde à sua pesquisa.',
			'operation.layout.nothingToAdd' => 'Esta visualização já tem todos os painéis possíveis',
			'operation.layout.addPanel' => ({required Object panel}) => 'Adicionar ${panel}',
			'operation.layout.showPreview' => ({required Object panel}) => 'Pré-visualizar ${panel}',
			'operation.layout.missingExtension' => ({required Object name}) => 'Falta a extensão "${name}"',
			'operation.layout.missingExtensionEnable' => 'Habilitar',
			'operation.layout.missingExtensionInstall' => 'Instalar…',
			'operation.layout.missingExtensionWontRun' => 'Esta versão não pode ser executada. Atualize-a em Configurações › Extensões.',
			'operation.layout.missingExtensionUnavailable' => 'Não disponível neste app',
			'operation.layout.missingExtensionNotInCatalog' => 'Não está no catálogo',
			'operation.layout.missingExtensionCatalogUnreachable' => 'Não foi possível acessar o catálogo. Tente novamente',
			'operation.layout.missingExtensionFailed' => 'Isso não funcionou. Tente novamente',
			'operation.layout.previewUnavailable' => 'Não foi possível mostrar a imagem de pré-visualização deste painel.',
			'operation.layout.nestedPaneTitle' => 'Mais',
			'operation.layout.layouts.defaultName' => 'Padrão',
			'operation.layout.layouts.untitledName' => ({required Object number}) => 'Layout ${number}',
			'operation.layout.layouts.switcherLabel' => ({required Object name}) => 'Layout: ${name}',
			'operation.layout.layouts.menuNew' => 'Novo…',
			'operation.layout.layouts.menuExport' => 'Exportar…',
			'operation.layout.layouts.menuImport' => 'Importar…',
			'operation.layout.layouts.menuTitle' => 'Layouts',
			'operation.layout.layouts.newTitle' => 'Novo Layout',
			'operation.layout.layouts.editTitle' => 'Editar Layout',
			'operation.layout.layouts.edit' => 'Editar',
			'operation.layout.layouts.duplicateCurrent' => 'Duplicar o layout atual',
			'operation.layout.layouts.startFromDefault' => 'Começar a partir do layout padrão',
			'operation.layout.layouts.nameLabel' => 'Nome',
			'operation.layout.layouts.descriptionLabel' => 'Descrição',
			'operation.layout.layouts.create' => 'Criar',
			'operation.layout.layouts.leaveEditTitle' => ({required Object name}) => 'Salvar alterações em "${name}"?',
			'operation.layout.layouts.leaveEditBody' => 'Este layout tem alterações que você não salvou.',
			'operation.layout.layouts.discard' => 'Descartar',
			'operation.layout.layouts.deleteTitle' => 'Excluir este layout?',
			'operation.layout.layouts.deleteBody' => ({required Object name}) => 'Tem certeza de que deseja excluir este layout "${name}"?',
			'operation.layout.layouts.exportTitle' => 'Exportar Layout',
			'operation.layout.layouts.exportPick' => 'Painéis para exportar',
			'operation.layout.layouts.tabSet' => 'Grupo de Abas',
			'operation.layout.layouts.exportAction' => 'Exportar',
			'operation.layout.layouts.exported' => ({required Object location}) => 'Layout salvo em ${location}',
			'operation.layout.layouts.exportFailed' => ({required Object error}) => 'Não foi possível exportar o layout: ${error}',
			'operation.layout.layouts.importTitle' => 'Importar Layout',
			'operation.layout.layouts.importFromOtherView' => ({required Object view}) => 'Feito para a visualização ${view}: os painéis que só ela tem ficam de fora.',
			'operation.layout.layouts.viewHome' => 'Início',
			'operation.layout.layouts.viewOperation' => 'Operação',
			'operation.layout.layouts.viewLogs' => 'Logs',
			'operation.layout.layouts.viewChase' => 'Caça',
			'operation.layout.layouts.importAsNew' => 'Como um novo layout',
			'operation.layout.layouts.importReplace' => 'No lugar deste layout',
			'operation.layout.layouts.importAdd' => 'Adicionado a este layout',
			'operation.layout.layouts.importAddHint' => 'Os painéis entram em uma nova coluna à direita.',
			'operation.layout.layouts.importPick' => 'Painéis para importar',
			'operation.layout.layouts.importReplaceSettings' => 'Substituir as configurações dos painéis já configurados aqui',
			'operation.layout.layouts.importAction' => 'Importar',
			'operation.layout.layouts.importUnreadable' => ({required Object filename, required Object problem}) => '${filename} não é um layout que este app consiga ler: ${problem}',
			'operation.layout.layouts.problemNotYaml' => ({required Object line}) => 'o texto não é YAML válido (linha ${line})',
			'operation.layout.layouts.problemNotLayoutFile' => 'não é um arquivo de layout do Ham2K',
			'operation.layout.layouts.problemNewerVersion' => 'foi criado por uma versão mais nova do app',
			'operation.layout.layouts.problemNoArrangement' => 'não contém nenhuma disposição',
			'operation.layout.layouts.problemMalformed' => 'parte dele não segue o formato de layout',
			'operation.layout.layouts.problemTooLarge' => 'é grande demais',
			'operation.layout.layouts.importPickerFailed' => ({required Object error}) => 'Não foi possível abrir o arquivo: ${error}',
			'operation.layout.layouts.importFailed' => ({required Object error}) => 'Não foi possível importar o layout: ${error}',
			'operation.layout.layouts.duplicateFailed' => ({required Object error}) => 'Não foi possível copiar o layout: ${error}',
			'operation.layout.layouts.importNothing' => 'Nenhum painel escolhido, então nada foi importado.',
			'operation.layout.layouts.importSkipped' => ({required Object panels}) => 'Ficaram de fora: ${panels}',
			'operation.layout.layouts.importKeptPinned' => ({required Object panels}) => '${panels} foi mantido: a disposição para telas pequenas não funciona sem ele.',
			'operation.layout.layouts.notOffered' => 'Não disponível nesta visualização',
			'operation.layout.layouts.alreadyPlaced' => 'Já está neste layout',
			'operation.layout.layouts.needsExtension' => ({required Object name}) => 'Precisa de ${name}',
			'operation.layout.layouts.listRecoveredTitle' => 'Não foi possível ler os nomes dos layouts',
			'operation.layout.layouts.listRecoveredBody' => 'Não foi possível ler a lista de layouts desta visualização. Todos os layouts continuam aqui, numerados no lugar do nome.',
			'operation.layout.editLayout' => 'Editar Layout',
			'operation.layout.editingLayout' => 'Editando Layout',
			'operation.layout.editingLayoutShort' => 'Editando',
			'operation.layout.revertLayout' => 'Descartar alterações do layout',
			'operation.layout.done' => 'Concluído',
			'operation.layout.layoutUnreadableTitle' => 'Não foi possível ler o layout',
			'operation.layout.layoutUnreadableBody' => 'Não foi possível ler seu layout salvo, então a disposição padrão está sendo mostrada no lugar. Ela não será salva por cima do original até você escolher mantê-la.',
			'operation.layout.layoutUnreadableAction' => 'Usar este layout',
			'operation.layout.panelRenderFailed' => ({required Object panel}) => 'Não foi possível exibir ${panel}',
			'operation.layout.panelOverCharacters' => ({required Object panel, required Object max}) => 'Não foi possível exibir ${panel}: ele enviou mais de ${max} caracteres',
			'operation.layout.panelOverElements' => ({required Object panel, required Object max}) => 'Não foi possível exibir ${panel}: a arte dele tem mais de ${max} elementos',
			'operation.layout.panelOverDepth' => ({required Object panel, required Object max}) => 'Não foi possível exibir ${panel}: a arte dele tem mais de ${max} níveis de aninhamento',
			'operation.layout.panelNotArtwork' => ({required Object panel}) => 'Não foi possível exibir ${panel}: a arte dele não é autocontida',
			'operation.layout.panelOverLayers' => ({required Object panel, required Object max}) => 'Não foi possível exibir ${panel}: a cena dele tem mais de ${max} camadas',
			'operation.layout.panelOverControls' => ({required Object panel, required Object max}) => 'Não foi possível exibir ${panel}: a cena dele tem mais de ${max} controles',
			'operation.layout.panelOverItems' => ({required Object panel, required Object max}) => 'Não foi possível exibir ${panel}: parte da cena dele tem mais de ${max} entradas',
			'operation.layout.panelOverStringLength' => ({required Object panel, required Object max}) => 'Não foi possível exibir ${panel}: um texto da cena tem mais de ${max} caracteres',
			'operation.layout.panelOverLayoutDepth' => ({required Object panel, required Object max}) => 'Não foi possível exibir ${panel}: o layout dele tem mais de ${max} níveis de aninhamento',
			'operation.layout.panelRenderRetry' => 'Tentar novamente',
			'operation.layout.panelActionFailed' => 'Essa ação do painel falhou. Tente novamente.',
			'operation.layout.panels.loggingDescription' => 'O log e os campos de entrada',
			'operation.layout.panels.infoDescription' => 'O que sabemos sobre a estação que está sendo trabalhada',
			'operation.layout.panels.infoTheme' => 'Tema',
			'operation.layout.panels.infoThemeApp' => 'Automático',
			'operation.layout.panels.infoThemeGray' => 'Cinza',
			'operation.layout.panels.infoThemeMuted' => 'Suave',
			'operation.layout.panels.infoThemeContrast' => 'Contraste',
			'operation.layout.panels.infoThemeTeal' => 'Verde-azulado',
			'operation.layout.panels.infoChecklistStyle' => 'Estilo da Lista de Verificação',
			'operation.layout.panels.infoHighlightPending' => 'Destacar pendentes',
			'operation.layout.panels.infoHighlightWorked' => 'Destacar trabalhados',
			'operation.layout.panels.spotsDescription' => 'Spots dos clusters e dos programas de atividades',
			'operation.layout.panels.mapDescription' => 'Onde estão os contatos',
			'operation.layout.panels.summariesDescription' => 'As estatísticas e pontuações da operação, nas seções e na ordem que você escolher',
			'operation.layout.panels.summariesSections' => 'Seções e Ordem',
			'operation.layout.panels.summariesDays' => 'Cada dia',
			'operation.layout.panels.summariesReset' => 'Redefinir lista',
			'operation.layout.panels.summariesAllHidden' => 'Todas as seções estão ocultas. Escolha as que quer mostrar nas configurações deste painel.',
			'operation.layout.panels.clockDescription' => 'Um mostrador de relógio, em qualquer fuso horário',
			'operation.layout.panels.clockFace' => 'Mostrador',
			'operation.layout.panels.clockFaceLcd' => 'LCD',
			'operation.layout.panels.clockFaceAnalog' => 'Analógico',
			'operation.layout.panels.clockZone' => 'Fuso Horário',
			'operation.layout.panels.clockZoneUtc' => 'UTC',
			'operation.layout.panels.clockZoneDevice' => 'Este dispositivo',
			'operation.layout.panels.clockShowSeconds' => 'Mostrar segundos',
			'operation.layout.panels.weatherDescription' => 'Condições de agora e das próximas oito horas, onde você está operando',
			'operation.layout.panels.weatherUseOperationLocation' => 'Usar a localização da operação',
			'operation.layout.panels.weatherLocation' => 'Localização',
			'operation.layout.panels.weatherLocationDescription' => 'Um grid (FN31pr) ou lat,lon. Ignorado enquanto \'Usar a localização da operação\' estiver marcado.',
			'operation.layout.panels.weatherNoLocation' => 'Nenhuma localização definida. Dê uma localização a este painel nas configurações dele ou coloque-o em uma operação que tenha uma.',
			'operation.layout.panels.weatherBadLocation' => ({required Object location}) => 'Não foi possível ler a localização ${location}. Use um grid como FN31pr ou 42.36,-71.06.',
			'operation.layout.panels.weatherUnreachable' => 'Não foi possível acessar o Open-Meteo — sem rede? Tentaremos novamente em breve.',
			'operation.layout.panels.weatherUnreadable' => 'O Open-Meteo respondeu, mas não com algo legível. Tentaremos novamente em breve.',
			'operation.layout.panels.weatherGusts' => ({required Object speed}) => 'rajadas de ${speed}',
			'operation.layout.panels.panelAgeNow' => 'agora mesmo',
			'operation.layout.panels.panelAgeMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} min atrás', other: '${count} min atrás', ), 
			'operation.layout.panels.panelAgeHours' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} h atrás', other: '${count} h atrás', ), 
			'operation.layout.panels.weatherConditions.unknown' => 'Desconhecido',
			'operation.layout.panels.weatherConditions.sunny' => 'Ensolarado',
			'operation.layout.panels.weatherConditions.clear' => 'Céu Limpo',
			'operation.layout.panels.weatherConditions.mainlySunny' => 'Predominantemente Ensolarado',
			'operation.layout.panels.weatherConditions.mainlyClear' => 'Predominantemente Limpo',
			'operation.layout.panels.weatherConditions.partlyCloudy' => 'Parcialmente Nublado',
			'operation.layout.panels.weatherConditions.cloudy' => 'Nublado',
			'operation.layout.panels.weatherConditions.foggy' => 'Neblina',
			'operation.layout.panels.weatherConditions.rimeFog' => 'Neblina com Geada',
			'operation.layout.panels.weatherConditions.lightDrizzle' => 'Garoa Fraca',
			'operation.layout.panels.weatherConditions.drizzle' => 'Garoa',
			'operation.layout.panels.weatherConditions.heavyDrizzle' => 'Garoa Forte',
			'operation.layout.panels.weatherConditions.lightFreezingDrizzle' => 'Garoa Congelante Fraca',
			'operation.layout.panels.weatherConditions.freezingDrizzle' => 'Garoa Congelante',
			'operation.layout.panels.weatherConditions.lightRain' => 'Chuva Fraca',
			'operation.layout.panels.weatherConditions.rain' => 'Chuva',
			'operation.layout.panels.weatherConditions.heavyRain' => 'Chuva Forte',
			'operation.layout.panels.weatherConditions.lightFreezingRain' => 'Chuva Congelante Fraca',
			'operation.layout.panels.weatherConditions.freezingRain' => 'Chuva Congelante',
			'operation.layout.panels.weatherConditions.lightSnow' => 'Neve Fraca',
			'operation.layout.panels.weatherConditions.snow' => 'Neve',
			'operation.layout.panels.weatherConditions.heavySnow' => 'Neve Forte',
			'operation.layout.panels.weatherConditions.snowGrains' => 'Grãos de Neve',
			'operation.layout.panels.weatherConditions.lightShowers' => 'Pancadas de Chuva Fracas',
			'operation.layout.panels.weatherConditions.showers' => 'Pancadas de Chuva',
			'operation.layout.panels.weatherConditions.heavyShowers' => 'Pancadas de Chuva Fortes',
			'operation.layout.panels.weatherConditions.lightSnowShowers' => 'Pancadas de Neve Fracas',
			'operation.layout.panels.weatherConditions.snowShowers' => 'Pancadas de Neve',
			'operation.layout.panels.weatherConditions.thunderstorm' => 'Tempestade',
			'operation.layout.panels.weatherConditions.lightThunderstormsWithHail' => 'Tempestades Fracas com Granizo',
			'operation.layout.panels.weatherConditions.thunderstormWithHail' => 'Tempestade com Granizo',
			'operation.layout.panels.websiteDescription' => 'Uma página web à sua escolha, em um painel',
			'operation.layout.panels.websiteUrl' => 'Endereço',
			'operation.layout.panels.websiteRefresh' => 'Atualizar',
			'operation.layout.panels.websiteRefreshNever' => 'Nunca',
			'operation.layout.panels.websiteRefresh1' => 'A cada minuto',
			'operation.layout.panels.websiteRefresh5' => 'A cada 5 minutos',
			'operation.layout.panels.websiteRefresh15' => 'A cada 15 minutos',
			'operation.layout.panels.websiteTitle' => 'Nome do Painel',
			'operation.layout.panels.websiteRefreshNow' => 'Atualizar Agora',
			'operation.layout.panels.websiteNoUrl' => 'Nenhum endereço ainda. Abra as configurações deste painel para escolher uma página.',
			'operation.layout.panels.websiteBadUrl' => 'Isso não parece um endereço web. Ele precisa começar com https://',
			'operation.layout.panels.websiteNotHttps' => 'Apenas endereços https:// podem ser mostrados aqui.',
			'operation.layout.panels.websiteUnsupported' => 'Páginas web não podem ser mostradas em um painel neste sistema.',
			'operation.layout.panels.websiteOpenExternally' => 'Abrir no Navegador',
			'operation.layout.panels.websiteLoadFailed' => ({required Object reason}) => 'Não foi possível carregar a página: ${reason}',
			'operation.layout.panels.websiteBack' => ({required Object site}) => 'Voltar para ${site}',
			'operation.layout.panels.remoteScreenDescription' => 'Uma tela, app ou janela compartilhada por outro dos seus dispositivos.',
			'operation.layout.panels.remoteScreenTarget' => 'Tela',
			'operation.layout.panels.remoteScreenChoose' => 'Escolher uma tela…',
			'operation.layout.panels.remoteScreenPickerTitle' => 'Telas Compartilhadas',
			'operation.layout.panels.remoteScreenPickerEmpty' => 'Nenhum dos seus dispositivos está compartilhando uma tela. Ligue Compartilhar telas e janelas em Configurações → Outros Dispositivos, no dispositivo que você quer ver.',
			'operation.layout.panels.remoteScreenUnset' => 'Nenhuma tela escolhida. Abra as configurações deste painel para escolher uma que seus outros dispositivos estejam compartilhando.',
			'operation.layout.panels.remoteScreenConnecting' => 'Conectando…',
			'operation.layout.panels.remoteScreenPeerAway' => 'Esse dispositivo não está conectado no momento.',
			'operation.layout.panels.remoteScreenNotOffered' => 'Esse dispositivo parou de compartilhar esta tela.',
			'operation.layout.panels.remoteScreenNoListener' => 'Esse dispositivo não consegue aceitar conexões — verifique o firewall dele.',
			'operation.layout.panels.remoteScreenNoLan' => 'As telas só são compartilhadas pela rede local, não por Bluetooth.',
			'operation.layout.panels.remoteScreenRefused' => 'Esse dispositivo se recusou a compartilhar esta tela.',
			'operation.layout.panels.remoteScreenAdjust' => 'Ajustar Visualização',
			'operation.layout.panels.remoteScreenDetail' => 'Detalhe',
			'operation.layout.panels.remoteScreenDetailStandard' => 'Padrão',
			'operation.layout.panels.remoteScreenDetailHigh' => 'Alto',
			'operation.layout.panels.remoteScreenDetailMaximum' => 'Máximo',
			'operation.layout.panels.remoteScreenAdjustDone' => 'OK',
			'operation.layout.panels.remoteScreenZoomIn' => 'Aumentar zoom',
			'operation.layout.panels.remoteScreenZoomOut' => 'Diminuir zoom',
			'operation.layout.panels.remoteScreenStopped' => 'Essa tela ou janela não está mais sendo mostrada.',
			'operation.layout.panels.remoteScreenCaptureFailed' => 'Esse dispositivo não conseguiu capturar essa tela — talvez ele precise da permissão de Gravação de Tela.',
			'operation.layout.panels.remoteScreenNoAnswer' => 'Esse dispositivo não respondeu. Talvez o compartilhamento de tela não esteja ligado nele.',
			'operation.layout.panels.remoteScreenNoMedia' => 'Não foi possível abrir uma conexão para a imagem. Verifique o firewall deste dispositivo.',
			'operation.layout.panels.remoteScreenWrongAddress' => 'Esse dispositivo recusou a conexão para a imagem porque ela veio de outro endereço de rede. Se este dispositivo estiver em mais de uma rede, use apenas uma.',
			'operation.layout.panels.solarDescription' => 'Condições solares e geomagnéticas, com propagação banda a banda',
			'operation.layout.panels.solarUnreachable' => 'Não foi possível acessar o hamqsl.com — sem rede? Tentaremos novamente em breve.',
			'operation.layout.panels.solarUnreadable' => 'O hamqsl.com respondeu, mas não com uma leitura que pudéssemos usar. Tentaremos novamente em breve.',
			'operation.layout.panels.solarAIndex' => 'A',
			'operation.layout.panels.solarKIndex' => 'Kp',
			'operation.layout.panels.solarBandDay' => 'Dia',
			'operation.layout.panels.solarBandNight' => 'Noite',
			'operation.layout.panels.solarBandGood' => 'Boa',
			'operation.layout.panels.solarBandFair' => 'Regular',
			'operation.layout.panels.solarBandPoor' => 'Ruim',
			'operation.layout.panels.solarSources' => ({required Object primary, required Object secondary}) => 'Fontes: ${primary}, ${secondary}',
			'operation.layout.panels.remoteScreenDegraded' => 'A conexão está com dificuldades — pulando quadros.',
			'operation.layout.panels.remoteScreenStalled' => 'Os quadros pararam de chegar — esta conexão pode ser lenta demais.',
			'operation.layout.panels.radioDescription' => 'O painel frontal de um rádio — frequência, modo e potência, sob controle CAT',
			'operation.layout.panels.radioStyle' => 'Estilo',
			'operation.layout.panels.radioStyleLcd' => 'LCD',
			'operation.layout.panels.radioStyleModern' => 'Moderno',
			'operation.layout.panels.radioRadio' => 'Rádio',
			'operation.layout.panels.radioAutoNamed' => ({required Object name}) => 'VFO A — ${name}',
			'operation.layout.panels.radioAutoNone' => 'VFO A — nenhum rádio designado',
			'operation.layout.panels.radioNoRadio' => 'Nenhum rádio para mostrar. Escolha um nas configurações deste painel ou adicione um em Configuração da Estação.',
			'operation.layout.panels.radioNotConfigured' => 'Este rádio ainda não está configurado. Escolha a porta ou o endereço dele em Configuração da Estação.',
			'operation.layout.panels.radioNoFrequency' => '—',
			'operation.layout.panels.radioOff' => 'Rádio não conectado',
			'operation.layout.panels.radioWatts' => 'W',
			'operation.layout.panels.radioConnect' => 'Conectar este rádio',
			'operation.layout.panels.radioDisconnect' => 'Desconectar este rádio',
			'operation.layout.panels.radioStopConnecting' => 'Parar de conectar este rádio',
			'operation.layout.panels.radioStale' => 'SEM DADOS',
			'operation.layout.panels.radioTransmitting' => 'TX',
			'operation.layout.panels.radioSwr' => 'ROE',
			'operation.layout.panels.radioAlc' => 'ALC',
			'operation.layout.panels.radioComp' => 'COMP',
			'operation.layout.panels.radioVolts' => 'V',
			'operation.layout.panels.radioSwrHigh' => 'ROE alta',
			'operation.layout.panels.rotatorNoRotator' => 'Nenhum rotor para mostrar. Escolha um nas configurações deste painel ou adicione um em Configuração da Estação.',
			'operation.layout.panels.rotatorNoLocation' => 'Nenhuma localização para centralizar o mapa. Defina uma nas configurações deste painel.',
			'operation.layout.panels.rotatorDisconnected' => 'desconectado',
			'operation.layout.panels.rotatorNoReading' => '—',
			'operation.layout.panels.rotatorNotResponding' => 'sem resposta',
			'operation.layout.panels.rotatorResetView' => 'Mostrar o mapa inteiro novamente',
			'operation.layout.panels.mapResetView' => 'Voltar à visualização própria do painel',
			'operation.layout.panels.rotatorElevation' => ({required Object degrees}) => '${degrees}° el',
			'operation.layout.panels.rotatorNorth' => 'N',
			'operation.layout.panels.rotatorEast' => 'L',
			'operation.layout.panels.rotatorSouth' => 'S',
			'operation.layout.panels.rotatorWest' => 'O',
			'operation.layout.htmlPanelUnsupported' => 'Este painel precisa de uma web view, que esta plataforma não oferece',
			'operation.layout.htmlPanelUnsupportedOnWeb' => 'Este painel precisa de um sandbox que a versão web não oferece',
			'operation.export.title' => 'Exportações da Operação',
			'operation.export.titleWithCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Exportações da Operação: ${n} QSO', other: 'Exportações da Operação: ${n} QSOs', ), 
			'operation.export.logTitle' => 'Exportações do Log',
			'operation.export.chaseTitle' => 'Exportações de Caça',
			'operation.export.filesTitle' => 'Exportações de Arquivos',
			'operation.export.cloudSync' => 'Sincronização na Nuvem Ham2K',
			'operation.export.syncNow' => 'Sincronizar Agora',
			'operation.export.syncOff' => 'A sincronização está desligada',
			'operation.export.syncFailed' => ({required Object error}) => 'Falha na sincronização: ${error}',
			'operation.export.syncNotRun' => 'A sincronização não foi executada. Verifique a Sincronização na Nuvem Ham2K nas Configurações.',
			'operation.export.syncedOperation' => 'A operação está sincronizada',
			'operation.export.unsyncedOperation' => 'A operação tem alterações não sincronizadas',
			'operation.export.qsosInOperation' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} QSO nesta operação', other: '${n} QSOs nesta operação', ), 
			'operation.export.qsosToExport' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} QSO para exportar', other: '${n} QSOs para exportar', ), 
			'operation.export.progressTitle' => 'Exportando',
			'operation.export.progressCount' => ({required num count, required Object done, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${done} de ${n} QSO', other: '${done} de ${n} QSOs', ), 
			'operation.export.qsosSynced' => ({required Object total}) => 'Todos os ${total} QSOs estão sincronizados',
			'operation.export.qsosPending' => ({required Object pending, required Object total}) => '${pending} de ${total} QSOs com sincronização pendente',
			'operation.export.eventsSynced' => ({required Object total}) => '${total} marcadores de evento sincronizados',
			'operation.export.eventsPending' => ({required Object pending, required Object total}) => '${pending} de ${total} marcadores de evento pendentes',
			'operation.export.loading' => 'Carregando opções de exportação…',
			'operation.export.noOptions' => 'Nenhum formato de exportação disponível (o ambiente de execução das extensões ainda está iniciando?)',
			'operation.export.nothingLogged' => 'Nada para exportar ainda — esta operação não tem QSOs.',
			'operation.export.share' => 'Compartilhar',
			'operation.export.saveFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Salvar ${n} arquivo', other: 'Salvar ${n} arquivos', ), 
			'operation.export.shareFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Compartilhar ${n} arquivo', other: 'Compartilhar ${n} arquivos', ), 
			'operation.export.exportFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Exportar ${n} arquivo', other: 'Exportar ${n} arquivos', ), 
			'operation.export.downloadFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Baixar ${n} arquivo', other: 'Baixar ${n} arquivos', ), 
			'operation.export.saveCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Salvar ${n} arquivo combinado', other: 'Salvar ${n} arquivos combinados', ), 
			'operation.export.saveAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Salvar ${n} arquivo', other: 'Salvar todos os ${n} arquivos', ), 
			'operation.export.shareCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Compartilhar ${n} arquivo combinado', other: 'Compartilhar ${n} arquivos combinados', ), 
			'operation.export.shareAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Compartilhar ${n} arquivo', other: 'Compartilhar todos os ${n} arquivos', ), 
			'operation.export.exportCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Exportar ${n} arquivo combinado', other: 'Exportar ${n} arquivos combinados', ), 
			'operation.export.exportAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Exportar ${n} arquivo', other: 'Exportar todos os ${n} arquivos', ), 
			'operation.export.downloadCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Baixar ${n} arquivo combinado', other: 'Baixar ${n} arquivos combinados', ), 
			'operation.export.downloadAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Baixar ${n} arquivo', other: 'Baixar todos os ${n} arquivos', ), 
			'operation.export.saveOne' => ({required Object name}) => 'Salvar ${name}',
			'operation.export.shareOne' => ({required Object name}) => 'Compartilhar ${name}',
			'operation.export.exportOne' => ({required Object name}) => 'Exportar ${name}',
			'operation.export.downloadOne' => ({required Object name}) => 'Baixar ${name}',
			'operation.export.stashFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Armazenar ${n} arquivo', other: 'Armazenar ${n} arquivos', ), 
			'operation.export.stashCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Armazenar ${n} arquivo combinado', other: 'Armazenar ${n} arquivos combinados', ), 
			'operation.export.stashAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Armazenar ${n} arquivo', other: 'Armazenar todos os ${n} arquivos', ), 
			'operation.export.settingsButton' => 'Configurações de exportação',
			'operation.export.settingsTitle' => 'Configurações de Exportação',
			'operation.export.compactFileNames.title' => 'Usar nomes de arquivos compactos',
			'operation.export.compactFileNames.descriptionOn' => 'Nomes curtos, feitos para envio de logs, como N0CALL@US-1234-20260727.adi',
			'operation.export.compactFileNames.descriptionOff' => 'Nomes legíveis, como 2026-07-27 N0CALL at US-1234.adi',
			'operation.export.includePrivateData.title' => 'Incluir informações privadas',
			'operation.export.includePrivateData.descriptionOn' => 'Nomes, endereços, emails, grids e notas são incluídos',
			'operation.export.includePrivateData.descriptionOff' => 'Nomes, endereços, emails, grids e notas ficam de fora',
			'operation.export.includePrivateData.note' => 'A Exportação ADIF Completa sempre inclui tudo',
			'operation.export.resultTitle' => 'Exportação concluída',
			'operation.export.resultFailedTitle' => 'Falha na exportação',
			'operation.export.resultPartialTitle' => 'Exportação incompleta',
			'operation.export.replaceTitle' => 'Substituir arquivos existentes?',
			'operation.export.replace' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${names} já está nesta pasta. Substituí-lo?', other: '${count} destes arquivos já estão nesta pasta: ${names}. Substituí-los?', ), 
			'operation.export.replaceConfirm' => 'Substituir',
			'operation.export.notGenerated' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Não foi possível criar este arquivo:', other: 'Não foi possível criar estes arquivos:', ), 
			'operation.export.saveSuccess' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} arquivo exportado para ${path}', other: '${n} arquivos exportados para ${path}', ), 
			'operation.export.saveSuccessNamed' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} arquivo exportado: ${path}', other: '${n} arquivos exportados: ${path}', ), 
			'operation.export.shareSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} arquivo compartilhado', other: '${n} arquivos compartilhados', ), 
			'operation.export.downloadSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} arquivo baixado', other: '${n} arquivos baixados', ), 
			'operation.export.exportFailed' => ({required Object error}) => 'Falha na exportação: ${error}',
			'operation.export.stash.needsEmailTitle' => 'Adicione um endereço de email primeiro',
			'operation.export.stash.needsEmailBody' => 'O Armazenamento de arquivos do Ham2K envia seus arquivos para o endereço de email da sua conta LoFi, e é com ele que você faz login em stash.ham2k.net. Sua conta ainda não tem um endereço confirmado — adicione-o em Configurações › Sincronização na Nuvem.',
			'operation.export.stash.openSyncSettings' => 'Abrir Sincronização na Nuvem',
			'operation.export.stash.replaceTitle' => 'O stash recente será substituído',
			'operation.export.stash.replaceBody' => ({required Object name}) => 'Você enviou “${name}” há menos de 6 horas e ele ainda não foi baixado. Contas gratuitas mantêm um stash por vez, então enviar agora vai substituí-lo.',
			'operation.export.stash.replaceConfirm' => 'Enviar mesmo assim',
			'operation.export.stash.failedTitle' => 'Não foi possível enviar para o Armazenamento de arquivos do Ham2K',
			'operation.export.stash.sentTitle' => 'Enviado para o Armazenamento de arquivos do Ham2K',
			'operation.export.stash.retrieve' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Você pode recuperar este arquivo acessando **[stash.ham2k.net](https://stash.ham2k.net)** em qualquer navegador.', other: 'Você pode recuperar estes arquivos acessando **[stash.ham2k.net](https://stash.ham2k.net)** em qualquer navegador.', ), 
			'operation.export.stash.mayHaveArrived' => 'Nenhuma resposta do armazenamento — o arquivo pode ter chegado mesmo assim. Verifique stash.ham2k.net antes de enviar novamente',
			'operation.export.stash.notSent' => 'não enviado',
			'operation.export.stash.notArrived' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Este arquivo não chegou:', other: 'Estes ${n} arquivos não chegaram:', ), 
			'operation.export.stash.emailOffer' => 'Ou, para sua conveniência, podemos enviar um e-mail com um link direto.',
			'operation.export.stash.emailMe' => 'Me envie email com o link',
			'operation.export.stash.emailSent' => 'Enviamos um link de download para seu email.',
			'operation.export.stash.emailFailed' => ({required Object error}) => 'Não foi possível enviar o email: ${error}',
			'operation.export.stash.freeTier' => 'Contas gratuitas só podem manter um stash por vez. Assinantes podem manter quantos quiserem.',
			'operation.export.stash.sentStatus' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} arquivo enviado para o Armazenamento de arquivos do Ham2K (stash.ham2k.net)', other: '${n} arquivos enviados para o Armazenamento de arquivos do Ham2K (stash.ham2k.net)', ), 
			'operation.export.push.title' => 'Sincronizar e Enviar para Serviços',
			'operation.export.push.pushOnlyTitle' => 'Enviar para Serviços',
			'operation.export.push.toSend' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} QSO para enviar', other: '${n} QSOs para enviar', ), 
			'operation.export.push.toDelete' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} para remover', other: '${n} para remover', ), 
			'operation.export.push.toSendTo' => ({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} QSO para enviar a ${destination}', other: '${n} QSOs para enviar a ${destination}', ), 
			'operation.export.push.allSent' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} QSO enviado', other: 'Todos os ${n} QSOs enviados', ), 
			'operation.export.push.allSentTo' => ({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} QSO enviado para ${destination}', other: 'Todos os ${n} QSOs enviados para ${destination}', ), 
			'operation.export.push.sentSoFar' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} QSO enviado', other: '${n} QSOs enviados', ), 
			'operation.export.push.nothingToSend' => 'Nada para enviar',
			'operation.export.push.done' => 'Concluído',
			'operation.export.push.pending' => ({required Object count}) => 'Pendentes: ${count}',
			'operation.export.push.completed' => ({required Object count}) => 'Concluídos: ${count}',
			'operation.export.push.button' => 'Enviar',
			'operation.export.push.buttonFor' => ({required Object name}) => 'Enviar: ${name}',
			'operation.export.push.progress' => ({required Object done, required Object total}) => 'Enviando ${done} de ${total}…',
			'operation.export.push.failed' => ({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} falhou: ${error}', other: '${n} falharam, o primeiro: ${error}', ), 
			'operation.export.push.pushFailed' => ({required Object error}) => 'Falha no envio: ${error}',
			'operation.export.push.timedOut' => 'O serviço demorou demais para responder, então o envio parou. Envie novamente para concluir.',
			'operation.export.push.loadFailed' => ({required Object error}) => 'Não foi possível verificar os serviços: ${error}',
			'operation.export.push.checkFailed' => 'Não foi possível verificar',
			'operation.export.push.review' => 'Revisar',
			'operation.export.push.reviewFor' => ({required Object name}) => 'Revisar os QSOs que ${name} não aceitou',
			'operation.export.push.reviewNotKept' => 'Por motivos inesperados, não foi possível preparar a lista de erros e outros problemas para revisão. Envie novamente para tentar mais uma vez.',
			'operation.spots.empty' => 'Nenhum spot corresponde aos seus filtros',
			'operation.spots.disabledNoLocal' => 'Spots desabilitados para esta operação, nenhuma entrada manual',
			'operation.spots.disabledLocalOff' => 'Spots desabilitados para esta operação, habilite Spots Locais em Configurações › Spotting',
			'operation.spots.error' => ({required Object error}) => 'Falha ao carregar spots: ${error}',
			'operation.spots.unknownBand' => 'Outra',
			'operation.spots.auto' => 'Automático',
			'operation.spots.autoValue' => ({required Object value}) => 'Automático (Atual ${value})',
			'operation.spots.valueAuto' => ({required Object value}) => '${value} (Auto)',
			'operation.spots.any' => 'Qualquer',
			'operation.spots.allBands' => 'Todas as Bandas',
			'operation.spots.allModes' => 'Todos os Modos',
			'operation.spots.phoneAndCw' => 'Fonia e CW',
			'operation.spots.spotsCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} spot', other: '${count} spots', ), 
			'operation.spots.spotsCountFiltered' => ({required Object count, required Object total}) => 'Mostrando ${count} de ${total} spots',
			'operation.spots.pendingUpdates' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Atualize para ver ${count} novidade', other: 'Atualize para ver ${count} novidades', ), 
			'operation.spots.ageMinutes' => ({required Object minutes}) => '${minutes} minutos',
			'operation.spots.callsOfNote' => 'Indicativos com Notas',
			'operation.spots.yourSpots' => 'Seus Spots',
			'operation.spots.picks' => 'Escolhas dos Assistentes',
			'operation.spots.hiddenByAssistants' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} spot oculto por ${names}', other: '${count} spots ocultos por ${names}', ), 
			'operation.spots.showHidden' => 'Mostrar',
			'operation.spots.hideHidden' => 'Ocultar',
			'operation.spots.allSpots' => 'Todos os Spots',
			'operation.spots.continents.af' => 'África',
			'operation.spots.continents.as' => 'Ásia',
			'operation.spots.continents.eu' => 'Europa',
			'operation.spots.continents.na' => 'América do Norte',
			'operation.spots.continents.oc' => 'Oceania',
			'operation.spots.continents.sa' => 'América do Sul',
			'operation.spots.continents.an' => 'Antártida',
			'operation.spots.filters.title' => 'Filtrar Spots',
			'operation.spots.filters.band' => 'Banda',
			'operation.spots.filters.mode' => 'Modo',
			'operation.spots.filters.age' => 'Idade',
			'operation.spots.filters.sources' => 'Origens',
			'operation.spots.filters.continent' => 'Continente',
			'operation.spots.filters.sorting' => 'Ordenação',
			'operation.spots.filters.sortByTime' => 'Por Tempo de Spot',
			'operation.spots.filters.sortByFrequency' => 'Por Frequência',
			'operation.spots.filters.sortByWanted' => 'Mais Procurados',
			'operation.spots.filters.groupByBand' => 'Agrupar por Banda',
			'operation.spots.filters.groupCallsWithNotes' => 'Agrupar Indicativos com Notas',
			'operation.spots.filters.alertingOnly' => 'Apenas Spots com Alertas',
			'operation.spots.filters.sourceNoReply' => 'Sem resposta',
			'operation.spots.filters.sourceError' => 'Erro',
			'operation.spots.filters.sourceLocal' => 'Inseridos aqui',
			'operation.spots.unavailableTitle' => 'Spots indisponíveis',
			'operation.spots.unavailableText' => ({required Object sources}) => 'Nenhuma resposta de ${sources}.',
			'operation.spots.failedTitle' => 'Erro na origem de spots',
			'operation.spots.failedText' => ({required Object sources}) => 'Erro retornado por ${sources}.',
			'operation.spots.slideLogIt' => 'Registrar',
			'operation.spots.slideIgnore' => 'Ignorar',
			'operation.spots.slideRestore' => 'Restaurar',
			'operation.spots.logConflict.title' => 'O painel de registro está ocupado',
			'operation.spots.logConflict.editingBody' => 'Você está editando um contato registrado. Registrar este spot no lugar dele ou voltar e terminar a edição?',
			'operation.spots.logConflict.composingBody' => 'Você começou a inserir um contato. Registrar este spot no lugar dele ou voltar e terminar o que estava digitando?',
			'operation.spots.logConflict.goBack' => 'Voltar',
			'operation.spots.logConflict.clearAndLog' => 'Apagar e registrar spot',
			'operation.import.integrationsTitle' => 'Integrações',
			'operation.import.integrationSettingsButton' => ({required Object title}) => 'Configurações de ${title}',
			'operation.import.manageIntegrationExtensions' => 'Gerenciar suas extensões de Integração…',
			'operation.import.importAdifAction' => 'Importar QSOs de ADIF',
			'operation.import.protocolStatusReceiving' => 'Recebendo dados',
			'operation.import.protocolStatusNoData' => 'Nenhum dado recebido recentemente',
			'operation.import.protocolBindError' => ({required Object error}) => 'Não foi possível começar a escutar: ${error}',
			'operation.import.protocolPortShared' => 'Porta em uso por outro app',
			'operation.import.captureFailed' => ({required Object error}) => 'Não foi possível salvar os QSOs recebidos; tentando novamente: ${error}',
			'operation.import.listenFor' => ({required Object program}) => 'Escutar ${program}',
			'operation.import.listenerOffer' => ({required Object program}) => 'Instale a extensão dele para capturar os QSOs que o ${program} registra',
			'operation.import.heardSectionTitle' => 'Escutando QSOs',
			'operation.import.senderThisComputer' => 'Este computador',
			'operation.import.senderNetwork' => 'A rede',
			'operation.import.senderNothingHeard' => 'Nada ainda',
			'operation.import.senderComputer' => ({required Object name, required Object address}) => '${name} (${address})',
			'operation.import.thisDeviceNoAddress' => '(este computador não está em nenhuma rede)',
			'operation.import.senderApps' => ({required Object apps, required Object address}) => '${apps} em ${address}',
			'operation.import.senderAppsThisComputer' => ({required Object apps}) => '${apps} neste computador',
			'operation.import.senderAppsNetwork' => ({required Object apps}) => '${apps} na rede',
			'operation.import.senderAdded' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} QSO adicionado', other: '${count} QSOs adicionados', ), 
			'operation.import.senderWaiting' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} QSO aguardando', other: '${count} QSOs aguardando', ), 
			'operation.import.senderAddToOperation' => 'Adicionar à operação',
			'operation.import.senderAddToChasing' => 'Adicionar à Caça',
			'operation.import.senderStopAdding' => 'Parar de adicionar',
			'operation.import.stationMismatch' => ({required Object call}) => 'Registrado como ${call}, não como a estação desta operação',
			'operation.import.stationMismatchChasing' => ({required Object call}) => 'Registrado como ${call}, não como a estação de caça',
			'operation.import.discardAction' => 'Descartar',
			'operation.import.waitingStatus' => ({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} novo QSO de ${programs}', other: '${count} novos QSOs de ${programs}', ), 
			'operation.import.gapDialogTitle' => 'Incluir capturas anteriores?',
			'operation.import.gapDialogBody' => ({required Object count}) => 'Outros ${count} QSOs foram capturados mais cedo, antes de uma lacuna nos dados. Incluí-los também?',
			'operation.import.gapDialogRecentOnly' => 'Só os recentes',
			'operation.import.gapDialogIncludeAll' => ({required Object count}) => 'Incluir todos os ${count}',
			'map.outlineIssue.link' => 'Problemas?',
			'map.outlineIssue.title' => 'Relatar um problema no contorno',
			'map.outlineIssue.reference' => 'Qual contorno',
			'map.outlineIssue.severity' => 'Qual a gravidade?',
			'map.outlineIssue.minor' => 'Detalhe pequeno',
			'map.outlineIssue.major' => 'Problema grave',
			'map.outlineIssue.explanation' => 'O que está errado?',
			'map.outlineIssue.explanationHint' => 'O que o contorno erra, e onde',
			'map.outlineIssue.send' => 'Enviar',
			'map.outlineIssue.sending' => 'Enviando seu relato — obrigado',
			'map.outlineIssue.copy' => 'Copiar relato',
			'map.outlineIssue.notSent' => 'Não foi possível enviar o relato',
			'map.outlineIssue.copied' => 'Relato copiado',
			'map.outlineIssue.notCopied' => 'Não foi possível copiar o relato',
			'map.outlinesDisclaimer' => 'Os contornos são apenas para referência. Faça sua própria pesquisa!',
			'map.outlinesCredit' => ({required Object sources}) => 'Contornos: ${sources}',
			'map.boundariesCredit' => ({required Object sources}) => 'Limites: ${sources}',
			'map.facilitiesCredit' => ({required Object sources}) => 'Instalações: ${sources}',
			'map.fullCredits' => 'Créditos completos dos dados',
			'map.fewerCredits' => 'Menos créditos',
			'map.emptyState' => 'Nenhuma localização de QSO ainda.\nQSOs com grid, estado ou país aparecerão aqui.',
			'map.unavailable' => 'O mapa não está disponível no momento.',
			'map.qthPopupTitle' => ({required Object grid}) => 'QTH: ${grid}',
			'map.distanceKm' => ({required Object distance}) => '${distance} km',
			'map.distanceMiles' => ({required Object distance}) => '${distance} mi',
			'map.flat' => 'Plano',
			'map.globe' => 'Globo',
			'map.zoomIn' => 'Aumentar zoom',
			'map.zoomOut' => 'Diminuir zoom',
			'map.resetNorth' => 'Voltar ao norte para cima',
			'map.postcard.button' => 'Cartão-Postal da Operação',
			'map.postcard.title' => ({required Object title}) => 'Cartão-postal de ${title}',
			'map.postcard.portrait' => 'Retrato',
			'map.postcard.landscape' => 'Paisagem',
			'map.postcard.square' => 'Quadrado',
			'map.postcard.save' => 'Salvar…',
			'map.postcard.download' => 'Baixar',
			'map.postcard.share' => 'Compartilhar',
			'map.postcard.copy' => 'Copiar',
			'map.postcard.copied' => 'Copiado para a área de transferência',
			'map.postcard.saved' => ({required Object path}) => 'Salvo em ${path}',
			'map.postcard.downloaded' => ({required Object name}) => '${name} baixado',
			'map.postcard.savedMany' => ({required Object count, required Object path}) => '${count} imagens salvas em ${path}',
			'map.postcard.savedFiles' => ({required Object names}) => '${names} salvos',
			'map.postcard.savePartial' => ({required Object error, required Object names}) => '${error} — ${names} já tinham sido salvos',
			_ => null,
		} ?? switch (path) {
			'map.postcard.savePartialFirst' => ({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${error} — a primeira página já tinha sido salva', other: '${error} — as primeiras ${count} páginas já tinham sido salvas', ), 
			'map.postcard.saveToPhotos' => 'Salvar em Fotos',
			'map.postcard.saveToGallery' => 'Salvar na Galeria',
			'map.postcard.saveToFiles' => 'Salvar em Arquivos…',
			'map.postcard.savedToPhotos' => 'Salvo em Fotos',
			'map.postcard.savedManyToPhotos' => ({required Object count}) => '${count} imagens salvas em Fotos',
			'map.postcard.savedToGallery' => 'Salvo na galeria',
			'map.postcard.savedManyToGallery' => ({required Object count}) => '${count} imagens salvas na galeria',
			'map.postcard.photosDenied' => 'O acesso a Fotos está desligado para este app — permita Adicionar Apenas Fotos nos Ajustes',
			'map.postcard.photosRestricted' => 'Adicionar a Fotos está restrito neste dispositivo, pelo Tempo de Uso ou por um perfil do dispositivo',
			'map.postcard.downloadedMany' => ({required Object count}) => 'Baixando ${count} imagens — permita se o navegador pedir',
			'map.postcard.mapLeftOut' => 'O mapa não carregou, então ficou de fora',
			'map.postcard.withMapLeftOut' => ({required Object outcome}) => '${outcome} — o mapa não carregou, então ficou de fora',
			'map.postcard.continued' => ({required Object title}) => '${title} (continuação)',
			'map.postcard.previousPage' => 'Página anterior',
			'map.postcard.nextPage' => 'Próxima página',
			'map.postcard.pageOf' => ({required Object page, required Object count}) => 'Página ${page} de ${count}',
			'map.postcard.bandQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} Q', other: '${count} Qs', ), 
			'map.postcard.options' => 'Opções do Cartão-Postal',
			'map.postcard.bandLegend' => 'Mostrar legenda de bandas',
			'map.postcard.grayline' => 'Mostrar grayline',
			'map.postcard.sectionsAndOrder' => 'Seções e Ordem do Resumo',
			'map.postcard.sectionDays' => 'Cada dia',
			'map.postcard.reset' => 'Redefinir',
			'map.postcard.failed' => ({required Object error}) => 'Não foi possível criar o cartão-postal: ${error}',
			'map.postcard.mapNotReady' => 'O mapa não terminou de carregar. Verifique a conexão e tente novamente.',
			'map.postcard.saveFailed' => ({required Object error}) => 'Não foi possível salvar o cartão-postal: ${error}',
			'map.postcard.copyFailed' => 'A área de transferência não aceitou a imagem. Tente novamente.',
			'map.postcard.shareFailed' => 'Não foi possível compartilhar o cartão-postal. Tente novamente.',
			'map.postcard.fileName' => 'cartao-postal',
			'mapsView.title' => 'Mapas',
			'mapsView.searchHint' => 'Pesquisar parques, picos e mais',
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
			'activitiesView.empty' => 'Nenhuma atividade ainda — use Sugestões e Pesquisa abaixo para adicionar uma',
			'activitiesView.removeActivity' => 'Remover',
			'activitiesView.openReferenceLink' => ({required Object name}) => 'Abrir ${name}',
			'activitiesView.editActivity' => 'Editar atividade',
			'activitiesView.chooseLocation' => 'Escolha em qual das localizações dela você está',
			'activitiesView.changeLocation' => ({required Object location}) => 'Em ${location}. Mudar localização',
			'activitiesView.pickedLocation' => ({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${location} (de ${count} localização)', other: '${location} (de ${count} localizações)', ), 
			'activitiesView.manageExtensions' => 'Gerenciar Extensões',
			'activitiesView.manage' => 'Gerenciar',
			'activitiesView.activitiesTitle1' => ({required Object first}) => 'Tipos de Atividade: ${first}',
			'activitiesView.activitiesTitle2' => ({required Object first, required Object second}) => 'Tipos de Atividade: ${first} e ${second}',
			'activitiesView.activitiesTitleMore' => ({required Object first, required Object second, required Object more}) => 'Tipos de Atividade: ${first}, ${second} e ${more} mais',
			'activitiesView.reference' => 'Referência',
			'activitiesView.invalidReference' => 'Inválida',
			'activitiesView.duplicateReference' => 'Já adicionada',
			'activitiesView.gpsOrReference.title' => 'Qual localização devemos usar?',
			'activitiesView.gpsOrReference.body' => ({required Object distance, required Object ref}) => 'Sua localização GPS está a ${distance} de ${ref}',
			'activitiesView.gpsOrReference.refBody' => ({required Object ref, required Object distance, required Object other}) => '${ref} está a ${distance} de ${other}',
			'activitiesView.gpsOrReference.gps' => 'Localização GPS',
			'activitiesView.gpsOrReference.currentGps' => 'Localização GPS atual',
			'activitiesView.gpsOrReference.liveGps' => 'Localização GPS em tempo real',
			'activitiesView.gpsOrReference.liveGpsNow' => ({required Object grid}) => '${grid} agora — atualizado a cada 5 minutos',
			'activitiesView.gpsOrReference.liveGpsFailed' => 'Não foi possível mudar a localização GPS em tempo real',
			'activitiesView.searchHint' => 'Pesquisar por nome, referência ou qualquer outra coisa…',
			'activitiesView.noSuggestions' => 'Nenhuma correspondência',
			'activitiesView.noSuggestionsHint' => 'Pesquise pelo nome ou número da referência acima',
			'activitiesView.noSuggestionsExample' => '(por exemplo \'trilha\' ou \'4556\')',
			'activitiesView.allOptions' => 'Tipos de Atividade',
			'activitiesView.determiningLocation' => 'Determinando a localização atual…\nAguardando o sinal de GPS para encontrar referências próximas',
			'activitiesView.locationUnavailableTitle' => 'Dados de localização indisponíveis',
			'activitiesView.locationDeniedTitle' => 'Permissão de localização negada',
			'activitiesView.locationBlockedTitle' => 'Permissão de localização bloqueada',
			'activitiesView.noNearbyReason' => 'Não é possível determinar referências próximas',
			'activitiesView.locationManualHint' => ({required Object icon}) => 'Toque em ${icon} para inserir sua localização manualmente,\nou simplesmente pesquise referências pelo nome',
			'activitiesView.locationGrantAction' => 'Permitir acesso à localização',
			'activitiesView.locationSettingsAction' => 'Abrir Configurações',
			'activitiesView.locationSettingsUnavailable' => 'Permita o acesso à localização nas configurações do sistema',
			'activitiesView.locationGrantRefused' => 'Ainda sem localização — o sistema negou novamente',
			'activitiesView.searchUnavailableTitle' => 'Pesquisa de atividades indisponível',
			'activitiesView.searchUnavailableReason' => 'Uma extensão de atividade não conseguiu responder à pesquisa. Tente novamente em instantes.',
			'activitiesView.emptySheet' => 'Use sugestões e pesquisa abaixo para adicionar uma',
			'activitiesView.exports' => 'Exportações',
			'activitiesView.exportLogs' => 'Exportar Logs',
			'activitiesView.tools' => 'Ferramentas',
			'activitiesView.toolsTitle' => 'Ferramentas da Operação',
			'activitiesView.operationDetails' => 'Detalhes da Operação',
			'activitiesView.share' => 'Compartilhar',
			'activitiesView.shareOperation' => 'Compartilhar Operação…',
			'activitiesView.sharingOperation' => 'Compartilhando…',
			'activitiesView.sharedOperation' => 'Operação Compartilhada',
			'activitiesView.operatorTitle' => 'Operador',
			'activitiesView.joinCode' => 'Código de Entrada',
			'activitiesView.joinCodeHint' => 'Outras pessoas podem entrar nesta operação usando este código',
			'activitiesView.joinCodeNotSynced' => 'Ainda não sincronizado',
			'activitiesView.joinCodeWaiting' => 'O código chega assim que este dispositivo sincronizar.',
			'activitiesView.newJoinCode' => 'Novo Código',
			'activitiesView.copyJoinCode' => 'Copiar código',
			'activitiesView.copiedJoinCode' => 'Código de entrada copiado',
			'activitiesView.sharingAutoAdmit' => 'Aceitar todas as novas solicitações como “visualizador”',
			'activitiesView.sharingAutoAdmitOn' => 'Qualquer pessoa com o código de entrada é adicionada como “visualizador”, sem perguntar',
			'activitiesView.sharingAutoAdmitOff' => 'Cada membro precisa ser aprovado manualmente',
			'activitiesView.shareFailed' => 'Não foi possível compartilhar esta operação',
			'activitiesView.sharingRequests' => 'Solicitações',
			'activitiesView.sharingMembers' => 'Membros',
			'activitiesView.sharingRemoved' => 'Removidos',
			'activitiesView.sharingDevice' => ({required Object id}) => 'Dispositivo #${id}',
			'activitiesView.sharingDeviceNamed' => ({required Object id, required Object name}) => 'Dispositivo #${id} - ${name}',
			'activitiesView.sharingViewer' => 'Visualizador',
			'activitiesView.sharingLogger' => 'Registrador',
			'activitiesView.sharingEditor' => 'Editor',
			'activitiesView.sharingManager' => 'Gerente',
			'activitiesView.sharingDecline' => 'Recusar',
			'activitiesView.sharingRemove' => 'Remover',
			'activitiesView.sharingLetBackIn' => 'Readmitir',
			'activitiesView.sharingRefusedTitle' => 'Membro não alterado',
			'activitiesView.sharingRefusedText' => 'Outra decisão sobre este membro chegou primeiro.',
			'activitiesView.archive' => 'Arquivar',
			'activitiesView.deleteOperation' => 'Excluir Operação',
			'activitiesView.undeleteOperation' => 'Restaurar Operação',
			'activitiesView.alreadySelected' => 'Já selecionada',
			'activitiesView.selected' => 'Selecionada',
			'activitiesView.pickPosition' => ({required Object index, required Object count}) => '${index} de ${count}',
			'activitiesView.previousPick' => 'Correspondência anterior',
			'activitiesView.nextPick' => 'Próxima correspondência',
			'activitiesView.retiredReference' => 'Desativada',
			'activitiesView.enableExtension' => ({required Object name}) => 'Habilitar ${name}',
			'activitiesView.enableExtensionHint' => 'Esta extensão corresponde à sua pesquisa, mas não está habilitada no momento',
			'activitiesView.enableExtensionForRefHint' => 'Esta extensão cuida de uma das referências desta operação, mas não está habilitada no momento',
			'activitiesView.extensionNotRunning' => ({required Object name}) => '${name} não está em execução',
			'activitiesView.extensionNotRunningHint' => 'Esta extensão foi desabilitada, abra as Configurações de Extensões para mais informações',
			'activitiesView.installExtension' => ({required Object name}) => 'Instalar ${name}',
			'activitiesView.installExtensionHint' => 'Esta extensão corresponde à sua pesquisa, mas não está instalada',
			'activitiesView.onlyCatalogMatches' => 'Nenhuma correspondência\nAlgumas extensões do catálogo podem ter resultados.\nInstale-as em Tipos de Atividade abaixo.',
			'activitiesView.setupUnavailable' => 'Não foi possível carregar a configuração desta atividade — tente novamente em Gerenciar',
			'activitiesView.controlsUnavailableTitle' => 'Controles da atividade indisponíveis',
			'activitiesView.controlsUnavailableReason' => 'Suas referências estão seguras, mas não é possível editá-las no momento.',
			'activitiesView.controlsUnavailableRetry' => 'Tentar novamente',
			'activitiesView.onlyDisabledMatches' => 'Nenhuma correspondência\nAlgumas extensões disponíveis podem ter resultados.\nHabilite-as em Tipos de Atividade abaixo.',
			'activitiesView.onlyNotRunningMatches' => 'Nenhuma correspondência\nAlgumas extensões que podem ter resultados não estão em execução.\nVeja Tipos de Atividade abaixo.',
			'activitiesView.mapToggle' => 'Mapa',
			'activitiesView.searchToggle' => 'Pesquisa',
			'activitiesView.addToOperation' => 'Adicionar à Operação',
			'activitiesView.addToOperationShort' => 'Adicionar à Op.',
			'activitiesView.mapEmptyState' => 'Nenhum resultado para mostrar no mapa',
			'activitiesView.mapEmptyStateHint' => 'Volte para a lista, ou pesquise outra coisa',
			'activitiesView.integrations' => 'Integrações',
			'loggingControls.timeUtc' => 'Hora (UTC)',
			'loggingControls.timeInvalid' => 'Hora inválida: digite como 0802 ou 08:02',
			'loggingControls.dateInvalid' => 'Data inválida: digite como 2026-12-12 ou 20261212',
			'loggingControls.date' => 'Data',
			'loggingControls.now' => 'Agora',
			'loggingControls.manualTimeSettings' => 'Hora Manual',
			'loggingControls.manualTimeIncrement' => 'Incremento por QSO',
			'loggingControls.manualTimeIncrementNone' => 'Nenhum',
			'loggingControls.manualTimeIncrementMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} minuto', other: '${count} minutos', ), 
			'loggingControls.frequency' => 'Frequência',
			'loggingControls.mode' => 'Modo',
			'loggingControls.theirCall' => 'Indicativo deles',
			'loggingControls.noteField' => 'Nota',
			'loggingControls.todoField' => 'Tarefa',
			'loggingControls.sent' => 'Enviado',
			'loggingControls.rcvd' => 'Recebido',
			'loggingControls.more' => 'Mais',
			'loggingControls.revert' => 'Reverter',
			'loggingControls.undoDelete' => 'Desfazer exclusão',
			'loggingControls.restore' => 'Restaurar',
			'loggingControls.wipe' => 'Apagar',
			'loggingControls.undo' => 'Desfazer',
			'loggingControls.pendingDeleteTapWarning' => 'Toque na lixeira mais uma vez para excluir este QSO',
			'loggingControls.pendingDeleteClickWarning' => 'Clique na lixeira mais uma vez para excluir este QSO',
			'loggingControls.deletedQsoWarning' => 'QSO Excluído',
			'loggingControls.pendingDeleteEventTapWarning' => ({required Object kind}) => 'Toque na lixeira mais uma vez para excluir: ${kind}',
			'loggingControls.pendingDeleteEventClickWarning' => ({required Object kind}) => 'Clique na lixeira mais uma vez para excluir: ${kind}',
			'loggingControls.deletedEventWarning' => ({required Object kind}) => 'Excluído: ${kind}',
			'loggingControls.timeControl' => 'Hora',
			'loggingControls.radioControl' => 'Rádio',
			'loggingControls.powerControl' => 'Potência',
			'loggingControls.notesControl' => 'Notas',
			'loggingControls.operatorControl' => 'Operador',
			'loggingControls.operatorField' => 'Operador',
			'loggingControls.stationCallsOnAir' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} indicativo', other: '${count} indicativos', ), 
			'loggingControls.editStationCalls' => 'Editar lista',
			'loggingControls.stationCallsTitle' => 'Indicativos da Estação',
			'loggingControls.stationCallsHint' => 'Os indicativos adicionados aqui valem a partir do próximo contato. Um indicativo removido aqui mantém os contatos já registrados com ele.',
			'loggingControls.stationCallsAdd' => 'Adicionar um indicativo',
			'loggingControls.stationCallsAddButton' => 'Adicionar',
			'loggingControls.stationCallsRemove' => ({required Object call}) => 'Remover ${call}',
			'loggingControls.stationSaveFailed' => ({required Object error}) => 'Não foi possível mudar o operador ou os indicativos da estação: ${error}',
			'loggingControls.power' => 'Potência',
			'loggingControls.powerUnit' => 'W',
			'loggingControls.controlSettings' => 'Controles de Registro',
			'loggingControls.spottingControl' => 'Spotting',
			'loggingControls.spottingSelfControl' => 'Auto-spot',
			'loggingControls.spotSelfAt' => ({required Object freq}) => 'Auto-spot em ${freq}',
			'loggingControls.spotOtherAt' => ({required Object call, required Object freq}) => 'Spot ${call} em ${freq}',
			'loggingControls.spotTooLate' => ({required Object call}) => 'Tarde demais para spotar ${call}',
			'loggingControls.spotNoFreq' => 'Primeiro, defina uma frequência para spotar',
			'loggingControls.selfSpotDisabled' => 'Auto-spot desabilitado',
			'loggingControls.spotComment' => 'Comentário',
			'loggingControls.spottingAutoControl' => 'Auto-re-spot',
			'loggingControls.spotAutoEvery' => ({required Object minutes}) => 'Re-spot a cada ${minutes} min',
			'loggingControls.spotAutoNext' => ({required Object time}) => 'Auto em ${time}. Parar?',
			'loggingControls.spotAutoInMinutes' => ({required Object minutes}) => 'Auto em ${minutes}m',
			'loggingControls.spotAutoInSeconds' => ({required Object seconds}) => 'Auto em ${seconds}s',
			'loggingControls.spotAutoInCount' => ({required Object seconds}) => 'Auto em ${seconds}',
			'loggingControls.spotAutoNotStarted' => 'Auto-re-spot não iniciado: o spot não foi enviado',
			'loggingControls.spotAutoMoved' => 'Auto-re-spot não iniciado: a frequência mudou durante o envio do spot',
			'loggingControls.spotAutoStopped' => 'Auto-re-spot parado',
			'loggingControls.spotAutoLeftFreq' => 'Auto-re-spot parado: a frequência mudou',
			'loggingControls.spotAutoNoFreq' => 'Auto-re-spot parado: o rádio não informa a frequência',
			'loggingControls.spotBusy' => 'Outro spot ainda está sendo enviado',
			'loggingControls.bandOrFreqRequired' => 'Defina uma frequência ou banda antes de registrar',
			'loggingControls.modeRequired' => 'Escolha um modo antes de registrar',
			'loggingControls.localSpotNeedsFrequency' => 'Um spot local precisa de uma frequência',
			'loggingControls.localSpotNeedsLiveTime' => 'Spots locais só são criados com a hora em tempo real',
			'loggingControls.localSpotsOff' => 'Os spots locais estão desligados em Configurações › Spotting',
			'loggingControls.incompleteExchange' => ({required Object fields}) => 'Preencha ${fields}, ou coloque um ? onde você não copiou',
			'loggingControls.incompleteExchangeShift' => ({required Object fields}) => 'Preencha ${fields}, ou coloque um ? onde você não copiou. Shift+Enter registra como está',
			'loggingControls.missingBand' => 'Sem Banda',
			'loggingControls.missingMode' => 'Sem Modo',
			'loggingControls.saveFailed' => ({required Object error}) => 'Não foi possível salvar: ${error}',
			'loggingControls.deleteFailed' => ({required Object error}) => 'Não foi possível excluir: ${error}',
			'loggingControls.slideNotLogged' => ({required Object call, required Object reason}) => '${call} não registrado. ${reason}',
			'loggingControls.slideNotLoggedPlain' => ({required Object call}) => '${call} não registrado',
			'loggingControls.slideNoCall' => 'Spot não registrado: ele não tem indicativo',
			'loggingControls.slideEditOpen' => 'Um contato está aberto para edição',
			'loggingControls.slideEntryInProgress' => 'O painel de registro tem uma entrada em andamento',
			'loggingControls.info.noQsos' => 'Nenhum QSO ainda… vamos para o ar!',
			'loggingControls.info.qsoCountOne' => '1 QSO',
			'loggingControls.info.qsoCountOther' => ({required Object count}) => '${count} QSOs',
			'loggingControls.info.qsosInTime' => ({required Object count, required Object time}) => '${count} em ${time}',
			'loggingControls.info.ratePerHour' => ({required Object rate}) => '${rate} QSO/h',
			'loggingControls.info.rateWithSplit' => ({required Object rate, required Object paused, required Object active}) => '${rate} (${paused} em pausa, ${active} em atividade)',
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
			'loggingControls.info.noticeDupe' => 'Dupe!',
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
			'loggingControls.info.noticeInvalidCategory' => 'Contato Não Válido',
			'loggingControls.info.noticeOverTime' => 'Tempo Esgotado',
			'loggingControls.info.noticeWorkedBefore' => 'Já Trabalhado',
			'loggingControls.info.noticeNewPark' => 'Novo Parque',
			'loggingControls.info.noticeNewSection' => 'Nova Seção',
			'loggingControls.info.noticeBonusStation' => 'Estação Bônus!',
			'loggingControls.info.noticeMissingExchange' => 'Sem Reporte',
			'loggingControls.info.noticeInvalidExchange' => 'Reporte Inválido',
			'loggingControls.info.noticeUnknownEvent' => 'Evento Desconhecido',
			'loggingControls.info.noticeIncompleteCall' => 'Indicativo Incompleto — Não Pontuado',
			'loggingControls.info.noticeOurGrid' => 'Defina Nosso Grid',
			'loggingControls.info.noticeRareCounty' => 'Condado Raro!',
			'loggingControls.info.noticeOurLocation' => 'Defina Nosso Condado',
			'loggingControls.info.noticeShortGrid' => 'Grid Muito Curto',
			'formChrome.untitled' => '(sem título)',
			'formChrome.showMore' => 'Mostrar mais',
			'formChrome.showAll' => 'Mostrar tudo',
			'formChrome.showFewer' => 'Mostrar menos',
			'formChrome.defaults' => 'Padrões',
			'formChrome.search' => 'Pesquisar',
			'formChrome.clear' => 'Apagar',
			'formChrome.openPage' => 'Abrir página',
			'formChrome.connected' => 'Conectado',
			'formChrome.notConnected' => 'Não Conectado',
			'formChrome.manage' => 'Gerenciar',
			'formChrome.connect' => 'Conectar',
			'formChrome.formTitle' => 'Formulário',
			'formChrome.addItem' => ({required Object label}) => 'Adicionar ${label}',
			'formChrome.editItem' => ({required Object label}) => 'Editar ${label}',
			'formChrome.multiselectStatus' => ({required Object shown, required Object total, required Object selected}) => 'Mostrando ${shown} de ${total} (${selected} selecionados)',
			'formChrome.validationError' => ({required Object error}) => 'Erro de validação: ${error}',
			'formChrome.transformationError' => ({required Object error}) => 'Erro de transformação: ${error}',
			'formChrome.notANumber' => 'Não é um número',
			'formChrome.actionError' => ({required Object error}) => 'Erro: ${error}',
			'formChrome.removeItem' => 'Excluir',
			'formChrome.deleteItemTitle' => ({required Object name}) => 'Excluir ${name}?',
			'formChrome.storageUnavailable' => 'Logins indisponíveis',
			'formChrome.notSaved' => 'Não salvo: não foi possível gravar esta alteração',
			'qsoEditForm.title' => 'Editar QSO',
			'qsoEditForm.operatorCall' => 'Operador',
			'qsoEditForm.position' => 'Posição',
			'qsoEditForm.ourGrid' => 'Nosso grid',
			'qsoEditForm.theirName' => 'Nome',
			'qsoEditForm.theirGrid' => 'Grid',
			'qsoEditForm.theirState' => 'Estado',
			'qsoEditForm.band' => 'Banda',
			'qsoEditForm.notes' => 'Notas',
			'qsoEditForm.sectionQso' => 'QSO',
			'qsoEditForm.sectionTheir' => 'Informações deles',
			'qsoEditForm.sectionOur' => 'Nossas informações',
			'qsoEditForm.sectionNotes' => 'Notas',
			'qsoEditForm.theirCity' => 'Cidade',
			'qsoEditForm.theirCounty' => 'Condado',
			'qsoEditForm.theirEntity' => 'Entidade',
			'qsoEditForm.theirCqZone' => 'Zona CQ',
			'qsoEditForm.theirItuZone' => 'Zona ITU',
			'qsoEditForm.theirArrlSection' => 'Seção ARRL',
			'qsoEditForm.theirLat' => 'Latitude',
			'qsoEditForm.theirLon' => 'Longitude',
			'qsoEditForm.theirPower' => 'Potência deles',
			'qsoList.empty' => 'Nenhum QSO ainda — trabalhe alguém!',
			'qsoList.bandOrModeWarning' => 'Por favor, verifique se a banda e o modo estão corretos',
			'qsoList.today' => 'Hoje',
			'qsoList.yesterday' => 'Ontem',
			'qsoList.tomorrow' => 'Amanhã',
			'qsoList.find.menuItem' => ({required Object shortcut}) => 'Localizar no Log (${shortcut})',
			'qsoList.find.menuItemNoShortcut' => 'Localizar no Log',
			'qsoList.find.hint' => 'Número do QSO ou indicativo',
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
			'fyi.spottedBy' => ({required Object spotter}) => 'Spotado por ${spotter}',
			'fyi.spottedByOn' => ({required Object spotter, required Object freq}) => 'Spotado por ${spotter} em ${freq}',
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
			'callInfo.andMore' => ({required Object count}) => '… e ${count} mais',
			'callInfo.withCall' => ({required Object call}) => 'com ${call}',
			'callInfo.fromOperation' => ({required Object where}) => 'de ${where}',
			'callInfo.history.last7days' => ({required Object n}) => '${n} nos últimos 7 dias',
			'callInfo.history.today' => ({required Object n}) => '${n} hoje',
			'callInfo.history.qsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} QSO', other: '${n} QSOs', ), 
			'settings.title' => 'Configurações',
			'settings.language' => 'Idioma',
			'settings.languageSystem' => ({required Object language}) => 'Seguir as configurações do sistema (${language})',
			'settings.theme.title' => 'Modo do Tema',
			'settings.theme.system' => 'Seguir as configurações do sistema',
			'settings.theme.light' => 'Claro',
			'settings.theme.dark' => 'Escuro',
			'settings.themeDescription.system' => 'Seguindo as configurações do sistema',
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
			'settings.keepDeviceAwake.title' => 'Manter Dispositivo Ativo',
			'settings.keepDeviceAwake.descriptionOn' => 'Mantendo o dispositivo ativo enquanto você está na visualização de registro ou há uma sincronização em andamento',
			'settings.keepDeviceAwake.descriptionOff' => 'Entrando em repouso normalmente',
			'settings.layoutDensity' => 'Densidade do Layout',
			'settings.layoutDensityOpts.auto' => 'Automática',
			'settings.layoutDensityOpts.densest' => 'Mais densa',
			'settings.layoutDensityOpts.dense' => 'Densa',
			'settings.layoutDensityOpts.normal' => 'Normal',
			'settings.layoutDensityOpts.sparse' => 'Espaçada',
			'settings.layoutDensityOpts.sparsest' => 'Mais espaçada',
			'settings.layoutDensityClamped' => ({required Object effective}) => 'a janela é baixa demais, usando ${effective}',
			'settings.layoutDensityAtLimit' => 'no limite',
			'settings.distanceUnits' => 'Unidades de Distância',
			'settings.distanceUnitsOpts.kilometers' => 'Quilômetros',
			'settings.distanceUnitsOpts.miles' => 'Milhas',
			'settings.userInterface' => 'Interface do Usuário',
			'settings.logging.title' => 'Registro',
			'settings.logging.leftieMode.title' => 'Modo Canhoto',
			'settings.logging.leftieMode.descriptionOn' => 'Usando o layout para canhotos',
			'settings.logging.leftieMode.descriptionOff' => 'Usando o layout para destros',
			'settings.logging.countryFlags.title' => 'Bandeiras de Países',
			'settings.logging.countryFlags.dx' => 'Mostrar apenas para contatos DX',
			'settings.logging.countryFlags.all' => 'Mostrar bandeiras para todos os contatos',
			'settings.logging.countryFlags.none' => 'Não mostrar nenhuma bandeira',
			'settings.logging.countryFlagsDescription.dx' => 'Mostrando bandeiras apenas para contatos DX',
			'settings.logging.countryFlagsDescription.all' => 'Mostrando bandeiras para todos os contatos',
			'settings.logging.countryFlagsDescription.none' => 'Não mostrando nenhuma bandeira',
			'settings.logging.suggestDefaultOperator.title' => 'Sugerir Operador',
			'settings.logging.suggestDefaultOperator.descriptionOn' => 'Oferecendo seu indicativo como operador quando uma operação usa um indicativo de estação diferente',
			'settings.logging.suggestDefaultOperator.descriptionOff' => 'Deixando o operador em branco, a menos que você o preencha',
			'settings.logging.showBearing.title' => 'Mostrar Azimute',
			'settings.logging.showBearing.descriptionOn' => 'Mostrando azimute estimado para a estação',
			'settings.logging.showBearing.descriptionOff' => 'Não mostrando informações de azimute',
			'settings.logging.showReverseBearing.title' => 'Mostrar também azimute reverso',
			'settings.logging.showReverseBearing.descriptionOn' => 'Mostrando também o azimute a partir da estação, como "45° / 225°"',
			'settings.logging.showReverseBearing.descriptionOff' => 'Mostrando apenas o azimute para a estação',
			'settings.logging.swapLoggingFields.title' => 'Inverter campos de registro',
			'settings.logging.swapLoggingFields.oursFirst' => 'Os nossos primeiro',
			'settings.logging.swapLoggingFields.theirsFirst' => 'Os deles primeiro',
			'settings.logging.swapLoggingFields.byStyle' => 'Conforme Run / S&P',
			'settings.logging.swapLoggingFieldsDescription.oursFirst' => 'Sempre mostrando os nossos campos primeiro',
			'settings.logging.swapLoggingFieldsDescription.theirsFirst' => 'Sempre mostrando os campos deles primeiro',
			'settings.logging.swapLoggingFieldsDescription.byStyle' => 'Mostrando os campos deles primeiro ao operar em S&P',
			'settings.logging.trackOpStyle.title' => 'Acompanhar os estilos de operação Run / S&P',
			'settings.logging.trackOpStyle.never' => 'Nunca',
			'settings.logging.trackOpStyle.keyer' => 'Ao usar um keyer',
			'settings.logging.trackOpStyle.always' => 'Sempre',
			'settings.logging.trackOpStyleDescription.never' => 'Não acompanhando se você opera em Run ou em S&P',
			'settings.logging.trackOpStyleDescription.keyer' => 'Acompanhando a partir do momento em que você transmite uma mensagem pelo keyer, ou escolhe Run ou S&P por conta própria, em uma operação',
			'settings.logging.trackOpStyleDescription.always' => 'Acompanhando se você opera em Run ou em S&P, e registrando isso em cada contato',
			'settings.logging.alwaysShowStyle.title' => 'Sempre mostrar o indicador Run/S&P',
			'settings.logging.alwaysShowStyle.descriptionOn' => 'Mostrando em Run ou em S&P',
			'settings.logging.alwaysShowStyle.descriptionOff' => 'Mostrando apenas em Run',
			'settings.logging.autoAdvanceFields.title' => 'Avançar Campos Automaticamente',
			'settings.logging.autoAdvanceFields.description' => 'Avançar automaticamente quando o valor completo for inserido, apenas em alguns campos (marcados com *)',
			'settings.logging.defaultReport.title' => 'Reporte padrão — Fonia',
			'settings.logging.defaultReport.description' => 'Usado quando Enviado ou Recebido fica vazio em SSB, FM ou AM',
			'settings.logging.defaultReportCW.title' => 'Reporte padrão — CW e modos digitais',
			'settings.logging.defaultReportCW.description' => 'Usado quando Enviado ou Recebido fica vazio em CW, RTTY e outros modos digitais',
			'settings.logging.invalidReport' => ({required Object example}) => 'Reporte incompleto: informe um em dígitos, como ${example}',
			'settings.logging.defaultReportFT8.title' => 'Reporte padrão — FT8 e modos de sinais fracos',
			'settings.logging.defaultReportFT8.description' => 'Usado quando Enviado ou Recebido fica vazio em FT8, FT4, JS8, Q65 e nos modos JT',
			'settings.logging.numbersRow.title' => 'Linha de Números',
			'settings.logging.numbersRow.description' => 'Mostrar uma linha de teclas numéricas acima do teclado durante o registro',
			'settings.logging.numbersRowExtra.title' => 'Tecla de barra e ponto',
			'settings.logging.numbersRowExtra.description' => 'Adiciona uma tecla contextual: “/” para indicativos, “.” para números',
			'settings.logging.numbersRowVibrate.title' => 'Vibrar ao pressionar teclas',
			'settings.logging.numbersRowVibrate.description' => 'Resposta tátil quando você toca em uma tecla numérica',
			'settings.logging.bands' => 'Bandas Preferidas',
			'settings.logging.modes' => 'Modos Preferidos',
			'settings.catServer.title' => 'Servidor CAT',
			'settings.catServer.description' => 'Permite que outros apps (WSJT-X, programas de registro, etc.) controlem o rádio através do Ham2K Power Logger.',
			'settings.catServer.protocol' => 'Protocolo',
			'settings.catServer.protocolOpts.off' => 'Desabilitado',
			'settings.catServer.protocolOpts.rigctld' => 'Hamlib rigctld',
			'settings.catServer.protocolOpts.flrig' => 'flrig',
			'settings.catServer.protocolOpts.hrd' => 'Ham Radio Deluxe®',
			'settings.catServer.protocolOpts.n3fjp' => 'N3FJP',
			'settings.catServer.port' => 'Porta',
			'settings.catServer.openAccess' => 'Acesso aberto',
			'settings.catServer.openAccessOn' => 'Qualquer computador na rede local pode se conectar.',
			'settings.catServer.openAccessOff' => 'Apenas apps neste computador podem se conectar.',
			'settings.catServer.allowTransmit' => 'Permitir que apps transmitam',
			'settings.catServer.allowTransmitOn' => ({required Object minutes}) => 'Os apps podem acionar o PTT do rádio, por até ${minutes} minutos de cada vez.',
			'settings.catServer.allowTransmitOnNetwork' => ({required Object minutes}) => 'Apps em qualquer computador da rede local podem acionar o PTT do rádio, por até ${minutes} minutos de cada vez.',
			'settings.catServer.allowTransmitOff' => 'Os apps não podem acionar o PTT do rádio. Use VOX ou a configuração de PTT própria deles.',
			'settings.catServer.allowTransmitUnsupported' => 'O PTT do rádio do VFO Principal não pode ser acionado pelo Ham2K Power Logger, então os apps não podem transmitir por ele.',
			'settings.catServer.off' => 'Desligado.',
			'settings.catServer.starting' => ({required Object protocol}) => '${protocol}, iniciando…',
			'settings.catServer.listening' => ({required Object protocol, required Object port, required Object clients}) => '${protocol} na porta ${port}. Clientes conectados: ${clients}.',
			'settings.catServer.listeningNoRadio' => ({required Object protocol, required Object port}) => '${protocol} na porta ${port}, mas nenhum rádio do VFO Principal está conectado.',
			'settings.catServer.failed' => ({required Object protocol, required Object port, required Object error}) => '${protocol} não consegue escutar na porta ${port}: ${error}',
			'settings.catServer.portInUse' => ({required Object protocol, required Object port}) => '${protocol} não consegue escutar na porta ${port}: outro programa a está usando, muitas vezes o próprio ${protocol}. Feche esse programa ou escolha outra porta.',
			'settings.catServer.portDenied' => ({required Object protocol, required Object port}) => '${protocol} não consegue escutar na porta ${port}: este computador não permite. Escolha uma porta acima de 1024.',
			'settings.catServer.stopped' => ({required Object protocol, required Object port}) => '${protocol} parou de escutar na porta ${port}. Tentando novamente…',
			'settings.cluster.title' => 'Cluster DX',
			'settings.cluster.description' => 'O servidor em que as extensões postam e leem spots, com o login do operador.',
			'settings.cluster.connect' => 'Conectar ao cluster',
			'settings.cluster.connectOn' => 'As extensões se conectam ao cluster quando precisam',
			'settings.cluster.connectOff' => 'Nada se conecta ao cluster',
			'settings.cluster.nodeFilters' => 'Definir filtros no cluster',
			'settings.cluster.nodeFiltersOn' => 'As extensões restringem o que o cluster envia para você, inclusive para seus outros programas de cluster',
			'settings.cluster.nodeFiltersOff' => 'O cluster envia tudo o que os filtros dele para o seu indicativo deixam passar',
			'settings.cluster.console' => 'Mostrar Console',
			'settings.cluster.consoleDescription' => 'O que o cluster envia, e um lugar para digitar comandos',
			'settings.cluster.consoleTitle' => 'Console do Cluster',
			'settings.cluster.consoleConnect' => 'Conectar',
			'settings.cluster.consoleDisconnect' => 'Desconectar',
			'settings.cluster.consoleCommand' => 'Comando',
			'settings.cluster.consoleEmpty' => 'Nada ainda. Conecte, ou aguarde uma extensão usar o cluster.',
			'settings.cluster.consoleRetry' => ({required Object command}) => 'Enviando novamente: ${command}',
			'settings.cluster.consoleGaveUp' => ({required Object command, required Object reason}) => 'Não enviado: ${command} (${reason})',
			'settings.cluster.server' => 'Servidor do Cluster',
			'settings.cluster.selectServer' => 'Selecionar Servidor',
			'settings.cluster.serverOther' => 'Outro',
			'settings.cluster.serverOtherIncomplete' => ({required Object node}) => 'Nenhum host inserido ainda, então os spots vão para ${node}',
			'settings.cluster.customHost' => 'Servidor',
			_ => null,
		} ?? switch (path) {
			'settings.cluster.customPort' => 'Porta',
			'settings.cluster.password' => 'Senha',
			'settings.cluster.passwordDescription' => 'Só se necessário',
			'settings.cluster.passwordStored' => ({required Object node}) => 'Senha salva para ${node}',
			'settings.cluster.scrollback' => 'Linhas mantidas',
			'settings.cluster.scrollbackOpt' => ({required Object count}) => '${count} linhas',
			'settings.cluster.connection' => 'Conexão',
			'settings.cluster.statusIdle' => 'Não conectado. Conecta quando uma extensão precisa. Toque para testar.',
			'settings.cluster.statusConnecting' => ({required Object node}) => 'Conectando a ${node}…',
			'settings.cluster.statusConnected' => ({required Object node, required Object call}) => 'Conectado a ${node} como ${call}.',
			'settings.cluster.statusFailed' => ({required Object node, required Object reason}) => 'Não foi possível conectar a ${node}: ${reason}',
			'settings.cluster.statusUnsupported' => 'Não disponível na versão web.',
			'settings.cluster.statusOff' => 'Desligado. Ligue Conectar ao cluster para usá-lo.',
			'settings.cluster.errors.noCall' => 'nenhum indicativo do operador para fazer login',
			'settings.cluster.errors.connectFailed' => 'não foi possível acessar o nó',
			'settings.cluster.errors.needsPassword' => 'o nó pede uma senha, e nenhuma está salva',
			'settings.cluster.errors.loginFailed' => 'o nó não aceitou o login',
			'settings.cluster.errors.disconnected' => 'o nó encerrou a conexão',
			'settings.cluster.errors.timeout' => 'o nó não respondeu',
			'settings.cluster.errors.off' => 'Conectar ao cluster está desligado',
			'settings.spotting.title' => 'Spotting',
			'settings.spotting.respotInterval' => 'Auto-re-spot a cada',
			'settings.spotting.minutes' => ({required Object minutes}) => '${minutes} min',
			'settings.spotting.autoRespotByDefault' => 'Auto-re-spot por padrão',
			'settings.spotting.autoRespotByDefaultOn' => 'Habilitando o auto-re-spot depois que qualquer spot é postado',
			'settings.spotting.autoRespotByDefaultOff' => 'Exigindo ação do usuário para habilitar o auto-re-spot',
			'settings.spotting.pulseBeforeRespot' => 'Pulsar antes de cada auto-re-spot',
			'settings.spotting.pulseBeforeRespotOn' => ({required Object seconds}) => 'A etiqueta Spotting pulsa em azul durante os ${seconds} segundos antes de cada re-spot',
			'settings.spotting.pulseBeforeRespotOff' => 'Não pulsando antes de um auto-re-spot',
			'settings.spotting.localSpots' => 'Habilitar spots locais',
			'settings.spotting.localSpotsDescription' => 'Salve na lista de spots os indicativos que você escuta',
			'settings.spotting.destinations' => 'Destinos',
			'settings.spotting.destinationAll' => 'Todos os spots',
			'settings.spotting.destinationQrvQrt' => 'Apenas QRV e QRT',
			'settings.spotting.destinationExceptAuto' => 'Todos, exceto auto-re-spots',
			'settings.spotting.destinationNone' => 'Não enviar spots',
			'settings.radio.title' => 'Controle CAT',
			'settings.radio.loggingAndCat' => 'Registro e CAT',
			'settings.radio.tuningSection' => 'Sintonia',
			'settings.radio.keyerSection' => 'Keyer',
			'settings.radio.servicesSection' => 'Serviços',
			'settings.radio.stationConfigurationSection' => 'Configuração da Estação',
			'settings.radio.moreSettings' => 'Mais configurações da estação',
			'settings.radio.units.ms' => 'ms',
			'settings.radio.units.kHz' => 'kHz',
			'settings.radio.units.kHzPerSecond' => 'kHz/s',
			'settings.radio.units.hz' => 'Hz',
			'settings.radio.pttKey.title' => 'Controlar o PTT pelo Teclado',
			'settings.radio.pttKey.modes.off' => 'Não',
			'settings.radio.pttKey.modes.toggle' => 'Alternar',
			'settings.radio.pttKey.modes.hold' => 'Manter pressionado',
			'settings.radio.pttKey.descriptions.off' => 'O teclado não aciona o PTT do rádio.',
			'settings.radio.pttKey.descriptions.toggle' => 'Nos modos de Fonia, a tecla PTT aciona o PTT do rádio e pressioná-la de novo o solta. O PTT é solto sozinho depois de um minuto.',
			'settings.radio.pttKey.descriptions.hold' => 'Nos modos de Fonia, o rádio transmite enquanto a tecla PTT é mantida pressionada, por até um minuto.',
			'settings.radio.pttKey.key' => 'Tecla PTT',
			'settings.radio.pttKey.pill' => 'TX',
			'settings.radio.pttKey.transmitting' => 'Transmitindo',
			'settings.radio.smartVfoSnap.title' => 'Ajuste Inteligente do VFO',
			'settings.radio.smartVfoSnap.descriptionOn' => 'Arredondando a frequência para um passo razoável depois que você para de girar o dial. Apenas nos modos de voz.',
			'settings.radio.smartVfoSnap.descriptionOff' => 'Ficando exatamente onde você sintonizou.',
			'settings.radio.snapDebounce.title' => 'Ajuste Inteligente: Tempo de espera',
			'settings.radio.snapDebounce.description' => 'Quanto tempo o dial precisa ficar parado antes de a frequência ser arredondada. Mais curto parece imediato; mais longo dá margem para um movimento lento.',
			'settings.radio.snapLongMove.title' => 'Ajuste Inteligente: Movimento longo',
			'settings.radio.snapLongMove.description' => 'Mova pelo menos esta distância e a frequência é arredondada para um kHz inteiro, por mais devagar que você tenha terminado.',
			'settings.radio.snapMinMove.title' => 'Ajuste Inteligente: Menor movimento',
			'settings.radio.snapMinMove.description' => 'Mova menos que isto e a frequência não é arredondada, assim a sintonia fina não é alterada.',
			'settings.radio.snapMinSpeed.title' => 'Ajuste Inteligente: Movimento mais lento',
			'settings.radio.snapMinSpeed.description' => 'Gire o dial mais devagar que isto e a frequência não é arredondada, a menos que tenha sido um movimento longo.',
			'settings.radio.enterSends.pillOff' => 'ESM Desligado',
			'settings.radio.enterSends.pillRun' => 'ESM Run',
			'settings.radio.enterSends.pillSp' => 'ESM S&P',
			'settings.radio.enterSends.field' => 'Enter envia mensagens',
			'settings.radio.enterSends.off' => 'Desligado',
			'settings.radio.enterSends.run' => 'Run',
			'settings.radio.enterSends.sp' => 'S&P',
			'settings.radio.enterSends.semantics' => ({required Object state}) => 'Enter Envia Mensagens: ${state}. Toque para mudar.',
			'settings.radio.keyerSpeed.title' => 'Velocidade do keyer',
			'settings.radio.keyerSpeed.unit' => 'WPM',
			'settings.radio.keyerSpeed.pill' => ({required Object wpm}) => '${wpm} wpm',
			'settings.radio.cwMessages.title' => 'Mensagens do Keyer de CW',
			'settings.radio.cwMessages.notSupported' => 'O rádio atual não suporta manipulação de CW',
			'settings.radio.cwMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.cwMessages.messageTitle' => ({required Object n}) => 'Mensagem ${n}',
			'settings.radio.cwMessages.labelField' => 'Rótulo',
			'settings.radio.cwMessages.labelKey' => ({required Object n}) => 'Rótulo de F${n}',
			'settings.radio.cwMessages.details' => 'Detalhes',
			'settings.radio.cwMessages.empty' => '(vazia)',
			'settings.radio.cwMessages.sets' => 'Conjunto de Mensagens',
			'settings.radio.cwMessages.setDefault' => 'Padrão',
			'settings.radio.cwMessages.setPota' => 'POTA',
			'settings.radio.cwMessages.setEsm' => 'Mensagens ESM',
			'settings.radio.cwMessages.setSaved' => 'Minhas Mensagens',
			'settings.radio.cwMessages.setsTitle' => 'Conjuntos de Mensagens de CW',
			'settings.radio.cwMessages.manageSets' => 'Gerenciar Conjuntos de CW…',
			'settings.radio.cwMessages.fileLabel' => 'Conjunto de mensagens de CW do Ham2K',
			'settings.radio.cwMessages.fileStem' => 'Mensagens de CW',
			'settings.radio.cwMessages.repeat' => 'Repetir Mensagem 1',
			'settings.radio.cwMessages.repeatShort' => 'Repetir M1',
			'settings.radio.cwMessages.cooldown' => 'Pausa antes de repetir',
			'settings.radio.cwMessages.cooldownSeconds' => ({required Object n}) => '${n} segundos',
			'settings.radio.cwMessages.repeatWait' => 'Repetindo',
			'settings.radio.cwMessages.keyboard' => 'Digite para enviar',
			'settings.radio.cwMessages.keyboardField' => 'Digite para enviar',
			'settings.radio.cwMessages.help' => 'Ajuda',
			'settings.radio.cwMessages.helpTitle' => 'Escrevendo Mensagens de CW',
			'settings.radio.cwMessages.helpIntro' => 'As mensagens podem usar modelos com os seguintes valores:',
			'settings.radio.cwMessages.helpOpCall' => 'Seu indicativo',
			'settings.radio.cwMessages.helpQsoCall' => 'O indicativo deles — em uma pilha //, o indicativo que será registrado',
			'settings.radio.cwMessages.helpQsoFullCall' => 'O indicativo deles, se houver um indicativo válido; em branco para um parcial',
			'settings.radio.cwMessages.helpQsoPartial' => 'Um indicativo parcial; em branco se houver um indicativo completo válido',
			'settings.radio.cwMessages.helpQsoNextCall' => 'Em uma pilha //, o indicativo que será selecionado para registrar em seguida, se houver um indicativo completo válido',
			'settings.radio.cwMessages.helpQsoNextPartial' => 'Em uma pilha //, o próximo parcial depois de registrar o contato atual',
			'settings.radio.cwMessages.helpQsoName' => 'O primeiro nome deles, como digitado ou, na falta disso, o da consulta',
			'settings.radio.cwMessages.helpQsoState' => 'O estado deles, como digitado ou, na falta disso, o da consulta',
			'settings.radio.cwMessages.helpKeyerMsg' => 'A mensagem 1 como seria enviada, dentro de outra mensagem. Válido para as mensagens de 1 a 8',
			'settings.radio.cwMessages.helpQsoRst' => 'O reporte que você está enviando',
			'settings.radio.cwMessages.helpQsoSerial' => 'Seu número de série, em um concurso que envia um',
			'settings.radio.cwMessages.helpPad' => 'Completa com zeros até esse número de dígitos: 7 é enviado como 007',
			'settings.radio.cwMessages.helpCut' => 'Números abreviados, T para 0 e N para 9: 599 é enviado como 5NN',
			'settings.radio.cwMessages.helpCutDigits' => 'Escolhe os dígitos a abreviar, entre aspas — 0 é T, 1 é A, 5 é E, 9 é N',
			'settings.radio.cwMessages.helpFullExample' => 'Exemplo completo:',
			'settings.radio.cwMessages.helpExample' => 'Envia W1AW 5NN TT7',
			'settings.radio.cwMessages.helpEsmIntro' => 'Com Enter Envia Mensagens ligado, o Enter envia as mensagens pela tecla de função de cada uma, como faz o N1MM. O conjunto Mensagens ESM começa com estas:',
			'settings.radio.cwMessages.helpEsmCq' => 'Em Run, Enter com o campo de indicativo vazio chama CQ',
			'settings.radio.cwMessages.helpEsmExchange' => 'Seu reporte: depois do indicativo deles em Run, depois que eles respondem em S&P',
			'settings.radio.cwMessages.helpEsmThanks' => 'Agradecimento, depois que o contato foi registrado: qso é o contato como registrado, next é o próximo da fila',
			'settings.radio.cwMessages.helpEsmMyCall' => 'Em S&P, seu indicativo para a estação que você está respondendo',
			'settings.radio.cwMessages.helpEsmHisCall' => 'Em Run, o indicativo deles antes do seu reporte',
			'settings.radio.cwMessages.helpEsmAgain' => 'Pede de novo quando nada do reporte deles foi copiado',
			'settings.radio.cwMessages.helpEsmStackThanks' => 'F3 sugerido para pilhas //: agradece, depois chama a próxima estação da pilha e envia seu reporte, ou pede o retorno de um parcial (TU KR?); sem mais ninguém, apenas TU',
			'settings.radio.keyerControl.label' => 'Keyer',
			'settings.radio.keyerControl.cw' => 'WPM',
			'settings.radio.keyerControl.cwSpeed' => ({required Object wpm}) => '${wpm} WPM',
			'settings.radio.keyerControl.voice' => 'Voz',
			'settings.radio.voiceMessages.title' => 'Mensagens do Keyer de Fonia',
			'settings.radio.voiceMessages.notSupported' => 'O rádio atual não suporta mensagens de Fonia',
			'settings.radio.voiceMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.voiceMessages.message' => ({required Object n}) => 'Mensagem ${n}',
			'settings.radio.voiceMessages.messageTitle' => ({required Object n}) => 'Memória de voz ${n}',
			'settings.radio.voiceMessages.labelField' => 'Rótulo',
			'settings.radio.voiceMessages.labelKey' => ({required Object n}) => 'Rótulo da memória de voz ${n}',
			'settings.radio.voiceMessages.durationSeconds' => ({required Object n}) => '${n} s',
			'settings.radio.voiceMessages.emptyOnRadio' => 'Vazia',
			'settings.radio.voiceMessages.notMeasured' => 'Duração desconhecida',
			'settings.radio.voiceMessages.recordButton' => 'Gravar',
			'settings.radio.voiceMessages.stopButton' => 'Parar',
			'settings.radio.voiceMessages.repeat' => 'Repetir Mensagem 1',
			'settings.radio.voiceMessages.recordHelpTitle' => ({required Object model}) => 'Notas do ${model}:',
			'settings.radio.voiceMessages.namedOnDevice' => ({required Object device}) => 'Estas memórias estão no rádio de ${device}. Os nomes e as durações delas pertencem a esse dispositivo.',
			'settings.radio.voiceMessages.namedOnRadio' => 'Salvo no rádio, onde os outros clientes dele também o veem.',
			'settings.radio.voiceMessages.recordHelpYaesuDvs' => 'Aguarde o indicador [REC] no rádio, depois mantenha o botão PTT pressionado e grave sua mensagem. Termine pressionando o botão PARAR aqui no app antes de soltar o PTT, para evitar cliques indesejados.',
			'settings.radio.voiceMessages.recordHelpFt891' => 'Aguarde o indicador [REC] piscar pelo menos quatro vezes, depois mantenha o botão PTT pressionado e grave sua mensagem. Termine pressionando o botão PARAR aqui no app antes de soltar o PTT, para evitar cliques indesejados.',
			'settings.radio.voiceMessages.recordHelpK3' => 'Ajuste o ganho de MIC para 5 barras de ALC nos picos de voz. Toque em REC (nunca no PTT), depois em M1–M4, fale e toque em REC para parar. Mantenha REC pressionado para alternar entre os dois bancos do rádio.',
			'settings.radio.voiceMessages.pill' => 'Voz',
			'settings.radio.voiceMessages.play' => ({required Object n}) => 'Reproduzir memória ${n}',
			'settings.radio.voiceMessages.stop' => 'Parar',
			'settings.radio.voiceMessages.record' => ({required Object n}) => 'Gravar memória ${n}',
			'settings.radio.voiceMessages.stopRecording' => 'Parar gravação',
			'settings.radio.voiceMessages.playing' => 'Reproduzindo…',
			'settings.radio.voiceMessages.recording' => 'Gravando…',
			'settings.radio.voiceMessages.recordingMemory' => ({required Object label}) => 'Gravando ${label}',
			'settings.radio.voiceMessages.doubtful' => 'O rádio reproduziu? Ele informou logo em seguida que estava ocioso.',
			'settings.radio.voiceMessages.recordOnRadio' => 'Você precisa gravar as memórias no próprio rádio.',
			'settings.radio.voiceMessages.sets' => 'Conjunto de Mensagens',
			'settings.radio.voiceMessages.soundFilesSet' => 'Arquivos de som neste computador',
			'settings.radio.voiceMessages.openFileButton' => 'Abrir Arquivo',
			'settings.radio.voiceMessages.deleteSetConfirm' => ({required Object name}) => 'Excluir ${name} e suas gravações? Isso não pode ser desfeito.',
			'settings.radio.voiceMessages.setsTitle' => 'Conjuntos de Mensagens de Voz',
			'settings.radio.voiceMessages.manageSets' => 'Gerenciar Conjuntos de Voz…',
			'settings.radio.voiceMessages.fileLabel' => 'Conjunto de mensagens de voz do Ham2K',
			'settings.radio.voiceMessages.fileStem' => 'Mensagens de Voz',
			'settings.radio.voiceMessages.output' => 'Enviar áudio para',
			'settings.radio.voiceMessages.outputFor' => ({required Object radio}) => 'Enviar áudio do Rádio ${radio} para',
			'settings.radio.voiceMessages.input' => 'Gravar de',
			'settings.radio.voiceMessages.outputRadio' => 'Enviar ao rádio pela rede',
			'settings.radio.voiceMessages.inputDefault' => 'Padrão do sistema',
			'settings.radio.voiceMessages.pickDevice' => 'Escolha um dispositivo de som',
			'settings.radio.voiceMessages.deviceMissing' => ({required Object name}) => '${name} (não conectado)',
			'settings.radio.voiceMessages.lead' => 'Atraso ao acionar',
			'settings.radio.voiceMessages.tail' => 'Atraso ao soltar',
			'settings.radio.voiceMessages.millis' => ({required Object n}) => '${n} ms',
			'settings.radio.voiceMessages.listenButton' => 'Escutar',
			'settings.radio.voiceMessages.notRecorded' => 'Não gravada',
			'settings.radio.voiceMessages.unplayable' => 'Não é possível reproduzir este arquivo',
			'settings.radio.voiceMessages.problemNoOutput' => 'Escolha o dispositivo de som que alimenta o rádio antes de reproduzir uma mensagem.',
			'settings.radio.voiceMessages.problemOutputMissing' => 'O dispositivo de som que alimenta o rádio não está conectado.',
			'settings.radio.voiceMessages.problemInputMissing' => 'O dispositivo de gravação não está conectado.',
			'settings.radio.voiceMessages.problemDeviceFailed' => 'Não foi possível abrir o dispositivo de som.',
			'settings.radio.voiceMessages.problemNotRecorded' => 'Essa mensagem ainda não tem gravação.',
			'settings.radio.voiceMessages.problemRecordingSilent' => 'O dispositivo de gravação não captou nenhum som, então a mensagem ficou como estava. Verifique a entrada e se o app tem permissão para usar o microfone.',
			'settings.radio.voiceMessages.problemRadioAudioUnavailable' => 'O rádio não está aceitando áudio do app no momento. É necessária uma conexão de rede com o rádio.',
			'settings.radio.voiceMessages.problemSourceRefused' => 'O rádio não mudou o áudio de transmissão para o app, então a mensagem parou. Configure o rádio para transmitir o áudio do app.',
			'settings.radio.voiceMessages.problemCannotKey' => 'O PTT deste rádio não pode ser acionado por CAT, então o computador não consegue reproduzir mensagens nele.',
			'settings.radio.voiceMessages.problemUnplayable' => 'O arquivo dessa mensagem não é um arquivo de som que o app consiga reproduzir. Use um arquivo WAV, FLAC ou MP3, ou grave-a novamente.',
			'settings.radio.voiceMessages.problemRecordingFailed' => 'A gravação foi interrompida, então a mensagem ficou como estava. Verifique se o dispositivo de gravação ainda está conectado e se há espaço no disco.',
			'settings.radio.voiceMessages.problemFileFailed' => 'Não foi possível salvar a gravação no lugar da mensagem, então a mensagem ficou como estava.',
			'settings.radio.voiceMessages.problemWordsMissing' => ({required Object words}) => 'Essa mensagem precisa de palavras que você ainda não gravou: ${words}.',
			'settings.radio.voiceMessages.problemTemplateFailed' => ({required Object error}) => 'O modelo dessa mensagem tem um problema: ${error}',
			'settings.radio.voiceMessages.problemNoOperation' => 'Mensagens ditas com suas palavras são reproduzidas em uma operação ou em Caça, onde há um contato para quem dizê-las.',
			'settings.radio.voiceMessages.problemNothingSaid' => 'Essa mensagem não diz nada para este contato.',
			'settings.radio.voiceMessages.templateField' => 'Dizer com minhas palavras',
			'settings.radio.voiceMessages.templateHelp' => 'Deixe vazio para reproduzir a gravação. Caso contrário, a mensagem é dita com as palavras que você gravou, preenchidas para cada contato, usando estes valores:',
			'settings.radio.voiceMessages.help' => 'Ajuda',
			'settings.radio.voiceMessages.helpTitle' => 'Dizendo Mensagens com Suas Palavras',
			'settings.radio.voiceMessages.helpFullExample' => 'Uma mensagem inteira:',
			'settings.radio.voiceMessages.helpExample' => 'O indicativo deles, o reporte deles e sua gravação de “QSL?”',
			'settings.radio.voiceMessages.playOnRadio' => 'Reproduzir no Rádio',
			'settings.radio.voiceMessages.templateHelpCall' => 'Indicativo deles',
			'settings.radio.voiceMessages.templateHelpReport' => 'O reporte que você dá a eles',
			'settings.radio.voiceMessages.templateHelpMessage' => 'A gravação da mensagem 2, reproduzida como foi gravada',
			'settings.radio.voiceMessages.voiced' => 'Dita com suas palavras',
			'settings.radio.voiceMessages.willSay' => ({required Object words}) => 'Diz: ${words}',
			'settings.radio.voiceMessages.willSayMissing' => ({required Object words}) => 'Ainda não gravadas: ${words}',
			'settings.radio.voiceMessages.previewNoOperation' => 'Abra uma operação para ver o que será dito.',
			'settings.radio.voiceMessages.wordsDescription' => 'Use sua própria voz para indicativos, números e mais.',
			'settings.radio.voiceWords.title' => 'Gravações de Palavras',
			'settings.radio.voiceWords.callField' => 'Palavras para o operador',
			'settings.radio.voiceWords.intro' => 'Grave cada palavra ou número três vezes, emendadas rapidamente, do jeito que você fala em um indicativo. Frases mais longas são gravadas só uma vez. Grave outra leitura, até cinco, e as mensagens as misturam, para nunca soarem iguais duas vezes.',
			'settings.radio.voiceWords.recordAnother' => 'Gravar Outra',
			'settings.radio.voiceWords.reading' => ({required Object n}) => 'Gravação ${n}',
			'settings.radio.voiceWords.takeOpening' => ({required Object n}) => 'Repetição inicial ${n}',
			'settings.radio.voiceWords.takeMiddle' => ({required Object n}) => 'Repetição do meio ${n}',
			'settings.radio.voiceWords.takeClosing' => ({required Object n}) => 'Repetição final ${n}',
			'settings.radio.voiceWords.deleteReading' => 'Excluir gravação',
			'settings.radio.voiceWords.deleteReadingTitle' => ({required Object word}) => 'Excluir esta gravação de “${word}”?',
			'settings.radio.voiceWords.recordAll' => 'Gravar Tudo',
			'settings.radio.voiceWords.deleteAll' => 'Excluir Tudo',
			'settings.radio.voiceWords.deleteAllTitle' => ({required Object call}) => 'Excluir todas as gravações de ${call}?',
			'settings.radio.voiceWords.recordAllIntro' => 'Leia cada uma como você falaria no ar e depois pare. Cada palavra que você disse é reproduzida separadamente: aceite-a e siga para a próxima, ou grave-a de novo.',
			'settings.radio.voiceWords.recordAllSet' => ({required Object n, required Object missing, required Object total}) => 'Conjunto ${n}: ${missing} de ${total} ainda por gravar',
			'settings.radio.voiceWords.recordAllDone' => 'Todas as palavras têm as cinco gravações de cada repetição.',
			'settings.radio.voiceWords.reRecord' => 'Regravar (Backspace)',
			'settings.radio.voiceWords.acceptNext' => 'Próxima (Espaço)',
			'settings.radio.voiceWords.recordSpace' => 'Gravar (Espaço)',
			'settings.radio.voiceWords.stopSpace' => 'Parar (Espaço)',
			'settings.radio.voiceWords.skip' => 'Pular',
			'settings.radio.voiceWords.splitWordCount' => 'Não foi possível encontrar todas as palavras. Leia de novo, com um pouco mais de clareza.',
			'settings.radio.voiceWords.recordingOne' => ({required Object word}) => 'Diga “${word} ${word} ${word}” e depois pressione Parar.',
			'settings.radio.voiceWords.recordingOnce' => ({required Object words}) => 'Diga “${words}” e depois pressione Parar.',
			'settings.radio.voiceWords.notRecorded' => 'Não gravada',
			'settings.radio.voiceWords.addPhrase' => 'Adicionar Frase',
			'settings.radio.voiceWords.phraseField' => 'Frase, como você a escreve em uma mensagem',
			'settings.radio.voiceWords.deletePhrase' => 'Excluir frase',
			'settings.radio.voiceWords.tryField' => 'Experimente dizer',
			'settings.radio.voiceWords.pauseLetters' => 'Pausa entre letras',
			'settings.radio.voiceWords.pauseWords' => 'Pausa entre palavras',
			'settings.radio.voiceWords.pauseValue' => ({required Object ms}) => '${ms} ms',
			'settings.radio.voiceWords.speed' => 'Velocidade',
			'settings.radio.voiceWords.speedValue' => ({required Object speed}) => '${speed}×',
			'settings.radio.voiceWords.advancedSettings' => 'Configurações Avançadas',
			'settings.radio.voiceWords.splitSilent' => 'A gravação está em silêncio.',
			'settings.radio.voiceWords.splitNotThreeTakes' => 'Não foi possível encontrar três repetições. Diga a palavra três vezes, emendadas, e tente novamente.',
			'settings.radio.voiceWords.splitLineCount' => 'Não foi possível encontrar todas as palavras na leitura. Leia cada uma três vezes, respirando entre as palavras.',
			'settings.radio.voiceWords.splitLinesTooClose' => 'Não foi possível distinguir as palavras. Faça uma pausa mais longa para respirar entre as palavras.',
			'settings.radio.avoidZeroBeat.title' => 'Evitar Batimento Zero em Spots',
			'settings.radio.avoidZeroBeat.descriptionOn' => 'Com um rádio conectado, sintonizando alguns Hz fora de um spot de CW, para que nem todos que respondem chamem na mesma nota.',
			'settings.radio.avoidZeroBeat.descriptionOff' => 'Sintonizando exatamente na frequência do spot.',
			'settings.radio.zeroBeatRange.title' => 'Batimento Zero: Margem de desvio',
			'settings.radio.zeroBeatRange.description' => 'A que distância da frequência do spot parar, para qualquer lado. O desvio nunca fica perto de zero — isso seria batimento zero de novo.',
			'settings.help.title' => 'Ajuda e Recursos',
			'settings.help.description' => 'Comunidade e suporte',
			'settings.help.forums' => 'Fóruns Ham2K',
			'settings.help.forumsDescription' => 'Encontre ajuda, dê feedback, discuta ideias…',
			'settings.help.chat' => 'Chat Ham2K',
			'settings.help.chatDescription' => 'O servidor Discord para nossa comunidade online',
			'settings.help.youtube' => 'YouTube Ham2K',
			'settings.help.youtubeDescription' => 'Vídeos e transmissões ao vivo',
			'settings.help.instagram' => 'Instagram Ham2K',
			'settings.help.instagramDescription' => 'Porque você nunca pode ter fotos demais…',
			'settings.help.bluesky' => 'Ham2K BlueSky',
			'settings.help.blueskyDescription' => 'Siga-nos para novidades e atualizações',
			'settings.help.contact' => 'Contate-nos',
			'settings.help.contactDescription' => 'help@ham2k.com — mas tente os Fóruns ou Chat primeiro!',
			'settings.exports.title' => 'Exportações e Importações',
			'settings.exports.fileOptions' => 'Opções de Exportação de Arquivos',
			'settings.exports.services' => 'Serviços',
			'settings.exports.serviceAccount' => ({required Object account, required Object identity}) => '${account}: ${identity}',
			'settings.assistants.title' => 'Assistentes',
			'settings.assistants.on' => 'Observando enquanto uma operação está aberta',
			'settings.assistants.off' => 'Desligado',
			'settings.assistants.connectedApps' => 'Apps Conectados',
			'settings.assistants.connectedAppsHint' => 'Apps de agente neste computador, como Claude ou Gemini, podem se conectar ao Ham2K Power Logger pelo comando halo-mcp, com a sua aprovação.',
			'settings.assistants.setupCommand' => 'O comando halo-mcp',
			'settings.assistants.setupClaudeCode' => 'Adicionar ao Claude Code',
			'settings.assistants.setupOtherApps' => 'Adicionar a outro app de agente',
			'settings.assistants.setupOtherAppsDescription' => 'Copia a entrada mcpServers que o Claude Desktop, o Cursor, o Gemini CLI e outros leem',
			'settings.assistants.setupCopied' => 'Copiado para a área de transferência',
			'settings.assistants.setupNoCommand' => 'Esta build do Ham2K Power Logger não inclui o comando halo-mcp.',
			'settings.assistants.setupMoveApp' => 'O Ham2K Power Logger está em execução a partir de um local temporário. Mova-o para a pasta Aplicativos e abra-o de lá para configurar um app de agente.',
			'settings.assistants.connectedAppsPortInUse' => ({required Object port}) => 'Outro programa está usando a porta ${port}, ou o sistema a reserva, então os apps de agente não conseguem se conectar.',
			'settings.assistants.connectedAppsCannotListen' => ({required Object port}) => 'O Ham2K Power Logger não conseguiu escutar na porta ${port}, então os apps de agente não conseguem se conectar. Ele continua tentando.',
			'settings.assistants.appWatch' => 'Apenas observar',
			'settings.assistants.appChange' => 'Observar e fazer alterações',
			'settings.assistants.appRemove' => 'Remover',
			'settings.assistants.appConnected' => ({required Object access}) => '${access} · conectado agora',
			'settings.assistants.appLauncher' => ({required Object name, required Object launcher}) => '${name}, iniciado por ${launcher}',
			'settings.agentLink.title' => ({required Object name}) => 'Permitir ${name}?',
			'settings.agentLink.body' => ({required Object name}) => '${name} está pedindo para usar o Ham2K Power Logger.',
			'settings.agentLink.bodyLauncher' => ({required Object name, required Object launcher}) => '${name}, iniciado por ${launcher}, está pedindo para usar o Ham2K Power Logger.',
			'settings.agentLink.watch' => 'Observar',
			'settings.agentLink.watchDetail' => 'Ler suas operações e os QSOs delas, os spots, o rádio e seu equipamento, observar o que você faz enquanto registra e mostrar mensagens.',
			'settings.agentLink.change' => 'Fazer alterações',
			'settings.agentLink.changeDetail' => 'Preencher o QSO, marcar spots, controlar o rádio e o equipamento e mudar configurações e layouts.',
			'settings.agentLink.stoppedWaiting' => ({required Object name}) => '${name} parou de esperar. Se você permitir, ele entra na próxima vez que se conectar.',
			'settings.agentLink.warning' => 'Permita apenas um app que você mesmo iniciou. O nome é o que o próprio app informa, e você pode mudar ou remover o que ele pode fazer em Configurações, em Apps Conectados.',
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
			'settings.map.showCallsigns.description' => 'Cada contato é uma etiqueta com seu indicativo, na cor da sua banda',
			'settings.map.showGrayline.title' => 'Mostrar Grayline',
			'settings.map.showGrayline.description' => 'Escurece o lado noturno da Terra, com o crepúsculo em gradiente',
			'settings.map.movement.title' => 'Movimentos do Mapa',
			'settings.map.movement.zoomLine' => 'Zoom na linha do QSO atual',
			'settings.map.movement.zoomLocation' => 'Zoom na localização do QSO atual',
			'settings.map.movement.centerLine' => 'Centralizar na linha do QSO atual',
			'settings.map.movement.centerLocation' => 'Centralizar na localização do QSO atual',
			'settings.map.movement.none' => 'Não mudar a visualização do mapa',
			'settings.map.framing.title' => 'Enquadramento do Mapa',
			'settings.map.framing.allQsos' => 'Enquadrar para mostrar todos os QSOs',
			'settings.map.framing.country' => 'Enquadrar para caber nosso país',
			'settings.map.framing.continent' => 'Enquadrar para caber nosso continente',
			'settings.map.framing.world' => 'Enquadrar o mundo inteiro',
			'settings.map.framing.none' => 'Não mudar a visualização do mapa',
			'settings.map.styleOpts.automatic' => 'Automático',
			'settings.map.styleOpts.liberty' => 'Liberty',
			'settings.map.styleOpts.bright' => 'Bright',
			'settings.map.styleOpts.positron' => 'Positron',
			'settings.map.styleOpts.voyager' => 'Voyager',
			'settings.map.styleOpts.darkMatter' => 'Dark Matter',
			'settings.integrations.title' => 'Integrações',
			'settings.linkSenders.title' => 'Links de Outros Apps',
			'settings.linkSenders.unknownSender' => 'Quaisquer outros apps',
			'settings.linkSenders.allowed' => 'Permitido',
			'settings.linkSenders.denied' => 'Negado',
			'settings.linkSenders.remove' => 'Remover',
			'settings.privacy.title' => 'Privacidade',
			'settings.privacy.shareAppData.title' => 'Compartilhar dados de uso do app',
			'settings.privacy.shareAppData.descriptionOn' => 'Compartilhando dados de uso, configuração, falhas e desempenho para nos ajudar a melhorar o app',
			'settings.privacy.shareAppData.descriptionOff' => 'Mantendo privados os dados de uso do aplicativo.\nA equipe do Ham2K não poderá detectar falhas ou outros problemas.',
			'settings.privacy.shareOpData.title' => 'Compartilhar dados de operação',
			'settings.privacy.shareOpData.descriptionOn' => 'Compartilhando alguns dados de operação publicamente e com outros usuários',
			'settings.privacy.shareOpData.descriptionOff' => 'Mantendo os dados de operação privados',
			'settings.privacy.privacyPolicy' => 'Política de Privacidade',
			'settings.privacy.termsOfService' => 'Termos de Serviço',
			'settings.operatorCall' => 'Indicativo do Operador',
			'settings.sync.title' => 'Sincronização na Nuvem',
			'settings.sync.moreSettings' => 'Mais configurações de sincronização',
			'settings.sync.enable' => 'Habilitar Sincronização',
			'settings.sync.deviceKey' => 'Chave do Dispositivo',
			'settings.peers.title' => 'Outros Dispositivos',
			'settings.peers.enable' => 'Conectar a outros dispositivos',
			'settings.peers.enableDescription' => 'Permita compartilhar operações, registro, CAT e GPS com outros dispositivos pela rede local',
			'settings.peers.bleEnable' => 'Conectar por Bluetooth',
			'settings.peers.bleDescription' => 'Use o Bluetooth LE para conectar mesmo que não haja rede local',
			'settings.peers.thisDevice' => 'Este Dispositivo',
			'settings.peers.deviceName' => 'Nome',
			'settings.peers.deviceNameHint' => 'Como este dispositivo é visto pelos outros dispositivos',
			'settings.peers.pairedDevices' => 'Dispositivos Vinculados',
			'settings.peers.noPairedDevices' => 'Nenhum dispositivo vinculado ainda. Ligue isto em outro dispositivo nesta rede para vinculá-los.',
			'settings.peers.deviceListProblem' => ({required Object error}) => 'Não é possível ler seus dispositivos vinculados: ${error}',
			'settings.peers.nearby' => 'Próximos',
			'settings.peers.connected' => 'Conectado',
			'settings.peers.viaBluetooth' => 'via Bluetooth',
			'settings.peers.connecting' => 'Conectando…',
			'settings.peers.syncing' => 'Sincronizando…',
			'settings.peers.waitingForThem' => 'Aguardando o outro dispositivo',
			'settings.peers.notConnected' => 'Não conectado',
			'settings.peers.wantsToPair' => 'quer compartilhar esta operação',
			'settings.peers.allow' => 'Permitir',
			'settings.peers.link' => 'Vincular',
			'settings.peers.reject' => 'Rejeitar',
			'settings.peers.forget' => 'Esquecer',
			'settings.peers.forgetTitle' => ({required Object name}) => 'Esquecer ${name}?',
			'settings.peers.forgetBody' => 'Ele deixará de sincronizar com este dispositivo. Você pode permiti-lo novamente mais tarde, e os contatos já registrados são mantidos.',
			'settings.peers.pairTitle' => ({required Object name}) => 'Vincular com ${name}',
			'settings.peers.pairBody' => 'Este dispositivo está na sua rede local e quer se conectar.',
			'settings.peers.pairBodyBle' => 'Este dispositivo está próximo e quer se conectar por Bluetooth LE.',
			'settings.peers.pairIdLabel' => 'ID do Dispositivo',
			'settings.peers.pairWarning' => 'Vincule apenas dispositivos que você reconhece. Qualquer dispositivo nesta rede pode enviar uma solicitação.',
			'settings.peers.pairWarningBle' => 'Vincule apenas dispositivos que você reconhece. Qualquer dispositivo próximo pode enviar uma solicitação.',
			'settings.peers.problem' => ({required Object error}) => 'Não é possível acessar a rede local: ${error}',
			'settings.peers.bleProblem' => ({required Object error}) => 'Bluetooth: ${error}',
			'settings.peers.statusConnected' => ({required Object device}) => 'Conectado a ${device}',
			'settings.peers.statusLost' => ({required Object device}) => 'Conexão com ${device} perdida',
			'settings.peers.statusLeft' => ({required Object device}) => '${device} saiu',
			'settings.peers.contactsSkipped' => ({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '1 contato de ${device} não pôde ser salvo aqui. Ele foi ignorado para que o restante do log pudesse sincronizar.', other: '${formatted} contatos de ${device} não puderam ser salvos aqui. Eles foram ignorados para que o restante do log pudesse sincronizar.', ), 
			'settings.peers.statusPerma' => ({required Object connected, required Object linked}) => 'Outros Dispositivos: ${connected} de ${linked} conectados',
			'settings.peers.screenEnable' => 'Compartilhar telas e janelas',
			'settings.peers.screenDescription' => 'Permita que outros dispositivos mostrem telas ou janelas deste computador',
			'settings.peers.screenSources' => 'Telas e Janelas',
			'settings.peers.screenRefresh' => 'Atualizar a lista',
			'settings.peers.screenUnsupportedPlatform' => 'Este dispositivo não pode compartilhar a tela. O macOS pode; qualquer dispositivo pode mostrar uma tela compartilhada por outro.',
			'settings.peers.screenUnsupportedVersion' => 'Compartilhar uma tela requer o macOS 12.3 ou posterior. Este dispositivo ainda pode mostrar uma tela compartilhada por outro.',
			'settings.peers.screenNeedsPermission' => 'O macOS precisa da sua permissão para gravar a tela antes que este app possa compartilhar uma.',
			'settings.peers.screenGrantPermission' => 'Pedir permissão',
			'settings.peers.screenRelaunchAfterGranting' => 'Permita em Ajustes do Sistema, em Privacidade e Segurança → Gravação de Tela, depois encerre e reabra este app — o macOS só informa a mudança a um app na próxima vez que ele é aberto.',
			'settings.peers.screenProblem' => ({required Object error}) => 'Compartilhamento de tela: ${error}',
			'settings.peers.screenChooseTitle' => 'Escolher o que Compartilhar',
			'settings.peers.screenChooseButton' => 'Escolher o que compartilhar…',
			'settings.peers.screenTabScreens' => 'Telas',
			'settings.peers.screenTabApps' => 'Apps',
			'settings.peers.screenTabWindows' => 'Janelas',
			'settings.peers.screenTabEmpty' => 'Nada deste tipo foi encontrado.',
			'settings.peers.screenSharedSummaryNone' => 'Nada escolhido ainda.',
			'settings.peers.screenThisDevice' => 'Este dispositivo',
			'settings.peers.screenSharedTo' => ({required Object devices}) => 'Mostrado em ${devices}',
			'settings.peers.screenSharedToNobody' => 'Não está sendo mostrado',
			'settings.peers.screenStopSharing' => ({required Object name}) => 'Parar de compartilhar ${name}',
			'settings.developerMode' => 'Modo Desenvolvedor',
			'settings.supporter.isSupporter' => ({required Object call}) => '${call} é um Apoiador do Ham2K',
			'settings.supporter.couldBeSupporter' => ({required Object call}) => '${call} poderia ser um Apoiador do Ham2K',
			'settings.supporter.contribute' => 'Contribuir',
			'settings.supporter.badge' => ({required Object year}) => 'Selo de Apoiador ${year}',
			'settings.syncPanel.subscription' => 'Assinatura',
			'settings.syncPanel.subscribe' => 'Assine',
			'settings.syncPanel.subscribeDescription' => 'O plano gratuito sincroniza seus últimos 7 dias entre dois dispositivos, com velocidade limitada. Uma assinatura sincroniza todas as suas operações entre todos os seus dispositivos, em velocidade máxima.',
			'settings.syncPanel.subscribed' => 'Assinante',
			'settings.syncPanel.subscribedDescription' => 'Obrigado por assinar! Tudo é sincronizado em velocidade máxima entre todos os seus dispositivos. Toque para gerenciar.',
			'settings.syncPanel.purchasePending' => 'Conclua a compra no seu navegador. Ela aparecerá aqui quando estiver concluída.',
			'settings.syncPanel.subscriptionRefused' => ({required Object error}) => 'O servidor de sincronização não aceitou a assinatura: ${error}',
			'settings.syncPanel.purchaseUnavailable' => 'As compras vão para a sua conta de sincronização, e não foi possível acessá-la. Tente novamente quando estiver online.',
			'settings.syncPanel.manageUnavailable' => 'Não é possível abrir a página de gerenciamento da sua assinatura agora. Uma assinatura comprada em um celular é gerenciada na loja de apps desse celular.',
			'settings.syncPanel.configuration' => 'Configuração de Sincronização',
			'settings.syncPanel.enableTitle' => 'Sincronizar com o Ham2K Log Filer',
			'settings.syncPanel.enabledDescription' => 'Fazendo backup e sincronizando seu log entre dispositivos',
			'settings.syncPanel.disabledDescription' => 'Desligado — ficando apenas neste dispositivo',
			'settings.syncPanel.syncing' => 'Sincronizando',
			'settings.syncPanel.account' => 'Conta',
			'settings.syncPanel.refresh' => 'Atualizar',
			'settings.syncPanel.switchAccounts' => 'Mudar de Conta',
			'settings.syncPanel.switchAccountsDescription' => 'Vincule este dispositivo a outra conta com um código QR ou email',
			'settings.syncPanel.connectionRequests' => 'Solicitações de Conexão',
			'settings.syncPanel.connectionRequestsDescription' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Um dispositivo está aguardando para entrar nesta conta', other: '${n} dispositivos estão aguardando para entrar nesta conta', ), 
			'settings.syncPanel.accountEmailTitle' => 'Email da conta',
			'settings.syncPanel.accountEmailSent' => ({required Object email}) => 'Confirmação enviada para ${email}. Abra o link que está lá para concluir a alteração.',
			'settings.syncPanel.resendConfirmation' => 'Reenviar Email de Confirmação',
			'settings.syncPanel.resendConfirmationDescription' => ({required Object email}) => 'Aguardando ${email}',
			'settings.syncPanel.accountEmailResent' => ({required Object email}) => 'Enviado novamente para ${email}.',
			'settings.syncPanel.deviceLinked' => 'Esse dispositivo agora está vinculado a esta conta.',
			'settings.syncPanel.checking' => 'Verificando…',
			'settings.syncPanel.notLinked' => 'Ainda não vinculado',
			'settings.syncPanel.linkedAccount' => ({required Object account, required Object id}) => '${account} (#${id})',
			'settings.syncPanel.replaceDialogTitle' => 'Substituir dados locais?',
			'settings.syncPanel.countOperations' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} operação', other: '${n} operações', ), 
			'settings.syncPanel.countQsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} QSO', other: '${n} QSOs', ), 
			'settings.syncPanel.counts' => 'Dados Sincronizados',
			'settings.syncPanel.countsLocal' => ({required Object qsos, required Object operations}) => 'Este dispositivo: ${qsos} · ${operations}',
			'settings.syncPanel.countsPending' => ({required Object items}) => 'Aguardando envio: ${items}',
			'settings.syncPanel.countsServer' => ({required Object qsos, required Object operations}) => 'Servidor: ${qsos} · ${operations}',
			'settings.syncPanel.countsLocalChecking' => 'Este dispositivo: verificando…',
			'settings.syncPanel.countsServerChecking' => 'Servidor: verificando…',
			'settings.syncPanel.countsServerUnavailable' => 'Servidor: indisponível',
			'settings.syncPanel.replaceDialogBody' => ({required Object operations, required Object qsos}) => 'Isso faz backup de ${operations} e ${qsos} e os apaga deste dispositivo, depois baixa os dados da conta no lugar. O backup fica no banco de dados deste dispositivo.',
			'settings.syncPanel.replace' => 'Substituir',
			'settings.syncPanel.pendingBannerTitle' => 'Nova conta do Ham2K Log Filer detectada',
			'settings.syncPanel.pendingBannerBody' => 'Mantenha as operações e os QSOs existentes deste dispositivo e combine-os com os da conta, ou substitua-os pelos dados da conta (um backup fica neste dispositivo de qualquer forma).',
			'settings.syncPanel.combine' => 'Combinar',
			'settings.syncPanel.authIssueTitle' => 'A sincronização não consegue conectar',
			'settings.syncPanel.authIssueText' => 'O Ham2K Log Filer continua rejeitando este dispositivo. Verifique seu indicativo nas configurações de sincronização.',
			'settings.syncPanel.stuckTitle' => ({required Object time}) => 'Log sem backup desde ${time}',
			'settings.syncPanel.stuckText' => 'A sincronização continua falhando. O que você registrar fica neste dispositivo até ela funcionar.',
			'settings.syncPanel.openSettings' => 'Abrir configurações de sincronização',
			'settings.accounts.title' => 'Contas, Serviços e Fontes de Dados',
			'settings.accounts.none' => 'Nenhuma extensão ativa com contas',
			'settings.accounts.notConfigured' => 'Não configurado',
			'settings.accounts.connected' => 'Conectado',
			'settings.accounts.cancelLogin' => 'Cancelar login',
			'settings.accounts.openInBrowser' => 'Abrir no Navegador',
			'settings.accounts.loggedInAs' => ({required Object identity}) => 'Autenticado como ${identity}',
			'settings.accounts.pressSaveToKeep' => 'Pressione Salvar para manter esta conta conectada.',
			'settings.accounts.connectedTo' => ({required Object label}) => 'Conectado a ${label}',
			'settings.accounts.connect' => 'Conectar',
			'settings.accounts.signsInAt' => ({required Object host, required Object extension}) => 'Faz login em ${host}, para ${extension}',
			'settings.accounts.oauthClientRegisteredTo' => ({required Object owner, required Object extension}) => 'Este login está registrado para ${owner}, então ${extension} não pode usá-lo',
			'settings.accounts.oauthAnsweredByAnother' => ({required Object extension}) => 'Outro serviço respondeu ao login de ${extension}, então ele foi interrompido',
			'settings.accounts.disconnect' => 'Desconectar',
			'settings.accounts.connectedAs' => 'Conectado como',
			'settings.accounts.test' => 'Testar',
			'settings.accounts.chooseFile' => 'Escolher Arquivo…',
			'settings.accounts.removeFile' => 'Remover',
			'settings.accounts.noFileChosen' => 'Nenhum arquivo escolhido',
			'settings.accounts.fileChosen' => 'Arquivo escolhido',
			'settings.accounts.fileTooLarge' => ({required Object name, required Object size}) => '${name} é grande demais: esta conta aceita um arquivo de até ${size} KB',
			'settings.accounts.fileTooLargeBytes' => ({required Object name, required Object size}) => '${name} é grande demais: esta conta aceita um arquivo de até ${size} bytes',
			'settings.accounts.fileUnreadable' => ({required Object error}) => 'Não foi possível ler esse arquivo: ${error}',
			'settings.accounts.fileEmpty' => ({required Object name}) => '${name} está vazio',
			'settings.accounts.certificatePassword' => 'Senha deste arquivo de certificado',
			'settings.accounts.certificateWrongPassword' => ({required Object name}) => 'A senha não abre ${name}',
			'settings.accounts.certificateNoKey' => ({required Object name}) => '${name} não contém chave privada, então não pode assinar. Salve o certificado novamente, com a chave dele',
			'settings.accounts.certificateNotPkcs12' => ({required Object name}) => '${name} não é um arquivo de certificado (.p12)',
			'settings.accounts.certificateUnsupported' => ({required Object name}) => '${name} contém um certificado com o qual este app não consegue assinar',
			'settings.accounts.certificateNotOnDevice' => ({required Object name}) => 'Este dispositivo não tem nenhuma chave para ${name}. Escolha o arquivo novamente para assinar a partir daqui',
			'settings.accounts.saveFailed' => ({required Object error}) => 'Falha ao salvar: ${error}',
			'settings.accounts.loginFailed' => ({required Object error}) => 'Falha no login: ${error}',
			'settings.accounts.lookupFailed' => 'As contas não estão disponíveis agora — tente novamente em instantes',
			'settings.accounts.browserLoginTitle' => 'Conclua o login no seu navegador',
			'settings.accounts.relayLoginWaiting' => 'Aguardando você concluir o login — isso continuará automaticamente quando você terminar.',
			'settings.accounts.loginNoResponse' => 'O login ainda não respondeu a este dispositivo. Se você já concluiu no navegador, cancele e tente conectar novamente.',
			'settings.accounts.relayLoginNotOpened' => 'O Ham2K Power Logger não conseguiu abrir seu navegador automaticamente. Use o botão abaixo para abrir você mesmo a página de login.',
			'settings.accounts.relayLoginUnavailable' => 'Não foi possível acessar o servidor de sincronização necessário para concluir este login. Verifique sua conexão e tente novamente.',
			'settings.accounts.loginIncompleteResponse' => 'Essa tentativa de login não foi concluída corretamente. Por favor, tente conectar novamente.',
			'settings.accounts.tokenExchangeFailed' => ({required Object status}) => 'o serviço de login se recusou a trocar o código (HTTP ${status})',
			'settings.accounts.tokenExchangeFailedCode' => ({required Object status, required Object code}) => 'o serviço de login se recusou a trocar o código (HTTP ${status}: ${code})',
			'settings.accounts.tokenReplyUnreadable' => 'o serviço de login respondeu sem os tokens',
			'settings.accounts.noKeyringTitle' => 'Os logins de contas não podem ser salvos',
			_ => null,
		} ?? switch (path) {
			'settings.accounts.noKeyringText' => 'O Ham2K Power Logger não consegue acessar um serviço de chaveiro neste computador, então os logins de contas não podem ser armazenados nem lidos — conectar uma conta vai falhar até isso ser resolvido. Instale e inicie o **gnome-keyring**, o **KWallet** ou o **KeePassXC**, ou desbloqueie o chaveiro que você já tem, e depois reinicie. O registro, as exportações e os arquivos de dados não são afetados; a sincronização do log fica desligada enquanto isso durar.',
			'settings.accounts.noKeyringInline' => 'Os logins não podem ser salvos: não é possível acessar o chaveiro deste computador. Instale e inicie o gnome-keyring, o KWallet ou o KeePassXC, ou desbloqueie o que você já tem.',
			'settings.accounts.noSecureStorageInline' => 'Os logins não podem ser salvos: não é possível acessar o armazenamento seguro deste computador.',
			'settings.station.title' => 'Configuração da Estação e Controle CAT',
			'settings.station.none' => 'Nenhum equipamento configurado',
			'settings.station.add' => 'Adicionar',
			'settings.station.addTitle' => 'Adicionar equipamento',
			'settings.station.searchHint' => 'Pesquisar equipamento',
			'settings.station.noMatches' => 'Nenhum equipamento correspondente',
			'settings.station.detectedEquipment' => 'Equipamentos Detectados',
			'settings.station.discoveryUnavailable' => ({required Object error}) => 'Não é possível escutar em busca de rádios: ${error}',
			'settings.station.edit' => 'Editar equipamento',
			'settings.station.name' => 'Nome',
			'settings.station.nameDescription' => 'Como você o chama — "Rádio da Esquerda". Opcional.',
			'settings.station.transport' => 'Conexão',
			'settings.station.transportOther' => 'Outra…',
			'settings.station.speExpertNotes' => '- **Feche primeiro o programa Term da SPE.** A porta do amplificador aceita um programa por vez, e as portas USB e RS-232 dele não podem ser usadas ao mesmo tempo.\n- **Ligar mantém o amplificador ligado.** Ele sobe a linha DTR da porta e a mantém alta, como faz o programa da própria SPE, e este amplificador se lembra disso, então cada conexão volta a subi-la. Enquanto ela estiver alta, a chave liga/desliga do próprio amplificador não consegue desligá-lo. Desligar a abaixa e desliga o amplificador. Sair do app ou desconectar o cabo também pode desligá-lo.\n- **O amplificador escolhe a própria banda** a partir do CAT ou dos dados de banda do rádio, como faz sem o app. Banda Abaixo e Banda Acima apenas a mudam passo a passo, manualmente.',
			'settings.station.serialTcpNotes' => 'Uma ponte serial de rede (ser2net, um servidor de dispositivos seriais, socat) entrega a porta serial do equipamento a um socket TCP, e o app fala com ele pela ponte como se fosse por um cabo. Insira o endereço e a porta da ponte, não os do equipamento.\n\n- **Somente modo raw.** Uma ponte em modo telnet ou RFC 2217 acrescenta bytes próprios ao fluxo de dados, que o equipamento lê como lixo. No ser2net, faça o accepter da conexão ser `tcp` puro, sem `telnet`.\n- **A ponte define a velocidade**, e ela deve ser igual à taxa do próprio equipamento, como com um cabo. Defina Velocidade, em Configurações Avançadas, com o mesmo valor, para que o app ajuste seu ritmo a essa linha. Um sinal que o equipamento precisa que fique mantido, como o RTS em um Kenwood ou o DTR em um amplificador SPE, também fica por conta da ponte: o app não consegue movê-lo.\n- **Um cliente por vez.** A maioria das pontes aceita uma conexão por porta e derruba qualquer outra na hora. A conexão então falha com o motivo dado pela ponte ou, quando ela não dá nenhum, diz que outra coisa pode estar com a porta, como um programa de registro, o WSJT-X ou o rigctld na estação.\n- **O app espera meio segundo depois de conectar** antes de enviar qualquer coisa, enquanto a ponte abre a porta serial: uma ponte descarta o que chega antes disso.',
			'settings.station.serialTcpBaudRateDescription' => 'A velocidade em que a ponte opera a porta serial do rádio: a taxa CAT do rádio. É a configuração da própria ponte que a define; isto informa ao app a velocidade dessa linha.',
			'settings.station.moreBand' => 'Mais',
			'settings.station.host' => 'Endereço',
			'settings.station.hostDescription' => 'O nome de host ou endereço IP do rádio na sua rede.',
			'settings.station.port' => 'Porta',
			'settings.station.hostRequired' => 'O endereço é obrigatório',
			'settings.station.portInvalid' => 'A porta deve estar entre 1 e 65535',
			'settings.station.listenPort' => 'Escutar na Porta',
			'settings.station.listenPortDescription' => 'A porta para a qual o app que compartilha o GPS está configurado para enviar.',
			'settings.station.listeningOn' => ({required Object port}) => 'Escutando na porta ${port}',
			'settings.station.connect' => 'Conectar',
			'settings.station.disconnect' => 'Desconectar',
			'settings.station.stopConnecting' => 'Parar de conectar',
			'settings.station.remove' => 'Remover',
			'settings.station.removeTitle' => ({required Object name}) => 'Remover ${name}?',
			'settings.station.removeMessage' => 'Isso apenas o remove do app. As configurações do equipamento continuam como estão.',
			'settings.station.unknownType' => ({required Object typeKey}) => 'Tipo de equipamento "${typeKey}" não reconhecido',
			'settings.station.report' => 'Relatar',
			'settings.station.reportTitle' => 'Relatar este rádio',
			'settings.station.reportIntro' => 'Conte para nós que rádio é este de verdade e como foi. Seu relato vira um cartão que a equipe do Ham2K lê, e o que você escrever sobre como fez para ele funcionar pode acabar ajudando o próximo operador com o mesmo rádio.',
			'settings.station.reportManufacturer' => 'Fabricante',
			'settings.station.reportManufacturerDescription' => 'Quem o fabrica — Icom, Yaesu, Kenwood, Elecraft…',
			'settings.station.reportManufacturerRequired' => 'O fabricante é obrigatório',
			'settings.station.reportModel' => 'Modelo',
			'settings.station.reportModelDescription' => 'O modelo, como o próprio rádio o chama — "IC-7300", "FT-991A".',
			'settings.station.reportModelRequired' => 'O modelo é obrigatório',
			'settings.station.reportOutcome' => 'Como foi?',
			'settings.station.reportOutcomeWorks' => 'Funcionou bem',
			'settings.station.reportOutcomeIssues' => 'Funcionou, com problemas',
			'settings.station.reportOutcomeFails' => 'Não funcionou de jeito nenhum',
			'settings.station.reportOutcomeRequired' => 'Por favor, conte para nós como foi',
			'settings.station.reportComments' => 'Comentários',
			'settings.station.reportCommentsPlaceholder' => 'O que funcionou, o que não funcionou, qualquer coisa que tenha surpreendido você.',
			'settings.station.reportHints' => 'Dicas de solução de problemas',
			'settings.station.reportHintsPlaceholder' => 'Quer sugerir algumas dicas de solução de problemas para outros usuários?',
			'settings.station.reportSend' => 'Enviar relato',
			'settings.station.reportSending' => 'Enviando seu relato…',
			'settings.station.reportSent' => ({required Object ref}) => 'Obrigado — seu relato foi registrado como ${ref}.',
			'settings.station.reportSentNoRef' => 'Obrigado — seu relato foi enviado.',
			'settings.station.reportFailed' => ({required Object error}) => 'O relato não foi enviado: ${error}',
			'settings.station.troubleshootingNotes' => 'Notas de Solução de Problemas',
			'settings.station.mainVfo' => 'VFO Principal',
			'settings.station.serialPort' => 'Porta serial',
			'settings.station.serialPortDescription' => 'A porta em que a interface CAT do rádio aparece.',
			'settings.station.serialPortRequired' => 'Escolha uma porta serial',
			'settings.station.serialPortOrdinal' => ({required Object n, required Object total}) => 'porta ${n} de ${total}',
			'settings.station.serialPortSuggested' => 'sugerida',
			'settings.station.serialPortJustNow' => 'Conectada recentemente',
			'settings.station.serialPortNoDriver' => 'sem driver',
			'settings.station.serialDeviceRequest' => 'Adicionar um dispositivo USB…',
			'settings.station.bleDevice' => 'Dispositivo Bluetooth LE',
			'settings.station.bleDeviceDescription' => 'A ponte serial pela qual seu rádio está conectado, como um LiNK500MP no Modo 4 ou um adaptador serial BLE.',
			'settings.station.bleScan' => 'Procurar dispositivos Bluetooth LE…',
			'settings.station.bleScanNoneFound' => 'Nenhum dispositivo Bluetooth LE encontrado. Verifique se a ponte está ligada, próxima e no modo Bluetooth LE dela (Modo 4 em um LiNK500MP).',
			'settings.station.bleScanFailed' => ({required Object reason}) => 'Não foi possível executar a procura por Bluetooth LE: ${reason}',
			'settings.station.bleOff' => 'O Bluetooth está desligado.',
			'settings.station.bleDenied' => 'A permissão de Bluetooth não foi concedida. Permita nas configurações do sistema e tente novamente.',
			'settings.station.bleUnsupported' => 'Este dispositivo não tem Bluetooth LE.',
			'settings.station.bleStarting' => 'O Bluetooth ainda está iniciando. Tente novamente em instantes.',
			'settings.station.bleConnectFailed' => 'Não é possível acessar o dispositivo Bluetooth LE. Verifique se ele está ligado, próximo e não conectado a outro app.',
			'settings.station.bleNoSerialService' => ({required Object services}) => 'Este dispositivo Bluetooth LE não tem nenhum serviço serial que o app reconheça. Por favor, relate-o com os serviços dele: ${services}',
			'settings.station.baudRate' => 'Velocidade (baud)',
			'settings.station.baudRateDescription' => 'Deve ser igual à do menu CAT do rádio. Se for diferente, o rádio devolve lixo e nenhum erro.',
			'settings.station.serialRtsHigh' => 'Manter RTS alto',
			'settings.station.serialRtsHighDescription' => 'Apenas para um rádio que espera o RTS antes de responder, como um Yaesu com CAT RTS ligado. Em um Digirig, SignaLink e na maioria dos cabos caseiros, o RTS é o PTT, e mantê-lo alto transmite.',
			'settings.station.serialDtrHigh' => 'Manter DTR alto',
			'settings.station.serialDtrHighDescription' => 'Apenas para uma interface CAT que tira sua alimentação do DTR, como alguns cabos RS-232 para o FT-817. Em muitos cabos o DTR manipula o CW ou aciona o PTT, e mantê-lo alto transmite.',
			'settings.station.serialUsbDriver' => 'Driver do chip USB',
			'settings.station.serialUsbDriverDescription' => 'Automático reconhece a maioria dos adaptadores. Escolha o chip só para um adaptador que a lista de portas diga estar sem driver — a embalagem dele ou uma lista de dispositivos USB informa qual é.',
			'settings.station.serialUsbDriverAuto' => 'Automático',
			'settings.station.civAddress' => 'Endereço CI-V do rádio',
			'settings.station.civAddressDescription' => 'Hexadecimal, como mostrado no menu CI-V do rádio. O IC-705 vem de fábrica com A4.',
			'settings.station.civAddressInvalid' => 'Um endereço CI-V tem dois dígitos hexadecimais, de 01 a FF',
			'settings.station.flexSliceLabel' => ({required Object letter}) => 'Slice ${letter}',
			'settings.station.flexSliceOnThisApp' => ({required Object letter}) => 'Slice ${letter} neste app',
			'settings.station.flexSliceOnApp' => ({required Object letter, required Object app}) => 'Slice ${letter} em ${app}',
			'settings.station.flexSliceOnAppAt' => ({required Object letter, required Object app, required Object station}) => 'Slice ${letter} em ${app}, em ${station}',
			'settings.station.flexSliceAt' => ({required Object letter, required Object station}) => 'Slice ${letter} em ${station}',
			'settings.station.flexNewSlice' => 'Novo Slice',
			'settings.station.flexNewSliceRefused' => 'O rádio não abriu um novo slice',
			'settings.station.flexCloseSliceRefused' => 'O rádio não fechou o slice',
			'settings.station.flexStationRefused' => 'O rádio recusou este app como estação',
			'settings.station.flexSliceOtherStation' => ({required Object station}) => 'PTT não acionado: ainda tentando acessar ${station}, que controla o slice',
			'settings.station.audioProblemOutput' => ({required Object name}) => 'Não é possível escutar aqui: a saída ${name} não está conectada',
			'settings.station.audioProblemOutputOpen' => 'Não é possível escutar aqui: a saída de áudio não abriu',
			'settings.station.audioProblemRoute' => 'Não é possível escutar aqui: este app não conseguiu rotear o próprio áudio',
			'settings.station.audioProblemReceiveCard' => ({required Object name}) => 'Não é possível escutar aqui: a placa de som ${name} não está conectada',
			'settings.station.audioProblemReceiveCardOpen' => 'Não é possível escutar aqui: a placa de som dele não abriu',
			'settings.station.audioProblemDaxChannels' => 'Não é possível escutar aqui: todos os canais DAX do rádio estão ocupados',
			'settings.station.audioProblemStream' => 'Não é possível escutar aqui: o rádio recusou o stream de áudio',
			'settings.station.audioProblemStreamUnanswered' => 'Não é possível escutar aqui: o rádio não respondeu ao pedido de áudio',
			'settings.station.audioProblemMicrophone' => ({required Object name}) => 'Não é possível falar aqui: o microfone ${name} não está conectado',
			'settings.station.audioProblemMicrophoneOpen' => 'Não é possível falar aqui: o microfone não abriu',
			'settings.station.audioProblemTalkStream' => 'Não é possível falar aqui: o rádio recusou o stream do microfone',
			'settings.station.audioProblemTalkCard' => ({required Object name}) => 'Não é possível falar aqui: a placa de som ${name} não está conectada',
			'settings.station.audioProblemTalkCardOpen' => 'Não é possível falar aqui: a placa de som dele não abriu',
			'settings.station.audioProblemTalkCardRefused' => 'Não é possível transmitir: o rádio não aceitou o áudio do computador',
			'settings.station.audioProblemTalkNotReady' => 'Ainda não é possível falar aqui: o rádio não aceitou o stream do microfone',
			'settings.station.audioProblemIpv4' => 'O áudio não pode passar por este computador: acesse o rádio por um endereço IPv4',
			'settings.station.audioProblemEngine' => 'O áudio não pode passar por este computador: o motor de áudio deste app não iniciou',
			'settings.station.flexStationNameComputer' => 'Nome no SmartSDR para este computador',
			'settings.station.flexStationNameDevice' => 'Nome no SmartSDR para este dispositivo',
			'settings.station.flexStationNameDescription' => 'O nome sob o qual o SmartSDR e as outras estações do rádio listam os slices deste app. Se ficar vazio, é o nome pelo qual este sistema é conhecido.',
			'settings.station.flexCloseSlice' => 'Fechar Slice',
			'settings.station.flexSliceInvalid' => 'Escolha um dos slices do rádio, de A a H',
			'settings.station.flexSliceMissing' => ({required Object letter}) => 'O slice ${letter} não está em uso neste rádio — escolha outro slice ou crie-o no SmartSDR',
			'settings.station.listenToAudio' => 'Escutar o Áudio',
			'settings.station.fullDuplex' => 'Full Duplex',
			'settings.station.fullDuplexOn' => 'Os outros slices do rádio continuam recebendo enquanto ele transmite',
			'settings.station.fullDuplexOff' => 'Os outros slices do rádio ficam silenciados enquanto ele transmite',
			'settings.station.fullDuplexRefused' => 'O rádio não aceitou mudar o Full Duplex',
			'settings.station.audioMixing' => 'Mixagem de Áudio',
			'settings.station.audioVolume' => 'Volume',
			'settings.station.audioOutput' => 'Saída',
			'settings.station.audioOutputDefault' => 'A saída padrão do sistema',
			'settings.station.audioDevicesUnlisted' => ({required Object name}) => '${name} (não foi possível listar os dispositivos)',
			'settings.station.audioOnThisComputer' => 'Neste Computador',
			'settings.station.audioOnThisDevice' => 'Neste Dispositivo',
			'settings.station.audioOnTheRadio' => 'No Rádio',
			'settings.station.audioThroughCard' => ({required Object name}) => 'Via ${name}',
			'settings.station.audioMixRadioInSet' => ({required Object set, required Object name}) => '${set}: ${name}',
			'settings.station.audioMixRadioChannel' => ({required Object name, required Object channel}) => '${name} ${channel}',
			'settings.station.audioBalanceLeftShort' => 'E',
			'settings.station.audioBalanceRightShort' => 'D',
			'settings.station.audioBalanceOf' => ({required Object name}) => 'Balanço de ${name}',
			'settings.station.audioBalanceCentered' => 'Centralizado',
			'settings.station.audioBalanceLeft' => ({required Object percent}) => '${percent}% à esquerda',
			'settings.station.audioBalanceRight' => ({required Object percent}) => '${percent}% à direita',
			'settings.station.audioMute' => ({required Object name}) => 'Silenciar ${name}',
			'settings.station.audioUnmute' => ({required Object name}) => 'Reativar o som de ${name}',
			'settings.station.audioMixAllMuted' => 'Silenciado',
			'settings.station.audioMixMuted' => ({required Object names}) => 'Silenciados: ${names}',
			'settings.station.receiveAudioOutputMissing' => ({required Object name}) => '${name} (não conectado)',
			'settings.station.receiveAudioDelay' => 'Buffer máximo do áudio de recepção',
			'settings.station.receiveAudioDelayDescription' => 'O quanto o áudio pode se atrasar em relação ao rádio para aguentar uma rede congestionada. Mais curto é mais imediato, mas tem cortes com mais frequência, especialmente em Wi-Fi.',
			'settings.station.receiveAudioDelay40' => 'Curto, até 40 ms (rede cabeada)',
			'settings.station.receiveAudioDelay100' => 'Médio, até 100 ms',
			'settings.station.receiveAudioDelay250' => 'Longo, até 250 ms (Wi-Fi)',
			'settings.station.receiveAudioDelay500' => 'O mais longo, até 500 ms',
			'settings.station.microphone' => 'Microfone',
			'settings.station.microphoneDefault' => 'A entrada padrão do sistema',
			'settings.station.channelNotInUse' => 'sem uso',
			'settings.station.channelHeldByUnknown' => 'em uso por outro programa',
			'settings.station.flexNoSlices' => 'Este rádio não informou nenhum slice — verifique se o SmartSDR está em execução e se este cliente pode se inscrever',
			'settings.station.spectrumUnsupported' => 'Este rádio não envia espectro via CAT',
			'settings.station.spectrumRequiresBaud' => 'Requer CAT a 115200 bps',
			'settings.station.spectrumNoRadio' => 'Nenhum rádio conectado',
			'settings.station.spectrumWaiting' => 'Aguardando o espectro do rádio…',
			'settings.station.spectrumUnavailable' => 'A exibição do espectro não está disponível',
			'settings.station.spectrumScopeUnavailable' => 'Este SDR não está disponível',
			'settings.station.spectrumScopeFollows' => ({required Object radio}) => 'Este SDR está seguindo ${radio}',
			'settings.station.spectrumFlexNoSlice' => 'O Flex não tem nenhum slice livre para mostrar a banda deste rádio',
			'settings.station.spectrumFlexNotConnected' => 'O Flex não está conectado',
			'settings.station.spectrumFlexRefused' => 'O Flex não aceitou abrir um slice para mostrar a banda deste rádio',
			'settings.station.spectrumFlexSliceDisconnected' => 'Um dos slices do Flex está desconectado',
			'settings.station.spectrumFlexOwnSlice' => 'Este rádio é um dos slices do próprio Flex, com um scope próprio',
			'settings.station.spectrumNoDaxChannel' => 'Todos os canais DAX IQ deste rádio estão em uso',
			'settings.station.spectrumNoPanadapter' => 'Este slice não tem panadapter no rádio',
			'settings.station.spectrumStreamRefused' => ({required Object code}) => 'O rádio recusou um stream DAX IQ (erro ${code})',
			'settings.station.spectrumNoUdp' => 'Os dados de espectro do rádio não conseguem chegar a este dispositivo',
			'settings.station.spectrumTciNoIq' => 'Nenhum IQ está chegando do servidor TCI. O Thetis o envia a partir da versão 2.10.3.13.',
			'settings.station.spectrumK4Unavailable' => 'Não é possível receber o espectro do K4 pela LAN. Tentando novamente…',
			'settings.station.spectrumK4RemoteUnavailable' => 'Não é possível receber o espectro remoto do K4',
			'settings.station.spectrumScopeRefused' => 'O rádio recusou os comandos de scope',
			'settings.station.spectrumOutOfRange' => 'O scope do rádio está ajustado fora da faixa de frequências que ele consegue mostrar',
			'settings.station.spectrumBandUnsupported' => 'O scope do rádio não pode ser mostrado nesta banda',
			'settings.station.spectrumCropped' => ({required Object why}) => 'Recortado de uma varredura mais larga. ${why}',
			'settings.station.spectrumCroppedCap' => ({required Object max}) => '${max} varreduras mais estreitas deste rádio já estão em execução',
			'settings.station.spectrumNoSweepToSpare' => 'O rádio não tem outra varredura sobrando',
			'settings.station.spectrumSweepFailed' => 'Esta varredura mais estreita parou de funcionar',
			'settings.station.civScopeAdjust' => 'Ajustar o bandscope automaticamente',
			'settings.station.civScopeAdjustApp' => 'Deixar este app ajustar o bandscope',
			'settings.station.civScopeAdjustRadio' => 'Usar as configurações de bandscope do rádio como estão',
			'settings.station.spectrumSdrNoRadio' => 'Aguardando a frequência do rádio vinculado…',
			'settings.station.spectrumSdrNotConnected' => 'O SDR não está conectado',
			'settings.station.spectrumSdrNoIf' => 'Defina a frequência de FI do rádio nas configurações deste SDR',
			'settings.station.spectrumSdrUnreachable' => 'O SDR não consegue sintonizar onde o rádio está, ou outro programa o deixou sintonizado em outro lugar',
			'settings.station.spectrumSdrServerClosed' => 'A conexão com o servidor SDR foi encerrada. Ele pode estar ocupado, sem receptor conectado ou fora de alcance',
			'settings.station.sdrTuning' => 'Entrada de antena',
			'settings.station.sdrTuningDescription' => 'De onde vem o sinal do receptor. Na própria antena, ele se sintoniza para acompanhar o rádio; na saída de FI do rádio, fica na FI.',
			'settings.station.sdrTuningIndependent' => 'A própria antena',
			'settings.station.sdrTuningIfTap' => 'A saída de FI do rádio',
			'settings.station.sdrIfHz' => 'Frequência de FI (Hz)',
			'settings.station.sdrIfHzDescription' => 'Só para uma saída de FI: a frequência em que o dial do rádio fica na FI, como 68330000 em um FT-817.',
			'settings.station.sdrIfInverted' => 'A FI é invertida',
			'settings.station.sdrGainDb' => 'Ganho (dB)',
			'settings.station.sdrGainDbDescription' => 'Deixe em branco para o ganho automático do receptor.',
			'settings.station.sdrOffsetHz' => 'Deslocamento de frequência (Hz)',
			'settings.station.sdrOffsetHzDescription' => 'Somado a toda frequência enviada ao receptor, para um upconverter: 125000000 para um Ham It Up.',
			'settings.station.sdrPpm' => 'Correção de frequência (ppm)',
			'settings.station.rtlDirectSampling' => 'Amostragem direta',
			'settings.station.rtlDirectSamplingDescription' => 'Para HF em um RTL-SDR V3 sem upconverter. Um RTL-SDR V4 chega ao HF sem isso.',
			'settings.station.rtlDirectSamplingOff' => 'Desligado',
			'settings.station.rtlDirectSamplingI' => 'Ramo I',
			'settings.station.rtlDirectSamplingQ' => 'Ramo Q',
			'settings.station.rtlTcpNotAServer' => 'Isto não é um servidor rtl_tcp',
			'settings.station.rtlTcpNotes' => 'Isto se conecta a um **servidor rtl_tcp que você mesmo executa** no computador em que o dongle está conectado.\n\n- **Inicie-o** com `rtl_tcp -a 0.0.0.0` para que outras máquinas o alcancem; na mesma máquina, `rtl_tcp` sozinho basta.\n- **A porta** é 1234, a menos que você o tenha iniciado com `-p`.\n- **Um programa por vez:** o rtl_tcp atende um único cliente. O app só se conecta enquanto uma exibição de espectro está visível, e libera a conexão alguns segundos depois que ela é fechada.\n- **No Android**, o app *SDR driver* executa o mesmo servidor no telefone.',
			'settings.station.rspTcpNotes' => 'Isto se conecta a um **servidor rsp_tcp que você mesmo executa** no computador em que o RSP está conectado, com a API da SDRplay instalada nele.\n\n- **Inicie-o** com `rsp_tcp -a 0.0.0.0`.\n- **A porta** é 1234, a menos que você o tenha iniciado com `-p`.\n- **Um programa por vez:** o servidor atende um único cliente. O app só se conecta enquanto uma exibição de espectro está visível.',
			'settings.station.spyServerNoDevice' => 'O SpyServer não tem nenhum receptor conectado',
			'settings.station.spyServerNotAServer' => 'Isto não é um SpyServer, ou não é uma versão com a qual este app consiga se comunicar',
			'settings.station.spyServerGarbled' => 'Não foi possível ler o stream do SpyServer',
			'settings.station.spyServerNoSpectrum' => 'O SpyServer não está enviando um espectro',
			'settings.station.spyServerGain' => 'Passo de ganho',
			'settings.station.spyServerGainDescription' => 'De 0 até o passo mais alto do receptor. Deixe em branco para manter o ganho do próprio servidor. Só o primeiro programa conectado ao servidor pode alterá-lo.',
			'settings.station.sdrUsbSerial' => 'Número de série',
			'settings.station.sdrUsbSerialDescription' => 'Qual receptor, quando há mais de um conectado. Deixe em branco para usar o primeiro encontrado.',
			'settings.station.sdrUsbGain' => 'Passo de ganho',
			'settings.station.sdrUsbGainDescription' => 'De 0 a 21. Deixe em branco para o ganho automático do receptor.',
			'settings.station.sdrUsbOpenFailed' => ({required Object why}) => 'Não foi possível abrir o receptor: ${why}',
			'settings.station.sdrUsbUnavailable' => 'Esta build do app não consegue usar receptores via USB',
			'settings.station.sdrUsbSdrplayMissing' => 'A API da SDRplay não está instalada. Instale o software da SDRplay para este computador e tente novamente',
			'settings.station.sdrUsbSdrplayOnMac' => 'Em um Mac, um receptor SDRplay se conecta via rsp_tcp: adicione-o como SDRplay na rede',
			'settings.station.sdrUsbLost' => 'O receptor parou. Ele ainda está conectado?',
			'settings.station.sdrUsbNotes' => 'Isto abre o receptor pela USB deste computador, sem nenhum outro software em execução.\n\n- **Só um programa pode usá-lo por vez.** Feche antes o SDR#, o SDR++ ou o SpyServer.\n- **No Windows**, se ele não for encontrado, o receptor precisa do driver WinUSB: instale-o com o Zadig ou com o instalador de drivers que acompanha o SDR#.\n- **No Linux**, o receptor precisa de uma regra udev para ser aberto sem root, por exemplo em `/etc/udev/rules.d/52-airspy.rules`:\n  `SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"` para um Airspy R2 ou Mini, e `ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"` para um Airspy HF+. Depois desconecte-o e conecte-o novamente.',
			'settings.station.sdrUsbSdrplayNotes' => 'Isto abre um receptor SDRplay por meio da **API da SDRplay**, que vem com o software da própria SDRplay para Windows e Linux: instale-o primeiro.\n\n- **Só um programa pode usá-lo por vez.** Feche antes o SDRuno, o SDRconnect ou o SDR++.\n- **Em um Mac**, conecte o receptor via `rsp_tcp` e adicione-o como SDRplay na rede.\n- Um RSPduo é usado como um único receptor, no seu primeiro sintonizador.',
			'settings.station.spyServerNotes' => 'Isto se conecta ao **SpyServer da Airspy**, em execução no computador em que o receptor está conectado, ou a um servidor público.\n\n- **A porta** é 5555, a menos que o `spyserver.config` do servidor diga outra coisa.\n- **O servidor calcula o espectro** e envia algumas dezenas de quilobytes por segundo, então funciona também pela internet.\n- **Só o primeiro programa conectado pode ressintonizar o receptor.** Enquanto outro estiver conectado, a exibição mostra apenas aquilo em que o receptor já está sintonizado.\n- **Se ele conecta e cai em seguida,** o servidor está cheio ou não tem receptor conectado.',
			'settings.station.n3fjpNoRig' => 'O N3FJP não tem interface de rádio configurada, então isto segue o que é digitado no N3FJP, não um rádio',
			'settings.station.winkeyerKeyPort' => 'Saída de manipulação',
			'settings.station.winkeyerKeyPortDescription' => 'Em qual das duas saídas do keyer o seu rádio está conectado.',
			'settings.station.winkeyerKeyPortLabel' => ({required Object n}) => 'Porta ${n}',
			'settings.station.winkeyerPtt' => 'Usar o PTT do keyer',
			'settings.station.winkeyerPttDescription' => 'Aciona a linha de PTT na mesma saída, para um amplificador ou um rádio que precise dela. Deixe desligado para um rádio manipulado pela entrada de manipulador.',
			'settings.station.winkeyerNoAnswer' => 'Nenhum WinKeyer respondeu nesta porta',
			'settings.station.winkeyerStoppedAnswering' => 'O WinKeyer parou de responder durante o envio; a mensagem foi descartada',
			'settings.station.icomControlPort' => 'Porta de controle (UDP)',
			'settings.station.icomControlPortDescription' => 'A Control Port (UDP) do rádio — 50001, a menos que alterada nas configurações de rede dele, ou redirecionada para outra.',
			'settings.station.icomSerialPort' => 'Porta serial (UDP)',
			'settings.station.icomSerialPortDescription' => 'A Serial Port (UDP) do rádio — 50002, a menos que alterada nas configurações de rede dele, ou redirecionada para outra.',
			'settings.station.icomPortsDiffer' => 'As portas de controle e serial devem ser diferentes',
			'settings.station.radioUser' => 'Nome de usuário do rádio',
			'settings.station.radioPass' => 'Senha do rádio',
			'settings.station.radioLoginDescription' => 'O login de Network → Remote do rádio, não a senha do seu WiFi.',
			'settings.station.radioUserRequired' => 'O nome de usuário de controle remoto do rádio é obrigatório',
			'settings.station.connectFailedBridgeClosed' => 'A ponte encerrou a conexão imediatamente. Outro programa na estação pode estar usando a porta do rádio: um programa de registro, o WSJT-X ou o rigctld.',
			'settings.station.connectFailedBridgeSaid' => ({required Object said}) => 'A ponte encerrou a conexão imediatamente, dizendo “${said}”.',
			'settings.station.connectFailedBusy' => 'O dispositivo está em uso',
			'settings.station.connectFailedDenied' => 'Acesso negado',
			'settings.station.connectFailedDevice' => 'Dispositivo não encontrado',
			'settings.station.connectFailedUnsupported' => 'Nenhum driver reconhece o chip deste adaptador USB. Se você sabe qual é o chip, escolha-o em Driver do chip USB, nas Configurações Avançadas.',
			'settings.station.connectFailedLines' => 'Não foi possível manter RTS/DTR como definido, então a porta foi fechada. Outro programa pode ter deixado o handshake por hardware ligado — desconecte e reconecte o cabo.',
			'settings.station.connectFailedNetwork' => 'Não é possível encontrar o rádio na rede. Verifique o endereço e se ele está ligado e acessível.',
			'settings.station.connectFailedListenPort' => ({required Object port}) => 'A porta ${port} neste dispositivo já está em uso. Feche o que mais estiver escutando nela, ou mude a porta.',
			'settings.station.connectFailedListen' => ({required Object port}) => 'Não foi possível escutar na porta ${port}. Escolha uma porta de 1024 a 65535.',
			'settings.station.connectFailedListenDetail' => ({required Object port, required Object detail}) => 'Não foi possível escutar na porta ${port}: ${detail}',
			'settings.station.gpsdNoDevice' => 'O gpsd não tem nenhum receptor GPS',
			'settings.station.gpsdSaid' => ({required Object message}) => 'O gpsd recusou: ${message}',
			'settings.station.gpsWaiting' => 'Aguardando dados NMEA',
			'settings.station.connectFailedReplyPort' => ({required Object port}) => 'A porta ${port} neste dispositivo já está em uso, e as respostas chegam por ela. Feche o que mais estiver escutando nela — inclusive outro nó do PstRotator — ou mude a porta.',
			'settings.station.connectFailedTimeout' => 'O rádio não respondeu a tempo. Verifique se ele está ligado e acessível.',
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
			'settings.station.models.rigctldNodeName' => 'Meu Rádio (via rigctld)',
			'settings.station.models.flrig' => 'Rádio controlado via flrig',
			'settings.station.models.flrigNodeName' => 'Meu Rádio (via flrig)',
			'settings.station.models.hrd' => 'Rádio controlado via Ham Radio Deluxe®',
			'settings.station.models.hrdNodeName' => 'Meu Rádio (via HRD)',
			'settings.station.models.n3fjp' => 'Rádio controlado via N3FJP',
			'settings.station.models.n3fjpNodeName' => 'Meu Rádio (via N3FJP)',
			'settings.station.models.commander' => 'Rádio controlado via DXLab Commander',
			'settings.station.models.commanderNodeName' => 'Meu Rádio (via Commander)',
			'settings.station.models.antenna' => 'Antena',
			'settings.station.models.key' => 'Manipulador de CW',
			'settings.station.models.midiController' => 'Controlador MIDI',
			'settings.station.models.winkeyer' => 'WinKeyer',
			'settings.station.models.nmeaGps' => 'Receptor GPS',
			'settings.station.models.gpsd' => 'gpsd',
			'settings.station.models.placeholderRadio' => 'Rádio Simulado',
			'settings.station.models.placeholderRadioNodeName' => 'Rádio Simulado',
			'settings.station.models.simulatedRotator' => 'Rotor Simulado',
			'settings.station.models.simulatedSwitch' => 'Chave de Antenas Simulada',
			'settings.station.models.antennaGenius' => '4O3A Antenna Genius',
			'settings.station.models.sierraCoax' => 'Chave Coaxial Sierra Radio CX-1',
			'settings.station.models.gs232a' => 'Interface de Rotor Yaesu GS-232A',
			'settings.station.models.pstRotator' => 'PstRotator (Controle UDP)',
			'settings.station.models.buddihex' => 'Rotor de Mastro BuddiHex (MastWerks)',
			'settings.station.models.rotctld' => 'Hamlib rotctld',
			'settings.station.models.everywareServer' => 'Servidor Green Heron Everyware',
			'settings.station.models.everywareRotor' => 'Rotor Green Heron Everyware',
			'settings.station.models.everywareSwitch' => 'Chave Green Heron Everyware',
			'settings.station.models.everywareDirectional' => 'Chave direcional Green Heron Everyware',
			'settings.station.models.otrsp' => 'Chave SO2R (OTRSP)',
			'settings.station.models.rigSelectPro' => 'DX Engineering RigSelect Pro',
			'settings.station.models.ycccSo2r' => 'YCCC SO2R Box',
			'settings.station.models.so2rduino' => 'SO2Rduino',
			'settings.station.models.rtlSdr' => 'RTL-SDR',
			'settings.station.models.nesdr' => 'Nooelec NESDR',
			'settings.station.models.sdrplay' => 'SDRplay RSP',
			'settings.station.models.airspy' => 'Airspy R2 / Mini',
			'settings.station.models.airspyHf' => 'Airspy HF+',
			'settings.station.models.spyServer' => 'SpyServer (qualquer receptor)',
			'settings.station.models.speExpert' => 'SPE Expert 1.3K-FA, 1.5K-FA, 2K-FA',
			'settings.station.models.speExpertNode' => 'SPE Expert',
			'settings.station.transports.network' => 'Rede/WiFi',
			'settings.station.transports.networkListen' => 'Rede/WiFi (Entrada)',
			'settings.station.transports.tci' => 'TCI',
			'settings.station.transports.secureNetwork' => 'Rede/WiFi Segura',
			'settings.station.transports.usbSerial' => 'Serial USB',
			'settings.station.transports.wifi' => 'Rede/WiFi',
			'settings.station.transports.bluetoothSerial' => 'Serial Bluetooth',
			'settings.station.transports.bleSerial' => 'Bluetooth LE',
			'settings.station.transports.serialTcp' => 'Serial via TCP',
			'settings.station.transports.placeholder' => 'Provisório',
			'settings.station.transports.usb' => 'USB',
			'settings.station.transports.everywareServer' => 'Pelo servidor Everyware dele',
			'settings.station.troubleshootingTitle' => 'Se o rádio conecta mas não mostra frequência',
			'settings.station.ft891Troubleshooting' => 'O rádio está recebendo comandos, mas não responde. Quase sempre é um destes casos:\n\n- **CAT RTS desligado no rádio, ou Manter RTS alto ligado.** Com o **CAT RTS** ligado (menu **05-08** do FT-891), o rádio fica em silêncio enquanto o RTS está baixo — pode responder uma vez quando a porta abre, e depois nada. Escolher a porta USB do próprio rádio liga **Manter RTS alto** nas Configurações Avançadas. Em um Digirig, SignaLink ou na maioria dos cabos caseiros o RTS é o PTT, e mantê-lo alto aciona seu transmissor: nesse caso, desligue o CAT RTS no rádio.\n- **A velocidade deve corresponder** ao CAT RATE do rádio (menu **05-06**). Se não corresponder, o rádio devolve lixo ou nada, e nunca um erro.\n- **Outro app pode estar usando a porta**: o WSJT-X, o fldigi e o rigctld a mantêm aberta.',
			'settings.station.yaesuBinaryTroubleshootingTitle' => 'Se o rádio conecta mas não mostra frequência',
			'settings.station.yaesuBinaryTroubleshooting' => 'Este rádio usa o CAT antigo de cinco bytes da Yaesu e não responde nada quando algo está errado. Quase sempre é um destes casos:\n\n- **O cabo precisa converter os níveis.** O conector CAT traseiro não é RS-232 nem USB; ele precisa de um CT-62 ou de um adaptador equivalente. Um cabo simples de áudio ou de dados não funciona para CAT.\n- **A velocidade deve corresponder** ao menu CAT RATE do rádio (**#14** em um FT-817, **#19** em um FT-857 ou FT-897). Se não corresponder, o rádio não devolve nada, e nunca um erro.\n- **Nunca deixe nada elevar RTS ou DTR nesta porta.** Na maioria dos cabos para estes rádios essas linhas são PTT e manipulação. Uma interface antiga alimentada pelo DTR é a exceção: para ela, ligue **Manter DTR alto** nas Configurações Avançadas.\n- **Outro app pode estar usando a porta**: o WSJT-X, o fldigi e o rigctld a mantêm aberta.\n\nEste driver foi escrito a partir da tabela CAT publicada pela Yaesu e ainda não foi testado com um destes rádios. Se funcionar só em parte, vale a pena relatar.',
			'settings.station.tenTecTroubleshootingTitle' => 'Se o rádio conecta mas não mostra frequência',
			'settings.station.tenTecEagleTroubleshooting' => '- **A porta USB-B traseira é a conexão CAT.** O rádio aparece como uma porta serial USB; no Windows ele precisa do driver USB to UART da Ten-Tec, que aparece no Gerenciador de Dispositivos como "USB to UART (COMx)".\n- **Outro app pode estar usando a porta**: o WSJT-X, o fldigi e o rigctld a mantêm aberta, e o atualizador de firmware da Ten-Tec também.\n- **Definir a largura do filtro pelo app tira esse controle do botão BW** até o rádio ser desligado e ligado de novo. É assim que o rádio funciona.\n\nEste driver foi escrito a partir do guia de referência do programador da Ten-Tec. Se funcionar só em parte, vale a pena relatar, com a versão do firmware que aparece no menu do rádio.',
			'settings.station.tenTecOrionTroubleshooting' => '- **Use um cabo serial DB-9 direto** na porta SERIAL DATA, não um null-modem.\n- **Esta entrada mantém o RTS alto**, porque o Orion usa RTS e CTS como handshake. Em uma interface que aciona o PTT pelo RTS, como um Digirig, desligue Manter RTS alto nas Configurações Avançadas, ou o rádio transmite assim que o app conecta.\n- **CW pelo app precisa do keyer interno do rádio ligado.** Com ele desligado, o rádio ignora o que o app envia.\n- **Outro app pode estar usando a porta**: o WSJT-X, o fldigi e o rigctld a mantêm aberta.\n\nEste driver foi escrito a partir do guia de referência do programador da Ten-Tec e ainda não foi testado com um Orion. Se funcionar só em parte, vale a pena relatar, com a versão do firmware que aparece no menu do rádio.',
			'settings.station.tenTecNoCw' => 'O firmware deste rádio não aceita CW do app. A Ten-Tec acrescentou isso no firmware 1.366 do Orion.',
			'settings.station.tenTecKeyerOff' => 'O keyer interno do rádio está desligado, então ele ignora o CW enviado pelo app. Ligue o keyer no menu do rádio.',
			'settings.station.guohetecTroubleshootingTitle' => 'Se o rádio conecta mas não mostra frequência',
			'settings.station.guohetecTroubleshooting' => 'O Q900 tem dois protocolos CAT, e esta entrada usa o nativo em vez da imitação do FT-817. Escolha **Guohetec Q900** aqui, não um FT-817 — a imitação aceita menos comandos, e o rádio não diz qual está usando.\n\n- **O cabo USB-C é a conexão CAT**, e também conecta a placa de som. A velocidade não importa nele; a porta ignora o valor definido.\n- **Nunca deixe nada elevar RTS ou DTR nesta porta.** Em um cabo serial essas linhas são PTT e manipulação.\n- **Outro app pode estar usando a porta**: o WSJT-X, o fldigi e o rigctld a mantêm aberta.\n- **Um rádio de segunda geração se comporta de forma diferente** de um de primeira. Mantenha Menu pressionado e depois vá em About: HW 2.0 é a segunda geração.\n\nEste driver foi escrito a partir do protocolo publicado pelo fabricante e ainda não foi testado com um destes rádios. Se funcionar só em parte, vale a pena relatar.',
			'settings.station.thetisTroubleshootingTitle' => 'Se o rádio não conecta, ou conecta mas não acompanha',
			'settings.station.thetisTroubleshooting' => 'Isto se conecta ao **Thetis**, o programa que controla o rádio, não ao rádio em si: um ANAN não tem CAT próprio.\n\n- **O servidor CAT do Thetis precisa estar em execução.** No Thetis, em Setup → Serial/Network/Midi CAT → Network, marque **Server Running**. Não é o servidor TCI, que é outra coisa.\n- **A porta** é 13013, a menos que você a tenha alterado lá.\n- **De outro computador**, o servidor do Thetis precisa escutar no endereço de rede dele em vez de 127.0.0.1, e o firewall dele precisa liberar a porta.\n- **A potência nominal** é o que o rádio entrega com excitação máxima: 100 W na maioria dos ANANs, 200 W no 8000DLE, 10 W no 10E. O app define a potência como uma fração dela.\n- **As mensagens de CW saem pelo keyer CWX do Thetis.** Se alguma não sair, abra a janela CWX no Thetis e tente novamente.\n\nEsta entrada foi escrita a partir da referência CAT publicada do Thetis e ainda não foi testada com um rádio. Se funcionar só em parte, vale a pena relatar.',
			'settings.station.tciTroubleshootingTitle' => 'Se o rádio não conecta, ou conecta mas não acompanha',
			'settings.station.thetisTciTroubleshooting' => 'Isto se conecta ao **Thetis**, o programa que controla o rádio, via **TCI**, não ao rádio em si: um ANAN não tem CAT próprio. O **servidor TCI** do Thetis precisa estar em execução; ele é configurado no Setup do Thetis, separado do servidor CAT TCP/IP. O band scope precisa do Thetis 2.10.3.13 ou mais recente.',
			'settings.station.expertSdrTciTroubleshooting' => 'Isto se conecta ao **ExpertSDR3**, o programa que controla o rádio, via **TCI**. O **servidor TCI** do ExpertSDR3 precisa estar ligado nas configurações dele.',
			'settings.station.tciTroubleshooting' => '- **A porta** é 50001, a menos que você a tenha alterado lá. O ExpertSDR2 usava 40001.\n- **De outro computador**, o servidor precisa escutar no endereço de rede dele em vez de 127.0.0.1, e o firewall dele precisa liberar a porta.\n- **A potência nominal** é o que o rádio entrega com excitação máxima. O app define a potência como uma fração dela.\n\nEsta entrada foi escrita a partir da especificação TCI e ainda não foi testada com um rádio. Se funcionar só em parte, vale a pena relatar.',
			'settings.station.yaesuTroubleshootingTitle' => 'Se o rádio conecta mas não mostra frequência',
			'settings.station.yaesuTroubleshooting' => 'O rádio está recebendo comandos, mas não responde. Quase sempre é um destes casos:\n\n- **O CAT RTS deve estar em OFF no rádio.** Com ele ligado, o rádio espera uma linha de handshake que o app mantém baixa. Em um Digirig, SignaLink ou na maioria dos cabos caseiros essa mesma linha é o PTT, então elevá-la acionaria seu transmissor. Na porta USB do próprio rádio, **Manter RTS alto** nas Configurações Avançadas é a alternativa. O local dessa configuração varia conforme o modelo (menu **05-08** em um FT-891).\n- **A velocidade deve ser a mesma** do menu CAT RATE do rádio. Se for diferente, o rádio devolve lixo ou nada, e nunca um erro.\n- **Outro app pode estar usando a porta**: WSJT-X, fldigi e rigctld a mantêm aberta.\n- **Os modos seguem a tabela do FT-891.** A maior parte da linha Yaesu segue a mesma tabela, mas um rádio que numera seus modos de outra forma vai mostrar e definir o modo errado nesses casos. A frequência não é afetada.',
			'settings.station.ftdx3000Troubleshooting' => '**O menu 037 CAT SELECT deve estar em USB** para CAT pela porta USB do rádio; em RS232C, o CAT fica no conector traseiro.\n\nEsta entrada foi escrita a partir da documentação CAT publicada e ainda não foi testada com um FTDX3000. Se funcionar só em parte, vale a pena relatar.',
			'settings.station.yaesuRs232Troubleshooting' => 'O rádio está recebendo comandos, mas não responde. Quase sempre é um destes casos:\n\n- **O conector CAT é RS-232.** Ele precisa de um adaptador USB-serial e de um cabo DB-9 direto — um cabo null-modem inverte as linhas, e o rádio nunca recebe nada.\n- **O CAT RTS deve estar em OFF no rádio.** Com ele ligado, o rádio espera uma linha de handshake que o app mantém baixa, a menos que **Manter RTS alto** esteja ligado nas Configurações Avançadas.\n- **A velocidade deve ser a mesma** do menu CAT RATE do rádio. Se for diferente, o rádio devolve lixo ou nada, e nunca um erro.\n- **Outro app pode estar usando a porta**: WSJT-X, fldigi e rigctld a mantêm aberta.\n\nEsta entrada foi escrita a partir da documentação CAT publicada e ainda não foi testada com um destes rádios. Se funcionar só em parte, vale a pena relatar.',
			'settings.station.yaesuUsbTroubleshooting' => 'O rádio está recebendo comandos, mas não responde. Quase sempre é um destes casos:\n\n- **Use a primeira das duas portas USB do rádio.** O CAT normalmente fica na primeira (a porta COM **Enhanced** no Windows); a segunda (**Standard**) é para PTT e manipulação. O seletor aponta para a primeira sempre que consegue distinguir as duas.\n- **CAT RTS desligado no rádio, ou Manter RTS alto ligado.** Com o menu **CAT RTS** do rádio ligado, ele fica em silêncio enquanto o RTS está baixo — pode responder uma vez quando a porta abre, e depois nada. Escolher a porta USB do próprio rádio liga **Manter RTS alto** nas Configurações Avançadas. Em um Digirig, SignaLink ou na maioria dos cabos caseiros o RTS é o PTT, e mantê-lo alto aciona seu transmissor: nesse caso, desligue o CAT RTS no rádio.\n- **A velocidade deve ser a mesma** do menu CAT RATE do rádio. Se for diferente, o rádio devolve lixo ou nada, e nunca um erro.\n- **Outro app pode estar usando a porta**: WSJT-X, fldigi e rigctld a mantêm aberta.',
			'settings.station.k4SerialNotes' => 'Conecte a entrada USB-B (PC) traseira do K4. Tanto USB-PC1 quanto USB-PC2 servem para CAT; escolha uma porta que não esteja em uso e use a mesma velocidade da configuração Serial USB-PCn: Baud Rate dela no rádio. Este app já preenche 38400; mude se necessário. Outro app deve usar a outra porta ou a Ethernet.\n\nEsta conexão controla o rádio e seus keyers; ela não envia áudio para este app.',
			'settings.station.k4TcpNotes' => 'Conecte a entrada Ethernet do K4 à sua rede local. Insira o nome de host ou o endereço IP dele e a porta CAT 9200. Este app usa o mesmo host na porta fixa 9201 quando um panadapter ou waterfall está visível; mudar a porta CAT não muda a porta do espectro.\n\nO espectro mostra o receptor principal. Os controles de zoom, ajuste de referência e velocidade afetam apenas a exibição neste app. Streaming de áudio não é suportado.',
			'settings.station.k4PowerTimeout' => 'A potência do K4 não foi alterada porque o rádio não confirmou sua faixa de potência de saída. Tente novamente.',
			'settings.station.k4RemoteNotes' => 'Habilite o acesso remoto no seu K4 e insira a senha de rede dele. Main e Sub compartilham uma única conexão criptografada para controle do rádio e espectro. A porta padrão é 9204; insira sua porta redirecionada ao conectar remotamente.\n\nReprodução de áudio e streaming de microfone não são suportados.',
			'settings.station.k4ReceiverMain' => 'Main',
			'settings.station.k4ReceiverSub' => 'Sub',
			'settings.station.k4SubReceiverOff' => 'O receptor Sub do K4 está desligado',
			'settings.station.k4RemotePasswordRequired' => 'Insira a senha de rede do K4 para conectar com segurança.',
			'settings.station.k4RemoteHandshakeFailed' => 'O K4 não conseguiu estabelecer uma conexão segura. Verifique a senha de rede e as configurações de acesso remoto dele.',
			'settings.station.k4RemoteUnreachable' => 'Não foi possível acessar a conexão segura do K4. Verifique o endereço, a porta e as configurações de acesso remoto dele.',
			'settings.station.k4PowerRange' => 'A potência do K4 deve ser de 0,1–110 W, ou de 0,0001–0,01 W quando a saída em miliwatts do transverter estiver ativa.',
			'settings.station.k3CwVoxOff' => 'O VOX está desligado para CW, então o rádio só emite o sidetone. Toque em VOX no rádio para ir para o ar.',
			'settings.station.elecraftTroubleshootingTitle' => 'Se o rádio conecta mas não mostra frequência',
			'settings.station.elecraftTroubleshooting' => 'Os rádios Elecraft usam o CAT da Kenwood, e um KX2 e um KX3 já foram testados assim — VFO nos dois sentidos, mudança de modo e batimento zero em CW, tudo funcionando.\n\nSe o rádio não responder, quase sempre é um destes casos:\n\n- **A velocidade deve ser a mesma** da taxa definida em **RS232** no menu do rádio. Eles vêm de fábrica em 38400. Se for diferente, o rádio devolve lixo ou nada, e nunca um erro.\n- **Outro app pode estar usando a porta**: WSJT-X, fldigi e rigctld a mantêm aberta.\n\n**Se a frequência estiver certa mas o modo errado**, avise a gente. As entradas do KX2 e do KX3 leem o modo de uma posição na resposta de status do rádio que fixamos com base nos rádios que vimos, e um firmware que o coloque em outro lugar só chega ao nosso conhecimento por um relato.\n\nDo K3 ainda não recebemos nenhum relato, de que funciona ou de que não funciona, então, por favor, conte o que acontece se você usar um. O K4 tem sua própria entrada.',
			'settings.station.lab599TroubleshootingTitle' => 'Se o rádio conecta mas não mostra frequência',
			'settings.station.lab599Troubleshooting' => 'A linha TX-500 usa o CAT da Kenwood. Frequência e modo foram testados através de um LiNK500MP; potência e medidores foram escritos a partir da referência CAT da Lab599, então, por favor, relate o que acontecer, funcionando ou não.\n\n- **A velocidade deve ser a mesma** da configuração CAT do rádio, 9600 a menos que você tenha mudado. Se for diferente, o rádio devolve lixo ou nada, e nunca um erro.\n- **Escolha o protocolo CAT no rádio.** TS-2000 cobre frequência, modo e potência. LAB599 também permite que o app mude o rádio para DIG, veja-o transmitir em DIG e leia a tensão de alimentação dele.\n- **Através de um LiNK500MP**, mantenha pressionado o botão do VFO por cerca de três segundos para passar o controle CAT à interface.\n- **Defina o modo do LiNK500MP para a conexão**: Modo 3 para Bluetooth, Modo 4 para Bluetooth LE. Em qualquer outro modo, uma busca por Bluetooth LE não o encontra.\n- **Por Bluetooth**, o LiNK500MP pareia como duas portas seriais e só uma delas leva o CAT. Se o rádio ficar em silêncio, escolha a outra.',
			'settings.station.lab599TroubleshootingIos' => 'A linha TX-500 usa o CAT da Kenwood. Frequência e modo foram testados através de um LiNK500MP; potência e medidores foram escritos a partir da referência CAT da Lab599, então, por favor, relate o que acontecer, funcionando ou não.\n\n- **Coloque o LiNK500MP no Modo 4**, o modo Bluetooth LE dele, antes de procurá-lo. Em qualquer outro modo, um iPhone ou iPad não consegue encontrá-lo.\n- **Passe o controle CAT ao LiNK500MP**: mantenha pressionado o botão do VFO do rádio por cerca de três segundos.\n- **Escolha o protocolo CAT no rádio.** TS-2000 cobre frequência, modo e potência. LAB599 também permite que o app mude o rádio para DIG, veja-o transmitir em DIG e leia a tensão de alimentação dele.',
			'settings.station.rgoTroubleshootingTitle' => 'Se o rádio conecta mas não mostra frequência',
			'settings.station.rgoTroubleshooting' => 'O RGO ONE usa o CAT da Kenwood pela porta USB, com firmware 1.11 ou posterior (o menu 37 mostra o seu). Frequência, modo, transmissão, potência, S-meter e manipulação de CW foram todos testados no rádio.\n\n- **Use a porta USB.** Ela aparece como uma porta serial e responde em qualquer velocidade: o menu 22 define a velocidade apenas da porta CAT TTL traseira.\n- **Deixe Manter RTS alto e Manter DTR alto desligados** (nas Configurações Avançadas). Com os menus 32 e 33 ligados, o rádio manipula CW pelo DTR e transmite pelo RTS.\n- **Outro app pode estar usando a porta**: WSJT-X, fldigi e rigctld a mantêm aberta.',
			'settings.station.kenwoodTroubleshootingTitle' => 'Se o rádio conecta mas não mostra frequência',
			'settings.station.kenwoodTroubleshooting' => 'Este driver foi comprovado com o TS-590SG e o TS-480 da Kenwood, o QMX e o QCX-mini da QRP Labs e o KX2 e o KX3 da Elecraft. O resto da linha foi escrito a partir de referências CAT publicadas, então, por favor, relate o que acontecer, funcionando ou não.\n\nSe o rádio não responder, quase sempre é um destes casos:\n\n- **A velocidade deve ser a mesma** do menu CAT do rádio. Se for diferente, o rádio devolve lixo ou nada, e nunca um erro.\n- **Outro app pode estar usando a porta**: WSJT-X, fldigi e rigctld a mantêm aberta.\n- **Alguns rádios precisam do CAT habilitado** no menu antes de responder qualquer coisa.\n- **Rádios Kenwood esperam pelo RTS**: a porta CAT deles o usa como handshake, então Manter RTS alto (nas Configurações Avançadas) precisa estar ligado. Uma conexão criada antes de essa opção vir ligada por padrão pode estar com ela desligada. Em um Digirig ou outro cabo que aciona o PTT pelo RTS, desligue-a, ou o rádio transmite.\n\n**Vários front-ends SDR usam este mesmo protocolo**, então vale a pena tentar esta entrada para eles também; os rádios Elecraft estão listados à parte, em Elecraft. Se a frequência estiver certa mas o modo estiver errado ou faltando, essa é a única parte que varia ao longo da linha — o app deduz o modo a partir do rádio e, se não conseguir, pergunta diretamente, então o modo pode simplesmente demorar a aparecer.',
			'settings.station.statusConnected' => 'Conectado',
			'settings.station.statusLost' => 'Desconectado',
			'settings.station.notConfigured' => 'Não configurado',
			'settings.station.currentConfiguration' => 'Configuração Atual',
			'settings.station.so2rRadioName' => ({required Object radio, required Object name}) => '${radio}: ${name}',
			'settings.station.so2rQueueMessages' => 'Mensagens entram na fila em vez de interromper',
			'settings.station.so2rQueueMessagesDescription' => 'Com dois rádios, uma mensagem para um deles espera enquanto o outro está transmitindo, em vez de interrompê-lo.',
			'settings.station.so2rSwitch' => 'Chave SO2R',
			'settings.station.so2rSwitchBuiltIn' => ({required Object radio}) => 'Integrada em ${radio}',
			'settings.station.so2rSwitchComputer' => 'Este Computador',
			'settings.station.so2rSwitchSettings' => 'Configurações da chave SO2R',
			'settings.station.so2rStereo' => 'Estéreo: Rádio A à esquerda, Rádio B à direita',
			'settings.station.so2rListenWhileTransmitting' => 'Escutar o outro rádio durante a transmissão',
			'settings.station.noRadioBSelected' => 'Nenhum Rádio B selecionado',
			'settings.station.radioMode' => 'Modo do Rádio',
			'settings.station.keyerNotSupported' => 'Não suportado pelo rádio atual',
			'settings.station.catControlPreferences' => 'Preferências de Controle CAT',
			'settings.station.chooseTransceiver' => 'Escolher rádio',
			'settings.station.configurationSection' => 'Mais detalhes',
			'settings.station.noTransceiverSelected' => 'Nenhum rádio selecionado',
			'settings.station.makeMainVfo' => ({required Object name}) => 'Usar ${name} para o VFO Principal',
			'settings.station.sectionTransceivers' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, zero: 'Nenhum rádio', one: '${count} rádio', other: '${count} rádios', ), 
			'settings.station.sectionAntennas' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} antena', other: '${count} antenas', ), 
			'settings.station.sectionOtherEquipment' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} outro dispositivo', other: '${count} outros dispositivos', ), 
			'settings.station.equipmentInventory' => 'Inventário de Equipamentos',
			'settings.station.equipmentInUse' => 'Controles de Rádio',
			'settings.station.noTransceiver' => 'Nenhum',
			'settings.station.peerRadioNotAvailable' => 'Indisponível',
			'settings.station.peerRadioOnDevice' => ({required Object device}) => 'Em ${device}',
			'settings.station.peerRadioElsewhereTitle' => ({required Object radio}) => '${radio} está em outro dispositivo',
			'settings.station.peerRadioElsewhereMessage' => ({required Object device}) => 'Este rádio está conectado a ${device}. A conexão e as configurações dele são definidas nesse dispositivo.',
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
			'settings.station.splitRunning' => 'Run',
			'settings.station.splitRunningDetail' => 'Run (RX e sintonia em A, TX em B)',
			'settings.station.secondReceiver' => 'Segundo Receptor',
			'settings.station.secondReceiverFollows' => 'Segundo Receptor Segue',
			'settings.station.secondReceiverFollowsNothing' => 'Nada, sintonizado à parte',
			'settings.station.secondReceiverFollowsReceive' => 'A frequência de recepção',
			'settings.station.secondReceiverFollowsTransmit' => 'A frequência de transmissão',
			'settings.station.keyInUse' => 'Manipulação de CW',
			'settings.station.phoneKeying' => 'Manipulação de Fonia',
			'settings.station.phoneKeyingNone' => 'Nenhuma',
			'settings.station.phoneKeyingRadio' => ({required Object radio}) => 'Memórias em ${radio}',
			'settings.station.phoneKeyingComputer' => 'Áudio neste computador',
			'settings.station.phoneKeyingComputerWords' => 'Áudio e palavras neste computador',
			'settings.station.phoneKeyingOff' => 'A manipulação de fonia está desligada',
			'settings.station.computerVoiceSettings' => 'Áudio do Computador',
			'settings.station.cwKeyingOptions' => 'Opções de Manipulação de CW',
			'settings.station.noneSelected' => 'Nenhum',
			'settings.station.moreSettings' => 'Mais Configurações',
			'settings.station.icomCivTroubleshootingTitle' => 'Se aparecerem duas portas seriais para o mesmo rádio',
			'settings.station.icomCivTroubleshooting' => 'Vários rádios Icom, entre eles o IC-705, apresentam **duas** portas seriais USB ao mesmo tempo (a Icom as chama de Port A e Port B), ambas configuradas como CI-V por padrão. Nem este app nem seu sistema operacional conseguem distingui-las além disso: o mesmo ID de fabricante/produto USB simplesmente aparece duas vezes, às vezes marcado aqui com o sufixo `#2`. **A Port A costuma ser a certa** — normalmente a primeira que seu sistema operacional ou navegador lista, e quando este app consegue distinguir as duas portas, ele marca essa como sugerida. Se os comandos saem e o rádio nunca responde, tente a outra porta em seguida.',
			'settings.station.civAddressTroubleshootingTitle' => 'Se o rádio nunca responde',
			'settings.station.civAddressTroubleshooting' => '- **O endereço CI-V deve ser o mesmo** do menu do rádio. Esta entrada já preenche o endereço de fábrica do modelo, mas é justamente em um rádio que compartilha um barramento CI-V que ele costuma ser alterado. Um quadro enviado ao endereço errado é ignorado em silêncio, o que parece exatamente um cabo com defeito.\n- **A velocidade deve ser a mesma** do CI-V BAUD RATE do rádio (no USB, CI-V USB Baud Rate). Coloque no rádio o mesmo número mostrado aqui, **não Auto**. Em Auto, alguns rádios, entre eles o IC-7300, conectam e depois param de responder após cerca de um minuto.\n- **Outro app pode estar usando a porta**: WSJT-X, fldigi e rigctld a mantêm aberta.',
			'settings.station.civAddressFixedSpeedTroubleshooting' => ({required Object speed}) => '- **O endereço CI-V deve ser o mesmo** do menu do rádio. Esta entrada já preenche o endereço de fábrica do modelo, mas é justamente em um rádio que compartilha um barramento CI-V que ele costuma ser alterado. Um quadro enviado ao endereço errado é ignorado em silêncio, o que parece exatamente um cabo com defeito.\n${speed}\n- **Outro app pode estar usando a porta**: WSJT-X, fldigi e rigctld a mantêm aberta.',
			'settings.station.icomUsbSpeedFollows' => '- **Não há velocidade a definir.** Por USB, este rádio fala na velocidade que o computador usar, e esta entrada sempre usa 115200, a velocidade de que o scope precisa.',
			'settings.station.ic7610UsbSpeed' => '- **Defina CI-V USB Baud Rate para 115200**, a velocidade que esta entrada sempre usa, já que o scope precisa dela — **não Auto**. Um rádio em qualquer outra velocidade responde com silêncio.',
			'settings.station.civTransceiveTitle' => 'Se o app demora a acompanhar o rádio',
			'settings.station.civTransceive' => 'Se o app leva vários segundos para mostrar uma mudança de frequência ou modo feita no rádio, ligue a configuração **CI-V Transceive** do rádio (na maioria dos modelos atuais, em SET > Connectors > CI-V). Com ela ligada, o rádio informa cada mudança no momento em que ela acontece. Com ela desligada, o app só vê uma mudança na próxima vez que pergunta, a cada poucos segundos.',
			'settings.station.ic7300Mk2Note' => '\n- O **IC-7300 MK2** vem de fábrica no endereço `B6`, não no `94` preenchido aqui — escolha a entrada IC-7300 MK2.',
			'settings.station.ic705PortNote' => '\n- O **IC-705** apresenta duas portas seriais USB, ambas com o nome do rádio. O CI-V fica na **primeira** delas, para a qual o seletor aponta sempre que consegue distinguir as duas.',
			'settings.station.ic7760PortNote' => '\n- O **IC-7760** usa CI-V na **Port A** das duas portas seriais USB que apresenta.',
			'settings.station.x6100PortNote' => '\n- O **X6100** usa CI-V na porta **DEV** — a segunda das duas portas seriais que apresenta, e é para ela que o seletor aponta.',
			'settings.station.rigctldTroubleshootingTitle' => 'Se o app não consegue conectar',
			'settings.station.rigctldTroubleshooting' => 'Isto conecta a um **daemon rigctld que você mesmo executa**, não diretamente ao rádio — o backend do Hamlib fala com o rádio e suporta centenas de modelos.\n\n- **O daemon já deve estar em execução**, ex. `rigctld -m 1035 -r /dev/ttyUSB0`. Encontre o número do modelo do seu rádio com `rigctl -l`.\n- **De outra máquina**, inicie-o com `-T 0.0.0.0`: por padrão o rigctld só aceita conexões da máquina em que está em execução.\n- **A porta** é 4532, a menos que você tenha iniciado o daemon com `-t`.\n- Depois de conectado, uma frequência ausente geralmente significa que o próprio daemon não consegue acessar o rádio. Teste com `rigctl -m 2 f` na máquina do daemon.',
			'settings.station.flrigTroubleshootingTitle' => 'Se o app não consegue conectar',
			'settings.station.flrigTroubleshooting' => 'Isto conecta a um **programa flrig que você mesmo executa**, não diretamente ao rádio — o flrig conversa com o rádio e suporta a maioria das marcas e modelos.\n\n- **O flrig já deve estar em execução**, com o rádio dele configurado e conectado.\n- **A porta** é 12345, a menos que você a tenha mudado na configuração do flrig (Config → Setup → Server).\n- **De outra máquina**, verifique se o servidor do flrig está acessível. Ele escuta em todas as interfaces, mas seu firewall pode não concordar.\n- Depois de conectado, uma frequência ausente geralmente significa que o próprio flrig não consegue acessar o rádio. Verifique se o display do flrig está acompanhando o dial.',
			'settings.station.hrdTroubleshootingTitle' => 'Se o app não consegue conectar',
			'settings.station.hrdTroubleshooting' => 'Isto conecta ao **Rig Control do Ham Radio Deluxe, em execução no seu computador**, não diretamente ao rádio — o HRD conversa com o rádio.\n\n- **O Rig Control já deve estar em execução** e conectado ao rádio.\n- **O servidor IP dele deve estar habilitado.** O Rig Control só conversa com outros programas por meio dele.\n- **A porta** é 7809, a menos que você a tenha mudado nas configurações do servidor IP.\n- **De outra máquina**, verifique se seu firewall deixa a conexão passar.\n\nEsta entrada foi escrita a partir de descrições publicadas do protocolo do HRD e não foi testada com o HRD. Se funcionar só em parte, vale a pena relatar.',
			'settings.station.n3fjpTroubleshootingTitle' => 'Se o app não consegue conectar',
			'settings.station.n3fjpTroubleshooting' => 'Isto conecta a **um programa de registro N3FJP em execução no seu computador**, não diretamente ao rádio — o N3FJP conversa com o rádio.\n\n- **A API do programa deve estar ligada**: em Settings → Application Program Interface, marque **TCP API Enabled**.\n- **A porta** é 1100, a menos que você a tenha mudado lá.\n- **O N3FJP precisa ter uma interface de rádio configurada** para acompanhar ou sintonizar o rádio. Sem ela, ele informa apenas o que é digitado na janela de entrada dele.\n- O N3FJP informa apenas banda, modo e frequência: nada de potência nem de estado de transmissão.\n\nEsta entrada foi escrita a partir da API publicada do N3FJP e não foi testada com o N3FJP. Se funcionar só em parte, vale a pena relatar.',
			'settings.station.commanderTroubleshootingTitle' => 'Se o app não consegue conectar',
			'settings.station.commanderTroubleshooting' => 'Isto conecta ao **DXLab Commander, em execução no seu computador**, não diretamente ao rádio — o Commander conversa com o rádio.\n\n- **O Commander já deve estar em execução** e conectado ao rádio.\n- **O serviço de rede dele deve estar ligado**: o botão **Net Serv** no painel Radio da janela Configuration do Commander.\n- **A porta** é 52002, a terceira porta do bloco que começa na **Base Port** do Net Serv (52000, a menos que você a tenha mudado).\n- **De outra máquina**, verifique se seu firewall deixa a conexão passar.\n\nEsta entrada foi escrita a partir das mensagens TCP publicadas do Commander e não foi testada com o Commander. Se funcionar só em parte, vale a pena relatar.',
			'settings.station.ic705TroubleshootingTitle' => 'Se o rádio nunca responde',
			'settings.station.ic705Troubleshooting' => 'O rádio tem uma **única** sessão de controle remoto. Quando o login é ignorado, quase sempre há outra coisa usando essa sessão.\n\n- **Feche qualquer outro cliente.** O wfview ou o RS-BA1 conectado ao mesmo rádio ocupa essa única sessão, e o login aqui é simplesmente ignorado enquanto isso.\n- **Verifique as configurações de rede do rádio.** O WLAN deve estar ligado, o rádio deve estar na mesma rede e a função de controle remoto (Network) dele deve estar habilitada.\n- **As portas devem corresponder** à Control Port e à Serial Port (UDP) do rádio, ou às portas redirecionadas para elas. Uma porta errada é recebida com silêncio, igual a um rádio desligado.\n- **Desligue e ligue o WLAN do rádio** se ele continuar travado. Isso resolve de forma confiável uma sessão presa no rádio.\n\nUma **senha errada é recusada explicitamente**, não recebida com silêncio. Se você chegou aqui em vez de ver uma mensagem de "rejeitado", o problema não é a senha.',
			'settings.station.icomLanTroubleshooting' => 'O rádio tem uma **única** sessão de controle remoto. Quando o login é ignorado, quase sempre há outra coisa usando essa sessão.\n\n- **Feche qualquer outro cliente.** O wfview, o RS-BA1 ou o Remote Utility da Icom conectado ao mesmo rádio ocupa essa única sessão, e o login aqui é simplesmente ignorado enquanto isso.\n- **Verifique as configurações de rede do rádio.** A porta LAN dele deve estar conectada à mesma rede deste dispositivo, o **Network Control** deve estar ligado, e o nome de usuário e a senha devem estar configurados como um usuário de rede no rádio.\n- **As portas devem corresponder** à Control Port e à Serial Port (UDP) do rádio, ou às portas redirecionadas para elas. Uma porta errada é recebida com silêncio, igual a um rádio desligado.\n- **Se conectar mas nunca responder**, o endereço CI-V aqui deve corresponder ao menu CI-V ADDRESS do rádio. Esta entrada já vem preenchida com o endereço de fábrica do modelo.\n- **Desligue e ligue o rádio** se ele continuar travado.',
			'settings.station.statusStale' => 'Sem resposta',
			_ => null,
		} ?? switch (path) {
			'settings.station.statusDisconnected' => 'Não conectado',
			'settings.station.statusConnecting' => 'Conectando…',
			'settings.station.statusDisconnecting' => 'Desconectando…',
			'settings.station.statusError' => 'Falha na conexão',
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
			'settings.station.otherEquipment' => 'Outros Equipamentos (Antenas, Manipuladores, etc.)',
			'settings.station.developmentTools' => 'Ferramentas de Desenvolvimento',
			'settings.station.newAntenna' => 'Nova Antena',
			'settings.station.newKey' => 'Novo Manipulador',
			'settings.station.newKeyer' => 'WinKeyer (K1EL ou compatível)',
			'settings.station.newMidiController' => 'Controlador MIDI',
			'settings.station.newGpsReceiver' => 'Receptor GPS (USB, Serial ou Rede)',
			'settings.station.newGpsd' => 'gpsd (GPS Daemon)',
			'settings.station.midi.name' => 'Nome',
			'settings.station.midi.device' => 'Dispositivo',
			'settings.station.midi.deviceNone' => 'Escolha um dispositivo',
			'settings.station.midi.deviceMissing' => ({required Object name}) => '${name} (não conectado)',
			'settings.station.midi.statusConnected' => 'Conectado',
			'settings.station.midi.statusWaiting' => 'Não conectado — conecte-o ou ligue-o',
			'settings.station.midi.statusNoDevice' => 'Escolha qual dispositivo é este controlador',
			'settings.station.midi.statusUnavailable' => 'O MIDI não está disponível neste dispositivo',
			'settings.station.midi.statusFailed' => ({required Object message}) => 'Não foi possível abri-lo: ${message}',
			'settings.station.midi.lastMessage' => 'Última mensagem',
			'settings.station.midi.lastNone' => 'Mova um controle para ver o que ele envia',
			'settings.station.midi.notMapped' => 'não mapeado',
			'settings.station.midi.shortcut' => ({required Object command}) => 'atalho ${command}',
			'settings.station.midi.sectionRadioA' => 'Rádio A',
			'settings.station.midi.sectionRadioB' => 'Rádio B',
			'settings.station.midi.radioBNeedsSo2r' => 'Os controles do Rádio B só atuam enquanto o SO2R está ligado.',
			'settings.station.midi.sectionKeying' => 'Mensagens',
			'settings.station.midi.learn' => 'Aprender',
			'settings.station.midi.learning' => 'Mova um controle…',
			'settings.station.midi.clear' => 'Apagar',
			'settings.station.midi.unmapped' => '—',
			'settings.station.midi.needsButton' => 'Precisa de um botão ou pad — tente outro',
			'settings.station.midi.needsEncoder' => 'Precisa de um knob que envie CC — tente outro',
			'settings.station.midi.needsFader' => 'Precisa de um knob ou controle deslizante — tente outro',
			'settings.station.midi.coding' => 'Codificação',
			'settings.station.midi.codings.relative' => 'Relativo (auto)',
			'settings.station.midi.codings.twos' => 'Relativo (complemento de dois)',
			'settings.station.midi.codings.offset64' => 'Relativo (deslocamento 64)',
			'settings.station.midi.codings.sign' => 'Relativo (bit de sinal)',
			'settings.station.midi.codings.absolute' => 'Knob absoluto',
			'settings.station.midi.step' => 'Passo',
			'settings.station.midi.stepCw' => 'Passo em CW',
			'settings.station.midi.pttHold' => 'Manter pressionado',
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
			'settings.station.midi.targets.bandUp' => 'Banda Acima',
			'settings.station.midi.targets.bandDown' => 'Banda Abaixo',
			'settings.station.midi.targets.modeNext' => 'Próximo Modo',
			'settings.station.midi.targets.passbandLow' => 'Borda Inferior da Banda Passante',
			'settings.station.midi.targets.passbandHigh' => 'Borda Superior da Banda Passante',
			'settings.station.midi.targets.afGain' => 'Ganho de AF',
			'settings.station.midi.targets.rfGain' => 'Ganho de RF',
			'settings.station.midi.targets.mute' => 'Mudo',
			'settings.station.midi.targets.message' => ({required Object n}) => 'Mensagem ${n}',
			'settings.station.midi.targets.stop' => 'Parar Transmissão',
			'settings.station.midi.ignored.noRadio' => 'nenhum rádio',
			'settings.station.midi.ignored.so2rOff' => 'o SO2R está desligado',
			'settings.station.midi.ignored.dataMode' => 'não sintoniza em modo Digital',
			'settings.station.midi.ignored.noPtt' => 'este rádio não tem PTT que o app possa acionar',
			'settings.station.midi.ignored.notPhone' => 'o PTT só é acionado em modos de Fonia',
			'settings.station.midi.ignored.keyedElsewhere' => 'já acionado por outra origem — deixado como está',
			'settings.station.midi.ignored.unsupported' => 'o rádio não informa isso',
			'settings.station.midi.ignored.noMovement' => 'nenhum movimento',
			'settings.station.midi.ignored.muteNeedsAf' => 'este rádio silencia pelo ganho de AF — mova antes o controle Ganho de AF uma vez',
			'settings.station.keyViaRadio' => ({required Object radio}) => 'Keyer CAT em ${radio}',
			'settings.station.keyOnDevice' => ({required Object device}) => 'Manipulador em ${device}',
			'settings.station.trackStationInfo' => 'Registrar Informações da Estação em cada QSO',
			'settings.station.includeStationInfoInAdif' => 'Incluir nas exportações ADIF',
			'settings.station.whatToTrack' => 'O que registrar?',
			'settings.station.trackFieldRig' => 'Rádio',
			'settings.station.trackFieldPower' => 'Potência',
			'settings.station.watts' => 'Watts',
			'settings.station.trackFieldAntenna' => 'Antena',
			'settings.station.trackFieldKey' => 'Manipulador de CW',
			'settings.station.placeholderConnectDelay' => 'Atraso de conexão (ms)',
			'settings.station.placeholderConnectDelayDescription' => 'Quanto tempo leva o handshake simulado. Em branco ou 0 conecta na hora.',
			'settings.station.placeholderDropAfter' => 'Cair após (segundos)',
			'settings.station.placeholderDropAfterDescription' => 'Fecha a conexão sozinho, para testar o caminho de reconexão. Em branco ou 0 nunca cai.',
			'settings.station.placeholderFailConnect' => 'Sempre falhar ao conectar',
			'settings.station.placeholderConnectFailure' => 'Este equipamento foi instruído a recusar a conexão',
			'settings.station.placeholderFreq' => 'Frequência (kHz)',
			'settings.station.placeholderFreqDescription' => 'Onde este rádio começa. Depois, ele informa de volta o que o app sintonizar nele.',
			'settings.station.placeholderMode' => 'Modo',
			'settings.station.placeholderModeDescription' => 'O modo em que este rádio começa, ex. USB, CW, FT8.',
			'settings.station.placeholderPower' => 'Potência (watts)',
			'settings.station.placeholderPurpose' => 'Use este rádio para registrar nos logs qual rádio você está usando',
			'settings.station.placeholderReplyDelay' => 'Atraso de resposta (ms)',
			'settings.station.placeholderReplyDelayDescription' => 'Quanto tempo este rádio leva para informar de volta uma alteração. Em branco ou 0 responde na hora.',
			'settings.station.cwKeyerField' => 'Keyer de CW via CAT',
			'settings.station.cwKeyerFieldDescription' => 'Se este rádio manipula CW a partir de texto via CAT. Desligado para um rádio que o app não conhece.',
			'settings.station.voiceMemories' => 'Memórias de voz',
			'settings.station.voiceMemoriesDescription' => 'Quantas memórias de voz o rádio reproduz via CAT. 0 para nenhuma.',
			'settings.station.voiceMemoriesInvalid' => 'Um número inteiro, 0 ou mais',
			'settings.station.provides' => 'Fornece',
			'settings.station.providesScope' => 'Scope de Banda',
			'settings.station.providesKeyer' => 'Keyer de CW',
			'settings.station.providesVoice' => 'Keyer de Voz',
			'settings.station.providesSwitch' => 'Chave de Antenas',
			'settings.station.providesRotator' => 'Rotor',
			'settings.station.providesAudioMixer' => 'Mixer de Áudio',
			'settings.station.providesSo2rController' => 'Controlador SO2R',
			'settings.station.providesAntenna' => 'Antena',
			'settings.station.providesKey' => 'Manipulador de CW',
			'settings.station.yaesuMeterCapture' => 'Capturar leituras dos medidores',
			'settings.station.yaesuBinaryMeterCaptureDescription' => 'Lê o medidor de potência de saída e o indicador de ROE alta do rádio durante a transmissão e grava os valores brutos no log. Serve para montar a escala que a Yaesu não publica — os valores não são mostrados como medidores.',
			'settings.station.kenwoodMeterCaptureDescription' => 'Lê o S-meter do rádio durante a recepção e os medidores de potência, ROE, COMP e ALC durante a transmissão, e grava os valores brutos no log. Serve para montar as escalas que a Kenwood não publica.',
			'settings.station.yaesuMeterCaptureDescription' => 'Lê os medidores de PO, ROE e ALC do rádio durante a transmissão e grava os valores brutos no log. Serve para montar a escala que a Yaesu não publica — os valores não são mostrados como medidores.',
			'settings.station.telemetryInterval' => 'Intervalo de leitura dos medidores (ms)',
			'settings.station.telemetryIntervalDescription' => 'Com que frequência ler os medidores do rádio enquanto ele transmite. Deixe em branco para o mais rápido que esta conexão suporta, até 200 ms.',
			'settings.station.telemetryIntervalInvalid' => ({required Object min, required Object max}) => 'Um número inteiro de milissegundos, de ${min} a ${max}',
			'settings.station.pollInterval' => 'Intervalo de consulta em repouso (ms)',
			'settings.station.pollIntervalDescription' => ({required Object fallback}) => 'Com que frequência perguntar ao rádio a frequência e o modo enquanto nenhum dos dois muda. Deixe em branco para ${fallback} ms.',
			'settings.station.pollIntervalInvalid' => ({required Object min, required Object max}) => 'Um número inteiro de milissegundos, de ${min} a ${max}',
			'settings.station.ratedPower' => 'Potência nominal (W)',
			'settings.station.ratedPowerDescription' => 'O que este rádio entrega com excitação máxima. O programa SDR dele define a potência como uma fração desse valor. Deixe em branco para 100 W.',
			'settings.station.ratedPowerInvalid' => ({required Object max}) => 'Um número inteiro de watts, de 1 a ${max}',
			'settings.station.advancedSettings' => 'Configurações Avançadas',
			'settings.station.placeholderSwr' => 'Leitura de ROE',
			'settings.station.placeholderSwrDescription' => 'O que este rádio informa no medidor de ROE durante a transmissão. Acima de 1,8, o painel avisa.',
			'settings.station.placeholderSwrInvalid' => 'Um número, 1 ou mais',
			'settings.station.keyerNone' => 'Nenhum',
			'settings.station.cwDialect' => 'Dialeto de manipulação CW',
			'settings.station.cwDialectDescription' => 'Qual formato do comando KY este rádio aceita. Nenhum significa sem manipulação CW via CAT.',
			'settings.station.cwDialectKenwood' => 'Kenwood (KY, preenchido até 24)',
			'settings.station.cwDialectElecraft' => 'Elecraft (KY texto)',
			'settings.station.voiceDialect' => 'Dialeto do keyer de voz',
			'settings.station.voiceDialectDescription' => 'Como este rádio reproduz suas memórias de voz via CAT. Nenhum significa sem memórias de voz via CAT. Com um dialeto e sem quantidade, vale a quantidade padrão do dialeto.',
			'settings.station.voiceDialectPb' => 'Kenwood (PB, estilo TS-590)',
			'settings.station.voiceDialectK4' => 'Elecraft K4 (PB e DA)',
			'settings.station.voiceDialectKx' => 'Elecraft KX2/KX3 (toques de botão)',
			'settings.station.voiceDialectK3' => 'Elecraft K3/K3S com KDVR3 (toques de botão)',
			'settings.station.placeholderDiagnostic' => 'Simulado',
			'settings.station.placeholderWholeNumberInvalid' => 'Deve ser um número inteiro, 0 ou mais',
			'settings.station.placeholderFreqInvalid' => 'Deve ser uma frequência em kHz, maior que zero',
			'settings.station.placeholderModeInvalid' => 'Deve ser um nome de modo, ex. USB, CW, FT8',
			'settings.station.simulatedSwitchAntennas' => 'Antenas',
			'settings.station.simulatedSwitchRadios' => 'Portas de rádio',
			'settings.station.simulatedSwitchCountInvalid' => ({required Object min, required Object max}) => 'Um número inteiro, de ${min} a ${max}',
			'settings.station.switchLayout' => 'Layout',
			'settings.station.switchLayoutDescription' => 'Em qual lado da chave seus rádios estão conectados.',
			'settings.station.switchLayoutRequired' => 'Escolha como a chave está ligada',
			'settings.station.switchCommandRefused' => ({required Object command, required Object code}) => 'A chave recusou "${command}" (erro ${code})',
			'settings.station.switchBusyTransmitting' => 'Essa porta está transmitindo — antena não alterada',
			'settings.station.switchNoAntenna' => 'Nenhuma',
			'settings.station.switchLayoutSides' => ({required Object antennas, required Object radios}) => '${antennas} Antenas, ${radios} Rádios',
			'settings.station.switchLayoutSidesOneRadio' => ({required Object antennas}) => '${antennas} Antenas, 1 Rádio',
			'settings.station.switchLayoutSidesOneAntenna' => ({required Object radios}) => '1 Antena, ${radios} Rádios',
			'settings.station.switchCommonPort' => 'Comum',
			'settings.station.dcnAddress' => 'Endereço do dispositivo',
			'settings.station.dcnAddressDescription' => 'O endereço definido nas chaves DIP do módulo. Um módulo de relé coaxial sai de fábrica com 2.',
			'settings.station.dcnAddressRequired' => 'Deve ser um endereço de dispositivo de 1 a 99',
			'settings.station.switchPortLabel' => ({required Object port}) => 'Porta ${port}',
			'settings.station.switchPortAutoHint' => 'segue os dados de banda',
			'settings.station.switchPortTransmittingHint' => 'transmitindo — não é possível mudar agora',
			'settings.station.switchCurrentStateHeader' => 'Estado Atual',
			'settings.station.switchCurrentStateDescription' => 'Em qual antena cada porta de rádio está agora. As alterações têm efeito imediato.',
			'settings.station.switchWiringHeader' => 'Ligações',
			'settings.station.switchWiringDescription' => 'Dê a cada porta de antena o nome pelo qual você a conhece e escolha qual das suas antenas está nela.',
			'settings.station.switchPortNamePlaceholder' => 'O nome que você dá a ela',
			'settings.station.switchPortAntenna' => 'Antena',
			'settings.station.switchPortInhibitedHint' => 'transmissão inibida',
			'settings.station.rotatorAxes' => 'Eixos',
			'settings.station.rotatorAxesDescription' => 'Se o rotor gira só em azimute, ou também em elevação (um G-5500 ou similar).',
			'settings.station.rotatorAxesAzimuth' => 'Só azimute',
			'settings.station.rotatorAxesAzimuthElevation' => 'Azimute e elevação',
			'settings.station.rotatorAzimuthOffset' => 'Deslocamento de azimute',
			'settings.station.rotatorAzimuthOffsetDescription' => 'Graus a somar ao que o controlador lê, quando o zero dele não é o norte verdadeiro. Os giros são corrigidos de acordo.',
			'settings.station.rotatorElevationOffset' => 'Deslocamento de elevação',
			'settings.station.rotatorAzimuthMin' => 'Azimute mínimo',
			'settings.station.rotatorAzimuthMax' => 'Azimute máximo',
			'settings.station.rotatorAzimuthMaxDescription' => 'Nos graus do próprio controlador. Acima de 360 para um rotor com sobreposição, que então faz o giro mais curto.',
			'settings.station.rotatorElevationMin' => 'Elevação mínima',
			'settings.station.rotatorElevationMax' => 'Elevação máxima',
			'settings.station.rotatorElevationMaxDescription' => 'Nos graus do próprio controlador. Acima de 90 para um rotor que passa do zênite.',
			'settings.station.rotatorDegreesInvalid' => ({required Object min, required Object max}) => 'Graus inteiros, de ${min} a ${max}',
			'settings.station.rotatorLimitsInvalid' => 'O limite mínimo tem que ser menor que o máximo',
			'settings.station.rotatorPollInterval' => 'Intervalo de consulta (ms)',
			'settings.station.rotatorPollIntervalDescription' => ({required Object fallback}) => 'Com que frequência perguntar ao rotor para onde ele aponta. Deixe em branco para ${fallback} ms.',
			'settings.station.rotatorAxesRequired' => 'Escolha em quais eixos o rotor gira',
			'settings.station.rotatorRefused' => 'O controlador recusou um comando. Verifique se ele está no modo GS-232.',
			'settings.station.buddihexStuck' => 'O mastro parou de girar antes de chegar aonde foi enviado por último. Verifique se há algo no caminho e depois gire-o mais de 5° de onde está para que este aviso desapareça.',
			'settings.station.buddihexCompassMissing' => 'O controlador do rotor não encontra a bússola dele. Verifique a ligação da bússola à placa do controlador.',
			'settings.station.buddihexCompassNotReady' => 'A bússola do rotor ainda não está pronta. Desligue e ligue o controlador se isso não se resolver.',
			'settings.station.buddihexCompassCalibration' => 'A bússola do rotor falhou na verificação de calibração quando o controlador iniciou. Desligue e ligue o controlador para verificá-la novamente.',
			'settings.station.buddihexFault' => 'O controlador do rotor informa uma falha na bússola dele.',
			'settings.station.buddihexTroubleshooting' => 'O controlador do rotor BuddiHex responde por WiFi, na porta UDP 4210:\n\n- **Na rede WiFi própria dele**, a que ele cria até ser configurado (com o nome ESP- e seis letras e dígitos), o endereço dele é 192.168.4.1. Entre nessa rede com este dispositivo primeiro.\n- **No seu WiFi**, depois de inseri-lo na página web do controlador, use o endereço que seu roteador deu a ele: a lista de dispositivos do roteador mostra o controlador como ESP- e as mesmas seis letras e dígitos.\n- **Calibre a direção dele sempre que ligá-lo**: aponte a antena para o norte verdadeiro e pressione Calibrate North na página web do controlador. Ele esquece a calibração quando é desligado e, até ser calibrado, informa a direção magnética da bússola.\n- **Em um Mac, iPhone ou iPad**, o Ham2K Power Logger precisa de acesso à Rede Local (Ajustes → Privacidade e Segurança → Rede Local).',
			'settings.station.rotctldRefused' => ({required Object code}) => 'O rotctld recusou o comando (erro ${code} do Hamlib).',
			'settings.station.rotctldReadFailed' => ({required Object code}) => 'O rotctld não conseguiu ler para onde o rotor aponta (erro ${code} do Hamlib).',
			'settings.station.rotctldPastLimits' => ({required Object code}) => 'O rotctld recusou essa direção por estar além dos limites do rotor (erro ${code} do Hamlib). Verifique os limites com que o rotctld foi iniciado.',
			'settings.station.rotctldTimedOut' => ({required Object code}) => 'O rotctld não recebeu resposta do rotor (erro ${code} do Hamlib). Verifique a conexão do rotor com o computador que executa o rotctld.',
			'settings.station.rotctldUnreadable' => 'Algo responde nesta porta, mas não como o rotctld. Verifique o host e a porta.',
			'settings.station.rotctldTroubleshooting' => 'Isto conecta a um **daemon rotctld que você mesmo executa**, não diretamente ao rotor — o backend do Hamlib conversa com o controlador e suporta a maioria deles.\n\n- **O daemon já deve estar em execução**, ex. `rotctld -m 601 -r /dev/ttyUSB0` para um GS-232A. Descubra o número do modelo do seu controlador com `rotctl -l`.\n- **De outra máquina**, libere a porta 4533 no firewall dessa máquina. O rotctld escuta em todos os endereços, a menos que seja iniciado com `-T`.\n- **A porta** é 4533, a menos que você tenha iniciado o daemon com `-t`.\n- **O PstRotator** também responde, com o **Gpredict** selecionado como tracker e o Tracking ligado.\n- Os giros vão só até os limites que o rotctld impõe, e que ele mesmo informa — defina-os com `-C min_az=…,max_az=…` ao iniciá-lo. Os deslocamentos aqui são para um controlador cujo zero não é o norte verdadeiro.',
			'settings.station.connectionRouted' => ({required Object port, required Object antenna}) => '${port}: ${antenna}',
			'settings.station.connectionDevices' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} dispositivo', other: '${count} dispositivos', ), 
			'settings.station.gpsFix' => ({required Object grid, required Object satellites}) => '${grid} · ${satellites}',
			'settings.station.gpsSearching' => 'Procurando satélites',
			'settings.station.gpsSearchingWith' => ({required Object satellites}) => 'Procurando · ${satellites}',
			'settings.station.gpsSatellites' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} satélite', other: '${count} satélites', ), 
			'settings.station.everywareUser' => 'Usuário',
			'settings.station.everywareUserDescription' => 'Só quando o servidor pede login. Caso contrário, deixe em branco.',
			'settings.station.everywarePassword' => 'Senha',
			'settings.station.everywareNeedsLogin' => 'Este servidor pede usuário e senha.',
			'settings.station.everywareLoginRefused' => 'O servidor recusou este usuário e senha.',
			'settings.station.everywareServerOffline' => 'Conecte primeiro o servidor Everyware dele.',
			'settings.station.everywareRotorUnreachable' => 'O servidor não consegue acessar o controlador deste rotor.',
			'settings.station.everywareDeviceGone' => 'O servidor não tem mais este dispositivo.',
			'settings.station.everywareNoDirectionOpen' => 'Todas as direções estão bloqueadas por outra chave.',
			'settings.station.everywarePositionLocked' => ({required Object position}) => 'Outra chave está bloqueando ${position}.',
			'settings.station.everywareDevicesHeader' => 'Dispositivos',
			'settings.station.everywareDevicesDescription' => 'Cada um que for ligado vira um equipamento próprio, nesta lista e em todos os painéis. Desligar um o remove.',
			'settings.station.everywareDevicesDisconnected' => 'Conecte para ver os rotores e as chaves deste servidor.',
			'settings.station.everywareDevicesLastSeen' => 'Não conectado: estes são os que o servidor tinha na última conexão.',
			'settings.station.everywareKindRotor' => 'Rotor',
			'settings.station.everywareKindSwitch' => 'Chave',
			'settings.station.everywareKindMap' => 'Chave direcional',
			'settings.station.everywareKindBand' => 'Chave de banda',
			'settings.station.everywareKindBank' => 'Banco de chaves liga/desliga, ainda não suportado',
			'settings.station.everywareKindStack' => 'Stack, ainda sem suporte',
			'settings.station.everywareFollowHeader' => 'Comutação Automática',
			'settings.station.everywareFollowRadio' => 'Seguindo',
			'settings.station.everywareFollowRadioA' => 'Rádio A',
			'settings.station.everywareFollowRadioB' => 'Rádio B (SO2R)',
			'settings.station.everywareFollowBand' => 'Seguir a banda do rádio',
			'settings.station.everywareFollowBandDescription' => 'Escolhe a posição que cobre a frequência do rádio principal sempre que ela muda. Quem compartilha a estação também vê a comutação.',
			'settings.station.everywareFollowBearing' => 'Apontar para a estação sendo trabalhada',
			'settings.station.everywareFollowBearingDescription' => 'Escolhe a direção mais próxima da estação no campo de indicativo sempre que ele muda. Quem compartilha a estação também vê a comutação.',
			'settings.station.everywareTroubleshooting' => 'Isto se conecta a um **servidor GH Everyware**, o programa que compartilha pela rede os rotores e as chaves de antenas Green Heron de uma estação.\n\n- **Porta** é 17220, a menos que o servidor tenha sido configurado em outra. De fora da rede da estação, o roteador precisa encaminhar essa porta para o computador do servidor.\n- **Usuário e senha** só quando o servidor está com a autenticação de usuários ligada. Caso contrário, deixe os dois em branco.\n- **O servidor aceita um número limitado de clientes**, quatro, a menos que configurado de outra forma. Quando ele estiver cheio, feche outro cliente e conecte novamente.\n- Depois de conectado, marque os rotores e as chaves que você quer em **Dispositivos**. Cada um se torna um equipamento próprio, nesta lista e em todos os painéis.\n- **Outros operadores podem compartilhar a estação.** Girar um rotor ou comutar uma antena aqui muda para todos.',
			'settings.station.pstRotatorTroubleshooting' => 'O PstRotator só responde depois de configurado para isso e, caso contrário, não diz absolutamente nada:\n\n- **Ligue o UDP Control** no menu Setup do PstRotator.\n- **Use a mesma porta**: Communication → UDP Control Port, 12000 a menos que tenha sido alterada. O PstRotator responde na porta seguinte (12001), que precisa estar livre neste dispositivo.\n- **Conecte o PstRotator ao controlador dele.** Enquanto isso não acontece, ele não responde nada por UDP.\n- **Libere-o no firewall** do PC que executa o PstRotator, e neste dispositivo, que escuta as respostas.\n- **Em um Mac, iPhone ou iPad**, o Ham2K Power Logger precisa de acesso à Rede Local (Ajustes → Privacidade e Segurança → Rede Local).',
			'settings.station.rotatorCurrentStateHeader' => ({required Object position}) => 'Estado Atual: ${position}',
			'settings.station.rotatorDisconnected' => 'desconectado',
			'settings.station.rotatorAzimuthReading' => ({required Object degrees}) => '${degrees}° de azimute',
			'settings.station.rotatorAzimuthReadingShort' => ({required Object degrees}) => '${degrees}° az',
			'settings.station.rotatorElevationReading' => ({required Object degrees}) => '${degrees}° de elevação',
			'settings.station.rotatorElevationReadingShort' => ({required Object degrees}) => '${degrees}° el',
			'settings.station.rotatorNoReading' => 'Aguardando o controlador informar a posição…',
			'settings.station.rotatorNotResponding' => 'sem resposta',
			'settings.station.rotatorHeldAtLimit' => ({required Object heading}) => 'Girando para ${heading}, até onde os limites deste rotor permitem',
			'settings.station.rotatorTargetAzimuth' => 'Girar para o azimute',
			'settings.station.rotatorTargetAzimuthShort' => 'Girar para az',
			'settings.station.rotatorTargetElevation' => 'Girar para a elevação',
			'settings.station.rotatorTargetElevationShort' => 'Girar para el',
			'settings.station.rotatorAzimuthInvalid' => 'Deve ser de 0 a 360',
			'settings.station.rotatorElevationInvalid' => 'Deve ser de 0 a 180',
			'settings.station.rotatorTurn' => 'Girar',
			'settings.station.rotatorStop' => 'Parar',
			'settings.station.amplifierDisconnected' => 'Desconectado',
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
			'settings.station.amplifierWaiting' => 'Aguardando informações do amplificador…',
			'settings.station.amplifierHeldOn' => 'Mantido ligado por este computador. A chave de energia dele não consegue desligá-lo enquanto isso durar: use Desligar.',
			'settings.station.amplifierKeyOperate' => 'Operar',
			'settings.station.amplifierKeyStandby' => 'Standby',
			'settings.station.amplifierKeyTune' => 'Sintonizar',
			'settings.station.amplifierKeyAntenna' => 'Antena',
			'settings.station.amplifierKeyInput' => 'Entrada',
			'settings.station.amplifierKeyLevel' => 'Nível de Potência',
			'settings.station.amplifierKeyBandDown' => 'Banda Abaixo',
			'settings.station.amplifierKeyBandUp' => 'Banda Acima',
			'settings.station.amplifierPowerOn' => 'Ligar',
			'settings.station.amplifierPowerOff' => 'Desligar',
			'settings.station.amplifierPowerUnsupported' => 'Esta conexão não consegue ligar o amplificador. Para isso é preciso a linha DTR da porta do próprio amplificador, em um computador.',
			'settings.station.amplifierPowerFailed' => 'A porta não deixou mudar a linha DTR.',
			'settings.station.amplifierPowerDisconnected' => 'Não conectado, então nada foi enviado ao amplificador.',
			'settings.station.amplifierWarnings.amplifierAlarm' => 'Alarme do amplificador',
			'settings.station.amplifierWarnings.noAntenna' => 'Nenhuma antena selecionada',
			'settings.station.amplifierWarnings.antennaSwr' => 'ROE alta na antena',
			'settings.station.amplifierWarnings.noBand' => 'Nenhuma banda válida',
			'settings.station.amplifierWarnings.powerLimit' => 'Limite de potência excedido',
			'settings.station.amplifierWarnings.overheating' => 'Superaquecimento',
			'settings.station.amplifierWarnings.tunerUnavailable' => 'Acoplador indisponível',
			'settings.station.amplifierWarnings.tuningWithoutPower' => 'Sintonia sem potência',
			'settings.station.amplifierWarnings.tunerBypassed' => 'Acoplador em bypass',
			'settings.station.amplifierWarnings.heldByRemote' => 'Mantido ligado remotamente',
			'settings.station.amplifierWarnings.combinerOverheating' => 'Superaquecimento do combinador',
			'settings.station.amplifierWarnings.combinerFault' => 'Falha no combinador',
			'settings.station.amplifierWarnings.generic' => 'Aviso',
			'settings.station.amplifierAlarms.swr' => 'ROE acima do limite',
			'settings.station.amplifierAlarms.protection' => 'Proteção acionada',
			'settings.station.amplifierAlarms.overdrive' => 'Excitação excessiva na entrada',
			'settings.station.amplifierAlarms.overheating' => 'Superaquecimento',
			'settings.station.amplifierAlarms.combinerFault' => 'Falha no combinador',
			'settings.station.amplifierAlarms.generic' => 'Desarmado',
			'settings.station.configUnreadable' => 'Não foi possível ler as configurações salvas deste rádio. Abra as configurações dele e insira-as novamente, ou remova-o e adicione-o de novo.',
			'settings.station.serialUnavailableHere' => 'As portas seriais não estão disponíveis no iPhone nem no iPad. Conecte este rádio por Bluetooth ou pela rede.',
			'settings.station.transportUnavailableHere' => 'A conexão deste rádio não está disponível neste dispositivo.',
			'settings.station.autoConnectHeld' => 'Este app parou de responder na última vez que se conectou a este rádio, então desta vez não se conectou sozinho. Pressione Conectar para tentar novamente.',
			'settings.offlineData.title' => 'Dados Offline',
			'settings.offlineData.noFiles' => 'Nenhum arquivo de dados',
			'settings.offlineData.noFilesDescription' => 'Habilite extensões de atividade ou de consulta para baixar os dados offline delas aqui.',
			'settings.offlineData.refresh' => 'Atualizar',
			'settings.offlineData.refreshing' => 'Atualizando…',
			'settings.offlineData.updateAll' => 'Atualizar Todos',
			'settings.offlineData.updatingAll' => 'Atualizando todos os arquivos de dados…',
			'settings.offlineData.neverDownloaded' => 'Nunca baixado',
			'settings.offlineData.updatedJustNow' => 'Atualizado agora mesmo',
			'settings.offlineData.updatedDaysAgo' => ({required Object days}) => 'Atualizado ${days}d atrás',
			'settings.offlineData.updatedDaysHoursAgo' => ({required Object days, required Object hours}) => 'Atualizado ${days}d ${hours}h atrás',
			'settings.offlineData.updatedHoursAgo' => ({required Object hours}) => 'Atualizado ${hours}h atrás',
			'settings.offlineData.updatedHoursMinutesAgo' => ({required Object hours, required Object minutes}) => 'Atualizado ${hours}h ${minutes}min atrás',
			'settings.offlineData.updatedMinutesAgo' => ({required Object minutes}) => 'Atualizado ${minutes}min atrás',
			'settings.offlineData.lastDownloadRefused' => ({required Object imported, required Object existing}) => 'O último download tinha apenas ${imported} de ${existing} registros e não foi usado. Atualize para aceitá-lo.',
			'settings.offlineData.extensionsSection' => 'Extensões',
			'settings.profiles.notSet' => 'Não definido',
			'settings.profiles.personalInfo' => 'Informações Pessoais',
			'settings.profiles.personalInfoNote' => 'Isto pode ser incluído nos logs gerados quando for relevante para envios',
			'settings.profiles.name' => 'Nome',
			'settings.profiles.email' => 'Email',
			'settings.profiles.club' => 'Clube',
			'settings.profiles.arrlSection' => 'Seção ARRL',
			'settings.profiles.racSection' => 'Seção RAC',
			'settings.profiles.section' => 'Seção',
			'settings.search.clear' => 'Apagar',
			'settings.search.hint' => 'Pesquisar preferências',
			'settings.developer.developerModeDescription' => 'Habilite avisos de desenvolvedor, logs de depuração e ferramentas.',
			'settings.developer.experiments' => 'Experimentos',
			'settings.developer.showIdleMetrics' => 'Mostrar métricas de ociosidade',
			'settings.developer.showIdleMetricsDescription' => 'Mostre na barra de status o quanto o motor de extensões ficou ocioso no último segundo. Toque nela para ver as médias de 10 e 60 segundos.',
			'settings.developer.idleMetricsReadout' => ({required Object percent}) => '${percent}% ocioso',
			'settings.developer.idleMetricsAverages' => 'Média de ociosidade:',
			'settings.developer.idleMetricsWindow' => ({required Object seconds, required Object percent}) => '${seconds}s ${percent}%',
			'settings.developer.experimentsEnabled' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} habilitado', other: '${count} habilitados', ), 
			'settings.developer.patchTrack' => 'Canal de Patches de Código',
			'settings.developer.patchTrackDescription' => 'Qual canal de patches de código, distribuídos pela internet, este dispositivo segue. Canais mais ousados recebem as correções antes, e menos testadas. Os patches de código são aplicados na próxima reinicialização.',
			'settings.developer.trackStable' => 'Estável',
			'settings.developer.trackUnstable' => 'Instável',
			'settings.developer.trackBleeding' => 'Experimental',
			'settings.developer.checkingTrack' => ({required Object track}) => 'Verificando se há patch de código em "${track}"…',
			'settings.developer.patchDownloaded' => 'Patch de código baixado — reinicie o app para aplicá-lo.',
			'settings.developer.noNewPatch' => ({required Object track}) => 'Nenhum patch de código novo em "${track}".',
			'settings.developer.noPatchInstalled' => 'Nenhum patch de código instalado — executando o binário original da build.',
			'settings.developer.runningPatch' => ({required Object patch}) => 'Executando o patch de código #${patch}.',
			'settings.developer.deepLinks' => 'Deep links',
			'settings.developer.registerUrlSchemes' => 'Registrar esquemas de URL',
			'settings.developer.registerUrlSchemesDescription' => 'Permita que links com.ham2k:// abram esta cópia do app',
			'settings.developer.registerUrlSchemesDone' => 'Esta cópia agora abre links com.ham2k://',
			'settings.developer.registerUrlSchemesFailed' => ({required Object error}) => 'Não foi possível registrar: ${error}',
			'settings.developer.diagnostics' => 'Diagnósticos',
			'settings.developer.importExport' => 'Importar / Exportar',
			'settings.developer.systemInformation' => 'Informações do Sistema',
			'settings.developer.appVersion' => 'Versão do App',
			'settings.developer.dataFolder' => 'Pasta de Dados',
			'settings.developer.worktree' => 'Worktree',
			'settings.developer.launchedAt' => 'Iniciado',
			'settings.developer.loading' => '(carregando…)',
			'settings.developer.panelLoadFailed' => 'Não foi possível carregar este painel de configurações.',
			'settings.developer.extDevServer' => 'Servidor de Desenvolvimento de Extensões',
			'settings.developer.extensionSettings' => 'Configurações de Extensões',
			'settings.developer.extDevServerDescription' => 'Carregue extensões de um servidor de desenvolvimento na sua rede e recarregue-as conforme você salva.',
			'settings.developer.extDevServerAddress' => 'Endereço do servidor',
			'settings.developer.extDevServerHint' => '192.168.1.20:8787',
			'settings.developer.extDevServerConnect' => 'Conectar',
			'settings.developer.extDevServerDisconnect' => 'Desconectar',
			'settings.developer.extDevServerConnecting' => 'Conectando…',
			'settings.developer.extDevServerConnected' => ({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Servindo ${count} extensão: ${keys}', other: 'Servindo ${count} extensões: ${keys}', ), 
			'settings.developer.extDevServerDisconnected' => 'Não conectado',
			'settings.developer.extDevServerLastReload' => ({required Object key, required Object time}) => 'Última recarga: ${key} às ${time}',
			'settings.developer.extDevServerBuildErrors' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} extensão com falha na build', other: '${count} extensões com falha na build', ), 
			'settings.developer.extDevServerRefused' => ({required Object reasons}) => 'Não carregado do servidor: ${reasons}',
			'settings.developer.extDevLink' => 'Ferramentas de desenvolvimento neste computador',
			'settings.developer.extDevLinkListening' => ({required Object port}) => 'O h2kext-dev, executado na pasta de uma extensão, pede aqui para carregá-la (porta ${port}).',
			'settings.developer.extDevLinkStarting' => 'Preparando para escutar as ferramentas de desenvolvimento…',
			'settings.developer.extDevLinkUnavailable' => ({required Object ports}) => 'As ferramentas de desenvolvimento não conseguem acessar este app: as portas ${ports} estão todas ocupadas.',
			'settings.developer.extDevLinkPortTaken' => ({required Object port}) => 'As ferramentas de desenvolvimento não conseguem acessar este app: a porta ${port} está ocupada.',
			'settings.developer.extDevLinkFailed' => ({required Object error}) => 'As ferramentas de desenvolvimento não conseguem acessar este app: ${error}',
			'settings.developer.extDevLinkConnection' => ({required Object tool, required Object keys}) => '${tool}: ${keys}',
			'settings.developer.extDevLinkTitle' => ({required Object tool}) => 'Executar uma extensão a partir de ${tool}?',
			'settings.developer.extDevLinkBody' => ({required Object tool, required Object keys, required Object dir}) => '${tool} está pedindo para carregar ${keys} de ${dir}, e recarregar conforme você salva.',
			'settings.developer.extDevLinkWarning' => 'Ela fica em execução até o app ser fechado, com tudo o que uma extensão instalada pode fazer. Permita apenas se foi você quem a iniciou.',
			'settings.developer.extDevLinkAllow' => 'Permitir',
			'settings.developer.extDevLinkDeny' => 'Não Permitir',
			'settings.developer.catalog' => 'Catálogo de Extensões',
			'settings.developer.catalogSearchTracks' => 'Canais de Pesquisa do Catálogo',
			'settings.developer.catalogSearchStable' => 'Apenas Estável',
			'settings.developer.catalogSearchUnstable' => 'Instável ou melhor',
			'settings.developer.catalogSearchBleeding' => 'Experimental ou melhor',
			'settings.about.notices' => 'Avisos e Mensagens',
			'settings.about.noticesDescription' => 'Anúncios e mensagens de status',
			'settings.about.releaseNotes' => 'Notas de Versão',
			'settings.about.copiedVersion' => 'Detalhes da versão copiados para a área de transferência',
			'settings.about.credits' => 'Créditos',
			'settings.about.creditsDescription' => 'As pessoas que fazem este app',
			'settings.credits.title' => 'Créditos',
			'settings.credits.createdBy' => ({required Object callsign}) => 'Criado por ${callsign}',
			'settings.credits.openSource' => ({required Object app}) => '${app} é Código Aberto',
			'settings.credits.checkOutCode' => 'Confira o código e contribua no GitHub!',
			'settings.credits.teamPoLo' => 'Equipe PoLo',
			'settings.credits.creator' => 'Criador & Desenvolvedor Principal',
			'settings.credits.developer' => 'Desenvolvedor',
			'settings.credits.leadSupport' => 'Líder de Suporte e Documentação',
			'settings.credits.moreContributors' => 'Mais colaboradores',
			'settings.credits.codeContributor' => ({required Object contributions}) => 'Contribuinte de Código: ${contributions}',
			'settings.credits.documentation' => 'Documentação',
			'settings.panels.settings' => 'Preferências do App',
			'settings.panels.settingsDescription' => 'Faça o app funcionar do seu jeito',
			'settings.panels.commonSettings' => 'Preferências Comuns',
			'settings.panels.syncDescription' => 'Faça backup e sincronize seus logs entre dispositivos',
			'settings.panels.accountsDescription' => 'Credenciais de serviços, dados offline e mais',
			'settings.panels.extensions' => 'Extensões e Funcionalidades',
			'settings.panels.extensionsDescription' => 'Atividades, Concursos, Painéis do Dashboard e mais funcionalidades',
			'settings.panels.profilesDescription' => 'Indicativo do operador e perfil da estação',
			'settings.panels.stationProfiles' => 'Perfis de Estação',
			'settings.panels.developerSettings' => 'Configurações de Desenvolvedor',
			'settings.panels.developerSettingsDescription' => 'Ferramentas de depuração e desenvolvimento',
			'settings.panels.about' => 'Sobre',
			'settings.panels.aboutDescription' => 'Versão, créditos e informações legais',
			'settings.panels.unavailableTitle' => 'Algumas configurações estão indisponíveis',
			'settings.panels.unavailableText' => 'O ambiente de execução das extensões não iniciou, então faltam as configurações fornecidas por extensões.',
			'settings.panels.station' => 'Configuração da Estação',
			'settings.panels.stationDescription' => 'Controle CAT e mais opções',
			'settings.panels.peers' => 'Outros Dispositivos',
			'settings.panels.peersDescription' => 'Conecte-se a outros dispositivos próximos',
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
			'commands.enableSyncFirst' => 'Habilite a sincronização nas Configurações primeiro.',
			'commands.fullResyncStarted' => 'Ressincronização completa iniciada — antes, foi feito um backup dos dados locais.',
			'commands.noDataFilesMatched' => ({required Object target}) => 'Nenhum arquivo de dados corresponde a "${target}".',
			'commands.reloadFailed' => ({required Object error}) => 'Falha ao recarregar: ${error}',
			'commands.reloadingAll' => 'Recarregando todos os arquivos de dados…',
			'commands.reloadingTarget' => ({required Object target}) => 'Recarregando arquivos de dados de ${target}…',
			'commands.updatingAllDataFiles' => 'Verificando atualizações de todos os arquivos de dados…',
			'commands.updatingDataFiles' => ({required Object names}) => 'Verificando atualizações de ${names}…',
			'commands.updateDataFilesFailed' => ({required Object error}) => 'Falha ao atualizar: ${error}',
			'commands.appUpdatesNotChecked' => 'Esta build não verifica atualizações',
			'commands.appUpToDate' => 'O app está atualizado',
			'commands.appUpdateCheckFailed' => 'Não foi possível verificar atualizações do app',
			'commands.appUpdateNotOpened' => 'Há uma atualização disponível, mas a página dela na loja não abriu',
			'commands.noCatalogExtensions' => 'Nenhuma extensão instalada pelo catálogo',
			'commands.extensionCheckFailed' => 'Não foi possível acessar o catálogo de extensões',
			'commands.extensionCheckUnderWay' => 'O catálogo de extensões já está sendo verificado — tente novamente em instantes',
			'commands.extensionsUpToDate' => 'As extensões estão atualizadas',
			'commands.extensionsReplaced' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Uma extensão instalada foi substituída — veja o aviso dela', other: '${count} extensões instaladas foram substituídas — veja os avisos delas', ), 
			'commands.extensionUpdatesFound' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} atualização de extensão encontrada', other: '${count} atualizações de extensões encontradas', ), 
			'commands.unknownExperiment' => ({required Object token}) => 'Experimento desconhecido "${token}"',
			'commands.experimentEnabled' => ({required Object name}) => '${name} habilitado',
			'commands.experimentDisabled' => ({required Object name}) => '${name} desabilitado',
			'commands.sentryTestSent' => 'Relato de erro de teste enviado ao Sentry',
			'commands.idleMetricsEnabled' => 'Métricas de ociosidade habilitadas na barra de status',
			'commands.idleMetricsDisabled' => 'Métricas de ociosidade desabilitadas',
			'commands.sentryTestLocalOnly' => 'O Sentry está desabilitado nesta build — erro de teste registrado apenas localmente',
			'commands.noOperationOpen' => 'Esse comando precisa de uma operação aberta',
			'commands.notInChasing' => 'Caça registra fora de qualquer operação, então esse comando não tem nada para alterar',
			'commands.operatorNotInChasing' => 'Caça registra fora de qualquer operação: defina o operador em Estação de Caça',
			'commands.unknownSegmentKind' => ({required Object kind}) => 'Não sei como marcar \'${kind}\'',
			'commands.goUnavailable' => ({required Object place}) => '${place} não está ligado neste app',
			'commands.goUnknown' => ({required Object to}) => 'Não sei como ir para \'${to}\'',
			'commands.goBlocked' => 'Feche o diálogo aberto primeiro',
			'commands.operationAlreadyStarted' => 'Esta operação já tem um marcador de início',
			'commands.couldNotOpenLocation' => 'O intervalo foi adicionado, mas não foi possível abrir a tela de localização',
			'commands.noTestOperations' => 'Nenhuma Operação de Teste para eliminar',
			'commands.purgeTestsUnavailable' => 'PURGETESTS precisa mostrar um diálogo de confirmação, que não está disponível aqui',
			'commands.syncAllUnavailable' => 'SYNCALL precisa mostrar um diálogo de confirmação, que não está disponível aqui',
			'commands.testOperationsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} Operação de Teste eliminada', other: '${count} Operações de Teste eliminadas', ), 
			'commands.purgeTestsSomeFailed' => ({required Object purged, required Object total}) => '${purged} de ${total} Operações de Teste eliminadas — as demais falharam; tente PURGETESTS novamente',
			'commands.testContactsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} contato de teste sem operação eliminado', other: '${count} contatos de teste sem operação eliminados', ), 
			'commands.purgeTestsContactsFailed' => 'As Operações de Teste foram eliminadas, mas os contatos de teste sem operação falharam; tente PURGETESTS novamente',
			'commands.purgeTestsNothingToDo' => 'Nada foi eliminado',
			'commands.receivedPurgesSomeFailed' => ({required Object removed, required Object total}) => '${removed} de ${total} Operações de Teste removidas — as demais falharam; tente Revisar novamente',
			'commands.receivedPurgesFailed' => 'Não foi possível remover essas Operações de Teste — tente Revisar novamente',
			'commands.receivedPurgesPending' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} Operação de Teste foi removida em outro dispositivo', other: '${count} Operações de Teste foram removidas em outro dispositivo', ), 
			'commands.receivedPurgesReview' => 'Revisar',
			'commands.settingOn' => 'Ligado',
			_ => null,
		} ?? switch (path) {
			'commands.settingOff' => 'Desligado',
			'commands.settingEmpty' => '(vazio)',
			'commands.settingSecretSet' => '(definido)',
			'commands.settingSecretUnset' => '(não definido)',
			'commands.settingSelectedCount' => ({required Object count}) => '${count} selecionados',
			'commands.settingExpectsOnOff' => 'on ou off',
			'commands.settingExpectsOneOf' => ({required Object choices}) => 'um destes: ${choices}',
			'commands.settingExpectsNumber' => 'um número',
			'commands.settingVanished' => ({required Object label}) => '“${label}” não está mais disponível',
			'commands.noCwKeyer' => 'Nenhum rádio conectado pode manipular CW',
			'commands.noKeyer' => 'Nenhum rádio conectado pode manipular CW ou reproduzir memórias de voz',
			'commands.keyerNeedsOperation' => 'Abra uma operação para usar o keyer de CW',
			'commands.esmExperimentOff' => 'Enter Envia Mensagens está desligado — ligue com EXP ESM',
			'commands.cwSending' => ({required Object text}) => 'Enviando CW: ${text}',
			'commands.cwMessageError' => ({required Object n, required Object error}) => 'Mensagem de CW F${n}: ${error}',
			'commands.cwMessageNotRendered' => ({required Object n}) => 'A mensagem de CW F${n} não foi enviada: as extensões não estão prontas',
			'commands.voiceMessageError' => ({required Object n, required Object error}) => 'Mensagem de fonia M${n}: ${error}',
			'commands.voiceMessageNotRendered' => 'as extensões não estão prontas',
			'commands.so2rRadioCannotKey' => ({required Object radio}) => 'Nada enviado: o Rádio ${radio} não consegue manipular isso',
			'commands.opStyleUnknown' => ({required Object opStyle}) => 'Não é um estilo de operação: ${opStyle}',
			'commands.opStyleTrackingOff' => 'O acompanhamento de Run/S&P está desligado — ligue em Configurações › Registro',
			'commands.opStyleNeedsOperation' => 'Abra uma operação para definir Run ou S&P',
			'commands.so2rNoRadioB' => 'Nada enviado: escolha um Rádio B em Configuração da Estação para manipular a partir deste conjunto',
			'commands.swapExperimentOff' => 'SO2R está desligado — ligue com EXP SO2R',
			'commands.swapNeedsOperation' => 'Abra uma operação para trocar os rádios',
			'commands.swapNoRadioB' => 'Nada trocado: escolha um Rádio B em Configuração da Estação',
			'commands.swapEditing' => 'Nada trocado: termine de editar o contato primeiro',
			'commands.swapOnAir' => ({required Object radio}) => 'Nada trocado: o Rádio ${radio} está no ar',
			'commands.swapKeyerBusy' => ({required Object radio}) => 'Nada trocado: o Rádio ${radio} tem mensagens em envio ou na fila',
			'commands.swapLocked' => 'Nada trocado: esta operação não pode receber alterações agora',
			'commands.swapDone' => 'Rádios A e B trocados',
			'commands.swapNotConnected' => ({required Object radio}) => 'Trocados, mas o Rádio ${radio} não está conectado e não mudou',
			'commands.swapNoneConnected' => 'Trocados, mas nenhum dos rádios está conectado, então nenhum mudou',
			'commands.swapSplitDone' => 'A e B trocados',
			'commands.swapSplitOnAir' => 'Nada trocado: o rádio está no ar',
			'commands.swapNothing' => 'Nada para trocar: o split está desligado',
			'commands.settingNotStored' => ({required Object label}) => '“${label}” não aceitou esse valor',
			'commandDialog.hint' => 'Pesquise indicativos ou digite um comando',
			'commandDialog.noResults' => ({required Object text}) => 'Nada corresponde a “${text}”',
			'commandDialog.sectionCommands' => 'Comandos',
			'commandDialog.sectionGoTo' => 'Ir para',
			'commandDialog.sectionOperations' => 'Operações',
			'commandDialog.goHome' => 'Início',
			'commandDialog.goSettings' => 'Configurações',
			'commandDialog.goNewOperation' => 'Nova operação',
			'commandDialog.sectionSuggestions' => 'Experimente',
			'commandDialog.lookingUp' => 'Consultando indicativo…',
			'commandDialog.blockedByPane' => 'Não é possível usar comandos enquanto um painel ou diálogo está aberto',
			'sets.newFolder' => 'Nova Pasta',
			'sets.deleteFolder' => 'Excluir Pasta',
			'sets.deleteFolderConfirm' => ({required Object name}) => 'Excluir a pasta ${name}? O que está nela sobe um nível.',
			'sets.rename' => 'Renomear',
			'sets.duplicate' => 'Duplicar',
			'sets.duplicateName' => ({required Object name}) => '${name} cópia',
			'sets.duplicateFailed' => ({required Object name, required Object error}) => 'Não foi possível duplicar ${name}: ${error}',
			'sets.moveTo' => 'Mover para…',
			'sets.moveTitle' => ({required Object name}) => 'Mover ${name} para',
			'sets.topLevel' => 'Nível principal',
			'sets.export' => 'Exportar…',
			'sets.import' => 'Importar…',
			'sets.delete' => 'Excluir…',
			'sets.deleteSet' => 'Excluir Conjunto',
			'sets.deleteConfirm' => ({required Object name}) => 'Excluir ${name}? Isso não pode ser desfeito.',
			'sets.deleteFailed' => ({required Object name, required Object error}) => 'Não foi possível excluir ${name}: ${error}',
			'sets.inUse' => 'Em uso',
			'sets.actions' => ({required Object name}) => 'Ações para ${name}',
			'sets.empty' => 'Pasta vazia',
			'sets.exported' => ({required Object location}) => 'Salvo em ${location}',
			'sets.exportedNamed' => ({required Object names}) => 'Salvo: ${names}',
			'sets.exportFailed' => ({required Object error}) => 'Não foi possível exportar: ${error}',
			'sets.importPickerFailed' => ({required Object error}) => 'Não foi possível abrir o arquivo: ${error}',
			'sets.importFailed' => ({required Object filename, required Object error}) => 'Não foi possível importar ${filename}: ${error}',
			'sets.imported' => ({required Object name}) => 'Importado: ${name}',
			'sets.importUnreadable' => ({required Object filename, required Object problem}) => '${filename} não é um conjunto que este app consiga ler: ${problem}',
			'sets.problemUnreadable' => 'não é um arquivo de conjunto',
			'sets.problemWrongKind' => 'contém outro tipo de conjunto',
			'sets.problemNewerVersion' => 'foi criado por uma versão mais nova do app',
			'sets.problemMalformed' => 'partes dele estão danificadas',
			'sets.extensionsFolder' => 'Extensões',
			'sets.offeredLocked' => ({required Object name, required Object extension, required Object manage}) => '${name} vem da extensão ${extension}.\nPara fazer alterações, duplique esse item em ${manage} e use a cópia.',
			'sets.importedWithProblems' => ({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Importado: ${name}, com ${n} problema', other: 'Importado: ${name}, com ${n} problemas', ), 
			'sets.problems' => 'Problemas…',
			'sets.problemsTitle' => ({required Object name}) => 'Problemas em ${name}',
			'sets.problemCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${n} problema', other: '${n} problemas', ), 
			'themes.label' => 'Tema de Cores',
			'themes.title' => 'Temas',
			'themes.manage' => 'Gerenciar Temas…',
			'themes.builtIn' => 'Ham2K',
			'themes.starterName' => 'Meu Tema',
			'themes.fileLabel' => 'Tema do Ham2K',
			'themes.fileStem' => 'Tema',
			'themes.missing' => 'Este tema não está neste dispositivo',
			'themes.modeFixed.light' => 'Este tema está sempre no Modo Claro',
			'themes.modeFixed.dark' => 'Este tema está sempre no Modo Escuro',
			'themes.replaceTitle' => 'Substituir Tema',
			'themes.replaceText' => ({required Object name}) => 'Você já tem ${name}. Substituir por este arquivo ou manter os dois?',
			'themes.replace' => 'Substituir',
			'themes.keepBoth' => 'Manter os Dois',
			'themes.allLayouts' => 'Tema de Cores para Todos os Layouts',
			'themes.overrideOption' => 'Sobrepor…',
			'themes.overrideEdit' => 'Editar Sobreposição…',
			'themes.overrideTitle' => ({required Object name}) => 'Sobreposição de Tema: ${name}',
			'themes.overrideColors' => 'Cores',
			'themes.overrideColorsHelp' => 'Defina cores e ajuste-as como faz um arquivo de tema, por cima do tema e do modo escolhidos acima.',
			'themes.overrideUnreadable' => 'Não é possível ler uma sobreposição a partir deste texto.',
			'keyboardShortcuts.title' => 'Atalhos de Teclado',
			'keyboardShortcuts.description' => 'Personalize os mapeamentos de teclas',
			'keyboardShortcuts.search' => 'Pesquisar comandos e teclas',
			'keyboardShortcuts.sets.label' => 'Conjunto de Atalhos',
			'keyboardShortcuts.sets.title' => 'Conjuntos de Atalhos de Teclado',
			'keyboardShortcuts.sets.manage' => 'Gerenciar Conjuntos de Atalhos…',
			'keyboardShortcuts.sets.appDefaults' => 'Padrões do App',
			'keyboardShortcuts.sets.carriedName' => 'Meus Atalhos',
			'keyboardShortcuts.sets.appDefaultsLocked' => 'Padrões do App são as teclas do próprio app. Para alterá-las, duplique Padrões do App em Gerenciar Conjuntos de Atalhos… e use a cópia.',
			'keyboardShortcuts.sets.fileLabel' => 'Atalhos de teclado do Ham2K',
			'keyboardShortcuts.sets.fileStem' => 'Atalhos de Teclado',
			'keyboardShortcuts.resetAll' => 'Redefinir Tudo',
			'keyboardShortcuts.resetAllTitle' => 'Redefinir todos os atalhos?',
			'keyboardShortcuts.resetAllBody' => 'Todos os comandos voltam às suas teclas padrão, e as teclas atribuídas a comandos digitados são removidas.',
			'keyboardShortcuts.resetAllKeepsMidi' => 'Os comandos mantêm os controles MIDI atribuídos a eles.',
			'keyboardShortcuts.reset' => 'Redefinir',
			'keyboardShortcuts.noKey' => 'Nenhuma tecla',
			'keyboardShortcuts.changed' => 'Alterado',
			'keyboardShortcuts.conflict' => ({required Object keys, required Object commands}) => '${keys} também está atribuído a ${commands}',
			'keyboardShortcuts.groupApp' => 'App',
			'keyboardShortcuts.groupKeying' => 'Manipulação',
			'keyboardShortcuts.groupStation' => 'Estação',
			'keyboardShortcuts.groupLogging' => 'Registro',
			'keyboardShortcuts.groupCommands' => 'Comandos',
			'keyboardShortcuts.groupFixed' => 'Teclas Fixas',
			'keyboardShortcuts.contextApp' => 'Em qualquer lugar',
			'keyboardShortcuts.contextLogView' => 'Visualizações Operação, Caça e Logs',
			'keyboardShortcuts.contextOperation' => 'Visualização Operação, manipulando um rádio CAT',
			'keyboardShortcuts.contextLogging' => 'No painel de registro',
			'keyboardShortcuts.contextStation' => 'Visualizações Operação e Caça',
			'keyboardShortcuts.addCommand' => 'Adicionar um Comando…',
			'keyboardShortcuts.unknownCommand' => ({required Object command}) => 'Comando desconhecido: ${command}',
			'keyboardShortcuts.command.commandDialog' => 'Abrir o diálogo de comandos',
			'keyboardShortcuts.command.toggleTheme' => 'Alternar entre claro e escuro',
			'keyboardShortcuts.command.toggleLanguage' => 'Alternar entre inglês e espanhol',
			'keyboardShortcuts.command.fontScaleUp' => 'Texto maior',
			'keyboardShortcuts.command.fontScaleDown' => 'Texto menor',
			'keyboardShortcuts.command.fontScaleReset' => 'Tamanho normal do texto',
			'keyboardShortcuts.command.densityLooser' => 'Layout mais espaçado',
			'keyboardShortcuts.command.densityDenser' => 'Layout mais denso',
			'keyboardShortcuts.command.densityAuto' => 'Densidade automática do layout',
			'keyboardShortcuts.command.find' => 'Localizar no log',
			'keyboardShortcuts.command.keyerMessage' => ({required Object n}) => 'Enviar mensagem ${n}',
			'keyboardShortcuts.command.keyboardMode' => 'Ligar ou desligar o modo teclado',
			'keyboardShortcuts.command.stopKeying' => 'Parar o envio',
			'keyboardShortcuts.command.toggleStyle' => 'Alternar entre Run e S&P',
			'keyboardShortcuts.command.ptt' => 'Pressionar para falar (PTT)',
			'keyboardShortcuts.command.so2rStereo' => 'SO2R: escutar os dois rádios, ou só o que está em foco',
			'keyboardShortcuts.command.wipe' => 'Apagar o contato sendo registrado',
			'keyboardShortcuts.command.nextSuggestion' => 'Próximo indicativo sugerido',
			'keyboardShortcuts.command.previousSuggestion' => 'Indicativo sugerido anterior',
			'keyboardShortcuts.command.vfoFineUp' => 'Subir o VFO um passo fino',
			'keyboardShortcuts.command.vfoFineDown' => 'Descer o VFO um passo fino',
			'keyboardShortcuts.command.vfoCoarseUp' => 'Subir o VFO um passo grosso',
			'keyboardShortcuts.command.vfoCoarseDown' => 'Descer o VFO um passo grosso',
			'keyboardShortcuts.command.spotsNext' => 'Próximo spot acima na banda',
			'keyboardShortcuts.command.spotsPrevious' => 'Próximo spot abaixo na banda',
			'keyboardShortcuts.command.spotsNextMult' => 'Próximo multiplicador novo acima na banda',
			'keyboardShortcuts.command.spotsPreviousMult' => 'Próximo multiplicador novo abaixo na banda',
			'keyboardShortcuts.fixed.callsign' => 'Digitar indicativos',
			'keyboardShortcuts.fixed.escape' => 'Parar o envio, voltar um passo ou fechar',
			'keyboardShortcuts.fixed.enter' => 'Registrar o contato',
			'keyboardShortcuts.fixed.space' => 'Próximo campo',
			'keyboardShortcuts.fixed.tab' => 'Campo seguinte ou anterior',
			'keyboardShortcuts.fixed.arrows' => 'Mover entre campos, controles e o log',
			'keyboardShortcuts.fixed.walk' => 'Paginar pelo log, ou ir até o início ou o fim',
			'keyboardShortcuts.fixed.undo' => 'Desfazer um apagamento ou uma exclusão',
			'keyboardShortcuts.editor.addShortcut' => 'Adicionar Atalho',
			'keyboardShortcuts.editor.listening' => 'Pressione as teclas do atalho…',
			'keyboardShortcuts.editor.listeningHint' => 'Esc encerra a escuta',
			'keyboardShortcuts.editor.addMidi' => 'Adicionar Controle MIDI',
			'keyboardShortcuts.editor.listeningMidi' => 'Pressione um botão no seu controlador MIDI…',
			'keyboardShortcuts.editor.midiNoController' => 'Nenhum controlador MIDI está conectado. Adicione um em Configuração da Estação.',
			'keyboardShortcuts.editor.midiMappedInController' => ({required Object controller}) => 'Esse controle está mapeado nas configurações do próprio ${controller}, que têm prioridade sobre um atalho.',
			'keyboardShortcuts.editor.midiAlready' => 'Esse controle já está aqui.',
			'keyboardShortcuts.editor.midiMoves' => ({required Object command}) => 'Ele acionava ${command}; ao salvar, ele passa para cá.',
			'keyboardShortcuts.editor.midiCap' => ({required Object control}) => 'MIDI ${control}',
			'keyboardShortcuts.editor.add' => 'Adicionar',
			'keyboardShortcuts.editor.refusedFixed' => ({required Object keys}) => '${keys} pertence aos campos de registro ou a um diálogo, e não pode ser alterado.',
			'keyboardShortcuts.editor.refusedCallsign' => ({required Object keys}) => '${keys} é como os indicativos são digitados. Mantenha Cmd, Ctrl ou Alt pressionado junto.',
			'keyboardShortcuts.editor.reserved' => ({required Object keys}) => 'O sistema pode capturar ${keys} antes que o app o veja.',
			'keyboardShortcuts.editor.callField' => ({required Object keys}) => '${keys} também é digitado no campo de indicativo, para os comandos de hora e as tags de banda. Se atribuído, o atalho tem prioridade ali.',
			'keyboardShortcuts.editor.already' => ({required Object keys}) => '${keys} já é uma das teclas deste comando.',
			'keyboardShortcuts.editor.takeIt' => ({required Object keys, required Object command}) => 'Tirar ${keys} de “${command}”',
			'keyboardShortcuts.editor.resetDefault' => 'Redefinir para o Padrão',
			'keyboardShortcuts.editor.remove' => 'Remover',
			'keyboardShortcuts.editor.commandLabel' => 'Comando',
			'keyboardShortcuts.editor.commandHint' => 'Insira qualquer comando válido, ou vários comandos separados por ";"',
			'keyboardShortcuts.editor.removeCommand' => 'Remover Comando',
			'keyboardShortcuts.editor.commandUnknown' => ({required Object text}) => 'Não existe o comando “${text}”',
			'keyboardShortcuts.editor.noShortcuts' => 'Nenhuma tecla ainda',
			'keyboardShortcuts.file.importTitle' => 'Importar Atalhos',
			'keyboardShortcuts.file.writtenOn' => ({required Object platform}) => 'Gravado no ${platform}.',
			'keyboardShortcuts.file.writtenOnUnknown' => 'O arquivo não diz em qual teclado foi gravado.',
			'keyboardShortcuts.file.translate' => 'O que cada uma destas teclas deve ser neste teclado?',
			'keyboardShortcuts.file.leaveOut' => 'Deixar esses atalhos de fora',
			'keyboardShortcuts.file.unknown' => ({required Object commands}) => 'Desconhecidos nesta versão, então deixados de fora: ${commands}',
			'keyboardShortcuts.file.unreadableChords' => ({required Object chords}) => 'Não são atalhos, então deixados de fora: ${chords}',
			'keyboardShortcuts.file.refusedChords' => ({required Object chords}) => 'Teclas que o app reserva para si, então deixadas de fora: ${chords}',
			'keyboardShortcuts.file.conflicts' => ({required Object keys}) => 'Atribuídas a mais de um comando depois da importação: ${keys}',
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
			'expiredBuild.body' => 'Por favor, visite ham2k.com e obtenha uma versão mais nova.',
			'expiredBuild.visit' => 'Visitar ham2k.com',
			'expiredBuild.dismiss' => 'Continuar mesmo assim',
			'staleness.codePushFloorTitle' => 'Uma atualização importante está aguardando',
			'staleness.codePushFloorBody' => 'Esta versão tem uma correção que você ainda não tem.',
			'staleness.restartToApply' => 'Reinicie o app para aplicá-la.',
			'staleness.quitAndReopen' => 'Saia do app e abra-o novamente para aplicá-la.',
			'staleness.reopenToApply' => 'Feche o app e abra-o novamente para aplicá-la.',
			'staleness.ignoreForNow' => 'Ignorar por enquanto',
			'spotting.noQsoYet' => 'Nenhum QSO registrado ainda para spotar.',
			'spotting.setFrequencyFirst' => 'Defina uma frequência primeiro.',
			'spotting.nothingToSpot' => 'Nada para spotar — nenhuma extensão oferece spots aqui.',
			'spotting.noSuchSource' => ({required Object source, required Object sources}) => 'Nenhuma origem de spots corresponde a "${source}" — instaladas: ${sources}.',
			'spotting.sourceNotOffered' => ({required Object source, required Object sources}) => '"${source}" não oferece spots aqui — disponíveis: ${sources}.',
			'spotting.selfSpotTo' => ({required Object sources}) => 'Enviar auto-spot para ${sources}?',
			'spotting.selfSpotToWithComment' => ({required Object sources, required Object comment}) => 'Enviar auto-spot para ${sources} com "${comment}"?',
			'spotting.selfSpottingTo' => ({required Object sources}) => 'Enviando auto-spot para ${sources}…',
			'spotting.selfSpottingToComment' => ({required Object sources, required Object comment}) => 'Enviando auto-spot para ${sources}: ${comment}',
			'spotting.spotLastTo' => ({required Object sources}) => 'Spotar em ${sources} o último QSO registrado?',
			'spotting.spotLastToWithComment' => ({required Object sources, required Object comment}) => 'Spotar em ${sources} o último QSO registrado com "${comment}"?',
			'spotting.spottingLastTo' => ({required Object sources}) => 'Spotando o último QSO em ${sources}…',
			'spotting.spottingLastToComment' => ({required Object sources, required Object comment}) => 'Spotando o último QSO em ${sources}: ${comment}',
			'spotting.spotCallTo' => ({required Object call, required Object sources}) => 'Spotar ${call} em ${sources}?',
			'spotting.spotCallToWithComment' => ({required Object call, required Object sources, required Object comment}) => 'Spotar ${call} em ${sources} com "${comment}"?',
			'spotting.spottingCallTo' => ({required Object call, required Object sources}) => 'Spotando ${call} em ${sources}…',
			'spotting.spottingCallToComment' => ({required Object call, required Object sources, required Object comment}) => 'Spotando ${call} em ${sources}: ${comment}',
			'spotting.incompleteCall' => 'Não é possível spotar um indicativo incompleto — complete o indicativo primeiro.',
			'spotting.notACall' => ({required Object call}) => 'Não é possível spotar ${call} — não é um indicativo.',
			'spotting.needsLiveTime' => 'Spots só são enviados com a hora em tempo real.',
			'spotting.spotFailed' => ({required Object source, required Object message}) => '${source} falhou: ${message}',
			'spotting.unknownError' => 'erro desconhecido',
			'spotting.notSent' => 'Spot não enviado.',
			'spotting.allSkipped' => 'Spot não enviado: todas as origens de spots o ignoraram.',
			'spotting.notRefreshedOffline' => 'Sem conexão — os spots não foram atualizados',
			'spotting.noDestination' => 'Spot não enviado: nenhum destino o aceita — veja Destinos nas configurações de Spotting.',
			'spotting.noAutoDestination' => 'Nenhum destino aceita auto-re-spots — veja Destinos nas configurações de Spotting.',
			'dataFiles.downloading' => 'Baixando…',
			'dataFiles.upToDate' => 'Já está atualizado',
			'dataFiles.downloadFailedTitle' => ({required Object name}) => 'Não foi possível baixar ${name}',
			'dataFiles.downloadFailedWebHint' => 'Pode ser um problema de rede, ou o servidor deste link pode não permitir downloads diretos de um navegador. Experimente o app para desktop ou celular, ou outro local de hospedagem.',
			'dataFiles.downloadTimedOut' => 'O servidor demorou demais para responder. Tente novamente mais tarde.',
			'dataFiles.downloadServerError' => ({required Object host, required Object status}) => '${host} respondeu com um erro (HTTP ${status}). Tente novamente mais tarde.',
			'dataFiles.downloadNotAvailable' => ({required Object host, required Object status}) => '${host} não conseguiu fornecer este arquivo (HTTP ${status}). Verifique se o endereço ainda está correto.',
			'dataFiles.downloadRefused' => ({required Object host}) => '${host} não é um endereço do qual esta extensão pode baixar.',
			'dataFiles.downloadNotADatabase' => ({required Object host}) => '${host} respondeu com algo que não é o arquivo — muitas vezes a página de login de uma rede Wi-Fi. Tente novamente quando estiver online.',
			'dataFiles.n1mmHistoryNoMatch' => ({required Object stem}) => 'O N1MM não tem arquivo de histórico de indicativos para ${stem}.',
			'dataFiles.n1mmHistoryUnavailable' => ({required Object stem}) => 'O download do histórico de indicativos do N1MM para ${stem} não funcionou. Tente novamente mais tarde.',
			'dataFiles.processingFailedTitle' => ({required Object name}) => 'Não foi possível processar ${name}',
			'dataFiles.importTooSmall' => ({required Object imported, required Object existing}) => 'O download tinha apenas ${imported} dos ${existing} registros deste dispositivo, então os que ficaram de fora foram mantidos. Atualizá-lo em Configurações › Dados Offline o aceita mesmo assim.',
			'dataFiles.importedRecords' => ({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} registro importado para ${label}.', other: '${count} registros importados para ${label}.', ), 
			'dataFiles.importedData' => ({required Object label}) => 'Dados importados para ${label}.',
			'dataFiles.cleanedUpTitle' => 'Dados de extensões limpos',
			'dataFiles.removedData' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Dados removidos de ${count} arquivo de dados de extensões que não estão mais instaladas.', other: 'Dados removidos de ${count} arquivos de dados de extensões que não estão mais instaladas.', ), 
			'dataFiles.recordsProgress' => ({required Object end, required Object total}) => '${end} / ${total} registros',
			'dataFiles.recordsSoFar' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} registro', other: '${count} registros', ), 
			'dataFiles.definitionUnavailable' => 'A origem do arquivo não forneceu uma definição — a extensão pode estar reiniciando ou mal configurada. Tente novamente em instantes.',
			'updates.updateAvailable' => 'Atualização disponível',
			'updates.newVersionAvailable' => ({required Object version}) => 'Uma nova versão (${version}) está disponível.',
			'updates.getIt' => 'Obter',
			'updates.ok' => 'OK',
			'updates.updateReady' => 'Atualização pronta',
			'updates.restartToApply' => 'Uma atualização foi baixada. Reinicie para aplicá-la.',
			'updates.appliesNextLaunch' => 'Uma atualização foi baixada. Ela será aplicada na próxima vez que você abrir o app.',
			'updates.restartNow' => 'Reiniciar agora',
			'updates.reloadToUpdate' => 'Uma versão mais nova desta página está disponível. Recarregue para obtê-la.',
			'updates.reloadNow' => 'Recarregar agora',
			'updates.checkForUpdates' => 'Verificar Atualizações',
			'updates.checkingForUpdates' => 'Verificando atualizações…',
			'updates.upToDate' => 'Atualizado',
			'updates.checkFailed' => 'Não foi possível verificar atualizações',
			'updates.automaticChecks' => 'Verificar automaticamente',
			'updates.automaticChecksDescription' => 'Procura novas versões em segundo plano, a partir da próxima vez que você iniciar o app',
			'extensionService.runtimeNotReady' => 'O ambiente de execução das extensões não está pronto.',
			'extensionService.testFailed' => ({required Object error}) => 'O teste falhou: ${error}',
			'extensionService.connectedAs' => ({required Object identity}) => 'Conectado como ${identity}',
			'extensionService.invalidFieldConfiguration' => 'Configuração de campo inválida',
			'extensionService.invalidValue' => 'Valor inválido',
			'extensionService.validationError' => ({required Object error}) => 'Erro de validação: ${error}',
			'extensionService.actionFailed' => ({required Object error}) => 'A ação falhou: ${error}',
			'extensionService.commandFailed' => 'O comando não pôde ser executado',
			'extensionService.commandMayNotChangeSettings' => ({required Object name}) => '${name} não pode alterar configurações: não pediu isso na instalação',
			'extensionService.commandMayNotControlRadio' => ({required Object name}) => '${name} não pode controlar o rádio: não pediu isso na instalação',
			'extensionService.commandDeveloperOnly' => ({required Object name}) => '${name} não pode executar isso: é um dos comandos de desenvolvedor do próprio app',
			'extensionService.changedSetting' => ({required Object name, required Object setting, required Object value}) => '${name} definiu ${setting} para ${value}',
			'extensionService.switchedLayout' => ({required Object name, required Object layout}) => '${name} mudou para o layout ${layout}',
			'extensionService.addedLayout' => ({required Object name, required Object layout}) => '${name} adicionou o layout ${layout}',
			'extensionService.changedLayout' => ({required Object name, required Object layout}) => '${name} alterou o layout ${layout}',
			'extensionService.removedLayout' => ({required Object name, required Object layout}) => '${name} removeu o layout ${layout}',
			'extensionService.changedTheme' => ({required Object name}) => '${name} alterou as cores',
			'extensionService.restoredTheme' => ({required Object name}) => '${name} restaurou suas cores',
			'extensionService.settingChangeFailed' => ({required Object name}) => '${name} não conseguiu alterar uma configuração',
			'extensionService.layoutChangeFailed' => ({required Object name}) => '${name} não conseguiu alterar os layouts',
			'extensionService.themeChangeFailed' => ({required Object name}) => '${name} não conseguiu alterar as cores',
			'extensionService.commandDescribeBy' => ({required Object describe, required Object extension}) => '${describe} · ${extension}',
			'extensionService.reportUnavailable' => 'Não é possível enviar relatos agora',
			'extensionService.stashUnavailable' => 'Não é possível acessar o Armazenamento de arquivos do Ham2K agora',
			'extensionService.activitySearchSourcesFailed' => ({required Object names}) => 'Sem resposta de ${names} à pesquisa de atividades, então alguns resultados podem estar faltando.',
			'extensionService.activitySearchSomeSourcesFailed' => 'Algumas extensões de atividade não responderam à pesquisa, então alguns resultados podem estar faltando.',
			'extensionService.timersSuspendedBudget' => ({required Object name}) => '${name} gastou tempo demais nos seus timers. Eles estão parados até as extensões reiniciarem.',
			'extensionService.timersSuspendedFailures' => ({required Object name}) => 'Os timers de ${name} continuaram falhando. Eles estão parados até as extensões reiniciarem.',
			'extensionService.timersSuspendedInterrupted' => ({required Object name}) => '${name} travou em um timer. Seus timers estão parados até as extensões reiniciarem.',
			'gpsFollower.noPermissionTitle' => 'A localização GPS em tempo real está pausada',
			'gpsFollower.noPermission' => 'Não é possível determinar a localização deste dispositivo. Permita o acesso à localização para manter a localização da operação em tempo real.',
			'operationLocationScreen.title' => 'Local da Operação',
			'operationLocationScreen.selectedLocation' => 'Local Selecionado',
			'operationLocationScreen.gridSquare' => 'Grid Square',
			'operationLocationScreen.gridInvalid' => 'Precisa ter 4, 6, 8 ou 10 caracteres, como FN31pr',
			'operationLocationScreen.suggestedLocations' => 'Locais Sugeridos',
			'operationLocationScreen.deviceGps' => 'GPS do Dispositivo',
			'operationLocationScreen.peerGps' => ({required Object device}) => 'GPS de ${device}',
			'operationLocationScreen.receiverGps' => ({required Object receiver}) => 'GPS de ${receiver}',
			'operationLocationScreen.liveGps' => 'Localização GPS em tempo real',
			'operationLocationScreen.liveGpsNow' => ({required Object grid}) => '${grid} agora — atualizado a cada 5 minutos',
			'operationLocationScreen.locating' => 'Localizando…',
			'operationLocationScreen.gpsUnavailable' => 'Localização indisponível',
			'operationLocationScreen.permissionDenied' => 'Permissão de localização negada',
			'operationLocationScreen.permissionBlocked' => 'Permissão de localização bloqueada',
			'operationLocationScreen.moreDetails' => 'Mais Detalhes',
			'operationLocationScreen.stateOrProvince' => 'Estado ou Província (opcional)',
			'operationLocationScreen.controlsUnavailableTitle' => 'Controles da atividade indisponíveis',
			'operationLocationScreen.controlsUnavailableReason' => 'Estas referências continuam utilizáveis; apenas não foi possível acessar as atividades delas.',
			'operationLocationScreen.controlsUnavailableRetry' => 'Tentar novamente',
			'operationLocationScreen.county' => 'Município (opcional)',
			'versionLabel.version' => ({required Object version}) => 'Versão ${version}',
			'versionLabel.patch' => ({required Object patch}) => 'Atualização ${patch}',
			'versionLabel.build' => ({required Object build}) => 'build ${build}',
			'notices.emptyHistory' => 'Nenhum aviso ainda',
			'notices.webStorageInMemory' => 'Este navegador não conseguiu fornecer armazenamento persistente — o log fica apenas na memória e será PERDIDO quando esta aba for fechada. Use uma versão atual do Chrome, Firefox, Safari ou Edge.',
			'notices.webStorageUnreliable' => 'Este navegador está usando um armazenamento alternativo que não é seguro com várias abas — mantenha uma única aba aberta e deixe a sincronização ligada.',
			'notices.logFromNewerBuildTitle' => 'Este log precisa de uma versão mais nova',
			'notices.logFromNewerBuild' => ({required Object storage, required Object understood, required Object location}) => 'Seu log foi gravado por uma versão mais nova deste app (versão de armazenamento ${storage}; esta entende ${understood}), então não pode ser aberto, e novos contatos não serão salvos. Instale a versão mais nova novamente — ou, se você pretendia executar esta build, aponte-a para outra pasta de dados. O log está em ${location}',
			'notices.logFromNewerBuildNoLocation' => ({required Object storage, required Object understood}) => 'Seu log foi gravado por uma versão mais nova deste app (versão de armazenamento ${storage}; esta entende ${understood}), então não pode ser aberto, e novos contatos não serão salvos. Abra este log com essa versão mais nova.',
			'notices.uncleanQuit' => 'Este app fechou antes de terminar de salvar da última vez, então suas alterações mais recentes podem estar faltando.',
			'notices.unfinishedImportTitle' => 'Uma importação não foi concluída',
			'notices.unfinishedImport' => ({required Object filename, required Object total}) => 'Este app fechou antes de terminar de importar ${filename}, então alguns dos ${total} contatos do arquivo podem estar faltando. Importe o arquivo novamente para adicionar o restante: os contatos que já estão no log são reconhecidos, não adicionados duas vezes.',
			'notices.quitDuringImportTitle' => 'Uma importação ainda está em andamento',
			'notices.quitDuringImport' => ({required Object filename, required Object written, required Object total}) => '${filename} ainda está sendo importado (${written} de ${total} contatos). Sair agora interrompe a importação nesse ponto.',
			'notices.quitDuringImportKeep' => 'Continuar importando',
			'notices.quitDuringImportQuit' => 'Sair mesmo assim',
			'notices.preferencesRestoredTitle' => 'Configurações restauradas de um backup',
			'notices.preferencesRestored' => 'Não foi possível ler o arquivo de configurações, então o app restaurou a última cópia boa dele. O que você alterou na sessão anterior pode precisar ser definido novamente. O arquivo ilegível é mantido ao lado dele, com o nome shared_preferences.corrupt-….json.',
			'notices.preferencesResetTitle' => 'Configurações redefinidas',
			'notices.preferencesReset' => 'Não foi possível ler o arquivo de configurações e não havia backup ao qual recorrer, então o app iniciou com as configurações padrão. O arquivo ilegível é mantido na pasta de dados do app, com o nome shared_preferences.corrupt-….json.',
			'notices.autoConnectHeldTitle' => ({required Object name}) => '${name} não foi conectado automaticamente',
			'notices.autoConnectHeld' => ({required Object name}) => 'Este app parou de responder na última vez que começou a se conectar a ${name}, então desta vez não tentou, para não arriscar que aconteça de novo. Verifique se o rádio está ligado e se o cabo está conectado, depois pressione Conectar nele em Configurações.',
			'notices.keychainMoveTitle' => 'Não foi possível mover algumas senhas',
			'notices.keychainMove' => 'O Ham2K Power Logger agora guarda as senhas e os logins no chaveiro do macOS sob o próprio nome, mas ainda não foi possível mover alguns dos seus para lá. Até você escolher, ele continua usando-os onde estão. Tente novamente — o macOS pode pedir a senha do seu chaveiro de início de sessão — ou continue sem eles e insira-os novamente onde for necessário.',
			'notices.keychainMoveRetry' => 'Tentar novamente',
			'notices.keychainMoveContinue' => 'Continuar sem eles',
			'notices.syncAccountReplacedTitle' => 'Este Mac está sincronizando com uma nova conta',
			'notices.so2rSplit' => ({required Object radio}) => 'O rádio ${radio} está operando em split no SO2R.',
			'notices.so2rSplitEnd' => 'Encerrar split',
			'notices.syncAccountReplaced' => ({required Object account, required Object previous}) => 'O app não conseguiu levar a identidade de sincronização deste Mac ao mover as senhas no chaveiro do macOS, então o servidor de sincronização o colocou em uma nova conta (#${account}) e seu log agora está sincronizando lá. Para sincronizar com sua conta anterior (#${previous}), vincule este Mac a ela novamente nas configurações de Sincronização.',
			'syncAccount.anonymous' => ({required Object id}) => 'Conta Anônima (#${id})',
			'syncAccount.pendingConfirmation' => ({required Object email}) => '${email} (pendente de confirmação)',
			'syncAccount.pendingConfirmationWithId' => ({required Object email, required Object id}) => '${email} (pendente de confirmação - #${id})',
			'deepLink.needsAnOperation' => 'Inicie uma operação primeiro e depois envie esse contato novamente',
			'deepLink.waitingInOperation' => 'Esse contato está aguardando na operação por trás desta tela',
			'deepLink.waitingInChasing' => 'Esse contato está esperando em Caça, atrás desta tela',
			'deepLink.unknownActivities' => ({required Object refs}) => 'Este dispositivo não tem atividade para ${refs}, então essas referências ficaram de fora',
			'deepLink.activitiesUnavailable' => ({required Object refs}) => 'Não foi possível acessar suas atividades, então ${refs} ficou de fora — tente esse link novamente',
			'deepLink.askTitle' => ({required Object sender}) => 'Link de ${sender}',
			'deepLink.askTitleUnknown' => 'Link de outro app',
			'deepLink.askTune' => ({required Object where}) => 'Sintonizar o rádio em ${where}?',
			'deepLink.askQso' => ({required Object calls}) => 'Preencher um contato com ${calls}?',
			'deepLink.askQsoTuned' => ({required Object calls, required Object where}) => 'Preencher um contato com ${calls} e sintonizar o rádio em ${where}?',
			'deepLink.askOperation' => ({required Object refs}) => 'Abrir a operação para ${refs}, iniciando uma se necessário?',
			'deepLink.askJoin' => 'Pedir para entrar na operação compartilhada deste link?',
			'deepLink.askRemember' => ({required Object sender}) => 'Não perguntar novamente para links de ${sender}',
			'deepLink.askRememberUnknown' => 'Não perguntar novamente para links de qualquer outro app',
			'deepLink.allow' => 'Permitir',
			'deepLink.deny' => 'Negar',
			'confirmDevice.title' => 'Confirmar um Dispositivo',
			'confirmDevice.codePrompt' => 'Insira o código mostrado no dispositivo que quer entrar nesta conta.',
			'confirmDevice.code' => 'Código',
			'confirmDevice.lookUp' => 'Consultar',
			'confirmDevice.codeNotFound' => 'Nenhuma solicitação corresponde a esse código. Os códigos expiram após 10 minutos — peça um novo ao outro dispositivo.',
			'confirmDevice.linkExpired' => 'Esse link expirou. Peça ao outro dispositivo para mostrar um novo código QR.',
			'confirmDevice.areYouSure' => ({required Object device}) => 'Vincular ${device} a esta conta?',
			'confirmDevice.unnamedDevice' => 'um dispositivo sem nome',
			'confirmDevice.grantWarning' => 'Ele poderá ler e alterar todas as operações e QSOs desta conta.',
			'confirmDevice.needsSyncTitle' => 'Este dispositivo ainda não sincroniza',
			'confirmDevice.needsSyncText' => 'Ligue a sincronização do Ham2K Log Filer e vincule este dispositivo a uma conta antes que ele possa admitir outro.',
			'confirmDevice.malformedRequest' => 'O servidor de sincronização enviou uma solicitação que este app não conseguiu ler. Peça ao outro dispositivo para tentar novamente.',
			'confirmDevice.linkIt' => 'Vincular Dispositivo',
			'switchAccounts.noAccountDetails' => 'Nenhum detalhe da conta ainda',
			'switchAccounts.currentAccount' => 'Conta atual',
			'switchAccounts.otherAccounts' => 'Outras contas',
			'switchAccounts.linkToAnother' => 'Vincular a outra conta',
			'switchAccounts.linkWithSibling' => 'Vincular com outro app Ham2K',
			'switchAccounts.linkWithPolo' => 'Vincular com a conta da versão antiga',
			'switchAccounts.linkWithSiblingDescription' => 'Você tem outro app Ham2K instalado. Vincule com a conta usada nele.',
			'switchAccounts.siblingPrompt' => ({required Object app}) => 'Aprove a solicitação no ${app} e depois volte aqui.',
			'switchAccounts.openSiblingAgain' => ({required Object app}) => 'Abrir ${app} novamente',
			'switchAccounts.siblingNoGrant' => 'Não funcionou? Abra-o novamente ou volte e vincule de outra forma.',
			'switchAccounts.siblingOpenFailed' => ({required Object app}) => 'Não foi possível abrir ${app}.',
			'switchAccounts.siblingLinkRenewed' => ({required Object app}) => 'O link expirou e um novo está pronto — abra ${app} novamente.',
			'switchAccounts.tryAgain' => 'Tentar novamente',
			'switchAccounts.linkWithQr' => 'Vincular com um código QR',
			'switchAccounts.linkWithQrDescription' => 'Escaneie-o com um dispositivo que já usa a conta',
			'switchAccounts.linkWithEmail' => 'Vincular com um endereço de email',
			'switchAccounts.linkWithEmailDescription' => 'Confirme com um código ou um link por email',
			'switchAccounts.enterEmailPrompt' => 'Insira o endereço de email da conta que você quer que este dispositivo use.',
			'switchAccounts.emailAddress' => 'Endereço de e-mail',
			'switchAccounts.linkAccount' => 'Vincular conta',
			'switchAccounts.copiedCode' => 'Código copiado para a área de transferência',
			'switchAccounts.copyCode' => 'Copiar código',
			'switchAccounts.codePrompt' => ({required Object email}) => 'Abra o app Ham2K em um dispositivo já vinculado a ${email} e insira este código para aprovar a solicitação:',
			'switchAccounts.waitingForConfirmation' => 'Aguardando confirmação…',
			'switchAccounts.sendEmailInstead' => 'Enviar um email de confirmação em vez disso',
			'switchAccounts.emailSent' => ({required Object email}) => 'Um email foi enviado para ${email}. Abra-o e confirme a solicitação para vincular este dispositivo.',
			'switchAccounts.resendEmail' => 'Reenviar email',
			'switchAccounts.qrPrompt' => 'Escaneie este código QR com um dispositivo já vinculado à conta que você quer — por exemplo, com um app Ham2K no seu celular.',
			'switchAccounts.serverUnreachable' => 'Não foi possível acessar o servidor de sincronização. Tente novamente mais tarde.',
			'switchAccounts.emailRequired' => 'Insira um endereço de email para vincular.',
			'switchAccounts.noAccountForEmail' => ({required Object email}) => 'Nenhuma conta encontrada para ${email}.',
			'switchAccounts.serverRejected' => ({required Object error}) => 'O servidor de sincronização rejeitou a solicitação: ${error}',
			'switchAccounts.noLinkCode' => 'O servidor de sincronização não retornou um código de vínculo. Tente novamente mais tarde.',
			'switchAccounts.noConfirmationCode' => 'O servidor de sincronização não enviou um código de confirmação. Tente novamente mais tarde.',
			'switchAccounts.switchNotAccepted' => 'Essa conta não aceitou a mudança. Tente vinculá-la com um endereço de email.',
			'switchAccounts.requestFailed' => 'Algo deu errado na comunicação com o servidor de sincronização. Tente novamente mais tarde.',
			'switchAccounts.qsoCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} QSO', other: '${count} QSOs', ), 
			'switchAccounts.operationCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} operação', other: '${count} operações', ), 
			'qsonImport.title' => 'Importar Operação QSON',
			'qsonImport.description' => 'Crie uma nova operação a partir de um arquivo QSON, como o Modo Desenvolvedor exporta aqui ou no PoLo.',
			'qsonImport.importing' => ({required Object filename}) => 'Importando ${filename}…',
			'qsonImport.failed' => ({required Object filename, required Object error}) => 'Não foi possível importar ${filename}: ${error}',
			'qsonImport.pickerFailed' => ({required Object error}) => 'Não foi possível abrir um arquivo para importar: ${error}',
			'qsonImport.notUtf8' => ({required Object filename}) => '${filename} não é texto UTF-8, então não é um arquivo QSON',
			'qsonImport.notJson' => ({required Object filename}) => '${filename} não é um arquivo JSON, então não é um arquivo QSON',
			'qsonImport.notOperation' => ({required Object filename}) => '${filename} não contém uma operação QSON',
			'qsonImport.busy' => 'Uma importação já está em andamento. Aguarde a conclusão antes de iniciar outra.',
			'adifImport.title' => 'Importar QSOs de ADIF',
			'adifImport.reading' => ({required Object filename}) => 'Lendo ${filename}…',
			'adifImport.comparing' => ({required Object filename}) => 'Comparando ${filename} com importações anteriores…',
			'adifImport.totalInFile' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} registro', other: '${formatted} registros', ), 
			'adifImport.totalInFileUnique' => ({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${total} registros, ${unique} QSO único', other: '${total} registros, ${unique} QSOs únicos', ), 
			'adifImport.alreadyLogged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} já está no seu log', other: '${formatted} já estão no seu log', ), 
			'adifImport.importedBefore' => ({required Object date}) => 'Este arquivo já foi importado em ${date}',
			'adifImport.downloadCopy' => 'Baixá-lo',
			'adifImport.copyUnavailable' => ({required Object filename}) => 'Não foi possível baixar a cópia de ${filename}.',
			'adifImport.noCopyKept' => ({required Object filename}) => 'Nenhuma cópia de ${filename} foi guardada.',
			'adifImport.copySaved' => ({required Object location}) => 'Salvo em ${location}',
			'adifImport.copySavedNamed' => ({required Object names}) => 'Salvo como ${names}',
			'adifImport.deletedSkipped' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} foi excluído do seu log, então não será importado novamente', other: '${formatted} foram excluídos do seu log, então não serão importados novamente', ), 
			'adifImport.stationCallTitle' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} QSO não informa com qual indicativo foi feito', other: '${formatted} QSOs não informam com qual indicativo foram feitos', ), 
			'adifImport.stationCallLabel' => 'Importá-los como',
			'adifImport.stationCallConfirm' => 'Continuar',
			'adifImport.willImport' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} será importado', other: '${formatted} serão importados', ), 
			'adifImport.newContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} contato novo', other: '${formatted} contatos novos', ), 
			'adifImport.merging' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} será mesclado com um contato existente', other: '${formatted} serão mesclados com contatos existentes', ), 
			'adifImport.showChanges' => 'Mostrar alterações',
			'adifImport.hideChanges' => 'Ocultar alterações',
			'adifImport.replacedValue' => ({required Object field, required Object was, required Object now}) => '${field}: ${was} → ${now}',
			'adifImport.emptyValue' => '(vazio)',
			'adifImport.filledFields' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} campo vazio preenchido', other: '${formatted} campos vazios preenchidos', ), 
			'adifImport.moreContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'e mais ${count} contato', other: 'e mais ${formatted} contatos', ), 
			'adifImport.noReplacements' => 'Nada no seu log é substituído',
			'adifImport.unusable' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} não pode ser importado (sem indicativo)', other: '${formatted} não podem ser importados (sem indicativo)', ), 
			'adifImport.flagged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} precisa de uma análise mais detalhada', other: '${formatted} precisam de uma análise mais detalhada', ), 
			'adifImport.missingRefs' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Não foi possível ler as referências e confirmações de ${count} contato', other: 'Não foi possível ler as referências e confirmações de ${formatted} contatos', ), 
			'adifImport.partialRefs' => ({required num count, required Object programs, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'As referências ou confirmações de ${programs} podem estar incompletas para ${count} contato', other: 'As referências ou confirmações de ${programs} podem estar incompletas para ${formatted} contatos', ), 
			'adifImport.stackingTypesUnknown' => 'Contatos combinados podem perder uma referência — as atividades não informaram quais tipos se acumulam. Cancele e tente novamente para evitar isso.',
			'adifImport.nothingToImport' => 'Nada neste arquivo pode ser importado',
			'adifImport.confirm' => 'Importar',
			'adifImport.importing' => ({required Object filename}) => 'Importando ${filename}…',
			'adifImport.imported' => ({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} contato importado de ${filename}', other: '${formatted} contatos importados de ${filename}', ), 
			'adifImport.failed' => ({required Object filename, required Object error}) => 'Não foi possível importar ${filename}: ${error}',
			'adifImport.notAdif' => ({required Object filename}) => '${filename} não parece ser um arquivo ADIF',
			'adifImport.needsManage' => 'Apenas o proprietário ou um gerente desta operação compartilhada pode importar arquivos para ela',
			'adifImport.needsAccountManage' => 'Apenas o proprietário ou um gerente desta conta pode importar arquivos para ela',
			'adifImport.stationWarning' => ({required Object calls, required Object station}) => 'Aviso: este ADIF tem QSOs de ${calls}, mas eles serão importados como ${station} se você continuar.',
			'adifImport.stationCallJoin' => ' e ',
			'adifImport.noDate' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} não tem data e não pode ser importado', other: '${formatted} não têm data e não podem ser importados', ), 
			'adifImport.activationFound' => ({required Object refs}) => 'Este arquivo registra uma ativação de ${refs}.',
			'adifImport.addActivation' => 'Adicioná-la a esta operação',
			'adifImport.recordFailed' => ({required Object filename}) => 'Não foi possível salvar o registro da importação de ${filename}, então, ao importá-lo novamente, não haverá aviso de que já foi importado.',
			'adifImport.shortfall' => ({required Object written, required Object planned}) => 'Apenas ${written} de ${planned} puderam ser aplicados — o log mudou enquanto você decidia.',
			'adifImport.busy' => 'Uma importação já está em andamento. Aguarde a conclusão antes de iniciar outra.',
			'adifImport.tooMany' => ({required Object filename, required Object limit}) => '${filename} tem mais de ${limit} QSOs, o máximo que uma operação pode importar de uma vez.',
			'adifImport.tooManyDeveloper' => ({required Object filename, required Object limit}) => '${filename} tem mais de ${limit} QSOs. Importar um ADIF para uma operação serve para acrescentar alguns QSOs, não para trazer um log grande — use a visualização Logs para isso. O modo desenvolvedor permite importar mesmo assim, se você tiver certeza.',
			'adifImport.importAnyway' => 'Importar mesmo assim',
			'offline.statusOffline' => 'Internet: OFFLINE',
			'offline.statusOnline' => 'Internet: conectada',
			'offline.noRoute' => 'Nenhuma conexão de rede.',
			'offline.unreachable' => 'A rede está funcionando, mas nenhum servidor responde — muitas vezes é sinal de uma página de login esperando em um navegador.',
			'offline.reachable' => 'Todos os serviços respondendo normalmente.',
			'offline.whatStops' => 'Consultas, spots e arquivos de dados estão pausados. O registro e a sincronização com dispositivos próximos, não.',
			'offline.servicesTitle' => 'Serviços',
			'offline.noServices' => 'Nenhum serviço se manifestou ainda.',
			'offline.lastSuccess' => ({required Object when}) => 'Última resposta ${when} atrás',
			'offline.neverSucceeded' => 'Ainda não respondeu',
			'offline.nextAttempt' => ({required Object when}) => 'Próxima tentativa em ${when}',
			'offline.nextAttemptNow' => 'Próxima tentativa pendente',
			'offline.retry' => 'Tentar agora',
			'offline.retrying' => 'Tentando…',
			'offline.retryReached' => 'Online novamente.',
			_ => null,
		} ?? switch (path) {
			'offline.retryUnreachable' => 'Ainda sem resposta.',
			'offline.retryNotAttempted' => 'Nada para enviar agora.',
			'offline.retryThrottled' => 'Acabou de tentar — aguarde um momento.',
			'offline.retryDisabled' => 'A sincronização está desligada, então não há com o que testar.',
			'offline.syncService' => 'Sincronização Ham2K LoFi',
			'offline.retryInFlight' => 'Já está tentando — aguarde.',
			'exportSettings.defaultsDescription' => 'Configurações base para todas as exportações, com modelos separados de nome de arquivo e título para atividades de referência e outras atividades. Cada tipo de exportação pode fornecer seus próprios padrões ou configurações personalizadas.',
			'exportSettings.referenceActivities' => 'Atividades de Referência',
			'exportSettings.otherActivities' => 'Outras Atividades',
			'exportSettings.adifFields' => 'Campos ADIF',
			'exportSettings.loadFailed' => 'Não foi possível carregar as configurações de exportação.',
			'exportSettings.retry' => 'Tentar novamente',
			'exportSettings.compactFileNamesDescriptionOn' => 'Nomes de arquivo compactos, como N0CALL@US-1234-20260715.adi.',
			'exportSettings.compactFileNamesDescriptionOff' => 'Nomes de arquivo descritivos, como 2026-07-15 N0CALL at US-1234.adi.',
			'exportSettings.includePrivateDataDescriptionOn' => 'Incluindo nomes, endereços, emails, notas e localizações precisas nos arquivos ADIF.',
			'exportSettings.includePrivateDataDescriptionOff' => 'Omitindo nomes, endereços, emails e notas; limitando localizações a grids de seis caracteres.',
			'exportSettings.includeLookupDataDescriptionOn' => 'Incluindo informações de serviços de consulta de indicativos.',
			'exportSettings.includeLookupDataDescriptionOff' => 'Omitindo informações de serviços de consulta de indicativos; mantendo os valores inseridos manualmente.',
			'exportSettings.customTemplatesDescriptionOn' => 'Seus modelos personalizados estão ativos e podem ser editados abaixo.',
			'exportSettings.customTemplatesDescriptionOff' => 'Os modelos padrão estão ativos. Seus modelos personalizados ficam guardados para depois.',
			'exportSettings.type' => 'Tipo de exportação',
			'exportSettings.defaults' => 'Padrões',
			'exportSettings.includeLookupData' => 'Incluir dados de consulta',
			'exportSettings.customTemplates' => 'Modelos personalizados',
			'exportSettings.filenameTemplate' => 'Modelo de nome de arquivo',
			'exportSettings.compactFilenameTemplate' => 'Modelo de nome de arquivo compacto',
			'exportSettings.titleTemplate' => 'Modelo de título',
			'exportSettings.adifNotesTemplate' => 'Notas QSO ADIF',
			'exportSettings.adifCommentTemplate' => 'Comentários QSO ADIF',
			'exportSettings.adifQslMessageTemplate' => 'Mensagem QSL ADIF',
			'exportSettings.shared' => 'As configurações valem para todas as extensões que usam este tipo de exportação.',
			'templateEditor.previewLabel' => 'Pré-visualização:',
			'templateEditor.reset' => 'Redefinir',
			'templateEditor.docs' => 'Documentação de Modelos',
			'templateEditor.preview' => 'Pré-visualização de exemplo',
			'templateEditor.reference' => 'Referência de modelos',
			'templateEditor.attributes' => 'Atributos Disponíveis',
			'templateEditor.filters' => 'Filtros',
			'templateEditor.flowControl' => 'Controle de Fluxo',
			'templateEditor.unavailable' => 'A pré-visualização fica indisponível até as extensões estarem prontas.',
			'templateEditor.empty' => '(saída vazia)',
			'fileOpen.dropHint' => 'Solte seu arquivo aqui',
			'fileOpen.chooseTitle' => ({required Object filename}) => 'Abrir ${filename}',
			'fileOpen.cannotOpen' => ({required Object filename}) => 'Não é possível abrir ${filename}',
			'fileOpen.cannotOpenDetail' => 'Não reconhecemos o conteúdo deste arquivo',
			'fileOpen.installExtension' => 'Instalar a extensão',
			'fileOpen.importKeyboardShortcuts' => 'Importar como conjunto de atalhos de teclado',
			'fileOpen.importCwMessages' => 'Importar como conjunto de mensagens de CW',
			'fileOpen.importVoiceMessages' => 'Importar como conjunto de mensagens de voz',
			'fileOpen.importTheme' => 'Importar como tema',
			'fileOpen.importIntoLogs' => 'Importar para Logs',
			'fileOpen.importInto' => ({required Object name}) => 'Importar para ${name}',
			'fileOpen.importAsOperation' => 'Importar como nova operação',
			'fileOpen.importLayoutInto' => ({required Object view}) => 'Importar como layout de ${view}',
			'fileOpen.importChaseClaims' => 'Importar para Caça',
			'sharedOperations.joined' => 'Você entrou em uma operação compartilhada',
			'sharedOperations.joinedFor' => ({required Object owner}) => 'Você entrou em uma operação compartilhada de ${owner}',
			'sharedOperations.asked' => 'Você pediu para entrar. O proprietário ou um gerente decidirá',
			'sharedOperations.askedTo' => ({required Object title, required Object owner}) => 'Você pediu para entrar em ${title}. ${owner} ou um gerente decidirá',
			'sharedOperations.unknownCode' => 'Nenhuma operação compartilhada tem esse código de entrada',
			'sharedOperations.removed' => 'Este dispositivo foi removido dessa operação',
			'sharedOperations.rateLimited' => 'Muitas tentativas. Tente novamente mais tarde',
			'sharedOperations.rateLimitedFor' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Muitas tentativas. Tente novamente em ${count} minuto', other: 'Muitas tentativas. Tente novamente em ${count} minutos', ), 
			'sharedOperations.ownOperation' => 'Essa é uma das suas operações',
			'sharedOperations.unexpected' => 'Não foi possível entrar: a resposta não foi compreendida',
			'sharedOperations.noAccount' => 'Ligue a sincronização em Configurações para entrar em uma operação compartilhada',
			'sharedOperations.failed' => ({required Object error}) => 'Não foi possível entrar: ${error}',
			'sharedOperations.unavailable' => 'Não foi possível acessar o servidor de sincronização para entrar',
			'sharedOperations.noNearby' => 'Nenhum dispositivo próximo tem esse código de entrada, e não é possível acessar o servidor de sincronização',
			'sharedOperations.request' => ({required Object call}) => '${call} pede para entrar',
			'sharedOperations.requestTo' => ({required Object call, required Object title}) => '${call} pede para entrar em ${title}',
			'sharedOperations.requestOpen' => 'Abrir',
			'sharedOperations.joinedTo' => ({required Object title}) => 'Você entrou em ${title}',
			'sharedOperations.declinedFor' => ({required Object owner}) => 'Sua solicitação para entrar na operação compartilhada de ${owner} foi recusada',
			'sharedOperations.declined' => 'Sua solicitação para entrar em uma operação compartilhada foi recusada',
			'sharedOperations.recoverFrom' => ({required Object title, required Object device}) => 'Recuperar ${title} de ${device}?',
			'sharedOperations.recoverAnyFrom' => ({required Object device}) => 'Recuperar sua operação compartilhada de ${device}?',
			'sharedOperations.recover' => 'Recuperar',
			'sharedOperations.recoverLater' => 'Agora não',
			'sharedOperations.proposed.kept' => ({required Object title}) => 'Os membros guardaram ${title} enquanto seus dispositivos estavam ausentes',
			'sharedOperations.proposed.keptAny' => 'Os membros guardaram uma das suas operações compartilhadas enquanto seus dispositivos estavam ausentes',
			'sharedOperations.proposed.review' => 'Revisar',
			'sharedOperations.proposed.title' => 'O que os membros guardaram',
			'sharedOperations.proposed.body' => 'Enquanto seus dispositivos estavam ausentes, os dispositivos dos membros guardaram esta operação compartilhada. Aceite para adicioná-la aos seus logs com tudo o que eles guardaram.',
			'sharedOperations.proposed.station' => ({required Object call}) => 'Estação: ${call}',
			'sharedOperations.proposed.qsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${count} contato', other: '${count} contatos', ), 
			'sharedOperations.proposed.members' => ({required Object calls}) => 'Guardada por ${calls}',
			'sharedOperations.proposed.accept' => 'Aceitar',
			'sharedOperations.proposed.unreadable' => 'Não foi possível ler o que os membros guardaram. Tente novamente mais tarde',
			'sharedOperations.proposed.gone' => 'Não há mais nada pendente para esta operação',
			'sharedOperations.proposed.notTaken' => 'Não foi possível adicionar esta operação aos seus logs',
			'sharedOperations.proposed.noRecord' => 'Os membros guardaram os contatos, mas não a operação em si. Tente novamente depois que eles sincronizarem',
			'sharedOperations.ended.offer' => ({required Object title}) => '${title} terminou. Guardar uma cópia nos seus logs?',
			'sharedOperations.ended.offerAny' => 'Uma operação compartilhada terminou. Guardar uma cópia nos seus logs?',
			'sharedOperations.ended.keep' => 'Guardar uma cópia',
			'sharedOperations.ended.noThanks' => 'Não, obrigado',
			'sharedOperations.ended.notKept' => ({required Object title}) => 'Não foi possível guardar uma cópia de ${title}. Tentar novamente?',
			'sharedOperations.ended.untitled' => 'uma operação compartilhada',
			'sharedOperations.ended.purgedEnded' => ({required Object title}) => 'Removemos ${title} deste dispositivo: o compartilhamento terminou',
			'sharedOperations.ended.purgedRemoved' => ({required Object title}) => 'Removemos ${title} deste dispositivo: você foi removido dela',
			'sharedOperations.ended.purgedLeft' => ({required Object title}) => 'Removemos ${title} deste dispositivo: você saiu dela',
			'sharedOperations.noAnswer' => 'O dispositivo próximo com esse código de entrada não respondeu. Tente novamente',
			'sharedOperations.refused.title' => 'Alteração não salva',
			'sharedOperations.refused.sharingEnded' => 'Esta operação compartilhada terminou. Você ainda pode lê-la, mas não alterá-la',
			'sharedOperations.refused.notAdmitted' => 'Este dispositivo não está participando desta operação compartilhada no momento, então não pode alterá-la',
			'sharedOperations.refused.noMaker' => 'A sincronização precisa estar ligada e conectada à sua conta para registrar nesta operação compartilhada',
			'sharedOperations.refused.viewOnly' => 'Você pode ver esta operação compartilhada, mas não registrar nela',
			'sharedOperations.refused.notOwnContact' => 'Nesta operação compartilhada, você só pode alterar os contatos que este dispositivo registrou',
			'sharedOperations.refused.needsManage' => 'Só o proprietário ou um gerente desta operação compartilhada pode alterar isso',
			'sharedOperations.refused.needsOwner' => 'Só o proprietário desta operação compartilhada pode alterar isso',
			'diagInfo.title' => 'Informações de Diagnóstico',
			'diagInfo.gathering' => 'Coletando informações de diagnóstico…',
			'diagInfo.copy' => 'Copiar',
			'diagInfo.copied' => 'Informações de diagnóstico copiadas para a área de transferência',
			'diagInfo.send' => 'Enviar ao servidor',
			'diagInfo.sent' => 'Enviado. Obrigado!',
			'diagInfo.notSent' => 'Esta build não pode enviar relatos. Copie o texto e envie para nós',
			'diagInfo.sendFailed' => 'Não foi possível enviar. Copie o texto e envie para nós',
			'diagInfo.offline' => 'Você está offline. Copie o texto e envie para nós',
			'diagInfo.copyFailed' => 'Não foi possível copiar. Selecione o texto e copie manualmente',
			'wrapped.title' => ({required Object year}) => 'Wrapped ${year}',
			'wrapped.close' => 'Fechar Wrapped',
			'wrapped.previous' => 'Slide anterior',
			'wrapped.next' => 'Próximo slide',
			'wrapped.shareMessage' => ({required Object year}) => 'Meu ${year} no ar, com o Ham2K Power Logger #Ham2KWrapped',
			'wrapped.fileName' => ({required Object year, required Object slide}) => 'wrapped-${year}-${slide}',
			'wrapped.shareFailed' => 'Não foi possível compartilhar o slide. Tente novamente.',
			'wrapped.saveFailed' => ({required Object error}) => 'Não foi possível salvar o slide: ${error}',
			'wrapped.copyFailed' => 'A área de transferência não aceitou a imagem. Tente novamente.',
			'wrapped.footer.whose' => ({required Object call}) => '${call} em',
			'wrapped.intro.kicker' => 'Seu',
			'wrapped.intro.onTheAir' => 'no ar',
			'wrapped.intro.counting' => ({required Object percent}) => 'Sintonizando… ${percent}%',
			'wrapped.intro.error' => 'Não foi possível ler seu log',
			'wrapped.intro.notEnough' => ({required Object count, required Object year}) => 'O Wrapped precisa de ${count} QSOs em ${year}',
			'wrapped.intro.swipe' => 'Deslize para cima para desembrulhar seu ano!',
			'wrapped.intro.swipeDesktop' => 'Role para baixo para desembrulhar seu ano!',
			'wrapped.totals.kicker' => 'Este ano você registrou',
			'wrapped.totals.qsos' => 'QSOs',
			'wrapped.totals.operations' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'em ${fmtCount} operação', other: 'em ${fmtCount} operações', ), 
			'wrapped.totals.days' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'em ${fmtCount} dia', other: 'em ${fmtCount} dias diferentes', ), 
			'wrapped.totals.hours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'em mais de uma hora no ar', other: 'em mais de ${fmtCount} horas no ar', ), 
			'wrapped.totals.minutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'em mais de um minuto no ar', other: 'em mais de ${fmtCount} minutos no ar', ), 
			'wrapped.totals.everyMinutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${fmtCount} minuto', other: '${fmtCount} minutos', ), 
			'wrapped.totals.everyHours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${fmtCount} hora', other: '${fmtCount} horas', ), 
			'wrapped.totals.every' => ({required Object every}) => 'É um QSO a cada ${every},',
			'wrapped.totals.allYear' => 'o ano inteiro.',
			'wrapped.bandsModes.kicker' => 'Sua casa no dial foi',
			'wrapped.bandsModes.busiest' => ({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${freq} · ${fmtCount} QSO', other: '${freq} · ${fmtCount} QSOs', ), 
			'wrapped.bandsModes.cwLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${fmtCount} QSO em CW faz de você', other: '${fmtCount} QSOs em CW fazem de você', ), 
			'wrapped.bandsModes.phoneLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${fmtCount} QSO em fonia faz de você', other: '${fmtCount} QSOs em fonia fazem de você', ), 
			'wrapped.bandsModes.dataLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${fmtCount} QSO digital faz de você', other: '${fmtCount} QSOs digitais fazem de você', ), 
			'wrapped.bandsModes.cwPersona' => 'um fino apreciador de CW',
			'wrapped.bandsModes.phonePersona' => 'uma voz das ondas do rádio',
			'wrapped.bandsModes.dataPersona' => 'um encantador de modos digitais',
			'wrapped.activations.kicker' => 'Você saiu a campo e ativou',
			'wrapped.activations.countLine' => ({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'em ${fmtCount} ativação ${program} completa', other: 'em ${fmtCount} ativações ${program} completas', ), 
			'wrapped.activations.favorite' => 'Seu lugar favorito',
			'wrapped.activations.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${fmtCount} ativação', other: '${fmtCount} ativações', ), 
			'wrapped.hunting.kicker' => 'Do outro lado, você caçou',
			'wrapped.hunting.countLine' => ({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'em ${fmtCount} QSO ${program}', other: 'em ${fmtCount} QSOs ${program}', ), 
			'wrapped.hunting.favorite' => 'Para onde você sempre voltou',
			'wrapped.hunting.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${fmtCount} QSO', other: '${fmtCount} QSOs', ), 
			'wrapped.programRefs' => ({required Object unit, required Object program}) => '${unit} ${program}',
			'wrapped.programs.pota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'parque', other: 'parques', ), 
			'wrapped.programs.sota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'pico', other: 'picos', ), 
			'wrapped.programs.wwff' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'reserva natural', other: 'reservas naturais', ), 
			'wrapped.programs.gma' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'pico', other: 'picos', ), 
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
			'wrapped.programs.zlota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'lugar', other: 'lugares', ), 
			'wrapped.programs.pga' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'gmina', other: 'gminas', ), 
			'wrapped.programs.generic' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'referência', other: 'referências', ), 
			'wrapped.people.kicker' => 'Você trabalhou',
			'wrapped.people.stations' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'estação diferente', other: 'estações diferentes', ), 
			'wrapped.people.once' => ({required Object fmtCount}) => '${fmtCount} delas apenas uma vez',
			'wrapped.people.bestie' => 'Seu melhor amigo no ar',
			'wrapped.people.together' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${fmtCount} QSO juntos', other: '${fmtCount} QSOs juntos', ), 
			'wrapped.people.regulars' => 'Também na sua discagem rápida',
			'wrapped.people.qsos' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: '${fmtCount} QSO', other: '${fmtCount} QSOs', ), 
			'wrapped.dxcc.kicker' => 'Seus sinais chegaram a',
			'wrapped.dxcc.entities' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'entidade DXCC', other: 'entidades DXCC', ), 
			'wrapped.dxcc.continents' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'em ${fmtCount} continente', other: 'em ${fmtCount} continentes', ), 
			'wrapped.dxcc.newToLog' => ({required Object fmtCount}) => 'Novas no seu log: ${fmtCount}',
			'wrapped.dxcc.andMore' => ({required Object fmtCount}) => 'e ${fmtCount} mais',
			'wrapped.dxcc.mostWorked' => 'Mais trabalhadas',
			'wrapped.map.kicker' => 'Onde seus QSOs foram parar',
			'wrapped.map.gridSquares' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'grid', other: 'grids', ), 
			'wrapped.map.fields' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'em ${fmtCount} campo Maidenhead', other: 'em ${fmtCount} campos Maidenhead', ), 
			'wrapped.map.ours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'e você operou de ${fmtCount} grid', other: 'e você operou de ${fmtCount} grids', ), 
			'wrapped.distance.kicker' => 'Seus sinais viajaram',
			'wrapped.distance.km' => 'quilômetros',
			'wrapped.distance.miles' => 'milhas',
			'wrapped.distance.moon' => ({required Object fmtCount}) => 'Isso dá ${fmtCount} viagens à Lua',
			'wrapped.distance.laps' => ({required Object fmtCount}) => 'Isso dá ${fmtCount} voltas ao redor da Terra',
			'wrapped.distance.partLap' => ({required Object percent}) => 'Isso dá ${percent}% de uma volta ao redor da Terra',
			'wrapped.distance.longest' => 'Seu QSO mais distante chegou a',
			'wrapped.time.kicker' => 'Seus horários de operação dizem',
			'wrapped.time.nightOwl' => 'Coruja Noturna',
			'wrapped.time.nightOwlLine' => 'As bandas são melhores depois que escurece',
			'wrapped.time.earlyBird' => 'Patrulha do Amanhecer',
			'wrapped.time.earlyBirdLine' => 'No ar antes do café da manhã',
			'wrapped.time.lunchBreak' => 'Operador da Hora do Almoço',
			'wrapped.time.lunchBreakLine' => 'Sanduíche em uma mão, microfone na outra',
			'wrapped.time.weekendWarrior' => 'Guerreiro de Fim de Semana',
			'wrapped.time.weekendWarriorLine' => 'Sábados e domingos são do rádio',
			'wrapped.time.anytime' => 'Operador de Qualquer Hora',
			'wrapped.time.anytimeLine' => 'Toda hora é hora de rádio',
			'wrapped.time.bestHour' => ({required num count, required Object fmtCount, required Object date, required Object time}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Melhor hora: ${fmtCount} QSO, ${date} às ${time}', other: 'Melhor hora: ${fmtCount} QSOs, ${date} às ${time}', ), 
			'wrapped.time.busiestDay' => ({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('pt'))(count, one: 'Dia mais movimentado: ${date}, ${fmtCount} QSO', other: 'Dia mais movimentado: ${date}, ${fmtCount} QSOs', ), 
			'wrapped.endings.kicker' => 'Você trabalhou indicativos terminados em',
			'wrapped.endings.kickerAll' => 'Indicativos terminados em todas as letras,',
			'wrapped.endings.aToZ' => 'de A a Z',
			'wrapped.endings.ofLetters' => ({required Object total}) => 'de ${total} letras',
			'wrapped.endings.all' => 'Todas, sem exceção.',
			'wrapped.endings.missing' => ({required Object letters}) => 'Ainda faltando: ${letters}',
			'wrapped.endings.missingCount' => ({required Object fmtCount}) => '${fmtCount} letras ainda por encontrar',
			'wrapped.endings.nextYear' => 'Algo para caçar no ano que vem',
			'wrapped.support.weWantTo' => 'Queremos dizer',
			'wrapped.support.thankYou' => 'Obrigado',
			'wrapped.support.trusting' => 'por confiar todos esses QSOs ao Ham2K!',
			'wrapped.support.isSupporter' => ({required Object year}) => 'e obrigado por ser um apoiador de ${year}!',
			'wrapped.support.moreHelp' => 'Mas toda ajuda a mais é bem-vinda para manter este projeto em andamento.',
			'wrapped.support.isSubscriber' => 'e obrigado por ser assinante!',
			'wrapped.support.badgeToo' => ({required Object year}) => 'Quer o selo de ${year} também?',
			'wrapped.support.lastChance' => ({required Object year}) => 'Esta é sua última chance de conseguir o selo de ${year}',
			'wrapped.support.openSource' => 'Este app é gratuito e de código aberto.',
			'wrapped.support.relyOnYou' => 'Contamos com o apoio de usuários como você para manter este projeto em andamento!',
			'wrapped.support.sharingHelps' => 'Hoje não? Compartilhar seu Wrapped também ajuda.',
			'wrapped.support.become' => ({required Object year}) => 'Tornar-se Apoiador de ${year}',
			'wrapped.support.contributeMore' => 'Contribuir mais',
			'wrapped.notice.title' => 'É hora de refletir',
			'wrapped.notice.text' => ({required Object year}) => 'sobre o seu ${year}',
			'wrapped.notice.go' => 'Vamos lá!',
			'wrapped.settingsRow.title' => ({required Object year}) => 'Wrapped ${year}',
			'wrapped.settingsRow.description' => 'Seu ano no radioamadorismo!',
			_ => null,
		};
	}
}
