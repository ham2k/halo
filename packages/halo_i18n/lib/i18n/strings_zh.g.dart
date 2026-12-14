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
class TranslationsZh extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsZh({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.zh,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <zh>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsZh _root = this; // ignore: unused_field

	@override 
	TranslationsZh $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsZh(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$zh common = _Translations$common$zh._(_root);
	@override late final _Translations$onboarding$zh onboarding = _Translations$onboarding$zh._(_root);
	@override late final _Translations$startScreen$zh startScreen = _Translations$startScreen$zh._(_root);
	@override late final _Translations$testerOverlay$zh testerOverlay = _Translations$testerOverlay$zh._(_root);
	@override late final _Translations$extensionsPanel$zh extensionsPanel = _Translations$extensionsPanel$zh._(_root);
	@override late final _Translations$home$zh home = _Translations$home$zh._(_root);
	@override late final _Translations$chase$zh chase = _Translations$chase$zh._(_root);
	@override late final _Translations$dialogs$zh dialogs = _Translations$dialogs$zh._(_root);
	@override late final _Translations$operation$zh operation = _Translations$operation$zh._(_root);
	@override late final _Translations$map$zh map = _Translations$map$zh._(_root);
	@override late final _Translations$mapsView$zh mapsView = _Translations$mapsView$zh._(_root);
	@override late final _Translations$activitiesView$zh activitiesView = _Translations$activitiesView$zh._(_root);
	@override late final _Translations$loggingControls$zh loggingControls = _Translations$loggingControls$zh._(_root);
	@override late final _Translations$formChrome$zh formChrome = _Translations$formChrome$zh._(_root);
	@override late final _Translations$qsoEditForm$zh qsoEditForm = _Translations$qsoEditForm$zh._(_root);
	@override late final _Translations$qsoList$zh qsoList = _Translations$qsoList$zh._(_root);
	@override late final _Translations$loggingPanel$zh loggingPanel = _Translations$loggingPanel$zh._(_root);
	@override late final _Translations$fyi$zh fyi = _Translations$fyi$zh._(_root);
	@override late final _Translations$callInfo$zh callInfo = _Translations$callInfo$zh._(_root);
	@override late final _Translations$settings$zh settings = _Translations$settings$zh._(_root);
	@override late final _Translations$commands$zh commands = _Translations$commands$zh._(_root);
	@override late final _Translations$commandDialog$zh commandDialog = _Translations$commandDialog$zh._(_root);
	@override late final _Translations$sets$zh sets = _Translations$sets$zh._(_root);
	@override late final _Translations$themes$zh themes = _Translations$themes$zh._(_root);
	@override late final _Translations$keyboardShortcuts$zh keyboardShortcuts = _Translations$keyboardShortcuts$zh._(_root);
	@override late final _Translations$expiredBuild$zh expiredBuild = _Translations$expiredBuild$zh._(_root);
	@override late final _Translations$staleness$zh staleness = _Translations$staleness$zh._(_root);
	@override late final _Translations$spotting$zh spotting = _Translations$spotting$zh._(_root);
	@override late final _Translations$dataFiles$zh dataFiles = _Translations$dataFiles$zh._(_root);
	@override late final _Translations$updates$zh updates = _Translations$updates$zh._(_root);
	@override late final _Translations$extensionService$zh extensionService = _Translations$extensionService$zh._(_root);
	@override late final _Translations$gpsFollower$zh gpsFollower = _Translations$gpsFollower$zh._(_root);
	@override late final _Translations$operationLocationScreen$zh operationLocationScreen = _Translations$operationLocationScreen$zh._(_root);
	@override late final _Translations$versionLabel$zh versionLabel = _Translations$versionLabel$zh._(_root);
	@override late final _Translations$notices$zh notices = _Translations$notices$zh._(_root);
	@override late final _Translations$syncAccount$zh syncAccount = _Translations$syncAccount$zh._(_root);
	@override late final _Translations$deepLink$zh deepLink = _Translations$deepLink$zh._(_root);
	@override late final _Translations$confirmDevice$zh confirmDevice = _Translations$confirmDevice$zh._(_root);
	@override late final _Translations$switchAccounts$zh switchAccounts = _Translations$switchAccounts$zh._(_root);
	@override late final _Translations$qsonImport$zh qsonImport = _Translations$qsonImport$zh._(_root);
	@override late final _Translations$adifImport$zh adifImport = _Translations$adifImport$zh._(_root);
	@override late final _Translations$offline$zh offline = _Translations$offline$zh._(_root);
	@override late final _Translations$exportSettings$zh exportSettings = _Translations$exportSettings$zh._(_root);
	@override late final _Translations$templateEditor$zh templateEditor = _Translations$templateEditor$zh._(_root);
	@override late final _Translations$fileOpen$zh fileOpen = _Translations$fileOpen$zh._(_root);
	@override late final _Translations$sharedOperations$zh sharedOperations = _Translations$sharedOperations$zh._(_root);
	@override late final _Translations$diagInfo$zh diagInfo = _Translations$diagInfo$zh._(_root);
	@override late final _Translations$wrapped$zh wrapped = _Translations$wrapped$zh._(_root);
}

// Path: common
class _Translations$common$zh extends Translations$common$en {
	_Translations$common$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get save => '保存';
	@override String get ok => '确定';
	@override String get cancel => '取消';
	@override String get delete => '删除';
	@override String get create => '创建';
	@override String get error => '错误';
	@override String get close => '关闭';
	@override String get done => '完成';
	@override String get revert => '恢复';
	@override String get callsign => '呼号';
	@override String get clear => '清除';
	@override String get dismiss => '忽略';
	@override String get copyDetails => '复制详情';
	@override String get expand => '展开';
	@override String get collapse => '收起';
	@override late final _Translations$common$list$zh list = _Translations$common$list$zh._(_root);
}

// Path: onboarding
class _Translations$onboarding$zh extends Translations$onboarding$en {
	_Translations$onboarding$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get welcomeHeading => '欢迎使用 Ham2K Power Logger！';
	@override String get welcomeBody => '请回答几个问题，帮助我们更好地满足您的需求。';
	@override String get skip => '跳过';
	@override String get kContinue => '继续';
	@override String get back => '返回';
	@override String get next => '下一步';
	@override String get done => '完成';
	@override String get callsignTitle => '您的呼号是什么？';
	@override String get callsignBody => '您需要持有业余无线电操作证书，此应用才对您有用';
	@override String get callsignLabel => '操作员呼号';
	@override String get alreadyHaveAccount => '已有账户？';
	@override String get foundSiblingTitle => '链接现有账户？';
	@override String foundSiblingBody({required Object app}) => '我们在此设备上找到了 ${app}。将此应用链接到同一账户，您的呼号和日志就会同步过来。';
	@override String get foundPoloBody => '我们在此设备上找到了旧版 Ham2K Portable Logger。将此应用链接到同一账户，您的呼号和日志就会同步过来。';
	@override String get foundSiblingsBody => '我们在此设备上找到了其他 Ham2K 应用。将此应用链接到其中一个账户，您的呼号和日志就会同步过来。';
	@override String linkWithApp({required Object app}) => '与 ${app} 链接';
	@override String get linkWithPolo => '与旧版中的账户链接';
	@override String get setUpFresh => '全新设置';
	@override String get activitiesTitle => '喜爱的活动';
	@override String get activitiesBody => '您对以下热门激活项目感兴趣吗？';
	@override String get activitiesFooter => '（更多选项请见设置）';
	@override String get activityPota => 'Parks On The Air';
	@override String get activitySota => 'Summits On The Air';
	@override String get activityWwff => 'World Wide Flora & Fauna';
	@override String get syncTitle => '云同步';
	@override String get syncBody => 'Ham2K Log Filer 会在云端备份您的日志，并在您使用 Ham2K 应用的所有设备之间同步。';
	@override String get syncPricing => '免费！不过付费订阅会让它更快。';
	@override String get syncLabel => '启用云同步';
	@override String get syncOffWarning => '警告：这会增加丢失操作数据的风险，例如设备崩溃或丢失时。';
	@override String get notNow => '暂不';
	@override String get consentTitle => '数据与隐私';
	@override String get consentUsageBody => '为了帮助我们改进应用，我们希望收集性能、崩溃和应用使用数据。';
	@override String get consentUsageLabel => '分享应用使用数据';
	@override String get consentOperationBody => '某些功能可能会将您的操作数据共享给其他用户。您可以随时选择退出。';
	@override String get consentOperationLabel => '共享操作数据';
	@override String get finishingSetupTitle => '正在完成设置…';
	@override String get finishingSetup => '正在下载参考数据…';
}

// Path: startScreen
class _Translations$startScreen$zh extends Translations$startScreen$en {
	_Translations$startScreen$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get credits => '由 KI2D 和朋友们制作';
}

// Path: testerOverlay
class _Translations$testerOverlay$zh extends Translations$testerOverlay$en {
	_Translations$testerOverlay$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get tape => '注意：施工中';
	@override String get warningTitle => '此应用仍在开发中';
	@override String get warningBody => '大多数功能还坑坑洼洼，到处都有绊脚的地方。请定期检查更新。';
	@override String whatsNew({required Object build}) => '构建 ${build} 的新内容';
	@override String get thanks => '感谢您冒着丢失日志的风险来帮助我们改进此应用！';
}

// Path: extensionsPanel
class _Translations$extensionsPanel$zh extends Translations$extensionsPanel$en {
	_Translations$extensionsPanel$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get categoryActivity => '活动';
	@override String get categoryAward => '奖项';
	@override String get categoryContest => '竞赛';
	@override String get categoryLookup => '呼号查询';
	@override String get categorySpots => 'Spot 来源';
	@override String get categoryDashboard => '仪表盘面板';
	@override String get categoryIntegration => '集成';
	@override String get categoryOther => '其他扩展';
	@override String get searchHint => '搜索扩展';
	@override String get applying => '正在应用扩展更改，这可能需要一些时间…';
	@override String get noMatches => '没有与搜索匹配的扩展';
	@override String get installFromFile => '从文件安装…';
	@override String installVersion({required Object version}) => '版本 ${version}';
	@override String screenshotLabel({required Object n, required Object count}) => '截图 ${n} / ${count}';
	@override String get aboutSection => '关于此扩展';
	@override String moreScreenshots({required Object count}) => '+${count}';
	@override String get previousScreenshot => '上一张截图';
	@override String get nextScreenshot => '下一张截图';
	@override String get screenshotUnavailable => '截图不可用';
	@override String get canReach => '此扩展可以访问';
	@override String canHoldConnection({required Object host}) => '${host}，通过持续连接';
	@override String get canHoldLocalConnection => '本地网络上的设备，通过持续连接';
	@override String canHearProgram({required Object program}) => '本地网络上的 ${program}，用于监听它发送的内容';
	@override String canSendProgram({required Object program}) => '本地网络上的 ${program}，用于向它发送消息';
	@override String canHearAndSendProgram({required Object program}) => '本地网络上的 ${program}，用于监听它发送的内容并向它发送消息';
	@override String get canUseLocation => '您的位置';
	@override String get canReadRadio => '您的电台、天线开关和旋转器，用于读取其设置';
	@override String get canControlRadio => '您的电台、天线开关和旋转器，用于控制它们并发射——调谐、功率、CW、语音存储、PTT、天线和指向';
	@override String get canCommandRadioRaw => '您的电台，用于以其自身协议向它发送任何命令——包括会发射或更改其设置的命令';
	@override String get canReadCluster => 'DX Cluster，以您的身份登录，用于读取它发送的内容';
	@override String get canSpotCluster => 'DX Cluster，以您的身份登录，用于以您的名义发布 Spot';
	@override String get canCommandCluster => 'DX Cluster，以您的身份登录，用于以您的名义向它发送任何命令';
	@override String get canSetUserAgent => '以自己的名称向服务器表明身份';
	@override String get canChangeSettings => '您的设置，用于通过其命令或自行更改其中任何一项；通过其命令还可更改开发者模式和实验功能';
	@override String get canControlLayouts => '您的布局，用于在布局之间切换、将面板置于最前，以及添加它自己的布局';
	@override String get canControlTheme => '应用的颜色，用于在它运行期间，在某个视图、布局或面板中用它的颜色覆盖您的颜色';
	@override String get canDownloadAnyUrl => '来自任意网址的数据文件，例如您提供给它的网址';
	@override String get canChangeDraft => '您正在记录的通联，用于在您输入时更改其任何字段，包括呼号';
	@override String get canCapture => '您捕获的 QSO，用于添加其他程序记录的通联，这些通联会加入接收它们的操作，并随这些程序的改动而更改或删除';
	@override String get noCapabilities => '它不请求应用之外的任何权限。';
	@override String get sandboxNote => '扩展在沙盒中运行：无法访问您的文件，网络访问也仅限于此处列出的范围。';
	@override String get installAction => '安装';
	@override String get updateAction => '更新';
	@override String get installFailed => '无法安装该扩展';
	@override String get uninstallAction => '移除';
	@override String uninstallTitle({required Object name}) => '移除 ${name}？';
	@override String get uninstallBody => '此扩展及其设置将被移除。您的日志不受影响。';
	@override String installedMessage({required Object name}) => '已安装 ${name}';
	@override String get installDownloading => '正在下载…';
	@override String get installWaiting => '正在等待安装…';
	@override String get installInstalling => '正在安装…';
	@override String get installAwaitingApproval => '正在等待您的批准…';
	@override String installAlreadyRunning({required Object name}) => '${name} 已在安装中。';
	@override String updatedTo({required Object version}) => '已更新到 ${version}';
	@override String installIncomplete({required Object name}) => '${name} 的安装未完成。可能需要重新安装。';
	@override String uninstallFailed({required Object name}) => '无法移除 ${name}';
	@override String installedFrom({required Object source}) => '下载自 ${source}';
	@override String secretsTitle({required Object name}) => '${name} 已保存的登录信息';
	@override String secretsQuestion({required Object source, required Object name, required Object installedSource}) => '您正在从 ${source} 安装 ${name}，但您现有的版本来自 ${installedSource}。是否允许它访问您为该版本保存的登录信息和密码？';
	@override String get secretsAllow => '允许';
	@override String get secretsRemove => '移除它们';
	@override String get sourceHam2k => 'Ham2K 目录';
	@override String get sourceFile => '文件';
	@override String secretsNotRemoved({required Object name}) => '无法全部移除 ${name} 已保存的登录信息，因此未安装。您现有的版本保持不变。';
	@override String secretsNotCarried({required Object name}) => '无法将已保存的登录信息全部复制到 ${name}，因此未安装。它要替换的扩展保持不变。';
	@override String installSourceUnknown({required Object name}) => '无法确定已安装的 ${name} 来自何处，因此未更新。';
	@override String downloadFailed({required Object source, required Object status}) => '${source} 对该扩展返回了 ${status}。';
	@override String get downloadTooLarge => '该下载文件太大，不可能是扩展。';
	@override String get downloadNotSecure => '该下载被重定向到了不安全的位置。';
	@override String get catalogLoading => '正在加载目录…';
	@override String get catalogUnreachable => '无法访问目录';
	@override String get builtIn => '内置';
	@override String get updateAvailableBadge => '有更新可用';
	@override String get updatesAvailableTitle => '扩展更新';
	@override String updateAvailableFor({required Object name}) => '${name} 有更新可用。';
	@override String updatesAvailable({required Object names, required Object count}) => '${names} 及另外 ${count} 个扩展需要更新。';
	@override String updatesAvailableFor({required Object names}) => '${names} 需要更新。';
	@override String get pendingUpdatesSection => '待处理的更新';
	@override String get updateAllAction => '全部更新';
	@override String get updatesUnderWay => '这些更新已在进行中。';
	@override String get updatesNothingLeft => '您的扩展均为最新版本。';
	@override String get updatesNoticeAction => '更多信息';
	@override String updateAllTitle({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '更新 ${count} 个扩展？',
	);
	@override String get upgradeDoneTitle => '您的扩展已就绪';
	@override String get upgradeDoneBody => '它们现在来自 Ham2K 扩展目录，因此无需等待应用新版本即可更新。';
	@override String upgradeDoneUnserved({required Object names}) => '未升级：${names}。';
	@override String upgradeDoneRefused({required Object names}) => '无法运行：${names}。';
	@override String get upgradeDoneRefusedHint => '它们仍已安装，并在 设置 › 扩展 中有标记——在那里更新即可恢复。';
	@override String get upgradeDoneUnservedHint => '目录中没有它们的直接替代品，请在目录中寻找能涵盖您所用功能的扩展。';
	@override String get retiredQp => 'QSO Party';
	@override String get retiredStateparks => '州立公园活动';
	@override String upgradeDoneMissing({required Object count}) => '您有 ${count} 个扩展尚未下载。下次能访问扩展目录时会自动下载。';
	@override String get runtimeDeadBody => '您的扩展无法启动。重启应用应该可以恢复。';
	@override String get refusedTitle => '部分扩展无法运行';
	@override String get upgradeBusyTitle => '仍在设置中';
	@override String get upgradeRuntimeDeadTitle => '您的扩展未在运行';
	@override String get restoreTitle => '您的部分扩展缺失';
	@override String get restoreBody => '您安装的这些扩展不在此设备上。我们可以从 Ham2K 扩展目录重新下载：';
	@override String get restoreFromFile => '这些是从文件安装的。请从其文件重新安装，或忘记它们：';
	@override String get restoreOtherCatalog => '这些是从其他扩展目录安装的，因此此处无法获取：';
	@override String get restoreForget => '忘记';
	@override String get restoreInstall => '安装';
	@override String get restoreLater => '稍后';
	@override String get restoreInstalling => '正在安装您的扩展…';
	@override String get restoreDoneTitle => '您的扩展已恢复';
	@override String restoreDoneBody({required Object names}) => '已重新安装：${names}。';
	@override String get restorePartialTitle => '部分扩展无法安装';
	@override String restoreFailed({required Object names}) => '无法安装：${names}。下次打开应用时我们会再次提供。';
	@override String get restoreBusyBody => '应用仍在设置您的扩展。下次打开应用时我们会再次提供这些扩展。';
	@override String get restoreRuntimeDeadBody => '我们已重新安装，但您的扩展无法启动。重启应用应该可以恢复。';
	@override String revokedTitle({required Object name}) => '${name} 已被撤回';
	@override String get revokedBody => '目录撤回了此版本，因此已将其禁用。';
	@override String forceDisabledTitle({required Object name}) => '${name} 已被禁用';
	@override String get forceDisabledBody => 'Ham2K 暂时禁用了此扩展。';
	@override String replacedTitle({required Object name}) => '${name} 已被替换';
	@override String replacedBody({required Object replacement}) => '由 ${replacement} 取而代之。您可以在扩展中切换过去。';
	@override String replacedBy({required Object name}) => '已被 ${name} 替换';
	@override String replacedByInstalled({required Object name}) => '已被 ${name} 替换，而您已安装了它';
	@override String get replaceAction => '替换';
	@override String replaceInstalledBody({required Object replacement}) => '它的设置将转移到您已安装的 ${replacement}。您的日志不受影响。';
	@override String get downloadHashMismatch => '该下载与目录描述的扩展不符。';
	@override String catalogVersionUnknown({required Object key, required Object version}) => '目录中没有 ${key} 的 ${version} 版本。';
	@override String get catalogLinkUnknown => '该目录链接未指明扩展版本。';
	@override String catalogNoRelease({required Object key}) => '目录中没有 ${key} 在该通道上的发布版本。';
	@override String get installFromLink => '从链接安装';
	@override String get unstableReleaseWarning => '这是不稳定版本，发布者尚未将其视为完成。它可能运行异常，并会持续接收不稳定版更新。';
	@override String get assistantWarning => '这是一个助手：它会观察您操作时的一举一动，并在未经请求的情况下据此采取行动。助手可以直接访问应用的设置，可以控制您的布局，还可以在操作期间打断您。请只安装来自您真正信任的来源的助手。';
	@override String get bleedingReleaseWarning => '这是前沿版本：仍在开发中，可能出错或丢失设置。它会持续接收前沿版更新。';
	@override String get channelUnstable => '不稳定';
	@override String get channelBleeding => '前沿';
	@override String get followsUnstable => '接收不稳定版和稳定版';
	@override String get followsBleeding => '接收前沿版、不稳定版和稳定版';
	@override String get followStableAction => '仅接收稳定版';
	@override String get revokedBadge => '已撤回';
	@override String get forceDisabledBadge => '已被 Ham2K 禁用';
	@override String get refusedBadge => '未加载';
	@override String get downloadNotHttps => '该下载未使用安全连接。';
	@override String downloadUnreachable({required Object source}) => '无法连接到 ${source} 以获取该扩展。';
	@override String get detailsAction => '详情';
	@override String get installedFromFile => '安装自文件';
	@override String get detailsWhatItDoes => '提供以下支持';
	@override String get installedPreloaded => '预装';
	@override String get hookAccount => '账户登录';
	@override String get hookCallNotes => '呼号备注';
	@override String get hookDataFile => '离线数据';
	@override String get hookExport => '导出';
	@override String get hookLookup => '呼号查询';
	@override String get hookScoring => '计分';
	@override String get hookSpots => 'Spot';
	@override String hookHunting({required Object program}) => '猎取 ${program}';
	@override String hookActivating({required Object program}) => '激活 ${program}';
	@override String get suggestedSection => '推荐';
	@override String moreAvailableSection({required Object count}) => '更多可用（${count}）';
}

// Path: home
class _Translations$home$zh extends Translations$home$en {
	_Translations$home$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get newOperation => '新操作';
	@override String get stationCallsign => '台站呼号';
	@override String get titleOptional => '标题（可选）';
	@override String get emptyList => '尚无操作。创建一个即可开始记录。';
	@override String get quickLookup => '快速查询';
	@override late final _Translations$home$nav$zh nav = _Translations$home$nav$zh._(_root);
	@override late final _Translations$home$panels$zh panels = _Translations$home$panels$zh._(_root);
	@override String get toggleNav => '显示或隐藏导航标签';
	@override late final _Translations$home$logs$zh logs = _Translations$home$logs$zh._(_root);
}

// Path: chase
class _Translations$chase$zh extends Translations$chase$en {
	_Translations$chase$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get operatorPrefix => '操作员';
	@override String get chasing => '追逐';
	@override String goalsTwo({required Object first, required Object second}) => '${first} 和 ${second}';
	@override String goalsMore({required Object first, required Object second}) => '${first}、${second} 等';
	@override late final _Translations$chase$station$zh station = _Translations$chase$station$zh._(_root);
	@override late final _Translations$chase$periodInline$zh periodInline = _Translations$chase$periodInline$zh._(_root);
	@override late final _Translations$chase$periodStats$zh periodStats = _Translations$chase$periodStats$zh._(_root);
	@override late final _Translations$chase$period$zh period = _Translations$chase$period$zh._(_root);
	@override late final _Translations$chase$goals$zh goals = _Translations$chase$goals$zh._(_root);
	@override late final _Translations$chase$panels$zh panels = _Translations$chase$panels$zh._(_root);
	@override late final _Translations$chase$claims$zh claims = _Translations$chase$claims$zh._(_root);
	@override late final _Translations$chase$notice$zh notice = _Translations$chase$notice$zh._(_root);
	@override late final _Translations$chase$alerts$zh alerts = _Translations$chase$alerts$zh._(_root);
	@override String get checklists => '追逐进度';
	@override late final _Translations$chase$imports$zh imports = _Translations$chase$imports$zh._(_root);
}

// Path: dialogs
class _Translations$dialogs$zh extends Translations$dialogs$en {
	_Translations$dialogs$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get operationDetails => '操作详情';
	@override String get activities => '活动';
	@override String get stationCallsign => '台站呼号';
	@override String get advanced => '高级';
	@override String get operatingPosition => '操作位（多台站）';
	@override String get stationOwnerCall => '台站所有者呼号';
	@override String get assistance => '辅助';
	@override String get assistanceDescription => '使用 Spot 服务和其他信息来源';
	@override String get selfSpotting => '自我 Spot';
	@override String get selfSpottingDescription => '允许使用会报告您自己频率信息的功能';
	@override String disabledByRules({required Object rules}) => '为遵守 ${rules} 规则已禁用';
	@override late final _Translations$dialogs$lookupDespiteAssistance$zh lookupDespiteAssistance = _Translations$dialogs$lookupDespiteAssistance$zh._(_root);
	@override String get notes => '备注';
	@override String get deleteOperationTitle => '删除操作';
	@override String get purgeTestsTitle => '清理测试操作';
	@override String get purgeTestsBody => '这将永久删除这些测试操作及其 QSO。无法撤销。';
	@override String purgeTestsLooseQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '另有 ${count} 次不属于任何操作的测试通联。',
	);
	@override String get purgeTestsAction => '清理';
	@override String get syncAllTitle => '替换此设备的日志？';
	@override String syncAllBody({required Object qsos}) => 'SYNCALL 会备份并清除此设备上的 ${qsos}，然后从服务器重新下载该账户的日志。备份保留在此设备的数据库中。';
	@override String syncAllUnsynced({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${n} 个 QSO 尚未同步——服务器从未收到，它们将无法找回。',
	);
	@override String get syncAllAction => '清空并重新同步';
	@override String get receivedPurgesTitle => '已在其他设备上移除的测试操作';
	@override String get receivedPurgesBody => '这些操作已在另一台设备上作为测试操作被删除。也在此处移除吗？这将永久删除它们及其 QSO，且无法撤销。';
	@override String get receivedPurgesAction => '移除';
	@override late final _Translations$dialogs$callChange$zh callChange = _Translations$dialogs$callChange$zh._(_root);
}

// Path: operation
class _Translations$operation$zh extends Translations$operation$en {
	_Translations$operation$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get deletedReadOnly => '此操作已删除。请先取消删除，才能记录或更改。';
	@override late final _Translations$operation$tabs$zh tabs = _Translations$operation$tabs$zh._(_root);
	@override late final _Translations$operation$positions$zh positions = _Translations$operation$positions$zh._(_root);
	@override String get deleteOperation => '删除操作';
	@override String get loggingControlsStale => '活动字段可能已过时——重新打开操作即可刷新';
	@override String get scoringQsos => '正在为 QSO 计分';
	@override String get vfoKeysNoFrequency => '没有可作为调谐起点的频率——请输入一个，或连接电台';
	@override String get spotKeysNoneUp => '波段上方没有更多 Spot';
	@override String get spotKeysNoneDown => '波段下方没有更多 Spot';
	@override String get spotKeysNoMultUp => '波段上方没有更多新倍数';
	@override String get spotKeysNoMultDown => '波段下方没有更多新倍数';
	@override String get spotKeysWrappedUp => '已绕回波段底端';
	@override String get spotKeysWrappedDown => '已绕回波段顶端';
	@override String get generalOperation => '通用操作';
	@override late final _Translations$operation$lifecycle$zh lifecycle = _Translations$operation$lifecycle$zh._(_root);
	@override String titleFor({required Object value}) => '参加 ${value}';
	@override String titleAt({required Object value}) => '在 ${value}';
	@override String segmentNow({required Object description}) => '当前 ${description}';
	@override String get testOperationSuffix => '测试';
	@override late final _Translations$operation$menu$zh menu = _Translations$operation$menu$zh._(_root);
	@override late final _Translations$operation$layout$zh layout = _Translations$operation$layout$zh._(_root);
	@override late final _Translations$operation$export$zh export = _Translations$operation$export$zh._(_root);
	@override late final _Translations$operation$spots$zh spots = _Translations$operation$spots$zh._(_root);
	@override late final _Translations$operation$import$zh import = _Translations$operation$import$zh._(_root);
}

// Path: map
class _Translations$map$zh extends Translations$map$en {
	_Translations$map$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override late final _Translations$map$outlineIssue$zh outlineIssue = _Translations$map$outlineIssue$zh._(_root);
	@override String get outlinesDisclaimer => '轮廓仅供参考，请自行核实！';
	@override String outlinesCredit({required Object sources}) => '轮廓：${sources}';
	@override String boundariesCredit({required Object sources}) => '行政边界：${sources}';
	@override String facilitiesCredit({required Object sources}) => '设施：${sources}';
	@override String get fullCredits => '完整数据来源';
	@override String get fewerCredits => '收起来源';
	@override String get emptyState => '尚无 QSO 位置。\n带有网格、州或国家的 QSO 会显示在这里。';
	@override String get unavailable => '地图目前不可用。';
	@override String qthPopupTitle({required Object grid}) => 'QTH：${grid}';
	@override String distanceKm({required Object distance}) => '${distance} km';
	@override String distanceMiles({required Object distance}) => '${distance} mi';
	@override String get flat => '平面';
	@override String get globe => '地球仪';
	@override String get zoomIn => '放大';
	@override String get zoomOut => '缩小';
	@override String get resetNorth => '恢复正北朝上';
	@override late final _Translations$map$postcard$zh postcard = _Translations$map$postcard$zh._(_root);
}

// Path: mapsView
class _Translations$mapsView$zh extends Translations$mapsView$en {
	_Translations$mapsView$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '地图';
	@override String get searchHint => '搜索公园、山峰等';
	@override String get activities => '活动';
	@override String get layers => '图层';
	@override String get baseMap => '底图';
	@override String get satellite => '卫星影像（Esri）';
	@override String get facilities => '公园设施';
	@override String get boundaries => '行政边界';
	@override String get currentLocation => '当前位置';
	@override String noMatches({required Object text}) => '没有与“${text}”匹配的内容';
	@override String picksAt({required num count, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${where} 处的 ${count} 个参考',
	);
	@override String get startOperation => '用这些参考开始操作';
}

// Path: activitiesView
class _Translations$activitiesView$zh extends Translations$activitiesView$en {
	_Translations$activitiesView$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '活动';
	@override String get activitiesCountZero => '未选择活动';
	@override String get activitiesCountOne => '1 个活动';
	@override String activitiesCountOther({required Object count}) => '${count} 个活动';
	@override String get empty => '尚无活动——请使用下方的“建议与搜索”添加';
	@override String get removeActivity => '移除';
	@override String openReferenceLink({required Object name}) => '打开 ${name}';
	@override String get editActivity => '编辑活动';
	@override String get chooseLocation => '选择您位于其中哪个位置';
	@override String changeLocation({required Object location}) => '位于 ${location}。更改位置';
	@override String pickedLocation({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${location}（共 ${count} 个位置）',
	);
	@override String get manageExtensions => '管理扩展';
	@override String get manage => '管理';
	@override String activitiesTitle1({required Object first}) => '活动类型：${first}';
	@override String activitiesTitle2({required Object first, required Object second}) => '活动类型：${first} 和 ${second}';
	@override String activitiesTitleMore({required Object first, required Object second, required Object more}) => '活动类型：${first}、${second} 及其他 ${more} 个';
	@override String get reference => '参考';
	@override String get invalidReference => '无效';
	@override String get duplicateReference => '已添加';
	@override late final _Translations$activitiesView$gpsOrReference$zh gpsOrReference = _Translations$activitiesView$gpsOrReference$zh._(_root);
	@override String get searchHint => '按名称、参考编号或其他内容搜索…';
	@override String get noSuggestions => '无匹配项';
	@override String get noSuggestionsHint => '在上方按参考名称或编号搜索';
	@override String get noSuggestionsExample => '（例如“trail”或“4556”）';
	@override String get allOptions => '活动类型';
	@override String get determiningLocation => '正在确定当前位置…\n等待 GPS 定位以查找附近的参考';
	@override String get locationUnavailableTitle => '位置数据不可用';
	@override String get locationDeniedTitle => '位置权限被拒绝';
	@override String get locationBlockedTitle => '位置权限被阻止';
	@override String get noNearbyReason => '无法确定附近的参考';
	@override String locationManualHint({required Object icon}) => '点击 ${icon} 手动输入位置，\n或直接按名称搜索参考';
	@override String get locationGrantAction => '允许访问位置';
	@override String get locationSettingsAction => '打开设置';
	@override String get locationSettingsUnavailable => '请在系统设置中允许访问位置';
	@override String get locationGrantRefused => '仍无法获取位置——系统再次拒绝';
	@override String get searchUnavailableTitle => '活动搜索不可用';
	@override String get searchUnavailableReason => '某个活动扩展无法响应此搜索。请稍后重试。';
	@override String get emptySheet => '请使用下方的建议与搜索来添加';
	@override String get exports => '导出';
	@override String get exportLogs => '导出日志';
	@override String get tools => '工具';
	@override String get toolsTitle => '操作工具';
	@override String get operationDetails => '操作详情';
	@override String get share => '分享';
	@override String get shareOperation => '共享操作…';
	@override String get sharingOperation => '正在共享…';
	@override String get sharedOperation => '共享操作';
	@override String get operatorTitle => '操作员';
	@override String get joinCode => '加入码';
	@override String get joinCodeHint => '其他人可以用此加入码加入此操作';
	@override String get joinCodeNotSynced => '尚未同步';
	@override String get joinCodeWaiting => '此设备同步后即会显示加入码。';
	@override String get newJoinCode => '新加入码';
	@override String get copyJoinCode => '复制加入码';
	@override String get copiedJoinCode => '已复制加入码';
	@override String get sharingAutoAdmit => '以“查看者”身份接受所有新请求';
	@override String get sharingAutoAdmitOn => '任何持有加入码的人都会直接以“查看者”身份加入，无需询问';
	@override String get sharingAutoAdmitOff => '每位成员都需要手动批准';
	@override String get shareFailed => '无法共享此操作';
	@override String get sharingRequests => '请求';
	@override String get sharingMembers => '成员';
	@override String get sharingRemoved => '已移除';
	@override String sharingDevice({required Object id}) => '设备 #${id}';
	@override String sharingDeviceNamed({required Object id, required Object name}) => '设备 #${id} - ${name}';
	@override String get sharingViewer => '查看者';
	@override String get sharingLogger => '记录员';
	@override String get sharingEditor => '编辑者';
	@override String get sharingManager => '管理者';
	@override String get sharingDecline => '拒绝';
	@override String get sharingRemove => '移除';
	@override String get sharingLetBackIn => '重新允许加入';
	@override String get sharingRefusedTitle => '成员未更改';
	@override String get sharingRefusedText => '关于此成员的另一项决定已先生效。';
	@override String get archive => '归档';
	@override String get deleteOperation => '删除操作';
	@override String get undeleteOperation => '取消删除操作';
	@override String get alreadySelected => '已选择';
	@override String get selected => '已选';
	@override String pickPosition({required Object index, required Object count}) => '${index} / ${count}';
	@override String get previousPick => '上一个匹配';
	@override String get nextPick => '下一个匹配';
	@override String get retiredReference => '已停用';
	@override String enableExtension({required Object name}) => '启用 ${name}';
	@override String get enableExtensionHint => '此扩展与您的搜索匹配，但当前未启用';
	@override String get enableExtensionForRefHint => '此扩展处理此操作的某个参考，但当前未启用';
	@override String extensionNotRunning({required Object name}) => '${name} 未在运行';
	@override String get extensionNotRunningHint => '此扩展已被禁用，请打开扩展设置了解详情';
	@override String installExtension({required Object name}) => '安装 ${name}';
	@override String get installExtensionHint => '此扩展与您的搜索匹配，但尚未安装';
	@override String get onlyCatalogMatches => '无匹配项\n目录中的某些扩展可能有结果。\n请在下方的活动类型中安装。';
	@override String get setupUnavailable => '无法加载此活动的设置——请从“管理”重试';
	@override String get controlsUnavailableTitle => '活动控制不可用';
	@override String get controlsUnavailableReason => '您的参考完好无损，但目前无法编辑。';
	@override String get controlsUnavailableRetry => '重试';
	@override String get onlyDisabledMatches => '无匹配项\n某些可用扩展可能有结果。\n请在下方的活动类型中启用。';
	@override String get onlyNotRunningMatches => '无匹配项\n某些可能有结果的扩展未在运行。\n请查看下方的活动类型。';
	@override String get mapToggle => '地图';
	@override String get searchToggle => '搜索';
	@override String get addToOperation => '添加到操作';
	@override String get addToOperationShort => '添加到操作';
	@override String get mapEmptyState => '没有可在地图上显示的结果';
	@override String get mapEmptyStateHint => '切换回列表，或搜索其他内容';
	@override String get integrations => '集成';
}

// Path: loggingControls
class _Translations$loggingControls$zh extends Translations$loggingControls$en {
	_Translations$loggingControls$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get timeUtc => '时间（UTC）';
	@override String get timeInvalid => '不是有效时间：请按 0802 或 08:02 的格式输入';
	@override String get dateInvalid => '不是有效日期：请按 2026-12-12 或 20261212 的格式输入';
	@override String get date => '日期';
	@override String get now => '现在';
	@override String get manualTimeSettings => '手动时间';
	@override String get manualTimeIncrement => '每个 QSO 递增';
	@override String get manualTimeIncrementNone => '无';
	@override String manualTimeIncrementMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${count} 分钟',
	);
	@override String get frequency => '频率';
	@override String get mode => '模式';
	@override String get theirCall => '对方的呼号';
	@override String get noteField => '备注';
	@override String get todoField => '待办';
	@override String get sent => '发送';
	@override String get rcvd => '接收';
	@override String get more => '更多';
	@override String get revert => '恢复';
	@override String get undoDelete => '撤销删除';
	@override String get restore => '还原';
	@override String get wipe => '清空';
	@override String get undo => '撤销';
	@override String get pendingDeleteTapWarning => '再点击一次垃圾桶即可删除此 QSO';
	@override String get pendingDeleteClickWarning => '再点击一次垃圾桶即可删除此 QSO';
	@override String get deletedQsoWarning => '已删除 QSO';
	@override String pendingDeleteEventTapWarning({required Object kind}) => '再点击一次垃圾桶即可删除此${kind}';
	@override String pendingDeleteEventClickWarning({required Object kind}) => '再点击一次垃圾桶即可删除此${kind}';
	@override String deletedEventWarning({required Object kind}) => '已删除${kind}';
	@override String get timeControl => '时间';
	@override String get radioControl => '电台';
	@override String get powerControl => '功率';
	@override String get notesControl => '备注';
	@override String get operatorControl => '操作员';
	@override String get operatorField => '操作员';
	@override String stationCallsOnAir({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${count} 个呼号',
	);
	@override String get editStationCalls => '编辑列表';
	@override String get stationCallsTitle => '台站呼号';
	@override String get stationCallsHint => '此处添加的呼号从下一个通联开始生效。此处移除的呼号，已在其名下记录的通联保持不变。';
	@override String get stationCallsAdd => '添加呼号';
	@override String get stationCallsAddButton => '添加';
	@override String stationCallsRemove({required Object call}) => '移除 ${call}';
	@override String stationSaveFailed({required Object error}) => '无法更改操作员或台站呼号：${error}';
	@override String get power => '功率';
	@override String get powerUnit => 'W';
	@override String get controlSettings => '日志控制';
	@override String get spottingControl => 'Spot';
	@override String get spottingSelfControl => '自我 Spot';
	@override String spotSelfAt({required Object freq}) => '在 ${freq} 自我 Spot';
	@override String spotOtherAt({required Object call, required Object freq}) => 'Spot ${call} 于 ${freq}';
	@override String spotTooLate({required Object call}) => 'Spot ${call} 为时已晚';
	@override String get spotNoFreq => '请先设置要 Spot 的频率';
	@override String get selfSpotDisabled => '自我 Spot 已禁用';
	@override String get spotComment => '评论';
	@override String get spottingAutoControl => '自动重新 Spot';
	@override String spotAutoEvery({required Object minutes}) => '每 ${minutes} 分钟重新 Spot';
	@override String spotAutoNext({required Object time}) => '${time} 后自动 Spot。停止？';
	@override String spotAutoInMinutes({required Object minutes}) => '${minutes} 分后自动';
	@override String spotAutoInSeconds({required Object seconds}) => '${seconds} 秒后自动';
	@override String spotAutoInCount({required Object seconds}) => '${seconds} 秒后自动';
	@override String get spotAutoNotStarted => '自动重新 Spot 未启动：Spot 未成功发送';
	@override String get spotAutoMoved => '自动重新 Spot 未启动：Spot 时频率发生了变化';
	@override String get spotAutoStopped => '自动重新 Spot 已停止';
	@override String get spotAutoLeftFreq => '自动重新 Spot 已停止：频率已更改';
	@override String get spotAutoNoFreq => '自动重新 Spot 已停止：电台未报告频率';
	@override String get spotBusy => '另一个 Spot 仍在发送中';
	@override String get bandOrFreqRequired => '记录前请设置频率或波段';
	@override String get modeRequired => '记录前请选择模式';
	@override String get localSpotNeedsFrequency => '本地 Spot 需要频率';
	@override String get localSpotNeedsLiveTime => '只有使用实时时间时才能发布本地 Spot';
	@override String get localSpotsOff => '本地 Spot 已在 设置 › Spot 中关闭';
	@override String incompleteExchange({required Object fields}) => '请填写 ${fields}，未抄收到的地方可填 ? 代替';
	@override String incompleteExchangeShift({required Object fields}) => '请填写 ${fields}，未抄收到的地方可填 ? 代替。按 Shift+Enter 可按原样记录';
	@override String get missingBand => '无波段';
	@override String get missingMode => '无模式';
	@override String saveFailed({required Object error}) => '无法保存：${error}';
	@override String deleteFailed({required Object error}) => '无法删除：${error}';
	@override String slideNotLogged({required Object call, required Object reason}) => '${call} 未记录。${reason}';
	@override String slideNotLoggedPlain({required Object call}) => '${call} 未记录';
	@override String get slideNoCall => 'Spot 未记录：没有呼号';
	@override String get slideEditOpen => '有一个通联正在编辑中';
	@override String get slideEntryInProgress => '日志面板中有正在输入的内容';
	@override late final _Translations$loggingControls$info$zh info = _Translations$loggingControls$info$zh._(_root);
}

// Path: formChrome
class _Translations$formChrome$zh extends Translations$formChrome$en {
	_Translations$formChrome$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get untitled => '（无标题）';
	@override String get showMore => '显示更多';
	@override String get showAll => '显示全部';
	@override String get showFewer => '显示更少';
	@override String get defaults => '默认';
	@override String get search => '搜索';
	@override String get clear => '清除';
	@override String get openPage => '打开页面';
	@override String get connected => '已连接';
	@override String get notConnected => '未连接';
	@override String get manage => '管理';
	@override String get connect => '连接';
	@override String get formTitle => '表单';
	@override String addItem({required Object label}) => '添加${label}';
	@override String editItem({required Object label}) => '编辑${label}';
	@override String multiselectStatus({required Object shown, required Object total, required Object selected}) => '显示 ${shown} / ${total}（已选 ${selected} 个）';
	@override String validationError({required Object error}) => '验证错误：${error}';
	@override String transformationError({required Object error}) => '转换错误：${error}';
	@override String get notANumber => '不是数字';
	@override String actionError({required Object error}) => '错误：${error}';
	@override String get removeItem => '删除';
	@override String deleteItemTitle({required Object name}) => '删除 ${name}？';
	@override String get storageUnavailable => '登录信息不可用';
	@override String get notSaved => '未保存：无法存储此更改';
}

// Path: qsoEditForm
class _Translations$qsoEditForm$zh extends Translations$qsoEditForm$en {
	_Translations$qsoEditForm$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '编辑 QSO';
	@override String get operatorCall => '操作员';
	@override String get position => '操作位';
	@override String get ourGrid => '我方网格';
	@override String get theirName => '姓名';
	@override String get theirGrid => '网格';
	@override String get theirState => '州';
	@override String get band => '波段';
	@override String get notes => '备注';
	@override String get sectionQso => 'QSO';
	@override String get sectionTheir => '对方信息';
	@override String get sectionOur => '我方信息';
	@override String get sectionNotes => '备注';
	@override String get theirCity => '城市';
	@override String get theirCounty => '县';
	@override String get theirEntity => '实体';
	@override String get theirCqZone => 'CQ 区';
	@override String get theirItuZone => 'ITU 区';
	@override String get theirArrlSection => 'ARRL 部门';
	@override String get theirLat => '纬度';
	@override String get theirLon => '经度';
	@override String get theirPower => '对方功率';
}

// Path: qsoList
class _Translations$qsoList$zh extends Translations$qsoList$en {
	_Translations$qsoList$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get empty => '尚无 QSO——快去通联吧！';
	@override String get bandOrModeWarning => '请确认您的波段和模式正确';
	@override String get today => '今天';
	@override String get yesterday => '昨天';
	@override String get tomorrow => '明天';
	@override late final _Translations$qsoList$find$zh find = _Translations$qsoList$find$zh._(_root);
}

// Path: loggingPanel
class _Translations$loggingPanel$zh extends Translations$loggingPanel$en {
	_Translations$loggingPanel$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get stats => '操作统计';
	@override String get scoring => '计分';
	@override String get duplicates => '重复';
}

// Path: fyi
class _Translations$fyi$zh extends Translations$fyi$en {
	_Translations$fyi$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String swrAlert({required Object swr}) => 'SWR 过高 ${swr}';
	@override String swrWarning({required Object swr}) => 'SWR ${swr}';
	@override String respotIn({required Object seconds}) => '${seconds} 秒后重新 Spot';
	@override String spottedBy({required Object spotter}) => '由 ${spotter} Spot';
	@override String spottedByOn({required Object spotter, required Object freq}) => '由 ${spotter} 在 ${freq} Spot';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
}

// Path: callInfo
class _Translations$callInfo$zh extends Translations$callInfo$en {
	_Translations$callInfo$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get qrz => 'QRZ';
	@override String get showImage => '显示图片';
	@override String loadPhotoFrom({required Object host}) => '从 ${host} 加载照片';
	@override String get imageUnavailable => '照片不可用';
	@override String get photo => '照片';
	@override String get notes => '备注';
	@override String distanceTo({required Object distance}) => '相距 ${distance}，位于';
	@override String distanceBearingTo({required Object distance, required Object bearing}) => '相距 ${distance}（${bearing}°），位于';
	@override String distanceBearingsTo({required Object distance, required Object bearing, required Object reverse}) => '相距 ${distance}（${bearing}° / ${reverse}°），位于';
	@override String distanceAway({required Object distance}) => '${distance} 距离';
	@override String distanceBearingAway({required Object distance, required Object bearing}) => '${distance}（${bearing}°）距离';
	@override String distanceBearingsAway({required Object distance, required Object bearing, required Object reverse}) => '${distance}（${bearing}° / ${reverse}°）距离';
	@override String get awayPortable => '便携';
	@override String get awayMobile => '移动';
	@override String get awayMaritimeMobile => '海上移动';
	@override String get awayAeronauticalMobile => '航空移动';
	@override String get awayParachuteMobile => '跳伞移动';
	@override String withAway({required Object place, required Object away}) => '${place}（${away}）';
	@override String get thisOpCountOne => '本操作中有 1 个 QSO';
	@override String thisOpCountOther({required Object count}) => '本操作中有 ${count} 个 QSO';
	@override String get otherOpsCountOne => '其他操作中有 1 个 QSO';
	@override String otherOpsCountOther({required Object count}) => '其他操作中有 ${count} 个 QSO';
	@override String andMore({required Object count}) => '…还有 ${count} 条';
	@override String withCall({required Object call}) => '与 ${call}';
	@override String fromOperation({required Object where}) => '来自 ${where}';
	@override late final _Translations$callInfo$history$zh history = _Translations$callInfo$history$zh._(_root);
}

// Path: settings
class _Translations$settings$zh extends Translations$settings$en {
	_Translations$settings$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '设置';
	@override String get language => '语言';
	@override String languageSystem({required Object language}) => '跟随系统设置（${language}）';
	@override late final _Translations$settings$theme$zh theme = _Translations$settings$theme$zh._(_root);
	@override late final _Translations$settings$themeDescription$zh themeDescription = _Translations$settings$themeDescription$zh._(_root);
	@override String get fontScale => '字体缩放';
	@override late final _Translations$settings$fontScaleOpts$zh fontScaleOpts = _Translations$settings$fontScaleOpts$zh._(_root);
	@override late final _Translations$settings$keepDeviceAwake$zh keepDeviceAwake = _Translations$settings$keepDeviceAwake$zh._(_root);
	@override String get layoutDensity => '布局密度';
	@override late final _Translations$settings$layoutDensityOpts$zh layoutDensityOpts = _Translations$settings$layoutDensityOpts$zh._(_root);
	@override String layoutDensityClamped({required Object effective}) => '窗口太矮，当前使用${effective}';
	@override String get layoutDensityAtLimit => '已达极限';
	@override String get distanceUnits => '距离单位';
	@override late final _Translations$settings$distanceUnitsOpts$zh distanceUnitsOpts = _Translations$settings$distanceUnitsOpts$zh._(_root);
	@override String get userInterface => '用户界面';
	@override late final _Translations$settings$logging$zh logging = _Translations$settings$logging$zh._(_root);
	@override late final _Translations$settings$catServer$zh catServer = _Translations$settings$catServer$zh._(_root);
	@override late final _Translations$settings$cluster$zh cluster = _Translations$settings$cluster$zh._(_root);
	@override late final _Translations$settings$spotting$zh spotting = _Translations$settings$spotting$zh._(_root);
	@override late final _Translations$settings$radio$zh radio = _Translations$settings$radio$zh._(_root);
	@override late final _Translations$settings$help$zh help = _Translations$settings$help$zh._(_root);
	@override late final _Translations$settings$exports$zh exports = _Translations$settings$exports$zh._(_root);
	@override late final _Translations$settings$assistants$zh assistants = _Translations$settings$assistants$zh._(_root);
	@override late final _Translations$settings$agentLink$zh agentLink = _Translations$settings$agentLink$zh._(_root);
	@override late final _Translations$settings$extensionSections$zh extensionSections = _Translations$settings$extensionSections$zh._(_root);
	@override late final _Translations$settings$map$zh map = _Translations$settings$map$zh._(_root);
	@override late final _Translations$settings$integrations$zh integrations = _Translations$settings$integrations$zh._(_root);
	@override late final _Translations$settings$linkSenders$zh linkSenders = _Translations$settings$linkSenders$zh._(_root);
	@override late final _Translations$settings$privacy$zh privacy = _Translations$settings$privacy$zh._(_root);
	@override String get operatorCall => '操作员呼号';
	@override late final _Translations$settings$sync$zh sync = _Translations$settings$sync$zh._(_root);
	@override late final _Translations$settings$peers$zh peers = _Translations$settings$peers$zh._(_root);
	@override String get developerMode => '开发者模式';
	@override late final _Translations$settings$supporter$zh supporter = _Translations$settings$supporter$zh._(_root);
	@override late final _Translations$settings$syncPanel$zh syncPanel = _Translations$settings$syncPanel$zh._(_root);
	@override late final _Translations$settings$accounts$zh accounts = _Translations$settings$accounts$zh._(_root);
	@override late final _Translations$settings$station$zh station = _Translations$settings$station$zh._(_root);
	@override late final _Translations$settings$offlineData$zh offlineData = _Translations$settings$offlineData$zh._(_root);
	@override late final _Translations$settings$profiles$zh profiles = _Translations$settings$profiles$zh._(_root);
	@override late final _Translations$settings$search$zh search = _Translations$settings$search$zh._(_root);
	@override late final _Translations$settings$developer$zh developer = _Translations$settings$developer$zh._(_root);
	@override late final _Translations$settings$about$zh about = _Translations$settings$about$zh._(_root);
	@override late final _Translations$settings$credits$zh credits = _Translations$settings$credits$zh._(_root);
	@override late final _Translations$settings$panels$zh panels = _Translations$settings$panels$zh._(_root);
	@override String get showMoreSettings => '显示更多设置';
	@override String get gridPrecision => '网格精度';
	@override late final _Translations$settings$gridPrecisionOpts$zh gridPrecisionOpts = _Translations$settings$gridPrecisionOpts$zh._(_root);
	@override late final _Translations$settings$gridPrecisionDescription$zh gridPrecisionDescription = _Translations$settings$gridPrecisionDescription$zh._(_root);
	@override late final _Translations$settings$systemLists$zh systemLists = _Translations$settings$systemLists$zh._(_root);
}

// Path: commands
class _Translations$commands$zh extends Translations$commands$en {
	_Translations$commands$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get enableSyncFirst => '请先在设置中启用同步。';
	@override String get fullResyncStarted => '已开始完全重新同步——本地数据已先行备份。';
	@override String noDataFilesMatched({required Object target}) => '没有与“${target}”匹配的数据文件。';
	@override String reloadFailed({required Object error}) => '重新加载失败：${error}';
	@override String get reloadingAll => '正在重新加载所有数据文件…';
	@override String reloadingTarget({required Object target}) => '正在重新加载 ${target} 数据文件…';
	@override String get updatingAllDataFiles => '正在检查所有数据文件的更新…';
	@override String updatingDataFiles({required Object names}) => '正在检查 ${names} 的更新…';
	@override String updateDataFilesFailed({required Object error}) => '更新失败：${error}';
	@override String get appUpdatesNotChecked => '此构建不检查更新';
	@override String get appUpToDate => '应用已是最新版本';
	@override String get appUpdateCheckFailed => '无法检查应用更新';
	@override String get appUpdateNotOpened => '有更新可用，但未能打开其商店页面';
	@override String get noCatalogExtensions => '没有从目录安装的扩展';
	@override String get extensionCheckFailed => '无法连接扩展目录';
	@override String get extensionCheckUnderWay => '已在检查扩展目录——请稍后再试';
	@override String get extensionsUpToDate => '扩展已是最新版本';
	@override String extensionsReplaced({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${count} 个已安装的扩展已被替换——请查看相关通知',
	);
	@override String extensionUpdatesFound({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '找到 ${count} 个扩展更新',
	);
	@override String unknownExperiment({required Object token}) => '未知实验“${token}”';
	@override String experimentEnabled({required Object name}) => '已启用 ${name}';
	@override String experimentDisabled({required Object name}) => '已禁用 ${name}';
	@override String get sentryTestSent => '测试错误报告已发送到 Sentry';
	@override String get idleMetricsEnabled => '已在状态栏中启用空闲指标';
	@override String get idleMetricsDisabled => '已禁用空闲指标';
	@override String get sentryTestLocalOnly => '此构建中已禁用 Sentry——测试错误仅在本地记录';
	@override String get noOperationOpen => '该命令需要先打开一个操作';
	@override String get notInChasing => '追逐在任何操作之外记录，因此该命令没有可更改的内容';
	@override String get operatorNotInChasing => '追逐在任何操作之外记录：请在追逐台站中设置操作员';
	@override String unknownSegmentKind({required Object kind}) => '不知道如何标记“${kind}”';
	@override String goUnavailable({required Object place}) => '此应用中未开启 ${place}';
	@override String goUnknown({required Object to}) => '不知道如何转到“${to}”';
	@override String get goBlocked => '请先关闭打开的对话框';
	@override String get operationAlreadyStarted => '此操作已有开始标记';
	@override String get couldNotOpenLocation => '已添加休息，但无法打开位置屏幕';
	@override String get noTestOperations => '没有可清除的测试操作';
	@override String get purgeTestsUnavailable => 'PURGETESTS 需要显示确认对话框，但此处无法显示';
	@override String get syncAllUnavailable => 'SYNCALL 需要显示确认对话框，但此处无法显示';
	@override String testOperationsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '已清除 ${count} 个测试操作',
	);
	@override String purgeTestsSomeFailed({required Object purged, required Object total}) => '已清除 ${purged} / ${total} 个测试操作——其余失败；请再次运行 PURGETESTS';
	@override String testContactsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '已清除 ${count} 个不属于任何操作的测试通联',
	);
	@override String get purgeTestsContactsFailed => '已清除测试操作，但不属于任何操作的测试通联清除失败；请再次运行 PURGETESTS';
	@override String get purgeTestsNothingToDo => '未清除任何内容';
	@override String receivedPurgesSomeFailed({required Object removed, required Object total}) => '已移除 ${removed} / ${total} 个测试操作——其余失败；请再次点击“查看”';
	@override String get receivedPurgesFailed => '无法移除这些测试操作——请再次点击“查看”';
	@override String receivedPurgesPending({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${count} 个测试操作已在另一台设备上移除',
	);
	@override String get receivedPurgesReview => '查看';
	@override String get settingOn => '已开启';
	@override String get settingOff => '已关闭';
	@override String get settingEmpty => '（空）';
	@override String get settingSecretSet => '（已设置）';
	@override String get settingSecretUnset => '（未设置）';
	@override String settingSelectedCount({required Object count}) => '已选择 ${count} 个';
	@override String get settingExpectsOnOff => 'on 或 off';
	@override String settingExpectsOneOf({required Object choices}) => '以下之一：${choices}';
	@override String get settingExpectsNumber => '一个数字';
	@override String settingVanished({required Object label}) => '“${label}”已不再可用';
	@override String get noCwKeyer => '没有已连接的电台能键控 CW';
	@override String get noKeyer => '没有已连接的电台能键控 CW 或播放语音存储';
	@override String get keyerNeedsOperation => '请打开一个操作以使用 CW 键控器';
	@override String get esmExperimentOff => '“Enter 发送消息”已关闭——使用 EXP ESM 开启';
	@override String cwSending({required Object text}) => '正在发送 CW：${text}';
	@override String cwMessageError({required Object n, required Object error}) => 'CW 消息 F${n}：${error}';
	@override String cwMessageNotRendered({required Object n}) => 'CW 消息 F${n} 未发送：扩展尚未就绪';
	@override String voiceMessageError({required Object n, required Object error}) => '语音消息 M${n}：${error}';
	@override String get voiceMessageNotRendered => '扩展尚未就绪';
	@override String so2rRadioCannotKey({required Object radio}) => '未发送：电台 ${radio} 无法键控该内容';
	@override String opStyleUnknown({required Object opStyle}) => '不是有效的通联方式：${opStyle}';
	@override String get opStyleTrackingOff => 'Run/S&P 跟踪已关闭——请在 设置 › 日志 中开启';
	@override String get opStyleNeedsOperation => '请打开一个操作以设置 Run 或 S&P';
	@override String get so2rNoRadioB => '未发送：请先在台站配置中选择电台 B，才能从此消息组键控';
	@override String get swapExperimentOff => 'SO2R 已关闭——使用 EXP SO2R 开启';
	@override String get swapNeedsOperation => '请打开一个操作以交换电台';
	@override String get swapNoRadioB => '未交换：请在台站配置中选择电台 B';
	@override String get swapEditing => '未交换：请先完成通联的编辑';
	@override String swapOnAir({required Object radio}) => '未交换：电台 ${radio} 正在发射';
	@override String swapKeyerBusy({required Object radio}) => '未交换：电台 ${radio} 有正在发送或等待发送的消息';
	@override String get swapLocked => '未交换：此操作目前无法接受更改';
	@override String get swapDone => '电台 A 和 B 已交换';
	@override String swapNotConnected({required Object radio}) => '已交换，但电台 ${radio} 未连接，没有移动';
	@override String get swapNoneConnected => '已交换，但两台电台都未连接，因此都没有移动';
	@override String get swapSplitDone => 'A 和 B 已交换';
	@override String get swapSplitOnAir => '未交换：电台正在发射';
	@override String get swapNothing => '无可交换：异频已关闭';
	@override String settingNotStored({required Object label}) => '“${label}”不接受该值';
}

// Path: commandDialog
class _Translations$commandDialog$zh extends Translations$commandDialog$en {
	_Translations$commandDialog$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get hint => '搜索呼号或输入命令';
	@override String noResults({required Object text}) => '没有与“${text}”匹配的内容';
	@override String get sectionCommands => '命令';
	@override String get sectionGoTo => '转到';
	@override String get sectionOperations => '操作';
	@override String get goHome => '主页';
	@override String get goSettings => '设置';
	@override String get goNewOperation => '新操作';
	@override String get sectionSuggestions => '试试';
	@override String get lookingUp => '正在查询呼号…';
	@override String get blockedByPane => '面板或对话框打开时无法使用命令';
}

// Path: sets
class _Translations$sets$zh extends Translations$sets$en {
	_Translations$sets$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get newFolder => '新建文件夹';
	@override String get deleteFolder => '删除文件夹';
	@override String deleteFolderConfirm({required Object name}) => '删除文件夹 ${name}？其中的内容将上移一级。';
	@override String get rename => '重命名';
	@override String get duplicate => '复制';
	@override String duplicateName({required Object name}) => '${name} 副本';
	@override String duplicateFailed({required Object name, required Object error}) => '无法复制 ${name}：${error}';
	@override String get moveTo => '移动到…';
	@override String moveTitle({required Object name}) => '将 ${name} 移动到';
	@override String get topLevel => '顶层';
	@override String get export => '导出…';
	@override String get import => '导入…';
	@override String get delete => '删除…';
	@override String get deleteSet => '删除方案';
	@override String deleteConfirm({required Object name}) => '删除 ${name}？无法撤销。';
	@override String deleteFailed({required Object name, required Object error}) => '无法删除 ${name}：${error}';
	@override String get inUse => '使用中';
	@override String actions({required Object name}) => '${name} 的动作';
	@override String get empty => '空文件夹';
	@override String exported({required Object location}) => '已保存到 ${location}';
	@override String exportedNamed({required Object names}) => '已保存 ${names}';
	@override String exportFailed({required Object error}) => '无法导出：${error}';
	@override String importPickerFailed({required Object error}) => '无法打开文件：${error}';
	@override String importFailed({required Object filename, required Object error}) => '无法导入 ${filename}：${error}';
	@override String imported({required Object name}) => '已导入 ${name}';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename} 不是此应用能读取的方案：${problem}';
	@override String get problemUnreadable => '它不是方案文件';
	@override String get problemWrongKind => '其中是另一种类型的方案';
	@override String get problemNewerVersion => '由较新版本的应用写入';
	@override String get problemMalformed => '其中部分内容已损坏';
	@override String get extensionsFolder => '扩展';
	@override String offeredLocked({required Object name, required Object extension, required Object manage}) => '${name} 来自 ${extension} 扩展。\n如需更改，请在 ${manage} 中复制它并使用副本。';
	@override String importedWithProblems({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '已导入 ${name}，有 ${n} 个问题',
	);
	@override String get problems => '问题…';
	@override String problemsTitle({required Object name}) => '${name} 中的问题';
	@override String problemCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${n} 个问题',
	);
}

// Path: themes
class _Translations$themes$zh extends Translations$themes$en {
	_Translations$themes$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get label => '颜色主题';
	@override String get title => '主题';
	@override String get manage => '管理主题…';
	@override String get builtIn => 'Ham2K';
	@override String get starterName => '我的主题';
	@override String get fileLabel => 'Ham2K 主题';
	@override String get fileStem => '主题';
	@override String get missing => '此主题不在此设备上';
	@override late final _Translations$themes$modeFixed$zh modeFixed = _Translations$themes$modeFixed$zh._(_root);
	@override String get replaceTitle => '替换主题';
	@override String replaceText({required Object name}) => '您已有 ${name}。要用此文件替换它，还是两者都保留？';
	@override String get replace => '替换';
	@override String get keepBoth => '两者都保留';
	@override String get allLayouts => '所有布局的颜色主题';
	@override String get overrideOption => '覆盖…';
	@override String get overrideEdit => '编辑覆盖…';
	@override String overrideTitle({required Object name}) => '${name} 主题覆盖';
	@override String get overrideColors => '颜色';
	@override String get overrideColorsHelp => '像主题文件那样设置并调整颜色，覆盖上方所选的主题和模式。';
	@override String get overrideUnreadable => '无法从此文本中读取覆盖设置。';
}

// Path: keyboardShortcuts
class _Translations$keyboardShortcuts$zh extends Translations$keyboardShortcuts$en {
	_Translations$keyboardShortcuts$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '键盘快捷键';
	@override String get description => '自定义按键映射';
	@override String get search => '搜索命令和按键';
	@override late final _Translations$keyboardShortcuts$sets$zh sets = _Translations$keyboardShortcuts$sets$zh._(_root);
	@override String get resetAll => '全部重置';
	@override String get resetAllTitle => '重置所有快捷键？';
	@override String get resetAllBody => '每个命令都恢复为默认按键，绑定到键入命令的按键会被移除。';
	@override String get resetAllKeepsMidi => '命令会保留绑定到它们的 MIDI 控件。';
	@override String get reset => '重置';
	@override String get noKey => '无按键';
	@override String get changed => '已更改';
	@override String conflict({required Object keys, required Object commands}) => '${keys} 也绑定到了 ${commands}';
	@override String get groupApp => '应用';
	@override String get groupKeying => '键控';
	@override String get groupStation => '台站';
	@override String get groupLogging => '日志';
	@override String get groupCommands => '命令';
	@override String get groupFixed => '固定按键';
	@override String get contextApp => '任何位置';
	@override String get contextLogView => '操作、追逐和日志视图';
	@override String get contextOperation => '操作视图，键控 CAT 电台时';
	@override String get contextLogging => '在日志面板中';
	@override String get contextStation => '操作和追逐视图';
	@override String get addCommand => '添加命令…';
	@override String unknownCommand({required Object command}) => '未知命令：${command}';
	@override late final _Translations$keyboardShortcuts$command$zh command = _Translations$keyboardShortcuts$command$zh._(_root);
	@override late final _Translations$keyboardShortcuts$fixed$zh fixed = _Translations$keyboardShortcuts$fixed$zh._(_root);
	@override late final _Translations$keyboardShortcuts$editor$zh editor = _Translations$keyboardShortcuts$editor$zh._(_root);
	@override late final _Translations$keyboardShortcuts$file$zh file = _Translations$keyboardShortcuts$file$zh._(_root);
	@override late final _Translations$keyboardShortcuts$modifier$zh modifier = _Translations$keyboardShortcuts$modifier$zh._(_root);
	@override late final _Translations$keyboardShortcuts$platform$zh platform = _Translations$keyboardShortcuts$platform$zh._(_root);
}

// Path: expiredBuild
class _Translations$expiredBuild$zh extends Translations$expiredBuild$en {
	_Translations$expiredBuild$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '此构建已过期';
	@override String get body => '请访问 ham2k.com 获取较新版本。';
	@override String get visit => '访问 ham2k.com';
	@override String get dismiss => '仍然继续';
}

// Path: staleness
class _Translations$staleness$zh extends Translations$staleness$en {
	_Translations$staleness$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get codePushFloorTitle => '有一项重要更新待应用';
	@override String get codePushFloorBody => '此版本包含一项您尚未获得的修复。';
	@override String get restartToApply => '重启应用即可生效。';
	@override String get quitAndReopen => '退出应用并重新打开即可生效。';
	@override String get reopenToApply => '关闭应用并重新打开即可生效。';
	@override String get ignoreForNow => '暂时忽略';
}

// Path: spotting
class _Translations$spotting$zh extends Translations$spotting$en {
	_Translations$spotting$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get noQsoYet => '尚未记录可 Spot 的 QSO。';
	@override String get setFrequencyFirst => '请先设置频率。';
	@override String get nothingToSpot => '没有可 Spot 的内容——此处没有扩展提供 Spot 功能。';
	@override String noSuchSource({required Object source, required Object sources}) => '没有与“${source}”匹配的 Spot 来源——已安装：${sources}。';
	@override String sourceNotOffered({required Object source, required Object sources}) => '“${source}”在此处不提供 Spot——可用：${sources}。';
	@override String selfSpotTo({required Object sources}) => '向 ${sources} 发布自我 Spot？';
	@override String selfSpotToWithComment({required Object sources, required Object comment}) => '向 ${sources} 发布自我 Spot，附带“${comment}”？';
	@override String selfSpottingTo({required Object sources}) => '正在向 ${sources} 发布自我 Spot…';
	@override String selfSpottingToComment({required Object sources, required Object comment}) => '正在向 ${sources} 发布自我 Spot：${comment}';
	@override String spotLastTo({required Object sources}) => '向 ${sources} Spot 最后记录的 QSO？';
	@override String spotLastToWithComment({required Object sources, required Object comment}) => '向 ${sources} Spot 最后记录的 QSO，附带“${comment}”？';
	@override String spottingLastTo({required Object sources}) => '正在向 ${sources} Spot 最后一个 QSO…';
	@override String spottingLastToComment({required Object sources, required Object comment}) => '正在向 ${sources} Spot 最后一个 QSO：${comment}';
	@override String spotCallTo({required Object sources, required Object call}) => '向 ${sources} Spot ${call}？';
	@override String spotCallToWithComment({required Object sources, required Object call, required Object comment}) => '向 ${sources} Spot ${call}，附带“${comment}”？';
	@override String spottingCallTo({required Object sources, required Object call}) => '正在向 ${sources} Spot ${call}…';
	@override String spottingCallToComment({required Object sources, required Object call, required Object comment}) => '正在向 ${sources} Spot ${call}：${comment}';
	@override String get incompleteCall => '无法 Spot 不完整的呼号——请先输完呼号。';
	@override String notACall({required Object call}) => '无法 Spot ${call}——它不是呼号。';
	@override String get needsLiveTime => '只有使用实时时间时才能发布 Spot。';
	@override String spotFailed({required Object source, required Object message}) => '${source} 失败：${message}';
	@override String get unknownError => '未知错误';
	@override String get notSent => 'Spot 未发送。';
	@override String get allSkipped => 'Spot 未发送：所有 Spot 来源都跳过了它。';
	@override String get notRefreshedOffline => '没有网络连接——Spot 未刷新';
	@override String get noDestination => 'Spot 未发送：没有可接收它的目标——请查看 Spot 设置中的“目标”。';
	@override String get noAutoDestination => '没有接收自动重新 Spot 的目标——请查看 Spot 设置中的“目标”。';
}

// Path: dataFiles
class _Translations$dataFiles$zh extends Translations$dataFiles$en {
	_Translations$dataFiles$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get downloading => '正在下载…';
	@override String get upToDate => '已是最新';
	@override String downloadFailedTitle({required Object name}) => '无法下载 ${name}';
	@override String get downloadFailedWebHint => '这可能是网络问题，也可能是此链接的主机不支持从网页浏览器直接下载。请尝试桌面或移动应用，或换一个托管位置。';
	@override String get downloadTimedOut => '服务器响应时间过长。请稍后重试。';
	@override String downloadServerError({required Object host, required Object status}) => '${host} 返回了错误（HTTP ${status}）。请稍后重试。';
	@override String downloadNotAvailable({required Object host, required Object status}) => '${host} 无法提供此文件（HTTP ${status}）。请检查其地址是否仍然正确。';
	@override String downloadRefused({required Object host}) => '${host} 不是此扩展可以下载的地址。';
	@override String downloadNotADatabase({required Object host}) => '${host} 返回的不是该文件——通常是 Wi-Fi 网络的登录页面。请在联网后重试。';
	@override String n1mmHistoryNoMatch({required Object stem}) => 'N1MM 没有 ${stem} 的呼号历史文件。';
	@override String n1mmHistoryUnavailable({required Object stem}) => '从 N1MM 下载 ${stem} 的呼号历史失败。请稍后重试。';
	@override String processingFailedTitle({required Object name}) => '无法处理 ${name}';
	@override String importTooSmall({required Object existing, required Object imported}) => '下载的数据只有此设备上 ${existing} 条记录中的 ${imported} 条，因此保留了下载中缺少的记录。在 设置 › 离线数据 中刷新即可强制接受。';
	@override String importedRecords({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '已为 ${label} 导入 ${count} 条记录。',
	);
	@override String importedData({required Object label}) => '已为 ${label} 导入数据。';
	@override String get cleanedUpTitle => '已清理扩展数据';
	@override String removedData({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '已移除已卸载扩展的 ${count} 个数据文件的数据。',
	);
	@override String recordsProgress({required Object end, required Object total}) => '${end} / ${total} 条记录';
	@override String recordsSoFar({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${count} 条记录',
	);
	@override String get definitionUnavailable => '文件来源未提供定义——其扩展可能正在重启或配置有误。请稍后重试。';
}

// Path: updates
class _Translations$updates$zh extends Translations$updates$en {
	_Translations$updates$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get updateAvailable => '有更新可用';
	@override String newVersionAvailable({required Object version}) => '有新版本（${version}）可用。';
	@override String get getIt => '获取';
	@override String get ok => '确定';
	@override String get updateReady => '更新已就绪';
	@override String get restartToApply => '更新已下载。重启即可生效。';
	@override String get appliesNextLaunch => '更新已下载。将在下次打开应用时生效。';
	@override String get restartNow => '立即重启';
	@override String get reloadToUpdate => '此页面有较新版本可用。重新加载即可获取。';
	@override String get reloadNow => '立即重新加载';
	@override String get checkForUpdates => '检查更新';
	@override String get checkingForUpdates => '正在检查更新…';
	@override String get upToDate => '已是最新';
	@override String get checkFailed => '无法检查更新';
	@override String get automaticChecks => '自动检查';
	@override String get automaticChecksDescription => '从下次启动应用起，在后台查找新版本';
}

// Path: extensionService
class _Translations$extensionService$zh extends Translations$extensionService$en {
	_Translations$extensionService$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get runtimeNotReady => '扩展运行时尚未就绪。';
	@override String testFailed({required Object error}) => '测试失败：${error}';
	@override String connectedAs({required Object identity}) => '已连接为 ${identity}';
	@override String get invalidFieldConfiguration => '字段配置无效';
	@override String get invalidValue => '无效值';
	@override String validationError({required Object error}) => '验证错误：${error}';
	@override String actionFailed({required Object error}) => '动作失败：${error}';
	@override String get commandFailed => '命令运行失败';
	@override String commandMayNotChangeSettings({required Object name}) => '${name} 无法更改设置：它在安装时没有申请此权限';
	@override String commandMayNotControlRadio({required Object name}) => '${name} 无法控制电台：它在安装时没有申请此权限';
	@override String commandDeveloperOnly({required Object name}) => '${name} 无法运行该命令：这是应用自身的开发者命令';
	@override String changedSetting({required Object name, required Object setting, required Object value}) => '${name} 已将 ${setting} 设为 ${value}';
	@override String switchedLayout({required Object name, required Object layout}) => '${name} 已切换到 ${layout} 布局';
	@override String addedLayout({required Object name, required Object layout}) => '${name} 已添加 ${layout} 布局';
	@override String changedLayout({required Object name, required Object layout}) => '${name} 已更改 ${layout} 布局';
	@override String removedLayout({required Object name, required Object layout}) => '${name} 已移除 ${layout} 布局';
	@override String changedTheme({required Object name}) => '${name} 已更改颜色';
	@override String restoredTheme({required Object name}) => '${name} 已恢复您的颜色';
	@override String settingChangeFailed({required Object name}) => '${name} 无法更改设置';
	@override String layoutChangeFailed({required Object name}) => '${name} 无法更改布局';
	@override String themeChangeFailed({required Object name}) => '${name} 无法更改颜色';
	@override String commandDescribeBy({required Object describe, required Object extension}) => '${describe} · ${extension}';
	@override String get reportUnavailable => '目前无法发送报告';
	@override String get stashUnavailable => '目前无法访问 Ham2K File Stash';
	@override String activitySearchSourcesFailed({required Object names}) => '${names} 没有响应活动搜索，因此可能缺少部分结果。';
	@override String get activitySearchSomeSourcesFailed => '部分活动扩展没有响应搜索，因此可能缺少部分结果。';
	@override String timersSuspendedBudget({required Object name}) => '${name} 在计时器中花费了太多时间。在扩展重启之前，其计时器已停止。';
	@override String timersSuspendedFailures({required Object name}) => '${name} 的计时器反复失败。在扩展重启之前，其计时器已停止。';
	@override String timersSuspendedInterrupted({required Object name}) => '${name} 卡在了一个计时器中。在扩展重启之前，其计时器已停止。';
}

// Path: gpsFollower
class _Translations$gpsFollower$zh extends Translations$gpsFollower$en {
	_Translations$gpsFollower$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get noPermissionTitle => '实时 GPS 定位已暂停';
	@override String get noPermission => '无法确定此设备的位置。请允许位置访问权限，以保持操作位置实时更新。';
}

// Path: operationLocationScreen
class _Translations$operationLocationScreen$zh extends Translations$operationLocationScreen$en {
	_Translations$operationLocationScreen$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '操作位置';
	@override String get selectedLocation => '所选位置';
	@override String get gridSquare => '梅登海德网格位置指示器';
	@override String get gridInvalid => '需要 4、6、8 或 10 个字符，例如 FN31pr';
	@override String get suggestedLocations => '建议位置';
	@override String get deviceGps => '设备 GPS';
	@override String peerGps({required Object device}) => '来自 ${device} 的 GPS';
	@override String receiverGps({required Object receiver}) => '来自 ${receiver} 的 GPS';
	@override String get liveGps => '实时 GPS 位置';
	@override String liveGpsNow({required Object grid}) => '当前为 ${grid}——每 5 分钟更新一次';
	@override String get locating => '正在定位…';
	@override String get gpsUnavailable => '位置不可用';
	@override String get permissionDenied => '位置权限被拒绝';
	@override String get permissionBlocked => '位置权限被阻止';
	@override String get moreDetails => '更多详情';
	@override String get stateOrProvince => '州或省（可选）';
	@override String get controlsUnavailableTitle => '活动控制不可用';
	@override String get controlsUnavailableReason => '这些参考仍可使用；只是无法访问其活动。';
	@override String get controlsUnavailableRetry => '重试';
	@override String get county => '县（可选）';
}

// Path: versionLabel
class _Translations$versionLabel$zh extends Translations$versionLabel$en {
	_Translations$versionLabel$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String version({required Object version}) => '版本 ${version}';
	@override String patch({required Object patch}) => '补丁 ${patch}';
	@override String build({required Object build}) => '构建 ${build}';
}

// Path: notices
class _Translations$notices$zh extends Translations$notices$en {
	_Translations$notices$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get emptyHistory => '尚无通知';
	@override String get webStorageInMemory => '此浏览器无法提供持久存储——日志仅保存在内存中，关闭此标签页时将会丢失。请使用最新版的 Chrome、Firefox、Safari 或 Edge。';
	@override String get webStorageUnreliable => '此浏览器正在使用后备存储，在多个标签页下并不安全——请只保持一个标签页打开，并保持同步开启。';
	@override String get logFromNewerBuildTitle => '此日志需要较新的版本';
	@override String logFromNewerBuild({required Object storage, required Object understood, required Object location}) => '您的日志由此应用的较新版本写入（存储版本 ${storage}；此版本只能识别 ${understood}），因此无法打开，新的通联也不会被保存。请重新安装较新的版本——或者，如果您确实想运行此构建，请将其指向另一个数据文件夹。日志位于 ${location}';
	@override String logFromNewerBuildNoLocation({required Object storage, required Object understood}) => '您的日志由此应用的较新版本写入（存储版本 ${storage}；此版本只能识别 ${understood}），因此无法打开，新的通联也不会被保存。请改用那个较新的版本打开此日志。';
	@override String get uncleanQuit => '此应用上次在完成保存之前就关闭了，因此您最近的更改可能已丢失。';
	@override String get unfinishedImportTitle => '有一次导入未完成';
	@override String unfinishedImport({required Object filename, required Object total}) => '此应用在完成导入 ${filename} 之前就关闭了，因此其 ${total} 个通联中可能有一部分缺失。请再次导入该文件以添加其余通联：日志中已有的通联会被匹配，不会重复添加。';
	@override String get quitDuringImportTitle => '导入仍在进行';
	@override String quitDuringImport({required Object filename, required Object written, required Object total}) => '${filename} 仍在导入中（${written} / ${total} 个通联）。现在退出将在此处停止导入。';
	@override String get quitDuringImportKeep => '继续导入';
	@override String get quitDuringImportQuit => '仍然退出';
	@override String get preferencesRestoredTitle => '已从备份恢复设置';
	@override String get preferencesRestored => '无法读取设置文件，因此此应用恢复了它最近一份完好的副本。您在上一次会话中更改的内容可能需要重新设置。无法读取的文件保存在旁边，名为 shared_preferences.corrupt-….json。';
	@override String get preferencesResetTitle => '设置已重置';
	@override String get preferencesReset => '无法读取设置文件，且没有可用的备份，因此此应用以默认设置启动。无法读取的文件保存在应用的数据文件夹中，名为 shared_preferences.corrupt-….json。';
	@override String autoConnectHeldTitle({required Object name}) => '未自动连接 ${name}';
	@override String autoConnectHeld({required Object name}) => '此应用上次开始连接 ${name} 时停止了响应，因此这次没有连接它，以免再次出现问题。请检查电台是否已开机、线缆是否已插好，然后在设置中按其“连接”按钮。';
	@override String get keychainMoveTitle => '部分密码无法迁移';
	@override String get keychainMove => 'Ham2K Power Logger 现在以自己的名义将密码和登录信息保存在钥匙串中，但您的部分密码暂时无法迁移过去。在您做出选择之前，它会继续在原处使用这些密码。点击“重试”再试一次——macOS 可能会要求输入您的登录钥匙串密码——或者不使用这些密码继续，并在需要时重新输入。';
	@override String get keychainMoveRetry => '重试';
	@override String get keychainMoveContinue => '不使用这些密码继续';
	@override String get syncAccountReplacedTitle => '此 Mac 正在与新账户同步';
	@override String so2rSplit({required Object radio}) => '电台 ${radio} 正在 SO2R 下异频工作。';
	@override String get so2rSplitEnd => '结束异频';
	@override String syncAccountReplaced({required Object account, required Object previous}) => '此应用在将密码迁移到钥匙串时未能带上此 Mac 的同步身份，因此同步服务器将其放到了一个新账户（#${account}）上，您的日志现在正同步到那里。如需改为与之前的账户（#${previous}）同步，请在同步设置中将此 Mac 重新链接到该账户。';
}

// Path: syncAccount
class _Translations$syncAccount$zh extends Translations$syncAccount$en {
	_Translations$syncAccount$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String anonymous({required Object id}) => '匿名账户 (#${id})';
	@override String pendingConfirmation({required Object email}) => '${email}（待确认）';
	@override String pendingConfirmationWithId({required Object email, required Object id}) => '${email}（待确认 - #${id}）';
}

// Path: deepLink
class _Translations$deepLink$zh extends Translations$deepLink$en {
	_Translations$deepLink$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get needsAnOperation => '请先开始一个操作，然后重新发送该通联';
	@override String get waitingInOperation => '该通联正在此屏幕后面的操作中等待';
	@override String get waitingInChasing => '该通联正在此屏幕后面的追逐中等待';
	@override String unknownActivities({required Object refs}) => '此设备没有对应 ${refs} 的活动，因此未添加这些参考';
	@override String activitiesUnavailable({required Object refs}) => '无法访问您的活动，因此未添加 ${refs}——请重试该链接';
	@override String askTitle({required Object sender}) => '来自 ${sender} 的链接';
	@override String get askTitleUnknown => '来自其他应用的链接';
	@override String askTune({required Object where}) => '将电台调到 ${where}？';
	@override String askQso({required Object calls}) => '用 ${calls} 填写通联？';
	@override String askQsoTuned({required Object calls, required Object where}) => '用 ${calls} 填写通联，并将电台调到 ${where}？';
	@override String askOperation({required Object refs}) => '打开 ${refs} 的操作（如有需要则新建一个）？';
	@override String get askJoin => '请求加入此链接对应的共享操作？';
	@override String askRemember({required Object sender}) => '不再询问来自 ${sender} 的链接';
	@override String get askRememberUnknown => '不再询问来自任何其他应用的链接';
	@override String get allow => '允许';
	@override String get deny => '拒绝';
}

// Path: confirmDevice
class _Translations$confirmDevice$zh extends Translations$confirmDevice$en {
	_Translations$confirmDevice$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '确认设备';
	@override String get codePrompt => '输入想要加入此账户的设备上显示的代码。';
	@override String get code => '代码';
	@override String get lookUp => '查询';
	@override String get codeNotFound => '没有与该代码匹配的请求。代码在 10 分钟后过期——请让另一台设备生成新的代码。';
	@override String get linkExpired => '该链接已过期。请让另一台设备显示新的二维码。';
	@override String areYouSure({required Object device}) => '将 ${device} 链接到此账户？';
	@override String get unnamedDevice => '一台未命名的设备';
	@override String get grantWarning => '它将能够读取和更改此账户中的每个操作和 QSO。';
	@override String get needsSyncTitle => '此设备尚未同步';
	@override String get needsSyncText => '请先开启 Ham2K Log Filer 同步并将此设备链接到账户，然后才能接纳其他设备。';
	@override String get malformedRequest => '同步服务器发送了此应用无法读取的请求。请让另一台设备重试。';
	@override String get linkIt => '链接设备';
}

// Path: switchAccounts
class _Translations$switchAccounts$zh extends Translations$switchAccounts$en {
	_Translations$switchAccounts$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get noAccountDetails => '尚无账户详情';
	@override String get currentAccount => '当前账户';
	@override String get otherAccounts => '其他账户';
	@override String get linkToAnother => '链接到其他账户';
	@override String get linkWithSibling => '与其他 Ham2K 应用链接';
	@override String get linkWithPolo => '与旧版中的账户链接';
	@override String get linkWithSiblingDescription => '您安装了另一个 Ham2K 应用。与该应用使用的账户链接。';
	@override String siblingPrompt({required Object app}) => '请在 ${app} 中批准请求，然后返回这里。';
	@override String openSiblingAgain({required Object app}) => '再次打开 ${app}';
	@override String get siblingNoGrant => '没有成功？请再次打开它，或返回并用其他方式链接。';
	@override String siblingOpenFailed({required Object app}) => '无法打开 ${app}。';
	@override String siblingLinkRenewed({required Object app}) => '链接已过期，新的链接已准备好——请再次打开 ${app}。';
	@override String get tryAgain => '重试';
	@override String get linkWithQr => '用二维码链接';
	@override String get linkWithQrDescription => '从已在使用该账户的设备上扫描';
	@override String get linkWithEmail => '用电子邮件地址链接';
	@override String get linkWithEmailDescription => '通过代码或电子邮件链接确认';
	@override String get enterEmailPrompt => '输入您希望此设备使用的账户的电子邮件地址。';
	@override String get emailAddress => '电子邮件地址';
	@override String get linkAccount => '链接账户';
	@override String get copiedCode => '已将代码复制到剪贴板';
	@override String get copyCode => '复制代码';
	@override String codePrompt({required Object email}) => '在已与 ${email} 链接的设备上打开 Ham2K 应用，并输入此代码以批准请求：';
	@override String get waitingForConfirmation => '正在等待确认…';
	@override String get sendEmailInstead => '改为发送确认邮件';
	@override String emailSent({required Object email}) => '已向 ${email} 发送电子邮件。请打开邮件并确认请求，以链接此设备。';
	@override String get resendEmail => '重新发送邮件';
	@override String get qrPrompt => '从已链接到目标账户的设备上扫描此二维码——例如用您手机上的 Ham2K 应用。';
	@override String get serverUnreachable => '无法连接同步服务器。请稍后重试。';
	@override String get emailRequired => '请输入要链接的电子邮件地址。';
	@override String noAccountForEmail({required Object email}) => '未找到 ${email} 的账户。';
	@override String serverRejected({required Object error}) => '同步服务器拒绝了请求：${error}';
	@override String get noLinkCode => '同步服务器没有返回链接代码。请稍后重试。';
	@override String get noConfirmationCode => '同步服务器没有发送确认代码。请稍后重试。';
	@override String get switchNotAccepted => '该账户不接受切换。请改用电子邮件地址链接。';
	@override String get requestFailed => '与同步服务器通信时出了问题。请稍后重试。';
	@override String qsoCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${count} 个 QSO',
	);
	@override String operationCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${count} 个操作',
	);
}

// Path: qsonImport
class _Translations$qsonImport$zh extends Translations$qsonImport$en {
	_Translations$qsonImport$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '导入 QSON 操作';
	@override String get description => '从 QSON 文件创建新操作，即开发者模式在此处或 PoLo 中导出的文件。';
	@override String importing({required Object filename}) => '正在导入 ${filename}…';
	@override String failed({required Object filename, required Object error}) => '无法导入 ${filename}：${error}';
	@override String pickerFailed({required Object error}) => '无法打开要导入的文件：${error}';
	@override String notUtf8({required Object filename}) => '${filename} 不是 UTF-8 文本，因此不是 QSON 文件';
	@override String notJson({required Object filename}) => '${filename} 不是 JSON 文件，因此不是 QSON 文件';
	@override String notOperation({required Object filename}) => '${filename} 不包含 QSON 操作';
	@override String get busy => '已有导入正在进行。请等待其完成后再开始新的导入。';
}

// Path: adifImport
class _Translations$adifImport$zh extends Translations$adifImport$en {
	_Translations$adifImport$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '从 ADIF 导入 QSO';
	@override String reading({required Object filename}) => '正在读取 ${filename}…';
	@override String comparing({required Object filename}) => '正在将 ${filename} 与之前的导入进行比较…';
	@override String totalInFile({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${formatted} 条记录',
	);
	@override String totalInFileUnique({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${total} 条记录，${unique} 个不重复的 QSO',
	);
	@override String alreadyLogged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${formatted} 个已在您的日志中',
	);
	@override String importedBefore({required Object date}) => '此文件已于 ${date} 导入过';
	@override String get downloadCopy => '下载副本';
	@override String copyUnavailable({required Object filename}) => '无法下载 ${filename} 的副本。';
	@override String noCopyKept({required Object filename}) => '未保留 ${filename} 的副本。';
	@override String copySaved({required Object location}) => '已保存到 ${location}';
	@override String copySavedNamed({required Object names}) => '已保存 ${names}';
	@override String deletedSkipped({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${formatted} 个已从您的日志中删除，因此不再重新导入',
	);
	@override String stationCallTitle({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${formatted} 个 QSO 未注明使用的是哪个呼号',
	);
	@override String get stationCallLabel => '导入为';
	@override String get stationCallConfirm => '继续';
	@override String willImport({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '将导入 ${formatted} 个',
	);
	@override String newContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${formatted} 个新通联',
	);
	@override String merging({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${formatted} 个将与现有通联合并',
	);
	@override String get showChanges => '显示更改';
	@override String get hideChanges => '隐藏更改';
	@override String replacedValue({required Object field, required Object was, required Object now}) => '${field}：${was} → ${now}';
	@override String get emptyValue => '（空）';
	@override String filledFields({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '已填写 ${formatted} 个空字段',
	);
	@override String moreContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '还有 ${formatted} 个通联',
	);
	@override String get noReplacements => '您日志中的内容不会被替换';
	@override String unusable({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${formatted} 个无法导入（没有呼号）',
	);
	@override String flagged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${formatted} 个需要仔细检查',
	);
	@override String missingRefs({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${formatted} 个通联的参考和确认信息无法读取',
	);
	@override String partialRefs({required num count, required Object formatted, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${formatted} 个通联来自 ${programs} 的参考或确认信息可能不完整',
	);
	@override String get stackingTypesUnknown => '合并的通联可能会丢失一个参考——活动无法说明哪些类型可以叠加。取消并重试可避免此问题。';
	@override String get nothingToImport => '此文件中没有可导入的内容';
	@override String get confirm => '导入';
	@override String importing({required Object filename}) => '正在导入 ${filename}…';
	@override String imported({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '已从 ${filename} 导入 ${formatted} 个通联',
	);
	@override String failed({required Object filename, required Object error}) => '无法导入 ${filename}：${error}';
	@override String notAdif({required Object filename}) => '${filename} 看起来不是 ADIF 文件';
	@override String get needsManage => '只有此共享操作的所有者或管理者才能向其中导入文件';
	@override String get needsAccountManage => '只有此账户的所有者或管理者才能向其中导入文件';
	@override String stationWarning({required Object calls, required Object station}) => '警告：此 ADIF 包含来自 ${calls} 的 QSO，但如果继续，它们将作为 ${station} 导入。';
	@override String get stationCallJoin => ' 和 ';
	@override String noDate({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${formatted} 个没有日期，无法导入',
	);
	@override String activationFound({required Object refs}) => '此文件记录了 ${refs} 的一次激活。';
	@override String get addActivation => '将其添加到此操作';
	@override String recordFailed({required Object filename}) => '无法保存导入 ${filename} 的记录，因此再次导入时将不会提示它之前已导入过。';
	@override String shortfall({required Object written, required Object planned}) => '只有 ${written} / ${planned} 个得以应用——在您决定期间日志发生了变化。';
	@override String get busy => '已有导入正在进行。请等待其完成后再开始新的导入。';
	@override String tooMany({required Object filename, required Object limit}) => '${filename} 中的 QSO 超过 ${limit} 个，这是一个操作一次能导入的上限。';
	@override String tooManyDeveloper({required Object filename, required Object limit}) => '${filename} 中的 QSO 超过 ${limit} 个。向操作中导入 ADIF 是为了添加少量 QSO，而不是导入大型日志——后者请使用日志视图。如果您确定，可以在开发者模式下仍然导入。';
	@override String get importAnyway => '仍然导入';
}

// Path: offline
class _Translations$offline$zh extends Translations$offline$en {
	_Translations$offline$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get statusOffline => '互联网：离线';
	@override String get statusOnline => '互联网：已连接';
	@override String get noRoute => '完全没有网络连接。';
	@override String get unreachable => '网络已连接，但没有服务器响应——通常是浏览器中有登录页面在等待。';
	@override String get reachable => '所有服务均正常响应。';
	@override String get whatStops => '查询、Spot 和数据文件已暂停。记录和附近设备同步不受影响。';
	@override String get servicesTitle => '服务';
	@override String get noServices => '尚无服务报告状态。';
	@override String lastSuccess({required Object when}) => '上次响应于 ${when} 之前';
	@override String get neverSucceeded => '尚未响应';
	@override String nextAttempt({required Object when}) => '${when} 后再次尝试';
	@override String get nextAttemptNow => '即将再次尝试';
	@override String get retry => '立即重试';
	@override String get retrying => '正在尝试…';
	@override String get retryReached => '已恢复在线。';
	@override String get retryUnreachable => '仍然没有响应。';
	@override String get retryNotAttempted => '目前没有需要发送的内容。';
	@override String get retryThrottled => '刚刚尝试过——请稍等片刻。';
	@override String get retryDisabled => '同步已关闭，因此没有可用于探测的服务。';
	@override String get syncService => 'Ham2K LoFi 同步';
	@override String get retryInFlight => '正在尝试——请稍候。';
}

// Path: exportSettings
class _Translations$exportSettings$zh extends Translations$exportSettings$en {
	_Translations$exportSettings$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get defaultsDescription => '所有导出的基本设置，参考活动和其他活动分别使用各自的文件名和标题模板。每种导出类型都可以提供自己的默认设置或自定义设置。';
	@override String get referenceActivities => '参考活动';
	@override String get otherActivities => '其他活动';
	@override String get adifFields => 'ADIF 字段';
	@override String get loadFailed => '无法加载导出设置。';
	@override String get retry => '重试';
	@override String get compactFileNamesDescriptionOn => '当前使用简洁文件名，例如 N0CALL@US-1234-20260715.adi。';
	@override String get compactFileNamesDescriptionOff => '当前使用描述性文件名，例如 2026-07-15 N0CALL at US-1234.adi。';
	@override String get includePrivateDataDescriptionOn => '当前在 ADIF 文件中包含姓名、地址、电子邮件、备注和精确位置。';
	@override String get includePrivateDataDescriptionOff => '当前省略姓名、地址、电子邮件和备注；位置仅精确到 6 位网格。';
	@override String get includeLookupDataDescriptionOn => '当前包含来自呼号查询服务的信息。';
	@override String get includeLookupDataDescriptionOff => '当前省略来自呼号查询服务的信息；保留手动输入的值。';
	@override String get customTemplatesDescriptionOn => '当前使用您的自定义模板，可在下方编辑。';
	@override String get customTemplatesDescriptionOff => '当前使用默认模板。您的自定义模板会保留以备后用。';
	@override String get type => '导出类型';
	@override String get defaults => '默认';
	@override String get includeLookupData => '包含查询数据';
	@override String get customTemplates => '自定义模板';
	@override String get filenameTemplate => '文件名模板';
	@override String get compactFilenameTemplate => '简洁文件名模板';
	@override String get titleTemplate => '标题模板';
	@override String get adifNotesTemplate => 'ADIF QSO 备注';
	@override String get adifCommentTemplate => 'ADIF QSO 评论';
	@override String get adifQslMessageTemplate => 'ADIF QSL 消息';
	@override String get shared => '设置适用于使用此导出类型的所有扩展。';
}

// Path: templateEditor
class _Translations$templateEditor$zh extends Translations$templateEditor$en {
	_Translations$templateEditor$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get previewLabel => '预览：';
	@override String get reset => '重置';
	@override String get docs => '模板文档';
	@override String get preview => '示例预览';
	@override String get reference => '模板参考';
	@override String get attributes => '可用属性';
	@override String get filters => '过滤器';
	@override String get flowControl => '流程控制';
	@override String get unavailable => '扩展就绪之前无法预览。';
	@override String get empty => '（输出为空）';
}

// Path: fileOpen
class _Translations$fileOpen$zh extends Translations$fileOpen$en {
	_Translations$fileOpen$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get dropHint => '将文件拖放到此处';
	@override String chooseTitle({required Object filename}) => '打开 ${filename}';
	@override String cannotOpen({required Object filename}) => '无法打开 ${filename}';
	@override String get cannotOpenDetail => '我们无法识别此文件的内容';
	@override String get installExtension => '安装扩展';
	@override String get importKeyboardShortcuts => '导入为键盘快捷键方案';
	@override String get importCwMessages => '导入为 CW 消息组';
	@override String get importVoiceMessages => '导入为语音消息组';
	@override String get importTheme => '导入为主题';
	@override String get importIntoLogs => '导入到日志';
	@override String importInto({required Object name}) => '导入到 ${name}';
	@override String get importAsOperation => '导入为新操作';
	@override String importLayoutInto({required Object view}) => '导入为 ${view} 布局';
	@override String get importChaseClaims => '导入到追逐';
}

// Path: sharedOperations
class _Translations$sharedOperations$zh extends Translations$sharedOperations$en {
	_Translations$sharedOperations$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get joined => '您已加入共享操作';
	@override String joinedFor({required Object owner}) => '您已加入 ${owner} 的共享操作';
	@override String get asked => '您已申请加入。将由所有者或管理者决定';
	@override String askedTo({required Object title, required Object owner}) => '您已申请加入 ${title}。将由 ${owner} 或管理者决定';
	@override String get unknownCode => '没有共享操作使用此加入码';
	@override String get removed => '此设备已被移出该操作';
	@override String get rateLimited => '尝试次数过多。请稍后重试';
	@override String rateLimitedFor({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '尝试次数过多。请在 ${count} 分钟后重试',
	);
	@override String get ownOperation => '这是您自己的操作';
	@override String get unexpected => '无法加入：无法理解服务器的响应';
	@override String get noAccount => '请在设置中开启同步以加入共享操作';
	@override String failed({required Object error}) => '无法加入：${error}';
	@override String get unavailable => '无法连接同步服务器以加入';
	@override String get noNearby => '附近没有设备使用此加入码，且无法连接同步服务器';
	@override String request({required Object call}) => '${call} 申请加入';
	@override String requestTo({required Object call, required Object title}) => '${call} 申请加入 ${title}';
	@override String get requestOpen => '打开';
	@override String joinedTo({required Object title}) => '您已加入 ${title}';
	@override String declinedFor({required Object owner}) => '您加入 ${owner} 的共享操作的申请已被拒绝';
	@override String get declined => '您加入共享操作的申请已被拒绝';
	@override String recoverFrom({required Object device, required Object title}) => '从 ${device} 恢复 ${title}？';
	@override String recoverAnyFrom({required Object device}) => '从 ${device} 恢复您的共享操作？';
	@override String get recover => '恢复';
	@override String get recoverLater => '暂不';
	@override late final _Translations$sharedOperations$proposed$zh proposed = _Translations$sharedOperations$proposed$zh._(_root);
	@override late final _Translations$sharedOperations$ended$zh ended = _Translations$sharedOperations$ended$zh._(_root);
	@override String get noAnswer => '附近使用此加入码的设备没有响应。请重试';
	@override late final _Translations$sharedOperations$refused$zh refused = _Translations$sharedOperations$refused$zh._(_root);
}

// Path: diagInfo
class _Translations$diagInfo$zh extends Translations$diagInfo$en {
	_Translations$diagInfo$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '诊断信息';
	@override String get gathering => '正在收集诊断信息…';
	@override String get copy => '复制';
	@override String get copied => '已将诊断信息复制到剪贴板';
	@override String get send => '发送到服务器';
	@override String get sent => '已发送。谢谢！';
	@override String get notSent => '此构建无法发送报告。请复制文本并发送给我们';
	@override String get sendFailed => '无法发送。请复制文本并发送给我们';
	@override String get offline => '您处于离线状态。请复制文本并发送给我们';
	@override String get copyFailed => '无法复制。请选中文本后手动复制';
}

// Path: wrapped
class _Translations$wrapped$zh extends Translations$wrapped$en {
	_Translations$wrapped$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => '${year} 年度回顾';
	@override String get close => '关闭年度回顾';
	@override String get previous => '上一页';
	@override String get next => '下一页';
	@override String shareMessage({required Object year}) => '我的 ${year} 空中之年，由 Ham2K Power Logger 呈现 #Ham2KWrapped';
	@override String fileName({required Object year, required Object slide}) => 'wrapped-${year}-${slide}';
	@override String get shareFailed => '无法分享此页。请重试。';
	@override String saveFailed({required Object error}) => '无法保存此页：${error}';
	@override String get copyFailed => '剪贴板未能接收图片。请重试。';
	@override late final _Translations$wrapped$footer$zh footer = _Translations$wrapped$footer$zh._(_root);
	@override late final _Translations$wrapped$intro$zh intro = _Translations$wrapped$intro$zh._(_root);
	@override late final _Translations$wrapped$totals$zh totals = _Translations$wrapped$totals$zh._(_root);
	@override late final _Translations$wrapped$bandsModes$zh bandsModes = _Translations$wrapped$bandsModes$zh._(_root);
	@override late final _Translations$wrapped$activations$zh activations = _Translations$wrapped$activations$zh._(_root);
	@override late final _Translations$wrapped$hunting$zh hunting = _Translations$wrapped$hunting$zh._(_root);
	@override String programRefs({required Object unit, required Object program}) => '${unit}（${program}）';
	@override late final _Translations$wrapped$programs$zh programs = _Translations$wrapped$programs$zh._(_root);
	@override late final _Translations$wrapped$people$zh people = _Translations$wrapped$people$zh._(_root);
	@override late final _Translations$wrapped$dxcc$zh dxcc = _Translations$wrapped$dxcc$zh._(_root);
	@override late final _Translations$wrapped$map$zh map = _Translations$wrapped$map$zh._(_root);
	@override late final _Translations$wrapped$distance$zh distance = _Translations$wrapped$distance$zh._(_root);
	@override late final _Translations$wrapped$time$zh time = _Translations$wrapped$time$zh._(_root);
	@override late final _Translations$wrapped$endings$zh endings = _Translations$wrapped$endings$zh._(_root);
	@override late final _Translations$wrapped$support$zh support = _Translations$wrapped$support$zh._(_root);
	@override late final _Translations$wrapped$notice$zh notice = _Translations$wrapped$notice$zh._(_root);
	@override late final _Translations$wrapped$settingsRow$zh settingsRow = _Translations$wrapped$settingsRow$zh._(_root);
}

// Path: common.list
class _Translations$common$list$zh extends Translations$common$list$en {
	_Translations$common$list$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String pair({required Object first, required Object second}) => '${first} 和 ${second}';
	@override String more({required Object first, required Object rest}) => '${first}、${rest}';
}

// Path: home.nav
class _Translations$home$nav$zh extends Translations$home$nav$en {
	_Translations$home$nav$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get operations => '操作';
	@override String get chase => '追逐';
	@override String get logs => '日志';
	@override String get maps => '地图';
	@override String get settings => '设置';
}

// Path: home.panels
class _Translations$home$panels$zh extends Translations$home$panels$en {
	_Translations$home$panels$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get operations => '操作列表';
	@override String get operationsDescription => '您的操作，最新的在前。';
	@override String get version => '当前版本';
	@override String get versionDescription => 'Ham2K 标志、此应用的名称以及您正在运行的构建。';
}

// Path: home.logs
class _Translations$home$logs$zh extends Translations$home$logs$en {
	_Translations$home$logs$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '日志';
	@override String get titleFor => '日志：';
	@override String get emptyCallsigns => '尚未记录 QSO';
	@override String emptyQsos({required Object call}) => '没有 ${call} 的 QSO';
	@override String get mapNoSelection => '选择一个 QSO 以在地图上查看';
	@override String get searchHint => '搜索呼号或姓名';
	@override String get noSearchMatches => '没有与搜索匹配的 QSO';
	@override String get readFailed => '无法读取此日志';
	@override String get refreshFailed => '无法刷新此日志，因此显示的是上次读取时的内容';
	@override String get exportStale => '无法刷新此日志，导出将缺少此后的更改';
	@override late final _Translations$home$logs$unreadable$zh unreadable = _Translations$home$logs$unreadable$zh._(_root);
	@override String get titleAll => '所有日志';
	@override String get allCallsigns => '所有呼号';
	@override String get noOperation => '不属于任何操作';
	@override String get unsavedTitle => '未保存的更改';
	@override String get unsavedBody => '此 QSO 有您尚未保存的更改。';
	@override String get pendingDeleteBody => '此 QSO 已标记为删除。';
	@override String get editGone => '未保存：该 QSO 已不在此日志中。';
	@override String get discard => '放弃';
	@override late final _Translations$home$logs$sheet$zh sheet = _Translations$home$logs$sheet$zh._(_root);
	@override late final _Translations$home$logs$groupBy$zh groupBy = _Translations$home$logs$groupBy$zh._(_root);
	@override late final _Translations$home$logs$period$zh period = _Translations$home$logs$period$zh._(_root);
	@override late final _Translations$home$logs$periodTitle$zh periodTitle = _Translations$home$logs$periodTitle$zh._(_root);
	@override late final _Translations$home$logs$columns$zh columns = _Translations$home$logs$columns$zh._(_root);
	@override late final _Translations$home$logs$imports$zh imports = _Translations$home$logs$imports$zh._(_root);
	@override late final _Translations$home$logs$qsl$zh qsl = _Translations$home$logs$qsl$zh._(_root);
	@override late final _Translations$home$logs$panels$zh panels = _Translations$home$logs$panels$zh._(_root);
	@override late final _Translations$home$logs$import$zh import = _Translations$home$logs$import$zh._(_root);
	@override late final _Translations$home$logs$review$zh review = _Translations$home$logs$review$zh._(_root);
}

// Path: chase.station
class _Translations$chase$station$zh extends Translations$chase$station$en {
	_Translations$chase$station$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '追逐台站';
	@override String get stationLabel => '台站： ';
	@override String get operatorLabel => '操作员： ';
	@override String get noLocation => '未设置位置';
}

// Path: chase.periodInline
class _Translations$chase$periodInline$zh extends Translations$chase$periodInline$en {
	_Translations$chase$periodInline$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get today => '今天';
	@override String get thisWeek => '本周';
	@override String get last14Days => '过去 14 天内';
	@override String get thisMonth => '本月';
}

// Path: chase.periodStats
class _Translations$chase$periodStats$zh extends Translations$chase$periodStats$en {
	_Translations$chase$periodStats$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get today => '今日统计';
	@override String get thisWeek => '本周统计';
	@override String get last14Days => '过去 14 天统计';
	@override String get thisMonth => '本月统计';
}

// Path: chase.period
class _Translations$chase$period$zh extends Translations$chase$period$en {
	_Translations$chase$period$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get today => '今天';
	@override String get thisWeek => '本周';
	@override String get last14Days => '过去 14 天';
	@override String get thisMonth => '本月';
}

// Path: chase.goals
class _Translations$chase$goals$zh extends Translations$chase$goals$en {
	_Translations$chase$goals$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '追逐目标';
	@override String remove({required Object name}) => '停止追逐 ${name}';
	@override String get extensionsTitle => '更多追逐项目';
	@override String setSetting({required Object label}) => '设置 ${label}';
	@override String settingTitle({required Object program, required Object label}) => '${program} ${label}';
	@override String invalidGrid({required Object grid}) => '${grid} 不是网格';
}

// Path: chase.panels
class _Translations$chase$panels$zh extends Translations$chase$panels$en {
	_Translations$chase$panels$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get logging => 'QSO';
	@override String get loggingDescription => '上方是日志控制，下方是该时段内追逐的 QSO。';
	@override String get info => '信息';
	@override String get infoDescription => '正在记录的呼号，或该时段的统计。';
	@override String get spots => 'Spot';
	@override String get spotsDescription => '空中被 Spot 的台站，随时可以追逐。';
	@override String get map => '地图';
	@override String get mapDescription => '该时段的 QSO 以及正在记录的台站。';
}

// Path: chase.claims
class _Translations$chase$claims$zh extends Translations$chase$claims$en {
	_Translations$chase$claims$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get checking => '正在检查 QSO 的追逐情况';
	@override String rebuilding({required Object program}) => '正在为 ${program} 检查日志';
	@override String progress({required Object done, required Object total}) => '${done} / ${total} 个 QSO';
}

// Path: chase.notice
class _Translations$chase$notice$zh extends Translations$chase$notice$en {
	_Translations$chase$notice$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String newRef({required Object program}) => '新 ${program}';
	@override String newRefGuess({required Object program}) => '可能是新 ${program}';
	@override String newBand({required Object program}) => '${program} 新波段';
	@override String newBandGuess({required Object program}) => '可能是 ${program} 新波段';
	@override String newMode({required Object program}) => '${program} 新模式';
	@override String newModeGuess({required Object program}) => '可能是 ${program} 新模式';
	@override String unconfirmed({required Object program}) => '${program} 未确认';
	@override String programGuess({required Object notice}) => '可能是 ${notice}';
}

// Path: chase.alerts
class _Translations$chase$alerts$zh extends Translations$chase$alerts$en {
	_Translations$chase$alerts$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '提醒';
	@override String get newRef => '新参考';
	@override String get newBand => '新波段';
	@override String get newMode => '新模式';
	@override String get unconfirmed => '未确认';
}

// Path: chase.imports
class _Translations$chase$imports$zh extends Translations$chase$imports$en {
	_Translations$chase$imports$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String importFrom({required Object label}) => '导入 ${label}';
	@override String pickTitle({required Object file}) => '将 ${file} 导入为';
	@override String done({required Object file, required Object count, required Object program}) => '已从 ${file} 导入 ${count} 条 ${program} 记录';
	@override String doneSkipped({required Object file, required Object count, required Object program, required Object skipped}) => '已从 ${file} 导入 ${count} 条 ${program} 记录，跳过了 ${skipped} 条无法读取的记录';
	@override String nothing({required Object file, required Object program}) => '${file} 中没有 ${program} 可导入的内容';
	@override String failed({required Object program, required Object file}) => '${program} 无法读取 ${file}';
	@override String unreadable({required Object file, required Object skipped, required Object program}) => '${file} 中的 ${skipped} 条记录，${program} 一条也无法读取';
	@override String noProgram({required Object file}) => '没有追逐项目可以导入 ${file}';
}

// Path: dialogs.lookupDespiteAssistance
class _Translations$dialogs$lookupDespiteAssistance$zh extends Translations$dialogs$lookupDespiteAssistance$en {
	_Translations$dialogs$lookupDespiteAssistance$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '在线查询？';
	@override String get body => '此操作已禁用辅助。查询所有 QSO 将仅此一次使用 QRZ 等在线服务。';
	@override String bodyRules({required Object rules}) => '为遵守 ${rules} 规则，此操作已禁用辅助。查询所有 QSO 将仅此一次使用 QRZ 等在线服务。';
	@override String get action => '在线查询';
}

// Path: dialogs.callChange
class _Translations$dialogs$callChange$zh extends Translations$dialogs$callChange$en {
	_Translations$dialogs$callChange$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String invalidCallsign({required Object call}) => '无效的呼号：${call}';
	@override String invalidCallsigns({required Object calls}) => '无效的呼号：${calls}';
	@override String operatorSoFar({required Object previous, required Object typed}) => '目前为止由 ${previous} 操作。新的通联将记录 ${typed}。';
	@override String operatorNoneSoFar({required Object typed}) => '目前尚未记录操作员。新的通联将记录 ${typed}。';
	@override String operatorSeveral({required Object calls, required Object typed}) => '此操作已有 ${calls} 的通联。${typed} 只会记录到新的通联中。';
	@override String operatorRestamp({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '同时将 ${typed} 记录为全部 ${count} 次已记录通联的操作员',
	);
	@override String get operatorSeveralStations => '在空中使用多个台站呼号时，不支持分别设置操作员';
	@override String get contactsUnreadable => '无法读取此操作的通联，因此在此更改呼号时不会提供更新它们的选项';
	@override String restampFailed({required Object error}) => '无法更新已记录的通联，因此未做任何更改：${error}';
	@override String restampShortfall({required Object written, required Object planned}) => '已更新 ${written} / ${planned} 次通联——其余的已不在此操作中';
}

// Path: operation.tabs
class _Translations$operation$tabs$zh extends Translations$operation$tabs$en {
	_Translations$operation$tabs$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String qsos({required Object count}) => '${count} 个 QSO';
	@override String get info => '信息';
	@override String get spots => 'Spot';
	@override String get map => '地图';
	@override String get qsosPlain => 'QSO';
	@override String get clock => '时钟';
	@override String get weather => '天气';
	@override String get website => '网站';
	@override String get remoteScreen => '远程屏幕';
	@override String get solar => '太阳活动';
	@override String get radio => '电台';
	@override String get summaries => '操作摘要';
}

// Path: operation.positions
class _Translations$operation$positions$zh extends Translations$operation$positions$en {
	_Translations$operation$positions$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get nobodyYet => '尚无其他操作位共享此操作。';
	@override String positionLabel({required Object number}) => '操作位：${number}';
	@override String operatorLabel({required Object call}) => '操作员：${call}';
	@override String get unnamedPosition => '另一个操作位';
	@override String get thisDevice => '我方操作位';
	@override String get nameIn => ' 在 ';
	@override String get panelTitle => '操作位';
	@override String get panelDescription => '共享此操作的各个操作位当前正在记录的内容。';
}

// Path: operation.lifecycle
class _Translations$operation$lifecycle$zh extends Translations$operation$lifecycle$en {
	_Translations$operation$lifecycle$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get paused => '已暂停';
	@override String pausedFor({required Object time}) => '已暂停 ${time}';
	@override String get completed => '操作已完成';
	@override String get start => '标记开始';
	@override String get pause => '暂停';
	@override String get continueOperation => '继续';
	@override String get restart => '重新开始';
	@override String get exports => '导出';
	@override String get end => '结束操作';
	@override String get moveFailed => '无法更改操作的状态';
	@override String get started => '已开始';
	@override String get restarted => '已重新开始';
	@override String restartedAfter({required Object time, required Object name}) => '${time} 后${name}';
	@override String get finished => '已结束';
	@override String finishedWith({required Object name, required Object time, required Object qsos}) => '${name}，${time} 内完成 ${qsos}';
	@override String lastExportAgo({required Object time}) => '上次导出\n${time}';
	@override String lastExportOn({required Object date}) => '上次导出于\n${date}';
	@override String get justNow => '刚刚';
	@override String minutesAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${count} 分钟前',
	);
	@override String hoursAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${count} 小时前',
	);
}

// Path: operation.menu
class _Translations$operation$menu$zh extends Translations$operation$menu$en {
	_Translations$operation$menu$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get showRstFields => '显示 RST 字段';
	@override String get showStateField => '显示州字段';
	@override String get showGridField => '显示网格字段';
	@override String get showOptionalFields => '显示可选的日志字段';
	@override String get includeOurExchange => '在日志字段中包含我方交换';
	@override String get showDeletedQsos => '显示已删除的 QSO';
	@override String get showDeletedOps => '显示已删除的操作';
	@override String get showQsoNumbers => '显示 QSO 编号';
	@override String get lookupAllQsos => '查询所有 QSO';
	@override String get loggingSettingsTitle => '日志设置';
	@override String get actionsSection => '动作';
}

// Path: operation.layout
class _Translations$operation$layout$zh extends Translations$operation$layout$en {
	_Translations$operation$layout$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '添加面板';
	@override String get availableSection => '可用面板';
	@override String panelSettings({required Object panel}) => '${panel} 设置';
	@override String get panelSettingsAction => '面板设置';
	@override String get panelImportFile => '从文件导入…';
	@override String get panelExportFile => '导出到文件…';
	@override String panelFileSaved({required Object location}) => '已保存到 ${location}';
	@override String panelFileFailed({required Object error}) => '无法保存文件：${error}';
	@override String panelFileUnreadable({required Object error}) => '无法读取该文件：${error}';
	@override String panelImportFailed({required Object panel}) => '${panel} 无法接受该文件';
	@override String panelMenuFailed({required Object panel, required Object entry}) => '${panel} 无法执行 ${entry}';
	@override String panelSettingsFailed({required Object panel}) => '${panel} 无法保存其设置';
	@override String get viewName => '操作视图';
	@override String get viewOptions => '视图布局选项';
	@override String get viewTitleBuiltIn => '此视图是应用内置的，其名称也是';
	@override String get resetOptions => '恢复默认设置';
	@override String get removePane => '移除';
	@override String resetPaneConfirm({required Object panel}) => '将 ${panel} 恢复为默认设置？';
	@override String get resetPaneConfirmBody => '其标题、标题栏和大小将恢复为默认值。布局的其余部分保持不变。';
	@override String get resetViewConfirm => '将此视图恢复为默认布局？';
	@override String get resetViewConfirmBody => '面板将恢复默认排列，视图的选项和每个面板的选项也将恢复为默认值。';
	@override String paneOptionsTitle({required Object panel}) => '${panel} 布局设置';
	@override String get paneTitle => '标题';
	@override String get paneShowHeader => '显示标题栏';
	@override String get paneShowHeaderTabset => '此窗格与其他窗格同组时始终显示——要靠标题栏切换到其他窗格';
	@override String get paneInherit => '与应用相同';
	@override String get searchHint => '搜索面板';
	@override String get noPanelsMatch => '没有与搜索匹配的面板。';
	@override String get nothingToAdd => '此视图已包含所有可用面板';
	@override String addPanel({required Object panel}) => '添加 ${panel}';
	@override String showPreview({required Object panel}) => '预览 ${panel}';
	@override String missingExtension({required Object name}) => '缺少扩展“${name}”';
	@override String get missingExtensionEnable => '启用';
	@override String get missingExtensionInstall => '安装…';
	@override String get missingExtensionWontRun => '此版本无法运行。请在 设置 › 扩展 中更新。';
	@override String get missingExtensionUnavailable => '在此应用中不可用';
	@override String get missingExtensionNotInCatalog => '不在目录中';
	@override String get missingExtensionCatalogUnreachable => '无法访问目录。请重试';
	@override String get missingExtensionFailed => '未成功。请重试';
	@override String get previewUnavailable => '无法显示此面板的预览图。';
	@override String get nestedPaneTitle => '更多';
	@override late final _Translations$operation$layout$layouts$zh layouts = _Translations$operation$layout$layouts$zh._(_root);
	@override String get editLayout => '编辑布局';
	@override String get editingLayout => '正在编辑布局';
	@override String get editingLayoutShort => '正在编辑';
	@override String get revertLayout => '放弃布局更改';
	@override String get done => '完成';
	@override String get layoutUnreadableTitle => '无法读取布局';
	@override String get layoutUnreadableBody => '无法读取您保存的布局，因此改为显示默认排列。在您选择保留之前，它不会覆盖您原来的布局。';
	@override String get layoutUnreadableAction => '使用此布局';
	@override String panelRenderFailed({required Object panel}) => '${panel} 无法显示';
	@override String panelOverCharacters({required Object panel, required Object max}) => '${panel} 无法显示：它发送了超过 ${max} 个字符';
	@override String panelOverElements({required Object panel, required Object max}) => '${panel} 无法显示：其图形包含超过 ${max} 个元素';
	@override String panelOverDepth({required Object panel, required Object max}) => '${panel} 无法显示：其图形嵌套超过 ${max} 层';
	@override String panelNotArtwork({required Object panel}) => '${panel} 无法显示：其图形不是自包含的';
	@override String panelOverLayers({required Object panel, required Object max}) => '${panel} 无法显示：其场景包含超过 ${max} 个图层';
	@override String panelOverControls({required Object panel, required Object max}) => '${panel} 无法显示：其场景包含超过 ${max} 个控件';
	@override String panelOverItems({required Object panel, required Object max}) => '${panel} 无法显示：其场景的某一部分包含超过 ${max} 个条目';
	@override String panelOverStringLength({required Object panel, required Object max}) => '${panel} 无法显示：某个场景字符串超过 ${max} 个字符';
	@override String panelOverLayoutDepth({required Object panel, required Object max}) => '${panel} 无法显示：其布局嵌套超过 ${max} 层';
	@override String get panelRenderRetry => '重试';
	@override String get panelActionFailed => '该面板动作失败。请重试。';
	@override late final _Translations$operation$layout$panels$zh panels = _Translations$operation$layout$panels$zh._(_root);
	@override String get htmlPanelUnsupported => '此面板需要网页视图，而此平台不提供';
	@override String get htmlPanelUnsupportedOnWeb => '此面板需要沙盒，而网页版无法提供';
}

// Path: operation.export
class _Translations$operation$export$zh extends Translations$operation$export$en {
	_Translations$operation$export$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '操作导出';
	@override String titleWithCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '操作导出：${n} 个 QSO',
	);
	@override String get logTitle => '日志导出';
	@override String get chaseTitle => '追逐导出';
	@override String get filesTitle => '文件导出';
	@override String get cloudSync => 'Ham2K 云同步';
	@override String get syncNow => '立即同步';
	@override String get syncOff => '同步已关闭';
	@override String syncFailed({required Object error}) => '同步失败：${error}';
	@override String get syncNotRun => '同步未运行。请在设置中检查 Ham2K 云同步。';
	@override String get syncedOperation => '操作已同步';
	@override String get unsyncedOperation => '操作有未同步的更改';
	@override String qsosInOperation({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '本操作中有 ${n} 个 QSO',
	);
	@override String qsosToExport({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${n} 个 QSO 待导出',
	);
	@override String get progressTitle => '正在导出';
	@override String progressCount({required num count, required Object done, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${done} / ${n} 个 QSO',
	);
	@override String qsosSynced({required Object total}) => '全部 ${total} 个 QSO 已同步';
	@override String qsosPending({required Object pending, required Object total}) => '${pending} / ${total} 个 QSO 待同步';
	@override String eventsSynced({required Object total}) => '${total} 个事件标记已同步';
	@override String eventsPending({required Object pending, required Object total}) => '${pending} / ${total} 个事件标记待同步';
	@override String get loading => '正在加载导出选项…';
	@override String get noOptions => '没有可用的导出格式（扩展运行时仍在启动？）';
	@override String get nothingLogged => '尚无可导出的内容——此操作没有 QSO。';
	@override String get share => '分享';
	@override String saveFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '保存 ${n} 个文件',
	);
	@override String shareFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '分享 ${n} 个文件',
	);
	@override String exportFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '导出 ${n} 个文件',
	);
	@override String downloadFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '下载 ${n} 个文件',
	);
	@override String saveCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '保存 ${n} 个合并文件',
	);
	@override String saveAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '保存全部 ${n} 个文件',
	);
	@override String shareCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '分享 ${n} 个合并文件',
	);
	@override String shareAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '分享全部 ${n} 个文件',
	);
	@override String exportCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '导出 ${n} 个合并文件',
	);
	@override String exportAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '导出全部 ${n} 个文件',
	);
	@override String downloadCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '下载 ${n} 个合并文件',
	);
	@override String downloadAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '下载全部 ${n} 个文件',
	);
	@override String saveOne({required Object name}) => '保存 ${name}';
	@override String shareOne({required Object name}) => '分享 ${name}';
	@override String exportOne({required Object name}) => '导出 ${name}';
	@override String downloadOne({required Object name}) => '下载 ${name}';
	@override String stashFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '暂存 ${n} 个文件',
	);
	@override String stashCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '暂存 ${n} 个合并文件',
	);
	@override String stashAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '暂存全部 ${n} 个文件',
	);
	@override String get settingsButton => '导出设置';
	@override String get settingsTitle => '导出设置';
	@override late final _Translations$operation$export$compactFileNames$zh compactFileNames = _Translations$operation$export$compactFileNames$zh._(_root);
	@override late final _Translations$operation$export$includePrivateData$zh includePrivateData = _Translations$operation$export$includePrivateData$zh._(_root);
	@override String get resultTitle => '导出完成';
	@override String get resultFailedTitle => '导出失败';
	@override String get resultPartialTitle => '导出未完成';
	@override String get replaceTitle => '替换现有文件？';
	@override String replace({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '此文件夹中已有其中 ${count} 个文件：${names}。要替换吗？',
	);
	@override String get replaceConfirm => '替换';
	@override String notGenerated({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '无法创建以下文件：',
	);
	@override String saveSuccess({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '已将 ${n} 个文件导出到 ${path}',
	);
	@override String saveSuccessNamed({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '已导出 ${n} 个文件：${path}',
	);
	@override String shareSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '已分享 ${n} 个文件',
	);
	@override String downloadSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '已下载 ${n} 个文件',
	);
	@override String exportFailed({required Object error}) => '导出失败：${error}';
	@override late final _Translations$operation$export$stash$zh stash = _Translations$operation$export$stash$zh._(_root);
	@override late final _Translations$operation$export$push$zh push = _Translations$operation$export$push$zh._(_root);
}

// Path: operation.spots
class _Translations$operation$spots$zh extends Translations$operation$spots$en {
	_Translations$operation$spots$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get empty => '没有符合筛选条件的 Spot';
	@override String get disabledNoLocal => '此操作已禁用 Spot，也没有手动输入的条目';
	@override String get disabledLocalOff => '此操作已禁用 Spot，请在 设置 › Spot 中启用本地 Spot';
	@override String error({required Object error}) => '加载 Spot 失败：${error}';
	@override String get unknownBand => '其他';
	@override String get auto => '自动';
	@override String autoValue({required Object value}) => '自动（当前 ${value}）';
	@override String valueAuto({required Object value}) => '${value}（自动）';
	@override String get any => '任意';
	@override String get allBands => '所有波段';
	@override String get allModes => '所有模式';
	@override String get phoneAndCw => '电话与 CW';
	@override String spotsCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${count} 个 Spot',
	);
	@override String spotsCountFiltered({required Object count, required Object total}) => '显示 ${count} / ${total} 个 Spot';
	@override String pendingUpdates({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '刷新以查看 ${count} 项更新',
	);
	@override String ageMinutes({required Object minutes}) => '${minutes} 分钟';
	@override String get callsOfNote => '注意的呼号';
	@override String get yourSpots => '您的 Spot';
	@override String get picks => '助手精选';
	@override String hiddenByAssistants({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${names} 隐藏了 ${count} 个 Spot',
	);
	@override String get showHidden => '显示';
	@override String get hideHidden => '隐藏';
	@override String get allSpots => '所有 Spot';
	@override late final _Translations$operation$spots$continents$zh continents = _Translations$operation$spots$continents$zh._(_root);
	@override late final _Translations$operation$spots$filters$zh filters = _Translations$operation$spots$filters$zh._(_root);
	@override String get unavailableTitle => 'Spot 不可用';
	@override String unavailableText({required Object sources}) => '${sources} 没有响应。';
	@override String get failedTitle => 'Spot 来源错误';
	@override String failedText({required Object sources}) => '${sources} 返回了错误。';
	@override String get slideLogIt => '记录';
	@override String get slideIgnore => '忽略';
	@override String get slideRestore => '恢复';
	@override late final _Translations$operation$spots$logConflict$zh logConflict = _Translations$operation$spots$logConflict$zh._(_root);
}

// Path: operation.import
class _Translations$operation$import$zh extends Translations$operation$import$en {
	_Translations$operation$import$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get integrationsTitle => '集成';
	@override String integrationSettingsButton({required Object title}) => '${title} 设置';
	@override String get manageIntegrationExtensions => '管理您的集成扩展…';
	@override String get importAdifAction => '从 ADIF 导入 QSO';
	@override String get protocolStatusReceiving => '正在接收数据';
	@override String get protocolStatusNoData => '最近没有收到数据';
	@override String protocolBindError({required Object error}) => '无法开始监听：${error}';
	@override String get protocolPortShared => '端口已被另一个应用占用';
	@override String captureFailed({required Object error}) => '传入的 QSO 无法保存，正在重试：${error}';
	@override String listenFor({required Object program}) => '监听 ${program}';
	@override String listenerOffer({required Object program}) => '安装其扩展，以捕获 ${program} 记录的 QSO';
	@override String get heardSectionTitle => '正在监听 QSO';
	@override String get senderThisComputer => '此电脑';
	@override String get senderNetwork => '网络';
	@override String get senderNothingHeard => '尚未收到';
	@override String senderComputer({required Object name, required Object address}) => '${name}（${address}）';
	@override String get thisDeviceNoAddress => '（此电脑未连接任何网络）';
	@override String senderApps({required Object address, required Object apps}) => '${address} 上的 ${apps}';
	@override String senderAppsThisComputer({required Object apps}) => '此电脑上的 ${apps}';
	@override String senderAppsNetwork({required Object apps}) => '网络上的 ${apps}';
	@override String senderAdded({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '已添加 ${count} 个 QSO',
	);
	@override String senderWaiting({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${count} 个 QSO 等待中',
	);
	@override String get senderAddToOperation => '添加到操作';
	@override String get senderAddToChasing => '添加到追逐';
	@override String get senderStopAdding => '停止添加';
	@override String stationMismatch({required Object call}) => '记录为 ${call}，而非此操作的台站';
	@override String stationMismatchChasing({required Object call}) => '记录为 ${call}，而非追逐所用的台站';
	@override String get discardAction => '丢弃';
	@override String waitingStatus({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '来自 ${programs} 的 ${count} 个新 QSO',
	);
	@override String get gapDialogTitle => '包含更早捕获的 QSO？';
	@override String gapDialogBody({required Object count}) => '数据中断之前还捕获了 ${count} 个 QSO。是否一并包含？';
	@override String get gapDialogRecentOnly => '仅最近的 QSO';
	@override String gapDialogIncludeAll({required Object count}) => '包含全部 ${count} 个';
}

// Path: map.outlineIssue
class _Translations$map$outlineIssue$zh extends Translations$map$outlineIssue$en {
	_Translations$map$outlineIssue$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get link => '有问题？';
	@override String get title => '报告轮廓问题';
	@override String get reference => '哪个轮廓';
	@override String get severity => '问题有多严重？';
	@override String get minor => '小瑕疵';
	@override String get major => '严重问题';
	@override String get explanation => '有什么问题？';
	@override String get explanationHint => '轮廓哪里有误，在什么位置';
	@override String get send => '发送';
	@override String get sending => '正在发送您的报告——谢谢';
	@override String get copy => '复制报告';
	@override String get notSent => '无法发送报告';
	@override String get copied => '报告已复制';
	@override String get notCopied => '无法复制报告';
}

// Path: map.postcard
class _Translations$map$postcard$zh extends Translations$map$postcard$en {
	_Translations$map$postcard$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get button => '操作明信片';
	@override String title({required Object title}) => '${title} 的明信片';
	@override String get portrait => '纵向';
	@override String get landscape => '横向';
	@override String get square => '方形';
	@override String get save => '保存…';
	@override String get download => '下载';
	@override String get share => '分享';
	@override String get copy => '复制';
	@override String get copied => '已复制到剪贴板';
	@override String saved({required Object path}) => '已保存到 ${path}';
	@override String downloaded({required Object name}) => '已下载 ${name}';
	@override String savedMany({required Object count, required Object path}) => '已将 ${count} 张图片保存到 ${path}';
	@override String savedFiles({required Object names}) => '已保存 ${names}';
	@override String savePartial({required Object error, required Object names}) => '${error}——${names} 此前已保存';
	@override String savePartialFirst({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${error}——前 ${count} 页此前已保存',
	);
	@override String get saveToPhotos => '保存到“照片”';
	@override String get saveToGallery => '保存到图库';
	@override String get saveToFiles => '保存到“文件”…';
	@override String get savedToPhotos => '已保存到“照片”';
	@override String savedManyToPhotos({required Object count}) => '已将 ${count} 张图片保存到“照片”';
	@override String get savedToGallery => '已保存到图库';
	@override String savedManyToGallery({required Object count}) => '已将 ${count} 张图片保存到图库';
	@override String get photosDenied => '此应用无权访问“照片”——请在设置中允许“仅添加照片”';
	@override String get photosRestricted => '此设备因“屏幕使用时间”或设备描述文件而限制添加到“照片”';
	@override String downloadedMany({required Object count}) => '正在下载 ${count} 张图片——如浏览器询问，请允许';
	@override String get mapLeftOut => '地图未加载，因此已省略';
	@override String withMapLeftOut({required Object outcome}) => '${outcome}——地图未加载，因此已省略';
	@override String continued({required Object title}) => '${title}（续）';
	@override String get previousPage => '上一页';
	@override String get nextPage => '下一页';
	@override String pageOf({required Object page, required Object count}) => '第 ${page} / ${count} 页';
	@override String bandQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${count} 个 Q',
	);
	@override String get options => '明信片选项';
	@override String get bandLegend => '显示波段图例';
	@override String get grayline => '显示灰线';
	@override String get sectionsAndOrder => '摘要分区与顺序';
	@override String get sectionDays => '每天';
	@override String get reset => '重置';
	@override String failed({required Object error}) => '无法制作明信片：${error}';
	@override String get mapNotReady => '地图未加载完成。请检查网络连接后重试。';
	@override String saveFailed({required Object error}) => '无法保存明信片：${error}';
	@override String get copyFailed => '剪贴板未能接收图片。请重试。';
	@override String get shareFailed => '无法分享明信片。请重试。';
	@override String get fileName => 'postcard';
}

// Path: activitiesView.gpsOrReference
class _Translations$activitiesView$gpsOrReference$zh extends Translations$activitiesView$gpsOrReference$en {
	_Translations$activitiesView$gpsOrReference$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '应使用哪个位置？';
	@override String body({required Object ref, required Object distance}) => '您的 GPS 位置距 ${ref} ${distance}';
	@override String refBody({required Object ref, required Object other, required Object distance}) => '${ref} 距 ${other} ${distance}';
	@override String get gps => 'GPS 位置';
	@override String get currentGps => '当前 GPS 位置';
	@override String get liveGps => '实时 GPS 位置';
	@override String liveGpsNow({required Object grid}) => '当前为 ${grid}——每 5 分钟更新一次';
	@override String get liveGpsFailed => '无法更改实时 GPS 位置';
}

// Path: loggingControls.info
class _Translations$loggingControls$info$zh extends Translations$loggingControls$info$en {
	_Translations$loggingControls$info$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get noQsos => '尚无 QSO…让我们开始空中通联吧！';
	@override String get qsoCountOne => '1 个 QSO';
	@override String qsoCountOther({required Object count}) => '${count} 个 QSO';
	@override String qsosInTime({required Object time, required Object count}) => '${time} 内 ${count} 个';
	@override String ratePerHour({required Object rate}) => '${rate} QSO/小时';
	@override String rateWithSplit({required Object rate, required Object paused, required Object active}) => '${rate}（暂停 ${paused}，活跃 ${active}）';
	@override String ratePerDay({required Object rate}) => '${rate} QSO/天';
	@override String sinceLast({required Object time}) => '距离上次过去 ${time}';
	@override String ratePer10({required Object rate}) => '最近 10 个每小时 ${rate} Q';
	@override String ratePer100({required Object rate}) => '最近 100 个每小时 ${rate} Q';
	@override String distanceTo({required Object distance}) => '相距 ${distance}，位于';
	@override String distanceBearingTo({required Object distance, required Object bearing}) => '相距 ${distance}（${bearing}°），位于';
	@override String distanceBearingsTo({required Object distance, required Object bearing, required Object reverse}) => '相距 ${distance}（${bearing}° / ${reverse}°），位于';
	@override String distanceAway({required Object distance}) => '${distance} 距离';
	@override String distanceBearingAway({required Object distance, required Object bearing}) => '${distance}（${bearing}°）距离';
	@override String distanceBearingsAway({required Object distance, required Object bearing, required Object reverse}) => '${distance}（${bearing}° / ${reverse}°）距离';
	@override String noticeFromScorer({required Object scorer, required Object notice}) => '${scorer}：${notice}';
	@override String get noticeDupe => '重复！';
	@override String get noticeNewBand => '新波段';
	@override String get noticeNewMode => '新模式';
	@override String get noticeNewDXCC => '新 DXCC';
	@override String get noticeNewState => '新州';
	@override String get noticeNewProvince => '新省';
	@override String get noticeNewDay => '新的一天';
	@override String get noticeNewRef => '新参考';
	@override String get noticeNewMult => '新倍数';
	@override String get noticeNewZone => '新区';
	@override String get noticeInvalidMode => '模式错误';
	@override String get noticeInvalidBand => '波段错误';
	@override String get noticeInvalidCategory => '不可通联';
	@override String get noticeOverTime => '已超时';
	@override String get noticeWorkedBefore => '曾通联';
	@override String get noticeNewPark => '新公园';
	@override String get noticeNewSection => '新部门';
	@override String get noticeBonusStation => '奖励台站！';
	@override String get noticeMissingExchange => '无交换';
	@override String get noticeInvalidExchange => '交换错误';
	@override String get noticeUnknownEvent => '未知事件';
	@override String get noticeIncompleteCall => '呼号不完整——不计分';
	@override String get noticeOurGrid => '设置我方网格';
	@override String get noticeRareCounty => '稀有县！';
	@override String get noticeOurLocation => '设置我方县';
	@override String get noticeShortGrid => '网格太短';
}

// Path: qsoList.find
class _Translations$qsoList$find$zh extends Translations$qsoList$find$en {
	_Translations$qsoList$find$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String menuItem({required Object shortcut}) => '在日志中查找（${shortcut}）';
	@override String get menuItemNoShortcut => '在日志中查找';
	@override String get hint => 'QSO 编号或呼号';
	@override String get noMatches => '无匹配';
	@override String get noOperationQsos => '此操作中没有 QSO';
	@override String get noPeriodQsos => '此时段内没有 QSO';
	@override String get outsideQsosOne => '此操作以外的 1 个 QSO';
	@override String outsideQsosOther({required Object count}) => '此操作以外的 ${count} 个 QSO';
	@override String get pastQsosOne => '1 个以往的 QSO';
	@override String pastQsosOther({required Object count}) => '${count} 个以往的 QSO';
}

// Path: callInfo.history
class _Translations$callInfo$history$zh extends Translations$callInfo$history$en {
	_Translations$callInfo$history$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String last7days({required Object n}) => '过去 7 天内有 ${n} 条';
	@override String today({required Object n}) => '今天有 ${n} 条';
	@override String qsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${n} 个 QSO',
	);
}

// Path: settings.theme
class _Translations$settings$theme$zh extends Translations$settings$theme$en {
	_Translations$settings$theme$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '主题模式';
	@override String get system => '跟随系统设置';
	@override String get light => '浅色';
	@override String get dark => '深色';
}

// Path: settings.themeDescription
class _Translations$settings$themeDescription$zh extends Translations$settings$themeDescription$en {
	_Translations$settings$themeDescription$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get system => '当前跟随系统设置';
	@override String get light => '当前始终使用浅色模式';
	@override String get dark => '当前始终使用深色模式';
}

// Path: settings.fontScaleOpts
class _Translations$settings$fontScaleOpts$zh extends Translations$settings$fontScaleOpts$en {
	_Translations$settings$fontScaleOpts$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get smallestMinusMinus => '最小--';
	@override String get smallestMinus => '最小-';
	@override String get smallest => '最小';
	@override String get smaller => '更小';
	@override String get normal => '正常';
	@override String get larger => '更大';
	@override String get largest => '最大';
	@override String get largestPlus => '最大+';
	@override String get largestPlusPlus => '最大++';
}

// Path: settings.keepDeviceAwake
class _Translations$settings$keepDeviceAwake$zh extends Translations$settings$keepDeviceAwake$en {
	_Translations$settings$keepDeviceAwake$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '保持设备唤醒';
	@override String get descriptionOn => '当前在日志视图中或同步进行时保持唤醒';
	@override String get descriptionOff => '当前照常休眠';
}

// Path: settings.layoutDensityOpts
class _Translations$settings$layoutDensityOpts$zh extends Translations$settings$layoutDensityOpts$en {
	_Translations$settings$layoutDensityOpts$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get auto => '自动';
	@override String get densest => '最紧凑';
	@override String get dense => '紧凑';
	@override String get normal => '正常';
	@override String get sparse => '宽松';
	@override String get sparsest => '最宽松';
}

// Path: settings.distanceUnitsOpts
class _Translations$settings$distanceUnitsOpts$zh extends Translations$settings$distanceUnitsOpts$en {
	_Translations$settings$distanceUnitsOpts$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get kilometers => '公里';
	@override String get miles => '英里';
}

// Path: settings.logging
class _Translations$settings$logging$zh extends Translations$settings$logging$en {
	_Translations$settings$logging$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '日志';
	@override late final _Translations$settings$logging$leftieMode$zh leftieMode = _Translations$settings$logging$leftieMode$zh._(_root);
	@override late final _Translations$settings$logging$countryFlags$zh countryFlags = _Translations$settings$logging$countryFlags$zh._(_root);
	@override late final _Translations$settings$logging$countryFlagsDescription$zh countryFlagsDescription = _Translations$settings$logging$countryFlagsDescription$zh._(_root);
	@override late final _Translations$settings$logging$suggestDefaultOperator$zh suggestDefaultOperator = _Translations$settings$logging$suggestDefaultOperator$zh._(_root);
	@override late final _Translations$settings$logging$showBearing$zh showBearing = _Translations$settings$logging$showBearing$zh._(_root);
	@override late final _Translations$settings$logging$showReverseBearing$zh showReverseBearing = _Translations$settings$logging$showReverseBearing$zh._(_root);
	@override late final _Translations$settings$logging$swapLoggingFields$zh swapLoggingFields = _Translations$settings$logging$swapLoggingFields$zh._(_root);
	@override late final _Translations$settings$logging$swapLoggingFieldsDescription$zh swapLoggingFieldsDescription = _Translations$settings$logging$swapLoggingFieldsDescription$zh._(_root);
	@override late final _Translations$settings$logging$trackOpStyle$zh trackOpStyle = _Translations$settings$logging$trackOpStyle$zh._(_root);
	@override late final _Translations$settings$logging$trackOpStyleDescription$zh trackOpStyleDescription = _Translations$settings$logging$trackOpStyleDescription$zh._(_root);
	@override late final _Translations$settings$logging$alwaysShowStyle$zh alwaysShowStyle = _Translations$settings$logging$alwaysShowStyle$zh._(_root);
	@override late final _Translations$settings$logging$autoAdvanceFields$zh autoAdvanceFields = _Translations$settings$logging$autoAdvanceFields$zh._(_root);
	@override late final _Translations$settings$logging$defaultReport$zh defaultReport = _Translations$settings$logging$defaultReport$zh._(_root);
	@override late final _Translations$settings$logging$defaultReportCW$zh defaultReportCW = _Translations$settings$logging$defaultReportCW$zh._(_root);
	@override String invalidReport({required Object example}) => '报告不完整：请用数字填写，例如 ${example}';
	@override late final _Translations$settings$logging$defaultReportFT8$zh defaultReportFT8 = _Translations$settings$logging$defaultReportFT8$zh._(_root);
	@override late final _Translations$settings$logging$numbersRow$zh numbersRow = _Translations$settings$logging$numbersRow$zh._(_root);
	@override late final _Translations$settings$logging$numbersRowExtra$zh numbersRowExtra = _Translations$settings$logging$numbersRowExtra$zh._(_root);
	@override late final _Translations$settings$logging$numbersRowVibrate$zh numbersRowVibrate = _Translations$settings$logging$numbersRowVibrate$zh._(_root);
	@override String get bands => '首选波段';
	@override String get modes => '首选模式';
}

// Path: settings.catServer
class _Translations$settings$catServer$zh extends Translations$settings$catServer$en {
	_Translations$settings$catServer$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => 'CAT 服务器';
	@override String get description => '允许其他应用（WSJT-X、日志程序等）通过 Ham2K Power Logger 控制电台。';
	@override String get protocol => '协议';
	@override late final _Translations$settings$catServer$protocolOpts$zh protocolOpts = _Translations$settings$catServer$protocolOpts$zh._(_root);
	@override String get port => '端口';
	@override String get openAccess => '开放访问';
	@override String get openAccessOn => '本地网络上的任何电脑都可以连接。';
	@override String get openAccessOff => '只有此电脑上的应用可以连接。';
	@override String get allowTransmit => '允许应用发射';
	@override String allowTransmitOn({required Object minutes}) => '应用可以按下电台的 PTT，每次最长 ${minutes} 分钟。';
	@override String allowTransmitOnNetwork({required Object minutes}) => '本地网络上任何电脑上的应用都可以按下电台的 PTT，每次最长 ${minutes} 分钟。';
	@override String get allowTransmitOff => '应用无法按下电台的 PTT。请使用 VOX 或它们自己的 PTT 设置。';
	@override String get allowTransmitUnsupported => 'Ham2K Power Logger 无法按下主 VFO 电台的 PTT，因此应用无法通过它发射。';
	@override String get off => '已关闭。';
	@override String starting({required Object protocol}) => '${protocol}，正在启动…';
	@override String listening({required Object protocol, required Object port, required Object clients}) => '${protocol} 正在监听端口 ${port}。已连接客户端：${clients}。';
	@override String listeningNoRadio({required Object protocol, required Object port}) => '${protocol} 正在监听端口 ${port}，但未连接主 VFO 电台。';
	@override String failed({required Object protocol, required Object port, required Object error}) => '${protocol} 无法监听端口 ${port}：${error}';
	@override String portInUse({required Object protocol, required Object port}) => '${protocol} 无法监听端口 ${port}：另一个程序正在使用它，通常是 ${protocol} 本身。请关闭该程序或选择其他端口。';
	@override String portDenied({required Object protocol, required Object port}) => '${protocol} 无法监听端口 ${port}：此电脑不允许。请选择 1024 以上的端口。';
	@override String stopped({required Object protocol, required Object port}) => '${protocol} 已停止监听端口 ${port}。正在重试…';
}

// Path: settings.cluster
class _Translations$settings$cluster$zh extends Translations$settings$cluster$en {
	_Translations$settings$cluster$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => 'DX Cluster';
	@override String get description => '扩展用来发布和读取 Spot 的服务器，以操作员身份登录。';
	@override String get connect => '连接到 Cluster';
	@override String get connectOn => '扩展在需要时连接到 Cluster';
	@override String get connectOff => '不会连接到 Cluster';
	@override String get nodeFilters => '在 Cluster 上设置筛选';
	@override String get nodeFiltersOn => '扩展会缩小 Cluster 发给您的内容，对您的其他 Cluster 程序同样生效';
	@override String get nodeFiltersOff => 'Cluster 发送其针对您呼号的筛选所放行的全部内容';
	@override String get console => '显示控制台';
	@override String get consoleDescription => 'Cluster 发送的内容，以及输入命令的地方';
	@override String get consoleTitle => 'Cluster 控制台';
	@override String get consoleConnect => '连接';
	@override String get consoleDisconnect => '断开连接';
	@override String get consoleCommand => '命令';
	@override String get consoleEmpty => '暂无内容。请连接，或等待扩展使用 Cluster。';
	@override String consoleRetry({required Object command}) => '正在重新发送：${command}';
	@override String consoleGaveUp({required Object command, required Object reason}) => '未发送：${command}（${reason}）';
	@override String get server => 'Cluster 服务器';
	@override String get selectServer => '选择服务器';
	@override String get serverOther => '其他';
	@override String serverOtherIncomplete({required Object node}) => '尚未输入主机，因此 Spot 发往 ${node}';
	@override String get customHost => '服务器';
	@override String get customPort => '端口';
	@override String get password => '密码';
	@override String get passwordDescription => '仅在需要时填写';
	@override String passwordStored({required Object node}) => '已保存 ${node} 的密码';
	@override String get scrollback => '保留行数';
	@override String scrollbackOpt({required Object count}) => '${count} 行';
	@override String get connection => '连接';
	@override String get statusIdle => '未连接。扩展需要时会自动连接。点击以测试。';
	@override String statusConnecting({required Object node}) => '正在连接 ${node}…';
	@override String statusConnected({required Object call, required Object node}) => '已以 ${call} 身份连接到 ${node}。';
	@override String statusFailed({required Object node, required Object reason}) => '无法连接到 ${node}：${reason}';
	@override String get statusUnsupported => '网页版中不可用。';
	@override String get statusOff => '已关闭。开启“连接到 Cluster”即可使用。';
	@override late final _Translations$settings$cluster$errors$zh errors = _Translations$settings$cluster$errors$zh._(_root);
}

// Path: settings.spotting
class _Translations$settings$spotting$zh extends Translations$settings$spotting$en {
	_Translations$settings$spotting$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => 'Spot';
	@override String get respotInterval => '自动重新 Spot 间隔';
	@override String minutes({required Object minutes}) => '${minutes} 分钟';
	@override String get autoRespotByDefault => '默认自动重新 Spot';
	@override String get autoRespotByDefaultOn => '发布任何 Spot 后都会启用自动重新 Spot';
	@override String get autoRespotByDefaultOff => '需要您手动启用自动重新 Spot';
	@override String get pulseBeforeRespot => '每次自动重新 Spot 前闪烁';
	@override String pulseBeforeRespotOn({required Object seconds}) => '每次重新 Spot 前的 ${seconds} 秒内，Spot 按钮会闪烁蓝色';
	@override String get pulseBeforeRespotOff => '自动重新 Spot 前不闪烁';
	@override String get localSpots => '启用本地 Spot';
	@override String get localSpotsDescription => '将您听到的呼号保存到 Spot 列表';
	@override String get destinations => '发送目标';
	@override String get destinationAll => '所有 Spot';
	@override String get destinationQrvQrt => '仅 QRV 和 QRT';
	@override String get destinationExceptAuto => '除自动重新 Spot 外的所有 Spot';
	@override String get destinationNone => '不发送 Spot';
}

// Path: settings.radio
class _Translations$settings$radio$zh extends Translations$settings$radio$en {
	_Translations$settings$radio$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => 'CAT 控制';
	@override String get loggingAndCat => '日志与 CAT';
	@override String get tuningSection => '调谐';
	@override String get keyerSection => '键控器';
	@override String get servicesSection => '服务';
	@override String get stationConfigurationSection => '台站配置';
	@override String get moreSettings => '更多台站配置设置';
	@override late final _Translations$settings$radio$units$zh units = _Translations$settings$radio$units$zh._(_root);
	@override late final _Translations$settings$radio$pttKey$zh pttKey = _Translations$settings$radio$pttKey$zh._(_root);
	@override late final _Translations$settings$radio$smartVfoSnap$zh smartVfoSnap = _Translations$settings$radio$smartVfoSnap$zh._(_root);
	@override late final _Translations$settings$radio$snapDebounce$zh snapDebounce = _Translations$settings$radio$snapDebounce$zh._(_root);
	@override late final _Translations$settings$radio$snapLongMove$zh snapLongMove = _Translations$settings$radio$snapLongMove$zh._(_root);
	@override late final _Translations$settings$radio$snapMinMove$zh snapMinMove = _Translations$settings$radio$snapMinMove$zh._(_root);
	@override late final _Translations$settings$radio$snapMinSpeed$zh snapMinSpeed = _Translations$settings$radio$snapMinSpeed$zh._(_root);
	@override late final _Translations$settings$radio$enterSends$zh enterSends = _Translations$settings$radio$enterSends$zh._(_root);
	@override late final _Translations$settings$radio$keyerSpeed$zh keyerSpeed = _Translations$settings$radio$keyerSpeed$zh._(_root);
	@override late final _Translations$settings$radio$cwMessages$zh cwMessages = _Translations$settings$radio$cwMessages$zh._(_root);
	@override late final _Translations$settings$radio$keyerControl$zh keyerControl = _Translations$settings$radio$keyerControl$zh._(_root);
	@override late final _Translations$settings$radio$voiceMessages$zh voiceMessages = _Translations$settings$radio$voiceMessages$zh._(_root);
	@override late final _Translations$settings$radio$voiceWords$zh voiceWords = _Translations$settings$radio$voiceWords$zh._(_root);
	@override late final _Translations$settings$radio$avoidZeroBeat$zh avoidZeroBeat = _Translations$settings$radio$avoidZeroBeat$zh._(_root);
	@override late final _Translations$settings$radio$zeroBeatRange$zh zeroBeatRange = _Translations$settings$radio$zeroBeatRange$zh._(_root);
}

// Path: settings.help
class _Translations$settings$help$zh extends Translations$settings$help$en {
	_Translations$settings$help$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '帮助与资源';
	@override String get description => '社区与支持';
	@override String get forums => 'Ham2K 论坛';
	@override String get forumsDescription => '寻找帮助，给予反馈，讨论想法…';
	@override String get chat => 'Ham2K 聊天';
	@override String get chatDescription => '我们的在线社区的 Discord 服务器';
	@override String get youtube => 'Ham2K YouTube';
	@override String get youtubeDescription => '视频和直播';
	@override String get instagram => 'Ham2K Instagram';
	@override String get instagramDescription => '因为照片永远不嫌多…';
	@override String get bluesky => 'Ham2K BlueSky';
	@override String get blueskyDescription => '关注我们以获取新闻和更新';
	@override String get contact => '联系我们';
	@override String get contactDescription => 'help@ham2k.com——但请先尝试使用论坛或聊天！';
}

// Path: settings.exports
class _Translations$settings$exports$zh extends Translations$settings$exports$en {
	_Translations$settings$exports$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '导出与导入';
	@override String get fileOptions => '文件导出选项';
	@override String get services => '服务';
	@override String serviceAccount({required Object account, required Object identity}) => '${account}：${identity}';
}

// Path: settings.assistants
class _Translations$settings$assistants$zh extends Translations$settings$assistants$en {
	_Translations$settings$assistants$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '助手';
	@override String get on => '当前在有操作打开时进行观察';
	@override String get off => '已关闭';
	@override String get connectedApps => '已连接的应用';
	@override String get connectedAppsHint => '此电脑上的智能体应用（如 Claude 或 Gemini）可以在您批准后，通过 halo-mcp 命令连接到 Ham2K Power Logger。';
	@override String get setupCommand => 'halo-mcp 命令';
	@override String get setupClaudeCode => '添加到 Claude Code';
	@override String get setupOtherApps => '添加到其他智能体应用';
	@override String get setupOtherAppsDescription => '复制 Claude Desktop、Cursor、Gemini CLI 等读取的 mcpServers 条目';
	@override String get setupCopied => '已复制到剪贴板';
	@override String get setupNoCommand => '此 Ham2K Power Logger 构建不包含 halo-mcp 命令。';
	@override String get setupMoveApp => 'Ham2K Power Logger 正从临时位置运行。请将它移到“应用程序”文件夹并从那里打开，再设置智能体应用。';
	@override String connectedAppsPortInUse({required Object port}) => '端口 ${port} 被其他程序占用，或被系统保留，因此智能体应用无法连接。';
	@override String connectedAppsCannotListen({required Object port}) => 'Ham2K Power Logger 无法监听端口 ${port}，因此智能体应用无法连接。它会继续尝试。';
	@override String get appWatch => '仅观察';
	@override String get appChange => '观察并进行更改';
	@override String get appRemove => '移除';
	@override String appConnected({required Object access}) => '${access} · 当前已连接';
	@override String appLauncher({required Object name, required Object launcher}) => '${name}，由 ${launcher} 启动';
}

// Path: settings.agentLink
class _Translations$settings$agentLink$zh extends Translations$settings$agentLink$en {
	_Translations$settings$agentLink$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String title({required Object name}) => '允许 ${name}？';
	@override String body({required Object name}) => '${name} 请求使用 Ham2K Power Logger。';
	@override String bodyLauncher({required Object launcher, required Object name}) => '由 ${launcher} 启动的 ${name} 请求使用 Ham2K Power Logger。';
	@override String get watch => '观察';
	@override String get watchDetail => '读取您的操作及其中的 QSO、Spot、电台和您的器材，观察您在记录时所做的事，并显示消息。';
	@override String get change => '进行更改';
	@override String get changeDetail => '填写 QSO、标记 Spot、控制电台和器材，以及更改设置和布局。';
	@override String stoppedWaiting({required Object name}) => '${name} 已停止等待。如果您允许，它下次连接时即可接入。';
	@override String get warning => '只允许您自己启动的应用。名称是应用自报的，您可以在 设置 > 已连接的应用 中更改或移除它可以做的事。';
	@override String get deny => '不允许';
	@override String get allow => '允许';
}

// Path: settings.extensionSections
class _Translations$settings$extensionSections$zh extends Translations$settings$extensionSections$en {
	_Translations$settings$extensionSections$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get activities => '活动';
	@override String get hunting => '猎取';
	@override String get contests => '竞赛';
	@override String get lookups => '查询';
	@override String get dashboard => '仪表盘';
}

// Path: settings.map
class _Translations$settings$map$zh extends Translations$settings$map$en {
	_Translations$settings$map$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '地图';
	@override late final _Translations$settings$map$style$zh style = _Translations$settings$map$style$zh._(_root);
	@override late final _Translations$settings$map$showCallsigns$zh showCallsigns = _Translations$settings$map$showCallsigns$zh._(_root);
	@override late final _Translations$settings$map$showGrayline$zh showGrayline = _Translations$settings$map$showGrayline$zh._(_root);
	@override late final _Translations$settings$map$movement$zh movement = _Translations$settings$map$movement$zh._(_root);
	@override late final _Translations$settings$map$framing$zh framing = _Translations$settings$map$framing$zh._(_root);
	@override late final _Translations$settings$map$styleOpts$zh styleOpts = _Translations$settings$map$styleOpts$zh._(_root);
}

// Path: settings.integrations
class _Translations$settings$integrations$zh extends Translations$settings$integrations$en {
	_Translations$settings$integrations$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '集成';
}

// Path: settings.linkSenders
class _Translations$settings$linkSenders$zh extends Translations$settings$linkSenders$en {
	_Translations$settings$linkSenders$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '来自其他应用的链接';
	@override String get unknownSender => '任何其他应用';
	@override String get allowed => '已允许';
	@override String get denied => '已拒绝';
	@override String get remove => '移除';
}

// Path: settings.privacy
class _Translations$settings$privacy$zh extends Translations$settings$privacy$en {
	_Translations$settings$privacy$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '隐私';
	@override late final _Translations$settings$privacy$shareAppData$zh shareAppData = _Translations$settings$privacy$shareAppData$zh._(_root);
	@override late final _Translations$settings$privacy$shareOpData$zh shareOpData = _Translations$settings$privacy$shareOpData$zh._(_root);
	@override String get privacyPolicy => '隐私政策';
	@override String get termsOfService => '服务条款';
}

// Path: settings.sync
class _Translations$settings$sync$zh extends Translations$settings$sync$en {
	_Translations$settings$sync$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '云同步';
	@override String get moreSettings => '更多同步设置';
	@override String get enable => '启用同步';
	@override String get deviceKey => '设备密钥';
}

// Path: settings.peers
class _Translations$settings$peers$zh extends Translations$settings$peers$en {
	_Translations$settings$peers$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '其他设备';
	@override String get enable => '连接到其他设备';
	@override String get enableDescription => '允许通过本地网络与其他设备共享操作、日志、CAT 和 GPS';
	@override String get bleEnable => '通过蓝牙连接';
	@override String get bleDescription => '即使没有本地网络，也可使用低功耗蓝牙连接';
	@override String get thisDevice => '此设备';
	@override String get deviceName => '名称';
	@override String get deviceNameHint => '其他设备看到的此设备名称';
	@override String get pairedDevices => '已链接的设备';
	@override String get noPairedDevices => '尚未链接任何设备。在此网络中的另一台设备上开启此项，即可链接。';
	@override String deviceListProblem({required Object error}) => '无法读取您已链接的设备：${error}';
	@override String get nearby => '附近';
	@override String get connected => '已连接';
	@override String get viaBluetooth => '通过蓝牙';
	@override String get connecting => '正在连接…';
	@override String get syncing => '正在同步…';
	@override String get waitingForThem => '等待另一台设备';
	@override String get notConnected => '未连接';
	@override String get wantsToPair => '想要共享此操作';
	@override String get allow => '允许';
	@override String get link => '链接';
	@override String get reject => '拒绝';
	@override String get forget => '忘记';
	@override String forgetTitle({required Object name}) => '忘记 ${name}？';
	@override String get forgetBody => '它将停止与此设备同步。您以后可以再次允许，已记录的通联会保留。';
	@override String pairTitle({required Object name}) => '与 ${name} 链接';
	@override String get pairBody => '该设备位于您的本地网络中，想要连接。';
	@override String get pairBodyBle => '该设备就在附近，想要通过低功耗蓝牙连接。';
	@override String get pairIdLabel => '设备 ID';
	@override String get pairWarning => '只与您认识的设备链接。此网络上的任何设备都可以发送请求。';
	@override String get pairWarningBle => '只与您认识的设备链接。附近的任何设备都可以发送请求。';
	@override String problem({required Object error}) => '无法访问本地网络：${error}';
	@override String bleProblem({required Object error}) => '蓝牙：${error}';
	@override String statusConnected({required Object device}) => '已连接到 ${device}';
	@override String statusLost({required Object device}) => '与 ${device} 的连接已中断';
	@override String statusLeft({required Object device}) => '${device} 已退出';
	@override String contactsSkipped({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '来自 ${device} 的 ${formatted} 次通联无法保存到此处。已跳过它们，以便日志的其余部分能够同步。',
	);
	@override String statusPerma({required Object connected, required Object linked}) => '其他设备：已连接 ${connected} / ${linked}';
	@override String get screenEnable => '共享屏幕和窗口';
	@override String get screenDescription => '允许其他设备显示此电脑的屏幕或窗口';
	@override String get screenSources => '屏幕和窗口';
	@override String get screenRefresh => '刷新列表';
	@override String get screenUnsupportedPlatform => '此设备无法共享屏幕。macOS 可以；所有设备都能显示其他设备共享的屏幕。';
	@override String get screenUnsupportedVersion => '共享屏幕需要 macOS 12.3 或更高版本。此设备仍可显示其他设备共享的屏幕。';
	@override String get screenNeedsPermission => 'macOS 需要您授予屏幕录制权限，此应用才能共享屏幕。';
	@override String get screenGrantPermission => '请求权限';
	@override String get screenRelaunchAfterGranting => '请在 系统设置 的 隐私与安全性 → 屏幕录制 中允许，然后退出并重新打开此应用——macOS 只在应用下次启动时才告知它这项更改。';
	@override String screenProblem({required Object error}) => '屏幕共享：${error}';
	@override String get screenChooseTitle => '选择要共享的内容';
	@override String get screenChooseButton => '选择要共享的内容…';
	@override String get screenTabScreens => '屏幕';
	@override String get screenTabApps => '应用';
	@override String get screenTabWindows => '窗口';
	@override String get screenTabEmpty => '未找到此类内容。';
	@override String get screenSharedSummaryNone => '尚未选择任何内容。';
	@override String get screenThisDevice => '此设备';
	@override String screenSharedTo({required Object devices}) => '显示于 ${devices}';
	@override String get screenSharedToNobody => '未在任何设备上显示';
	@override String screenStopSharing({required Object name}) => '停止共享 ${name}';
}

// Path: settings.supporter
class _Translations$settings$supporter$zh extends Translations$settings$supporter$en {
	_Translations$settings$supporter$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String isSupporter({required Object call}) => '${call} 是 Ham2K 的支持者';
	@override String couldBeSupporter({required Object call}) => '${call} 可能是 Ham2K 的支持者';
	@override String get contribute => '赞助';
	@override String badge({required Object year}) => '${year} 年度支持者徽章';
}

// Path: settings.syncPanel
class _Translations$settings$syncPanel$zh extends Translations$settings$syncPanel$en {
	_Translations$settings$syncPanel$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get subscription => '订阅';
	@override String get subscribe => '订阅';
	@override String get subscribeDescription => '免费方案以有限的速度在两台设备之间同步您最近 7 天的数据。订阅后，您的所有操作都会在您的所有设备之间全速同步。';
	@override String get subscribed => '已订阅';
	@override String get subscribedDescription => '感谢您的订阅！所有数据都会在您的所有设备之间全速同步。点击管理。';
	@override String get purchasePending => '请在浏览器中完成购买。完成后会显示在这里。';
	@override String subscriptionRefused({required Object error}) => '同步服务器未接受此订阅：${error}';
	@override String get purchaseUnavailable => '购买会记入您的同步账户，但目前无法连接到该账户。请在联网后重试。';
	@override String get manageUnavailable => '目前无法打开您的订阅管理页面。在手机上购买的订阅需在该手机的应用商店中管理。';
	@override String get configuration => '同步配置';
	@override String get enableTitle => '与 Ham2K Log Filer 同步';
	@override String get enabledDescription => '当前在各设备间备份和同步您的日志';
	@override String get disabledDescription => '已关闭——仅保存在此设备上';
	@override String get syncing => '正在同步';
	@override String get account => '账户';
	@override String get refresh => '刷新';
	@override String get switchAccounts => '切换账户';
	@override String get switchAccountsDescription => '通过二维码或电子邮件将此设备链接到另一个账户';
	@override String get connectionRequests => '连接请求';
	@override String connectionRequestsDescription({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '有 ${n} 台设备正在等待加入此账户',
	);
	@override String get accountEmailTitle => '账户电子邮件';
	@override String accountEmailSent({required Object email}) => '确认邮件已发送到 ${email}。请打开其中的链接完成更改。';
	@override String get resendConfirmation => '重新发送确认邮件';
	@override String resendConfirmationDescription({required Object email}) => '正在等待 ${email} 确认';
	@override String accountEmailResent({required Object email}) => '已再次发送到 ${email}。';
	@override String get deviceLinked => '该设备现已链接到此账户。';
	@override String get checking => '正在检查…';
	@override String get notLinked => '尚未链接';
	@override String linkedAccount({required Object account, required Object id}) => '${account} (#${id})';
	@override String get replaceDialogTitle => '替换本地数据？';
	@override String countOperations({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${n} 个操作',
	);
	@override String countQsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${n} 个 QSO',
	);
	@override String get counts => '已同步数据';
	@override String countsLocal({required Object qsos, required Object operations}) => '此设备：${qsos} · ${operations}';
	@override String countsPending({required Object items}) => '等待上传：${items}';
	@override String countsServer({required Object qsos, required Object operations}) => '服务器：${qsos} · ${operations}';
	@override String get countsLocalChecking => '此设备：正在检查…';
	@override String get countsServerChecking => '服务器：正在检查…';
	@override String get countsServerUnavailable => '服务器：不可用';
	@override String replaceDialogBody({required Object operations, required Object qsos}) => '这将备份并清除此设备上的 ${operations} 和 ${qsos}，然后改为下载该账户的数据。备份保留在此设备的数据库中。';
	@override String get replace => '替换';
	@override String get pendingBannerTitle => '检测到新的 Ham2K Log Filer 账户';
	@override String get pendingBannerBody => '保留此设备上现有的操作和 QSO 并合并到该账户，或用该账户的数据替换它们（无论哪种方式，此设备上都会保留一份备份）。';
	@override String get combine => '合并';
	@override String get authIssueTitle => '同步无法连接';
	@override String get authIssueText => 'Ham2K Log Filer 一直拒绝此设备。请在同步设置中检查您的呼号。';
	@override String stuckTitle({required Object time}) => '日志自 ${time} 起未备份';
	@override String get stuckText => '同步一再失败。您记录的内容会保留在此设备上，直到同步成功。';
	@override String get openSettings => '打开同步设置';
}

// Path: settings.accounts
class _Translations$settings$accounts$zh extends Translations$settings$accounts$en {
	_Translations$settings$accounts$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '账户、服务与数据源';
	@override String get none => '没有使用账户的已启用扩展';
	@override String get notConfigured => '未配置';
	@override String get connected => '已连接';
	@override String get cancelLogin => '取消登录';
	@override String get openInBrowser => '在浏览器中打开';
	@override String loggedInAs({required Object identity}) => '已以 ${identity} 身份登录';
	@override String get pressSaveToKeep => '按“保存”以保持此账户连接。';
	@override String connectedTo({required Object label}) => '已连接到 ${label}';
	@override String get connect => '连接';
	@override String signsInAt({required Object host, required Object extension}) => '在 ${host} 登录，供 ${extension} 使用';
	@override String oauthClientRegisteredTo({required Object owner, required Object extension}) => '此登录已注册给 ${owner}，因此 ${extension} 无法使用';
	@override String oauthAnsweredByAnother({required Object extension}) => '另一个服务响应了 ${extension} 的登录，因此已将其停止';
	@override String get disconnect => '断开连接';
	@override String get connectedAs => '已连接为';
	@override String get test => '测试';
	@override String get chooseFile => '选择文件…';
	@override String get removeFile => '移除';
	@override String get noFileChosen => '未选择文件';
	@override String get fileChosen => '已选择文件';
	@override String fileTooLarge({required Object name, required Object size}) => '${name} 过大：此账户接受的文件最大为 ${size} KB';
	@override String fileTooLargeBytes({required Object name, required Object size}) => '${name} 过大：此账户接受的文件最大为 ${size} 字节';
	@override String fileUnreadable({required Object error}) => '无法读取该文件：${error}';
	@override String fileEmpty({required Object name}) => '${name} 为空';
	@override String get certificatePassword => '此证书文件的密码';
	@override String certificateWrongPassword({required Object name}) => '该密码无法打开 ${name}';
	@override String certificateNoKey({required Object name}) => '${name} 不含私钥，因此无法签名。请连同其密钥重新保存证书';
	@override String certificateNotPkcs12({required Object name}) => '${name} 不是证书文件（.p12）';
	@override String certificateUnsupported({required Object name}) => '${name} 中的证书无法供此应用签名';
	@override String certificateNotOnDevice({required Object name}) => '此设备上没有 ${name} 的密钥。请重新选择该文件，以便在此设备上签名';
	@override String saveFailed({required Object error}) => '保存失败：${error}';
	@override String loginFailed({required Object error}) => '登录失败：${error}';
	@override String get lookupFailed => '账户暂时不可用——请稍后重试';
	@override String get browserLoginTitle => '请在网页浏览器中完成登录';
	@override String get relayLoginWaiting => '正在等待您完成登录——完成后将自动继续。';
	@override String get loginNoResponse => '此设备尚未收到登录的回应。如果您已在浏览器中完成，请取消并重新连接。';
	@override String get relayLoginNotOpened => 'Ham2K Power Logger 无法自动打开您的浏览器。请使用下面的按钮自行打开登录页面。';
	@override String get relayLoginUnavailable => '无法连接完成此登录所需的同步服务器。请检查网络连接后重试。';
	@override String get loginIncompleteResponse => '该登录尝试未正确完成。请重新连接。';
	@override String tokenExchangeFailed({required Object status}) => '登录服务拒绝兑换授权码（HTTP ${status}）';
	@override String tokenExchangeFailedCode({required Object status, required Object code}) => '登录服务拒绝兑换授权码（HTTP ${status}：${code}）';
	@override String get tokenReplyUnreadable => '登录服务的回复中没有令牌';
	@override String get noKeyringTitle => '无法保存账户登录信息';
	@override String get noKeyringText => 'Ham2K Power Logger 无法访问此电脑上的密钥环服务，因此无法存储或读取账户登录信息——在解决此问题之前，连接账户将会失败。请安装并启动 **gnome-keyring**、**KWallet** 或 **KeePassXC**，或解锁您现有的密钥环，然后重新启动。记录、导出和数据文件不受影响；在此期间日志同步保持关闭。';
	@override String get noKeyringInline => '无法保存登录信息：无法访问此电脑的密钥环。请安装并启动 gnome-keyring、KWallet 或 KeePassXC，或解锁您现有的密钥环。';
	@override String get noSecureStorageInline => '无法保存登录信息：无法访问此电脑的安全存储。';
}

// Path: settings.station
class _Translations$settings$station$zh extends Translations$settings$station$en {
	_Translations$settings$station$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '台站配置与 CAT 控制';
	@override String get none => '未配置器材';
	@override String get add => '添加';
	@override String get addTitle => '添加器材';
	@override String get searchHint => '搜索器材';
	@override String get noMatches => '没有匹配的器材';
	@override String get detectedEquipment => '检测到的器材';
	@override String discoveryUnavailable({required Object error}) => '无法监听电台：${error}';
	@override String get edit => '编辑器材';
	@override String get name => '名称';
	@override String get nameDescription => '您给它起的名字——例如“左侧电台”。可选。';
	@override String get transport => '连接';
	@override String get transportOther => '其他…';
	@override String get speExpertNotes => '- **请先关闭 SPE 的 Term 程序**。功放的端口一次只能供一个程序使用，且其 USB 和 RS-232 端口不能同时使用。\n- **“开机”会让功放保持开机**。它会拉高端口的 DTR 线并保持为高，与 SPE 自己的程序一样，而此功放会记住这一点，所以每次连接都会再次将其拉高。DTR 为高期间，功放自身的电源开关无法将其关机。“关机”会拉低 DTR 并关闭功放。退出应用或拔下线缆也可能使其关机。\n- **功放会自行选择波段**，依据电台的 CAT 或波段数据，与不使用此应用时一样。“波段下调”和“波段上调”只是手动步进。';
	@override String get serialTcpNotes => '网络串口桥接器（ser2net、串口设备服务器、socat）将器材的串口转接到 TCP 套接字上，应用通过桥接器与器材通信，就像通过线缆一样。请输入桥接器的地址和端口，而不是器材的。\n\n- **仅限原始模式**。处于 telnet 或 RFC 2217 模式的桥接器会在数据流中加入自己的字节，器材会将其读作乱码。在 ser2net 中，请将该连接的 accepter 设为普通的 `tcp`，不带 `telnet`。\n- **速率由桥接器设定**，且必须与器材自身的速率一致，与使用线缆时相同。请将“高级设置”中的“速率”设为相同的值，使应用按该线路的速度控制发送节奏。器材需要保持的信号线，例如 Kenwood 上的 RTS 或 SPE 功放上的 DTR，也须由桥接器来保持：应用无法控制它。\n- **一次只能有一个客户端**。大多数桥接器每个端口只接受一个连接，并会立即挂断其他连接。此时连接会失败并显示桥接器给出的原因；若桥接器未给出原因，则会提示可能有其他程序占用了该端口，例如台站上的日志程序、WSJT-X 或 rigctld。\n- **应用在连接后会等待半秒**再发送任何内容，以便桥接器打开串口：桥接器会丢弃在此之前到达的数据。';
	@override String get serialTcpBaudRateDescription => '桥接器运行电台串口的速率，即电台的 CAT 速率。实际速率由桥接器自身的设置决定；此处只是告诉应用该线路有多快。';
	@override String get moreBand => '更多';
	@override String get host => '地址';
	@override String get hostDescription => '电台在您网络上的主机名或 IP 地址。';
	@override String get port => '端口';
	@override String get hostRequired => '必须填写地址';
	@override String get portInvalid => '端口必须在 1 到 65535 之间';
	@override String get listenPort => '监听端口';
	@override String get listenPortDescription => '共享 GPS 的应用所设置的发送目标端口。';
	@override String listeningOn({required Object port}) => '正在监听端口 ${port}';
	@override String get connect => '连接';
	@override String get disconnect => '断开连接';
	@override String get stopConnecting => '停止连接';
	@override String get remove => '移除';
	@override String removeTitle({required Object name}) => '移除 ${name}？';
	@override String get removeMessage => '这只会将其从应用中移除。器材本身的设置保持不变。';
	@override String unknownType({required Object typeKey}) => '无法识别的器材类型“${typeKey}”';
	@override String get report => '报告';
	@override String get reportTitle => '报告此电台';
	@override String get reportIntro => '告诉我们这台电台的真实型号以及使用情况。您的报告会成为 Ham2K 团队阅读的一张卡片，您写下的调通经验也可能帮到下一位使用同款电台的操作员。';
	@override String get reportManufacturer => '制造商';
	@override String get reportManufacturerDescription => '生产厂家——Icom、Yaesu、Kenwood、Elecraft…';
	@override String get reportManufacturerRequired => '必须填写制造商';
	@override String get reportModel => '型号';
	@override String get reportModelDescription => '电台自身所示的型号——“IC-7300”、“FT-991A”。';
	@override String get reportModelRequired => '必须填写型号';
	@override String get reportOutcome => '使用情况如何？';
	@override String get reportOutcomeWorks => '工作良好';
	@override String get reportOutcomeIssues => '能工作，但有问题';
	@override String get reportOutcomeFails => '完全无法工作';
	@override String get reportOutcomeRequired => '请告诉我们使用情况';
	@override String get reportComments => '评论';
	@override String get reportCommentsPlaceholder => '哪些可行、哪些不行，以及任何出乎意料的情况。';
	@override String get reportHints => '故障排除提示';
	@override String get reportHintsPlaceholder => '想为其他用户提供一些故障排除提示吗？';
	@override String get reportSend => '发送报告';
	@override String get reportSending => '正在发送您的报告…';
	@override String reportSent({required Object ref}) => '谢谢——您的报告已登记为 ${ref}。';
	@override String get reportSentNoRef => '谢谢——您的报告已发送。';
	@override String reportFailed({required Object error}) => '报告未发送：${error}';
	@override String get troubleshootingNotes => '故障排除说明';
	@override String get mainVfo => '主 VFO';
	@override String get serialPort => '串口';
	@override String get serialPortDescription => '电台 CAT 接口所在的端口。';
	@override String get serialPortRequired => '请选择串口';
	@override String serialPortOrdinal({required Object n, required Object total}) => '端口 ${n} / ${total}';
	@override String get serialPortSuggested => '推荐';
	@override String get serialPortJustNow => '最近连接';
	@override String get serialPortNoDriver => '无驱动';
	@override String get serialDeviceRequest => '添加 USB 设备…';
	@override String get bleDevice => '低功耗蓝牙设备';
	@override String get bleDeviceDescription => '您的电台所连接的串口桥接器，例如处于模式 4 的 LiNK500MP 或 BLE 串口适配器。';
	@override String get bleScan => '扫描低功耗蓝牙设备…';
	@override String get bleScanNoneFound => '未找到低功耗蓝牙设备。请检查桥接器已开机、就在附近，并处于低功耗蓝牙模式（LiNK500MP 上为模式 4）。';
	@override String bleScanFailed({required Object reason}) => '无法运行低功耗蓝牙扫描：${reason}';
	@override String get bleOff => '蓝牙已关闭。';
	@override String get bleDenied => '未授予蓝牙权限。请在系统设置中允许，然后重试。';
	@override String get bleUnsupported => '此设备没有低功耗蓝牙。';
	@override String get bleStarting => '蓝牙仍在启动中。请稍后重试。';
	@override String get bleConnectFailed => '无法连接低功耗蓝牙设备。请检查它已开机、就在附近，且未连接到其他应用。';
	@override String bleNoSerialService({required Object services}) => '此低功耗蓝牙设备没有本应用能识别的串口服务。请连同其服务一起报告：${services}';
	@override String get baudRate => '速率（波特）';
	@override String get baudRateDescription => '必须与电台的 CAT 菜单一致。不一致时，电台会返回乱码且不报错。';
	@override String get serialRtsHigh => '保持 RTS 为高';
	@override String get serialRtsHighDescription => '仅适用于响应前等待 RTS 的电台，例如开启了 CAT RTS 的 Yaesu。在 Digirig、SignaLink 和大多数自制线缆上，RTS 就是 PTT，保持为高会导致发射。';
	@override String get serialDtrHigh => '保持 DTR 为高';
	@override String get serialDtrHighDescription => '仅适用于从 DTR 取电的 CAT 接口，例如某些用于 FT-817 的 RS-232 线缆。在许多线缆上 DTR 用于 CW 键控或 PTT，保持为高会导致发射。';
	@override String get serialUsbDriver => 'USB 芯片驱动';
	@override String get serialUsbDriverDescription => '“自动”可识别大多数适配器。只有端口列表显示某个适配器无驱动时，才需要选择芯片——其包装或 USB 设备列表上会注明芯片名称。';
	@override String get serialUsbDriverAuto => '自动';
	@override String get civAddress => '电台 CI-V 地址';
	@override String get civAddressDescription => '十六进制，与电台 CI-V 菜单中显示的一致。IC-705 出厂为 A4。';
	@override String get civAddressInvalid => 'CI-V 地址为两位十六进制数，01 到 FF';
	@override String flexSliceLabel({required Object letter}) => 'Slice ${letter}';
	@override String flexSliceOnThisApp({required Object letter}) => '此应用上的 Slice ${letter}';
	@override String flexSliceOnApp({required Object app, required Object letter}) => '${app} 上的 Slice ${letter}';
	@override String flexSliceOnAppAt({required Object station, required Object app, required Object letter}) => '${station} 的 ${app} 上的 Slice ${letter}';
	@override String flexSliceAt({required Object station, required Object letter}) => '${station} 的 Slice ${letter}';
	@override String get flexNewSlice => '新建 Slice';
	@override String get flexNewSliceRefused => '电台未打开新的 Slice';
	@override String get flexCloseSliceRefused => '电台未关闭该 Slice';
	@override String get flexStationRefused => '电台拒绝将此应用作为台站';
	@override String flexSliceOtherStation({required Object station}) => '未发射：仍在尝试连接控制该 Slice 的 ${station}';
	@override String audioProblemOutput({required Object name}) => '无法在此收听：输出设备 ${name} 未连接';
	@override String get audioProblemOutputOpen => '无法在此收听：音频输出无法打开';
	@override String get audioProblemRoute => '无法在此收听：此应用无法路由其音频';
	@override String audioProblemReceiveCard({required Object name}) => '无法在此收听：声卡 ${name} 未连接';
	@override String get audioProblemReceiveCardOpen => '无法在此收听：其声卡无法打开';
	@override String get audioProblemDaxChannels => '无法在此收听：电台上的所有 DAX 通道都已被占用';
	@override String get audioProblemStream => '无法在此收听：电台拒绝了其音频流';
	@override String get audioProblemStreamUnanswered => '无法在此收听：请求音频时电台没有响应';
	@override String audioProblemMicrophone({required Object name}) => '无法在此讲话：麦克风 ${name} 未连接';
	@override String get audioProblemMicrophoneOpen => '无法在此讲话：麦克风无法打开';
	@override String get audioProblemTalkStream => '无法在此讲话：电台拒绝了麦克风音频流';
	@override String audioProblemTalkCard({required Object name}) => '无法在此讲话：声卡 ${name} 未连接';
	@override String get audioProblemTalkCardOpen => '无法在此讲话：其声卡无法打开';
	@override String get audioProblemTalkCardRefused => '无法发射：电台不接受电脑的音频';
	@override String get audioProblemTalkNotReady => '暂时无法在此讲话：电台尚未接收麦克风音频流';
	@override String get audioProblemIpv4 => '音频无法经过此电脑：请通过 IPv4 地址连接电台';
	@override String get audioProblemEngine => '音频无法经过此电脑：此应用的音频引擎无法启动';
	@override String get flexStationNameComputer => '此电脑的 SmartSDR 名称';
	@override String get flexStationNameDevice => '此设备的 SmartSDR 名称';
	@override String get flexStationNameDescription => 'SmartSDR 和电台的其他台站用此名称列出此应用自己的 Slice。留空时使用此系统本身的名称。';
	@override String get flexCloseSlice => '关闭 Slice';
	@override String get flexSliceInvalid => '请选择电台的某个 Slice，A 到 H';
	@override String flexSliceMissing({required Object letter}) => '此电台未使用 Slice ${letter}——请选择其他 Slice，或在 SmartSDR 中创建';
	@override String get listenToAudio => '收听音频';
	@override String get fullDuplex => '全双工';
	@override String get fullDuplexOn => '电台发射时，其他 Slice 继续接收';
	@override String get fullDuplexOff => '电台发射时，其他 Slice 静音';
	@override String get fullDuplexRefused => '电台未能更改全双工设置';
	@override String get audioMixing => '音频混合';
	@override String get audioVolume => '音量';
	@override String get audioOutput => '输出';
	@override String get audioOutputDefault => '系统默认输出';
	@override String audioDevicesUnlisted({required Object name}) => '${name}（无法列出设备）';
	@override String get audioOnThisComputer => '在此电脑上';
	@override String get audioOnThisDevice => '在此设备上';
	@override String get audioOnTheRadio => '在电台上';
	@override String audioThroughCard({required Object name}) => '通过 ${name}';
	@override String audioMixRadioInSet({required Object set, required Object name}) => '${set}：${name}';
	@override String audioMixRadioChannel({required Object name, required Object channel}) => '${name} ${channel}';
	@override String get audioBalanceLeftShort => '左';
	@override String get audioBalanceRightShort => '右';
	@override String audioBalanceOf({required Object name}) => '${name} 的声道平衡';
	@override String get audioBalanceCentered => '居中';
	@override String audioBalanceLeft({required Object percent}) => '偏左 ${percent}%';
	@override String audioBalanceRight({required Object percent}) => '偏右 ${percent}%';
	@override String audioMute({required Object name}) => '静音 ${name}';
	@override String audioUnmute({required Object name}) => '取消静音 ${name}';
	@override String get audioMixAllMuted => '已静音';
	@override String audioMixMuted({required Object names}) => '已静音：${names}';
	@override String receiveAudioOutputMissing({required Object name}) => '${name}（未连接）';
	@override String get receiveAudioDelay => '接收音频最大缓冲';
	@override String get receiveAudioDelayDescription => '为应对繁忙的网络，音频最多可以落后电台多久。越短越即时，但越容易断续，尤其是通过 Wi-Fi 时。';
	@override String get receiveAudioDelay40 => '短，最多 40 ms（有线网络）';
	@override String get receiveAudioDelay100 => '中，最多 100 ms';
	@override String get receiveAudioDelay250 => '长，最多 250 ms（Wi-Fi）';
	@override String get receiveAudioDelay500 => '最长，最多 500 ms';
	@override String get microphone => '麦克风';
	@override String get microphoneDefault => '系统默认输入';
	@override String get channelNotInUse => '未使用';
	@override String get channelHeldByUnknown => '被其他程序占用';
	@override String get flexNoSlices => '此电台未报告任何 Slice——请检查 SmartSDR 是否正在运行，以及此客户端是否可以订阅';
	@override String get spectrumUnsupported => '此电台不通过 CAT 发送频谱';
	@override String get spectrumRequiresBaud => '需要 CAT 速率为 115200 bps';
	@override String get spectrumNoRadio => '未连接电台';
	@override String get spectrumWaiting => '正在等待电台的频谱…';
	@override String get spectrumUnavailable => '频谱显示不可用';
	@override String get spectrumScopeUnavailable => '此 SDR 不可用';
	@override String spectrumScopeFollows({required Object radio}) => '此 SDR 正在跟随 ${radio}';
	@override String get spectrumFlexNoSlice => 'Flex 没有空闲的 Slice 来显示此电台的波段';
	@override String get spectrumFlexNotConnected => 'Flex 未连接';
	@override String get spectrumFlexRefused => 'Flex 未能打开 Slice 来显示此电台的波段';
	@override String get spectrumFlexSliceDisconnected => 'Flex 上的某个 Slice 已断开连接';
	@override String get spectrumFlexOwnSlice => '此电台是 Flex 自己的 Slice 之一，有自己的频谱显示';
	@override String get spectrumNoDaxChannel => '此电台的所有 DAX IQ 通道都已被占用';
	@override String get spectrumNoPanadapter => '此 Slice 在电台上没有全景频谱';
	@override String spectrumStreamRefused({required Object code}) => '电台拒绝了 DAX IQ 流（错误 ${code}）';
	@override String get spectrumNoUdp => '电台的频谱数据无法到达此设备';
	@override String get spectrumTciNoIq => 'TCI 服务器没有发来 IQ 数据。Thetis 从 2.10.3.13 版起才会发送。';
	@override String get spectrumK4Unavailable => '无法接收 K4 的 LAN 频谱。正在重试…';
	@override String get spectrumK4RemoteUnavailable => '无法接收 K4 的远程频谱';
	@override String get spectrumScopeRefused => '电台拒绝了频谱显示命令';
	@override String get spectrumOutOfRange => '电台的频谱显示设置超出了其可显示的范围';
	@override String get spectrumBandUnsupported => '电台无法在此波段显示频谱';
	@override String spectrumCropped({required Object why}) => '从更宽的扫描中裁剪而来。${why}';
	@override String spectrumCroppedCap({required Object max}) => '此电台已有 ${max} 个较窄的扫描在运行';
	@override String get spectrumNoSweepToSpare => '电台没有多余的扫描可用';
	@override String get spectrumSweepFailed => '此较窄的扫描已停止工作';
	@override String get civScopeAdjust => '自动调整频谱显示';
	@override String get civScopeAdjustApp => '由此应用调整频谱显示';
	@override String get civScopeAdjustRadio => '按原样使用电台的频谱显示设置';
	@override String get spectrumSdrNoRadio => '正在等待所链接电台的频率…';
	@override String get spectrumSdrNotConnected => 'SDR 未连接';
	@override String get spectrumSdrNoIf => '请在此 SDR 的设置中设置电台的中频频率';
	@override String get spectrumSdrUnreachable => 'SDR 无法调谐到电台所在的频率，或其他程序已将其调谐到别处';
	@override String get spectrumSdrServerClosed => '与 SDR 服务器的连接已断开。服务器可能正忙、未连接接收机，或无法访问';
	@override String get sdrTuning => '天线输入';
	@override String get sdrTuningDescription => '接收机的信号来源。接在自己的天线上时，它会自行调谐以跟随电台；接在电台的中频输出上时，它停留在中频上。';
	@override String get sdrTuningIndependent => '自己的天线';
	@override String get sdrTuningIfTap => '电台的中频输出';
	@override String get sdrIfHz => '中频频率（Hz）';
	@override String get sdrIfHzDescription => '仅用于中频输出：电台调谐频率在其中频上对应的频率，例如 FT-817 上为 68330000。';
	@override String get sdrIfInverted => '中频反转';
	@override String get sdrGainDb => '增益（dB）';
	@override String get sdrGainDbDescription => '留空则使用接收机的自动增益。';
	@override String get sdrOffsetHz => '频率偏移（Hz）';
	@override String get sdrOffsetHzDescription => '加到发送给接收机的每个频率上，用于上变频器：Ham It Up 为 125000000。';
	@override String get sdrPpm => '频率校正（ppm）';
	@override String get rtlDirectSampling => '直接采样';
	@override String get rtlDirectSamplingDescription => '用于没有上变频器的 RTL-SDR V3 接收 HF。RTL-SDR V4 不需要它即可接收 HF。';
	@override String get rtlDirectSamplingOff => '关闭';
	@override String get rtlDirectSamplingI => 'I 支路';
	@override String get rtlDirectSamplingQ => 'Q 支路';
	@override String get rtlTcpNotAServer => '这不是 rtl_tcp 服务器';
	@override String get rtlTcpNotes => '此项连接到您**自己运行的 rtl_tcp 服务器**，它运行在插着接收棒的电脑上。\n\n- **启动时**使用 `rtl_tcp -a 0.0.0.0`，以便其他电脑能访问；在同一台电脑上，只用 `rtl_tcp` 即可。\n- **端口**为 1234，除非启动时用 `-p` 另行指定。\n- **一次只能一个程序：**rtl_tcp 只服务一个客户端。此应用只在显示频谱时连接，频谱显示关闭几秒后即断开。\n- **在 Android 上**，*SDR driver* 应用会在手机上运行同样的服务器。';
	@override String get rspTcpNotes => '此项连接到您**自己运行的 rsp_tcp 服务器**，它运行在插着 RSP 并装有 SDRplay API 的电脑上。\n\n- **启动时**使用 `rsp_tcp -a 0.0.0.0`。\n- **端口**为 1234，除非启动时用 `-p` 另行指定。\n- **一次只能一个程序：**该服务器只接受一个客户端。此应用只在显示频谱时连接。';
	@override String get spyServerNoDevice => 'SpyServer 未连接接收机';
	@override String get spyServerNotAServer => '这不是 SpyServer，或不是此应用能通信的版本';
	@override String get spyServerGarbled => '无法读取 SpyServer 的数据流';
	@override String get spyServerNoSpectrum => 'SpyServer 未发送频谱';
	@override String get spyServerGain => '增益档位';
	@override String get spyServerGainDescription => '从 0 到接收机的最高档位。留空则保留服务器自身的增益。只有第一个连接到服务器的程序才能更改它。';
	@override String get sdrUsbSerial => '序列号';
	@override String get sdrUsbSerialDescription => '插有多台接收机时，指定使用哪一台。留空则使用找到的第一台。';
	@override String get sdrUsbGain => '增益档位';
	@override String get sdrUsbGainDescription => '从 0 到 21。留空则使用接收机的自动增益。';
	@override String sdrUsbOpenFailed({required Object why}) => '无法打开接收机：${why}';
	@override String get sdrUsbUnavailable => '此应用的这一构建无法使用 USB 接收机';
	@override String get sdrUsbSdrplayMissing => '未安装 SDRplay 的 API。请为此电脑安装 SDRplay 的软件，然后重试';
	@override String get sdrUsbSdrplayOnMac => '在 Mac 上，SDRplay 接收机通过 rsp_tcp 连接：请将其作为网络上的 SDRplay 添加';
	@override String get sdrUsbLost => '接收机已停止。它还插着吗？';
	@override String get sdrUsbNotes => '此项通过此电脑的 USB 直接打开接收机，无需运行其他软件。\n\n- **一次只能由一个程序使用。** 请先关闭 SDR#、SDR++ 或 SpyServer。\n- **在 Windows 上**，如果找不到接收机，则需要为它安装 WinUSB 驱动：可用 Zadig，或 SDR# 附带的驱动安装程序安装。\n- **在 Linux 上**，接收机需要一条 udev 规则才能在非 root 下打开，例如在 `/etc/udev/rules.d/52-airspy.rules` 中：\n  `SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"` 用于 Airspy R2 或 Mini，`ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"` 用于 Airspy HF+。然后拔下接收机再重新插入。';
	@override String get sdrUsbSdrplayNotes => '此项通过 **SDRplay 的 API** 打开 SDRplay 接收机，该 API 随 SDRplay 自家的 Windows 和 Linux 软件提供：请先安装该软件。\n\n- **一次只能由一个程序使用。** 请先关闭 SDRuno、SDRconnect 或 SDR++。\n- **在 Mac 上**，请改用 `rsp_tcp` 连接接收机，并将其作为网络上的 SDRplay 添加。\n- RSPduo 作为一台接收机使用，使用其第一个调谐器。';
	@override String get spyServerNotes => '此项连接到 **Airspy 的 SpyServer**，它运行在插着接收机的电脑上，也可以是公共服务器。\n\n- **端口**为 5555，除非服务器的 `spyserver.config` 另有设置。\n- **频谱由服务器计算**，每秒只发送几十 KB 数据，因此也能通过互联网使用。\n- **只有第一个连接的程序才能重新调谐接收机。** 有其他程序已连接时，显示的只是接收机当前所调的频率。\n- **如果一连接就立即断开，**说明服务器已满或未连接接收机。';
	@override String get n3fjpNoRig => 'N3FJP 未设置电台接口，因此这里跟随的是在 N3FJP 中输入的内容，而不是电台';
	@override String get winkeyerKeyPort => '键控输出';
	@override String get winkeyerKeyPortDescription => '您的电台插在键控器两个输出插孔中的哪一个。';
	@override String winkeyerKeyPortLabel({required Object n}) => '端口 ${n}';
	@override String get winkeyerPtt => '使用键控器的 PTT';
	@override String get winkeyerPttDescription => '在同一插孔上键控 PTT 线，用于需要它的功放或电台。如电台通过其电键插孔键控，请保持关闭。';
	@override String get winkeyerNoAnswer => '此端口上没有 WinKeyer 响应';
	@override String get winkeyerStoppedAnswering => 'WinKeyer 在发送时停止响应；该消息已丢弃';
	@override String get icomControlPort => '控制端口（UDP）';
	@override String get icomControlPortDescription => '电台的 Control Port (UDP)——除非在其网络设置中更改或转发到其他端口，否则为 50001。';
	@override String get icomSerialPort => '串口（UDP）';
	@override String get icomSerialPortDescription => '电台的 Serial Port (UDP)——除非在其网络设置中更改或转发到其他端口，否则为 50002。';
	@override String get icomPortsDiffer => '控制端口和串口必须不同';
	@override String get radioUser => '电台用户名';
	@override String get radioPass => '电台密码';
	@override String get radioLoginDescription => '电台的 Network → Remote 登录信息，不是您的 WiFi 密码。';
	@override String get radioUserRequired => '必须填写电台的远程控制用户名';
	@override String get connectFailedBridgeClosed => '桥接器立即断开了连接。台站上的其他程序可能占用了电台的端口：日志程序、WSJT-X 或 rigctld。';
	@override String connectFailedBridgeSaid({required Object said}) => '桥接器立即断开了连接，并提示“${said}”。';
	@override String get connectFailedBusy => '设备正在使用中';
	@override String get connectFailedDenied => '访问被拒绝';
	@override String get connectFailedDevice => '未找到设备';
	@override String get connectFailedUnsupported => '没有驱动能识别此 USB 适配器的芯片。如果您知道是哪种芯片，请在高级设置的 USB 芯片驱动中选择。';
	@override String get connectFailedLines => '无法按设置保持 RTS/DTR，因此已关闭端口。可能有其他程序开启了硬件握手——请拔下线缆后重新插入。';
	@override String get connectFailedNetwork => '无法通过网络找到电台。请检查其地址，并确认它已开机且可访问。';
	@override String connectFailedListenPort({required Object port}) => '此设备上的端口 ${port} 已被占用。请关闭其他监听该端口的程序，或更改端口。';
	@override String connectFailedListen({required Object port}) => '无法监听端口 ${port}。请选择 1024 到 65535 之间的端口。';
	@override String connectFailedListenDetail({required Object port, required Object detail}) => '无法监听端口 ${port}：${detail}';
	@override String get gpsdNoDevice => 'gpsd 没有 GPS 接收机';
	@override String gpsdSaid({required Object message}) => 'gpsd 拒绝：${message}';
	@override String get gpsWaiting => '正在等待 NMEA 数据';
	@override String connectFailedReplyPort({required Object port}) => '此设备上的端口 ${port} 已被占用，而应答会到达该端口。请关闭其他监听该端口的程序——包括另一个 PstRotator 节点——或更改端口。';
	@override String get connectFailedTimeout => '电台未及时响应。请确认它已开机且可访问。';
	@override late final _Translations$settings$station$models$zh models = _Translations$settings$station$models$zh._(_root);
	@override late final _Translations$settings$station$transports$zh transports = _Translations$settings$station$transports$zh._(_root);
	@override String get troubleshootingTitle => '如果电台已连接但不显示频率';
	@override String get ft891Troubleshooting => '电台正在接收命令，但没有响应。几乎总是以下原因之一：\n\n- **在电台上关闭 CAT RTS，或开启“保持 RTS 为高”。** 当 **CAT RTS** 开启时（FT-891 菜单 **05-08**），只要 RTS 为低，电台就保持沉默——它可能在端口打开时应答一次，然后再无回应。选择电台自带的 USB 端口会自动开启高级设置中的 **保持 RTS 为高**。在 Digirig、SignaLink 或大多数自制线缆上，RTS 就是 PTT，保持为高会让您的发射机发射：此时应改为在电台上关闭 CAT RTS。\n- **速率必须与电台的 CAT RATE 一致**（菜单 **05-06**）。不一致时，电台会返回乱码或什么都不返回，而且从不报错。\n- **其他应用可能占用了端口**：WSJT-X、fldigi 和 rigctld 都会保持端口打开。';
	@override String get yaesuBinaryTroubleshootingTitle => '如果电台已连接但不显示频率';
	@override String get yaesuBinaryTroubleshooting => '此电台使用 Yaesu 较早的五字节 CAT 协议，只要有任何问题就完全不响应。几乎总是以下原因之一：\n\n- **线缆必须转换电平。** 背面的 CAT 插孔既不是 RS-232 也不是 USB；需要 CT-62 或同等适配器。普通音频线或数据线无法用于 CAT。\n- **速率必须与电台的 CAT RATE 菜单一致**（FT-817 上为 **#14**，FT-857 或 FT-897 上为 **#19**）。不一致时，电台什么都不返回，而且从不报错。\n- **绝不要让任何程序拉高此端口的 RTS 或 DTR。** 在这些电台的大多数线缆上，这两条线用于 PTT 和键控。例外是由 DTR 供电的老式接口：对于这种接口，请在高级设置中开启 **保持 DTR 为高**。\n- **其他应用可能占用了端口**：WSJT-X、fldigi 和 rigctld 都会保持端口打开。\n\n此驱动根据 Yaesu 公布的 CAT 表编写，尚未在这些电台上实际运行过。如果它只部分可用，非常值得报告。';
	@override String get tenTecTroubleshootingTitle => '如果电台已连接但不显示频率';
	@override String get tenTecEagleTroubleshooting => '- **背面的 USB-B 端口就是 CAT 连接。** 电台会显示为一个 USB 串口；在 Windows 上需要 Ten-Tec 的 USB to UART 驱动，它在设备管理器中显示为 “USB to UART (COMx)”。\n- **其他应用可能占用了端口**：WSJT-X、fldigi 和 rigctld 都会保持端口打开，Ten-Tec 的固件更新程序也是。\n- **从应用设置滤波器宽度后，BW 旋钮会失去控制**，直到电台关机再开机。这是电台本身的工作方式。\n\n此驱动根据 Ten-Tec 的编程参考指南编写。如果它只部分可用，非常值得报告，并附上电台菜单中的固件版本。';
	@override String get tenTecOrionTroubleshooting => '- **使用直通 DB-9 串口线**连接 SERIAL DATA 端口，不要用交叉（null-modem）线。\n- **此条目保持 RTS 为高**，因为 Orion 使用 RTS 和 CTS 作为握手。在通过 RTS 键控 PTT 的接口（如 Digirig）上，请在高级设置中关闭“保持 RTS 为高”，否则应用一连接电台就会发射。\n- **从应用发送 CW 需要开启电台的内置键控器。** 关闭时，电台会忽略应用发送的内容。\n- **其他应用可能占用了端口**：WSJT-X、fldigi 和 rigctld 都会保持端口打开。\n\n此驱动根据 Ten-Tec 的编程参考指南编写，尚未在 Orion 上实际运行过。如果它只部分可用，非常值得报告，并附上电台菜单中的固件版本。';
	@override String get tenTecNoCw => '此电台的固件不接受来自应用的 CW。Ten-Tec 在 Orion 固件 1.366 中加入了此功能。';
	@override String get tenTecKeyerOff => '电台的内置键控器已关闭，因此会忽略应用发送的 CW。请在电台菜单中开启键控器。';
	@override String get guohetecTroubleshootingTitle => '如果电台已连接但不显示频率';
	@override String get guohetecTroubleshooting => 'Q900 有两种 CAT 协议，此条目使用其原生协议，而不是模仿 FT-817 的协议。请在此选择 **Guohetec Q900**，而不是 FT-817——模仿协议支持的命令更少，而且电台不会说明它正在使用哪一种。\n\n- **USB-C 线就是 CAT 连接**，它同时也连接声卡。在这条线上速率无关紧要；端口会忽略所设置的任何值。\n- **绝不要让任何程序拉高此端口的 RTS 或 DTR。** 在串口线上，这两条线用于 PTT 和键控。\n- **其他应用可能占用了端口**：WSJT-X、fldigi 和 rigctld 都会保持端口打开。\n- **第二代电台的行为与第一代不同。** 长按 Menu，然后选择 About：HW 2.0 即为第二代。\n\n此驱动根据制造商公布的协议编写，尚未在这些电台上实际运行过。如果它只部分可用，非常值得报告。';
	@override String get thetisTroubleshootingTitle => '如果电台无法连接，或已连接但不跟随';
	@override String get thetisTroubleshooting => '此项连接的是 **Thetis**（运行电台的程序），而不是电台本身：ANAN 没有自己的 CAT。\n\n- **Thetis 的 CAT 服务器必须在运行。** 在 Thetis 中，进入 Setup → Serial/Network/Midi CAT → Network，勾选 **Server Running**。它不是 TCI 服务器，那是另一回事。\n- **端口**为 13013，除非您在那里更改过。\n- **从另一台电脑连接时**，Thetis 的服务器必须监听其网络地址而不是 127.0.0.1，且其防火墙必须放行该端口。\n- **额定功率**是满驱动时的输出功率：大多数 ANAN 为 100 W，8000DLE 为 200 W，10E 为 10 W。此应用按它的比例设置功率。\n- **CW 消息通过 Thetis 的 CWX 键控器发出。** 如果某条消息没有发出，请在 Thetis 中打开 CWX 窗口后重试。\n\n此条目根据 Thetis 公布的 CAT 参考编写，尚未在电台上实际运行过。如果它只部分可用，非常值得报告。';
	@override String get tciTroubleshootingTitle => '如果电台无法连接，或已连接但不跟随';
	@override String get thetisTciTroubleshooting => '此项通过 **TCI** 连接到 **Thetis**（运行电台的程序），而不是电台本身：ANAN 没有自己的 CAT。Thetis 的 **TCI 服务器**必须在运行；它在 Thetis 的 Setup 中设置，与其 TCP/IP CAT 服务器分开。频谱显示需要 Thetis 2.10.3.13 或更高版本。';
	@override String get expertSdrTciTroubleshooting => '此项通过 **TCI** 连接到 **ExpertSDR3**（运行电台的程序）。必须在 ExpertSDR3 的设置中开启其 **TCI 服务器**。';
	@override String get tciTroubleshooting => '- **端口**为 50001，除非您在那里更改过。ExpertSDR2 使用的是 40001。\n- **从另一台电脑连接时**，服务器必须监听其网络地址而不是 127.0.0.1，且其防火墙必须放行该端口。\n- **额定功率**是满驱动时的输出功率。此应用按它的比例设置功率。\n\n此条目根据 TCI 规范编写，尚未在电台上实际运行过。如果它只部分可用，非常值得报告。';
	@override String get yaesuTroubleshootingTitle => '如果电台已连接但不显示频率';
	@override String get yaesuTroubleshooting => '电台正在接收命令，但没有响应。几乎总是以下原因之一：\n\n- **电台上的 CAT RTS 必须设为 OFF。** 开启时，电台会等待一条握手线，而此应用将其保持为低。在 Digirig、SignaLink 或大多数自制线缆上，这条线就是 PTT，拉高它会让您的发射机发射。如使用电台自带的 USB 端口，可改为在高级设置中开启 **保持 RTS 为高**。该设置的位置因型号而异（FT-891 上为菜单 **05-08**）。\n- **速率必须与电台的 CAT RATE 菜单一致。** 不一致时，电台会返回乱码或什么都不返回，而且从不报错。\n- **其他应用可能占用了端口**：WSJT-X、fldigi 和 rigctld 都会保持端口打开。\n- **模式遵循 FT-891 的对照表。** 大多数 Yaesu 电台与之相符，但模式编号不同的电台在这些模式上会显示和设置错误的模式。频率不受影响。';
	@override String get ftdx3000Troubleshooting => '**菜单 037 CAT SELECT 必须设为 USB**，才能通过电台的 USB 端口使用 CAT；设为 RS232C 时，CAT 在背面的插孔上。\n\n此条目根据公开的 CAT 文档编写，尚未在 FTDX3000 上实测。如果它只能部分工作，请向我们报告。';
	@override String get yaesuRs232Troubleshooting => '电台正在接收命令，但没有响应。几乎总是以下原因之一：\n\n- **CAT 插孔是 RS-232。** 需要 USB 转串口适配器和直通 DB-9 线缆——交叉（null-modem）线会交换信号线，电台将什么都收不到。\n- **电台上的 CAT RTS 必须设为 OFF。** 开启时，电台会等待一条握手线，而除非在高级设置中开启 **保持 RTS 为高**，此应用会将其保持为低。\n- **速率必须与电台的 CAT RATE 菜单一致。** 不一致时，电台会返回乱码或什么都不返回，而且从不报错。\n- **其他应用可能占用了端口**：WSJT-X、fldigi 和 rigctld 都会保持端口打开。\n\n此条目根据公开的 CAT 文档编写，尚未在这些电台上实测。如果它只能部分工作，请向我们报告。';
	@override String get yaesuUsbTroubleshooting => '电台正在接收命令，但没有响应。几乎总是以下原因之一：\n\n- **使用电台两个 USB 端口中的第一个。** CAT 通常在第一个端口上（Windows 上为 **Enhanced** COM 端口）；第二个（**Standard**）用于 PTT 和键控。只要能区分两者，端口选择器都会指向第一个。\n- **在电台上关闭 CAT RTS，或开启“保持 RTS 为高”。** 当电台的 **CAT RTS** 菜单开启时，只要 RTS 为低，电台就保持沉默——它可能在端口打开时应答一次，然后再无回应。选择电台自带的 USB 端口会自动开启高级设置中的 **保持 RTS 为高**。在 Digirig、SignaLink 或大多数自制线缆上，RTS 就是 PTT，保持为高会让您的发射机发射：此时应改为在电台上关闭 CAT RTS。\n- **速率必须与电台的 CAT RATE 菜单一致。** 不一致时，电台会返回乱码或什么都不返回，而且从不报错。\n- **其他应用可能占用了端口**：WSJT-X、fldigi 和 rigctld 都会保持端口打开。';
	@override String get k4SerialNotes => '连接 K4 背面的 USB-B (PC) 插座。USB-PC1 或 USB-PC2 都可用于 CAT；请选择未使用的端口，并使其与电台上的 Serial USB-PCn: Baud Rate 设置一致。此应用预填为 38400；如有需要请更改。其他应用必须使用另一个端口或以太网。\n\n此连接控制电台及其键控器；不会向此应用发送音频。';
	@override String get k4TcpNotes => '将 K4 的以太网插座连接到您的本地网络。输入其主机名或 IP 地址，以及 CAT 端口 9200。当显示全景频谱或瀑布图时，此应用会使用同一主机上的固定端口 9201；更改 CAT 端口不会改变频谱端口。\n\n频谱显示的是主接收机。其缩放、参考电平调整和速度控制只影响此应用的显示。不支持音频流。';
	@override String get k4PowerTimeout => 'K4 功率未更改，因为电台没有确认其输出范围。请重试。';
	@override String get k4RemoteNotes => '在您的 K4 上启用远程访问，并输入其网络密码。主接收机和副接收机共用一条加密连接，用于电台控制和频谱。默认端口为 9204；远程连接时请输入您转发的端口。\n\n不支持音频播放和麦克风音频传输。';
	@override String get k4ReceiverMain => '主';
	@override String get k4ReceiverSub => '副';
	@override String get k4SubReceiverOff => 'K4 副接收机已关闭';
	@override String get k4RemotePasswordRequired => '请输入 K4 的网络密码以安全连接。';
	@override String get k4RemoteHandshakeFailed => 'K4 无法建立安全连接。请检查其网络密码和远程访问设置。';
	@override String get k4RemoteUnreachable => '无法访问 K4 的安全连接。请检查其地址、端口和远程访问设置。';
	@override String get k4PowerRange => 'K4 功率必须为 0.1–110 W；当变频器毫瓦输出启用时，必须为 0.0001–0.01 W。';
	@override String get k3CwVoxOff => 'CW 的 VOX 已关闭，因此电台只发出侧音。按电台上的 VOX 即可发射。';
	@override String get elecraftTroubleshootingTitle => '如果电台已连接但不显示频率';
	@override String get elecraftTroubleshooting => 'Elecraft 电台使用 Kenwood CAT 协议，KX2 和 KX3 都已用这种方式实测——VFO 双向同步、模式切换和 CW 零差拍均可正常工作。\n\n如果电台没有响应，几乎总是以下原因之一：\n\n- **速率必须一致**：与电台菜单中 **RS232** 下设置的速率相同。这些电台出厂为 38400。不一致时，电台会返回乱码或什么都不返回，而且从不报错。\n- **其他应用可能占用了端口**：WSJT-X、fldigi 和 rigctld 都会保持端口打开。\n\n**如果频率正确但模式错误**，请告诉我们。KX2 和 KX3 条目从电台状态回复中的某个位置读取模式，这个位置是根据我们见过的电台确定的；如果某个固件把它放在别处，只有您的报告才能让我们知道。\n\n目前还没有关于 K3 的任何报告，如果您在使用，请告诉我们结果。K4 有单独的条目。';
	@override String get lab599TroubleshootingTitle => '如果电台已连接但不显示频率';
	@override String get lab599Troubleshooting => 'TX-500 系列使用 Kenwood CAT 协议。频率和模式已通过 LiNK500MP 实测；功率和表头根据 Lab599 的 CAT 资料编写，因此无论结果如何，都请报告。\n\n- **速率必须与电台的 CAT 设置一致**，除非您更改过，否则为 9600。不一致时，电台会返回乱码或什么都不返回，而且从不报错。\n- **在电台上选择 CAT 协议。** TS-2000 涵盖频率、模式和功率。LAB599 还允许此应用将电台切换到 DIG、看到它在 DIG 下发射，并读取其供电电压。\n- **通过 LiNK500MP 时**，按住 VFO 旋钮约三秒，将 CAT 控制交给该接口。\n- **按连接方式设置 LiNK500MP 的模式**：蓝牙为模式 3，低功耗蓝牙为模式 4。在其他模式下，低功耗蓝牙扫描找不到它。\n- **通过蓝牙时**，LiNK500MP 会配对为两个串口，只有一个承载 CAT。如果电台保持沉默，请选择另一个。';
	@override String get lab599TroubleshootingIos => 'TX-500 系列使用 Kenwood CAT 协议。频率和模式已通过 LiNK500MP 实测；功率和表头根据 Lab599 的 CAT 资料编写，因此无论结果如何，都请报告。\n\n- **扫描前先将 LiNK500MP 设为模式 4**，即其低功耗蓝牙模式。在其他模式下，iPhone 或 iPad 找不到它。\n- **将 CAT 控制交给 LiNK500MP**：按住电台的 VFO 旋钮约三秒。\n- **在电台上选择 CAT 协议。** TS-2000 涵盖频率、模式和功率。LAB599 还允许此应用将电台切换到 DIG、看到它在 DIG 下发射，并读取其供电电压。';
	@override String get rgoTroubleshootingTitle => '如果电台已连接但不显示频率';
	@override String get rgoTroubleshooting => 'RGO ONE 通过其 USB 端口使用 Kenwood CAT 协议，需固件 1.11 或更高版本（菜单 37 显示您的固件版本）。频率、模式、发射、功率、S 表和 CW 键控均已在电台上实测。\n\n- **使用 USB 端口。** 它显示为一个串口，以任何速率都能应答：菜单 22 只设置背面 TTL CAT 端口的速率。\n- **不要开启“保持 RTS 为高”和“保持 DTR 为高”**（在高级设置中）。菜单 32 和 33 开启时，电台会由 DTR 键控 CW，并在 RTS 为高时发射。\n- **其他应用可能占用了端口**：WSJT-X、fldigi 和 rigctld 都会保持端口打开。';
	@override String get kenwoodTroubleshootingTitle => '如果电台已连接但不显示频率';
	@override String get kenwoodTroubleshooting => '此驱动已在 Kenwood 的 TS-590SG 和 TS-480、QRP Labs 的 QMX 和 QCX-mini，以及 Elecraft 的 KX2 和 KX3 上验证。其余型号根据公开的 CAT 资料编写，因此无论结果如何，都请报告。\n\n如果电台没有响应，几乎总是以下原因之一：\n\n- **速率必须与电台的 CAT 菜单一致。** 不一致时，电台会返回乱码或什么都不返回，而且从不报错。\n- **其他应用可能占用了端口**：WSJT-X、fldigi 和 rigctld 都会保持端口打开。\n- **某些电台需要先在菜单中启用 CAT**，否则完全不响应。\n- **Kenwood 电台会等待 RTS**：其 CAT 端口将它用作握手信号，因此必须开启“保持 RTS 为高”（在高级设置中）。在它成为默认开启之前建立的连接可能处于关闭状态。在 Digirig 或其他通过 RTS 键控 PTT 的线缆上，请将其关闭，否则电台会发射。\n\n**一些 SDR 前端也使用相同的协议**，因此对它们也值得尝试此条目；Elecraft 电台单独列在 Elecraft 下。如果频率正确但模式错误或缺失，这正是各型号之间唯一不同的部分——应用会根据电台推断模式，失败时再直接查询，因此模式可能只是稍有延迟。';
	@override String get statusConnected => '已连接';
	@override String get statusLost => '已断开连接';
	@override String get notConfigured => '未配置';
	@override String get currentConfiguration => '当前配置';
	@override String so2rRadioName({required Object radio, required Object name}) => '${radio}: ${name}';
	@override String get so2rQueueMessages => '消息排队等候，不打断发送';
	@override String get so2rQueueMessagesDescription => '使用两台电台时，一台的消息会等另一台发送完毕，而不是打断它。';
	@override String get so2rSwitch => 'SO2R 切换器';
	@override String so2rSwitchBuiltIn({required Object radio}) => '内置于 ${radio}';
	@override String get so2rSwitchComputer => '此电脑';
	@override String get so2rSwitchSettings => 'SO2R 切换器设置';
	@override String get so2rStereo => '立体声：电台 A 在左，电台 B 在右';
	@override String get so2rListenWhileTransmitting => '发射时收听另一台电台';
	@override String get noRadioBSelected => '未选择电台 B';
	@override String get radioMode => '电台模式';
	@override String get keyerNotSupported => '当前电台不支持';
	@override String get catControlPreferences => 'CAT 控制偏好设置';
	@override String get chooseTransceiver => '选择电台';
	@override String get configurationSection => '更多详情';
	@override String get noTransceiverSelected => '未选择电台';
	@override String makeMainVfo({required Object name}) => '将 ${name} 用作主 VFO';
	@override String sectionTransceivers({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		zero: '没有电台',
		other: '${count} 台电台',
	);
	@override String sectionAntennas({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${count} 副天线',
	);
	@override String sectionOtherEquipment({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${count} 件其他器材',
	);
	@override String get equipmentInventory => '器材清单';
	@override String get equipmentInUse => '电台控制';
	@override String get noTransceiver => '无';
	@override String get peerRadioNotAvailable => '不可用';
	@override String peerRadioOnDevice({required Object device}) => '位于 ${device}';
	@override String peerRadioElsewhereTitle({required Object radio}) => '${radio} 位于另一台设备上';
	@override String peerRadioElsewhereMessage({required Object device}) => '此电台连接在 ${device} 上。其连接和设置需在该设备上配置。';
	@override String get antennaInUse => '使用中的天线';
	@override String get loggedKey => '使用中的电键';
	@override String get chooseLocationSource => '选择位置来源';
	@override String locationFromThis({required Object name}) => '从 ${name} 获取位置';
	@override late final _Translations$settings$station$systemLocation$zh systemLocation = _Translations$settings$station$systemLocation$zh._(_root);
	@override String get scopeInUse => '频谱来源';
	@override String get scopeRadiosOwn => '电台自带的频谱显示';
	@override String get split => '异频';
	@override String get splitSwap => '交换 A/B';
	@override String get splitCopy => '将 A 复制到 B';
	@override String get splitMode => '模式';
	@override String get splitNormal => '正常';
	@override String get splitNormalDetail => '正常（A 接收，B 发射和调谐）';
	@override String get splitRunning => 'Run';
	@override String get splitRunningDetail => 'Run（A 接收和调谐，B 发射）';
	@override String get secondReceiver => '第二接收机';
	@override String get secondReceiverFollows => '第二接收机跟随';
	@override String get secondReceiverFollowsNothing => '不跟随，独立调谐';
	@override String get secondReceiverFollowsReceive => '接收频率';
	@override String get secondReceiverFollowsTransmit => '发射频率';
	@override String get keyInUse => 'CW 键控';
	@override String get phoneKeying => '电话键控';
	@override String get phoneKeyingNone => '无';
	@override String phoneKeyingRadio({required Object radio}) => '${radio} 中的存储';
	@override String get phoneKeyingComputer => '此电脑上的音频';
	@override String get phoneKeyingComputerWords => '此电脑上的音频和词语';
	@override String get phoneKeyingOff => '电话键控已关闭';
	@override String get computerVoiceSettings => '电脑音频';
	@override String get cwKeyingOptions => 'CW 键控选项';
	@override String get noneSelected => '无';
	@override String get moreSettings => '更多设置';
	@override String get icomCivTroubleshootingTitle => '如果同一台电台出现两个串口';
	@override String get icomCivTroubleshooting => '包括 IC-705 在内的多款 Icom 电台会同时提供**两个** USB 串口（Icom 称为 Port A 和 Port B），默认都设为 CI-V。除此之外，此应用和您的操作系统都无法区分它们：同一个 USB 厂商/产品 ID 只是出现两次，有时在这里会带有 `#2` 后缀。**通常 Port A 才是正确的**——一般是操作系统或浏览器列出的第一个，在此应用能区分两个端口时，会将其标记为建议。如果命令已发出而电台始终没有响应，请改试另一个端口。';
	@override String get civAddressTroubleshootingTitle => '如果电台始终没有响应';
	@override String get civAddressTroubleshooting => '- **CI-V 地址必须与电台菜单一致。** 此条目预填了该型号的出厂地址，但多台电台共用 CI-V 总线时，正是需要更改这个地址的情况。发往错误地址的帧会被静默忽略，看起来就像线缆坏了一样。\n- **速率必须与电台的 CI-V BAUD RATE 一致**（USB 上为 CI-V USB Baud Rate）。请将电台设为与此处显示相同的数值，**不要用 Auto**。设为 Auto 时，包括 IC-7300 在内的一些电台连接后大约一分钟就会停止响应。\n- **其他应用可能占用了端口**：WSJT-X、fldigi 和 rigctld 都会保持端口打开。';
	@override String civAddressFixedSpeedTroubleshooting({required Object speed}) => '- **CI-V 地址必须与电台菜单一致。** 此条目预填了该型号的出厂地址，但多台电台共用 CI-V 总线时，正是需要更改这个地址的情况。发往错误地址的帧会被静默忽略，看起来就像线缆坏了一样。\n${speed}\n- **其他应用可能占用了端口**：WSJT-X、fldigi 和 rigctld 都会保持端口打开。';
	@override String get icomUsbSpeedFollows => '- **没有速率需要设置。** 通过 USB 时，此电台以电脑所用的任何速率通信，而此条目始终使用 115200，即频谱显示所需的速率。';
	@override String get ic7610UsbSpeed => '- **将 CI-V USB Baud Rate 设为 115200**，这是此条目始终使用的速率，因为频谱显示需要它——**不要用 Auto**。设为其他任何速率的电台都不会应答。';
	@override String get civTransceiveTitle => '如果应用跟随电台较慢';
	@override String get civTransceive => '如果应用需要数秒才能显示在电台上所做的频率或模式更改，请开启电台的 **CI-V Transceive** 设置（在大多数现款机型上位于 SET > Connectors > CI-V）。开启后，电台会在每次更改发生时立即报告。关闭时，应用只能在下次查询（每隔几秒）时才看到更改。';
	@override String get ic7300Mk2Note => '\n- **IC-7300 MK2** 出厂地址为 `B6`，而不是此处预填的 `94`——请改选 IC-7300 MK2 条目。';
	@override String get ic705PortNote => '\n- **IC-705** 提供两个 USB 串口，都以电台名称命名。CI-V 在其中的**第一个**上，只要能区分两者，端口选择器都会指向它。';
	@override String get ic7760PortNote => '\n- **IC-7760** 在其提供的两个 USB 串口中的 **Port A** 上使用 CI-V。';
	@override String get x6100PortNote => '\n- **X6100** 在其 **DEV** 端口上使用 CI-V——即它提供的两个串口中的第二个，也是端口选择器指向的那个。';
	@override String get rigctldTroubleshootingTitle => '如果此应用无法连接';
	@override String get rigctldTroubleshooting => '这会连接到**您自行运行的 rigctld 守护进程**，而不是直接连接电台——由 Hamlib 的后端与电台通信，支持数百种型号。\n\n- **守护进程必须已在运行**，例如 `rigctld -m 1035 -r /dev/ttyUSB0`。使用 `rigctl -l` 查找您电台的型号编号。\n- **从另一台电脑连接时**，请使用 `-T 0.0.0.0` 启动：默认情况下，rigctld 只接受来自其所在电脑的连接。\n- **端口**为 4532，除非您用 `-t` 启动守护进程。\n- 连接后如果没有频率，通常意味着守护进程本身无法访问电台。请在守护进程所在的电脑上用 `rigctl -m 2 f` 测试。';
	@override String get flrigTroubleshootingTitle => '如果此应用无法连接';
	@override String get flrigTroubleshooting => '这会连接到**您自行运行的 flrig 程序**，而不是直接连接电台——由 flrig 与电台通信，它支持大多数品牌和型号。\n\n- **flrig 必须已在运行**，并已配置好、连接上电台。\n- **端口**为 12345，除非您在 flrig 的配置中更改过（Config → Setup → Server）。\n- **从另一台电脑连接时**，请确保能访问 flrig 的服务器。它监听所有网络接口，但您的防火墙未必放行。\n- 连接后如果没有频率，通常说明 flrig 本身无法访问电台。请检查 flrig 的显示是否跟随旋钮变化。';
	@override String get hrdTroubleshootingTitle => '如果此应用无法连接';
	@override String get hrdTroubleshooting => '这会连接到**在您电脑上运行的 Ham Radio Deluxe 的 Rig Control**，而不是直接连接电台——由 HRD 与电台通信。\n\n- **Rig Control 必须已在运行**并已连接到电台。\n- **必须启用其 IP 服务器。** Rig Control 只通过它与其他程序通信。\n- **端口**为 7809，除非您在 IP 服务器设置中更改过。\n- **从另一台电脑连接时**，请确保防火墙允许该连接通过。\n\n此条目根据公开的 HRD 协议说明编写，尚未在 HRD 上实际测试。如果它只能部分工作，欢迎向我们报告。';
	@override String get n3fjpTroubleshootingTitle => '如果此应用无法连接';
	@override String get n3fjpTroubleshooting => '这会连接到**在您电脑上运行的 N3FJP 日志程序**，而不是直接连接电台——由 N3FJP 与电台通信。\n\n- **必须开启该程序的 API**：Settings → Application Program Interface，勾选 **TCP API Enabled**。\n- **端口**为 1100，除非您在那里更改过。\n- **N3FJP 必须设置好电台接口**，才能跟随或调谐电台。没有接口时，它只报告在其输入窗口中键入的内容。\n- N3FJP 只报告波段、模式和频率：不报告功率，也不报告发射状态。\n\n此条目根据 N3FJP 公开的 API 编写，尚未在 N3FJP 上实际测试。如果它只能部分工作，欢迎向我们报告。';
	@override String get commanderTroubleshootingTitle => '如果此应用无法连接';
	@override String get commanderTroubleshooting => '这会连接到**在您电脑上运行的 DXLab Commander**，而不是直接连接电台——由 Commander 与电台通信。\n\n- **Commander 必须已在运行**并已连接到电台。\n- **必须开启其网络服务**：即 Commander 配置窗口 Radio 面板中的 **Net Serv** 按钮。\n- **端口**为 52002，即从 Net Serv 的 **Base Port**（默认 52000，除非您更改过）开始的端口段中的第三个端口。\n- **从另一台电脑连接时**，请确保防火墙允许该连接通过。\n\n此条目根据 Commander 公开的 TCP 消息编写，尚未在 Commander 上实际测试。如果它只能部分工作，欢迎向我们报告。';
	@override String get ic705TroubleshootingTitle => '如果电台始终没有响应';
	@override String get ic705Troubleshooting => '电台只有**一个**远程控制会话。登录被忽略时，几乎总是有其他程序在使用它。\n\n- **关闭任何其他客户端。** 连接到同一电台的 wfview 或 RS-BA1 会占用这个会话，在此期间这里的登录会被直接忽略。\n- **检查电台的网络设置。** 必须开启 WLAN，电台必须在同一网络上，并且必须启用其远程控制（Network）功能。\n- **端口必须一致**：与电台的 Control Port 和 Serial Port（UDP）一致，或与转发到它们的端口一致。端口错误时电台毫无回应，和没开机一样。\n- 如果一直卡住，**请将电台的 WLAN 关闭再打开**。这样可以可靠地清除卡在电台上的会话。\n\n**密码错误会被明确拒绝**，而不是毫无回应。如果您看到的是这里而不是“被拒绝”的消息，问题就不在密码。';
	@override String get icomLanTroubleshooting => '电台只有**一个**远程控制会话。登录被忽略时，几乎总是有其他程序在使用它。\n\n- **关闭任何其他客户端。** 连接到同一电台的 wfview、RS-BA1 或 Icom 的 Remote Utility 会占用这个会话，在此期间这里的登录会被直接忽略。\n- **检查电台的网络设置。** 其 LAN 端口必须与此设备连接到同一网络，必须开启其 **Network Control**，并且用户名和密码必须已在电台上设置为网络用户。\n- **端口必须一致**：与电台的 Control Port 和 Serial Port（UDP）一致，或与转发到它们的端口一致。端口错误时电台毫无回应，和没开机一样。\n- **如果能连接但始终没有应答**，这里的 CI-V 地址必须与电台的 CI-V ADDRESS 菜单一致。此条目预填了该型号的出厂地址。\n- 如果一直卡住，**请将电台关机再开机**。';
	@override String get statusStale => '无响应';
	@override String get statusDisconnected => '未连接';
	@override String get statusConnecting => '正在连接…';
	@override String get statusDisconnecting => '正在断开连接…';
	@override String get statusError => '连接失败';
	@override String get currentRadioSettings => '当前电台设置';
	@override String get antennaBands => '波段';
	@override String get antennaType => '天线类型';
	@override String get antennaTypeRequired => '请选择天线类型';
	@override late final _Translations$settings$station$antennaTypes$zh antennaTypes = _Translations$settings$station$antennaTypes$zh._(_root);
	@override String get keyType => '电键类型';
	@override String get keyTypeRequired => '请选择电键类型';
	@override late final _Translations$settings$station$keyTypes$zh keyTypes = _Translations$settings$station$keyTypes$zh._(_root);
	@override String get softwareIntermediaries => '中间软件';
	@override String get otherBrands => '其他品牌';
	@override String get otherEquipment => '其他器材（天线、电键等）';
	@override String get developmentTools => '开发工具';
	@override String get newAntenna => '新天线';
	@override String get newKey => '新电键';
	@override String get newKeyer => 'WinKeyer（K1EL 或兼容型号）';
	@override String get newMidiController => 'MIDI 控制器';
	@override String get newGpsReceiver => 'GPS 接收机（USB、串口或网络）';
	@override String get newGpsd => 'gpsd（GPS 守护进程）';
	@override late final _Translations$settings$station$midi$zh midi = _Translations$settings$station$midi$zh._(_root);
	@override String keyViaRadio({required Object radio}) => '${radio} 中的 CAT 键控器';
	@override String keyOnDevice({required Object device}) => '${device} 上的电键';
	@override String get trackStationInfo => '为每个 QSO 记录台站信息';
	@override String get includeStationInfoInAdif => '包含在 ADIF 导出中';
	@override String get whatToTrack => '记录哪些内容？';
	@override String get trackFieldRig => '电台';
	@override String get trackFieldPower => '功率';
	@override String get watts => '瓦';
	@override String get trackFieldAntenna => '天线';
	@override String get trackFieldKey => 'CW 电键';
	@override String get placeholderConnectDelay => '连接延迟（ms）';
	@override String get placeholderConnectDelayDescription => '模拟握手所需的时间。留空或 0 表示立即连接。';
	@override String get placeholderDropAfter => '多久后断开（秒）';
	@override String get placeholderDropAfterDescription => '自行关闭连接，以测试重连流程。留空或 0 表示从不断开。';
	@override String get placeholderFailConnect => '总是连接失败';
	@override String get placeholderConnectFailure => '此器材被设置为拒绝连接';
	@override String get placeholderFreq => '频率（kHz）';
	@override String get placeholderFreqDescription => '此电台的起始频率。之后此应用把它调谐到哪里，它就报告哪里。';
	@override String get placeholderMode => '模式';
	@override String get placeholderModeDescription => '此电台的起始模式，例如 USB、CW、FT8。';
	@override String get placeholderPower => '功率（瓦）';
	@override String get placeholderPurpose => '用这台电台来记下您正在使用哪台电台，以便记入日志';
	@override String get placeholderReplyDelay => '回复延迟（ms）';
	@override String get placeholderReplyDelayDescription => '此电台报告变化所需的时间。留空或 0 表示立即回复。';
	@override String get cwKeyerField => 'CAT CW 键控器';
	@override String get cwKeyerFieldDescription => '此电台是否通过 CAT 将文本键控为 CW。对于此应用不认识的电台，此项为关闭。';
	@override String get voiceMemories => '语音存储';
	@override String get voiceMemoriesDescription => '电台可通过 CAT 播放的语音存储数量。0 表示没有。';
	@override String get voiceMemoriesInvalid => '整数，0 或更大';
	@override String get provides => '提供';
	@override String get providesScope => '频谱显示';
	@override String get providesKeyer => 'CW 键控器';
	@override String get providesVoice => '语音键控器';
	@override String get providesSwitch => '天线开关';
	@override String get providesRotator => '旋转器';
	@override String get providesAudioMixer => '音频混音器';
	@override String get providesSo2rController => 'SO2R 控制器';
	@override String get providesAntenna => '天线';
	@override String get providesKey => 'CW 电键';
	@override String get yaesuMeterCapture => '捕获表头读数';
	@override String get yaesuBinaryMeterCaptureDescription => '在发射时读取电台的输出功率表和 SWR 过高标志，并将原始值输出到日志。用于建立 Yaesu 未公布的刻度——这些值不会以表头形式显示。';
	@override String get kenwoodMeterCaptureDescription => '在接收时读取电台的 S 表，在发射时读取其功率、SWR、COMP 和 ALC 表头，并将原始值输出到日志。用于建立 Kenwood 未公布的刻度。';
	@override String get yaesuMeterCaptureDescription => '在发射时读取电台的 PO、SWR 和 ALC 表头，并将原始值输出到日志。用于建立 Yaesu 未公布的刻度——这些值不会以表头形式显示。';
	@override String get telemetryInterval => '表头读取间隔（ms）';
	@override String get telemetryIntervalDescription => '电台发射时多久读取一次表头。留空则使用此连接能承受的最快速度，上限 200 ms。';
	@override String telemetryIntervalInvalid({required Object min, required Object max}) => '整数毫秒，${min} 到 ${max}';
	@override String get pollInterval => '空闲轮询间隔（ms）';
	@override String pollIntervalDescription({required Object fallback}) => '在频率和模式都没有变化时，多久向电台查询一次频率和模式。留空则为 ${fallback} ms。';
	@override String pollIntervalInvalid({required Object min, required Object max}) => '整数毫秒，${min} 到 ${max}';
	@override String get ratedPower => '额定功率（W）';
	@override String get ratedPowerDescription => '此电台满驱动时的输出功率。其 SDR 程序按它的比例设置功率。留空则为 100 W。';
	@override String ratedPowerInvalid({required Object max}) => '整数瓦数，1 到 ${max}';
	@override String get advancedSettings => '高级设置';
	@override String get placeholderSwr => 'SWR 读数';
	@override String get placeholderSwrDescription => '此电台在发射时 SWR 表上报告的数值。高于 1.8 时面板会警告。';
	@override String get placeholderSwrInvalid => '数字，1 或更大';
	@override String get keyerNone => '无';
	@override String get cwDialect => 'CW 键控格式';
	@override String get cwDialectDescription => '此电台接受哪种格式的 KY 命令。“无”表示不通过 CAT 进行 CW 键控。';
	@override String get cwDialectKenwood => 'Kenwood（KY，补齐到 24）';
	@override String get cwDialectElecraft => 'Elecraft（KY 文本）';
	@override String get voiceDialect => '语音键控器格式';
	@override String get voiceDialectDescription => '此电台如何通过 CAT 播放语音存储。“无”表示不通过 CAT 播放语音存储。选择了格式但未设数量时，使用该格式的默认数量。';
	@override String get voiceDialectPb => 'Kenwood（PB，TS-590 风格）';
	@override String get voiceDialectK4 => 'Elecraft K4（PB 和 DA）';
	@override String get voiceDialectKx => 'Elecraft KX2/KX3（模拟按键）';
	@override String get voiceDialectK3 => 'Elecraft K3/K3S 配 KDVR3（模拟按键）';
	@override String get placeholderDiagnostic => '模拟';
	@override String get placeholderWholeNumberInvalid => '必须是整数，0 或更大';
	@override String get placeholderFreqInvalid => '必须是以 kHz 为单位且大于零的频率';
	@override String get placeholderModeInvalid => '必须是模式名称，例如 USB、CW、FT8';
	@override String get simulatedSwitchAntennas => '天线';
	@override String get simulatedSwitchRadios => '电台端口';
	@override String simulatedSwitchCountInvalid({required Object min, required Object max}) => '整数，${min} 到 ${max}';
	@override String get switchLayout => '布局';
	@override String get switchLayoutDescription => '您的电台插在开关的哪一侧。';
	@override String get switchLayoutRequired => '请选择开关的接线方式';
	@override String switchCommandRefused({required Object command, required Object code}) => '开关拒绝了“${command}”（错误 ${code}）';
	@override String get switchBusyTransmitting => '该端口正在发射——天线未切换';
	@override String get switchNoAntenna => '无';
	@override String switchLayoutSides({required Object antennas, required Object radios}) => '${antennas} 副天线，${radios} 台电台';
	@override String switchLayoutSidesOneRadio({required Object antennas}) => '${antennas} 副天线，1 台电台';
	@override String switchLayoutSidesOneAntenna({required Object radios}) => '1 副天线，${radios} 台电台';
	@override String get switchCommonPort => '公共端';
	@override String get dcnAddress => '设备地址';
	@override String get dcnAddressDescription => '模块 DIP 开关上设置的地址。同轴继电器模块出厂为 2。';
	@override String get dcnAddressRequired => '必须是 1 到 99 之间的设备地址';
	@override String switchPortLabel({required Object port}) => '端口 ${port}';
	@override String get switchPortAutoHint => '跟随波段数据';
	@override String get switchPortTransmittingHint => '正在发射——现在无法更改';
	@override String get switchCurrentStateHeader => '当前状态';
	@override String get switchCurrentStateDescription => '每个电台端口当前接的是哪副天线。更改立即生效。';
	@override String get switchWiringHeader => '接线';
	@override String get switchWiringDescription => '按您熟悉的叫法为每个天线端口命名，并选择接在上面的是哪副天线。';
	@override String get switchPortNamePlaceholder => '您给它起的名字';
	@override String get switchPortAntenna => '天线';
	@override String get switchPortInhibitedHint => '禁止发射';
	@override String get rotatorAxes => '轴';
	@override String get rotatorAxesDescription => '旋转器是只在方位角上转动，还是也在仰角上转动（G-5500 或类似型号）。';
	@override String get rotatorAxesAzimuth => '仅方位角';
	@override String get rotatorAxesAzimuthElevation => '方位角和仰角';
	@override String get rotatorAzimuthOffset => '方位角偏移';
	@override String get rotatorAzimuthOffsetDescription => '控制器的零点不是正北时，要加到其读数上的度数。转动会相应修正。';
	@override String get rotatorElevationOffset => '仰角偏移';
	@override String get rotatorAzimuthMin => '最小方位角';
	@override String get rotatorAzimuthMax => '最大方位角';
	@override String get rotatorAzimuthMaxDescription => '以控制器自身的度数计。有重叠区的旋转器可超过 360，此时会走较短的一边。';
	@override String get rotatorElevationMin => '最小仰角';
	@override String get rotatorElevationMax => '最大仰角';
	@override String get rotatorElevationMaxDescription => '以控制器自身的度数计。可翻转的旋转器可超过 90。';
	@override String rotatorDegreesInvalid({required Object min, required Object max}) => '整数度数，${min} 到 ${max}';
	@override String get rotatorLimitsInvalid => '下限必须低于上限';
	@override String get rotatorPollInterval => '轮询间隔（ms）';
	@override String rotatorPollIntervalDescription({required Object fallback}) => '多久向旋转器查询一次指向。留空则为 ${fallback} ms。';
	@override String get rotatorAxesRequired => '请选择旋转器转动的轴';
	@override String get rotatorRefused => '控制器拒绝了命令。请检查它是否设为 GS-232 模式。';
	@override String get buddihexStuck => '桅杆在到达上次发送的位置之前就停止了转动。请检查是否有东西阻挡，然后将它从当前位置转动超过 5° 以清除此提示。';
	@override String get buddihexCompassMissing => '旋转器的控制器找不到其罗盘。请检查罗盘到控制器主板的接线。';
	@override String get buddihexCompassNotReady => '旋转器的罗盘尚未就绪。如果此提示一直不消失，请将控制器关机再开机。';
	@override String get buddihexCompassCalibration => '控制器启动时，旋转器的罗盘未通过校准检查。请将控制器关机再开机以重新检查。';
	@override String get buddihexFault => '旋转器的控制器报告其罗盘故障。';
	@override String get buddihexTroubleshooting => 'BuddiHex 旋转器的控制器通过 WiFi 在 UDP 端口 4210 上应答：\n\n- **在它自己的 WiFi 网络上**（即设置完成前它自己建立的网络，名称为 ESP- 加六个字母和数字），其地址为 192.168.4.1。请先让此设备加入该网络。\n- **在您的 WiFi 上**（在控制器网页中填入您的 WiFi 之后），请使用路由器分配给它的地址：路由器的设备列表中，控制器名为 ESP- 加同样的六个字母和数字。\n- **每次开机后都要校准其方向**：将天线指向正北，然后在控制器网页上按 Calibrate North。关机后它会忘记校准，在此之前报告的是罗盘的磁方位。\n- **在 Mac、iPhone 或 iPad 上**，Ham2K Power Logger 需要本地网络权限（设置 → 隐私与安全性 → 本地网络）。';
	@override String rotctldRefused({required Object code}) => 'rotctld 拒绝了该命令（Hamlib 错误 ${code}）。';
	@override String rotctldReadFailed({required Object code}) => 'rotctld 无法读取旋转器的指向（Hamlib 错误 ${code}）。';
	@override String rotctldPastLimits({required Object code}) => 'rotctld 以超出旋转器限位为由拒绝了该方位（Hamlib 错误 ${code}）。请检查启动 rotctld 时设置的限位。';
	@override String rotctldTimedOut({required Object code}) => 'rotctld 没有收到旋转器的应答（Hamlib 错误 ${code}）。请检查旋转器与运行 rotctld 的电脑之间的连接。';
	@override String get rotctldUnreadable => '此端口上有程序应答，但不像 rotctld。请检查主机和端口。';
	@override String get rotctldTroubleshooting => '这会连接到**您自行运行的 rotctld 守护进程**，而不是直接连接旋转器——由 Hamlib 的后端与控制器通信，它支持大多数控制器。\n\n- **守护进程必须已在运行**，例如 GS-232A 用 `rotctld -m 601 -r /dev/ttyUSB0`。用 `rotctl -l` 查找您控制器的型号编号。\n- **从另一台电脑连接时**，请在那台电脑的防火墙中放行 4533 端口。除非以 `-T` 启动，否则 rotctld 监听所有地址。\n- **端口**为 4533，除非您用 `-t` 启动了守护进程。\n- **PstRotator** 也能应答，需将其跟踪程序选为 **Gpredict** 并开启 Tracking。\n- 转动范围以 rotctld 强制执行的限位为准，限位由它自己报告——请在启动时用 `-C min_az=…,max_az=…` 设置。这里的偏移量适用于零点不是正北的控制器。';
	@override String connectionRouted({required Object port, required Object antenna}) => '${port}: ${antenna}';
	@override String connectionDevices({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${count} 台设备',
	);
	@override String gpsFix({required Object grid, required Object satellites}) => '${grid} · ${satellites}';
	@override String get gpsSearching => '正在搜索卫星';
	@override String gpsSearchingWith({required Object satellites}) => '正在搜索 · ${satellites}';
	@override String gpsSatellites({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${count} 颗卫星',
	);
	@override String get everywareUser => '用户名';
	@override String get everywareUserDescription => '仅在服务器要求登录时填写。否则请留空。';
	@override String get everywarePassword => '密码';
	@override String get everywareNeedsLogin => '此服务器要求输入用户名和密码。';
	@override String get everywareLoginRefused => '服务器拒绝了此用户名和密码。';
	@override String get everywareServerOffline => '请先连接其 Everyware 服务器。';
	@override String get everywareRotorUnreachable => '服务器无法访问此旋转器的控制器。';
	@override String get everywareDeviceGone => '服务器上已没有此设备。';
	@override String get everywareNoDirectionOpen => '所有方向都被另一个开关锁定。';
	@override String everywarePositionLocked({required Object position}) => '${position} 被另一个开关锁定。';
	@override String get everywareDevicesHeader => '设备';
	@override String get everywareDevicesDescription => '每个开启的设备都会成为独立的器材，出现在此列表和每个面板中。关闭则将其移除。';
	@override String get everywareDevicesDisconnected => '连接后即可查看此服务器的旋转器和开关。';
	@override String get everywareDevicesLastSeen => '未连接：以下是上次连接时服务器上的设备。';
	@override String get everywareKindRotor => '旋转器';
	@override String get everywareKindSwitch => '开关';
	@override String get everywareKindMap => '定向开关';
	@override String get everywareKindBand => '波段开关';
	@override String get everywareKindBank => '通断开关组，尚不支持';
	@override String get everywareKindStack => '堆叠，尚不支持';
	@override String get everywareFollowHeader => '自动切换';
	@override String get everywareFollowRadio => '跟随';
	@override String get everywareFollowRadioA => '电台 A';
	@override String get everywareFollowRadioB => '电台 B（SO2R）';
	@override String get everywareFollowBand => '跟随电台的波段';
	@override String get everywareFollowBandDescription => '每当主电台的频率变化时，选择覆盖该频率的档位。共享此台站的其他人也会看到它切换。';
	@override String get everywareFollowBearing => '指向正在通联的台站';
	@override String get everywareFollowBearingDescription => '每当呼号字段中的台站变化时，选择最接近该台站的方向。共享此台站的其他人也会看到它切换。';
	@override String get everywareTroubleshooting => '此处连接的是 **GH Everyware 服务器**，即通过网络共享台站 Green Heron 旋转器和开关的程序。\n\n- **端口**为 17220，除非服务器设置在其他端口上。从台站网络外部连接时，路由器必须将该端口转发到服务器所在的电脑。\n- **用户和密码**仅在服务器开启了用户认证时填写。否则两项都留空。\n- **服务器可接受的客户端数量有限**，除非另行设置，否则为四个。满员时，请关闭另一个客户端后重新连接。\n- 连接后，在 **设备** 下勾选您需要的旋转器和开关。每一个都会成为独立的器材，出现在此列表和每个面板中。\n- **其他操作员可能共享此台站。** 在此转动旋转器或切换天线，会为所有人移动它。';
	@override String get pstRotatorTroubleshooting => 'PstRotator 只有在为此设置好之后才会应答，否则不作任何回应：\n\n- 在 PstRotator 的 Setup 菜单中**开启 UDP Control**。\n- **端口要一致**：Communication → UDP Control Port，未更改时为 12000。PstRotator 会在下一个端口（12001）上应答，此设备上的该端口必须空闲。\n- **将 PstRotator 连接到其控制器。** 在此之前，它不会通过 UDP 作任何应答。\n- 在运行 PstRotator 的电脑上，以及负责监听应答的此设备上，**允许它通过防火墙**。\n- **在 Mac、iPhone 或 iPad 上**，Ham2K Power Logger 需要本地网络访问权限（设置 → 隐私与安全性 → 本地网络）。';
	@override String rotatorCurrentStateHeader({required Object position}) => '当前状态：${position}';
	@override String get rotatorDisconnected => '已断开连接';
	@override String rotatorAzimuthReading({required Object degrees}) => '方位角 ${degrees}°';
	@override String rotatorAzimuthReadingShort({required Object degrees}) => '方位 ${degrees}°';
	@override String rotatorElevationReading({required Object degrees}) => '仰角 ${degrees}°';
	@override String rotatorElevationReadingShort({required Object degrees}) => '仰角 ${degrees}°';
	@override String get rotatorNoReading => '正在等待控制器报告其位置…';
	@override String get rotatorNotResponding => '无响应';
	@override String rotatorHeldAtLimit({required Object heading}) => '正在转向 ${heading}，至此旋转器限位允许的最远处';
	@override String get rotatorTargetAzimuth => '转到方位角';
	@override String get rotatorTargetAzimuthShort => '转到方位';
	@override String get rotatorTargetElevation => '转到仰角';
	@override String get rotatorTargetElevationShort => '转到仰角';
	@override String get rotatorAzimuthInvalid => '必须在 0 到 360 之间';
	@override String get rotatorElevationInvalid => '必须在 0 到 180 之间';
	@override String get rotatorTurn => '转动';
	@override String get rotatorStop => '停止';
	@override String get amplifierDisconnected => '已断开连接';
	@override String get amplifierOperate => '工作';
	@override String get amplifierStandby => '待机';
	@override String amplifierAntenna({required Object port}) => '天线 ${port}';
	@override String get amplifierLevelLow => '低';
	@override String get amplifierLevelMid => '中';
	@override String get amplifierLevelHigh => '高';
	@override String amplifierOnAir({required Object watts, required Object swr}) => '${watts} W，SWR ${swr}';
	@override String amplifierTemperature({required Object degrees}) => '${degrees}°';
	@override String get amplifierNoBand => '无波段';
	@override String amplifierAlarmLine({required Object alarm}) => '告警：${alarm}';
	@override String amplifierModelLine({required Object model, required Object reading}) => '${model}: ${reading}';
	@override String get amplifierOff => '已关机或无应答';
	@override String get amplifierWaiting => '正在等待功放报告…';
	@override String get amplifierHeldOn => '由此电脑保持开机。在此期间，功放自身的电源开关无法将其关闭：请使用“关机”。';
	@override String get amplifierKeyOperate => '工作';
	@override String get amplifierKeyStandby => '待机';
	@override String get amplifierKeyTune => '调谐';
	@override String get amplifierKeyAntenna => '天线';
	@override String get amplifierKeyInput => '输入';
	@override String get amplifierKeyLevel => '功率等级';
	@override String get amplifierKeyBandDown => '波段下调';
	@override String get amplifierKeyBandUp => '波段上调';
	@override String get amplifierPowerOn => '开机';
	@override String get amplifierPowerOff => '关机';
	@override String get amplifierPowerUnsupported => '此连接无法开启功放。开机需要在电脑上使用功放自身端口的 DTR 线。';
	@override String get amplifierPowerFailed => '端口未能更改其 DTR 线。';
	@override String get amplifierPowerDisconnected => '未连接，因此没有向功放发送任何内容。';
	@override late final _Translations$settings$station$amplifierWarnings$zh amplifierWarnings = _Translations$settings$station$amplifierWarnings$zh._(_root);
	@override late final _Translations$settings$station$amplifierAlarms$zh amplifierAlarms = _Translations$settings$station$amplifierAlarms$zh._(_root);
	@override String get configUnreadable => '无法读取此电台保存的设置。请打开其设置并重新输入，或将其移除后重新添加。';
	@override String get serialUnavailableHere => 'iPhone 和 iPad 上无法使用串口。请通过蓝牙或网络连接此电台。';
	@override String get transportUnavailableHere => '此电台的连接方式在此设备上不可用。';
	@override String get autoConnectHeld => '此应用上次连接此电台时停止了响应，因此这次没有自动连接。请按“连接”重试。';
}

// Path: settings.offlineData
class _Translations$settings$offlineData$zh extends Translations$settings$offlineData$en {
	_Translations$settings$offlineData$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '离线数据';
	@override String get noFiles => '没有数据文件';
	@override String get noFilesDescription => '启用活动或查询扩展后，可在此下载其离线数据。';
	@override String get refresh => '刷新';
	@override String get refreshing => '正在刷新…';
	@override String get updateAll => '全部更新';
	@override String get updatingAll => '正在更新所有数据文件…';
	@override String get neverDownloaded => '从未下载';
	@override String get updatedJustNow => '刚刚更新';
	@override String updatedDaysAgo({required Object days}) => '${days} 天前更新';
	@override String updatedDaysHoursAgo({required Object days, required Object hours}) => '${days} 天 ${hours} 小时前更新';
	@override String updatedHoursAgo({required Object hours}) => '${hours} 小时前更新';
	@override String updatedHoursMinutesAgo({required Object hours, required Object minutes}) => '${hours} 小时 ${minutes} 分钟前更新';
	@override String updatedMinutesAgo({required Object minutes}) => '${minutes} 分钟前更新';
	@override String lastDownloadRefused({required Object imported, required Object existing}) => '上次下载只有 ${imported} / ${existing} 条记录，因此未被采用。刷新即可接受它。';
	@override String get extensionsSection => '扩展';
}

// Path: settings.profiles
class _Translations$settings$profiles$zh extends Translations$settings$profiles$en {
	_Translations$settings$profiles$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get notSet => '未设置';
	@override String get personalInfo => '个人信息';
	@override String get personalInfoNote => '在提交需要时，这些信息可能会包含在生成的日志中';
	@override String get name => '姓名';
	@override String get email => '电子邮件';
	@override String get club => '俱乐部';
	@override String get arrlSection => 'ARRL 部门';
	@override String get racSection => 'RAC 部门';
	@override String get section => '部门';
}

// Path: settings.search
class _Translations$settings$search$zh extends Translations$settings$search$en {
	_Translations$settings$search$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get clear => '清除';
	@override String get hint => '搜索偏好设置';
}

// Path: settings.developer
class _Translations$settings$developer$zh extends Translations$settings$developer$en {
	_Translations$settings$developer$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get developerModeDescription => '启用开发者警告、调试日志和工具。';
	@override String get experiments => '实验';
	@override String get showIdleMetrics => '显示空闲指标';
	@override String get showIdleMetricsDescription => '在状态栏中显示扩展引擎在过去一秒内的空闲程度。点击可查看 10 秒和 60 秒的平均值。';
	@override String idleMetricsReadout({required Object percent}) => '空闲 ${percent}%';
	@override String get idleMetricsAverages => '空闲平均：';
	@override String idleMetricsWindow({required Object seconds, required Object percent}) => '${seconds}s ${percent}%';
	@override String experimentsEnabled({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '已启用 ${count} 个',
	);
	@override String get patchTrack => '代码推送通道';
	@override String get patchTrackDescription => '此设备跟随哪个空中代码推送通道。越激进的通道越早获得修复，但测试越少。代码推送在下次重启时生效。';
	@override String get trackStable => '稳定';
	@override String get trackUnstable => '不稳定';
	@override String get trackBleeding => '前沿';
	@override String checkingTrack({required Object track}) => '正在“${track}”通道上检查代码推送…';
	@override String get patchDownloaded => '代码推送已下载——重启应用即可生效。';
	@override String noNewPatch({required Object track}) => '“${track}”通道上没有新的代码推送。';
	@override String get noPatchInstalled => '未安装代码推送——正在运行发布的二进制文件。';
	@override String runningPatch({required Object patch}) => '正在运行代码推送 #${patch}。';
	@override String get deepLinks => '深层链接';
	@override String get registerUrlSchemes => '注册 URL 协议';
	@override String get registerUrlSchemesDescription => '让 com.ham2k:// 链接打开此应用副本';
	@override String get registerUrlSchemesDone => '此副本现在会打开 com.ham2k:// 链接';
	@override String registerUrlSchemesFailed({required Object error}) => '无法注册：${error}';
	@override String get diagnostics => '诊断';
	@override String get importExport => '导入 / 导出';
	@override String get systemInformation => '系统信息';
	@override String get appVersion => '应用版本';
	@override String get dataFolder => '数据文件夹';
	@override String get worktree => '工作树';
	@override String get launchedAt => '启动时间';
	@override String get loading => '（正在加载…）';
	@override String get panelLoadFailed => '无法加载此设置面板。';
	@override String get extDevServer => '扩展开发服务器';
	@override String get extensionSettings => '扩展设置';
	@override String get extDevServerDescription => '从您网络上的开发服务器加载扩展，并在您保存时重新加载。';
	@override String get extDevServerAddress => '服务器地址';
	@override String get extDevServerHint => '192.168.1.20:8787';
	@override String get extDevServerConnect => '连接';
	@override String get extDevServerDisconnect => '断开连接';
	@override String get extDevServerConnecting => '正在连接…';
	@override String extDevServerConnected({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '正在提供 ${count} 个扩展：${keys}',
	);
	@override String get extDevServerDisconnected => '未连接';
	@override String extDevServerLastReload({required Object key, required Object time}) => '上次重新加载：${key}，于 ${time}';
	@override String extDevServerBuildErrors({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${count} 个扩展构建失败',
	);
	@override String extDevServerRefused({required Object reasons}) => '未从服务器加载：${reasons}';
	@override String get extDevLink => '此电脑上的开发工具';
	@override String extDevLinkListening({required Object port}) => '在扩展文件夹中运行的 h2kext-dev 会向此处请求加载该扩展（端口 ${port}）。';
	@override String get extDevLinkStarting => '正在准备监听开发工具…';
	@override String extDevLinkUnavailable({required Object ports}) => '开发工具无法连接此应用：端口 ${ports} 均已被占用。';
	@override String extDevLinkPortTaken({required Object port}) => '开发工具无法连接此应用：端口 ${port} 已被占用。';
	@override String extDevLinkFailed({required Object error}) => '开发工具无法连接此应用：${error}';
	@override String extDevLinkConnection({required Object tool, required Object keys}) => '${tool}: ${keys}';
	@override String extDevLinkTitle({required Object tool}) => '要运行来自 ${tool} 的扩展吗？';
	@override String extDevLinkBody({required Object tool, required Object dir, required Object keys}) => '${tool} 请求从 ${dir} 加载 ${keys}，并在您保存时重新加载。';
	@override String get extDevLinkWarning => '它会一直运行到应用退出，拥有已安装扩展所能做的一切权限。仅当它是您自己启动的时才允许。';
	@override String get extDevLinkAllow => '允许';
	@override String get extDevLinkDeny => '不允许';
	@override String get catalog => '扩展目录';
	@override String get catalogSearchTracks => '目录搜索通道';
	@override String get catalogSearchStable => '仅稳定版';
	@override String get catalogSearchUnstable => '不稳定版及以上';
	@override String get catalogSearchBleeding => '前沿版及以上';
}

// Path: settings.about
class _Translations$settings$about$zh extends Translations$settings$about$en {
	_Translations$settings$about$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get notices => '通知与消息';
	@override String get noticesDescription => '公告和状态消息';
	@override String get releaseNotes => '发布说明';
	@override String get copiedVersion => '已将版本详情复制到剪贴板';
	@override String get credits => '鸣谢';
	@override String get creditsDescription => '打造此应用的人们';
}

// Path: settings.credits
class _Translations$settings$credits$zh extends Translations$settings$credits$en {
	_Translations$settings$credits$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '鸣谢';
	@override String createdBy({required Object callsign}) => '由${callsign}创建';
	@override String openSource({required Object app}) => '${app} 是开源软件';
	@override String get checkOutCode => '在GitHub上查看代码并贡献！';
	@override String get teamPoLo => '团队PoLo';
	@override String get creator => '创造者 & 首席开发者';
	@override String get developer => '开发者';
	@override String get leadSupport => '首席支持及文档';
	@override String get moreContributors => '更多贡献者';
	@override String codeContributor({required Object contributions}) => '代码贡献者：${contributions}';
	@override String get documentation => '文档';
}

// Path: settings.panels
class _Translations$settings$panels$zh extends Translations$settings$panels$en {
	_Translations$settings$panels$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get settings => '应用偏好设置';
	@override String get settingsDescription => '让应用按您想要的方式工作';
	@override String get commonSettings => '常用偏好设置';
	@override String get syncDescription => '备份日志并在设备间同步';
	@override String get accountsDescription => '服务凭证、离线数据等';
	@override String get extensions => '扩展与功能';
	@override String get extensionsDescription => '活动、竞赛、仪表盘面板及更多功能';
	@override String get profilesDescription => '操作员呼号和台站配置文件';
	@override String get stationProfiles => '台站配置文件';
	@override String get developerSettings => '开发者设置';
	@override String get developerSettingsDescription => '调试和开发工具';
	@override String get about => '关于';
	@override String get aboutDescription => '版本、鸣谢和法律信息';
	@override String get unavailableTitle => '部分设置不可用';
	@override String get unavailableText => '扩展运行时启动失败，因此缺少由扩展提供的设置。';
	@override String get station => '台站配置';
	@override String get stationDescription => 'CAT 控制及更多选项';
	@override String get peers => '其他设备';
	@override String get peersDescription => '连接附近的其他设备';
}

// Path: settings.gridPrecisionOpts
class _Translations$settings$gridPrecisionOpts$zh extends Translations$settings$gridPrecisionOpts$en {
	_Translations$settings$gridPrecisionOpts$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get six => '6 位（FN31pr）';
	@override String get eight => '8 位（FN31pr55）';
}

// Path: settings.gridPrecisionDescription
class _Translations$settings$gridPrecisionDescription$zh extends Translations$settings$gridPrecisionDescription$en {
	_Translations$settings$gridPrecisionDescription$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get six => '当前使用 6 位网格';
	@override String get eight => '当前使用 8 位网格';
}

// Path: settings.systemLists
class _Translations$settings$systemLists$zh extends Translations$settings$systemLists$en {
	_Translations$settings$systemLists$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get currentRadio => '当前电台';
	@override String radioForPosition({required Object position}) => '操作位 ${position} 的电台';
	@override String get currentRadioPhrase => '已配置的主电台';
	@override String radioForPositionPhrase({required Object position}) => '为操作位 ${position} 选择的电台';
}

// Path: themes.modeFixed
class _Translations$themes$modeFixed$zh extends Translations$themes$modeFixed$en {
	_Translations$themes$modeFixed$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get light => '此主题始终使用浅色模式';
	@override String get dark => '此主题始终使用深色模式';
}

// Path: keyboardShortcuts.sets
class _Translations$keyboardShortcuts$sets$zh extends Translations$keyboardShortcuts$sets$en {
	_Translations$keyboardShortcuts$sets$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get label => '快捷键方案';
	@override String get title => '键盘快捷键方案';
	@override String get manage => '管理快捷键方案…';
	@override String get appDefaults => '应用默认';
	@override String get carriedName => '我的快捷键';
	@override String get appDefaultsLocked => '“应用默认”是应用自带的按键。如需更改，请在“管理快捷键方案…”中复制“应用默认”并使用副本。';
	@override String get fileLabel => 'Ham2K 键盘快捷键';
	@override String get fileStem => '键盘快捷键';
}

// Path: keyboardShortcuts.command
class _Translations$keyboardShortcuts$command$zh extends Translations$keyboardShortcuts$command$en {
	_Translations$keyboardShortcuts$command$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get commandDialog => '打开命令对话框';
	@override String get toggleTheme => '在浅色和深色之间切换';
	@override String get toggleLanguage => '在英语和西班牙语之间切换';
	@override String get fontScaleUp => '放大文字';
	@override String get fontScaleDown => '缩小文字';
	@override String get fontScaleReset => '正常文字大小';
	@override String get densityLooser => '更宽松的布局';
	@override String get densityDenser => '更紧凑的布局';
	@override String get densityAuto => '自动布局密度';
	@override String get find => '在日志中查找';
	@override String keyerMessage({required Object n}) => '发送消息 ${n}';
	@override String get keyboardMode => '开启或关闭键盘模式';
	@override String get stopKeying => '停止发送';
	@override String get toggleStyle => '在 Run 和 S&P 之间切换';
	@override String get ptt => '按键通话（PTT）';
	@override String get so2rStereo => 'SO2R：收听两台电台，或仅收听焦点所在的电台';
	@override String get wipe => '清空正在记录的通联';
	@override String get nextSuggestion => '下一个建议呼号';
	@override String get previousSuggestion => '上一个建议呼号';
	@override String get vfoFineUp => 'VFO 向上一个细步进';
	@override String get vfoFineDown => 'VFO 向下一个细步进';
	@override String get vfoCoarseUp => 'VFO 向上一个粗步进';
	@override String get vfoCoarseDown => 'VFO 向下一个粗步进';
	@override String get spotsNext => '波段内往上的下一个 Spot';
	@override String get spotsPrevious => '波段内往下的下一个 Spot';
	@override String get spotsNextMult => '波段内往上的下一个新倍数';
	@override String get spotsPreviousMult => '波段内往下的下一个新倍数';
}

// Path: keyboardShortcuts.fixed
class _Translations$keyboardShortcuts$fixed$zh extends Translations$keyboardShortcuts$fixed$en {
	_Translations$keyboardShortcuts$fixed$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get callsign => '输入呼号';
	@override String get escape => '停止发送、后退一步或关闭';
	@override String get enter => '记录通联';
	@override String get space => '下一个字段';
	@override String get tab => '下一个或上一个字段';
	@override String get arrows => '在字段、控制和日志之间移动';
	@override String get walk => '在日志中翻页，或跳到首尾';
	@override String get undo => '撤销清空或删除';
}

// Path: keyboardShortcuts.editor
class _Translations$keyboardShortcuts$editor$zh extends Translations$keyboardShortcuts$editor$en {
	_Translations$keyboardShortcuts$editor$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get addShortcut => '添加快捷键';
	@override String get listening => '请按下快捷键的按键…';
	@override String get listeningHint => '按 Esc 停止监听';
	@override String get addMidi => '添加 MIDI 控件';
	@override String get listeningMidi => '请按下 MIDI 控制器上的按钮…';
	@override String get midiNoController => '未连接 MIDI 控制器。请在台站配置中添加。';
	@override String midiMappedInController({required Object controller}) => '该控件已在 ${controller} 自身的设置中映射，其优先级高于快捷键。';
	@override String get midiAlready => '该控件已在此处。';
	@override String midiMoves({required Object command}) => '它原本触发 ${command}；保存后将移到此处。';
	@override String midiCap({required Object control}) => 'MIDI ${control}';
	@override String get add => '添加';
	@override String refusedFixed({required Object keys}) => '${keys} 属于日志字段或对话框，无法更改。';
	@override String refusedCallsign({required Object keys}) => '${keys} 用于输入呼号。请同时按住 Cmd、Ctrl 或 Alt。';
	@override String reserved({required Object keys}) => '系统可能会在应用收到 ${keys} 之前将其截获。';
	@override String callField({required Object keys}) => '${keys} 也会在呼号字段中输入，用于时间命令和波段标签。绑定后，快捷键在那里优先。';
	@override String already({required Object keys}) => '${keys} 已是此命令的按键之一。';
	@override String takeIt({required Object command, required Object keys}) => '从“${command}”取走 ${keys}';
	@override String get resetDefault => '重置为默认';
	@override String get remove => '移除';
	@override String get commandLabel => '命令';
	@override String get commandHint => '输入任何有效命令，或用“;”分隔多个命令';
	@override String get removeCommand => '移除命令';
	@override String commandUnknown({required Object text}) => '没有名为“${text}”的命令';
	@override String get noShortcuts => '尚无按键';
}

// Path: keyboardShortcuts.file
class _Translations$keyboardShortcuts$file$zh extends Translations$keyboardShortcuts$file$en {
	_Translations$keyboardShortcuts$file$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get importTitle => '导入快捷键';
	@override String writtenOn({required Object platform}) => '此文件创建于 ${platform}。';
	@override String get writtenOnUnknown => '此文件未说明是在哪种键盘上创建的。';
	@override String get translate => '这些按键在此键盘上应各自对应哪个键？';
	@override String get leaveOut => '不导入这些快捷键';
	@override String unknown({required Object commands}) => '此版本无法识别，因此已略过：${commands}';
	@override String unreadableChords({required Object chords}) => '不是快捷键，因此已略过：${chords}';
	@override String refusedChords({required Object chords}) => '应用自身保留的按键，因此已略过：${chords}';
	@override String conflicts({required Object keys}) => '导入后绑定到多个命令：${keys}';
	@override String get importAction => '导入';
}

// Path: keyboardShortcuts.modifier
class _Translations$keyboardShortcuts$modifier$zh extends Translations$keyboardShortcuts$modifier$en {
	_Translations$keyboardShortcuts$modifier$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get cmd => '⌘ Command';
	@override String get ctrl => 'Ctrl';
	@override String get meta => 'Windows / Super';
}

// Path: keyboardShortcuts.platform
class _Translations$keyboardShortcuts$platform$zh extends Translations$keyboardShortcuts$platform$en {
	_Translations$keyboardShortcuts$platform$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get macos => 'macOS';
	@override String get ios => 'iPadOS';
	@override String get windows => 'Windows';
	@override String get linux => 'Linux';
	@override String get android => 'Android';
}

// Path: sharedOperations.proposed
class _Translations$sharedOperations$proposed$zh extends Translations$sharedOperations$proposed$en {
	_Translations$sharedOperations$proposed$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String kept({required Object title}) => '在您的设备离线期间，成员保留了 ${title}';
	@override String get keptAny => '在您的设备离线期间，成员保留了您的一个共享操作';
	@override String get review => '查看';
	@override String get title => '成员保留的内容';
	@override String get body => '在您的设备离线期间，成员的设备保留了此共享操作。接受后，它将连同成员保留的所有内容一起添加到您的日志中。';
	@override String station({required Object call}) => '台站：${call}';
	@override String qsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${count} 次通联',
	);
	@override String members({required Object calls}) => '由 ${calls} 保留';
	@override String get accept => '接受';
	@override String get unreadable => '无法读取成员保留的内容。请稍后重试';
	@override String get gone => '此操作已没有待接收的内容';
	@override String get notTaken => '无法将此操作添加到您的日志';
	@override String get noRecord => '成员保留了通联，但没有保留操作本身。请在他们同步后重试';
}

// Path: sharedOperations.ended
class _Translations$sharedOperations$ended$zh extends Translations$sharedOperations$ended$en {
	_Translations$sharedOperations$ended$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String offer({required Object title}) => '${title} 已结束。要在您的日志中保留一份副本吗？';
	@override String get offerAny => '一个共享操作已结束。要在您的日志中保留一份副本吗？';
	@override String get keep => '保留副本';
	@override String get noThanks => '不用了';
	@override String notKept({required Object title}) => '无法保留 ${title} 的副本。要重试吗？';
	@override String get untitled => '一个共享操作';
	@override String purgedEnded({required Object title}) => '已从此设备移除 ${title}：其共享已结束';
	@override String purgedRemoved({required Object title}) => '已从此设备移除 ${title}：您已被移出';
	@override String purgedLeft({required Object title}) => '已从此设备移除 ${title}：您已退出';
}

// Path: sharedOperations.refused
class _Translations$sharedOperations$refused$zh extends Translations$sharedOperations$refused$en {
	_Translations$sharedOperations$refused$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '更改未保存';
	@override String get sharingEnded => '此共享操作已结束。您仍可查看，但无法更改';
	@override String get notAdmitted => '此设备当前未参与此共享操作，因此无法更改';
	@override String get noMaker => '必须开启同步并连接到您的账户，才能在此共享操作中记录';
	@override String get viewOnly => '您可以查看此共享操作，但不能在其中记录';
	@override String get notOwnContact => '在此共享操作中，您只能更改此设备记录的通联';
	@override String get needsManage => '只有此共享操作的所有者或管理者可以更改此项';
	@override String get needsOwner => '只有此共享操作的所有者可以更改此项';
}

// Path: wrapped.footer
class _Translations$wrapped$footer$zh extends Translations$wrapped$footer$en {
	_Translations$wrapped$footer$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String whose({required Object call}) => '${call} 的';
}

// Path: wrapped.intro
class _Translations$wrapped$intro$zh extends Translations$wrapped$intro$en {
	_Translations$wrapped$intro$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get kicker => '您的';
	@override String get onTheAir => '空中之年';
	@override String counting({required Object percent}) => '正在调谐… ${percent}%';
	@override String get error => '无法读取您的日志';
	@override String notEnough({required Object year, required Object count}) => '年度回顾需要 ${year} 年有 ${count} 个 QSO';
	@override String get swipe => '向上滑动，拆开您的这一年！';
	@override String get swipeDesktop => '向下滚动，拆开您的这一年！';
}

// Path: wrapped.totals
class _Translations$wrapped$totals$zh extends Translations$wrapped$totals$en {
	_Translations$wrapped$totals$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get kicker => '今年您记录了';
	@override String get qsos => '个 QSO';
	@override String operations({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '分布在 ${fmtCount} 个操作中',
	);
	@override String days({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '分布在 ${fmtCount} 天里',
	);
	@override String hours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '空中时间超过 ${fmtCount} 小时',
	);
	@override String minutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '空中时间超过 ${fmtCount} 分钟',
	);
	@override String everyMinutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${fmtCount} 分钟',
	);
	@override String everyHours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${fmtCount} 小时',
	);
	@override String every({required Object every}) => '相当于每 ${every} 一个 QSO，';
	@override String get allYear => '贯穿全年。';
}

// Path: wrapped.bandsModes
class _Translations$wrapped$bandsModes$zh extends Translations$wrapped$bandsModes$en {
	_Translations$wrapped$bandsModes$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get kicker => '您最常驻守的波段是';
	@override String busiest({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${freq} · ${fmtCount} 个 QSO',
	);
	@override String cwLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${fmtCount} 个 CW QSO 让您成为',
	);
	@override String phoneLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${fmtCount} 个电话 QSO 让您成为',
	);
	@override String dataLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${fmtCount} 个数字模式 QSO 让您成为',
	);
	@override String get cwPersona => 'CW 鉴赏家';
	@override String get phonePersona => '电波之声';
	@override String get dataPersona => '数字模式行家';
}

// Path: wrapped.activations
class _Translations$wrapped$activations$zh extends Translations$wrapped$activations$en {
	_Translations$wrapped$activations$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get kicker => '您外出激活了';
	@override String countLine({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '共完成 ${fmtCount} 次 ${program} 激活',
	);
	@override String get favorite => '您最爱的地方';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${fmtCount} 次激活',
	);
}

// Path: wrapped.hunting
class _Translations$wrapped$hunting$zh extends Translations$wrapped$hunting$en {
	_Translations$wrapped$hunting$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get kicker => '在另一端，您猎取了';
	@override String countLine({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '共 ${fmtCount} 个 ${program} QSO',
	);
	@override String get favorite => '您一再光顾的那一个';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${fmtCount} 个 QSO',
	);
}

// Path: wrapped.programs
class _Translations$wrapped$programs$zh extends Translations$wrapped$programs$en {
	_Translations$wrapped$programs$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String pota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '个公园',
	);
	@override String sota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '座山峰',
	);
	@override String wwff({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '个自然保护区',
	);
	@override String gma({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '座山峰',
	);
	@override String wwbota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '个掩体',
	);
	@override String blha({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '座灯塔',
	);
	@override String ela({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '座灯塔',
	);
	@override String bca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '座城堡',
	);
	@override String eca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '座城堡',
	);
	@override String wca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '座城堡',
	);
	@override String llota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '个湖泊',
	);
	@override String siota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '座筒仓',
	);
	@override String tota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '座塔',
	);
	@override String mota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '座磨坊',
	);
	@override String zlota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '个地点',
	);
	@override String pga({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '个乡镇',
	);
	@override String generic({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '个参考',
	);
}

// Path: wrapped.people
class _Translations$wrapped$people$zh extends Translations$wrapped$people$en {
	_Translations$wrapped$people$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get kicker => '您通联了';
	@override String stations({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '个不同的台站',
	);
	@override String once({required Object fmtCount}) => '其中 ${fmtCount} 个只通联过一次';
	@override String get bestie => '您的空中挚友';
	@override String together({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '一起完成 ${fmtCount} 个 QSO',
	);
	@override String get regulars => '还有这些常客';
	@override String qsos({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${fmtCount} 个 QSO',
	);
}

// Path: wrapped.dxcc
class _Translations$wrapped$dxcc$zh extends Translations$wrapped$dxcc$en {
	_Translations$wrapped$dxcc$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get kicker => '您的信号抵达了';
	@override String entities({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '个 DXCC 实体',
	);
	@override String continents({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '遍布 ${fmtCount} 个大洲',
	);
	@override String newToLog({required Object fmtCount}) => '其中 ${fmtCount} 个是您日志中的新实体';
	@override String andMore({required Object fmtCount}) => '还有 ${fmtCount} 个';
	@override String get mostWorked => '通联最多';
}

// Path: wrapped.map
class _Translations$wrapped$map$zh extends Translations$wrapped$map$en {
	_Translations$wrapped$map$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get kicker => '您的 QSO 落在这些地方';
	@override String gridSquares({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '个网格',
	);
	@override String fields({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '分布在 ${fmtCount} 个梅登海德大区',
	);
	@override String ours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '您还在 ${fmtCount} 个网格中操作过',
	);
}

// Path: wrapped.distance
class _Translations$wrapped$distance$zh extends Translations$wrapped$distance$en {
	_Translations$wrapped$distance$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get kicker => '您的信号传播了';
	@override String get km => '公里';
	@override String get miles => '英里';
	@override String moon({required Object fmtCount}) => '相当于往返月球 ${fmtCount} 趟';
	@override String laps({required Object fmtCount}) => '相当于绕地球 ${fmtCount} 圈';
	@override String partLap({required Object percent}) => '相当于绕地球一圈的 ${percent}%';
	@override String get longest => '您最远的 QSO 达到';
}

// Path: wrapped.time
class _Translations$wrapped$time$zh extends Translations$wrapped$time$en {
	_Translations$wrapped$time$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get kicker => '您的操作时段表明您是';
	@override String get nightOwl => '夜猫子';
	@override String get nightOwlLine => '天黑之后，波段更精彩';
	@override String get earlyBird => '黎明巡逻队';
	@override String get earlyBirdLine => '早餐之前就已上线';
	@override String get lunchBreak => '午休操作员';
	@override String get lunchBreakLine => '一手三明治，一手麦克风';
	@override String get weekendWarrior => '周末战士';
	@override String get weekendWarriorLine => '周六周日属于无线电';
	@override String get anytime => '全天候操作员';
	@override String get anytimeLine => '每个小时都是玩无线电的好时光';
	@override String bestHour({required num count, required Object fmtCount, required Object date, required Object time}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '最佳一小时：${fmtCount} 个 QSO，${date} ${time}',
	);
	@override String busiestDay({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '最忙的一天：${date}，${fmtCount} 个 QSO',
	);
}

// Path: wrapped.endings
class _Translations$wrapped$endings$zh extends Translations$wrapped$endings$en {
	_Translations$wrapped$endings$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get kicker => '您通联的呼号，结尾字母覆盖了';
	@override String get kickerAll => '呼号结尾覆盖了每一个字母，';
	@override String get aToZ => 'A 到 Z';
	@override String ofLetters({required Object total}) => '/ ${total} 个字母';
	@override String get all => '一个不落。';
	@override String missing({required Object letters}) => '仍缺：${letters}';
	@override String missingCount({required Object fmtCount}) => '还有 ${fmtCount} 个字母待寻找';
	@override String get nextYear => '明年可以追逐的目标';
}

// Path: wrapped.support
class _Translations$wrapped$support$zh extends Translations$wrapped$support$en {
	_Translations$wrapped$support$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get weWantTo => '我们想要';
	@override String get thankYou => '感谢您';
	@override String get trusting => '将这么多 QSO 托付给 Ham2K！';
	@override String isSupporter({required Object year}) => '也感谢您成为 ${year} 年度支持者！';
	@override String get moreHelp => '但我们始终需要更多帮助来维持这个项目。';
	@override String get isSubscriber => '也感谢您的订阅！';
	@override String badgeToo({required Object year}) => '也想要 ${year} 徽章吗？';
	@override String lastChance({required Object year}) => '这是获得 ${year} 徽章的最后机会';
	@override String get openSource => '此应用免费且开源。';
	@override String get relyOnYou => '我们依靠像您这样的用户的支持来维持这个项目！';
	@override String get sharingHelps => '今天不方便？分享您的年度回顾也是一种帮助。';
	@override String become({required Object year}) => '成为 ${year} 年度支持者';
	@override String get contributeMore => '追加支持';
}

// Path: wrapped.notice
class _Translations$wrapped$notice$zh extends Translations$wrapped$notice$en {
	_Translations$wrapped$notice$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '是时候回顾一下';
	@override String text({required Object year}) => '您的 ${year} 年了';
	@override String get go => '开始吧！';
}

// Path: wrapped.settingsRow
class _Translations$wrapped$settingsRow$zh extends Translations$wrapped$settingsRow$en {
	_Translations$wrapped$settingsRow$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => '${year} 年度回顾';
	@override String get description => '您的业余无线电之年！';
}

// Path: home.logs.unreadable
class _Translations$home$logs$unreadable$zh extends Translations$home$logs$unreadable$en {
	_Translations$home$logs$unreadable$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String banner({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '此日志中有 ${n} 个 QSO 无法读取',
	);
	@override String exportRefused({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '此日志中有 ${n} 个 QSO 无法读取，导出时将不包含在内',
	);
	@override String get details => '详情…';
	@override String get title => '无法读取的 QSO';
	@override String get intro => '这些 QSO 存储在此设备上，但数据已损坏，因此日志中不包含它们。请复制详情，随支持请求一并发送。';
	@override String notJson({required Object detail}) => '不是有效的 JSON：${detail}';
	@override String notAnObject({required Object detail}) => '不是 QSO 记录：数据是 JSON ${detail}';
	@override String operation({required Object title}) => '操作：${title}';
	@override String get unknownOperation => '此设备上未找到该操作';
	@override String get operationLookupFailed => '无法查询该操作';
	@override String storedData({required Object count}) => '存储的数据（${count} 个字符）';
	@override String get copied => '详情已复制到剪贴板';
	@override String get notCopied => '无法复制详情';
}

// Path: home.logs.sheet
class _Translations$home$logs$sheet$zh extends Translations$home$logs$sheet$en {
	_Translations$home$logs$sheet$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get callsigns => '台站呼号';
	@override String get groupBy => '分组方式';
	@override String get period => '时间段';
}

// Path: home.logs.groupBy
class _Translations$home$logs$groupBy$zh extends Translations$home$logs$groupBy$en {
	_Translations$home$logs$groupBy$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get none => '不分组';
	@override String get date => '日期';
	@override String get dx => 'DX';
	@override String get unknownContinent => '未知大洲';
	@override String get unknownEntity => '未知实体';
	@override String get unknownDate => '无日期';
}

// Path: home.logs.period
class _Translations$home$logs$period$zh extends Translations$home$logs$period$en {
	_Translations$home$logs$period$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get thisMonth => '本月';
	@override String get last3Months => '过去 3 个月';
	@override String get thisYear => '今年';
	@override String get lastYear => '去年';
	@override String get allTime => '全部时间';
	@override String get custom => '自定义范围';
}

// Path: home.logs.periodTitle
class _Translations$home$logs$periodTitle$zh extends Translations$home$logs$periodTitle$en {
	_Translations$home$logs$periodTitle$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String inSpan({required Object span}) => '（${span}）';
	@override String get custom => '自定义范围';
}

// Path: home.logs.columns
class _Translations$home$logs$columns$zh extends Translations$home$logs$columns$en {
	_Translations$home$logs$columns$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get date => '日期';
	@override String get time => '时间';
	@override String get freq => '频率';
	@override String get mode => '模式';
	@override String get call => '呼号';
	@override String get name => '姓名';
	@override String get station => '台站';
	@override String get band => '波段';
	@override String get sent => '发送';
	@override String get rcvd => '接收';
	@override String get grid => '网格';
	@override String get state => '州';
	@override String get country => '国家';
	@override String get refs => '参考';
	@override String get qsl => 'QSL';
}

// Path: home.logs.imports
class _Translations$home$logs$imports$zh extends Translations$home$logs$imports$en {
	_Translations$home$logs$imports$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '导入';
	@override String get adif => '导入 ADIF…';
	@override String get adifDescription => '将 ADIF 文件中的通联添加到您的日志';
	@override String get pullSection => '从服务拉取';
	@override String pullFrom({required Object service, required Object destination}) => '${service} · ${destination}';
	@override String lastPulled({required Object date}) => '上次拉取于 ${date}';
	@override String get neverPulled => '从未拉取：首次拉取会取回全部内容';
	@override String get pullEverything => '拉取全部';
	@override String pulling({required Object service}) => '正在从 ${service} 拉取…';
	@override String pullFailed({required Object service, required Object error}) => '无法从 ${service} 拉取：${error}';
	@override String get pullsUnavailable => '服务目前不可用';
}

// Path: home.logs.qsl
class _Translations$home$logs$qsl$zh extends Translations$home$logs$qsl$en {
	_Translations$home$logs$qsl$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get lotw => 'LoTW';
	@override String get card => 'QSL 卡片';
	@override String get qrz => 'QRZ.com';
	@override String get eqsl => 'eQSL';
	@override String get clublog => 'Club Log';
}

// Path: home.logs.panels
class _Translations$home$logs$panels$zh extends Translations$home$logs$panels$en {
	_Translations$home$logs$panels$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get qsos => 'QSO 日志';
	@override String get qsosDescription => '所选呼号在所有操作中的 QSO。';
	@override String get info => '信息';
	@override String get infoDescription => 'QSO 总数，或所选 QSO 的呼号查询结果。';
	@override String get map => '地图';
	@override String get mapDescription => '所选 QSO 的位置。';
}

// Path: home.logs.import
class _Translations$home$logs$import$zh extends Translations$home$logs$import$en {
	_Translations$home$logs$import$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String fileCallsigns({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '呼号：${calls}',
	);
	@override String get noStationCall => '无台站呼号';
	@override String date({required Object date}) => '日期：${date}';
	@override String dateRange({required Object range}) => '日期范围：${range}';
	@override String get skippedOne => '1 条记录无法读取';
	@override String skippedOther({required Object count}) => '${count} 条记录无法读取';
	@override String get readingTitle => '正在读取 ADIF 文件…';
	@override String get parsingTitle => '正在解析记录…';
	@override String get comparingTitle => '正在与之前的导入比较…';
	@override String get checkingTitle => '正在检查重复…';
	@override String get importingTitle => '正在导入 QSO…';
	@override String readingDetail({required Object kb}) => '${kb} Kb';
	@override String checkingDetail({required Object done, required Object total}) => '已检查 ${done} / ${total}';
	@override String parsingDetail({required Object done, required Object total}) => '${done} / ${total} Kb';
	@override String comparingDetail({required Object done, required Object total}) => '已比较 ${done} / ${total}';
	@override String importingDetail({required Object imported, required Object total}) => '已导入 ${imported} / ${total}';
}

// Path: home.logs.review
class _Translations$home$logs$review$zh extends Translations$home$logs$review$en {
	_Translations$home$logs$review$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get sheet => '复查集';
	@override String get title => '复查';
	@override String get column => '问题';
	@override String count({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${n} 个 QSO 待复查',
	);
	@override String get pin => '留待稍后';
	@override String get unpin => '不再保留';
	@override String get dismissAll => '全部忽略';
	@override String get close => '返回日志';
	@override String get dismiss => '忽略';
	@override String get restore => '恢复';
	@override String get edited => '此后已编辑';
	@override String get empty => '这里没有需要复查的内容了';
	@override String get gone => '该复查集已不存在';
}

// Path: operation.layout.layouts
class _Translations$operation$layout$layouts$zh extends Translations$operation$layout$layouts$en {
	_Translations$operation$layout$layouts$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get defaultName => '默认';
	@override String untitledName({required Object number}) => '布局 ${number}';
	@override String switcherLabel({required Object name}) => '布局：${name}';
	@override String get menuNew => '新建…';
	@override String get menuExport => '导出…';
	@override String get menuImport => '导入…';
	@override String get menuTitle => '布局';
	@override String get newTitle => '新建布局';
	@override String get editTitle => '编辑布局';
	@override String get edit => '编辑';
	@override String get duplicateCurrent => '复制当前布局';
	@override String get startFromDefault => '从默认布局开始';
	@override String get nameLabel => '名称';
	@override String get descriptionLabel => '描述';
	@override String get create => '创建';
	@override String leaveEditTitle({required Object name}) => '保存对“${name}”的更改？';
	@override String get leaveEditBody => '此布局有尚未保存的更改。';
	@override String get discard => '放弃';
	@override String get deleteTitle => '删除此布局？';
	@override String deleteBody({required Object name}) => '您确定要删除布局“${name}”吗？';
	@override String get exportTitle => '导出布局';
	@override String get exportPick => '要导出的面板';
	@override String get tabSet => '标签组';
	@override String get exportAction => '导出';
	@override String exported({required Object location}) => '布局已保存到 ${location}';
	@override String exportFailed({required Object error}) => '无法导出布局：${error}';
	@override String get importTitle => '导入布局';
	@override String importFromOtherView({required Object view}) => '为 ${view} 视图制作：只有该视图才有的面板已省略。';
	@override String get viewHome => '主页';
	@override String get viewOperation => '操作';
	@override String get viewLogs => '日志';
	@override String get viewChase => '追逐';
	@override String get importAsNew => '作为新布局';
	@override String get importReplace => '替换此布局';
	@override String get importAdd => '添加到此布局';
	@override String get importAddHint => '面板将出现在右侧新增的一列中。';
	@override String get importPick => '要导入的面板';
	@override String get importReplaceSettings => '替换此处已设置好的面板的设置';
	@override String get importAction => '导入';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename} 不是此应用能读取的布局：${problem}';
	@override String problemNotYaml({required Object line}) => '文本不是有效的 YAML（第 ${line} 行）';
	@override String get problemNotLayoutFile => '不是 Ham2K 布局文件';
	@override String get problemNewerVersion => '由较新版本的应用写入';
	@override String get problemNoArrangement => '不包含任何排列';
	@override String get problemMalformed => '部分内容不符合布局格式';
	@override String get problemTooLarge => '文件太大';
	@override String importPickerFailed({required Object error}) => '无法打开文件：${error}';
	@override String importFailed({required Object error}) => '无法导入布局：${error}';
	@override String duplicateFailed({required Object error}) => '无法复制布局：${error}';
	@override String get importNothing => '未选择任何面板，因此没有导入任何内容。';
	@override String importSkipped({required Object panels}) => '已省略：${panels}';
	@override String importKeptPinned({required Object panels}) => '已保留 ${panels}：小屏幕排列少不了它。';
	@override String get notOffered => '在此视图中不可用';
	@override String get alreadyPlaced => '已在此布局中';
	@override String needsExtension({required Object name}) => '需要 ${name}';
	@override String get listRecoveredTitle => '无法读取布局名称';
	@override String get listRecoveredBody => '无法读取此视图的布局列表。所有布局都还在，以编号代替名称。';
}

// Path: operation.layout.panels
class _Translations$operation$layout$panels$zh extends Translations$operation$layout$panels$en {
	_Translations$operation$layout$panels$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get loggingDescription => '日志和输入字段';
	@override String get infoDescription => '正在通联的台站的已知信息';
	@override String get infoTheme => '主题';
	@override String get infoThemeApp => '自动';
	@override String get infoThemeGray => '灰色';
	@override String get infoThemeMuted => '柔和';
	@override String get infoThemeContrast => '高对比度';
	@override String get infoThemeTeal => '青绿色';
	@override String get infoChecklistStyle => '清单样式';
	@override String get infoHighlightPending => '突出显示待处理项';
	@override String get infoHighlightWorked => '突出显示已通联项';
	@override String get spotsDescription => '来自 DX Cluster 和各活动项目的 Spot';
	@override String get mapDescription => '各次通联所在的位置';
	@override String get summariesDescription => '操作的统计和得分，按您选择的分区和顺序显示';
	@override String get summariesSections => '分区与顺序';
	@override String get summariesDays => '每天';
	@override String get summariesReset => '重置列表';
	@override String get summariesAllHidden => '所有分区都已隐藏。请在此面板的设置中选择要显示的分区。';
	@override String get clockDescription => '时钟表盘，可选任意时区';
	@override String get clockFace => '表盘';
	@override String get clockFaceLcd => 'LCD';
	@override String get clockFaceAnalog => '指针式';
	@override String get clockZone => '时区';
	@override String get clockZoneUtc => 'UTC';
	@override String get clockZoneDevice => '此设备';
	@override String get clockShowSeconds => '显示秒';
	@override String get weatherDescription => '您操作地点当前及未来八小时的天气';
	@override String get weatherUseOperationLocation => '使用操作的位置';
	@override String get weatherLocation => '位置';
	@override String get weatherLocationDescription => '网格（FN31pr）或纬度,经度。勾选“使用操作的位置”时忽略此项。';
	@override String get weatherNoLocation => '未设置位置。请在此面板的设置中指定位置，或将其放入已有位置的操作中。';
	@override String weatherBadLocation({required Object location}) => '无法读取位置 ${location}。请使用 FN31pr 这样的网格，或 42.36,-71.06。';
	@override String get weatherUnreachable => '无法连接 Open-Meteo——没有网络？稍后将重试。';
	@override String get weatherUnreadable => 'Open-Meteo 有响应，但内容无法读取。稍后将重试。';
	@override String weatherGusts({required Object speed}) => '阵风 ${speed}';
	@override String get panelAgeNow => '刚刚';
	@override String panelAgeMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${count} 分钟前',
	);
	@override String panelAgeHours({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${count} 小时前',
	);
	@override late final _Translations$operation$layout$panels$weatherConditions$zh weatherConditions = _Translations$operation$layout$panels$weatherConditions$zh._(_root);
	@override String get websiteDescription => '在窗格中显示您选择的网页';
	@override String get websiteUrl => '地址';
	@override String get websiteRefresh => '刷新';
	@override String get websiteRefreshNever => '从不';
	@override String get websiteRefresh1 => '每分钟';
	@override String get websiteRefresh5 => '每 5 分钟';
	@override String get websiteRefresh15 => '每 15 分钟';
	@override String get websiteTitle => '面板名称';
	@override String get websiteRefreshNow => '立即刷新';
	@override String get websiteNoUrl => '尚无地址。请打开此面板的设置选择页面。';
	@override String get websiteBadUrl => '这看起来不像网址。它必须以 https:// 开头';
	@override String get websiteNotHttps => '此处只能显示 https:// 地址。';
	@override String get websiteUnsupported => '此系统无法在面板中显示网页。';
	@override String get websiteOpenExternally => '在浏览器中打开';
	@override String websiteLoadFailed({required Object reason}) => '无法加载页面：${reason}';
	@override String websiteBack({required Object site}) => '返回 ${site}';
	@override String get remoteScreenDescription => '您的另一台设备共享的屏幕、应用或窗口。';
	@override String get remoteScreenTarget => '屏幕';
	@override String get remoteScreenChoose => '选择屏幕…';
	@override String get remoteScreenPickerTitle => '共享的屏幕';
	@override String get remoteScreenPickerEmpty => '您的设备都没有在共享屏幕。请在要查看的那台设备上，于 设置 → 其他设备 中开启“共享屏幕和窗口”。';
	@override String get remoteScreenUnset => '未选择屏幕。请打开此面板的设置，选择您其他设备正在共享的屏幕。';
	@override String get remoteScreenConnecting => '正在连接…';
	@override String get remoteScreenPeerAway => '该设备当前未连接。';
	@override String get remoteScreenNotOffered => '该设备已停止共享此屏幕。';
	@override String get remoteScreenNoListener => '该设备无法接受连接——请检查其防火墙。';
	@override String get remoteScreenNoLan => '屏幕只通过本地网络共享，不通过蓝牙。';
	@override String get remoteScreenRefused => '该设备拒绝共享此屏幕。';
	@override String get remoteScreenAdjust => '调整视图';
	@override String get remoteScreenDetail => '清晰度';
	@override String get remoteScreenDetailStandard => '标准';
	@override String get remoteScreenDetailHigh => '高';
	@override String get remoteScreenDetailMaximum => '最高';
	@override String get remoteScreenAdjustDone => '确定';
	@override String get remoteScreenZoomIn => '放大';
	@override String get remoteScreenZoomOut => '缩小';
	@override String get remoteScreenStopped => '该屏幕或窗口已不再显示。';
	@override String get remoteScreenCaptureFailed => '该设备无法捕获该屏幕——可能需要“屏幕录制”权限。';
	@override String get remoteScreenNoAnswer => '该设备没有响应。它可能没有开启屏幕共享。';
	@override String get remoteScreenNoMedia => '无法为画面建立连接。请检查此设备的防火墙。';
	@override String get remoteScreenWrongAddress => '该设备拒绝了画面连接，因为连接来自另一个网络地址。如果此设备连着多个网络，请只使用其中一个。';
	@override String get solarDescription => '太阳和地磁状况，以及各波段的传播情况';
	@override String get solarUnreachable => '无法连接 hamqsl.com——没有网络？稍后将重试。';
	@override String get solarUnreadable => 'hamqsl.com 有响应，但数据无法使用。稍后将重试。';
	@override String get solarAIndex => 'A';
	@override String get solarKIndex => 'Kp';
	@override String get solarBandDay => '白天';
	@override String get solarBandNight => '夜间';
	@override String get solarBandGood => '良好';
	@override String get solarBandFair => '一般';
	@override String get solarBandPoor => '较差';
	@override String solarSources({required Object primary, required Object secondary}) => '来源：${primary}、${secondary}';
	@override String get remoteScreenDegraded => '连接不畅——正在跳帧。';
	@override String get remoteScreenStalled => '画面帧已无法送达——此连接可能太慢。';
	@override String get radioDescription => '电台的前面板——频率、模式和功率，由 CAT 控制';
	@override String get radioStyle => '样式';
	@override String get radioStyleLcd => 'LCD';
	@override String get radioStyleModern => '现代';
	@override String get radioRadio => '电台';
	@override String radioAutoNamed({required Object name}) => 'VFO A——${name}';
	@override String get radioAutoNone => 'VFO A——未指定电台';
	@override String get radioNoRadio => '没有可显示的电台。请在此面板的设置中选择一台，或在“台站配置”中添加。';
	@override String get radioNotConfigured => '此电台尚未配置。请在“台站配置”中选择其端口或地址。';
	@override String get radioNoFrequency => '—';
	@override String get radioOff => '电台未连接';
	@override String get radioWatts => 'W';
	@override String get radioConnect => '连接此电台';
	@override String get radioDisconnect => '断开此电台的连接';
	@override String get radioStopConnecting => '停止连接此电台';
	@override String get radioStale => '无数据';
	@override String get radioTransmitting => 'TX';
	@override String get radioSwr => 'SWR';
	@override String get radioAlc => 'ALC';
	@override String get radioComp => 'COMP';
	@override String get radioVolts => 'V';
	@override String get radioSwrHigh => 'SWR 过高';
	@override String get rotatorNoRotator => '没有可显示的旋转器。请在此面板的设置中选择一台，或在“台站配置”中添加。';
	@override String get rotatorNoLocation => '没有可用作地图中心的位置。请在此面板的设置中设置一个。';
	@override String get rotatorDisconnected => '已断开连接';
	@override String get rotatorNoReading => '—';
	@override String get rotatorNotResponding => '无响应';
	@override String get rotatorResetView => '重新显示整幅地图';
	@override String get mapResetView => '返回面板自身的视图';
	@override String rotatorElevation({required Object degrees}) => '仰角 ${degrees}°';
	@override String get rotatorNorth => '北';
	@override String get rotatorEast => '东';
	@override String get rotatorSouth => '南';
	@override String get rotatorWest => '西';
}

// Path: operation.export.compactFileNames
class _Translations$operation$export$compactFileNames$zh extends Translations$operation$export$compactFileNames$en {
	_Translations$operation$export$compactFileNames$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '使用简易文件名';
	@override String get descriptionOn => '当前使用为上传工具准备的简短名称，如 N0CALL@US-1234-20260727.adi';
	@override String get descriptionOff => '当前使用易读的名称，如 2026-07-27 N0CALL at US-1234.adi';
}

// Path: operation.export.includePrivateData
class _Translations$operation$export$includePrivateData$zh extends Translations$operation$export$includePrivateData$en {
	_Translations$operation$export$includePrivateData$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '包含私密信息';
	@override String get descriptionOn => '当前包含姓名、地址、电子邮件、网格和备注';
	@override String get descriptionOff => '当前不包含姓名、地址、电子邮件、网格和备注';
	@override String get note => '完整 ADIF 导出始终包含全部内容';
}

// Path: operation.export.stash
class _Translations$operation$export$stash$zh extends Translations$operation$export$stash$en {
	_Translations$operation$export$stash$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get needsEmailTitle => '请先添加电子邮件地址';
	@override String get needsEmailBody => 'Ham2K File Stash 会将您的文件发送到您 LoFi 账户的电子邮件地址，您也用它登录 stash.ham2k.net。您的账户还没有已确认的地址——请在 设置 › 云同步 中添加。';
	@override String get openSyncSettings => '打开云同步';
	@override String get replaceTitle => '最近的暂存文件将被替换';
	@override String replaceBody({required Object name}) => '您在不到 6 小时前发送了“${name}”，它尚未被下载。免费账户一次只能保留一个暂存文件，现在发送会将其替换。';
	@override String get replaceConfirm => '仍然发送';
	@override String get failedTitle => '无法发送到 Ham2K File Stash';
	@override String get sentTitle => '已发送到 Ham2K File Stash';
	@override String retrieve({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '您可以在任何浏览器中访问 **[stash.ham2k.net](https://stash.ham2k.net)** 来取回文件。',
	);
	@override String get mayHaveArrived => '暂存服务没有应答——文件可能已经送达。再次发送前请先查看 stash.ham2k.net';
	@override String get notSent => '未发送';
	@override String notArrived({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '以下 ${n} 个文件未送达：',
	);
	@override String get emailOffer => '或者为了方便您，我们可以给您发送一封包含直接链接的电子邮件。';
	@override String get emailMe => '通过电子邮件给我发送链接';
	@override String get emailSent => '我们已通过电子邮件向您发送下载链接。';
	@override String emailFailed({required Object error}) => '无法发送电子邮件：${error}';
	@override String get freeTier => '免费账户一次只能保留一个暂存文件。订阅者可以按需保留任意数量。';
	@override String sentStatus({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '已将 ${n} 个文件发送到 Ham2K File Stash（stash.ham2k.net）',
	);
}

// Path: operation.export.push
class _Translations$operation$export$push$zh extends Translations$operation$export$push$en {
	_Translations$operation$export$push$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '同步与推送到服务';
	@override String get pushOnlyTitle => '推送到服务';
	@override String toSend({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${n} 个 QSO 待发送',
	);
	@override String toDelete({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${n} 个待移除',
	);
	@override String toSendTo({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${n} 个 QSO 待发送到 ${destination}',
	);
	@override String allSent({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '全部 ${n} 个 QSO 已发送',
	);
	@override String allSentTo({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '全部 ${n} 个 QSO 已发送到 ${destination}',
	);
	@override String sentSoFar({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '已发送 ${n} 个 QSO',
	);
	@override String get nothingToSend => '没有可发送的内容';
	@override String get done => '完成';
	@override String pending({required Object count}) => '${count} 个待处理';
	@override String completed({required Object count}) => '${count} 个已完成';
	@override String get button => '推送';
	@override String buttonFor({required Object name}) => '推送：${name}';
	@override String progress({required Object done, required Object total}) => '正在推送 ${done} / ${total}…';
	@override String failed({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count,
		other: '${n} 个失败，首个错误：${error}',
	);
	@override String pushFailed({required Object error}) => '推送失败：${error}';
	@override String get timedOut => '服务应答时间过长，推送已停止。请再次推送以完成。';
	@override String loadFailed({required Object error}) => '无法检查服务：${error}';
	@override String get checkFailed => '无法检查';
	@override String get review => '查看';
	@override String reviewFor({required Object name}) => '查看 ${name} 未接受的 QSO';
	@override String get reviewNotKept => '由于意外原因，无法准备列出错误和其他问题的查看列表。请再次推送以重试。';
}

// Path: operation.spots.continents
class _Translations$operation$spots$continents$zh extends Translations$operation$spots$continents$en {
	_Translations$operation$spots$continents$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get af => '非洲';
	@override String get as => '亚洲';
	@override String get eu => '欧洲';
	@override String get na => '北美洲';
	@override String get oc => '大洋洲';
	@override String get sa => '南美洲';
	@override String get an => '南极洲';
}

// Path: operation.spots.filters
class _Translations$operation$spots$filters$zh extends Translations$operation$spots$filters$en {
	_Translations$operation$spots$filters$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '筛选 Spot';
	@override String get band => '波段';
	@override String get mode => '模式';
	@override String get age => '时效';
	@override String get sources => '来源';
	@override String get continent => '大洲';
	@override String get sorting => '排序';
	@override String get sortByTime => '按 Spot 时间';
	@override String get sortByFrequency => '按频率';
	@override String get sortByWanted => '最想要的';
	@override String get groupByBand => '按波段分组';
	@override String get groupCallsWithNotes => '将有备注的呼号分组';
	@override String get alertingOnly => '仅有提醒的 Spot';
	@override String get sourceNoReply => '无应答';
	@override String get sourceError => '错误';
	@override String get sourceLocal => '在此输入';
}

// Path: operation.spots.logConflict
class _Translations$operation$spots$logConflict$zh extends Translations$operation$spots$logConflict$en {
	_Translations$operation$spots$logConflict$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '日志面板正忙';
	@override String get editingBody => '您正在编辑一次已记录的通联。改为记录此 Spot，还是返回完成编辑？';
	@override String get composingBody => '您已开始输入一次通联。改为记录此 Spot，还是返回完成刚才输入的内容？';
	@override String get goBack => '返回';
	@override String get clearAndLog => '清除并记录 Spot';
}

// Path: settings.logging.leftieMode
class _Translations$settings$logging$leftieMode$zh extends Translations$settings$logging$leftieMode$en {
	_Translations$settings$logging$leftieMode$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '左撇子模式';
	@override String get descriptionOn => '当前使用左手布局';
	@override String get descriptionOff => '当前使用右手布局';
}

// Path: settings.logging.countryFlags
class _Translations$settings$logging$countryFlags$zh extends Translations$settings$logging$countryFlags$en {
	_Translations$settings$logging$countryFlags$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '国家旗帜';
	@override String get dx => '仅为 DX 通联显示';
	@override String get all => '为所有通联显示旗帜';
	@override String get none => '不显示任何旗帜';
}

// Path: settings.logging.countryFlagsDescription
class _Translations$settings$logging$countryFlagsDescription$zh extends Translations$settings$logging$countryFlagsDescription$en {
	_Translations$settings$logging$countryFlagsDescription$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get dx => '当前仅为 DX 通联显示旗帜';
	@override String get all => '当前为所有通联显示旗帜';
	@override String get none => '当前不显示任何旗帜';
}

// Path: settings.logging.suggestDefaultOperator
class _Translations$settings$logging$suggestDefaultOperator$zh extends Translations$settings$logging$suggestDefaultOperator$en {
	_Translations$settings$logging$suggestDefaultOperator$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '建议操作员';
	@override String get descriptionOn => '当前在操作使用其他台站呼号时，建议将您的呼号作为操作员';
	@override String get descriptionOff => '当前操作员留空，除非您自行填写';
}

// Path: settings.logging.showBearing
class _Translations$settings$logging$showBearing$zh extends Translations$settings$logging$showBearing$en {
	_Translations$settings$logging$showBearing$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '显示方位';
	@override String get descriptionOn => '当前显示到台站的预计方位';
	@override String get descriptionOff => '当前不显示方位信息';
}

// Path: settings.logging.showReverseBearing
class _Translations$settings$logging$showReverseBearing$zh extends Translations$settings$logging$showReverseBearing$en {
	_Translations$settings$logging$showReverseBearing$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '同时显示反向方位';
	@override String get descriptionOn => '当前同时显示从台站出发的方位，如“45° / 225°”';
	@override String get descriptionOff => '当前仅显示到台站的方位';
}

// Path: settings.logging.swapLoggingFields
class _Translations$settings$logging$swapLoggingFields$zh extends Translations$settings$logging$swapLoggingFields$en {
	_Translations$settings$logging$swapLoggingFields$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '调换日志字段';
	@override String get oursFirst => '我方在前';
	@override String get theirsFirst => '对方在前';
	@override String get byStyle => '按 Run / S&P';
}

// Path: settings.logging.swapLoggingFieldsDescription
class _Translations$settings$logging$swapLoggingFieldsDescription$zh extends Translations$settings$logging$swapLoggingFieldsDescription$en {
	_Translations$settings$logging$swapLoggingFieldsDescription$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get oursFirst => '当前始终先显示我方字段';
	@override String get theirsFirst => '当前始终先显示对方字段';
	@override String get byStyle => '当前在 S&P 时先显示对方字段';
}

// Path: settings.logging.trackOpStyle
class _Translations$settings$logging$trackOpStyle$zh extends Translations$settings$logging$trackOpStyle$en {
	_Translations$settings$logging$trackOpStyle$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '跟踪 Run / S&P 通联方式';
	@override String get never => '从不';
	@override String get keyer => '使用键控器时';
	@override String get always => '始终';
}

// Path: settings.logging.trackOpStyleDescription
class _Translations$settings$logging$trackOpStyleDescription$zh extends Translations$settings$logging$trackOpStyleDescription$en {
	_Translations$settings$logging$trackOpStyleDescription$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get never => '当前不跟踪您是 Run 还是 S&P';
	@override String get keyer => '当前在操作中一旦您发送消息，或自行选择 Run 或 S&P，即开始跟踪';
	@override String get always => '当前跟踪您是 Run 还是 S&P，并记录在每个通联上';
}

// Path: settings.logging.alwaysShowStyle
class _Translations$settings$logging$alwaysShowStyle$zh extends Translations$settings$logging$alwaysShowStyle$en {
	_Translations$settings$logging$alwaysShowStyle$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '始终显示 Run/S&P 指示';
	@override String get descriptionOn => '当前在 Run 或 S&P 时都显示';
	@override String get descriptionOff => '当前仅在 Run 时显示';
}

// Path: settings.logging.autoAdvanceFields
class _Translations$settings$logging$autoAdvanceFields$zh extends Translations$settings$logging$autoAdvanceFields$en {
	_Translations$settings$logging$autoAdvanceFields$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '字段自动跳转';
	@override String get description => '输入完整值后自动跳到下一字段，仅限部分字段（标有 *）';
}

// Path: settings.logging.defaultReport
class _Translations$settings$logging$defaultReport$zh extends Translations$settings$logging$defaultReport$en {
	_Translations$settings$logging$defaultReport$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '默认报告——电话';
	@override String get description => '在 SSB、FM 或 AM 下，发送或接收留空时使用';
}

// Path: settings.logging.defaultReportCW
class _Translations$settings$logging$defaultReportCW$zh extends Translations$settings$logging$defaultReportCW$en {
	_Translations$settings$logging$defaultReportCW$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '默认报告——CW 和数据';
	@override String get description => '在 CW、RTTY 及其他数据模式下，发送或接收留空时使用';
}

// Path: settings.logging.defaultReportFT8
class _Translations$settings$logging$defaultReportFT8$zh extends Translations$settings$logging$defaultReportFT8$en {
	_Translations$settings$logging$defaultReportFT8$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '默认报告——FT8 和弱信号模式';
	@override String get description => '在 FT8、FT4、JS8、Q65 及 JT 系列模式下，发送或接收留空时使用';
}

// Path: settings.logging.numbersRow
class _Translations$settings$logging$numbersRow$zh extends Translations$settings$logging$numbersRow$en {
	_Translations$settings$logging$numbersRow$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '数字行';
	@override String get description => '记录时在键盘上方显示一行数字键';
}

// Path: settings.logging.numbersRowExtra
class _Translations$settings$logging$numbersRowExtra$zh extends Translations$settings$logging$numbersRowExtra$en {
	_Translations$settings$logging$numbersRowExtra$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '斜杠和句点键';
	@override String get description => '添加一个随上下文变化的键：呼号时为“/”，数字时为“.”';
}

// Path: settings.logging.numbersRowVibrate
class _Translations$settings$logging$numbersRowVibrate$zh extends Translations$settings$logging$numbersRowVibrate$en {
	_Translations$settings$logging$numbersRowVibrate$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '按键时振动';
	@override String get description => '点击数字键时提供触感反馈';
}

// Path: settings.catServer.protocolOpts
class _Translations$settings$catServer$protocolOpts$zh extends Translations$settings$catServer$protocolOpts$en {
	_Translations$settings$catServer$protocolOpts$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get off => '已禁用';
	@override String get rigctld => 'Hamlib rigctld';
	@override String get flrig => 'flrig';
	@override String get hrd => 'Ham Radio Deluxe®';
	@override String get n3fjp => 'N3FJP';
}

// Path: settings.cluster.errors
class _Translations$settings$cluster$errors$zh extends Translations$settings$cluster$errors$en {
	_Translations$settings$cluster$errors$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get noCall => '没有可用于登录的操作员呼号';
	@override String get connectFailed => '该节点无法访问';
	@override String get needsPassword => '该节点要求输入密码，但没有已保存的密码';
	@override String get loginFailed => '该节点未接受登录';
	@override String get disconnected => '该节点关闭了连接';
	@override String get timeout => '该节点没有应答';
	@override String get off => '“连接到 Cluster”已关闭';
}

// Path: settings.radio.units
class _Translations$settings$radio$units$zh extends Translations$settings$radio$units$en {
	_Translations$settings$radio$units$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get ms => 'ms';
	@override String get kHz => 'kHz';
	@override String get kHzPerSecond => 'kHz/s';
	@override String get hz => 'Hz';
}

// Path: settings.radio.pttKey
class _Translations$settings$radio$pttKey$zh extends Translations$settings$radio$pttKey$en {
	_Translations$settings$radio$pttKey$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '用键盘控制 PTT';
	@override late final _Translations$settings$radio$pttKey$modes$zh modes = _Translations$settings$radio$pttKey$modes$zh._(_root);
	@override late final _Translations$settings$radio$pttKey$descriptions$zh descriptions = _Translations$settings$radio$pttKey$descriptions$zh._(_root);
	@override String get key => 'PTT 键';
	@override String get pill => 'TX';
	@override String get transmitting => '正在发射';
}

// Path: settings.radio.smartVfoSnap
class _Translations$settings$radio$smartVfoSnap$zh extends Translations$settings$radio$smartVfoSnap$en {
	_Translations$settings$radio$smartVfoSnap$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '智能 VFO 吸附';
	@override String get descriptionOn => '当前会在您停止转动旋钮后，将频率取整到合适的步进。仅限语音模式。';
	@override String get descriptionOff => '当前精确停留在您调谐到的频率。';
}

// Path: settings.radio.snapDebounce
class _Translations$settings$radio$snapDebounce$zh extends Translations$settings$radio$snapDebounce$en {
	_Translations$settings$radio$snapDebounce$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '智能吸附：稳定延迟';
	@override String get description => '旋钮需要停止多久才对频率取整。时间短则反应即时；时间长则为慢速调谐留出余地。';
}

// Path: settings.radio.snapLongMove
class _Translations$settings$radio$snapLongMove$zh extends Translations$settings$radio$snapLongMove$en {
	_Translations$settings$radio$snapLongMove$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '智能吸附：长距离移动';
	@override String get description => '移动距离达到此值时，无论最后转得多慢，频率都会取整到整 kHz。';
}

// Path: settings.radio.snapMinMove
class _Translations$settings$radio$snapMinMove$zh extends Translations$settings$radio$snapMinMove$en {
	_Translations$settings$radio$snapMinMove$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '智能吸附：最小移动';
	@override String get description => '移动距离小于此值时不对频率取整，微调不受影响。';
}

// Path: settings.radio.snapMinSpeed
class _Translations$settings$radio$snapMinSpeed$zh extends Translations$settings$radio$snapMinSpeed$en {
	_Translations$settings$radio$snapMinSpeed$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '智能吸附：最慢移动';
	@override String get description => '旋钮转动速度低于此值时不对频率取整，长距离移动除外。';
}

// Path: settings.radio.enterSends
class _Translations$settings$radio$enterSends$zh extends Translations$settings$radio$enterSends$en {
	_Translations$settings$radio$enterSends$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get pillOff => 'ESM 关';
	@override String get pillRun => 'ESM Run';
	@override String get pillSp => 'ESM S&P';
	@override String get field => 'Enter 发送消息';
	@override String get off => '关闭';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
	@override String semantics({required Object state}) => 'Enter 发送消息：${state}。点击更改。';
}

// Path: settings.radio.keyerSpeed
class _Translations$settings$radio$keyerSpeed$zh extends Translations$settings$radio$keyerSpeed$en {
	_Translations$settings$radio$keyerSpeed$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '键控器速度';
	@override String get unit => 'WPM';
	@override String pill({required Object wpm}) => '${wpm} wpm';
}

// Path: settings.radio.cwMessages
class _Translations$settings$radio$cwMessages$zh extends Translations$settings$radio$cwMessages$en {
	_Translations$settings$radio$cwMessages$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => 'CW 键控器消息';
	@override String get notSupported => '当前电台不支持 CW 键控';
	@override String key({required Object n}) => 'M${n}';
	@override String messageTitle({required Object n}) => '消息 ${n}';
	@override String get labelField => '标签';
	@override String labelKey({required Object n}) => 'F${n} 标签';
	@override String get details => '详情';
	@override String get empty => '（空）';
	@override String get sets => '消息组';
	@override String get setDefault => '默认';
	@override String get setPota => 'POTA';
	@override String get setEsm => 'ESM 消息';
	@override String get setSaved => '我的消息';
	@override String get setsTitle => 'CW 消息组';
	@override String get manageSets => '管理 CW 消息组…';
	@override String get fileLabel => 'Ham2K CW 消息组';
	@override String get fileStem => 'CW 消息';
	@override String get repeat => '重复消息 1';
	@override String get repeatShort => '重复 M1';
	@override String get cooldown => '重复前的冷却时间';
	@override String cooldownSeconds({required Object n}) => '${n} 秒';
	@override String get repeatWait => '正在重复';
	@override String get keyboard => '输入即发送';
	@override String get keyboardField => '输入即发送';
	@override String get help => '帮助';
	@override String get helpTitle => '编写 CW 消息';
	@override String get helpIntro => '消息可以使用模板，支持以下值：';
	@override String get helpOpCall => '您的呼号';
	@override String get helpQsoCall => '对方的呼号——在 // 堆栈中，是将要记录的那个呼号';
	@override String get helpQsoFullCall => '对方的呼号，前提是呼号有效；只有部分呼号时为空';
	@override String get helpQsoPartial => '部分呼号；已有完整的有效呼号时为空';
	@override String get helpQsoNextCall => '在 // 堆栈中，下一个将被选中记录的呼号，前提是它是完整的有效呼号';
	@override String get helpQsoNextPartial => '在 // 堆栈中，记录当前通联后的下一个部分呼号';
	@override String get helpQsoName => '对方的名字，以输入的为准，否则取自查询结果';
	@override String get helpQsoState => '对方的州，以输入的为准，否则取自查询结果';
	@override String get helpKeyerMsg => '在另一条消息中插入消息 1 实际发送的内容。适用于消息 1 到 8';
	@override String get helpQsoRst => '您发送的报告';
	@override String get helpQsoSerial => '您的序号，用于需要发送序号的竞赛';
	@override String get helpPad => '用零补足到指定位数：7 发送为 007';
	@override String get helpCut => '缩写数字，T 代表 0，N 代表 9：599 发送为 5NN';
	@override String get helpCutDigits => '在引号中指定要缩写的数字——0 为 T，1 为 A，5 为 E，9 为 N';
	@override String get helpFullExample => '完整示例：';
	@override String get helpExample => '发送 W1AW 5NN TT7';
	@override String get helpEsmIntro => '开启“Enter 发送消息”后，按 Enter 会像 N1MM 那样按功能键发送对应的消息。ESM 消息组初始包含以下内容：';
	@override String get helpEsmCq => 'Run 时，呼号字段为空时按 Enter 呼叫 CQ';
	@override String get helpEsmExchange => '您的交换：Run 时在对方呼号之后发送，S&P 时在对方回答之后发送';
	@override String get helpEsmThanks => '致谢，在通联记录之后发送：qso 是刚记录的通联，next 是下一个通联';
	@override String get helpEsmMyCall => 'S&P 时，向您回答的台站发送您的呼号';
	@override String get helpEsmHisCall => 'Run 时，在您的交换之前发送对方的呼号';
	@override String get helpEsmAgain => '完全没有抄收到对方的交换时，请对方重发';
	@override String get helpEsmStackThanks => '建议用于 // 堆栈的 F3：先致谢，再呼叫堆栈中的下一个台站并发送您的交换，或回问部分呼号（TU KR?）；堆栈已空时只发 TU';
}

// Path: settings.radio.keyerControl
class _Translations$settings$radio$keyerControl$zh extends Translations$settings$radio$keyerControl$en {
	_Translations$settings$radio$keyerControl$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get label => '键控器';
	@override String get cw => 'WPM';
	@override String cwSpeed({required Object wpm}) => '${wpm} WPM';
	@override String get voice => '语音';
}

// Path: settings.radio.voiceMessages
class _Translations$settings$radio$voiceMessages$zh extends Translations$settings$radio$voiceMessages$en {
	_Translations$settings$radio$voiceMessages$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '语音键控器消息';
	@override String get notSupported => '当前电台不支持语音消息';
	@override String key({required Object n}) => 'M${n}';
	@override String message({required Object n}) => '消息 ${n}';
	@override String messageTitle({required Object n}) => '语音存储 ${n}';
	@override String get labelField => '标签';
	@override String labelKey({required Object n}) => '语音存储 ${n} 标签';
	@override String durationSeconds({required Object n}) => '${n} s';
	@override String get emptyOnRadio => '空';
	@override String get notMeasured => '未知长度';
	@override String get recordButton => '录制';
	@override String get stopButton => '停止';
	@override String get repeat => '重复消息 1';
	@override String recordHelpTitle({required Object model}) => '${model} 说明：';
	@override String namedOnDevice({required Object device}) => '这些语音存储位于 ${device} 的电台中。它们的名称和长度属于该设备。';
	@override String get namedOnRadio => '保存在电台中，电台的其他客户端也能看到。';
	@override String get recordHelpYaesuDvs => '等待电台上出现 [REC] 指示，然后按住 PTT 按钮录制您的消息。松开 PTT 之前，请先按此应用中的停止按钮结束录制，以免录入多余的咔嗒声。';
	@override String get recordHelpFt891 => '等待 [REC] 指示至少闪烁四次，然后按住 PTT 按钮录制您的消息。松开 PTT 之前，请先按此应用中的停止按钮结束录制，以免录入多余的咔嗒声。';
	@override String get recordHelpK3 => '调整 MIC 增益，使语音峰值时 ALC 显示 5 格。短按 REC（切勿按 PTT），再按 M1–M4，说话，然后短按 REC 停止。按住 REC 可在电台的两个存储组之间切换。';
	@override String get pill => '语音';
	@override String play({required Object n}) => '播放语音存储 ${n}';
	@override String get stop => '停止';
	@override String record({required Object n}) => '录制语音存储 ${n}';
	@override String get stopRecording => '停止录音';
	@override String get playing => '正在播放…';
	@override String get recording => '正在录音…';
	@override String recordingMemory({required Object label}) => '正在录制 ${label}';
	@override String get doubtful => '电台播放了吗？它马上就报告空闲了。';
	@override String get recordOnRadio => '语音存储必须在电台上直接录制。';
	@override String get sets => '消息组';
	@override String get soundFilesSet => '此电脑上的声音文件';
	@override String get openFileButton => '打开文件';
	@override String deleteSetConfirm({required Object name}) => '删除 ${name} 及其录音？无法撤销。';
	@override String get setsTitle => '语音消息组';
	@override String get manageSets => '管理语音消息组…';
	@override String get fileLabel => 'Ham2K 语音消息组';
	@override String get fileStem => '语音消息';
	@override String get output => '音频发送到';
	@override String outputFor({required Object radio}) => '电台 ${radio} 的音频发送到';
	@override String get input => '录音来源';
	@override String get outputRadio => '通过网络发送到电台';
	@override String get inputDefault => '系统默认';
	@override String get pickDevice => '选择声音设备';
	@override String deviceMissing({required Object name}) => '${name}（未连接）';
	@override String get lead => 'PTT 按下延迟';
	@override String get tail => 'PTT 释放延迟';
	@override String millis({required Object n}) => '${n} ms';
	@override String get listenButton => '试听';
	@override String get notRecorded => '未录制';
	@override String get unplayable => '无法播放此文件';
	@override String get problemNoOutput => '播放消息前，请先选择向电台输送音频的声音设备。';
	@override String get problemOutputMissing => '向电台输送音频的声音设备未连接。';
	@override String get problemInputMissing => '录音设备未连接。';
	@override String get problemDeviceFailed => '无法打开声音设备。';
	@override String get problemNotRecorded => '该消息尚无录音。';
	@override String get problemRecordingSilent => '录音设备没有录到任何声音，因此消息保持原样。请检查输入，并确认此应用已获准使用麦克风。';
	@override String get problemRadioAudioUnavailable => '电台目前不接收来自此应用的音频。这需要与电台建立网络连接。';
	@override String get problemSourceRefused => '电台没有把发射音频切换到此应用，因此消息已停止。请将电台设置为发射此应用的音频。';
	@override String get problemCannotKey => '此电台无法通过 CAT 控制发射，因此电脑无法向它播放消息。';
	@override String get problemUnplayable => '该消息的文件不是此应用能播放的声音文件。请使用 WAV、FLAC 或 MP3 文件，或重新录制。';
	@override String get problemRecordingFailed => '录音中途中断，因此消息保持原样。请检查录音设备是否仍然连接，以及磁盘是否有足够空间。';
	@override String get problemFileFailed => '录音无法保存到该消息的位置，因此消息保持原样。';
	@override String problemWordsMissing({required Object words}) => '该消息需要您尚未录制的词语：${words}。';
	@override String problemTemplateFailed({required Object error}) => '该消息的模板有问题：${error}';
	@override String get problemNoOperation => '用您的词语说出的消息需在操作或追逐中播放，因为那里才有相应的通联。';
	@override String get problemNothingSaid => '该消息对此通联没有可说的内容。';
	@override String get templateField => '用我的词语说出';
	@override String get templateHelp => '留空则播放录音。否则，消息会用您录制的词语说出，并按每个通联填入以下值：';
	@override String get help => '帮助';
	@override String get helpTitle => '用您的词语说出消息';
	@override String get helpFullExample => '一条完整的消息：';
	@override String get helpExample => '对方的呼号、对方的报告，以及您录制的“QSL?”';
	@override String get playOnRadio => '在电台上播放';
	@override String get templateHelpCall => '对方的呼号';
	@override String get templateHelpReport => '您给对方的报告';
	@override String get templateHelpMessage => '消息 2 的录音，按原样播放';
	@override String get voiced => '用您的词语说出';
	@override String willSay({required Object words}) => '将说：${words}';
	@override String willSayMissing({required Object words}) => '尚未录制：${words}';
	@override String get previewNoOperation => '打开一个操作，即可查看它会说什么。';
	@override String get wordsDescription => '用您自己的声音说出呼号、数字等。';
}

// Path: settings.radio.voiceWords
class _Translations$settings$radio$voiceWords$zh extends Translations$settings$radio$voiceWords$en {
	_Translations$settings$radio$voiceWords$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '词语录音';
	@override String get callField => '操作员的词语';
	@override String get intro => '每个词或数字连续快速录三遍，就像您念呼号时那样。较长的短语只录一遍。可以再录一次，最多五次，消息会混用这些录音，因此每次听起来都不一样。';
	@override String get recordAnother => '再录一次';
	@override String reading({required Object n}) => '录音 ${n}';
	@override String takeOpening({required Object n}) => '第一遍 ${n}';
	@override String takeMiddle({required Object n}) => '中间一遍 ${n}';
	@override String takeClosing({required Object n}) => '最后一遍 ${n}';
	@override String get deleteReading => '删除录音';
	@override String deleteReadingTitle({required Object word}) => '删除“${word}”的这段录音？';
	@override String get recordAll => '全部录制';
	@override String get deleteAll => '全部删除';
	@override String deleteAllTitle({required Object call}) => '删除 ${call} 的所有录音？';
	@override String get recordAllIntro => '像在空中通联时那样读出每一项，然后停止。您说的每个词会单独回放：可以采用并继续下一个，或重新录制。';
	@override String recordAllSet({required Object n, required Object missing, required Object total}) => '第 ${n} 组：还有 ${missing} / ${total} 待录制';
	@override String get recordAllDone => '每个词的每一遍都已录满五次。';
	@override String get reRecord => '重新录制（退格键）';
	@override String get acceptNext => '下一个（空格键）';
	@override String get recordSpace => '录制（空格键）';
	@override String get stopSpace => '停止（空格键）';
	@override String get skip => '跳过';
	@override String get splitWordCount => '未能找到其中的每个词。请再读一遍，稍微清楚一些。';
	@override String recordingOne({required Object word}) => '请说“${word} ${word} ${word}”，然后按停止。';
	@override String recordingOnce({required Object words}) => '请说“${words}”，然后按停止。';
	@override String get notRecorded => '未录制';
	@override String get addPhrase => '添加短语';
	@override String get phraseField => '短语，按您在消息中的写法';
	@override String get deletePhrase => '删除短语';
	@override String get tryField => '试说';
	@override String get pauseLetters => '字母间停顿';
	@override String get pauseWords => '词语间停顿';
	@override String pauseValue({required Object ms}) => '${ms} ms';
	@override String get speed => '速度';
	@override String speedValue({required Object speed}) => '${speed}×';
	@override String get advancedSettings => '高级设置';
	@override String get splitSilent => '录音没有声音。';
	@override String get splitNotThreeTakes => '未能找到三遍读音。请把这个词连着说三遍，然后重试。';
	@override String get splitLineCount => '未能在录音中找到每个词。请每个词读三遍，词与词之间换一口气。';
	@override String get splitLinesTooClose => '无法区分各个词。请在词与词之间多停顿一会儿。';
}

// Path: settings.radio.avoidZeroBeat
class _Translations$settings$radio$avoidZeroBeat$zh extends Translations$settings$radio$avoidZeroBeat$en {
	_Translations$settings$radio$avoidZeroBeat$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '避免在 Spot 上零拍';
	@override String get descriptionOn => '当前连接电台时会调谐到偏离 CW Spot 几 Hz 的位置，以免所有回答的人都在同一个音调上呼叫。';
	@override String get descriptionOff => '当前精确调谐到 Spot 的频率。';
}

// Path: settings.radio.zeroBeatRange
class _Translations$settings$radio$zeroBeatRange$zh extends Translations$settings$radio$zeroBeatRange$en {
	_Translations$settings$radio$zeroBeatRange$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '零拍：规避范围';
	@override String get description => '落点偏离 Spot 频率多远，两侧均可。偏移量绝不会接近零——否则又成了零拍。';
}

// Path: settings.map.style
class _Translations$settings$map$style$zh extends Translations$settings$map$style$en {
	_Translations$settings$map$style$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '地图样式';
}

// Path: settings.map.showCallsigns
class _Translations$settings$map$showCallsigns$zh extends Translations$settings$map$showCallsigns$en {
	_Translations$settings$map$showCallsigns$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '显示呼号';
	@override String get description => '每个通联显示为带呼号的胶囊标签，颜色与其波段一致';
}

// Path: settings.map.showGrayline
class _Translations$settings$map$showGrayline$zh extends Translations$settings$map$showGrayline$en {
	_Translations$settings$map$showGrayline$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '显示灰线';
	@override String get description => '为地球的夜半球加上阴影，晨昏区以渐变显示';
}

// Path: settings.map.movement
class _Translations$settings$map$movement$zh extends Translations$settings$map$movement$en {
	_Translations$settings$map$movement$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '地图移动';
	@override String get zoomLine => '缩放到当前 QSO 的连线';
	@override String get zoomLocation => '缩放到当前 QSO 的位置';
	@override String get centerLine => '以当前 QSO 的连线为中心';
	@override String get centerLocation => '以当前 QSO 的位置为中心';
	@override String get none => '不改变地图视图';
}

// Path: settings.map.framing
class _Translations$settings$map$framing$zh extends Translations$settings$map$framing$en {
	_Translations$settings$map$framing$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '地图显示范围';
	@override String get allQsos => '范围包含所有 QSO';
	@override String get country => '范围适配我方所在国家';
	@override String get continent => '范围适配我方所在大洲';
	@override String get world => '显示整个世界';
	@override String get none => '不改变地图视图';
}

// Path: settings.map.styleOpts
class _Translations$settings$map$styleOpts$zh extends Translations$settings$map$styleOpts$en {
	_Translations$settings$map$styleOpts$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get automatic => '自动';
	@override String get liberty => 'Liberty';
	@override String get bright => 'Bright';
	@override String get positron => 'Positron';
	@override String get voyager => 'Voyager';
	@override String get darkMatter => 'Dark Matter';
}

// Path: settings.privacy.shareAppData
class _Translations$settings$privacy$shareAppData$zh extends Translations$settings$privacy$shareAppData$en {
	_Translations$settings$privacy$shareAppData$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '分享应用使用数据';
	@override String get descriptionOn => '当前分享使用情况、配置、崩溃和性能数据，帮助我们改进应用';
	@override String get descriptionOff => '当前应用使用数据保持私密。\nHam2K 团队将无法检测崩溃或其他问题。';
}

// Path: settings.privacy.shareOpData
class _Translations$settings$privacy$shareOpData$zh extends Translations$settings$privacy$shareOpData$en {
	_Translations$settings$privacy$shareOpData$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '共享操作数据';
	@override String get descriptionOn => '当前公开并与其他用户共享部分操作数据';
	@override String get descriptionOff => '当前操作数据保持私密';
}

// Path: settings.station.models
class _Translations$settings$station$models$zh extends Translations$settings$station$models$en {
	_Translations$settings$station$models$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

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
	@override String get yaesuGeneric => 'Yaesu - 通用';
	@override String get icomGeneric => 'Icom - 通用';
	@override String get kenwoodGeneric => 'Kenwood - 通用';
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
	@override String get elecraftGeneric => 'Elecraft - 通用';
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
	@override String get rigctld => '通过 rigctld 控制的电台';
	@override String get rigctldNodeName => '我的电台（通过 rigctld）';
	@override String get flrig => '通过 flrig 控制的电台';
	@override String get flrigNodeName => '我的电台（通过 flrig）';
	@override String get hrd => '通过 Ham Radio Deluxe® 控制的电台';
	@override String get hrdNodeName => '我的电台（通过 HRD）';
	@override String get n3fjp => '通过 N3FJP 控制的电台';
	@override String get n3fjpNodeName => '我的电台（通过 N3FJP）';
	@override String get commander => '通过 DXLab Commander 控制的电台';
	@override String get commanderNodeName => '我的电台（通过 Commander）';
	@override String get antenna => '天线';
	@override String get key => 'CW 电键';
	@override String get midiController => 'MIDI 控制器';
	@override String get winkeyer => 'WinKeyer';
	@override String get nmeaGps => 'GPS 接收机';
	@override String get gpsd => 'gpsd';
	@override String get placeholderRadio => '模拟电台';
	@override String get placeholderRadioNodeName => '模拟电台';
	@override String get simulatedRotator => '模拟旋转器';
	@override String get simulatedSwitch => '模拟天线开关';
	@override String get antennaGenius => '4O3A Antenna Genius';
	@override String get sierraCoax => 'Sierra Radio CX-1 同轴开关';
	@override String get gs232a => 'Yaesu GS-232A 旋转器接口';
	@override String get pstRotator => 'PstRotator（UDP 控制）';
	@override String get buddihex => 'BuddiHex 桅杆旋转器（MastWerks）';
	@override String get rotctld => 'Hamlib rotctld';
	@override String get everywareServer => 'Green Heron Everyware 服务器';
	@override String get everywareRotor => 'Green Heron Everyware 旋转器';
	@override String get everywareSwitch => 'Green Heron Everyware 开关';
	@override String get everywareDirectional => 'Green Heron Everyware 定向开关';
	@override String get otrsp => 'SO2R 切换器（OTRSP）';
	@override String get rigSelectPro => 'DX Engineering RigSelect Pro';
	@override String get ycccSo2r => 'YCCC SO2R Box';
	@override String get so2rduino => 'SO2Rduino';
	@override String get rtlSdr => 'RTL-SDR';
	@override String get nesdr => 'Nooelec NESDR';
	@override String get sdrplay => 'SDRplay RSP';
	@override String get airspy => 'Airspy R2 / Mini';
	@override String get airspyHf => 'Airspy HF+';
	@override String get spyServer => 'SpyServer（任意接收机）';
	@override String get speExpert => 'SPE Expert 1.3K-FA, 1.5K-FA, 2K-FA';
	@override String get speExpertNode => 'SPE Expert';
}

// Path: settings.station.transports
class _Translations$settings$station$transports$zh extends Translations$settings$station$transports$en {
	_Translations$settings$station$transports$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get network => '网络/WiFi';
	@override String get networkListen => '网络/WiFi（传入）';
	@override String get tci => 'TCI';
	@override String get secureNetwork => '安全网络/WiFi';
	@override String get usbSerial => 'USB 串口';
	@override String get wifi => '网络/WiFi';
	@override String get bluetoothSerial => '蓝牙串口';
	@override String get bleSerial => '低功耗蓝牙';
	@override String get serialTcp => 'TCP 串口';
	@override String get placeholder => '占位';
	@override String get usb => 'USB';
	@override String get everywareServer => '通过其 Everyware 服务器';
}

// Path: settings.station.systemLocation
class _Translations$settings$station$systemLocation$zh extends Translations$settings$station$systemLocation$en {
	_Translations$settings$station$systemLocation$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get windows => 'Windows 定位服务';
	@override String get macos => 'macOS 定位服务';
	@override String get linux => 'Linux 定位服务';
	@override String get browser => '浏览器位置';
	@override String get device => '设备位置';
}

// Path: settings.station.antennaTypes
class _Translations$settings$station$antennaTypes$zh extends Translations$settings$station$antennaTypes$en {
	_Translations$settings$station$antennaTypes$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get dipole => '偶极天线';
	@override String get vertical => '垂直天线';
	@override String get yagiBeam => '八木 / 定向天线';
	@override String get loop => '环形天线';
	@override String get longWire => '长线 / EFHW';
	@override String get otherType => '其他';
}

// Path: settings.station.keyTypes
class _Translations$settings$station$keyTypes$zh extends Translations$settings$station$keyTypes$en {
	_Translations$settings$station$keyTypes$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get straight => '手键';
	@override String get sideswiper => '侧摆键';
	@override String get bug => 'Bug 键（机械半自动）';
	@override String get fullyAutomatic => '全自动键控器';
	@override String get singlePaddle => '单桨键';
	@override String get dualPaddle => '双桨键';
	@override String get computerDriven => '电脑驱动';
	@override String get otherType => '其他';
}

// Path: settings.station.midi
class _Translations$settings$station$midi$zh extends Translations$settings$station$midi$en {
	_Translations$settings$station$midi$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get name => '名称';
	@override String get device => '设备';
	@override String get deviceNone => '请选择设备';
	@override String deviceMissing({required Object name}) => '${name}（未连接）';
	@override String get statusConnected => '已连接';
	@override String get statusWaiting => '未连接——请插上或开启它';
	@override String get statusNoDevice => '请选择此控制器对应的设备';
	@override String get statusUnavailable => '此设备上无法使用 MIDI';
	@override String statusFailed({required Object message}) => '无法打开：${message}';
	@override String get lastMessage => '最近一条消息';
	@override String get lastNone => '拨动一个控件，查看它发送的内容';
	@override String get notMapped => '未映射';
	@override String shortcut({required Object command}) => '快捷键 ${command}';
	@override String get sectionRadioA => '电台 A';
	@override String get sectionRadioB => '电台 B';
	@override String get radioBNeedsSo2r => '电台 B 的控件仅在 SO2R 开启时有效。';
	@override String get sectionKeying => '消息';
	@override String get learn => '学习';
	@override String get learning => '拨动一个控件…';
	@override String get clear => '清除';
	@override String get unmapped => '—';
	@override String get needsButton => '需要按钮或打击垫——请换一个';
	@override String get needsEncoder => '需要发送 CC 的旋钮——请换一个';
	@override String get needsFader => '需要旋钮或推子——请换一个';
	@override String get coding => '编码';
	@override late final _Translations$settings$station$midi$codings$zh codings = _Translations$settings$station$midi$codings$zh._(_root);
	@override String get step => '步进';
	@override String get stepCw => 'CW 步进';
	@override String get pttHold => '按住';
	@override String get pttToggle => '切换';
	@override String get pttMode => 'PTT 模式';
	@override String settingsFor({required Object target}) => '${target} 设置';
	@override late final _Translations$settings$station$midi$control$zh control = _Translations$settings$station$midi$control$zh._(_root);
	@override late final _Translations$settings$station$midi$targets$zh targets = _Translations$settings$station$midi$targets$zh._(_root);
	@override late final _Translations$settings$station$midi$ignored$zh ignored = _Translations$settings$station$midi$ignored$zh._(_root);
}

// Path: settings.station.amplifierWarnings
class _Translations$settings$station$amplifierWarnings$zh extends Translations$settings$station$amplifierWarnings$en {
	_Translations$settings$station$amplifierWarnings$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get amplifierAlarm => '功放告警';
	@override String get noAntenna => '未选择天线';
	@override String get antennaSwr => '天线 SWR 过高';
	@override String get noBand => '无有效波段';
	@override String get powerLimit => '超出功率限制';
	@override String get overheating => '过热';
	@override String get tunerUnavailable => '天调不可用';
	@override String get tuningWithoutPower => '无功率调谐';
	@override String get tunerBypassed => '天调已旁路';
	@override String get heldByRemote => '被远程保持开机';
	@override String get combinerOverheating => '合成器过热';
	@override String get combinerFault => '合成器故障';
	@override String get generic => '警告';
}

// Path: settings.station.amplifierAlarms
class _Translations$settings$station$amplifierAlarms$zh extends Translations$settings$station$amplifierAlarms$en {
	_Translations$settings$station$amplifierAlarms$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get swr => 'SWR 超限';
	@override String get protection => '保护已触发';
	@override String get overdrive => '输入过激励';
	@override String get overheating => '过热';
	@override String get combinerFault => '合成器故障';
	@override String get generic => '已触发';
}

// Path: operation.layout.panels.weatherConditions
class _Translations$operation$layout$panels$weatherConditions$zh extends Translations$operation$layout$panels$weatherConditions$en {
	_Translations$operation$layout$panels$weatherConditions$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get unknown => '未知';
	@override String get sunny => '晴';
	@override String get clear => '晴朗';
	@override String get mainlySunny => '大部晴';
	@override String get mainlyClear => '大部晴朗';
	@override String get partlyCloudy => '局部多云';
	@override String get cloudy => '多云';
	@override String get foggy => '有雾';
	@override String get rimeFog => '雾凇';
	@override String get lightDrizzle => '小毛毛雨';
	@override String get drizzle => '毛毛雨';
	@override String get heavyDrizzle => '大毛毛雨';
	@override String get lightFreezingDrizzle => '轻度冻毛毛雨';
	@override String get freezingDrizzle => '冻毛毛雨';
	@override String get lightRain => '小雨';
	@override String get rain => '雨';
	@override String get heavyRain => '大雨';
	@override String get lightFreezingRain => '轻度冻雨';
	@override String get freezingRain => '冻雨';
	@override String get lightSnow => '小雪';
	@override String get snow => '雪';
	@override String get heavySnow => '大雪';
	@override String get snowGrains => '米雪';
	@override String get lightShowers => '小阵雨';
	@override String get showers => '阵雨';
	@override String get heavyShowers => '强阵雨';
	@override String get lightSnowShowers => '小阵雪';
	@override String get snowShowers => '阵雪';
	@override String get thunderstorm => '雷暴';
	@override String get lightThunderstormsWithHail => '弱雷暴伴冰雹';
	@override String get thunderstormWithHail => '雷暴伴冰雹';
}

// Path: settings.radio.pttKey.modes
class _Translations$settings$radio$pttKey$modes$zh extends Translations$settings$radio$pttKey$modes$en {
	_Translations$settings$radio$pttKey$modes$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get off => '否';
	@override String get toggle => '切换';
	@override String get hold => '按住';
}

// Path: settings.radio.pttKey.descriptions
class _Translations$settings$radio$pttKey$descriptions$zh extends Translations$settings$radio$pttKey$descriptions$en {
	_Translations$settings$radio$pttKey$descriptions$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get off => '键盘不控制电台发射。';
	@override String get toggle => '在电话模式下，按 PTT 键使电台发射，再按一次停止发射。一分钟后会自动停止发射。';
	@override String get hold => '在电话模式下，按住 PTT 键期间电台发射，最长一分钟。';
}

// Path: settings.station.midi.codings
class _Translations$settings$station$midi$codings$zh extends Translations$settings$station$midi$codings$en {
	_Translations$settings$station$midi$codings$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get relative => '相对（自动）';
	@override String get twos => '相对（二进制补码）';
	@override String get offset64 => '相对（偏移 64）';
	@override String get sign => '相对（符号位）';
	@override String get absolute => '绝对旋钮';
}

// Path: settings.station.midi.control
class _Translations$settings$station$midi$control$zh extends Translations$settings$station$midi$control$en {
	_Translations$settings$station$midi$control$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String cc({required Object number, required Object channel}) => 'CC ${number} · 通道 ${channel}';
	@override String note({required Object number, required Object channel}) => '音符 ${number} · 通道 ${channel}';
	@override String pb({required Object channel}) => '弯音 · 通道 ${channel}';
}

// Path: settings.station.midi.targets
class _Translations$settings$station$midi$targets$zh extends Translations$settings$station$midi$targets$en {
	_Translations$settings$station$midi$targets$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get vfoCoarse => 'VFO 粗调';
	@override String get vfoFine => 'VFO 微调';
	@override String get ptt => 'PTT';
	@override String get power => '功率';
	@override String get wpm => '键控器速度';
	@override String get bandUp => '波段上调';
	@override String get bandDown => '波段下调';
	@override String get modeNext => '下一模式';
	@override String get passbandLow => '通带下沿';
	@override String get passbandHigh => '通带上沿';
	@override String get afGain => 'AF 增益';
	@override String get rfGain => 'RF 增益';
	@override String get mute => '静音';
	@override String message({required Object n}) => '消息 ${n}';
	@override String get stop => '停止发射';
}

// Path: settings.station.midi.ignored
class _Translations$settings$station$midi$ignored$zh extends Translations$settings$station$midi$ignored$en {
	_Translations$settings$station$midi$ignored$zh._(TranslationsZh root) : this._root = root, super.internal(root);

	final TranslationsZh _root; // ignore: unused_field

	// Translations
	@override String get noRadio => '无电台';
	@override String get so2rOff => 'SO2R 已关闭';
	@override String get dataMode => '未调到数字模式';
	@override String get noPtt => '此电台没有此应用可键控的 PTT';
	@override String get notPhone => '仅在电话模式下键控 PTT';
	@override String get keyedElsewhere => '已由别处键控——不作处理';
	@override String get unsupported => '电台不报告此项';
	@override String get noMovement => '未移动';
	@override String get muteNeedsAf => '此电台通过 AF 增益静音——请先拨动一次 AF 增益控件';
}

/// The flat map containing all translations for locale <zh>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsZh {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.save' => '保存',
			'common.ok' => '确定',
			'common.cancel' => '取消',
			'common.delete' => '删除',
			'common.create' => '创建',
			'common.error' => '错误',
			'common.close' => '关闭',
			'common.done' => '完成',
			'common.revert' => '恢复',
			'common.callsign' => '呼号',
			'common.clear' => '清除',
			'common.dismiss' => '忽略',
			'common.copyDetails' => '复制详情',
			'common.expand' => '展开',
			'common.collapse' => '收起',
			'common.list.pair' => ({required Object first, required Object second}) => '${first} 和 ${second}',
			'common.list.more' => ({required Object first, required Object rest}) => '${first}、${rest}',
			'onboarding.welcomeHeading' => '欢迎使用 Ham2K Power Logger！',
			'onboarding.welcomeBody' => '请回答几个问题，帮助我们更好地满足您的需求。',
			'onboarding.skip' => '跳过',
			'onboarding.kContinue' => '继续',
			'onboarding.back' => '返回',
			'onboarding.next' => '下一步',
			'onboarding.done' => '完成',
			'onboarding.callsignTitle' => '您的呼号是什么？',
			'onboarding.callsignBody' => '您需要持有业余无线电操作证书，此应用才对您有用',
			'onboarding.callsignLabel' => '操作员呼号',
			'onboarding.alreadyHaveAccount' => '已有账户？',
			'onboarding.foundSiblingTitle' => '链接现有账户？',
			'onboarding.foundSiblingBody' => ({required Object app}) => '我们在此设备上找到了 ${app}。将此应用链接到同一账户，您的呼号和日志就会同步过来。',
			'onboarding.foundPoloBody' => '我们在此设备上找到了旧版 Ham2K Portable Logger。将此应用链接到同一账户，您的呼号和日志就会同步过来。',
			'onboarding.foundSiblingsBody' => '我们在此设备上找到了其他 Ham2K 应用。将此应用链接到其中一个账户，您的呼号和日志就会同步过来。',
			'onboarding.linkWithApp' => ({required Object app}) => '与 ${app} 链接',
			'onboarding.linkWithPolo' => '与旧版中的账户链接',
			'onboarding.setUpFresh' => '全新设置',
			'onboarding.activitiesTitle' => '喜爱的活动',
			'onboarding.activitiesBody' => '您对以下热门激活项目感兴趣吗？',
			'onboarding.activitiesFooter' => '（更多选项请见设置）',
			'onboarding.activityPota' => 'Parks On The Air',
			'onboarding.activitySota' => 'Summits On The Air',
			'onboarding.activityWwff' => 'World Wide Flora & Fauna',
			'onboarding.syncTitle' => '云同步',
			'onboarding.syncBody' => 'Ham2K Log Filer 会在云端备份您的日志，并在您使用 Ham2K 应用的所有设备之间同步。',
			'onboarding.syncPricing' => '免费！不过付费订阅会让它更快。',
			'onboarding.syncLabel' => '启用云同步',
			'onboarding.syncOffWarning' => '警告：这会增加丢失操作数据的风险，例如设备崩溃或丢失时。',
			'onboarding.notNow' => '暂不',
			'onboarding.consentTitle' => '数据与隐私',
			'onboarding.consentUsageBody' => '为了帮助我们改进应用，我们希望收集性能、崩溃和应用使用数据。',
			'onboarding.consentUsageLabel' => '分享应用使用数据',
			'onboarding.consentOperationBody' => '某些功能可能会将您的操作数据共享给其他用户。您可以随时选择退出。',
			'onboarding.consentOperationLabel' => '共享操作数据',
			'onboarding.finishingSetupTitle' => '正在完成设置…',
			'onboarding.finishingSetup' => '正在下载参考数据…',
			'startScreen.credits' => '由 KI2D 和朋友们制作',
			'testerOverlay.tape' => '注意：施工中',
			'testerOverlay.warningTitle' => '此应用仍在开发中',
			'testerOverlay.warningBody' => '大多数功能还坑坑洼洼，到处都有绊脚的地方。请定期检查更新。',
			'testerOverlay.whatsNew' => ({required Object build}) => '构建 ${build} 的新内容',
			'testerOverlay.thanks' => '感谢您冒着丢失日志的风险来帮助我们改进此应用！',
			'extensionsPanel.categoryActivity' => '活动',
			'extensionsPanel.categoryAward' => '奖项',
			'extensionsPanel.categoryContest' => '竞赛',
			'extensionsPanel.categoryLookup' => '呼号查询',
			'extensionsPanel.categorySpots' => 'Spot 来源',
			'extensionsPanel.categoryDashboard' => '仪表盘面板',
			'extensionsPanel.categoryIntegration' => '集成',
			'extensionsPanel.categoryOther' => '其他扩展',
			'extensionsPanel.searchHint' => '搜索扩展',
			'extensionsPanel.applying' => '正在应用扩展更改，这可能需要一些时间…',
			'extensionsPanel.noMatches' => '没有与搜索匹配的扩展',
			'extensionsPanel.installFromFile' => '从文件安装…',
			'extensionsPanel.installVersion' => ({required Object version}) => '版本 ${version}',
			'extensionsPanel.screenshotLabel' => ({required Object n, required Object count}) => '截图 ${n} / ${count}',
			'extensionsPanel.aboutSection' => '关于此扩展',
			'extensionsPanel.moreScreenshots' => ({required Object count}) => '+${count}',
			'extensionsPanel.previousScreenshot' => '上一张截图',
			'extensionsPanel.nextScreenshot' => '下一张截图',
			'extensionsPanel.screenshotUnavailable' => '截图不可用',
			'extensionsPanel.canReach' => '此扩展可以访问',
			'extensionsPanel.canHoldConnection' => ({required Object host}) => '${host}，通过持续连接',
			'extensionsPanel.canHoldLocalConnection' => '本地网络上的设备，通过持续连接',
			'extensionsPanel.canHearProgram' => ({required Object program}) => '本地网络上的 ${program}，用于监听它发送的内容',
			'extensionsPanel.canSendProgram' => ({required Object program}) => '本地网络上的 ${program}，用于向它发送消息',
			'extensionsPanel.canHearAndSendProgram' => ({required Object program}) => '本地网络上的 ${program}，用于监听它发送的内容并向它发送消息',
			'extensionsPanel.canUseLocation' => '您的位置',
			'extensionsPanel.canReadRadio' => '您的电台、天线开关和旋转器，用于读取其设置',
			'extensionsPanel.canControlRadio' => '您的电台、天线开关和旋转器，用于控制它们并发射——调谐、功率、CW、语音存储、PTT、天线和指向',
			'extensionsPanel.canCommandRadioRaw' => '您的电台，用于以其自身协议向它发送任何命令——包括会发射或更改其设置的命令',
			'extensionsPanel.canReadCluster' => 'DX Cluster，以您的身份登录，用于读取它发送的内容',
			'extensionsPanel.canSpotCluster' => 'DX Cluster，以您的身份登录，用于以您的名义发布 Spot',
			'extensionsPanel.canCommandCluster' => 'DX Cluster，以您的身份登录，用于以您的名义向它发送任何命令',
			'extensionsPanel.canSetUserAgent' => '以自己的名称向服务器表明身份',
			'extensionsPanel.canChangeSettings' => '您的设置，用于通过其命令或自行更改其中任何一项；通过其命令还可更改开发者模式和实验功能',
			'extensionsPanel.canControlLayouts' => '您的布局，用于在布局之间切换、将面板置于最前，以及添加它自己的布局',
			'extensionsPanel.canControlTheme' => '应用的颜色，用于在它运行期间，在某个视图、布局或面板中用它的颜色覆盖您的颜色',
			'extensionsPanel.canDownloadAnyUrl' => '来自任意网址的数据文件，例如您提供给它的网址',
			'extensionsPanel.canChangeDraft' => '您正在记录的通联，用于在您输入时更改其任何字段，包括呼号',
			'extensionsPanel.canCapture' => '您捕获的 QSO，用于添加其他程序记录的通联，这些通联会加入接收它们的操作，并随这些程序的改动而更改或删除',
			'extensionsPanel.noCapabilities' => '它不请求应用之外的任何权限。',
			'extensionsPanel.sandboxNote' => '扩展在沙盒中运行：无法访问您的文件，网络访问也仅限于此处列出的范围。',
			'extensionsPanel.installAction' => '安装',
			'extensionsPanel.updateAction' => '更新',
			'extensionsPanel.installFailed' => '无法安装该扩展',
			'extensionsPanel.uninstallAction' => '移除',
			'extensionsPanel.uninstallTitle' => ({required Object name}) => '移除 ${name}？',
			'extensionsPanel.uninstallBody' => '此扩展及其设置将被移除。您的日志不受影响。',
			'extensionsPanel.installedMessage' => ({required Object name}) => '已安装 ${name}',
			'extensionsPanel.installDownloading' => '正在下载…',
			'extensionsPanel.installWaiting' => '正在等待安装…',
			'extensionsPanel.installInstalling' => '正在安装…',
			'extensionsPanel.installAwaitingApproval' => '正在等待您的批准…',
			'extensionsPanel.installAlreadyRunning' => ({required Object name}) => '${name} 已在安装中。',
			'extensionsPanel.updatedTo' => ({required Object version}) => '已更新到 ${version}',
			'extensionsPanel.installIncomplete' => ({required Object name}) => '${name} 的安装未完成。可能需要重新安装。',
			'extensionsPanel.uninstallFailed' => ({required Object name}) => '无法移除 ${name}',
			'extensionsPanel.installedFrom' => ({required Object source}) => '下载自 ${source}',
			'extensionsPanel.secretsTitle' => ({required Object name}) => '${name} 已保存的登录信息',
			'extensionsPanel.secretsQuestion' => ({required Object source, required Object name, required Object installedSource}) => '您正在从 ${source} 安装 ${name}，但您现有的版本来自 ${installedSource}。是否允许它访问您为该版本保存的登录信息和密码？',
			'extensionsPanel.secretsAllow' => '允许',
			'extensionsPanel.secretsRemove' => '移除它们',
			'extensionsPanel.sourceHam2k' => 'Ham2K 目录',
			'extensionsPanel.sourceFile' => '文件',
			'extensionsPanel.secretsNotRemoved' => ({required Object name}) => '无法全部移除 ${name} 已保存的登录信息，因此未安装。您现有的版本保持不变。',
			'extensionsPanel.secretsNotCarried' => ({required Object name}) => '无法将已保存的登录信息全部复制到 ${name}，因此未安装。它要替换的扩展保持不变。',
			'extensionsPanel.installSourceUnknown' => ({required Object name}) => '无法确定已安装的 ${name} 来自何处，因此未更新。',
			'extensionsPanel.downloadFailed' => ({required Object source, required Object status}) => '${source} 对该扩展返回了 ${status}。',
			'extensionsPanel.downloadTooLarge' => '该下载文件太大，不可能是扩展。',
			'extensionsPanel.downloadNotSecure' => '该下载被重定向到了不安全的位置。',
			'extensionsPanel.catalogLoading' => '正在加载目录…',
			'extensionsPanel.catalogUnreachable' => '无法访问目录',
			'extensionsPanel.builtIn' => '内置',
			'extensionsPanel.updateAvailableBadge' => '有更新可用',
			'extensionsPanel.updatesAvailableTitle' => '扩展更新',
			'extensionsPanel.updateAvailableFor' => ({required Object name}) => '${name} 有更新可用。',
			'extensionsPanel.updatesAvailable' => ({required Object names, required Object count}) => '${names} 及另外 ${count} 个扩展需要更新。',
			'extensionsPanel.updatesAvailableFor' => ({required Object names}) => '${names} 需要更新。',
			'extensionsPanel.pendingUpdatesSection' => '待处理的更新',
			'extensionsPanel.updateAllAction' => '全部更新',
			'extensionsPanel.updatesUnderWay' => '这些更新已在进行中。',
			'extensionsPanel.updatesNothingLeft' => '您的扩展均为最新版本。',
			'extensionsPanel.updatesNoticeAction' => '更多信息',
			'extensionsPanel.updateAllTitle' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '更新 ${count} 个扩展？', ), 
			'extensionsPanel.upgradeDoneTitle' => '您的扩展已就绪',
			'extensionsPanel.upgradeDoneBody' => '它们现在来自 Ham2K 扩展目录，因此无需等待应用新版本即可更新。',
			'extensionsPanel.upgradeDoneUnserved' => ({required Object names}) => '未升级：${names}。',
			'extensionsPanel.upgradeDoneRefused' => ({required Object names}) => '无法运行：${names}。',
			'extensionsPanel.upgradeDoneRefusedHint' => '它们仍已安装，并在 设置 › 扩展 中有标记——在那里更新即可恢复。',
			'extensionsPanel.upgradeDoneUnservedHint' => '目录中没有它们的直接替代品，请在目录中寻找能涵盖您所用功能的扩展。',
			'extensionsPanel.retiredQp' => 'QSO Party',
			'extensionsPanel.retiredStateparks' => '州立公园活动',
			'extensionsPanel.upgradeDoneMissing' => ({required Object count}) => '您有 ${count} 个扩展尚未下载。下次能访问扩展目录时会自动下载。',
			'extensionsPanel.runtimeDeadBody' => '您的扩展无法启动。重启应用应该可以恢复。',
			'extensionsPanel.refusedTitle' => '部分扩展无法运行',
			'extensionsPanel.upgradeBusyTitle' => '仍在设置中',
			'extensionsPanel.upgradeRuntimeDeadTitle' => '您的扩展未在运行',
			'extensionsPanel.restoreTitle' => '您的部分扩展缺失',
			'extensionsPanel.restoreBody' => '您安装的这些扩展不在此设备上。我们可以从 Ham2K 扩展目录重新下载：',
			'extensionsPanel.restoreFromFile' => '这些是从文件安装的。请从其文件重新安装，或忘记它们：',
			'extensionsPanel.restoreOtherCatalog' => '这些是从其他扩展目录安装的，因此此处无法获取：',
			'extensionsPanel.restoreForget' => '忘记',
			'extensionsPanel.restoreInstall' => '安装',
			'extensionsPanel.restoreLater' => '稍后',
			'extensionsPanel.restoreInstalling' => '正在安装您的扩展…',
			'extensionsPanel.restoreDoneTitle' => '您的扩展已恢复',
			'extensionsPanel.restoreDoneBody' => ({required Object names}) => '已重新安装：${names}。',
			'extensionsPanel.restorePartialTitle' => '部分扩展无法安装',
			'extensionsPanel.restoreFailed' => ({required Object names}) => '无法安装：${names}。下次打开应用时我们会再次提供。',
			'extensionsPanel.restoreBusyBody' => '应用仍在设置您的扩展。下次打开应用时我们会再次提供这些扩展。',
			'extensionsPanel.restoreRuntimeDeadBody' => '我们已重新安装，但您的扩展无法启动。重启应用应该可以恢复。',
			'extensionsPanel.revokedTitle' => ({required Object name}) => '${name} 已被撤回',
			'extensionsPanel.revokedBody' => '目录撤回了此版本，因此已将其禁用。',
			'extensionsPanel.forceDisabledTitle' => ({required Object name}) => '${name} 已被禁用',
			'extensionsPanel.forceDisabledBody' => 'Ham2K 暂时禁用了此扩展。',
			'extensionsPanel.replacedTitle' => ({required Object name}) => '${name} 已被替换',
			'extensionsPanel.replacedBody' => ({required Object replacement}) => '由 ${replacement} 取而代之。您可以在扩展中切换过去。',
			'extensionsPanel.replacedBy' => ({required Object name}) => '已被 ${name} 替换',
			'extensionsPanel.replacedByInstalled' => ({required Object name}) => '已被 ${name} 替换，而您已安装了它',
			'extensionsPanel.replaceAction' => '替换',
			'extensionsPanel.replaceInstalledBody' => ({required Object replacement}) => '它的设置将转移到您已安装的 ${replacement}。您的日志不受影响。',
			'extensionsPanel.downloadHashMismatch' => '该下载与目录描述的扩展不符。',
			'extensionsPanel.catalogVersionUnknown' => ({required Object key, required Object version}) => '目录中没有 ${key} 的 ${version} 版本。',
			'extensionsPanel.catalogLinkUnknown' => '该目录链接未指明扩展版本。',
			'extensionsPanel.catalogNoRelease' => ({required Object key}) => '目录中没有 ${key} 在该通道上的发布版本。',
			'extensionsPanel.installFromLink' => '从链接安装',
			'extensionsPanel.unstableReleaseWarning' => '这是不稳定版本，发布者尚未将其视为完成。它可能运行异常，并会持续接收不稳定版更新。',
			'extensionsPanel.assistantWarning' => '这是一个助手：它会观察您操作时的一举一动，并在未经请求的情况下据此采取行动。助手可以直接访问应用的设置，可以控制您的布局，还可以在操作期间打断您。请只安装来自您真正信任的来源的助手。',
			'extensionsPanel.bleedingReleaseWarning' => '这是前沿版本：仍在开发中，可能出错或丢失设置。它会持续接收前沿版更新。',
			'extensionsPanel.channelUnstable' => '不稳定',
			'extensionsPanel.channelBleeding' => '前沿',
			'extensionsPanel.followsUnstable' => '接收不稳定版和稳定版',
			'extensionsPanel.followsBleeding' => '接收前沿版、不稳定版和稳定版',
			'extensionsPanel.followStableAction' => '仅接收稳定版',
			'extensionsPanel.revokedBadge' => '已撤回',
			'extensionsPanel.forceDisabledBadge' => '已被 Ham2K 禁用',
			'extensionsPanel.refusedBadge' => '未加载',
			'extensionsPanel.downloadNotHttps' => '该下载未使用安全连接。',
			'extensionsPanel.downloadUnreachable' => ({required Object source}) => '无法连接到 ${source} 以获取该扩展。',
			'extensionsPanel.detailsAction' => '详情',
			'extensionsPanel.installedFromFile' => '安装自文件',
			'extensionsPanel.detailsWhatItDoes' => '提供以下支持',
			'extensionsPanel.installedPreloaded' => '预装',
			'extensionsPanel.hookAccount' => '账户登录',
			'extensionsPanel.hookCallNotes' => '呼号备注',
			'extensionsPanel.hookDataFile' => '离线数据',
			'extensionsPanel.hookExport' => '导出',
			'extensionsPanel.hookLookup' => '呼号查询',
			'extensionsPanel.hookScoring' => '计分',
			'extensionsPanel.hookSpots' => 'Spot',
			'extensionsPanel.hookHunting' => ({required Object program}) => '猎取 ${program}',
			'extensionsPanel.hookActivating' => ({required Object program}) => '激活 ${program}',
			'extensionsPanel.suggestedSection' => '推荐',
			'extensionsPanel.moreAvailableSection' => ({required Object count}) => '更多可用（${count}）',
			'home.newOperation' => '新操作',
			'home.stationCallsign' => '台站呼号',
			'home.titleOptional' => '标题（可选）',
			'home.emptyList' => '尚无操作。创建一个即可开始记录。',
			'home.quickLookup' => '快速查询',
			'home.nav.operations' => '操作',
			'home.nav.chase' => '追逐',
			'home.nav.logs' => '日志',
			'home.nav.maps' => '地图',
			'home.nav.settings' => '设置',
			'home.panels.operations' => '操作列表',
			'home.panels.operationsDescription' => '您的操作，最新的在前。',
			'home.panels.version' => '当前版本',
			'home.panels.versionDescription' => 'Ham2K 标志、此应用的名称以及您正在运行的构建。',
			'home.toggleNav' => '显示或隐藏导航标签',
			'home.logs.title' => '日志',
			'home.logs.titleFor' => '日志：',
			'home.logs.emptyCallsigns' => '尚未记录 QSO',
			'home.logs.emptyQsos' => ({required Object call}) => '没有 ${call} 的 QSO',
			'home.logs.mapNoSelection' => '选择一个 QSO 以在地图上查看',
			'home.logs.searchHint' => '搜索呼号或姓名',
			'home.logs.noSearchMatches' => '没有与搜索匹配的 QSO',
			'home.logs.readFailed' => '无法读取此日志',
			'home.logs.refreshFailed' => '无法刷新此日志，因此显示的是上次读取时的内容',
			'home.logs.exportStale' => '无法刷新此日志，导出将缺少此后的更改',
			'home.logs.unreadable.banner' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '此日志中有 ${n} 个 QSO 无法读取', ), 
			'home.logs.unreadable.exportRefused' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '此日志中有 ${n} 个 QSO 无法读取，导出时将不包含在内', ), 
			'home.logs.unreadable.details' => '详情…',
			'home.logs.unreadable.title' => '无法读取的 QSO',
			'home.logs.unreadable.intro' => '这些 QSO 存储在此设备上，但数据已损坏，因此日志中不包含它们。请复制详情，随支持请求一并发送。',
			'home.logs.unreadable.notJson' => ({required Object detail}) => '不是有效的 JSON：${detail}',
			'home.logs.unreadable.notAnObject' => ({required Object detail}) => '不是 QSO 记录：数据是 JSON ${detail}',
			'home.logs.unreadable.operation' => ({required Object title}) => '操作：${title}',
			'home.logs.unreadable.unknownOperation' => '此设备上未找到该操作',
			'home.logs.unreadable.operationLookupFailed' => '无法查询该操作',
			'home.logs.unreadable.storedData' => ({required Object count}) => '存储的数据（${count} 个字符）',
			'home.logs.unreadable.copied' => '详情已复制到剪贴板',
			'home.logs.unreadable.notCopied' => '无法复制详情',
			'home.logs.titleAll' => '所有日志',
			'home.logs.allCallsigns' => '所有呼号',
			'home.logs.noOperation' => '不属于任何操作',
			'home.logs.unsavedTitle' => '未保存的更改',
			'home.logs.unsavedBody' => '此 QSO 有您尚未保存的更改。',
			'home.logs.pendingDeleteBody' => '此 QSO 已标记为删除。',
			'home.logs.editGone' => '未保存：该 QSO 已不在此日志中。',
			'home.logs.discard' => '放弃',
			'home.logs.sheet.callsigns' => '台站呼号',
			'home.logs.sheet.groupBy' => '分组方式',
			'home.logs.sheet.period' => '时间段',
			'home.logs.groupBy.none' => '不分组',
			'home.logs.groupBy.date' => '日期',
			'home.logs.groupBy.dx' => 'DX',
			'home.logs.groupBy.unknownContinent' => '未知大洲',
			'home.logs.groupBy.unknownEntity' => '未知实体',
			'home.logs.groupBy.unknownDate' => '无日期',
			'home.logs.period.thisMonth' => '本月',
			'home.logs.period.last3Months' => '过去 3 个月',
			'home.logs.period.thisYear' => '今年',
			'home.logs.period.lastYear' => '去年',
			'home.logs.period.allTime' => '全部时间',
			'home.logs.period.custom' => '自定义范围',
			'home.logs.periodTitle.inSpan' => ({required Object span}) => '（${span}）',
			'home.logs.periodTitle.custom' => '自定义范围',
			'home.logs.columns.date' => '日期',
			'home.logs.columns.time' => '时间',
			'home.logs.columns.freq' => '频率',
			'home.logs.columns.mode' => '模式',
			'home.logs.columns.call' => '呼号',
			'home.logs.columns.name' => '姓名',
			'home.logs.columns.station' => '台站',
			'home.logs.columns.band' => '波段',
			'home.logs.columns.sent' => '发送',
			'home.logs.columns.rcvd' => '接收',
			'home.logs.columns.grid' => '网格',
			'home.logs.columns.state' => '州',
			'home.logs.columns.country' => '国家',
			'home.logs.columns.refs' => '参考',
			'home.logs.columns.qsl' => 'QSL',
			'home.logs.imports.title' => '导入',
			'home.logs.imports.adif' => '导入 ADIF…',
			'home.logs.imports.adifDescription' => '将 ADIF 文件中的通联添加到您的日志',
			'home.logs.imports.pullSection' => '从服务拉取',
			'home.logs.imports.pullFrom' => ({required Object service, required Object destination}) => '${service} · ${destination}',
			'home.logs.imports.lastPulled' => ({required Object date}) => '上次拉取于 ${date}',
			'home.logs.imports.neverPulled' => '从未拉取：首次拉取会取回全部内容',
			'home.logs.imports.pullEverything' => '拉取全部',
			'home.logs.imports.pulling' => ({required Object service}) => '正在从 ${service} 拉取…',
			'home.logs.imports.pullFailed' => ({required Object service, required Object error}) => '无法从 ${service} 拉取：${error}',
			'home.logs.imports.pullsUnavailable' => '服务目前不可用',
			'home.logs.qsl.lotw' => 'LoTW',
			'home.logs.qsl.card' => 'QSL 卡片',
			'home.logs.qsl.qrz' => 'QRZ.com',
			'home.logs.qsl.eqsl' => 'eQSL',
			'home.logs.qsl.clublog' => 'Club Log',
			'home.logs.panels.qsos' => 'QSO 日志',
			'home.logs.panels.qsosDescription' => '所选呼号在所有操作中的 QSO。',
			'home.logs.panels.info' => '信息',
			'home.logs.panels.infoDescription' => 'QSO 总数，或所选 QSO 的呼号查询结果。',
			'home.logs.panels.map' => '地图',
			'home.logs.panels.mapDescription' => '所选 QSO 的位置。',
			'home.logs.import.fileCallsigns' => ({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '呼号：${calls}', ), 
			'home.logs.import.noStationCall' => '无台站呼号',
			'home.logs.import.date' => ({required Object date}) => '日期：${date}',
			'home.logs.import.dateRange' => ({required Object range}) => '日期范围：${range}',
			'home.logs.import.skippedOne' => '1 条记录无法读取',
			'home.logs.import.skippedOther' => ({required Object count}) => '${count} 条记录无法读取',
			'home.logs.import.readingTitle' => '正在读取 ADIF 文件…',
			'home.logs.import.parsingTitle' => '正在解析记录…',
			'home.logs.import.comparingTitle' => '正在与之前的导入比较…',
			'home.logs.import.checkingTitle' => '正在检查重复…',
			'home.logs.import.importingTitle' => '正在导入 QSO…',
			'home.logs.import.readingDetail' => ({required Object kb}) => '${kb} Kb',
			'home.logs.import.checkingDetail' => ({required Object done, required Object total}) => '已检查 ${done} / ${total}',
			'home.logs.import.parsingDetail' => ({required Object done, required Object total}) => '${done} / ${total} Kb',
			'home.logs.import.comparingDetail' => ({required Object done, required Object total}) => '已比较 ${done} / ${total}',
			'home.logs.import.importingDetail' => ({required Object imported, required Object total}) => '已导入 ${imported} / ${total}',
			'home.logs.review.sheet' => '复查集',
			'home.logs.review.title' => '复查',
			'home.logs.review.column' => '问题',
			'home.logs.review.count' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${n} 个 QSO 待复查', ), 
			'home.logs.review.pin' => '留待稍后',
			'home.logs.review.unpin' => '不再保留',
			'home.logs.review.dismissAll' => '全部忽略',
			'home.logs.review.close' => '返回日志',
			'home.logs.review.dismiss' => '忽略',
			'home.logs.review.restore' => '恢复',
			'home.logs.review.edited' => '此后已编辑',
			'home.logs.review.empty' => '这里没有需要复查的内容了',
			'home.logs.review.gone' => '该复查集已不存在',
			'chase.operatorPrefix' => '操作员',
			'chase.chasing' => '追逐',
			'chase.goalsTwo' => ({required Object first, required Object second}) => '${first} 和 ${second}',
			'chase.goalsMore' => ({required Object first, required Object second}) => '${first}、${second} 等',
			'chase.station.title' => '追逐台站',
			'chase.station.stationLabel' => '台站： ',
			'chase.station.operatorLabel' => '操作员： ',
			'chase.station.noLocation' => '未设置位置',
			'chase.periodInline.today' => '今天',
			'chase.periodInline.thisWeek' => '本周',
			'chase.periodInline.last14Days' => '过去 14 天内',
			'chase.periodInline.thisMonth' => '本月',
			'chase.periodStats.today' => '今日统计',
			'chase.periodStats.thisWeek' => '本周统计',
			'chase.periodStats.last14Days' => '过去 14 天统计',
			'chase.periodStats.thisMonth' => '本月统计',
			'chase.period.today' => '今天',
			'chase.period.thisWeek' => '本周',
			'chase.period.last14Days' => '过去 14 天',
			'chase.period.thisMonth' => '本月',
			'chase.goals.title' => '追逐目标',
			'chase.goals.remove' => ({required Object name}) => '停止追逐 ${name}',
			'chase.goals.extensionsTitle' => '更多追逐项目',
			'chase.goals.setSetting' => ({required Object label}) => '设置 ${label}',
			'chase.goals.settingTitle' => ({required Object program, required Object label}) => '${program} ${label}',
			'chase.goals.invalidGrid' => ({required Object grid}) => '${grid} 不是网格',
			'chase.panels.logging' => 'QSO',
			'chase.panels.loggingDescription' => '上方是日志控制，下方是该时段内追逐的 QSO。',
			'chase.panels.info' => '信息',
			'chase.panels.infoDescription' => '正在记录的呼号，或该时段的统计。',
			'chase.panels.spots' => 'Spot',
			'chase.panels.spotsDescription' => '空中被 Spot 的台站，随时可以追逐。',
			'chase.panels.map' => '地图',
			'chase.panels.mapDescription' => '该时段的 QSO 以及正在记录的台站。',
			'chase.claims.checking' => '正在检查 QSO 的追逐情况',
			'chase.claims.rebuilding' => ({required Object program}) => '正在为 ${program} 检查日志',
			'chase.claims.progress' => ({required Object done, required Object total}) => '${done} / ${total} 个 QSO',
			'chase.notice.newRef' => ({required Object program}) => '新 ${program}',
			'chase.notice.newRefGuess' => ({required Object program}) => '可能是新 ${program}',
			'chase.notice.newBand' => ({required Object program}) => '${program} 新波段',
			'chase.notice.newBandGuess' => ({required Object program}) => '可能是 ${program} 新波段',
			'chase.notice.newMode' => ({required Object program}) => '${program} 新模式',
			'chase.notice.newModeGuess' => ({required Object program}) => '可能是 ${program} 新模式',
			'chase.notice.unconfirmed' => ({required Object program}) => '${program} 未确认',
			'chase.notice.programGuess' => ({required Object notice}) => '可能是 ${notice}',
			'chase.alerts.title' => '提醒',
			'chase.alerts.newRef' => '新参考',
			'chase.alerts.newBand' => '新波段',
			'chase.alerts.newMode' => '新模式',
			'chase.alerts.unconfirmed' => '未确认',
			'chase.checklists' => '追逐进度',
			'chase.imports.importFrom' => ({required Object label}) => '导入 ${label}',
			'chase.imports.pickTitle' => ({required Object file}) => '将 ${file} 导入为',
			'chase.imports.done' => ({required Object file, required Object count, required Object program}) => '已从 ${file} 导入 ${count} 条 ${program} 记录',
			'chase.imports.doneSkipped' => ({required Object file, required Object count, required Object program, required Object skipped}) => '已从 ${file} 导入 ${count} 条 ${program} 记录，跳过了 ${skipped} 条无法读取的记录',
			'chase.imports.nothing' => ({required Object file, required Object program}) => '${file} 中没有 ${program} 可导入的内容',
			'chase.imports.failed' => ({required Object program, required Object file}) => '${program} 无法读取 ${file}',
			'chase.imports.unreadable' => ({required Object file, required Object skipped, required Object program}) => '${file} 中的 ${skipped} 条记录，${program} 一条也无法读取',
			'chase.imports.noProgram' => ({required Object file}) => '没有追逐项目可以导入 ${file}',
			'dialogs.operationDetails' => '操作详情',
			'dialogs.activities' => '活动',
			'dialogs.stationCallsign' => '台站呼号',
			'dialogs.advanced' => '高级',
			'dialogs.operatingPosition' => '操作位（多台站）',
			'dialogs.stationOwnerCall' => '台站所有者呼号',
			'dialogs.assistance' => '辅助',
			'dialogs.assistanceDescription' => '使用 Spot 服务和其他信息来源',
			'dialogs.selfSpotting' => '自我 Spot',
			'dialogs.selfSpottingDescription' => '允许使用会报告您自己频率信息的功能',
			'dialogs.disabledByRules' => ({required Object rules}) => '为遵守 ${rules} 规则已禁用',
			'dialogs.lookupDespiteAssistance.title' => '在线查询？',
			'dialogs.lookupDespiteAssistance.body' => '此操作已禁用辅助。查询所有 QSO 将仅此一次使用 QRZ 等在线服务。',
			'dialogs.lookupDespiteAssistance.bodyRules' => ({required Object rules}) => '为遵守 ${rules} 规则，此操作已禁用辅助。查询所有 QSO 将仅此一次使用 QRZ 等在线服务。',
			'dialogs.lookupDespiteAssistance.action' => '在线查询',
			'dialogs.notes' => '备注',
			'dialogs.deleteOperationTitle' => '删除操作',
			'dialogs.purgeTestsTitle' => '清理测试操作',
			'dialogs.purgeTestsBody' => '这将永久删除这些测试操作及其 QSO。无法撤销。',
			'dialogs.purgeTestsLooseQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '另有 ${count} 次不属于任何操作的测试通联。', ), 
			'dialogs.purgeTestsAction' => '清理',
			'dialogs.syncAllTitle' => '替换此设备的日志？',
			'dialogs.syncAllBody' => ({required Object qsos}) => 'SYNCALL 会备份并清除此设备上的 ${qsos}，然后从服务器重新下载该账户的日志。备份保留在此设备的数据库中。',
			'dialogs.syncAllUnsynced' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${n} 个 QSO 尚未同步——服务器从未收到，它们将无法找回。', ), 
			'dialogs.syncAllAction' => '清空并重新同步',
			'dialogs.receivedPurgesTitle' => '已在其他设备上移除的测试操作',
			'dialogs.receivedPurgesBody' => '这些操作已在另一台设备上作为测试操作被删除。也在此处移除吗？这将永久删除它们及其 QSO，且无法撤销。',
			'dialogs.receivedPurgesAction' => '移除',
			'dialogs.callChange.invalidCallsign' => ({required Object call}) => '无效的呼号：${call}',
			'dialogs.callChange.invalidCallsigns' => ({required Object calls}) => '无效的呼号：${calls}',
			'dialogs.callChange.operatorSoFar' => ({required Object previous, required Object typed}) => '目前为止由 ${previous} 操作。新的通联将记录 ${typed}。',
			'dialogs.callChange.operatorNoneSoFar' => ({required Object typed}) => '目前尚未记录操作员。新的通联将记录 ${typed}。',
			'dialogs.callChange.operatorSeveral' => ({required Object calls, required Object typed}) => '此操作已有 ${calls} 的通联。${typed} 只会记录到新的通联中。',
			'dialogs.callChange.operatorRestamp' => ({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '同时将 ${typed} 记录为全部 ${count} 次已记录通联的操作员', ), 
			'dialogs.callChange.operatorSeveralStations' => '在空中使用多个台站呼号时，不支持分别设置操作员',
			'dialogs.callChange.contactsUnreadable' => '无法读取此操作的通联，因此在此更改呼号时不会提供更新它们的选项',
			'dialogs.callChange.restampFailed' => ({required Object error}) => '无法更新已记录的通联，因此未做任何更改：${error}',
			'dialogs.callChange.restampShortfall' => ({required Object written, required Object planned}) => '已更新 ${written} / ${planned} 次通联——其余的已不在此操作中',
			'operation.deletedReadOnly' => '此操作已删除。请先取消删除，才能记录或更改。',
			'operation.tabs.qsos' => ({required Object count}) => '${count} 个 QSO',
			'operation.tabs.info' => '信息',
			'operation.tabs.spots' => 'Spot',
			'operation.tabs.map' => '地图',
			'operation.tabs.qsosPlain' => 'QSO',
			'operation.tabs.clock' => '时钟',
			'operation.tabs.weather' => '天气',
			'operation.tabs.website' => '网站',
			'operation.tabs.remoteScreen' => '远程屏幕',
			'operation.tabs.solar' => '太阳活动',
			'operation.tabs.radio' => '电台',
			'operation.tabs.summaries' => '操作摘要',
			'operation.positions.nobodyYet' => '尚无其他操作位共享此操作。',
			'operation.positions.positionLabel' => ({required Object number}) => '操作位：${number}',
			'operation.positions.operatorLabel' => ({required Object call}) => '操作员：${call}',
			'operation.positions.unnamedPosition' => '另一个操作位',
			'operation.positions.thisDevice' => '我方操作位',
			'operation.positions.nameIn' => ' 在 ',
			'operation.positions.panelTitle' => '操作位',
			'operation.positions.panelDescription' => '共享此操作的各个操作位当前正在记录的内容。',
			'operation.deleteOperation' => '删除操作',
			'operation.loggingControlsStale' => '活动字段可能已过时——重新打开操作即可刷新',
			'operation.scoringQsos' => '正在为 QSO 计分',
			'operation.vfoKeysNoFrequency' => '没有可作为调谐起点的频率——请输入一个，或连接电台',
			'operation.spotKeysNoneUp' => '波段上方没有更多 Spot',
			'operation.spotKeysNoneDown' => '波段下方没有更多 Spot',
			'operation.spotKeysNoMultUp' => '波段上方没有更多新倍数',
			'operation.spotKeysNoMultDown' => '波段下方没有更多新倍数',
			'operation.spotKeysWrappedUp' => '已绕回波段底端',
			'operation.spotKeysWrappedDown' => '已绕回波段顶端',
			'operation.generalOperation' => '通用操作',
			'operation.lifecycle.paused' => '已暂停',
			'operation.lifecycle.pausedFor' => ({required Object time}) => '已暂停 ${time}',
			'operation.lifecycle.completed' => '操作已完成',
			'operation.lifecycle.start' => '标记开始',
			'operation.lifecycle.pause' => '暂停',
			'operation.lifecycle.continueOperation' => '继续',
			'operation.lifecycle.restart' => '重新开始',
			'operation.lifecycle.exports' => '导出',
			'operation.lifecycle.end' => '结束操作',
			'operation.lifecycle.moveFailed' => '无法更改操作的状态',
			'operation.lifecycle.started' => '已开始',
			'operation.lifecycle.restarted' => '已重新开始',
			'operation.lifecycle.restartedAfter' => ({required Object time, required Object name}) => '${time} 后${name}',
			'operation.lifecycle.finished' => '已结束',
			'operation.lifecycle.finishedWith' => ({required Object name, required Object time, required Object qsos}) => '${name}，${time} 内完成 ${qsos}',
			'operation.lifecycle.lastExportAgo' => ({required Object time}) => '上次导出\n${time}',
			'operation.lifecycle.lastExportOn' => ({required Object date}) => '上次导出于\n${date}',
			'operation.lifecycle.justNow' => '刚刚',
			'operation.lifecycle.minutesAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${count} 分钟前', ), 
			'operation.lifecycle.hoursAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${count} 小时前', ), 
			'operation.titleFor' => ({required Object value}) => '参加 ${value}',
			'operation.titleAt' => ({required Object value}) => '在 ${value}',
			'operation.segmentNow' => ({required Object description}) => '当前 ${description}',
			'operation.testOperationSuffix' => '测试',
			'operation.menu.showRstFields' => '显示 RST 字段',
			'operation.menu.showStateField' => '显示州字段',
			'operation.menu.showGridField' => '显示网格字段',
			'operation.menu.showOptionalFields' => '显示可选的日志字段',
			'operation.menu.includeOurExchange' => '在日志字段中包含我方交换',
			'operation.menu.showDeletedQsos' => '显示已删除的 QSO',
			'operation.menu.showDeletedOps' => '显示已删除的操作',
			'operation.menu.showQsoNumbers' => '显示 QSO 编号',
			'operation.menu.lookupAllQsos' => '查询所有 QSO',
			'operation.menu.loggingSettingsTitle' => '日志设置',
			'operation.menu.actionsSection' => '动作',
			'operation.layout.title' => '添加面板',
			'operation.layout.availableSection' => '可用面板',
			'operation.layout.panelSettings' => ({required Object panel}) => '${panel} 设置',
			'operation.layout.panelSettingsAction' => '面板设置',
			'operation.layout.panelImportFile' => '从文件导入…',
			'operation.layout.panelExportFile' => '导出到文件…',
			_ => null,
		} ?? switch (path) {
			'operation.layout.panelFileSaved' => ({required Object location}) => '已保存到 ${location}',
			'operation.layout.panelFileFailed' => ({required Object error}) => '无法保存文件：${error}',
			'operation.layout.panelFileUnreadable' => ({required Object error}) => '无法读取该文件：${error}',
			'operation.layout.panelImportFailed' => ({required Object panel}) => '${panel} 无法接受该文件',
			'operation.layout.panelMenuFailed' => ({required Object panel, required Object entry}) => '${panel} 无法执行 ${entry}',
			'operation.layout.panelSettingsFailed' => ({required Object panel}) => '${panel} 无法保存其设置',
			'operation.layout.viewName' => '操作视图',
			'operation.layout.viewOptions' => '视图布局选项',
			'operation.layout.viewTitleBuiltIn' => '此视图是应用内置的，其名称也是',
			'operation.layout.resetOptions' => '恢复默认设置',
			'operation.layout.removePane' => '移除',
			'operation.layout.resetPaneConfirm' => ({required Object panel}) => '将 ${panel} 恢复为默认设置？',
			'operation.layout.resetPaneConfirmBody' => '其标题、标题栏和大小将恢复为默认值。布局的其余部分保持不变。',
			'operation.layout.resetViewConfirm' => '将此视图恢复为默认布局？',
			'operation.layout.resetViewConfirmBody' => '面板将恢复默认排列，视图的选项和每个面板的选项也将恢复为默认值。',
			'operation.layout.paneOptionsTitle' => ({required Object panel}) => '${panel} 布局设置',
			'operation.layout.paneTitle' => '标题',
			'operation.layout.paneShowHeader' => '显示标题栏',
			'operation.layout.paneShowHeaderTabset' => '此窗格与其他窗格同组时始终显示——要靠标题栏切换到其他窗格',
			'operation.layout.paneInherit' => '与应用相同',
			'operation.layout.searchHint' => '搜索面板',
			'operation.layout.noPanelsMatch' => '没有与搜索匹配的面板。',
			'operation.layout.nothingToAdd' => '此视图已包含所有可用面板',
			'operation.layout.addPanel' => ({required Object panel}) => '添加 ${panel}',
			'operation.layout.showPreview' => ({required Object panel}) => '预览 ${panel}',
			'operation.layout.missingExtension' => ({required Object name}) => '缺少扩展“${name}”',
			'operation.layout.missingExtensionEnable' => '启用',
			'operation.layout.missingExtensionInstall' => '安装…',
			'operation.layout.missingExtensionWontRun' => '此版本无法运行。请在 设置 › 扩展 中更新。',
			'operation.layout.missingExtensionUnavailable' => '在此应用中不可用',
			'operation.layout.missingExtensionNotInCatalog' => '不在目录中',
			'operation.layout.missingExtensionCatalogUnreachable' => '无法访问目录。请重试',
			'operation.layout.missingExtensionFailed' => '未成功。请重试',
			'operation.layout.previewUnavailable' => '无法显示此面板的预览图。',
			'operation.layout.nestedPaneTitle' => '更多',
			'operation.layout.layouts.defaultName' => '默认',
			'operation.layout.layouts.untitledName' => ({required Object number}) => '布局 ${number}',
			'operation.layout.layouts.switcherLabel' => ({required Object name}) => '布局：${name}',
			'operation.layout.layouts.menuNew' => '新建…',
			'operation.layout.layouts.menuExport' => '导出…',
			'operation.layout.layouts.menuImport' => '导入…',
			'operation.layout.layouts.menuTitle' => '布局',
			'operation.layout.layouts.newTitle' => '新建布局',
			'operation.layout.layouts.editTitle' => '编辑布局',
			'operation.layout.layouts.edit' => '编辑',
			'operation.layout.layouts.duplicateCurrent' => '复制当前布局',
			'operation.layout.layouts.startFromDefault' => '从默认布局开始',
			'operation.layout.layouts.nameLabel' => '名称',
			'operation.layout.layouts.descriptionLabel' => '描述',
			'operation.layout.layouts.create' => '创建',
			'operation.layout.layouts.leaveEditTitle' => ({required Object name}) => '保存对“${name}”的更改？',
			'operation.layout.layouts.leaveEditBody' => '此布局有尚未保存的更改。',
			'operation.layout.layouts.discard' => '放弃',
			'operation.layout.layouts.deleteTitle' => '删除此布局？',
			'operation.layout.layouts.deleteBody' => ({required Object name}) => '您确定要删除布局“${name}”吗？',
			'operation.layout.layouts.exportTitle' => '导出布局',
			'operation.layout.layouts.exportPick' => '要导出的面板',
			'operation.layout.layouts.tabSet' => '标签组',
			'operation.layout.layouts.exportAction' => '导出',
			'operation.layout.layouts.exported' => ({required Object location}) => '布局已保存到 ${location}',
			'operation.layout.layouts.exportFailed' => ({required Object error}) => '无法导出布局：${error}',
			'operation.layout.layouts.importTitle' => '导入布局',
			'operation.layout.layouts.importFromOtherView' => ({required Object view}) => '为 ${view} 视图制作：只有该视图才有的面板已省略。',
			'operation.layout.layouts.viewHome' => '主页',
			'operation.layout.layouts.viewOperation' => '操作',
			'operation.layout.layouts.viewLogs' => '日志',
			'operation.layout.layouts.viewChase' => '追逐',
			'operation.layout.layouts.importAsNew' => '作为新布局',
			'operation.layout.layouts.importReplace' => '替换此布局',
			'operation.layout.layouts.importAdd' => '添加到此布局',
			'operation.layout.layouts.importAddHint' => '面板将出现在右侧新增的一列中。',
			'operation.layout.layouts.importPick' => '要导入的面板',
			'operation.layout.layouts.importReplaceSettings' => '替换此处已设置好的面板的设置',
			'operation.layout.layouts.importAction' => '导入',
			'operation.layout.layouts.importUnreadable' => ({required Object filename, required Object problem}) => '${filename} 不是此应用能读取的布局：${problem}',
			'operation.layout.layouts.problemNotYaml' => ({required Object line}) => '文本不是有效的 YAML（第 ${line} 行）',
			'operation.layout.layouts.problemNotLayoutFile' => '不是 Ham2K 布局文件',
			'operation.layout.layouts.problemNewerVersion' => '由较新版本的应用写入',
			'operation.layout.layouts.problemNoArrangement' => '不包含任何排列',
			'operation.layout.layouts.problemMalformed' => '部分内容不符合布局格式',
			'operation.layout.layouts.problemTooLarge' => '文件太大',
			'operation.layout.layouts.importPickerFailed' => ({required Object error}) => '无法打开文件：${error}',
			'operation.layout.layouts.importFailed' => ({required Object error}) => '无法导入布局：${error}',
			'operation.layout.layouts.duplicateFailed' => ({required Object error}) => '无法复制布局：${error}',
			'operation.layout.layouts.importNothing' => '未选择任何面板，因此没有导入任何内容。',
			'operation.layout.layouts.importSkipped' => ({required Object panels}) => '已省略：${panels}',
			'operation.layout.layouts.importKeptPinned' => ({required Object panels}) => '已保留 ${panels}：小屏幕排列少不了它。',
			'operation.layout.layouts.notOffered' => '在此视图中不可用',
			'operation.layout.layouts.alreadyPlaced' => '已在此布局中',
			'operation.layout.layouts.needsExtension' => ({required Object name}) => '需要 ${name}',
			'operation.layout.layouts.listRecoveredTitle' => '无法读取布局名称',
			'operation.layout.layouts.listRecoveredBody' => '无法读取此视图的布局列表。所有布局都还在，以编号代替名称。',
			'operation.layout.editLayout' => '编辑布局',
			'operation.layout.editingLayout' => '正在编辑布局',
			'operation.layout.editingLayoutShort' => '正在编辑',
			'operation.layout.revertLayout' => '放弃布局更改',
			'operation.layout.done' => '完成',
			'operation.layout.layoutUnreadableTitle' => '无法读取布局',
			'operation.layout.layoutUnreadableBody' => '无法读取您保存的布局，因此改为显示默认排列。在您选择保留之前，它不会覆盖您原来的布局。',
			'operation.layout.layoutUnreadableAction' => '使用此布局',
			'operation.layout.panelRenderFailed' => ({required Object panel}) => '${panel} 无法显示',
			'operation.layout.panelOverCharacters' => ({required Object panel, required Object max}) => '${panel} 无法显示：它发送了超过 ${max} 个字符',
			'operation.layout.panelOverElements' => ({required Object panel, required Object max}) => '${panel} 无法显示：其图形包含超过 ${max} 个元素',
			'operation.layout.panelOverDepth' => ({required Object panel, required Object max}) => '${panel} 无法显示：其图形嵌套超过 ${max} 层',
			'operation.layout.panelNotArtwork' => ({required Object panel}) => '${panel} 无法显示：其图形不是自包含的',
			'operation.layout.panelOverLayers' => ({required Object panel, required Object max}) => '${panel} 无法显示：其场景包含超过 ${max} 个图层',
			'operation.layout.panelOverControls' => ({required Object panel, required Object max}) => '${panel} 无法显示：其场景包含超过 ${max} 个控件',
			'operation.layout.panelOverItems' => ({required Object panel, required Object max}) => '${panel} 无法显示：其场景的某一部分包含超过 ${max} 个条目',
			'operation.layout.panelOverStringLength' => ({required Object panel, required Object max}) => '${panel} 无法显示：某个场景字符串超过 ${max} 个字符',
			'operation.layout.panelOverLayoutDepth' => ({required Object panel, required Object max}) => '${panel} 无法显示：其布局嵌套超过 ${max} 层',
			'operation.layout.panelRenderRetry' => '重试',
			'operation.layout.panelActionFailed' => '该面板动作失败。请重试。',
			'operation.layout.panels.loggingDescription' => '日志和输入字段',
			'operation.layout.panels.infoDescription' => '正在通联的台站的已知信息',
			'operation.layout.panels.infoTheme' => '主题',
			'operation.layout.panels.infoThemeApp' => '自动',
			'operation.layout.panels.infoThemeGray' => '灰色',
			'operation.layout.panels.infoThemeMuted' => '柔和',
			'operation.layout.panels.infoThemeContrast' => '高对比度',
			'operation.layout.panels.infoThemeTeal' => '青绿色',
			'operation.layout.panels.infoChecklistStyle' => '清单样式',
			'operation.layout.panels.infoHighlightPending' => '突出显示待处理项',
			'operation.layout.panels.infoHighlightWorked' => '突出显示已通联项',
			'operation.layout.panels.spotsDescription' => '来自 DX Cluster 和各活动项目的 Spot',
			'operation.layout.panels.mapDescription' => '各次通联所在的位置',
			'operation.layout.panels.summariesDescription' => '操作的统计和得分，按您选择的分区和顺序显示',
			'operation.layout.panels.summariesSections' => '分区与顺序',
			'operation.layout.panels.summariesDays' => '每天',
			'operation.layout.panels.summariesReset' => '重置列表',
			'operation.layout.panels.summariesAllHidden' => '所有分区都已隐藏。请在此面板的设置中选择要显示的分区。',
			'operation.layout.panels.clockDescription' => '时钟表盘，可选任意时区',
			'operation.layout.panels.clockFace' => '表盘',
			'operation.layout.panels.clockFaceLcd' => 'LCD',
			'operation.layout.panels.clockFaceAnalog' => '指针式',
			'operation.layout.panels.clockZone' => '时区',
			'operation.layout.panels.clockZoneUtc' => 'UTC',
			'operation.layout.panels.clockZoneDevice' => '此设备',
			'operation.layout.panels.clockShowSeconds' => '显示秒',
			'operation.layout.panels.weatherDescription' => '您操作地点当前及未来八小时的天气',
			'operation.layout.panels.weatherUseOperationLocation' => '使用操作的位置',
			'operation.layout.panels.weatherLocation' => '位置',
			'operation.layout.panels.weatherLocationDescription' => '网格（FN31pr）或纬度,经度。勾选“使用操作的位置”时忽略此项。',
			'operation.layout.panels.weatherNoLocation' => '未设置位置。请在此面板的设置中指定位置，或将其放入已有位置的操作中。',
			'operation.layout.panels.weatherBadLocation' => ({required Object location}) => '无法读取位置 ${location}。请使用 FN31pr 这样的网格，或 42.36,-71.06。',
			'operation.layout.panels.weatherUnreachable' => '无法连接 Open-Meteo——没有网络？稍后将重试。',
			'operation.layout.panels.weatherUnreadable' => 'Open-Meteo 有响应，但内容无法读取。稍后将重试。',
			'operation.layout.panels.weatherGusts' => ({required Object speed}) => '阵风 ${speed}',
			'operation.layout.panels.panelAgeNow' => '刚刚',
			'operation.layout.panels.panelAgeMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${count} 分钟前', ), 
			'operation.layout.panels.panelAgeHours' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${count} 小时前', ), 
			'operation.layout.panels.weatherConditions.unknown' => '未知',
			'operation.layout.panels.weatherConditions.sunny' => '晴',
			'operation.layout.panels.weatherConditions.clear' => '晴朗',
			'operation.layout.panels.weatherConditions.mainlySunny' => '大部晴',
			'operation.layout.panels.weatherConditions.mainlyClear' => '大部晴朗',
			'operation.layout.panels.weatherConditions.partlyCloudy' => '局部多云',
			'operation.layout.panels.weatherConditions.cloudy' => '多云',
			'operation.layout.panels.weatherConditions.foggy' => '有雾',
			'operation.layout.panels.weatherConditions.rimeFog' => '雾凇',
			'operation.layout.panels.weatherConditions.lightDrizzle' => '小毛毛雨',
			'operation.layout.panels.weatherConditions.drizzle' => '毛毛雨',
			'operation.layout.panels.weatherConditions.heavyDrizzle' => '大毛毛雨',
			'operation.layout.panels.weatherConditions.lightFreezingDrizzle' => '轻度冻毛毛雨',
			'operation.layout.panels.weatherConditions.freezingDrizzle' => '冻毛毛雨',
			'operation.layout.panels.weatherConditions.lightRain' => '小雨',
			'operation.layout.panels.weatherConditions.rain' => '雨',
			'operation.layout.panels.weatherConditions.heavyRain' => '大雨',
			'operation.layout.panels.weatherConditions.lightFreezingRain' => '轻度冻雨',
			'operation.layout.panels.weatherConditions.freezingRain' => '冻雨',
			'operation.layout.panels.weatherConditions.lightSnow' => '小雪',
			'operation.layout.panels.weatherConditions.snow' => '雪',
			'operation.layout.panels.weatherConditions.heavySnow' => '大雪',
			'operation.layout.panels.weatherConditions.snowGrains' => '米雪',
			'operation.layout.panels.weatherConditions.lightShowers' => '小阵雨',
			'operation.layout.panels.weatherConditions.showers' => '阵雨',
			'operation.layout.panels.weatherConditions.heavyShowers' => '强阵雨',
			'operation.layout.panels.weatherConditions.lightSnowShowers' => '小阵雪',
			'operation.layout.panels.weatherConditions.snowShowers' => '阵雪',
			'operation.layout.panels.weatherConditions.thunderstorm' => '雷暴',
			'operation.layout.panels.weatherConditions.lightThunderstormsWithHail' => '弱雷暴伴冰雹',
			'operation.layout.panels.weatherConditions.thunderstormWithHail' => '雷暴伴冰雹',
			'operation.layout.panels.websiteDescription' => '在窗格中显示您选择的网页',
			'operation.layout.panels.websiteUrl' => '地址',
			'operation.layout.panels.websiteRefresh' => '刷新',
			'operation.layout.panels.websiteRefreshNever' => '从不',
			'operation.layout.panels.websiteRefresh1' => '每分钟',
			'operation.layout.panels.websiteRefresh5' => '每 5 分钟',
			'operation.layout.panels.websiteRefresh15' => '每 15 分钟',
			'operation.layout.panels.websiteTitle' => '面板名称',
			'operation.layout.panels.websiteRefreshNow' => '立即刷新',
			'operation.layout.panels.websiteNoUrl' => '尚无地址。请打开此面板的设置选择页面。',
			'operation.layout.panels.websiteBadUrl' => '这看起来不像网址。它必须以 https:// 开头',
			'operation.layout.panels.websiteNotHttps' => '此处只能显示 https:// 地址。',
			'operation.layout.panels.websiteUnsupported' => '此系统无法在面板中显示网页。',
			'operation.layout.panels.websiteOpenExternally' => '在浏览器中打开',
			'operation.layout.panels.websiteLoadFailed' => ({required Object reason}) => '无法加载页面：${reason}',
			'operation.layout.panels.websiteBack' => ({required Object site}) => '返回 ${site}',
			'operation.layout.panels.remoteScreenDescription' => '您的另一台设备共享的屏幕、应用或窗口。',
			'operation.layout.panels.remoteScreenTarget' => '屏幕',
			'operation.layout.panels.remoteScreenChoose' => '选择屏幕…',
			'operation.layout.panels.remoteScreenPickerTitle' => '共享的屏幕',
			'operation.layout.panels.remoteScreenPickerEmpty' => '您的设备都没有在共享屏幕。请在要查看的那台设备上，于 设置 → 其他设备 中开启“共享屏幕和窗口”。',
			'operation.layout.panels.remoteScreenUnset' => '未选择屏幕。请打开此面板的设置，选择您其他设备正在共享的屏幕。',
			'operation.layout.panels.remoteScreenConnecting' => '正在连接…',
			'operation.layout.panels.remoteScreenPeerAway' => '该设备当前未连接。',
			'operation.layout.panels.remoteScreenNotOffered' => '该设备已停止共享此屏幕。',
			'operation.layout.panels.remoteScreenNoListener' => '该设备无法接受连接——请检查其防火墙。',
			'operation.layout.panels.remoteScreenNoLan' => '屏幕只通过本地网络共享，不通过蓝牙。',
			'operation.layout.panels.remoteScreenRefused' => '该设备拒绝共享此屏幕。',
			'operation.layout.panels.remoteScreenAdjust' => '调整视图',
			'operation.layout.panels.remoteScreenDetail' => '清晰度',
			'operation.layout.panels.remoteScreenDetailStandard' => '标准',
			'operation.layout.panels.remoteScreenDetailHigh' => '高',
			'operation.layout.panels.remoteScreenDetailMaximum' => '最高',
			'operation.layout.panels.remoteScreenAdjustDone' => '确定',
			'operation.layout.panels.remoteScreenZoomIn' => '放大',
			'operation.layout.panels.remoteScreenZoomOut' => '缩小',
			'operation.layout.panels.remoteScreenStopped' => '该屏幕或窗口已不再显示。',
			'operation.layout.panels.remoteScreenCaptureFailed' => '该设备无法捕获该屏幕——可能需要“屏幕录制”权限。',
			'operation.layout.panels.remoteScreenNoAnswer' => '该设备没有响应。它可能没有开启屏幕共享。',
			'operation.layout.panels.remoteScreenNoMedia' => '无法为画面建立连接。请检查此设备的防火墙。',
			'operation.layout.panels.remoteScreenWrongAddress' => '该设备拒绝了画面连接，因为连接来自另一个网络地址。如果此设备连着多个网络，请只使用其中一个。',
			'operation.layout.panels.solarDescription' => '太阳和地磁状况，以及各波段的传播情况',
			'operation.layout.panels.solarUnreachable' => '无法连接 hamqsl.com——没有网络？稍后将重试。',
			'operation.layout.panels.solarUnreadable' => 'hamqsl.com 有响应，但数据无法使用。稍后将重试。',
			'operation.layout.panels.solarAIndex' => 'A',
			'operation.layout.panels.solarKIndex' => 'Kp',
			'operation.layout.panels.solarBandDay' => '白天',
			'operation.layout.panels.solarBandNight' => '夜间',
			'operation.layout.panels.solarBandGood' => '良好',
			'operation.layout.panels.solarBandFair' => '一般',
			'operation.layout.panels.solarBandPoor' => '较差',
			'operation.layout.panels.solarSources' => ({required Object primary, required Object secondary}) => '来源：${primary}、${secondary}',
			'operation.layout.panels.remoteScreenDegraded' => '连接不畅——正在跳帧。',
			'operation.layout.panels.remoteScreenStalled' => '画面帧已无法送达——此连接可能太慢。',
			'operation.layout.panels.radioDescription' => '电台的前面板——频率、模式和功率，由 CAT 控制',
			'operation.layout.panels.radioStyle' => '样式',
			'operation.layout.panels.radioStyleLcd' => 'LCD',
			'operation.layout.panels.radioStyleModern' => '现代',
			'operation.layout.panels.radioRadio' => '电台',
			'operation.layout.panels.radioAutoNamed' => ({required Object name}) => 'VFO A——${name}',
			'operation.layout.panels.radioAutoNone' => 'VFO A——未指定电台',
			'operation.layout.panels.radioNoRadio' => '没有可显示的电台。请在此面板的设置中选择一台，或在“台站配置”中添加。',
			'operation.layout.panels.radioNotConfigured' => '此电台尚未配置。请在“台站配置”中选择其端口或地址。',
			'operation.layout.panels.radioNoFrequency' => '—',
			'operation.layout.panels.radioOff' => '电台未连接',
			'operation.layout.panels.radioWatts' => 'W',
			'operation.layout.panels.radioConnect' => '连接此电台',
			'operation.layout.panels.radioDisconnect' => '断开此电台的连接',
			'operation.layout.panels.radioStopConnecting' => '停止连接此电台',
			'operation.layout.panels.radioStale' => '无数据',
			'operation.layout.panels.radioTransmitting' => 'TX',
			'operation.layout.panels.radioSwr' => 'SWR',
			'operation.layout.panels.radioAlc' => 'ALC',
			'operation.layout.panels.radioComp' => 'COMP',
			'operation.layout.panels.radioVolts' => 'V',
			'operation.layout.panels.radioSwrHigh' => 'SWR 过高',
			'operation.layout.panels.rotatorNoRotator' => '没有可显示的旋转器。请在此面板的设置中选择一台，或在“台站配置”中添加。',
			'operation.layout.panels.rotatorNoLocation' => '没有可用作地图中心的位置。请在此面板的设置中设置一个。',
			'operation.layout.panels.rotatorDisconnected' => '已断开连接',
			'operation.layout.panels.rotatorNoReading' => '—',
			'operation.layout.panels.rotatorNotResponding' => '无响应',
			'operation.layout.panels.rotatorResetView' => '重新显示整幅地图',
			'operation.layout.panels.mapResetView' => '返回面板自身的视图',
			'operation.layout.panels.rotatorElevation' => ({required Object degrees}) => '仰角 ${degrees}°',
			'operation.layout.panels.rotatorNorth' => '北',
			'operation.layout.panels.rotatorEast' => '东',
			'operation.layout.panels.rotatorSouth' => '南',
			'operation.layout.panels.rotatorWest' => '西',
			'operation.layout.htmlPanelUnsupported' => '此面板需要网页视图，而此平台不提供',
			'operation.layout.htmlPanelUnsupportedOnWeb' => '此面板需要沙盒，而网页版无法提供',
			'operation.export.title' => '操作导出',
			'operation.export.titleWithCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '操作导出：${n} 个 QSO', ), 
			'operation.export.logTitle' => '日志导出',
			'operation.export.chaseTitle' => '追逐导出',
			'operation.export.filesTitle' => '文件导出',
			'operation.export.cloudSync' => 'Ham2K 云同步',
			'operation.export.syncNow' => '立即同步',
			'operation.export.syncOff' => '同步已关闭',
			'operation.export.syncFailed' => ({required Object error}) => '同步失败：${error}',
			'operation.export.syncNotRun' => '同步未运行。请在设置中检查 Ham2K 云同步。',
			'operation.export.syncedOperation' => '操作已同步',
			'operation.export.unsyncedOperation' => '操作有未同步的更改',
			'operation.export.qsosInOperation' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '本操作中有 ${n} 个 QSO', ), 
			'operation.export.qsosToExport' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${n} 个 QSO 待导出', ), 
			'operation.export.progressTitle' => '正在导出',
			'operation.export.progressCount' => ({required num count, required Object done, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${done} / ${n} 个 QSO', ), 
			'operation.export.qsosSynced' => ({required Object total}) => '全部 ${total} 个 QSO 已同步',
			'operation.export.qsosPending' => ({required Object pending, required Object total}) => '${pending} / ${total} 个 QSO 待同步',
			'operation.export.eventsSynced' => ({required Object total}) => '${total} 个事件标记已同步',
			'operation.export.eventsPending' => ({required Object pending, required Object total}) => '${pending} / ${total} 个事件标记待同步',
			'operation.export.loading' => '正在加载导出选项…',
			'operation.export.noOptions' => '没有可用的导出格式（扩展运行时仍在启动？）',
			'operation.export.nothingLogged' => '尚无可导出的内容——此操作没有 QSO。',
			'operation.export.share' => '分享',
			'operation.export.saveFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '保存 ${n} 个文件', ), 
			'operation.export.shareFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '分享 ${n} 个文件', ), 
			'operation.export.exportFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '导出 ${n} 个文件', ), 
			'operation.export.downloadFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '下载 ${n} 个文件', ), 
			'operation.export.saveCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '保存 ${n} 个合并文件', ), 
			'operation.export.saveAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '保存全部 ${n} 个文件', ), 
			'operation.export.shareCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '分享 ${n} 个合并文件', ), 
			'operation.export.shareAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '分享全部 ${n} 个文件', ), 
			'operation.export.exportCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '导出 ${n} 个合并文件', ), 
			'operation.export.exportAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '导出全部 ${n} 个文件', ), 
			'operation.export.downloadCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '下载 ${n} 个合并文件', ), 
			'operation.export.downloadAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '下载全部 ${n} 个文件', ), 
			'operation.export.saveOne' => ({required Object name}) => '保存 ${name}',
			'operation.export.shareOne' => ({required Object name}) => '分享 ${name}',
			'operation.export.exportOne' => ({required Object name}) => '导出 ${name}',
			'operation.export.downloadOne' => ({required Object name}) => '下载 ${name}',
			'operation.export.stashFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '暂存 ${n} 个文件', ), 
			'operation.export.stashCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '暂存 ${n} 个合并文件', ), 
			'operation.export.stashAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '暂存全部 ${n} 个文件', ), 
			'operation.export.settingsButton' => '导出设置',
			'operation.export.settingsTitle' => '导出设置',
			'operation.export.compactFileNames.title' => '使用简易文件名',
			'operation.export.compactFileNames.descriptionOn' => '当前使用为上传工具准备的简短名称，如 N0CALL@US-1234-20260727.adi',
			'operation.export.compactFileNames.descriptionOff' => '当前使用易读的名称，如 2026-07-27 N0CALL at US-1234.adi',
			'operation.export.includePrivateData.title' => '包含私密信息',
			'operation.export.includePrivateData.descriptionOn' => '当前包含姓名、地址、电子邮件、网格和备注',
			'operation.export.includePrivateData.descriptionOff' => '当前不包含姓名、地址、电子邮件、网格和备注',
			'operation.export.includePrivateData.note' => '完整 ADIF 导出始终包含全部内容',
			'operation.export.resultTitle' => '导出完成',
			'operation.export.resultFailedTitle' => '导出失败',
			'operation.export.resultPartialTitle' => '导出未完成',
			'operation.export.replaceTitle' => '替换现有文件？',
			'operation.export.replace' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '此文件夹中已有其中 ${count} 个文件：${names}。要替换吗？', ), 
			'operation.export.replaceConfirm' => '替换',
			'operation.export.notGenerated' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '无法创建以下文件：', ), 
			'operation.export.saveSuccess' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '已将 ${n} 个文件导出到 ${path}', ), 
			'operation.export.saveSuccessNamed' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '已导出 ${n} 个文件：${path}', ), 
			'operation.export.shareSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '已分享 ${n} 个文件', ), 
			'operation.export.downloadSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '已下载 ${n} 个文件', ), 
			'operation.export.exportFailed' => ({required Object error}) => '导出失败：${error}',
			'operation.export.stash.needsEmailTitle' => '请先添加电子邮件地址',
			'operation.export.stash.needsEmailBody' => 'Ham2K File Stash 会将您的文件发送到您 LoFi 账户的电子邮件地址，您也用它登录 stash.ham2k.net。您的账户还没有已确认的地址——请在 设置 › 云同步 中添加。',
			'operation.export.stash.openSyncSettings' => '打开云同步',
			'operation.export.stash.replaceTitle' => '最近的暂存文件将被替换',
			'operation.export.stash.replaceBody' => ({required Object name}) => '您在不到 6 小时前发送了“${name}”，它尚未被下载。免费账户一次只能保留一个暂存文件，现在发送会将其替换。',
			'operation.export.stash.replaceConfirm' => '仍然发送',
			'operation.export.stash.failedTitle' => '无法发送到 Ham2K File Stash',
			'operation.export.stash.sentTitle' => '已发送到 Ham2K File Stash',
			'operation.export.stash.retrieve' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '您可以在任何浏览器中访问 **[stash.ham2k.net](https://stash.ham2k.net)** 来取回文件。', ), 
			'operation.export.stash.mayHaveArrived' => '暂存服务没有应答——文件可能已经送达。再次发送前请先查看 stash.ham2k.net',
			'operation.export.stash.notSent' => '未发送',
			'operation.export.stash.notArrived' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '以下 ${n} 个文件未送达：', ), 
			'operation.export.stash.emailOffer' => '或者为了方便您，我们可以给您发送一封包含直接链接的电子邮件。',
			'operation.export.stash.emailMe' => '通过电子邮件给我发送链接',
			'operation.export.stash.emailSent' => '我们已通过电子邮件向您发送下载链接。',
			'operation.export.stash.emailFailed' => ({required Object error}) => '无法发送电子邮件：${error}',
			'operation.export.stash.freeTier' => '免费账户一次只能保留一个暂存文件。订阅者可以按需保留任意数量。',
			'operation.export.stash.sentStatus' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '已将 ${n} 个文件发送到 Ham2K File Stash（stash.ham2k.net）', ), 
			'operation.export.push.title' => '同步与推送到服务',
			'operation.export.push.pushOnlyTitle' => '推送到服务',
			'operation.export.push.toSend' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${n} 个 QSO 待发送', ), 
			'operation.export.push.toDelete' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${n} 个待移除', ), 
			'operation.export.push.toSendTo' => ({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${n} 个 QSO 待发送到 ${destination}', ), 
			'operation.export.push.allSent' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '全部 ${n} 个 QSO 已发送', ), 
			'operation.export.push.allSentTo' => ({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '全部 ${n} 个 QSO 已发送到 ${destination}', ), 
			'operation.export.push.sentSoFar' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '已发送 ${n} 个 QSO', ), 
			'operation.export.push.nothingToSend' => '没有可发送的内容',
			'operation.export.push.done' => '完成',
			'operation.export.push.pending' => ({required Object count}) => '${count} 个待处理',
			'operation.export.push.completed' => ({required Object count}) => '${count} 个已完成',
			'operation.export.push.button' => '推送',
			'operation.export.push.buttonFor' => ({required Object name}) => '推送：${name}',
			'operation.export.push.progress' => ({required Object done, required Object total}) => '正在推送 ${done} / ${total}…',
			'operation.export.push.failed' => ({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${n} 个失败，首个错误：${error}', ), 
			'operation.export.push.pushFailed' => ({required Object error}) => '推送失败：${error}',
			'operation.export.push.timedOut' => '服务应答时间过长，推送已停止。请再次推送以完成。',
			'operation.export.push.loadFailed' => ({required Object error}) => '无法检查服务：${error}',
			'operation.export.push.checkFailed' => '无法检查',
			'operation.export.push.review' => '查看',
			'operation.export.push.reviewFor' => ({required Object name}) => '查看 ${name} 未接受的 QSO',
			'operation.export.push.reviewNotKept' => '由于意外原因，无法准备列出错误和其他问题的查看列表。请再次推送以重试。',
			'operation.spots.empty' => '没有符合筛选条件的 Spot',
			'operation.spots.disabledNoLocal' => '此操作已禁用 Spot，也没有手动输入的条目',
			'operation.spots.disabledLocalOff' => '此操作已禁用 Spot，请在 设置 › Spot 中启用本地 Spot',
			'operation.spots.error' => ({required Object error}) => '加载 Spot 失败：${error}',
			'operation.spots.unknownBand' => '其他',
			'operation.spots.auto' => '自动',
			'operation.spots.autoValue' => ({required Object value}) => '自动（当前 ${value}）',
			'operation.spots.valueAuto' => ({required Object value}) => '${value}（自动）',
			'operation.spots.any' => '任意',
			'operation.spots.allBands' => '所有波段',
			'operation.spots.allModes' => '所有模式',
			'operation.spots.phoneAndCw' => '电话与 CW',
			'operation.spots.spotsCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${count} 个 Spot', ), 
			'operation.spots.spotsCountFiltered' => ({required Object count, required Object total}) => '显示 ${count} / ${total} 个 Spot',
			'operation.spots.pendingUpdates' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '刷新以查看 ${count} 项更新', ), 
			'operation.spots.ageMinutes' => ({required Object minutes}) => '${minutes} 分钟',
			'operation.spots.callsOfNote' => '注意的呼号',
			'operation.spots.yourSpots' => '您的 Spot',
			'operation.spots.picks' => '助手精选',
			'operation.spots.hiddenByAssistants' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${names} 隐藏了 ${count} 个 Spot', ), 
			'operation.spots.showHidden' => '显示',
			'operation.spots.hideHidden' => '隐藏',
			'operation.spots.allSpots' => '所有 Spot',
			'operation.spots.continents.af' => '非洲',
			'operation.spots.continents.as' => '亚洲',
			'operation.spots.continents.eu' => '欧洲',
			'operation.spots.continents.na' => '北美洲',
			'operation.spots.continents.oc' => '大洋洲',
			'operation.spots.continents.sa' => '南美洲',
			'operation.spots.continents.an' => '南极洲',
			'operation.spots.filters.title' => '筛选 Spot',
			'operation.spots.filters.band' => '波段',
			'operation.spots.filters.mode' => '模式',
			'operation.spots.filters.age' => '时效',
			'operation.spots.filters.sources' => '来源',
			'operation.spots.filters.continent' => '大洲',
			'operation.spots.filters.sorting' => '排序',
			'operation.spots.filters.sortByTime' => '按 Spot 时间',
			'operation.spots.filters.sortByFrequency' => '按频率',
			'operation.spots.filters.sortByWanted' => '最想要的',
			'operation.spots.filters.groupByBand' => '按波段分组',
			'operation.spots.filters.groupCallsWithNotes' => '将有备注的呼号分组',
			'operation.spots.filters.alertingOnly' => '仅有提醒的 Spot',
			'operation.spots.filters.sourceNoReply' => '无应答',
			'operation.spots.filters.sourceError' => '错误',
			'operation.spots.filters.sourceLocal' => '在此输入',
			'operation.spots.unavailableTitle' => 'Spot 不可用',
			'operation.spots.unavailableText' => ({required Object sources}) => '${sources} 没有响应。',
			'operation.spots.failedTitle' => 'Spot 来源错误',
			'operation.spots.failedText' => ({required Object sources}) => '${sources} 返回了错误。',
			'operation.spots.slideLogIt' => '记录',
			'operation.spots.slideIgnore' => '忽略',
			'operation.spots.slideRestore' => '恢复',
			'operation.spots.logConflict.title' => '日志面板正忙',
			'operation.spots.logConflict.editingBody' => '您正在编辑一次已记录的通联。改为记录此 Spot，还是返回完成编辑？',
			'operation.spots.logConflict.composingBody' => '您已开始输入一次通联。改为记录此 Spot，还是返回完成刚才输入的内容？',
			'operation.spots.logConflict.goBack' => '返回',
			'operation.spots.logConflict.clearAndLog' => '清除并记录 Spot',
			'operation.import.integrationsTitle' => '集成',
			'operation.import.integrationSettingsButton' => ({required Object title}) => '${title} 设置',
			'operation.import.manageIntegrationExtensions' => '管理您的集成扩展…',
			'operation.import.importAdifAction' => '从 ADIF 导入 QSO',
			'operation.import.protocolStatusReceiving' => '正在接收数据',
			'operation.import.protocolStatusNoData' => '最近没有收到数据',
			'operation.import.protocolBindError' => ({required Object error}) => '无法开始监听：${error}',
			'operation.import.protocolPortShared' => '端口已被另一个应用占用',
			'operation.import.captureFailed' => ({required Object error}) => '传入的 QSO 无法保存，正在重试：${error}',
			'operation.import.listenFor' => ({required Object program}) => '监听 ${program}',
			'operation.import.listenerOffer' => ({required Object program}) => '安装其扩展，以捕获 ${program} 记录的 QSO',
			'operation.import.heardSectionTitle' => '正在监听 QSO',
			'operation.import.senderThisComputer' => '此电脑',
			'operation.import.senderNetwork' => '网络',
			'operation.import.senderNothingHeard' => '尚未收到',
			'operation.import.senderComputer' => ({required Object name, required Object address}) => '${name}（${address}）',
			'operation.import.thisDeviceNoAddress' => '（此电脑未连接任何网络）',
			'operation.import.senderApps' => ({required Object address, required Object apps}) => '${address} 上的 ${apps}',
			'operation.import.senderAppsThisComputer' => ({required Object apps}) => '此电脑上的 ${apps}',
			'operation.import.senderAppsNetwork' => ({required Object apps}) => '网络上的 ${apps}',
			'operation.import.senderAdded' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '已添加 ${count} 个 QSO', ), 
			'operation.import.senderWaiting' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${count} 个 QSO 等待中', ), 
			'operation.import.senderAddToOperation' => '添加到操作',
			'operation.import.senderAddToChasing' => '添加到追逐',
			'operation.import.senderStopAdding' => '停止添加',
			'operation.import.stationMismatch' => ({required Object call}) => '记录为 ${call}，而非此操作的台站',
			'operation.import.stationMismatchChasing' => ({required Object call}) => '记录为 ${call}，而非追逐所用的台站',
			'operation.import.discardAction' => '丢弃',
			'operation.import.waitingStatus' => ({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '来自 ${programs} 的 ${count} 个新 QSO', ), 
			'operation.import.gapDialogTitle' => '包含更早捕获的 QSO？',
			'operation.import.gapDialogBody' => ({required Object count}) => '数据中断之前还捕获了 ${count} 个 QSO。是否一并包含？',
			'operation.import.gapDialogRecentOnly' => '仅最近的 QSO',
			'operation.import.gapDialogIncludeAll' => ({required Object count}) => '包含全部 ${count} 个',
			'map.outlineIssue.link' => '有问题？',
			'map.outlineIssue.title' => '报告轮廓问题',
			'map.outlineIssue.reference' => '哪个轮廓',
			'map.outlineIssue.severity' => '问题有多严重？',
			'map.outlineIssue.minor' => '小瑕疵',
			'map.outlineIssue.major' => '严重问题',
			'map.outlineIssue.explanation' => '有什么问题？',
			'map.outlineIssue.explanationHint' => '轮廓哪里有误，在什么位置',
			'map.outlineIssue.send' => '发送',
			'map.outlineIssue.sending' => '正在发送您的报告——谢谢',
			'map.outlineIssue.copy' => '复制报告',
			'map.outlineIssue.notSent' => '无法发送报告',
			'map.outlineIssue.copied' => '报告已复制',
			'map.outlineIssue.notCopied' => '无法复制报告',
			'map.outlinesDisclaimer' => '轮廓仅供参考，请自行核实！',
			'map.outlinesCredit' => ({required Object sources}) => '轮廓：${sources}',
			'map.boundariesCredit' => ({required Object sources}) => '行政边界：${sources}',
			'map.facilitiesCredit' => ({required Object sources}) => '设施：${sources}',
			'map.fullCredits' => '完整数据来源',
			'map.fewerCredits' => '收起来源',
			'map.emptyState' => '尚无 QSO 位置。\n带有网格、州或国家的 QSO 会显示在这里。',
			'map.unavailable' => '地图目前不可用。',
			'map.qthPopupTitle' => ({required Object grid}) => 'QTH：${grid}',
			'map.distanceKm' => ({required Object distance}) => '${distance} km',
			'map.distanceMiles' => ({required Object distance}) => '${distance} mi',
			'map.flat' => '平面',
			'map.globe' => '地球仪',
			'map.zoomIn' => '放大',
			'map.zoomOut' => '缩小',
			'map.resetNorth' => '恢复正北朝上',
			'map.postcard.button' => '操作明信片',
			'map.postcard.title' => ({required Object title}) => '${title} 的明信片',
			'map.postcard.portrait' => '纵向',
			'map.postcard.landscape' => '横向',
			'map.postcard.square' => '方形',
			'map.postcard.save' => '保存…',
			'map.postcard.download' => '下载',
			'map.postcard.share' => '分享',
			'map.postcard.copy' => '复制',
			'map.postcard.copied' => '已复制到剪贴板',
			'map.postcard.saved' => ({required Object path}) => '已保存到 ${path}',
			'map.postcard.downloaded' => ({required Object name}) => '已下载 ${name}',
			'map.postcard.savedMany' => ({required Object count, required Object path}) => '已将 ${count} 张图片保存到 ${path}',
			'map.postcard.savedFiles' => ({required Object names}) => '已保存 ${names}',
			'map.postcard.savePartial' => ({required Object error, required Object names}) => '${error}——${names} 此前已保存',
			_ => null,
		} ?? switch (path) {
			'map.postcard.savePartialFirst' => ({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${error}——前 ${count} 页此前已保存', ), 
			'map.postcard.saveToPhotos' => '保存到“照片”',
			'map.postcard.saveToGallery' => '保存到图库',
			'map.postcard.saveToFiles' => '保存到“文件”…',
			'map.postcard.savedToPhotos' => '已保存到“照片”',
			'map.postcard.savedManyToPhotos' => ({required Object count}) => '已将 ${count} 张图片保存到“照片”',
			'map.postcard.savedToGallery' => '已保存到图库',
			'map.postcard.savedManyToGallery' => ({required Object count}) => '已将 ${count} 张图片保存到图库',
			'map.postcard.photosDenied' => '此应用无权访问“照片”——请在设置中允许“仅添加照片”',
			'map.postcard.photosRestricted' => '此设备因“屏幕使用时间”或设备描述文件而限制添加到“照片”',
			'map.postcard.downloadedMany' => ({required Object count}) => '正在下载 ${count} 张图片——如浏览器询问，请允许',
			'map.postcard.mapLeftOut' => '地图未加载，因此已省略',
			'map.postcard.withMapLeftOut' => ({required Object outcome}) => '${outcome}——地图未加载，因此已省略',
			'map.postcard.continued' => ({required Object title}) => '${title}（续）',
			'map.postcard.previousPage' => '上一页',
			'map.postcard.nextPage' => '下一页',
			'map.postcard.pageOf' => ({required Object page, required Object count}) => '第 ${page} / ${count} 页',
			'map.postcard.bandQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${count} 个 Q', ), 
			'map.postcard.options' => '明信片选项',
			'map.postcard.bandLegend' => '显示波段图例',
			'map.postcard.grayline' => '显示灰线',
			'map.postcard.sectionsAndOrder' => '摘要分区与顺序',
			'map.postcard.sectionDays' => '每天',
			'map.postcard.reset' => '重置',
			'map.postcard.failed' => ({required Object error}) => '无法制作明信片：${error}',
			'map.postcard.mapNotReady' => '地图未加载完成。请检查网络连接后重试。',
			'map.postcard.saveFailed' => ({required Object error}) => '无法保存明信片：${error}',
			'map.postcard.copyFailed' => '剪贴板未能接收图片。请重试。',
			'map.postcard.shareFailed' => '无法分享明信片。请重试。',
			'map.postcard.fileName' => 'postcard',
			'mapsView.title' => '地图',
			'mapsView.searchHint' => '搜索公园、山峰等',
			'mapsView.activities' => '活动',
			'mapsView.layers' => '图层',
			'mapsView.baseMap' => '底图',
			'mapsView.satellite' => '卫星影像（Esri）',
			'mapsView.facilities' => '公园设施',
			'mapsView.boundaries' => '行政边界',
			'mapsView.currentLocation' => '当前位置',
			'mapsView.noMatches' => ({required Object text}) => '没有与“${text}”匹配的内容',
			'mapsView.picksAt' => ({required num count, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${where} 处的 ${count} 个参考', ), 
			'mapsView.startOperation' => '用这些参考开始操作',
			'activitiesView.title' => '活动',
			'activitiesView.activitiesCountZero' => '未选择活动',
			'activitiesView.activitiesCountOne' => '1 个活动',
			'activitiesView.activitiesCountOther' => ({required Object count}) => '${count} 个活动',
			'activitiesView.empty' => '尚无活动——请使用下方的“建议与搜索”添加',
			'activitiesView.removeActivity' => '移除',
			'activitiesView.openReferenceLink' => ({required Object name}) => '打开 ${name}',
			'activitiesView.editActivity' => '编辑活动',
			'activitiesView.chooseLocation' => '选择您位于其中哪个位置',
			'activitiesView.changeLocation' => ({required Object location}) => '位于 ${location}。更改位置',
			'activitiesView.pickedLocation' => ({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${location}（共 ${count} 个位置）', ), 
			'activitiesView.manageExtensions' => '管理扩展',
			'activitiesView.manage' => '管理',
			'activitiesView.activitiesTitle1' => ({required Object first}) => '活动类型：${first}',
			'activitiesView.activitiesTitle2' => ({required Object first, required Object second}) => '活动类型：${first} 和 ${second}',
			'activitiesView.activitiesTitleMore' => ({required Object first, required Object second, required Object more}) => '活动类型：${first}、${second} 及其他 ${more} 个',
			'activitiesView.reference' => '参考',
			'activitiesView.invalidReference' => '无效',
			'activitiesView.duplicateReference' => '已添加',
			'activitiesView.gpsOrReference.title' => '应使用哪个位置？',
			'activitiesView.gpsOrReference.body' => ({required Object ref, required Object distance}) => '您的 GPS 位置距 ${ref} ${distance}',
			'activitiesView.gpsOrReference.refBody' => ({required Object ref, required Object other, required Object distance}) => '${ref} 距 ${other} ${distance}',
			'activitiesView.gpsOrReference.gps' => 'GPS 位置',
			'activitiesView.gpsOrReference.currentGps' => '当前 GPS 位置',
			'activitiesView.gpsOrReference.liveGps' => '实时 GPS 位置',
			'activitiesView.gpsOrReference.liveGpsNow' => ({required Object grid}) => '当前为 ${grid}——每 5 分钟更新一次',
			'activitiesView.gpsOrReference.liveGpsFailed' => '无法更改实时 GPS 位置',
			'activitiesView.searchHint' => '按名称、参考编号或其他内容搜索…',
			'activitiesView.noSuggestions' => '无匹配项',
			'activitiesView.noSuggestionsHint' => '在上方按参考名称或编号搜索',
			'activitiesView.noSuggestionsExample' => '（例如“trail”或“4556”）',
			'activitiesView.allOptions' => '活动类型',
			'activitiesView.determiningLocation' => '正在确定当前位置…\n等待 GPS 定位以查找附近的参考',
			'activitiesView.locationUnavailableTitle' => '位置数据不可用',
			'activitiesView.locationDeniedTitle' => '位置权限被拒绝',
			'activitiesView.locationBlockedTitle' => '位置权限被阻止',
			'activitiesView.noNearbyReason' => '无法确定附近的参考',
			'activitiesView.locationManualHint' => ({required Object icon}) => '点击 ${icon} 手动输入位置，\n或直接按名称搜索参考',
			'activitiesView.locationGrantAction' => '允许访问位置',
			'activitiesView.locationSettingsAction' => '打开设置',
			'activitiesView.locationSettingsUnavailable' => '请在系统设置中允许访问位置',
			'activitiesView.locationGrantRefused' => '仍无法获取位置——系统再次拒绝',
			'activitiesView.searchUnavailableTitle' => '活动搜索不可用',
			'activitiesView.searchUnavailableReason' => '某个活动扩展无法响应此搜索。请稍后重试。',
			'activitiesView.emptySheet' => '请使用下方的建议与搜索来添加',
			'activitiesView.exports' => '导出',
			'activitiesView.exportLogs' => '导出日志',
			'activitiesView.tools' => '工具',
			'activitiesView.toolsTitle' => '操作工具',
			'activitiesView.operationDetails' => '操作详情',
			'activitiesView.share' => '分享',
			'activitiesView.shareOperation' => '共享操作…',
			'activitiesView.sharingOperation' => '正在共享…',
			'activitiesView.sharedOperation' => '共享操作',
			'activitiesView.operatorTitle' => '操作员',
			'activitiesView.joinCode' => '加入码',
			'activitiesView.joinCodeHint' => '其他人可以用此加入码加入此操作',
			'activitiesView.joinCodeNotSynced' => '尚未同步',
			'activitiesView.joinCodeWaiting' => '此设备同步后即会显示加入码。',
			'activitiesView.newJoinCode' => '新加入码',
			'activitiesView.copyJoinCode' => '复制加入码',
			'activitiesView.copiedJoinCode' => '已复制加入码',
			'activitiesView.sharingAutoAdmit' => '以“查看者”身份接受所有新请求',
			'activitiesView.sharingAutoAdmitOn' => '任何持有加入码的人都会直接以“查看者”身份加入，无需询问',
			'activitiesView.sharingAutoAdmitOff' => '每位成员都需要手动批准',
			'activitiesView.shareFailed' => '无法共享此操作',
			'activitiesView.sharingRequests' => '请求',
			'activitiesView.sharingMembers' => '成员',
			'activitiesView.sharingRemoved' => '已移除',
			'activitiesView.sharingDevice' => ({required Object id}) => '设备 #${id}',
			'activitiesView.sharingDeviceNamed' => ({required Object id, required Object name}) => '设备 #${id} - ${name}',
			'activitiesView.sharingViewer' => '查看者',
			'activitiesView.sharingLogger' => '记录员',
			'activitiesView.sharingEditor' => '编辑者',
			'activitiesView.sharingManager' => '管理者',
			'activitiesView.sharingDecline' => '拒绝',
			'activitiesView.sharingRemove' => '移除',
			'activitiesView.sharingLetBackIn' => '重新允许加入',
			'activitiesView.sharingRefusedTitle' => '成员未更改',
			'activitiesView.sharingRefusedText' => '关于此成员的另一项决定已先生效。',
			'activitiesView.archive' => '归档',
			'activitiesView.deleteOperation' => '删除操作',
			'activitiesView.undeleteOperation' => '取消删除操作',
			'activitiesView.alreadySelected' => '已选择',
			'activitiesView.selected' => '已选',
			'activitiesView.pickPosition' => ({required Object index, required Object count}) => '${index} / ${count}',
			'activitiesView.previousPick' => '上一个匹配',
			'activitiesView.nextPick' => '下一个匹配',
			'activitiesView.retiredReference' => '已停用',
			'activitiesView.enableExtension' => ({required Object name}) => '启用 ${name}',
			'activitiesView.enableExtensionHint' => '此扩展与您的搜索匹配，但当前未启用',
			'activitiesView.enableExtensionForRefHint' => '此扩展处理此操作的某个参考，但当前未启用',
			'activitiesView.extensionNotRunning' => ({required Object name}) => '${name} 未在运行',
			'activitiesView.extensionNotRunningHint' => '此扩展已被禁用，请打开扩展设置了解详情',
			'activitiesView.installExtension' => ({required Object name}) => '安装 ${name}',
			'activitiesView.installExtensionHint' => '此扩展与您的搜索匹配，但尚未安装',
			'activitiesView.onlyCatalogMatches' => '无匹配项\n目录中的某些扩展可能有结果。\n请在下方的活动类型中安装。',
			'activitiesView.setupUnavailable' => '无法加载此活动的设置——请从“管理”重试',
			'activitiesView.controlsUnavailableTitle' => '活动控制不可用',
			'activitiesView.controlsUnavailableReason' => '您的参考完好无损，但目前无法编辑。',
			'activitiesView.controlsUnavailableRetry' => '重试',
			'activitiesView.onlyDisabledMatches' => '无匹配项\n某些可用扩展可能有结果。\n请在下方的活动类型中启用。',
			'activitiesView.onlyNotRunningMatches' => '无匹配项\n某些可能有结果的扩展未在运行。\n请查看下方的活动类型。',
			'activitiesView.mapToggle' => '地图',
			'activitiesView.searchToggle' => '搜索',
			'activitiesView.addToOperation' => '添加到操作',
			'activitiesView.addToOperationShort' => '添加到操作',
			'activitiesView.mapEmptyState' => '没有可在地图上显示的结果',
			'activitiesView.mapEmptyStateHint' => '切换回列表，或搜索其他内容',
			'activitiesView.integrations' => '集成',
			'loggingControls.timeUtc' => '时间（UTC）',
			'loggingControls.timeInvalid' => '不是有效时间：请按 0802 或 08:02 的格式输入',
			'loggingControls.dateInvalid' => '不是有效日期：请按 2026-12-12 或 20261212 的格式输入',
			'loggingControls.date' => '日期',
			'loggingControls.now' => '现在',
			'loggingControls.manualTimeSettings' => '手动时间',
			'loggingControls.manualTimeIncrement' => '每个 QSO 递增',
			'loggingControls.manualTimeIncrementNone' => '无',
			'loggingControls.manualTimeIncrementMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${count} 分钟', ), 
			'loggingControls.frequency' => '频率',
			'loggingControls.mode' => '模式',
			'loggingControls.theirCall' => '对方的呼号',
			'loggingControls.noteField' => '备注',
			'loggingControls.todoField' => '待办',
			'loggingControls.sent' => '发送',
			'loggingControls.rcvd' => '接收',
			'loggingControls.more' => '更多',
			'loggingControls.revert' => '恢复',
			'loggingControls.undoDelete' => '撤销删除',
			'loggingControls.restore' => '还原',
			'loggingControls.wipe' => '清空',
			'loggingControls.undo' => '撤销',
			'loggingControls.pendingDeleteTapWarning' => '再点击一次垃圾桶即可删除此 QSO',
			'loggingControls.pendingDeleteClickWarning' => '再点击一次垃圾桶即可删除此 QSO',
			'loggingControls.deletedQsoWarning' => '已删除 QSO',
			'loggingControls.pendingDeleteEventTapWarning' => ({required Object kind}) => '再点击一次垃圾桶即可删除此${kind}',
			'loggingControls.pendingDeleteEventClickWarning' => ({required Object kind}) => '再点击一次垃圾桶即可删除此${kind}',
			'loggingControls.deletedEventWarning' => ({required Object kind}) => '已删除${kind}',
			'loggingControls.timeControl' => '时间',
			'loggingControls.radioControl' => '电台',
			'loggingControls.powerControl' => '功率',
			'loggingControls.notesControl' => '备注',
			'loggingControls.operatorControl' => '操作员',
			'loggingControls.operatorField' => '操作员',
			'loggingControls.stationCallsOnAir' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${count} 个呼号', ), 
			'loggingControls.editStationCalls' => '编辑列表',
			'loggingControls.stationCallsTitle' => '台站呼号',
			'loggingControls.stationCallsHint' => '此处添加的呼号从下一个通联开始生效。此处移除的呼号，已在其名下记录的通联保持不变。',
			'loggingControls.stationCallsAdd' => '添加呼号',
			'loggingControls.stationCallsAddButton' => '添加',
			'loggingControls.stationCallsRemove' => ({required Object call}) => '移除 ${call}',
			'loggingControls.stationSaveFailed' => ({required Object error}) => '无法更改操作员或台站呼号：${error}',
			'loggingControls.power' => '功率',
			'loggingControls.powerUnit' => 'W',
			'loggingControls.controlSettings' => '日志控制',
			'loggingControls.spottingControl' => 'Spot',
			'loggingControls.spottingSelfControl' => '自我 Spot',
			'loggingControls.spotSelfAt' => ({required Object freq}) => '在 ${freq} 自我 Spot',
			'loggingControls.spotOtherAt' => ({required Object call, required Object freq}) => 'Spot ${call} 于 ${freq}',
			'loggingControls.spotTooLate' => ({required Object call}) => 'Spot ${call} 为时已晚',
			'loggingControls.spotNoFreq' => '请先设置要 Spot 的频率',
			'loggingControls.selfSpotDisabled' => '自我 Spot 已禁用',
			'loggingControls.spotComment' => '评论',
			'loggingControls.spottingAutoControl' => '自动重新 Spot',
			'loggingControls.spotAutoEvery' => ({required Object minutes}) => '每 ${minutes} 分钟重新 Spot',
			'loggingControls.spotAutoNext' => ({required Object time}) => '${time} 后自动 Spot。停止？',
			'loggingControls.spotAutoInMinutes' => ({required Object minutes}) => '${minutes} 分后自动',
			'loggingControls.spotAutoInSeconds' => ({required Object seconds}) => '${seconds} 秒后自动',
			'loggingControls.spotAutoInCount' => ({required Object seconds}) => '${seconds} 秒后自动',
			'loggingControls.spotAutoNotStarted' => '自动重新 Spot 未启动：Spot 未成功发送',
			'loggingControls.spotAutoMoved' => '自动重新 Spot 未启动：Spot 时频率发生了变化',
			'loggingControls.spotAutoStopped' => '自动重新 Spot 已停止',
			'loggingControls.spotAutoLeftFreq' => '自动重新 Spot 已停止：频率已更改',
			'loggingControls.spotAutoNoFreq' => '自动重新 Spot 已停止：电台未报告频率',
			'loggingControls.spotBusy' => '另一个 Spot 仍在发送中',
			'loggingControls.bandOrFreqRequired' => '记录前请设置频率或波段',
			'loggingControls.modeRequired' => '记录前请选择模式',
			'loggingControls.localSpotNeedsFrequency' => '本地 Spot 需要频率',
			'loggingControls.localSpotNeedsLiveTime' => '只有使用实时时间时才能发布本地 Spot',
			'loggingControls.localSpotsOff' => '本地 Spot 已在 设置 › Spot 中关闭',
			'loggingControls.incompleteExchange' => ({required Object fields}) => '请填写 ${fields}，未抄收到的地方可填 ? 代替',
			'loggingControls.incompleteExchangeShift' => ({required Object fields}) => '请填写 ${fields}，未抄收到的地方可填 ? 代替。按 Shift+Enter 可按原样记录',
			'loggingControls.missingBand' => '无波段',
			'loggingControls.missingMode' => '无模式',
			'loggingControls.saveFailed' => ({required Object error}) => '无法保存：${error}',
			'loggingControls.deleteFailed' => ({required Object error}) => '无法删除：${error}',
			'loggingControls.slideNotLogged' => ({required Object call, required Object reason}) => '${call} 未记录。${reason}',
			'loggingControls.slideNotLoggedPlain' => ({required Object call}) => '${call} 未记录',
			'loggingControls.slideNoCall' => 'Spot 未记录：没有呼号',
			'loggingControls.slideEditOpen' => '有一个通联正在编辑中',
			'loggingControls.slideEntryInProgress' => '日志面板中有正在输入的内容',
			'loggingControls.info.noQsos' => '尚无 QSO…让我们开始空中通联吧！',
			'loggingControls.info.qsoCountOne' => '1 个 QSO',
			'loggingControls.info.qsoCountOther' => ({required Object count}) => '${count} 个 QSO',
			'loggingControls.info.qsosInTime' => ({required Object time, required Object count}) => '${time} 内 ${count} 个',
			'loggingControls.info.ratePerHour' => ({required Object rate}) => '${rate} QSO/小时',
			'loggingControls.info.rateWithSplit' => ({required Object rate, required Object paused, required Object active}) => '${rate}（暂停 ${paused}，活跃 ${active}）',
			'loggingControls.info.ratePerDay' => ({required Object rate}) => '${rate} QSO/天',
			'loggingControls.info.sinceLast' => ({required Object time}) => '距离上次过去 ${time}',
			'loggingControls.info.ratePer10' => ({required Object rate}) => '最近 10 个每小时 ${rate} Q',
			'loggingControls.info.ratePer100' => ({required Object rate}) => '最近 100 个每小时 ${rate} Q',
			'loggingControls.info.distanceTo' => ({required Object distance}) => '相距 ${distance}，位于',
			'loggingControls.info.distanceBearingTo' => ({required Object distance, required Object bearing}) => '相距 ${distance}（${bearing}°），位于',
			'loggingControls.info.distanceBearingsTo' => ({required Object distance, required Object bearing, required Object reverse}) => '相距 ${distance}（${bearing}° / ${reverse}°），位于',
			'loggingControls.info.distanceAway' => ({required Object distance}) => '${distance} 距离',
			'loggingControls.info.distanceBearingAway' => ({required Object distance, required Object bearing}) => '${distance}（${bearing}°）距离',
			'loggingControls.info.distanceBearingsAway' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance}（${bearing}° / ${reverse}°）距离',
			'loggingControls.info.noticeFromScorer' => ({required Object scorer, required Object notice}) => '${scorer}：${notice}',
			'loggingControls.info.noticeDupe' => '重复！',
			'loggingControls.info.noticeNewBand' => '新波段',
			'loggingControls.info.noticeNewMode' => '新模式',
			'loggingControls.info.noticeNewDXCC' => '新 DXCC',
			'loggingControls.info.noticeNewState' => '新州',
			'loggingControls.info.noticeNewProvince' => '新省',
			'loggingControls.info.noticeNewDay' => '新的一天',
			'loggingControls.info.noticeNewRef' => '新参考',
			'loggingControls.info.noticeNewMult' => '新倍数',
			'loggingControls.info.noticeNewZone' => '新区',
			'loggingControls.info.noticeInvalidMode' => '模式错误',
			'loggingControls.info.noticeInvalidBand' => '波段错误',
			'loggingControls.info.noticeInvalidCategory' => '不可通联',
			'loggingControls.info.noticeOverTime' => '已超时',
			'loggingControls.info.noticeWorkedBefore' => '曾通联',
			'loggingControls.info.noticeNewPark' => '新公园',
			'loggingControls.info.noticeNewSection' => '新部门',
			'loggingControls.info.noticeBonusStation' => '奖励台站！',
			'loggingControls.info.noticeMissingExchange' => '无交换',
			'loggingControls.info.noticeInvalidExchange' => '交换错误',
			'loggingControls.info.noticeUnknownEvent' => '未知事件',
			'loggingControls.info.noticeIncompleteCall' => '呼号不完整——不计分',
			'loggingControls.info.noticeOurGrid' => '设置我方网格',
			'loggingControls.info.noticeRareCounty' => '稀有县！',
			'loggingControls.info.noticeOurLocation' => '设置我方县',
			'loggingControls.info.noticeShortGrid' => '网格太短',
			'formChrome.untitled' => '（无标题）',
			'formChrome.showMore' => '显示更多',
			'formChrome.showAll' => '显示全部',
			'formChrome.showFewer' => '显示更少',
			'formChrome.defaults' => '默认',
			'formChrome.search' => '搜索',
			'formChrome.clear' => '清除',
			'formChrome.openPage' => '打开页面',
			'formChrome.connected' => '已连接',
			'formChrome.notConnected' => '未连接',
			'formChrome.manage' => '管理',
			'formChrome.connect' => '连接',
			'formChrome.formTitle' => '表单',
			'formChrome.addItem' => ({required Object label}) => '添加${label}',
			'formChrome.editItem' => ({required Object label}) => '编辑${label}',
			'formChrome.multiselectStatus' => ({required Object shown, required Object total, required Object selected}) => '显示 ${shown} / ${total}（已选 ${selected} 个）',
			'formChrome.validationError' => ({required Object error}) => '验证错误：${error}',
			'formChrome.transformationError' => ({required Object error}) => '转换错误：${error}',
			'formChrome.notANumber' => '不是数字',
			'formChrome.actionError' => ({required Object error}) => '错误：${error}',
			'formChrome.removeItem' => '删除',
			'formChrome.deleteItemTitle' => ({required Object name}) => '删除 ${name}？',
			'formChrome.storageUnavailable' => '登录信息不可用',
			'formChrome.notSaved' => '未保存：无法存储此更改',
			'qsoEditForm.title' => '编辑 QSO',
			'qsoEditForm.operatorCall' => '操作员',
			'qsoEditForm.position' => '操作位',
			'qsoEditForm.ourGrid' => '我方网格',
			'qsoEditForm.theirName' => '姓名',
			'qsoEditForm.theirGrid' => '网格',
			'qsoEditForm.theirState' => '州',
			'qsoEditForm.band' => '波段',
			'qsoEditForm.notes' => '备注',
			'qsoEditForm.sectionQso' => 'QSO',
			'qsoEditForm.sectionTheir' => '对方信息',
			'qsoEditForm.sectionOur' => '我方信息',
			'qsoEditForm.sectionNotes' => '备注',
			'qsoEditForm.theirCity' => '城市',
			'qsoEditForm.theirCounty' => '县',
			'qsoEditForm.theirEntity' => '实体',
			'qsoEditForm.theirCqZone' => 'CQ 区',
			'qsoEditForm.theirItuZone' => 'ITU 区',
			'qsoEditForm.theirArrlSection' => 'ARRL 部门',
			'qsoEditForm.theirLat' => '纬度',
			'qsoEditForm.theirLon' => '经度',
			'qsoEditForm.theirPower' => '对方功率',
			'qsoList.empty' => '尚无 QSO——快去通联吧！',
			'qsoList.bandOrModeWarning' => '请确认您的波段和模式正确',
			'qsoList.today' => '今天',
			'qsoList.yesterday' => '昨天',
			'qsoList.tomorrow' => '明天',
			'qsoList.find.menuItem' => ({required Object shortcut}) => '在日志中查找（${shortcut}）',
			'qsoList.find.menuItemNoShortcut' => '在日志中查找',
			'qsoList.find.hint' => 'QSO 编号或呼号',
			'qsoList.find.noMatches' => '无匹配',
			'qsoList.find.noOperationQsos' => '此操作中没有 QSO',
			'qsoList.find.noPeriodQsos' => '此时段内没有 QSO',
			'qsoList.find.outsideQsosOne' => '此操作以外的 1 个 QSO',
			'qsoList.find.outsideQsosOther' => ({required Object count}) => '此操作以外的 ${count} 个 QSO',
			'qsoList.find.pastQsosOne' => '1 个以往的 QSO',
			'qsoList.find.pastQsosOther' => ({required Object count}) => '${count} 个以往的 QSO',
			'loggingPanel.stats' => '操作统计',
			'loggingPanel.scoring' => '计分',
			'loggingPanel.duplicates' => '重复',
			'fyi.swrAlert' => ({required Object swr}) => 'SWR 过高 ${swr}',
			'fyi.swrWarning' => ({required Object swr}) => 'SWR ${swr}',
			'fyi.respotIn' => ({required Object seconds}) => '${seconds} 秒后重新 Spot',
			'fyi.spottedBy' => ({required Object spotter}) => '由 ${spotter} Spot',
			'fyi.spottedByOn' => ({required Object spotter, required Object freq}) => '由 ${spotter} 在 ${freq} Spot',
			'fyi.run' => 'Run',
			'fyi.sp' => 'S&P',
			'callInfo.qrz' => 'QRZ',
			'callInfo.showImage' => '显示图片',
			'callInfo.loadPhotoFrom' => ({required Object host}) => '从 ${host} 加载照片',
			'callInfo.imageUnavailable' => '照片不可用',
			'callInfo.photo' => '照片',
			'callInfo.notes' => '备注',
			'callInfo.distanceTo' => ({required Object distance}) => '相距 ${distance}，位于',
			'callInfo.distanceBearingTo' => ({required Object distance, required Object bearing}) => '相距 ${distance}（${bearing}°），位于',
			'callInfo.distanceBearingsTo' => ({required Object distance, required Object bearing, required Object reverse}) => '相距 ${distance}（${bearing}° / ${reverse}°），位于',
			'callInfo.distanceAway' => ({required Object distance}) => '${distance} 距离',
			'callInfo.distanceBearingAway' => ({required Object distance, required Object bearing}) => '${distance}（${bearing}°）距离',
			'callInfo.distanceBearingsAway' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance}（${bearing}° / ${reverse}°）距离',
			'callInfo.awayPortable' => '便携',
			'callInfo.awayMobile' => '移动',
			'callInfo.awayMaritimeMobile' => '海上移动',
			'callInfo.awayAeronauticalMobile' => '航空移动',
			'callInfo.awayParachuteMobile' => '跳伞移动',
			'callInfo.withAway' => ({required Object place, required Object away}) => '${place}（${away}）',
			'callInfo.thisOpCountOne' => '本操作中有 1 个 QSO',
			'callInfo.thisOpCountOther' => ({required Object count}) => '本操作中有 ${count} 个 QSO',
			'callInfo.otherOpsCountOne' => '其他操作中有 1 个 QSO',
			'callInfo.otherOpsCountOther' => ({required Object count}) => '其他操作中有 ${count} 个 QSO',
			'callInfo.andMore' => ({required Object count}) => '…还有 ${count} 条',
			'callInfo.withCall' => ({required Object call}) => '与 ${call}',
			'callInfo.fromOperation' => ({required Object where}) => '来自 ${where}',
			'callInfo.history.last7days' => ({required Object n}) => '过去 7 天内有 ${n} 条',
			'callInfo.history.today' => ({required Object n}) => '今天有 ${n} 条',
			'callInfo.history.qsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${n} 个 QSO', ), 
			'settings.title' => '设置',
			'settings.language' => '语言',
			'settings.languageSystem' => ({required Object language}) => '跟随系统设置（${language}）',
			'settings.theme.title' => '主题模式',
			'settings.theme.system' => '跟随系统设置',
			'settings.theme.light' => '浅色',
			'settings.theme.dark' => '深色',
			'settings.themeDescription.system' => '当前跟随系统设置',
			'settings.themeDescription.light' => '当前始终使用浅色模式',
			'settings.themeDescription.dark' => '当前始终使用深色模式',
			'settings.fontScale' => '字体缩放',
			'settings.fontScaleOpts.smallestMinusMinus' => '最小--',
			'settings.fontScaleOpts.smallestMinus' => '最小-',
			'settings.fontScaleOpts.smallest' => '最小',
			'settings.fontScaleOpts.smaller' => '更小',
			'settings.fontScaleOpts.normal' => '正常',
			'settings.fontScaleOpts.larger' => '更大',
			'settings.fontScaleOpts.largest' => '最大',
			'settings.fontScaleOpts.largestPlus' => '最大+',
			'settings.fontScaleOpts.largestPlusPlus' => '最大++',
			'settings.keepDeviceAwake.title' => '保持设备唤醒',
			'settings.keepDeviceAwake.descriptionOn' => '当前在日志视图中或同步进行时保持唤醒',
			'settings.keepDeviceAwake.descriptionOff' => '当前照常休眠',
			'settings.layoutDensity' => '布局密度',
			'settings.layoutDensityOpts.auto' => '自动',
			'settings.layoutDensityOpts.densest' => '最紧凑',
			'settings.layoutDensityOpts.dense' => '紧凑',
			'settings.layoutDensityOpts.normal' => '正常',
			'settings.layoutDensityOpts.sparse' => '宽松',
			'settings.layoutDensityOpts.sparsest' => '最宽松',
			'settings.layoutDensityClamped' => ({required Object effective}) => '窗口太矮，当前使用${effective}',
			'settings.layoutDensityAtLimit' => '已达极限',
			'settings.distanceUnits' => '距离单位',
			'settings.distanceUnitsOpts.kilometers' => '公里',
			'settings.distanceUnitsOpts.miles' => '英里',
			'settings.userInterface' => '用户界面',
			'settings.logging.title' => '日志',
			'settings.logging.leftieMode.title' => '左撇子模式',
			'settings.logging.leftieMode.descriptionOn' => '当前使用左手布局',
			'settings.logging.leftieMode.descriptionOff' => '当前使用右手布局',
			'settings.logging.countryFlags.title' => '国家旗帜',
			'settings.logging.countryFlags.dx' => '仅为 DX 通联显示',
			'settings.logging.countryFlags.all' => '为所有通联显示旗帜',
			'settings.logging.countryFlags.none' => '不显示任何旗帜',
			'settings.logging.countryFlagsDescription.dx' => '当前仅为 DX 通联显示旗帜',
			'settings.logging.countryFlagsDescription.all' => '当前为所有通联显示旗帜',
			'settings.logging.countryFlagsDescription.none' => '当前不显示任何旗帜',
			'settings.logging.suggestDefaultOperator.title' => '建议操作员',
			'settings.logging.suggestDefaultOperator.descriptionOn' => '当前在操作使用其他台站呼号时，建议将您的呼号作为操作员',
			'settings.logging.suggestDefaultOperator.descriptionOff' => '当前操作员留空，除非您自行填写',
			'settings.logging.showBearing.title' => '显示方位',
			'settings.logging.showBearing.descriptionOn' => '当前显示到台站的预计方位',
			'settings.logging.showBearing.descriptionOff' => '当前不显示方位信息',
			'settings.logging.showReverseBearing.title' => '同时显示反向方位',
			'settings.logging.showReverseBearing.descriptionOn' => '当前同时显示从台站出发的方位，如“45° / 225°”',
			'settings.logging.showReverseBearing.descriptionOff' => '当前仅显示到台站的方位',
			'settings.logging.swapLoggingFields.title' => '调换日志字段',
			'settings.logging.swapLoggingFields.oursFirst' => '我方在前',
			'settings.logging.swapLoggingFields.theirsFirst' => '对方在前',
			'settings.logging.swapLoggingFields.byStyle' => '按 Run / S&P',
			'settings.logging.swapLoggingFieldsDescription.oursFirst' => '当前始终先显示我方字段',
			'settings.logging.swapLoggingFieldsDescription.theirsFirst' => '当前始终先显示对方字段',
			'settings.logging.swapLoggingFieldsDescription.byStyle' => '当前在 S&P 时先显示对方字段',
			'settings.logging.trackOpStyle.title' => '跟踪 Run / S&P 通联方式',
			'settings.logging.trackOpStyle.never' => '从不',
			'settings.logging.trackOpStyle.keyer' => '使用键控器时',
			'settings.logging.trackOpStyle.always' => '始终',
			'settings.logging.trackOpStyleDescription.never' => '当前不跟踪您是 Run 还是 S&P',
			'settings.logging.trackOpStyleDescription.keyer' => '当前在操作中一旦您发送消息，或自行选择 Run 或 S&P，即开始跟踪',
			'settings.logging.trackOpStyleDescription.always' => '当前跟踪您是 Run 还是 S&P，并记录在每个通联上',
			'settings.logging.alwaysShowStyle.title' => '始终显示 Run/S&P 指示',
			'settings.logging.alwaysShowStyle.descriptionOn' => '当前在 Run 或 S&P 时都显示',
			'settings.logging.alwaysShowStyle.descriptionOff' => '当前仅在 Run 时显示',
			'settings.logging.autoAdvanceFields.title' => '字段自动跳转',
			'settings.logging.autoAdvanceFields.description' => '输入完整值后自动跳到下一字段，仅限部分字段（标有 *）',
			'settings.logging.defaultReport.title' => '默认报告——电话',
			'settings.logging.defaultReport.description' => '在 SSB、FM 或 AM 下，发送或接收留空时使用',
			'settings.logging.defaultReportCW.title' => '默认报告——CW 和数据',
			'settings.logging.defaultReportCW.description' => '在 CW、RTTY 及其他数据模式下，发送或接收留空时使用',
			'settings.logging.invalidReport' => ({required Object example}) => '报告不完整：请用数字填写，例如 ${example}',
			'settings.logging.defaultReportFT8.title' => '默认报告——FT8 和弱信号模式',
			'settings.logging.defaultReportFT8.description' => '在 FT8、FT4、JS8、Q65 及 JT 系列模式下，发送或接收留空时使用',
			'settings.logging.numbersRow.title' => '数字行',
			'settings.logging.numbersRow.description' => '记录时在键盘上方显示一行数字键',
			'settings.logging.numbersRowExtra.title' => '斜杠和句点键',
			'settings.logging.numbersRowExtra.description' => '添加一个随上下文变化的键：呼号时为“/”，数字时为“.”',
			'settings.logging.numbersRowVibrate.title' => '按键时振动',
			'settings.logging.numbersRowVibrate.description' => '点击数字键时提供触感反馈',
			'settings.logging.bands' => '首选波段',
			'settings.logging.modes' => '首选模式',
			'settings.catServer.title' => 'CAT 服务器',
			'settings.catServer.description' => '允许其他应用（WSJT-X、日志程序等）通过 Ham2K Power Logger 控制电台。',
			'settings.catServer.protocol' => '协议',
			'settings.catServer.protocolOpts.off' => '已禁用',
			'settings.catServer.protocolOpts.rigctld' => 'Hamlib rigctld',
			'settings.catServer.protocolOpts.flrig' => 'flrig',
			'settings.catServer.protocolOpts.hrd' => 'Ham Radio Deluxe®',
			'settings.catServer.protocolOpts.n3fjp' => 'N3FJP',
			'settings.catServer.port' => '端口',
			'settings.catServer.openAccess' => '开放访问',
			'settings.catServer.openAccessOn' => '本地网络上的任何电脑都可以连接。',
			'settings.catServer.openAccessOff' => '只有此电脑上的应用可以连接。',
			'settings.catServer.allowTransmit' => '允许应用发射',
			'settings.catServer.allowTransmitOn' => ({required Object minutes}) => '应用可以按下电台的 PTT，每次最长 ${minutes} 分钟。',
			'settings.catServer.allowTransmitOnNetwork' => ({required Object minutes}) => '本地网络上任何电脑上的应用都可以按下电台的 PTT，每次最长 ${minutes} 分钟。',
			'settings.catServer.allowTransmitOff' => '应用无法按下电台的 PTT。请使用 VOX 或它们自己的 PTT 设置。',
			'settings.catServer.allowTransmitUnsupported' => 'Ham2K Power Logger 无法按下主 VFO 电台的 PTT，因此应用无法通过它发射。',
			'settings.catServer.off' => '已关闭。',
			'settings.catServer.starting' => ({required Object protocol}) => '${protocol}，正在启动…',
			'settings.catServer.listening' => ({required Object protocol, required Object port, required Object clients}) => '${protocol} 正在监听端口 ${port}。已连接客户端：${clients}。',
			'settings.catServer.listeningNoRadio' => ({required Object protocol, required Object port}) => '${protocol} 正在监听端口 ${port}，但未连接主 VFO 电台。',
			'settings.catServer.failed' => ({required Object protocol, required Object port, required Object error}) => '${protocol} 无法监听端口 ${port}：${error}',
			'settings.catServer.portInUse' => ({required Object protocol, required Object port}) => '${protocol} 无法监听端口 ${port}：另一个程序正在使用它，通常是 ${protocol} 本身。请关闭该程序或选择其他端口。',
			'settings.catServer.portDenied' => ({required Object protocol, required Object port}) => '${protocol} 无法监听端口 ${port}：此电脑不允许。请选择 1024 以上的端口。',
			'settings.catServer.stopped' => ({required Object protocol, required Object port}) => '${protocol} 已停止监听端口 ${port}。正在重试…',
			'settings.cluster.title' => 'DX Cluster',
			'settings.cluster.description' => '扩展用来发布和读取 Spot 的服务器，以操作员身份登录。',
			'settings.cluster.connect' => '连接到 Cluster',
			'settings.cluster.connectOn' => '扩展在需要时连接到 Cluster',
			'settings.cluster.connectOff' => '不会连接到 Cluster',
			'settings.cluster.nodeFilters' => '在 Cluster 上设置筛选',
			'settings.cluster.nodeFiltersOn' => '扩展会缩小 Cluster 发给您的内容，对您的其他 Cluster 程序同样生效',
			'settings.cluster.nodeFiltersOff' => 'Cluster 发送其针对您呼号的筛选所放行的全部内容',
			'settings.cluster.console' => '显示控制台',
			'settings.cluster.consoleDescription' => 'Cluster 发送的内容，以及输入命令的地方',
			'settings.cluster.consoleTitle' => 'Cluster 控制台',
			'settings.cluster.consoleConnect' => '连接',
			'settings.cluster.consoleDisconnect' => '断开连接',
			'settings.cluster.consoleCommand' => '命令',
			'settings.cluster.consoleEmpty' => '暂无内容。请连接，或等待扩展使用 Cluster。',
			'settings.cluster.consoleRetry' => ({required Object command}) => '正在重新发送：${command}',
			'settings.cluster.consoleGaveUp' => ({required Object command, required Object reason}) => '未发送：${command}（${reason}）',
			'settings.cluster.server' => 'Cluster 服务器',
			'settings.cluster.selectServer' => '选择服务器',
			'settings.cluster.serverOther' => '其他',
			'settings.cluster.serverOtherIncomplete' => ({required Object node}) => '尚未输入主机，因此 Spot 发往 ${node}',
			'settings.cluster.customHost' => '服务器',
			_ => null,
		} ?? switch (path) {
			'settings.cluster.customPort' => '端口',
			'settings.cluster.password' => '密码',
			'settings.cluster.passwordDescription' => '仅在需要时填写',
			'settings.cluster.passwordStored' => ({required Object node}) => '已保存 ${node} 的密码',
			'settings.cluster.scrollback' => '保留行数',
			'settings.cluster.scrollbackOpt' => ({required Object count}) => '${count} 行',
			'settings.cluster.connection' => '连接',
			'settings.cluster.statusIdle' => '未连接。扩展需要时会自动连接。点击以测试。',
			'settings.cluster.statusConnecting' => ({required Object node}) => '正在连接 ${node}…',
			'settings.cluster.statusConnected' => ({required Object call, required Object node}) => '已以 ${call} 身份连接到 ${node}。',
			'settings.cluster.statusFailed' => ({required Object node, required Object reason}) => '无法连接到 ${node}：${reason}',
			'settings.cluster.statusUnsupported' => '网页版中不可用。',
			'settings.cluster.statusOff' => '已关闭。开启“连接到 Cluster”即可使用。',
			'settings.cluster.errors.noCall' => '没有可用于登录的操作员呼号',
			'settings.cluster.errors.connectFailed' => '该节点无法访问',
			'settings.cluster.errors.needsPassword' => '该节点要求输入密码，但没有已保存的密码',
			'settings.cluster.errors.loginFailed' => '该节点未接受登录',
			'settings.cluster.errors.disconnected' => '该节点关闭了连接',
			'settings.cluster.errors.timeout' => '该节点没有应答',
			'settings.cluster.errors.off' => '“连接到 Cluster”已关闭',
			'settings.spotting.title' => 'Spot',
			'settings.spotting.respotInterval' => '自动重新 Spot 间隔',
			'settings.spotting.minutes' => ({required Object minutes}) => '${minutes} 分钟',
			'settings.spotting.autoRespotByDefault' => '默认自动重新 Spot',
			'settings.spotting.autoRespotByDefaultOn' => '发布任何 Spot 后都会启用自动重新 Spot',
			'settings.spotting.autoRespotByDefaultOff' => '需要您手动启用自动重新 Spot',
			'settings.spotting.pulseBeforeRespot' => '每次自动重新 Spot 前闪烁',
			'settings.spotting.pulseBeforeRespotOn' => ({required Object seconds}) => '每次重新 Spot 前的 ${seconds} 秒内，Spot 按钮会闪烁蓝色',
			'settings.spotting.pulseBeforeRespotOff' => '自动重新 Spot 前不闪烁',
			'settings.spotting.localSpots' => '启用本地 Spot',
			'settings.spotting.localSpotsDescription' => '将您听到的呼号保存到 Spot 列表',
			'settings.spotting.destinations' => '发送目标',
			'settings.spotting.destinationAll' => '所有 Spot',
			'settings.spotting.destinationQrvQrt' => '仅 QRV 和 QRT',
			'settings.spotting.destinationExceptAuto' => '除自动重新 Spot 外的所有 Spot',
			'settings.spotting.destinationNone' => '不发送 Spot',
			'settings.radio.title' => 'CAT 控制',
			'settings.radio.loggingAndCat' => '日志与 CAT',
			'settings.radio.tuningSection' => '调谐',
			'settings.radio.keyerSection' => '键控器',
			'settings.radio.servicesSection' => '服务',
			'settings.radio.stationConfigurationSection' => '台站配置',
			'settings.radio.moreSettings' => '更多台站配置设置',
			'settings.radio.units.ms' => 'ms',
			'settings.radio.units.kHz' => 'kHz',
			'settings.radio.units.kHzPerSecond' => 'kHz/s',
			'settings.radio.units.hz' => 'Hz',
			'settings.radio.pttKey.title' => '用键盘控制 PTT',
			'settings.radio.pttKey.modes.off' => '否',
			'settings.radio.pttKey.modes.toggle' => '切换',
			'settings.radio.pttKey.modes.hold' => '按住',
			'settings.radio.pttKey.descriptions.off' => '键盘不控制电台发射。',
			'settings.radio.pttKey.descriptions.toggle' => '在电话模式下，按 PTT 键使电台发射，再按一次停止发射。一分钟后会自动停止发射。',
			'settings.radio.pttKey.descriptions.hold' => '在电话模式下，按住 PTT 键期间电台发射，最长一分钟。',
			'settings.radio.pttKey.key' => 'PTT 键',
			'settings.radio.pttKey.pill' => 'TX',
			'settings.radio.pttKey.transmitting' => '正在发射',
			'settings.radio.smartVfoSnap.title' => '智能 VFO 吸附',
			'settings.radio.smartVfoSnap.descriptionOn' => '当前会在您停止转动旋钮后，将频率取整到合适的步进。仅限语音模式。',
			'settings.radio.smartVfoSnap.descriptionOff' => '当前精确停留在您调谐到的频率。',
			'settings.radio.snapDebounce.title' => '智能吸附：稳定延迟',
			'settings.radio.snapDebounce.description' => '旋钮需要停止多久才对频率取整。时间短则反应即时；时间长则为慢速调谐留出余地。',
			'settings.radio.snapLongMove.title' => '智能吸附：长距离移动',
			'settings.radio.snapLongMove.description' => '移动距离达到此值时，无论最后转得多慢，频率都会取整到整 kHz。',
			'settings.radio.snapMinMove.title' => '智能吸附：最小移动',
			'settings.radio.snapMinMove.description' => '移动距离小于此值时不对频率取整，微调不受影响。',
			'settings.radio.snapMinSpeed.title' => '智能吸附：最慢移动',
			'settings.radio.snapMinSpeed.description' => '旋钮转动速度低于此值时不对频率取整，长距离移动除外。',
			'settings.radio.enterSends.pillOff' => 'ESM 关',
			'settings.radio.enterSends.pillRun' => 'ESM Run',
			'settings.radio.enterSends.pillSp' => 'ESM S&P',
			'settings.radio.enterSends.field' => 'Enter 发送消息',
			'settings.radio.enterSends.off' => '关闭',
			'settings.radio.enterSends.run' => 'Run',
			'settings.radio.enterSends.sp' => 'S&P',
			'settings.radio.enterSends.semantics' => ({required Object state}) => 'Enter 发送消息：${state}。点击更改。',
			'settings.radio.keyerSpeed.title' => '键控器速度',
			'settings.radio.keyerSpeed.unit' => 'WPM',
			'settings.radio.keyerSpeed.pill' => ({required Object wpm}) => '${wpm} wpm',
			'settings.radio.cwMessages.title' => 'CW 键控器消息',
			'settings.radio.cwMessages.notSupported' => '当前电台不支持 CW 键控',
			'settings.radio.cwMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.cwMessages.messageTitle' => ({required Object n}) => '消息 ${n}',
			'settings.radio.cwMessages.labelField' => '标签',
			'settings.radio.cwMessages.labelKey' => ({required Object n}) => 'F${n} 标签',
			'settings.radio.cwMessages.details' => '详情',
			'settings.radio.cwMessages.empty' => '（空）',
			'settings.radio.cwMessages.sets' => '消息组',
			'settings.radio.cwMessages.setDefault' => '默认',
			'settings.radio.cwMessages.setPota' => 'POTA',
			'settings.radio.cwMessages.setEsm' => 'ESM 消息',
			'settings.radio.cwMessages.setSaved' => '我的消息',
			'settings.radio.cwMessages.setsTitle' => 'CW 消息组',
			'settings.radio.cwMessages.manageSets' => '管理 CW 消息组…',
			'settings.radio.cwMessages.fileLabel' => 'Ham2K CW 消息组',
			'settings.radio.cwMessages.fileStem' => 'CW 消息',
			'settings.radio.cwMessages.repeat' => '重复消息 1',
			'settings.radio.cwMessages.repeatShort' => '重复 M1',
			'settings.radio.cwMessages.cooldown' => '重复前的冷却时间',
			'settings.radio.cwMessages.cooldownSeconds' => ({required Object n}) => '${n} 秒',
			'settings.radio.cwMessages.repeatWait' => '正在重复',
			'settings.radio.cwMessages.keyboard' => '输入即发送',
			'settings.radio.cwMessages.keyboardField' => '输入即发送',
			'settings.radio.cwMessages.help' => '帮助',
			'settings.radio.cwMessages.helpTitle' => '编写 CW 消息',
			'settings.radio.cwMessages.helpIntro' => '消息可以使用模板，支持以下值：',
			'settings.radio.cwMessages.helpOpCall' => '您的呼号',
			'settings.radio.cwMessages.helpQsoCall' => '对方的呼号——在 // 堆栈中，是将要记录的那个呼号',
			'settings.radio.cwMessages.helpQsoFullCall' => '对方的呼号，前提是呼号有效；只有部分呼号时为空',
			'settings.radio.cwMessages.helpQsoPartial' => '部分呼号；已有完整的有效呼号时为空',
			'settings.radio.cwMessages.helpQsoNextCall' => '在 // 堆栈中，下一个将被选中记录的呼号，前提是它是完整的有效呼号',
			'settings.radio.cwMessages.helpQsoNextPartial' => '在 // 堆栈中，记录当前通联后的下一个部分呼号',
			'settings.radio.cwMessages.helpQsoName' => '对方的名字，以输入的为准，否则取自查询结果',
			'settings.radio.cwMessages.helpQsoState' => '对方的州，以输入的为准，否则取自查询结果',
			'settings.radio.cwMessages.helpKeyerMsg' => '在另一条消息中插入消息 1 实际发送的内容。适用于消息 1 到 8',
			'settings.radio.cwMessages.helpQsoRst' => '您发送的报告',
			'settings.radio.cwMessages.helpQsoSerial' => '您的序号，用于需要发送序号的竞赛',
			'settings.radio.cwMessages.helpPad' => '用零补足到指定位数：7 发送为 007',
			'settings.radio.cwMessages.helpCut' => '缩写数字，T 代表 0，N 代表 9：599 发送为 5NN',
			'settings.radio.cwMessages.helpCutDigits' => '在引号中指定要缩写的数字——0 为 T，1 为 A，5 为 E，9 为 N',
			'settings.radio.cwMessages.helpFullExample' => '完整示例：',
			'settings.radio.cwMessages.helpExample' => '发送 W1AW 5NN TT7',
			'settings.radio.cwMessages.helpEsmIntro' => '开启“Enter 发送消息”后，按 Enter 会像 N1MM 那样按功能键发送对应的消息。ESM 消息组初始包含以下内容：',
			'settings.radio.cwMessages.helpEsmCq' => 'Run 时，呼号字段为空时按 Enter 呼叫 CQ',
			'settings.radio.cwMessages.helpEsmExchange' => '您的交换：Run 时在对方呼号之后发送，S&P 时在对方回答之后发送',
			'settings.radio.cwMessages.helpEsmThanks' => '致谢，在通联记录之后发送：qso 是刚记录的通联，next 是下一个通联',
			'settings.radio.cwMessages.helpEsmMyCall' => 'S&P 时，向您回答的台站发送您的呼号',
			'settings.radio.cwMessages.helpEsmHisCall' => 'Run 时，在您的交换之前发送对方的呼号',
			'settings.radio.cwMessages.helpEsmAgain' => '完全没有抄收到对方的交换时，请对方重发',
			'settings.radio.cwMessages.helpEsmStackThanks' => '建议用于 // 堆栈的 F3：先致谢，再呼叫堆栈中的下一个台站并发送您的交换，或回问部分呼号（TU KR?）；堆栈已空时只发 TU',
			'settings.radio.keyerControl.label' => '键控器',
			'settings.radio.keyerControl.cw' => 'WPM',
			'settings.radio.keyerControl.cwSpeed' => ({required Object wpm}) => '${wpm} WPM',
			'settings.radio.keyerControl.voice' => '语音',
			'settings.radio.voiceMessages.title' => '语音键控器消息',
			'settings.radio.voiceMessages.notSupported' => '当前电台不支持语音消息',
			'settings.radio.voiceMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.voiceMessages.message' => ({required Object n}) => '消息 ${n}',
			'settings.radio.voiceMessages.messageTitle' => ({required Object n}) => '语音存储 ${n}',
			'settings.radio.voiceMessages.labelField' => '标签',
			'settings.radio.voiceMessages.labelKey' => ({required Object n}) => '语音存储 ${n} 标签',
			'settings.radio.voiceMessages.durationSeconds' => ({required Object n}) => '${n} s',
			'settings.radio.voiceMessages.emptyOnRadio' => '空',
			'settings.radio.voiceMessages.notMeasured' => '未知长度',
			'settings.radio.voiceMessages.recordButton' => '录制',
			'settings.radio.voiceMessages.stopButton' => '停止',
			'settings.radio.voiceMessages.repeat' => '重复消息 1',
			'settings.radio.voiceMessages.recordHelpTitle' => ({required Object model}) => '${model} 说明：',
			'settings.radio.voiceMessages.namedOnDevice' => ({required Object device}) => '这些语音存储位于 ${device} 的电台中。它们的名称和长度属于该设备。',
			'settings.radio.voiceMessages.namedOnRadio' => '保存在电台中，电台的其他客户端也能看到。',
			'settings.radio.voiceMessages.recordHelpYaesuDvs' => '等待电台上出现 [REC] 指示，然后按住 PTT 按钮录制您的消息。松开 PTT 之前，请先按此应用中的停止按钮结束录制，以免录入多余的咔嗒声。',
			'settings.radio.voiceMessages.recordHelpFt891' => '等待 [REC] 指示至少闪烁四次，然后按住 PTT 按钮录制您的消息。松开 PTT 之前，请先按此应用中的停止按钮结束录制，以免录入多余的咔嗒声。',
			'settings.radio.voiceMessages.recordHelpK3' => '调整 MIC 增益，使语音峰值时 ALC 显示 5 格。短按 REC（切勿按 PTT），再按 M1–M4，说话，然后短按 REC 停止。按住 REC 可在电台的两个存储组之间切换。',
			'settings.radio.voiceMessages.pill' => '语音',
			'settings.radio.voiceMessages.play' => ({required Object n}) => '播放语音存储 ${n}',
			'settings.radio.voiceMessages.stop' => '停止',
			'settings.radio.voiceMessages.record' => ({required Object n}) => '录制语音存储 ${n}',
			'settings.radio.voiceMessages.stopRecording' => '停止录音',
			'settings.radio.voiceMessages.playing' => '正在播放…',
			'settings.radio.voiceMessages.recording' => '正在录音…',
			'settings.radio.voiceMessages.recordingMemory' => ({required Object label}) => '正在录制 ${label}',
			'settings.radio.voiceMessages.doubtful' => '电台播放了吗？它马上就报告空闲了。',
			'settings.radio.voiceMessages.recordOnRadio' => '语音存储必须在电台上直接录制。',
			'settings.radio.voiceMessages.sets' => '消息组',
			'settings.radio.voiceMessages.soundFilesSet' => '此电脑上的声音文件',
			'settings.radio.voiceMessages.openFileButton' => '打开文件',
			'settings.radio.voiceMessages.deleteSetConfirm' => ({required Object name}) => '删除 ${name} 及其录音？无法撤销。',
			'settings.radio.voiceMessages.setsTitle' => '语音消息组',
			'settings.radio.voiceMessages.manageSets' => '管理语音消息组…',
			'settings.radio.voiceMessages.fileLabel' => 'Ham2K 语音消息组',
			'settings.radio.voiceMessages.fileStem' => '语音消息',
			'settings.radio.voiceMessages.output' => '音频发送到',
			'settings.radio.voiceMessages.outputFor' => ({required Object radio}) => '电台 ${radio} 的音频发送到',
			'settings.radio.voiceMessages.input' => '录音来源',
			'settings.radio.voiceMessages.outputRadio' => '通过网络发送到电台',
			'settings.radio.voiceMessages.inputDefault' => '系统默认',
			'settings.radio.voiceMessages.pickDevice' => '选择声音设备',
			'settings.radio.voiceMessages.deviceMissing' => ({required Object name}) => '${name}（未连接）',
			'settings.radio.voiceMessages.lead' => 'PTT 按下延迟',
			'settings.radio.voiceMessages.tail' => 'PTT 释放延迟',
			'settings.radio.voiceMessages.millis' => ({required Object n}) => '${n} ms',
			'settings.radio.voiceMessages.listenButton' => '试听',
			'settings.radio.voiceMessages.notRecorded' => '未录制',
			'settings.radio.voiceMessages.unplayable' => '无法播放此文件',
			'settings.radio.voiceMessages.problemNoOutput' => '播放消息前，请先选择向电台输送音频的声音设备。',
			'settings.radio.voiceMessages.problemOutputMissing' => '向电台输送音频的声音设备未连接。',
			'settings.radio.voiceMessages.problemInputMissing' => '录音设备未连接。',
			'settings.radio.voiceMessages.problemDeviceFailed' => '无法打开声音设备。',
			'settings.radio.voiceMessages.problemNotRecorded' => '该消息尚无录音。',
			'settings.radio.voiceMessages.problemRecordingSilent' => '录音设备没有录到任何声音，因此消息保持原样。请检查输入，并确认此应用已获准使用麦克风。',
			'settings.radio.voiceMessages.problemRadioAudioUnavailable' => '电台目前不接收来自此应用的音频。这需要与电台建立网络连接。',
			'settings.radio.voiceMessages.problemSourceRefused' => '电台没有把发射音频切换到此应用，因此消息已停止。请将电台设置为发射此应用的音频。',
			'settings.radio.voiceMessages.problemCannotKey' => '此电台无法通过 CAT 控制发射，因此电脑无法向它播放消息。',
			'settings.radio.voiceMessages.problemUnplayable' => '该消息的文件不是此应用能播放的声音文件。请使用 WAV、FLAC 或 MP3 文件，或重新录制。',
			'settings.radio.voiceMessages.problemRecordingFailed' => '录音中途中断，因此消息保持原样。请检查录音设备是否仍然连接，以及磁盘是否有足够空间。',
			'settings.radio.voiceMessages.problemFileFailed' => '录音无法保存到该消息的位置，因此消息保持原样。',
			'settings.radio.voiceMessages.problemWordsMissing' => ({required Object words}) => '该消息需要您尚未录制的词语：${words}。',
			'settings.radio.voiceMessages.problemTemplateFailed' => ({required Object error}) => '该消息的模板有问题：${error}',
			'settings.radio.voiceMessages.problemNoOperation' => '用您的词语说出的消息需在操作或追逐中播放，因为那里才有相应的通联。',
			'settings.radio.voiceMessages.problemNothingSaid' => '该消息对此通联没有可说的内容。',
			'settings.radio.voiceMessages.templateField' => '用我的词语说出',
			'settings.radio.voiceMessages.templateHelp' => '留空则播放录音。否则，消息会用您录制的词语说出，并按每个通联填入以下值：',
			'settings.radio.voiceMessages.help' => '帮助',
			'settings.radio.voiceMessages.helpTitle' => '用您的词语说出消息',
			'settings.radio.voiceMessages.helpFullExample' => '一条完整的消息：',
			'settings.radio.voiceMessages.helpExample' => '对方的呼号、对方的报告，以及您录制的“QSL?”',
			'settings.radio.voiceMessages.playOnRadio' => '在电台上播放',
			'settings.radio.voiceMessages.templateHelpCall' => '对方的呼号',
			'settings.radio.voiceMessages.templateHelpReport' => '您给对方的报告',
			'settings.radio.voiceMessages.templateHelpMessage' => '消息 2 的录音，按原样播放',
			'settings.radio.voiceMessages.voiced' => '用您的词语说出',
			'settings.radio.voiceMessages.willSay' => ({required Object words}) => '将说：${words}',
			'settings.radio.voiceMessages.willSayMissing' => ({required Object words}) => '尚未录制：${words}',
			'settings.radio.voiceMessages.previewNoOperation' => '打开一个操作，即可查看它会说什么。',
			'settings.radio.voiceMessages.wordsDescription' => '用您自己的声音说出呼号、数字等。',
			'settings.radio.voiceWords.title' => '词语录音',
			'settings.radio.voiceWords.callField' => '操作员的词语',
			'settings.radio.voiceWords.intro' => '每个词或数字连续快速录三遍，就像您念呼号时那样。较长的短语只录一遍。可以再录一次，最多五次，消息会混用这些录音，因此每次听起来都不一样。',
			'settings.radio.voiceWords.recordAnother' => '再录一次',
			'settings.radio.voiceWords.reading' => ({required Object n}) => '录音 ${n}',
			'settings.radio.voiceWords.takeOpening' => ({required Object n}) => '第一遍 ${n}',
			'settings.radio.voiceWords.takeMiddle' => ({required Object n}) => '中间一遍 ${n}',
			'settings.radio.voiceWords.takeClosing' => ({required Object n}) => '最后一遍 ${n}',
			'settings.radio.voiceWords.deleteReading' => '删除录音',
			'settings.radio.voiceWords.deleteReadingTitle' => ({required Object word}) => '删除“${word}”的这段录音？',
			'settings.radio.voiceWords.recordAll' => '全部录制',
			'settings.radio.voiceWords.deleteAll' => '全部删除',
			'settings.radio.voiceWords.deleteAllTitle' => ({required Object call}) => '删除 ${call} 的所有录音？',
			'settings.radio.voiceWords.recordAllIntro' => '像在空中通联时那样读出每一项，然后停止。您说的每个词会单独回放：可以采用并继续下一个，或重新录制。',
			'settings.radio.voiceWords.recordAllSet' => ({required Object n, required Object missing, required Object total}) => '第 ${n} 组：还有 ${missing} / ${total} 待录制',
			'settings.radio.voiceWords.recordAllDone' => '每个词的每一遍都已录满五次。',
			'settings.radio.voiceWords.reRecord' => '重新录制（退格键）',
			'settings.radio.voiceWords.acceptNext' => '下一个（空格键）',
			'settings.radio.voiceWords.recordSpace' => '录制（空格键）',
			'settings.radio.voiceWords.stopSpace' => '停止（空格键）',
			'settings.radio.voiceWords.skip' => '跳过',
			'settings.radio.voiceWords.splitWordCount' => '未能找到其中的每个词。请再读一遍，稍微清楚一些。',
			'settings.radio.voiceWords.recordingOne' => ({required Object word}) => '请说“${word} ${word} ${word}”，然后按停止。',
			'settings.radio.voiceWords.recordingOnce' => ({required Object words}) => '请说“${words}”，然后按停止。',
			'settings.radio.voiceWords.notRecorded' => '未录制',
			'settings.radio.voiceWords.addPhrase' => '添加短语',
			'settings.radio.voiceWords.phraseField' => '短语，按您在消息中的写法',
			'settings.radio.voiceWords.deletePhrase' => '删除短语',
			'settings.radio.voiceWords.tryField' => '试说',
			'settings.radio.voiceWords.pauseLetters' => '字母间停顿',
			'settings.radio.voiceWords.pauseWords' => '词语间停顿',
			'settings.radio.voiceWords.pauseValue' => ({required Object ms}) => '${ms} ms',
			'settings.radio.voiceWords.speed' => '速度',
			'settings.radio.voiceWords.speedValue' => ({required Object speed}) => '${speed}×',
			'settings.radio.voiceWords.advancedSettings' => '高级设置',
			'settings.radio.voiceWords.splitSilent' => '录音没有声音。',
			'settings.radio.voiceWords.splitNotThreeTakes' => '未能找到三遍读音。请把这个词连着说三遍，然后重试。',
			'settings.radio.voiceWords.splitLineCount' => '未能在录音中找到每个词。请每个词读三遍，词与词之间换一口气。',
			'settings.radio.voiceWords.splitLinesTooClose' => '无法区分各个词。请在词与词之间多停顿一会儿。',
			'settings.radio.avoidZeroBeat.title' => '避免在 Spot 上零拍',
			'settings.radio.avoidZeroBeat.descriptionOn' => '当前连接电台时会调谐到偏离 CW Spot 几 Hz 的位置，以免所有回答的人都在同一个音调上呼叫。',
			'settings.radio.avoidZeroBeat.descriptionOff' => '当前精确调谐到 Spot 的频率。',
			'settings.radio.zeroBeatRange.title' => '零拍：规避范围',
			'settings.radio.zeroBeatRange.description' => '落点偏离 Spot 频率多远，两侧均可。偏移量绝不会接近零——否则又成了零拍。',
			'settings.help.title' => '帮助与资源',
			'settings.help.description' => '社区与支持',
			'settings.help.forums' => 'Ham2K 论坛',
			'settings.help.forumsDescription' => '寻找帮助，给予反馈，讨论想法…',
			'settings.help.chat' => 'Ham2K 聊天',
			'settings.help.chatDescription' => '我们的在线社区的 Discord 服务器',
			'settings.help.youtube' => 'Ham2K YouTube',
			'settings.help.youtubeDescription' => '视频和直播',
			'settings.help.instagram' => 'Ham2K Instagram',
			'settings.help.instagramDescription' => '因为照片永远不嫌多…',
			'settings.help.bluesky' => 'Ham2K BlueSky',
			'settings.help.blueskyDescription' => '关注我们以获取新闻和更新',
			'settings.help.contact' => '联系我们',
			'settings.help.contactDescription' => 'help@ham2k.com——但请先尝试使用论坛或聊天！',
			'settings.exports.title' => '导出与导入',
			'settings.exports.fileOptions' => '文件导出选项',
			'settings.exports.services' => '服务',
			'settings.exports.serviceAccount' => ({required Object account, required Object identity}) => '${account}：${identity}',
			'settings.assistants.title' => '助手',
			'settings.assistants.on' => '当前在有操作打开时进行观察',
			'settings.assistants.off' => '已关闭',
			'settings.assistants.connectedApps' => '已连接的应用',
			'settings.assistants.connectedAppsHint' => '此电脑上的智能体应用（如 Claude 或 Gemini）可以在您批准后，通过 halo-mcp 命令连接到 Ham2K Power Logger。',
			'settings.assistants.setupCommand' => 'halo-mcp 命令',
			'settings.assistants.setupClaudeCode' => '添加到 Claude Code',
			'settings.assistants.setupOtherApps' => '添加到其他智能体应用',
			'settings.assistants.setupOtherAppsDescription' => '复制 Claude Desktop、Cursor、Gemini CLI 等读取的 mcpServers 条目',
			'settings.assistants.setupCopied' => '已复制到剪贴板',
			'settings.assistants.setupNoCommand' => '此 Ham2K Power Logger 构建不包含 halo-mcp 命令。',
			'settings.assistants.setupMoveApp' => 'Ham2K Power Logger 正从临时位置运行。请将它移到“应用程序”文件夹并从那里打开，再设置智能体应用。',
			'settings.assistants.connectedAppsPortInUse' => ({required Object port}) => '端口 ${port} 被其他程序占用，或被系统保留，因此智能体应用无法连接。',
			'settings.assistants.connectedAppsCannotListen' => ({required Object port}) => 'Ham2K Power Logger 无法监听端口 ${port}，因此智能体应用无法连接。它会继续尝试。',
			'settings.assistants.appWatch' => '仅观察',
			'settings.assistants.appChange' => '观察并进行更改',
			'settings.assistants.appRemove' => '移除',
			'settings.assistants.appConnected' => ({required Object access}) => '${access} · 当前已连接',
			'settings.assistants.appLauncher' => ({required Object name, required Object launcher}) => '${name}，由 ${launcher} 启动',
			'settings.agentLink.title' => ({required Object name}) => '允许 ${name}？',
			'settings.agentLink.body' => ({required Object name}) => '${name} 请求使用 Ham2K Power Logger。',
			'settings.agentLink.bodyLauncher' => ({required Object launcher, required Object name}) => '由 ${launcher} 启动的 ${name} 请求使用 Ham2K Power Logger。',
			'settings.agentLink.watch' => '观察',
			'settings.agentLink.watchDetail' => '读取您的操作及其中的 QSO、Spot、电台和您的器材，观察您在记录时所做的事，并显示消息。',
			'settings.agentLink.change' => '进行更改',
			'settings.agentLink.changeDetail' => '填写 QSO、标记 Spot、控制电台和器材，以及更改设置和布局。',
			'settings.agentLink.stoppedWaiting' => ({required Object name}) => '${name} 已停止等待。如果您允许，它下次连接时即可接入。',
			'settings.agentLink.warning' => '只允许您自己启动的应用。名称是应用自报的，您可以在 设置 > 已连接的应用 中更改或移除它可以做的事。',
			'settings.agentLink.deny' => '不允许',
			'settings.agentLink.allow' => '允许',
			'settings.extensionSections.activities' => '活动',
			'settings.extensionSections.hunting' => '猎取',
			'settings.extensionSections.contests' => '竞赛',
			'settings.extensionSections.lookups' => '查询',
			'settings.extensionSections.dashboard' => '仪表盘',
			'settings.map.title' => '地图',
			'settings.map.style.title' => '地图样式',
			'settings.map.showCallsigns.title' => '显示呼号',
			'settings.map.showCallsigns.description' => '每个通联显示为带呼号的胶囊标签，颜色与其波段一致',
			'settings.map.showGrayline.title' => '显示灰线',
			'settings.map.showGrayline.description' => '为地球的夜半球加上阴影，晨昏区以渐变显示',
			'settings.map.movement.title' => '地图移动',
			'settings.map.movement.zoomLine' => '缩放到当前 QSO 的连线',
			'settings.map.movement.zoomLocation' => '缩放到当前 QSO 的位置',
			'settings.map.movement.centerLine' => '以当前 QSO 的连线为中心',
			'settings.map.movement.centerLocation' => '以当前 QSO 的位置为中心',
			'settings.map.movement.none' => '不改变地图视图',
			'settings.map.framing.title' => '地图显示范围',
			'settings.map.framing.allQsos' => '范围包含所有 QSO',
			'settings.map.framing.country' => '范围适配我方所在国家',
			'settings.map.framing.continent' => '范围适配我方所在大洲',
			'settings.map.framing.world' => '显示整个世界',
			'settings.map.framing.none' => '不改变地图视图',
			'settings.map.styleOpts.automatic' => '自动',
			'settings.map.styleOpts.liberty' => 'Liberty',
			'settings.map.styleOpts.bright' => 'Bright',
			'settings.map.styleOpts.positron' => 'Positron',
			'settings.map.styleOpts.voyager' => 'Voyager',
			'settings.map.styleOpts.darkMatter' => 'Dark Matter',
			'settings.integrations.title' => '集成',
			'settings.linkSenders.title' => '来自其他应用的链接',
			'settings.linkSenders.unknownSender' => '任何其他应用',
			'settings.linkSenders.allowed' => '已允许',
			'settings.linkSenders.denied' => '已拒绝',
			'settings.linkSenders.remove' => '移除',
			'settings.privacy.title' => '隐私',
			'settings.privacy.shareAppData.title' => '分享应用使用数据',
			'settings.privacy.shareAppData.descriptionOn' => '当前分享使用情况、配置、崩溃和性能数据，帮助我们改进应用',
			'settings.privacy.shareAppData.descriptionOff' => '当前应用使用数据保持私密。\nHam2K 团队将无法检测崩溃或其他问题。',
			'settings.privacy.shareOpData.title' => '共享操作数据',
			'settings.privacy.shareOpData.descriptionOn' => '当前公开并与其他用户共享部分操作数据',
			'settings.privacy.shareOpData.descriptionOff' => '当前操作数据保持私密',
			'settings.privacy.privacyPolicy' => '隐私政策',
			'settings.privacy.termsOfService' => '服务条款',
			'settings.operatorCall' => '操作员呼号',
			'settings.sync.title' => '云同步',
			'settings.sync.moreSettings' => '更多同步设置',
			'settings.sync.enable' => '启用同步',
			'settings.sync.deviceKey' => '设备密钥',
			'settings.peers.title' => '其他设备',
			'settings.peers.enable' => '连接到其他设备',
			'settings.peers.enableDescription' => '允许通过本地网络与其他设备共享操作、日志、CAT 和 GPS',
			'settings.peers.bleEnable' => '通过蓝牙连接',
			'settings.peers.bleDescription' => '即使没有本地网络，也可使用低功耗蓝牙连接',
			'settings.peers.thisDevice' => '此设备',
			'settings.peers.deviceName' => '名称',
			'settings.peers.deviceNameHint' => '其他设备看到的此设备名称',
			'settings.peers.pairedDevices' => '已链接的设备',
			'settings.peers.noPairedDevices' => '尚未链接任何设备。在此网络中的另一台设备上开启此项，即可链接。',
			'settings.peers.deviceListProblem' => ({required Object error}) => '无法读取您已链接的设备：${error}',
			'settings.peers.nearby' => '附近',
			'settings.peers.connected' => '已连接',
			'settings.peers.viaBluetooth' => '通过蓝牙',
			'settings.peers.connecting' => '正在连接…',
			'settings.peers.syncing' => '正在同步…',
			'settings.peers.waitingForThem' => '等待另一台设备',
			'settings.peers.notConnected' => '未连接',
			'settings.peers.wantsToPair' => '想要共享此操作',
			'settings.peers.allow' => '允许',
			'settings.peers.link' => '链接',
			'settings.peers.reject' => '拒绝',
			'settings.peers.forget' => '忘记',
			'settings.peers.forgetTitle' => ({required Object name}) => '忘记 ${name}？',
			'settings.peers.forgetBody' => '它将停止与此设备同步。您以后可以再次允许，已记录的通联会保留。',
			'settings.peers.pairTitle' => ({required Object name}) => '与 ${name} 链接',
			'settings.peers.pairBody' => '该设备位于您的本地网络中，想要连接。',
			'settings.peers.pairBodyBle' => '该设备就在附近，想要通过低功耗蓝牙连接。',
			'settings.peers.pairIdLabel' => '设备 ID',
			'settings.peers.pairWarning' => '只与您认识的设备链接。此网络上的任何设备都可以发送请求。',
			'settings.peers.pairWarningBle' => '只与您认识的设备链接。附近的任何设备都可以发送请求。',
			'settings.peers.problem' => ({required Object error}) => '无法访问本地网络：${error}',
			'settings.peers.bleProblem' => ({required Object error}) => '蓝牙：${error}',
			'settings.peers.statusConnected' => ({required Object device}) => '已连接到 ${device}',
			'settings.peers.statusLost' => ({required Object device}) => '与 ${device} 的连接已中断',
			'settings.peers.statusLeft' => ({required Object device}) => '${device} 已退出',
			'settings.peers.contactsSkipped' => ({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '来自 ${device} 的 ${formatted} 次通联无法保存到此处。已跳过它们，以便日志的其余部分能够同步。', ), 
			'settings.peers.statusPerma' => ({required Object connected, required Object linked}) => '其他设备：已连接 ${connected} / ${linked}',
			'settings.peers.screenEnable' => '共享屏幕和窗口',
			'settings.peers.screenDescription' => '允许其他设备显示此电脑的屏幕或窗口',
			'settings.peers.screenSources' => '屏幕和窗口',
			'settings.peers.screenRefresh' => '刷新列表',
			'settings.peers.screenUnsupportedPlatform' => '此设备无法共享屏幕。macOS 可以；所有设备都能显示其他设备共享的屏幕。',
			'settings.peers.screenUnsupportedVersion' => '共享屏幕需要 macOS 12.3 或更高版本。此设备仍可显示其他设备共享的屏幕。',
			'settings.peers.screenNeedsPermission' => 'macOS 需要您授予屏幕录制权限，此应用才能共享屏幕。',
			'settings.peers.screenGrantPermission' => '请求权限',
			'settings.peers.screenRelaunchAfterGranting' => '请在 系统设置 的 隐私与安全性 → 屏幕录制 中允许，然后退出并重新打开此应用——macOS 只在应用下次启动时才告知它这项更改。',
			'settings.peers.screenProblem' => ({required Object error}) => '屏幕共享：${error}',
			'settings.peers.screenChooseTitle' => '选择要共享的内容',
			'settings.peers.screenChooseButton' => '选择要共享的内容…',
			'settings.peers.screenTabScreens' => '屏幕',
			'settings.peers.screenTabApps' => '应用',
			'settings.peers.screenTabWindows' => '窗口',
			'settings.peers.screenTabEmpty' => '未找到此类内容。',
			'settings.peers.screenSharedSummaryNone' => '尚未选择任何内容。',
			'settings.peers.screenThisDevice' => '此设备',
			'settings.peers.screenSharedTo' => ({required Object devices}) => '显示于 ${devices}',
			'settings.peers.screenSharedToNobody' => '未在任何设备上显示',
			'settings.peers.screenStopSharing' => ({required Object name}) => '停止共享 ${name}',
			'settings.developerMode' => '开发者模式',
			'settings.supporter.isSupporter' => ({required Object call}) => '${call} 是 Ham2K 的支持者',
			'settings.supporter.couldBeSupporter' => ({required Object call}) => '${call} 可能是 Ham2K 的支持者',
			'settings.supporter.contribute' => '赞助',
			'settings.supporter.badge' => ({required Object year}) => '${year} 年度支持者徽章',
			'settings.syncPanel.subscription' => '订阅',
			'settings.syncPanel.subscribe' => '订阅',
			'settings.syncPanel.subscribeDescription' => '免费方案以有限的速度在两台设备之间同步您最近 7 天的数据。订阅后，您的所有操作都会在您的所有设备之间全速同步。',
			'settings.syncPanel.subscribed' => '已订阅',
			'settings.syncPanel.subscribedDescription' => '感谢您的订阅！所有数据都会在您的所有设备之间全速同步。点击管理。',
			'settings.syncPanel.purchasePending' => '请在浏览器中完成购买。完成后会显示在这里。',
			'settings.syncPanel.subscriptionRefused' => ({required Object error}) => '同步服务器未接受此订阅：${error}',
			'settings.syncPanel.purchaseUnavailable' => '购买会记入您的同步账户，但目前无法连接到该账户。请在联网后重试。',
			'settings.syncPanel.manageUnavailable' => '目前无法打开您的订阅管理页面。在手机上购买的订阅需在该手机的应用商店中管理。',
			'settings.syncPanel.configuration' => '同步配置',
			'settings.syncPanel.enableTitle' => '与 Ham2K Log Filer 同步',
			'settings.syncPanel.enabledDescription' => '当前在各设备间备份和同步您的日志',
			'settings.syncPanel.disabledDescription' => '已关闭——仅保存在此设备上',
			'settings.syncPanel.syncing' => '正在同步',
			'settings.syncPanel.account' => '账户',
			'settings.syncPanel.refresh' => '刷新',
			'settings.syncPanel.switchAccounts' => '切换账户',
			'settings.syncPanel.switchAccountsDescription' => '通过二维码或电子邮件将此设备链接到另一个账户',
			'settings.syncPanel.connectionRequests' => '连接请求',
			'settings.syncPanel.connectionRequestsDescription' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '有 ${n} 台设备正在等待加入此账户', ), 
			'settings.syncPanel.accountEmailTitle' => '账户电子邮件',
			'settings.syncPanel.accountEmailSent' => ({required Object email}) => '确认邮件已发送到 ${email}。请打开其中的链接完成更改。',
			'settings.syncPanel.resendConfirmation' => '重新发送确认邮件',
			'settings.syncPanel.resendConfirmationDescription' => ({required Object email}) => '正在等待 ${email} 确认',
			'settings.syncPanel.accountEmailResent' => ({required Object email}) => '已再次发送到 ${email}。',
			'settings.syncPanel.deviceLinked' => '该设备现已链接到此账户。',
			'settings.syncPanel.checking' => '正在检查…',
			'settings.syncPanel.notLinked' => '尚未链接',
			'settings.syncPanel.linkedAccount' => ({required Object account, required Object id}) => '${account} (#${id})',
			'settings.syncPanel.replaceDialogTitle' => '替换本地数据？',
			'settings.syncPanel.countOperations' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${n} 个操作', ), 
			'settings.syncPanel.countQsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${n} 个 QSO', ), 
			'settings.syncPanel.counts' => '已同步数据',
			'settings.syncPanel.countsLocal' => ({required Object qsos, required Object operations}) => '此设备：${qsos} · ${operations}',
			'settings.syncPanel.countsPending' => ({required Object items}) => '等待上传：${items}',
			'settings.syncPanel.countsServer' => ({required Object qsos, required Object operations}) => '服务器：${qsos} · ${operations}',
			'settings.syncPanel.countsLocalChecking' => '此设备：正在检查…',
			'settings.syncPanel.countsServerChecking' => '服务器：正在检查…',
			'settings.syncPanel.countsServerUnavailable' => '服务器：不可用',
			'settings.syncPanel.replaceDialogBody' => ({required Object operations, required Object qsos}) => '这将备份并清除此设备上的 ${operations} 和 ${qsos}，然后改为下载该账户的数据。备份保留在此设备的数据库中。',
			'settings.syncPanel.replace' => '替换',
			'settings.syncPanel.pendingBannerTitle' => '检测到新的 Ham2K Log Filer 账户',
			'settings.syncPanel.pendingBannerBody' => '保留此设备上现有的操作和 QSO 并合并到该账户，或用该账户的数据替换它们（无论哪种方式，此设备上都会保留一份备份）。',
			'settings.syncPanel.combine' => '合并',
			'settings.syncPanel.authIssueTitle' => '同步无法连接',
			'settings.syncPanel.authIssueText' => 'Ham2K Log Filer 一直拒绝此设备。请在同步设置中检查您的呼号。',
			'settings.syncPanel.stuckTitle' => ({required Object time}) => '日志自 ${time} 起未备份',
			'settings.syncPanel.stuckText' => '同步一再失败。您记录的内容会保留在此设备上，直到同步成功。',
			'settings.syncPanel.openSettings' => '打开同步设置',
			'settings.accounts.title' => '账户、服务与数据源',
			'settings.accounts.none' => '没有使用账户的已启用扩展',
			'settings.accounts.notConfigured' => '未配置',
			'settings.accounts.connected' => '已连接',
			'settings.accounts.cancelLogin' => '取消登录',
			'settings.accounts.openInBrowser' => '在浏览器中打开',
			'settings.accounts.loggedInAs' => ({required Object identity}) => '已以 ${identity} 身份登录',
			'settings.accounts.pressSaveToKeep' => '按“保存”以保持此账户连接。',
			'settings.accounts.connectedTo' => ({required Object label}) => '已连接到 ${label}',
			'settings.accounts.connect' => '连接',
			'settings.accounts.signsInAt' => ({required Object host, required Object extension}) => '在 ${host} 登录，供 ${extension} 使用',
			'settings.accounts.oauthClientRegisteredTo' => ({required Object owner, required Object extension}) => '此登录已注册给 ${owner}，因此 ${extension} 无法使用',
			'settings.accounts.oauthAnsweredByAnother' => ({required Object extension}) => '另一个服务响应了 ${extension} 的登录，因此已将其停止',
			'settings.accounts.disconnect' => '断开连接',
			'settings.accounts.connectedAs' => '已连接为',
			'settings.accounts.test' => '测试',
			'settings.accounts.chooseFile' => '选择文件…',
			'settings.accounts.removeFile' => '移除',
			'settings.accounts.noFileChosen' => '未选择文件',
			'settings.accounts.fileChosen' => '已选择文件',
			'settings.accounts.fileTooLarge' => ({required Object name, required Object size}) => '${name} 过大：此账户接受的文件最大为 ${size} KB',
			'settings.accounts.fileTooLargeBytes' => ({required Object name, required Object size}) => '${name} 过大：此账户接受的文件最大为 ${size} 字节',
			'settings.accounts.fileUnreadable' => ({required Object error}) => '无法读取该文件：${error}',
			'settings.accounts.fileEmpty' => ({required Object name}) => '${name} 为空',
			'settings.accounts.certificatePassword' => '此证书文件的密码',
			'settings.accounts.certificateWrongPassword' => ({required Object name}) => '该密码无法打开 ${name}',
			'settings.accounts.certificateNoKey' => ({required Object name}) => '${name} 不含私钥，因此无法签名。请连同其密钥重新保存证书',
			'settings.accounts.certificateNotPkcs12' => ({required Object name}) => '${name} 不是证书文件（.p12）',
			'settings.accounts.certificateUnsupported' => ({required Object name}) => '${name} 中的证书无法供此应用签名',
			'settings.accounts.certificateNotOnDevice' => ({required Object name}) => '此设备上没有 ${name} 的密钥。请重新选择该文件，以便在此设备上签名',
			'settings.accounts.saveFailed' => ({required Object error}) => '保存失败：${error}',
			'settings.accounts.loginFailed' => ({required Object error}) => '登录失败：${error}',
			'settings.accounts.lookupFailed' => '账户暂时不可用——请稍后重试',
			'settings.accounts.browserLoginTitle' => '请在网页浏览器中完成登录',
			'settings.accounts.relayLoginWaiting' => '正在等待您完成登录——完成后将自动继续。',
			'settings.accounts.loginNoResponse' => '此设备尚未收到登录的回应。如果您已在浏览器中完成，请取消并重新连接。',
			'settings.accounts.relayLoginNotOpened' => 'Ham2K Power Logger 无法自动打开您的浏览器。请使用下面的按钮自行打开登录页面。',
			'settings.accounts.relayLoginUnavailable' => '无法连接完成此登录所需的同步服务器。请检查网络连接后重试。',
			'settings.accounts.loginIncompleteResponse' => '该登录尝试未正确完成。请重新连接。',
			'settings.accounts.tokenExchangeFailed' => ({required Object status}) => '登录服务拒绝兑换授权码（HTTP ${status}）',
			'settings.accounts.tokenExchangeFailedCode' => ({required Object status, required Object code}) => '登录服务拒绝兑换授权码（HTTP ${status}：${code}）',
			'settings.accounts.tokenReplyUnreadable' => '登录服务的回复中没有令牌',
			'settings.accounts.noKeyringTitle' => '无法保存账户登录信息',
			_ => null,
		} ?? switch (path) {
			'settings.accounts.noKeyringText' => 'Ham2K Power Logger 无法访问此电脑上的密钥环服务，因此无法存储或读取账户登录信息——在解决此问题之前，连接账户将会失败。请安装并启动 **gnome-keyring**、**KWallet** 或 **KeePassXC**，或解锁您现有的密钥环，然后重新启动。记录、导出和数据文件不受影响；在此期间日志同步保持关闭。',
			'settings.accounts.noKeyringInline' => '无法保存登录信息：无法访问此电脑的密钥环。请安装并启动 gnome-keyring、KWallet 或 KeePassXC，或解锁您现有的密钥环。',
			'settings.accounts.noSecureStorageInline' => '无法保存登录信息：无法访问此电脑的安全存储。',
			'settings.station.title' => '台站配置与 CAT 控制',
			'settings.station.none' => '未配置器材',
			'settings.station.add' => '添加',
			'settings.station.addTitle' => '添加器材',
			'settings.station.searchHint' => '搜索器材',
			'settings.station.noMatches' => '没有匹配的器材',
			'settings.station.detectedEquipment' => '检测到的器材',
			'settings.station.discoveryUnavailable' => ({required Object error}) => '无法监听电台：${error}',
			'settings.station.edit' => '编辑器材',
			'settings.station.name' => '名称',
			'settings.station.nameDescription' => '您给它起的名字——例如“左侧电台”。可选。',
			'settings.station.transport' => '连接',
			'settings.station.transportOther' => '其他…',
			'settings.station.speExpertNotes' => '- **请先关闭 SPE 的 Term 程序**。功放的端口一次只能供一个程序使用，且其 USB 和 RS-232 端口不能同时使用。\n- **“开机”会让功放保持开机**。它会拉高端口的 DTR 线并保持为高，与 SPE 自己的程序一样，而此功放会记住这一点，所以每次连接都会再次将其拉高。DTR 为高期间，功放自身的电源开关无法将其关机。“关机”会拉低 DTR 并关闭功放。退出应用或拔下线缆也可能使其关机。\n- **功放会自行选择波段**，依据电台的 CAT 或波段数据，与不使用此应用时一样。“波段下调”和“波段上调”只是手动步进。',
			'settings.station.serialTcpNotes' => '网络串口桥接器（ser2net、串口设备服务器、socat）将器材的串口转接到 TCP 套接字上，应用通过桥接器与器材通信，就像通过线缆一样。请输入桥接器的地址和端口，而不是器材的。\n\n- **仅限原始模式**。处于 telnet 或 RFC 2217 模式的桥接器会在数据流中加入自己的字节，器材会将其读作乱码。在 ser2net 中，请将该连接的 accepter 设为普通的 `tcp`，不带 `telnet`。\n- **速率由桥接器设定**，且必须与器材自身的速率一致，与使用线缆时相同。请将“高级设置”中的“速率”设为相同的值，使应用按该线路的速度控制发送节奏。器材需要保持的信号线，例如 Kenwood 上的 RTS 或 SPE 功放上的 DTR，也须由桥接器来保持：应用无法控制它。\n- **一次只能有一个客户端**。大多数桥接器每个端口只接受一个连接，并会立即挂断其他连接。此时连接会失败并显示桥接器给出的原因；若桥接器未给出原因，则会提示可能有其他程序占用了该端口，例如台站上的日志程序、WSJT-X 或 rigctld。\n- **应用在连接后会等待半秒**再发送任何内容，以便桥接器打开串口：桥接器会丢弃在此之前到达的数据。',
			'settings.station.serialTcpBaudRateDescription' => '桥接器运行电台串口的速率，即电台的 CAT 速率。实际速率由桥接器自身的设置决定；此处只是告诉应用该线路有多快。',
			'settings.station.moreBand' => '更多',
			'settings.station.host' => '地址',
			'settings.station.hostDescription' => '电台在您网络上的主机名或 IP 地址。',
			'settings.station.port' => '端口',
			'settings.station.hostRequired' => '必须填写地址',
			'settings.station.portInvalid' => '端口必须在 1 到 65535 之间',
			'settings.station.listenPort' => '监听端口',
			'settings.station.listenPortDescription' => '共享 GPS 的应用所设置的发送目标端口。',
			'settings.station.listeningOn' => ({required Object port}) => '正在监听端口 ${port}',
			'settings.station.connect' => '连接',
			'settings.station.disconnect' => '断开连接',
			'settings.station.stopConnecting' => '停止连接',
			'settings.station.remove' => '移除',
			'settings.station.removeTitle' => ({required Object name}) => '移除 ${name}？',
			'settings.station.removeMessage' => '这只会将其从应用中移除。器材本身的设置保持不变。',
			'settings.station.unknownType' => ({required Object typeKey}) => '无法识别的器材类型“${typeKey}”',
			'settings.station.report' => '报告',
			'settings.station.reportTitle' => '报告此电台',
			'settings.station.reportIntro' => '告诉我们这台电台的真实型号以及使用情况。您的报告会成为 Ham2K 团队阅读的一张卡片，您写下的调通经验也可能帮到下一位使用同款电台的操作员。',
			'settings.station.reportManufacturer' => '制造商',
			'settings.station.reportManufacturerDescription' => '生产厂家——Icom、Yaesu、Kenwood、Elecraft…',
			'settings.station.reportManufacturerRequired' => '必须填写制造商',
			'settings.station.reportModel' => '型号',
			'settings.station.reportModelDescription' => '电台自身所示的型号——“IC-7300”、“FT-991A”。',
			'settings.station.reportModelRequired' => '必须填写型号',
			'settings.station.reportOutcome' => '使用情况如何？',
			'settings.station.reportOutcomeWorks' => '工作良好',
			'settings.station.reportOutcomeIssues' => '能工作，但有问题',
			'settings.station.reportOutcomeFails' => '完全无法工作',
			'settings.station.reportOutcomeRequired' => '请告诉我们使用情况',
			'settings.station.reportComments' => '评论',
			'settings.station.reportCommentsPlaceholder' => '哪些可行、哪些不行，以及任何出乎意料的情况。',
			'settings.station.reportHints' => '故障排除提示',
			'settings.station.reportHintsPlaceholder' => '想为其他用户提供一些故障排除提示吗？',
			'settings.station.reportSend' => '发送报告',
			'settings.station.reportSending' => '正在发送您的报告…',
			'settings.station.reportSent' => ({required Object ref}) => '谢谢——您的报告已登记为 ${ref}。',
			'settings.station.reportSentNoRef' => '谢谢——您的报告已发送。',
			'settings.station.reportFailed' => ({required Object error}) => '报告未发送：${error}',
			'settings.station.troubleshootingNotes' => '故障排除说明',
			'settings.station.mainVfo' => '主 VFO',
			'settings.station.serialPort' => '串口',
			'settings.station.serialPortDescription' => '电台 CAT 接口所在的端口。',
			'settings.station.serialPortRequired' => '请选择串口',
			'settings.station.serialPortOrdinal' => ({required Object n, required Object total}) => '端口 ${n} / ${total}',
			'settings.station.serialPortSuggested' => '推荐',
			'settings.station.serialPortJustNow' => '最近连接',
			'settings.station.serialPortNoDriver' => '无驱动',
			'settings.station.serialDeviceRequest' => '添加 USB 设备…',
			'settings.station.bleDevice' => '低功耗蓝牙设备',
			'settings.station.bleDeviceDescription' => '您的电台所连接的串口桥接器，例如处于模式 4 的 LiNK500MP 或 BLE 串口适配器。',
			'settings.station.bleScan' => '扫描低功耗蓝牙设备…',
			'settings.station.bleScanNoneFound' => '未找到低功耗蓝牙设备。请检查桥接器已开机、就在附近，并处于低功耗蓝牙模式（LiNK500MP 上为模式 4）。',
			'settings.station.bleScanFailed' => ({required Object reason}) => '无法运行低功耗蓝牙扫描：${reason}',
			'settings.station.bleOff' => '蓝牙已关闭。',
			'settings.station.bleDenied' => '未授予蓝牙权限。请在系统设置中允许，然后重试。',
			'settings.station.bleUnsupported' => '此设备没有低功耗蓝牙。',
			'settings.station.bleStarting' => '蓝牙仍在启动中。请稍后重试。',
			'settings.station.bleConnectFailed' => '无法连接低功耗蓝牙设备。请检查它已开机、就在附近，且未连接到其他应用。',
			'settings.station.bleNoSerialService' => ({required Object services}) => '此低功耗蓝牙设备没有本应用能识别的串口服务。请连同其服务一起报告：${services}',
			'settings.station.baudRate' => '速率（波特）',
			'settings.station.baudRateDescription' => '必须与电台的 CAT 菜单一致。不一致时，电台会返回乱码且不报错。',
			'settings.station.serialRtsHigh' => '保持 RTS 为高',
			'settings.station.serialRtsHighDescription' => '仅适用于响应前等待 RTS 的电台，例如开启了 CAT RTS 的 Yaesu。在 Digirig、SignaLink 和大多数自制线缆上，RTS 就是 PTT，保持为高会导致发射。',
			'settings.station.serialDtrHigh' => '保持 DTR 为高',
			'settings.station.serialDtrHighDescription' => '仅适用于从 DTR 取电的 CAT 接口，例如某些用于 FT-817 的 RS-232 线缆。在许多线缆上 DTR 用于 CW 键控或 PTT，保持为高会导致发射。',
			'settings.station.serialUsbDriver' => 'USB 芯片驱动',
			'settings.station.serialUsbDriverDescription' => '“自动”可识别大多数适配器。只有端口列表显示某个适配器无驱动时，才需要选择芯片——其包装或 USB 设备列表上会注明芯片名称。',
			'settings.station.serialUsbDriverAuto' => '自动',
			'settings.station.civAddress' => '电台 CI-V 地址',
			'settings.station.civAddressDescription' => '十六进制，与电台 CI-V 菜单中显示的一致。IC-705 出厂为 A4。',
			'settings.station.civAddressInvalid' => 'CI-V 地址为两位十六进制数，01 到 FF',
			'settings.station.flexSliceLabel' => ({required Object letter}) => 'Slice ${letter}',
			'settings.station.flexSliceOnThisApp' => ({required Object letter}) => '此应用上的 Slice ${letter}',
			'settings.station.flexSliceOnApp' => ({required Object app, required Object letter}) => '${app} 上的 Slice ${letter}',
			'settings.station.flexSliceOnAppAt' => ({required Object station, required Object app, required Object letter}) => '${station} 的 ${app} 上的 Slice ${letter}',
			'settings.station.flexSliceAt' => ({required Object station, required Object letter}) => '${station} 的 Slice ${letter}',
			'settings.station.flexNewSlice' => '新建 Slice',
			'settings.station.flexNewSliceRefused' => '电台未打开新的 Slice',
			'settings.station.flexCloseSliceRefused' => '电台未关闭该 Slice',
			'settings.station.flexStationRefused' => '电台拒绝将此应用作为台站',
			'settings.station.flexSliceOtherStation' => ({required Object station}) => '未发射：仍在尝试连接控制该 Slice 的 ${station}',
			'settings.station.audioProblemOutput' => ({required Object name}) => '无法在此收听：输出设备 ${name} 未连接',
			'settings.station.audioProblemOutputOpen' => '无法在此收听：音频输出无法打开',
			'settings.station.audioProblemRoute' => '无法在此收听：此应用无法路由其音频',
			'settings.station.audioProblemReceiveCard' => ({required Object name}) => '无法在此收听：声卡 ${name} 未连接',
			'settings.station.audioProblemReceiveCardOpen' => '无法在此收听：其声卡无法打开',
			'settings.station.audioProblemDaxChannels' => '无法在此收听：电台上的所有 DAX 通道都已被占用',
			'settings.station.audioProblemStream' => '无法在此收听：电台拒绝了其音频流',
			'settings.station.audioProblemStreamUnanswered' => '无法在此收听：请求音频时电台没有响应',
			'settings.station.audioProblemMicrophone' => ({required Object name}) => '无法在此讲话：麦克风 ${name} 未连接',
			'settings.station.audioProblemMicrophoneOpen' => '无法在此讲话：麦克风无法打开',
			'settings.station.audioProblemTalkStream' => '无法在此讲话：电台拒绝了麦克风音频流',
			'settings.station.audioProblemTalkCard' => ({required Object name}) => '无法在此讲话：声卡 ${name} 未连接',
			'settings.station.audioProblemTalkCardOpen' => '无法在此讲话：其声卡无法打开',
			'settings.station.audioProblemTalkCardRefused' => '无法发射：电台不接受电脑的音频',
			'settings.station.audioProblemTalkNotReady' => '暂时无法在此讲话：电台尚未接收麦克风音频流',
			'settings.station.audioProblemIpv4' => '音频无法经过此电脑：请通过 IPv4 地址连接电台',
			'settings.station.audioProblemEngine' => '音频无法经过此电脑：此应用的音频引擎无法启动',
			'settings.station.flexStationNameComputer' => '此电脑的 SmartSDR 名称',
			'settings.station.flexStationNameDevice' => '此设备的 SmartSDR 名称',
			'settings.station.flexStationNameDescription' => 'SmartSDR 和电台的其他台站用此名称列出此应用自己的 Slice。留空时使用此系统本身的名称。',
			'settings.station.flexCloseSlice' => '关闭 Slice',
			'settings.station.flexSliceInvalid' => '请选择电台的某个 Slice，A 到 H',
			'settings.station.flexSliceMissing' => ({required Object letter}) => '此电台未使用 Slice ${letter}——请选择其他 Slice，或在 SmartSDR 中创建',
			'settings.station.listenToAudio' => '收听音频',
			'settings.station.fullDuplex' => '全双工',
			'settings.station.fullDuplexOn' => '电台发射时，其他 Slice 继续接收',
			'settings.station.fullDuplexOff' => '电台发射时，其他 Slice 静音',
			'settings.station.fullDuplexRefused' => '电台未能更改全双工设置',
			'settings.station.audioMixing' => '音频混合',
			'settings.station.audioVolume' => '音量',
			'settings.station.audioOutput' => '输出',
			'settings.station.audioOutputDefault' => '系统默认输出',
			'settings.station.audioDevicesUnlisted' => ({required Object name}) => '${name}（无法列出设备）',
			'settings.station.audioOnThisComputer' => '在此电脑上',
			'settings.station.audioOnThisDevice' => '在此设备上',
			'settings.station.audioOnTheRadio' => '在电台上',
			'settings.station.audioThroughCard' => ({required Object name}) => '通过 ${name}',
			'settings.station.audioMixRadioInSet' => ({required Object set, required Object name}) => '${set}：${name}',
			'settings.station.audioMixRadioChannel' => ({required Object name, required Object channel}) => '${name} ${channel}',
			'settings.station.audioBalanceLeftShort' => '左',
			'settings.station.audioBalanceRightShort' => '右',
			'settings.station.audioBalanceOf' => ({required Object name}) => '${name} 的声道平衡',
			'settings.station.audioBalanceCentered' => '居中',
			'settings.station.audioBalanceLeft' => ({required Object percent}) => '偏左 ${percent}%',
			'settings.station.audioBalanceRight' => ({required Object percent}) => '偏右 ${percent}%',
			'settings.station.audioMute' => ({required Object name}) => '静音 ${name}',
			'settings.station.audioUnmute' => ({required Object name}) => '取消静音 ${name}',
			'settings.station.audioMixAllMuted' => '已静音',
			'settings.station.audioMixMuted' => ({required Object names}) => '已静音：${names}',
			'settings.station.receiveAudioOutputMissing' => ({required Object name}) => '${name}（未连接）',
			'settings.station.receiveAudioDelay' => '接收音频最大缓冲',
			'settings.station.receiveAudioDelayDescription' => '为应对繁忙的网络，音频最多可以落后电台多久。越短越即时，但越容易断续，尤其是通过 Wi-Fi 时。',
			'settings.station.receiveAudioDelay40' => '短，最多 40 ms（有线网络）',
			'settings.station.receiveAudioDelay100' => '中，最多 100 ms',
			'settings.station.receiveAudioDelay250' => '长，最多 250 ms（Wi-Fi）',
			'settings.station.receiveAudioDelay500' => '最长，最多 500 ms',
			'settings.station.microphone' => '麦克风',
			'settings.station.microphoneDefault' => '系统默认输入',
			'settings.station.channelNotInUse' => '未使用',
			'settings.station.channelHeldByUnknown' => '被其他程序占用',
			'settings.station.flexNoSlices' => '此电台未报告任何 Slice——请检查 SmartSDR 是否正在运行，以及此客户端是否可以订阅',
			'settings.station.spectrumUnsupported' => '此电台不通过 CAT 发送频谱',
			'settings.station.spectrumRequiresBaud' => '需要 CAT 速率为 115200 bps',
			'settings.station.spectrumNoRadio' => '未连接电台',
			'settings.station.spectrumWaiting' => '正在等待电台的频谱…',
			'settings.station.spectrumUnavailable' => '频谱显示不可用',
			'settings.station.spectrumScopeUnavailable' => '此 SDR 不可用',
			'settings.station.spectrumScopeFollows' => ({required Object radio}) => '此 SDR 正在跟随 ${radio}',
			'settings.station.spectrumFlexNoSlice' => 'Flex 没有空闲的 Slice 来显示此电台的波段',
			'settings.station.spectrumFlexNotConnected' => 'Flex 未连接',
			'settings.station.spectrumFlexRefused' => 'Flex 未能打开 Slice 来显示此电台的波段',
			'settings.station.spectrumFlexSliceDisconnected' => 'Flex 上的某个 Slice 已断开连接',
			'settings.station.spectrumFlexOwnSlice' => '此电台是 Flex 自己的 Slice 之一，有自己的频谱显示',
			'settings.station.spectrumNoDaxChannel' => '此电台的所有 DAX IQ 通道都已被占用',
			'settings.station.spectrumNoPanadapter' => '此 Slice 在电台上没有全景频谱',
			'settings.station.spectrumStreamRefused' => ({required Object code}) => '电台拒绝了 DAX IQ 流（错误 ${code}）',
			'settings.station.spectrumNoUdp' => '电台的频谱数据无法到达此设备',
			'settings.station.spectrumTciNoIq' => 'TCI 服务器没有发来 IQ 数据。Thetis 从 2.10.3.13 版起才会发送。',
			'settings.station.spectrumK4Unavailable' => '无法接收 K4 的 LAN 频谱。正在重试…',
			'settings.station.spectrumK4RemoteUnavailable' => '无法接收 K4 的远程频谱',
			'settings.station.spectrumScopeRefused' => '电台拒绝了频谱显示命令',
			'settings.station.spectrumOutOfRange' => '电台的频谱显示设置超出了其可显示的范围',
			'settings.station.spectrumBandUnsupported' => '电台无法在此波段显示频谱',
			'settings.station.spectrumCropped' => ({required Object why}) => '从更宽的扫描中裁剪而来。${why}',
			'settings.station.spectrumCroppedCap' => ({required Object max}) => '此电台已有 ${max} 个较窄的扫描在运行',
			'settings.station.spectrumNoSweepToSpare' => '电台没有多余的扫描可用',
			'settings.station.spectrumSweepFailed' => '此较窄的扫描已停止工作',
			'settings.station.civScopeAdjust' => '自动调整频谱显示',
			'settings.station.civScopeAdjustApp' => '由此应用调整频谱显示',
			'settings.station.civScopeAdjustRadio' => '按原样使用电台的频谱显示设置',
			'settings.station.spectrumSdrNoRadio' => '正在等待所链接电台的频率…',
			'settings.station.spectrumSdrNotConnected' => 'SDR 未连接',
			'settings.station.spectrumSdrNoIf' => '请在此 SDR 的设置中设置电台的中频频率',
			'settings.station.spectrumSdrUnreachable' => 'SDR 无法调谐到电台所在的频率，或其他程序已将其调谐到别处',
			'settings.station.spectrumSdrServerClosed' => '与 SDR 服务器的连接已断开。服务器可能正忙、未连接接收机，或无法访问',
			'settings.station.sdrTuning' => '天线输入',
			'settings.station.sdrTuningDescription' => '接收机的信号来源。接在自己的天线上时，它会自行调谐以跟随电台；接在电台的中频输出上时，它停留在中频上。',
			'settings.station.sdrTuningIndependent' => '自己的天线',
			'settings.station.sdrTuningIfTap' => '电台的中频输出',
			'settings.station.sdrIfHz' => '中频频率（Hz）',
			'settings.station.sdrIfHzDescription' => '仅用于中频输出：电台调谐频率在其中频上对应的频率，例如 FT-817 上为 68330000。',
			'settings.station.sdrIfInverted' => '中频反转',
			'settings.station.sdrGainDb' => '增益（dB）',
			'settings.station.sdrGainDbDescription' => '留空则使用接收机的自动增益。',
			'settings.station.sdrOffsetHz' => '频率偏移（Hz）',
			'settings.station.sdrOffsetHzDescription' => '加到发送给接收机的每个频率上，用于上变频器：Ham It Up 为 125000000。',
			'settings.station.sdrPpm' => '频率校正（ppm）',
			'settings.station.rtlDirectSampling' => '直接采样',
			'settings.station.rtlDirectSamplingDescription' => '用于没有上变频器的 RTL-SDR V3 接收 HF。RTL-SDR V4 不需要它即可接收 HF。',
			'settings.station.rtlDirectSamplingOff' => '关闭',
			'settings.station.rtlDirectSamplingI' => 'I 支路',
			'settings.station.rtlDirectSamplingQ' => 'Q 支路',
			'settings.station.rtlTcpNotAServer' => '这不是 rtl_tcp 服务器',
			'settings.station.rtlTcpNotes' => '此项连接到您**自己运行的 rtl_tcp 服务器**，它运行在插着接收棒的电脑上。\n\n- **启动时**使用 `rtl_tcp -a 0.0.0.0`，以便其他电脑能访问；在同一台电脑上，只用 `rtl_tcp` 即可。\n- **端口**为 1234，除非启动时用 `-p` 另行指定。\n- **一次只能一个程序：**rtl_tcp 只服务一个客户端。此应用只在显示频谱时连接，频谱显示关闭几秒后即断开。\n- **在 Android 上**，*SDR driver* 应用会在手机上运行同样的服务器。',
			'settings.station.rspTcpNotes' => '此项连接到您**自己运行的 rsp_tcp 服务器**，它运行在插着 RSP 并装有 SDRplay API 的电脑上。\n\n- **启动时**使用 `rsp_tcp -a 0.0.0.0`。\n- **端口**为 1234，除非启动时用 `-p` 另行指定。\n- **一次只能一个程序：**该服务器只接受一个客户端。此应用只在显示频谱时连接。',
			'settings.station.spyServerNoDevice' => 'SpyServer 未连接接收机',
			'settings.station.spyServerNotAServer' => '这不是 SpyServer，或不是此应用能通信的版本',
			'settings.station.spyServerGarbled' => '无法读取 SpyServer 的数据流',
			'settings.station.spyServerNoSpectrum' => 'SpyServer 未发送频谱',
			'settings.station.spyServerGain' => '增益档位',
			'settings.station.spyServerGainDescription' => '从 0 到接收机的最高档位。留空则保留服务器自身的增益。只有第一个连接到服务器的程序才能更改它。',
			'settings.station.sdrUsbSerial' => '序列号',
			'settings.station.sdrUsbSerialDescription' => '插有多台接收机时，指定使用哪一台。留空则使用找到的第一台。',
			'settings.station.sdrUsbGain' => '增益档位',
			'settings.station.sdrUsbGainDescription' => '从 0 到 21。留空则使用接收机的自动增益。',
			'settings.station.sdrUsbOpenFailed' => ({required Object why}) => '无法打开接收机：${why}',
			'settings.station.sdrUsbUnavailable' => '此应用的这一构建无法使用 USB 接收机',
			'settings.station.sdrUsbSdrplayMissing' => '未安装 SDRplay 的 API。请为此电脑安装 SDRplay 的软件，然后重试',
			'settings.station.sdrUsbSdrplayOnMac' => '在 Mac 上，SDRplay 接收机通过 rsp_tcp 连接：请将其作为网络上的 SDRplay 添加',
			'settings.station.sdrUsbLost' => '接收机已停止。它还插着吗？',
			'settings.station.sdrUsbNotes' => '此项通过此电脑的 USB 直接打开接收机，无需运行其他软件。\n\n- **一次只能由一个程序使用。** 请先关闭 SDR#、SDR++ 或 SpyServer。\n- **在 Windows 上**，如果找不到接收机，则需要为它安装 WinUSB 驱动：可用 Zadig，或 SDR# 附带的驱动安装程序安装。\n- **在 Linux 上**，接收机需要一条 udev 规则才能在非 root 下打开，例如在 `/etc/udev/rules.d/52-airspy.rules` 中：\n  `SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"` 用于 Airspy R2 或 Mini，`ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"` 用于 Airspy HF+。然后拔下接收机再重新插入。',
			'settings.station.sdrUsbSdrplayNotes' => '此项通过 **SDRplay 的 API** 打开 SDRplay 接收机，该 API 随 SDRplay 自家的 Windows 和 Linux 软件提供：请先安装该软件。\n\n- **一次只能由一个程序使用。** 请先关闭 SDRuno、SDRconnect 或 SDR++。\n- **在 Mac 上**，请改用 `rsp_tcp` 连接接收机，并将其作为网络上的 SDRplay 添加。\n- RSPduo 作为一台接收机使用，使用其第一个调谐器。',
			'settings.station.spyServerNotes' => '此项连接到 **Airspy 的 SpyServer**，它运行在插着接收机的电脑上，也可以是公共服务器。\n\n- **端口**为 5555，除非服务器的 `spyserver.config` 另有设置。\n- **频谱由服务器计算**，每秒只发送几十 KB 数据，因此也能通过互联网使用。\n- **只有第一个连接的程序才能重新调谐接收机。** 有其他程序已连接时，显示的只是接收机当前所调的频率。\n- **如果一连接就立即断开，**说明服务器已满或未连接接收机。',
			'settings.station.n3fjpNoRig' => 'N3FJP 未设置电台接口，因此这里跟随的是在 N3FJP 中输入的内容，而不是电台',
			'settings.station.winkeyerKeyPort' => '键控输出',
			'settings.station.winkeyerKeyPortDescription' => '您的电台插在键控器两个输出插孔中的哪一个。',
			'settings.station.winkeyerKeyPortLabel' => ({required Object n}) => '端口 ${n}',
			'settings.station.winkeyerPtt' => '使用键控器的 PTT',
			'settings.station.winkeyerPttDescription' => '在同一插孔上键控 PTT 线，用于需要它的功放或电台。如电台通过其电键插孔键控，请保持关闭。',
			'settings.station.winkeyerNoAnswer' => '此端口上没有 WinKeyer 响应',
			'settings.station.winkeyerStoppedAnswering' => 'WinKeyer 在发送时停止响应；该消息已丢弃',
			'settings.station.icomControlPort' => '控制端口（UDP）',
			'settings.station.icomControlPortDescription' => '电台的 Control Port (UDP)——除非在其网络设置中更改或转发到其他端口，否则为 50001。',
			'settings.station.icomSerialPort' => '串口（UDP）',
			'settings.station.icomSerialPortDescription' => '电台的 Serial Port (UDP)——除非在其网络设置中更改或转发到其他端口，否则为 50002。',
			'settings.station.icomPortsDiffer' => '控制端口和串口必须不同',
			'settings.station.radioUser' => '电台用户名',
			'settings.station.radioPass' => '电台密码',
			'settings.station.radioLoginDescription' => '电台的 Network → Remote 登录信息，不是您的 WiFi 密码。',
			'settings.station.radioUserRequired' => '必须填写电台的远程控制用户名',
			'settings.station.connectFailedBridgeClosed' => '桥接器立即断开了连接。台站上的其他程序可能占用了电台的端口：日志程序、WSJT-X 或 rigctld。',
			'settings.station.connectFailedBridgeSaid' => ({required Object said}) => '桥接器立即断开了连接，并提示“${said}”。',
			'settings.station.connectFailedBusy' => '设备正在使用中',
			'settings.station.connectFailedDenied' => '访问被拒绝',
			'settings.station.connectFailedDevice' => '未找到设备',
			'settings.station.connectFailedUnsupported' => '没有驱动能识别此 USB 适配器的芯片。如果您知道是哪种芯片，请在高级设置的 USB 芯片驱动中选择。',
			'settings.station.connectFailedLines' => '无法按设置保持 RTS/DTR，因此已关闭端口。可能有其他程序开启了硬件握手——请拔下线缆后重新插入。',
			'settings.station.connectFailedNetwork' => '无法通过网络找到电台。请检查其地址，并确认它已开机且可访问。',
			'settings.station.connectFailedListenPort' => ({required Object port}) => '此设备上的端口 ${port} 已被占用。请关闭其他监听该端口的程序，或更改端口。',
			'settings.station.connectFailedListen' => ({required Object port}) => '无法监听端口 ${port}。请选择 1024 到 65535 之间的端口。',
			'settings.station.connectFailedListenDetail' => ({required Object port, required Object detail}) => '无法监听端口 ${port}：${detail}',
			'settings.station.gpsdNoDevice' => 'gpsd 没有 GPS 接收机',
			'settings.station.gpsdSaid' => ({required Object message}) => 'gpsd 拒绝：${message}',
			'settings.station.gpsWaiting' => '正在等待 NMEA 数据',
			'settings.station.connectFailedReplyPort' => ({required Object port}) => '此设备上的端口 ${port} 已被占用，而应答会到达该端口。请关闭其他监听该端口的程序——包括另一个 PstRotator 节点——或更改端口。',
			'settings.station.connectFailedTimeout' => '电台未及时响应。请确认它已开机且可访问。',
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
			'settings.station.models.yaesuGeneric' => 'Yaesu - 通用',
			'settings.station.models.icomGeneric' => 'Icom - 通用',
			'settings.station.models.kenwoodGeneric' => 'Kenwood - 通用',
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
			'settings.station.models.elecraftGeneric' => 'Elecraft - 通用',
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
			'settings.station.models.rigctld' => '通过 rigctld 控制的电台',
			'settings.station.models.rigctldNodeName' => '我的电台（通过 rigctld）',
			'settings.station.models.flrig' => '通过 flrig 控制的电台',
			'settings.station.models.flrigNodeName' => '我的电台（通过 flrig）',
			'settings.station.models.hrd' => '通过 Ham Radio Deluxe® 控制的电台',
			'settings.station.models.hrdNodeName' => '我的电台（通过 HRD）',
			'settings.station.models.n3fjp' => '通过 N3FJP 控制的电台',
			'settings.station.models.n3fjpNodeName' => '我的电台（通过 N3FJP）',
			'settings.station.models.commander' => '通过 DXLab Commander 控制的电台',
			'settings.station.models.commanderNodeName' => '我的电台（通过 Commander）',
			'settings.station.models.antenna' => '天线',
			'settings.station.models.key' => 'CW 电键',
			'settings.station.models.midiController' => 'MIDI 控制器',
			'settings.station.models.winkeyer' => 'WinKeyer',
			'settings.station.models.nmeaGps' => 'GPS 接收机',
			'settings.station.models.gpsd' => 'gpsd',
			'settings.station.models.placeholderRadio' => '模拟电台',
			'settings.station.models.placeholderRadioNodeName' => '模拟电台',
			'settings.station.models.simulatedRotator' => '模拟旋转器',
			'settings.station.models.simulatedSwitch' => '模拟天线开关',
			'settings.station.models.antennaGenius' => '4O3A Antenna Genius',
			'settings.station.models.sierraCoax' => 'Sierra Radio CX-1 同轴开关',
			'settings.station.models.gs232a' => 'Yaesu GS-232A 旋转器接口',
			'settings.station.models.pstRotator' => 'PstRotator（UDP 控制）',
			'settings.station.models.buddihex' => 'BuddiHex 桅杆旋转器（MastWerks）',
			'settings.station.models.rotctld' => 'Hamlib rotctld',
			'settings.station.models.everywareServer' => 'Green Heron Everyware 服务器',
			'settings.station.models.everywareRotor' => 'Green Heron Everyware 旋转器',
			'settings.station.models.everywareSwitch' => 'Green Heron Everyware 开关',
			'settings.station.models.everywareDirectional' => 'Green Heron Everyware 定向开关',
			'settings.station.models.otrsp' => 'SO2R 切换器（OTRSP）',
			'settings.station.models.rigSelectPro' => 'DX Engineering RigSelect Pro',
			'settings.station.models.ycccSo2r' => 'YCCC SO2R Box',
			'settings.station.models.so2rduino' => 'SO2Rduino',
			'settings.station.models.rtlSdr' => 'RTL-SDR',
			'settings.station.models.nesdr' => 'Nooelec NESDR',
			'settings.station.models.sdrplay' => 'SDRplay RSP',
			'settings.station.models.airspy' => 'Airspy R2 / Mini',
			'settings.station.models.airspyHf' => 'Airspy HF+',
			'settings.station.models.spyServer' => 'SpyServer（任意接收机）',
			'settings.station.models.speExpert' => 'SPE Expert 1.3K-FA, 1.5K-FA, 2K-FA',
			'settings.station.models.speExpertNode' => 'SPE Expert',
			'settings.station.transports.network' => '网络/WiFi',
			'settings.station.transports.networkListen' => '网络/WiFi（传入）',
			'settings.station.transports.tci' => 'TCI',
			'settings.station.transports.secureNetwork' => '安全网络/WiFi',
			'settings.station.transports.usbSerial' => 'USB 串口',
			'settings.station.transports.wifi' => '网络/WiFi',
			'settings.station.transports.bluetoothSerial' => '蓝牙串口',
			'settings.station.transports.bleSerial' => '低功耗蓝牙',
			'settings.station.transports.serialTcp' => 'TCP 串口',
			'settings.station.transports.placeholder' => '占位',
			'settings.station.transports.usb' => 'USB',
			'settings.station.transports.everywareServer' => '通过其 Everyware 服务器',
			'settings.station.troubleshootingTitle' => '如果电台已连接但不显示频率',
			'settings.station.ft891Troubleshooting' => '电台正在接收命令，但没有响应。几乎总是以下原因之一：\n\n- **在电台上关闭 CAT RTS，或开启“保持 RTS 为高”。** 当 **CAT RTS** 开启时（FT-891 菜单 **05-08**），只要 RTS 为低，电台就保持沉默——它可能在端口打开时应答一次，然后再无回应。选择电台自带的 USB 端口会自动开启高级设置中的 **保持 RTS 为高**。在 Digirig、SignaLink 或大多数自制线缆上，RTS 就是 PTT，保持为高会让您的发射机发射：此时应改为在电台上关闭 CAT RTS。\n- **速率必须与电台的 CAT RATE 一致**（菜单 **05-06**）。不一致时，电台会返回乱码或什么都不返回，而且从不报错。\n- **其他应用可能占用了端口**：WSJT-X、fldigi 和 rigctld 都会保持端口打开。',
			'settings.station.yaesuBinaryTroubleshootingTitle' => '如果电台已连接但不显示频率',
			'settings.station.yaesuBinaryTroubleshooting' => '此电台使用 Yaesu 较早的五字节 CAT 协议，只要有任何问题就完全不响应。几乎总是以下原因之一：\n\n- **线缆必须转换电平。** 背面的 CAT 插孔既不是 RS-232 也不是 USB；需要 CT-62 或同等适配器。普通音频线或数据线无法用于 CAT。\n- **速率必须与电台的 CAT RATE 菜单一致**（FT-817 上为 **#14**，FT-857 或 FT-897 上为 **#19**）。不一致时，电台什么都不返回，而且从不报错。\n- **绝不要让任何程序拉高此端口的 RTS 或 DTR。** 在这些电台的大多数线缆上，这两条线用于 PTT 和键控。例外是由 DTR 供电的老式接口：对于这种接口，请在高级设置中开启 **保持 DTR 为高**。\n- **其他应用可能占用了端口**：WSJT-X、fldigi 和 rigctld 都会保持端口打开。\n\n此驱动根据 Yaesu 公布的 CAT 表编写，尚未在这些电台上实际运行过。如果它只部分可用，非常值得报告。',
			'settings.station.tenTecTroubleshootingTitle' => '如果电台已连接但不显示频率',
			'settings.station.tenTecEagleTroubleshooting' => '- **背面的 USB-B 端口就是 CAT 连接。** 电台会显示为一个 USB 串口；在 Windows 上需要 Ten-Tec 的 USB to UART 驱动，它在设备管理器中显示为 “USB to UART (COMx)”。\n- **其他应用可能占用了端口**：WSJT-X、fldigi 和 rigctld 都会保持端口打开，Ten-Tec 的固件更新程序也是。\n- **从应用设置滤波器宽度后，BW 旋钮会失去控制**，直到电台关机再开机。这是电台本身的工作方式。\n\n此驱动根据 Ten-Tec 的编程参考指南编写。如果它只部分可用，非常值得报告，并附上电台菜单中的固件版本。',
			'settings.station.tenTecOrionTroubleshooting' => '- **使用直通 DB-9 串口线**连接 SERIAL DATA 端口，不要用交叉（null-modem）线。\n- **此条目保持 RTS 为高**，因为 Orion 使用 RTS 和 CTS 作为握手。在通过 RTS 键控 PTT 的接口（如 Digirig）上，请在高级设置中关闭“保持 RTS 为高”，否则应用一连接电台就会发射。\n- **从应用发送 CW 需要开启电台的内置键控器。** 关闭时，电台会忽略应用发送的内容。\n- **其他应用可能占用了端口**：WSJT-X、fldigi 和 rigctld 都会保持端口打开。\n\n此驱动根据 Ten-Tec 的编程参考指南编写，尚未在 Orion 上实际运行过。如果它只部分可用，非常值得报告，并附上电台菜单中的固件版本。',
			'settings.station.tenTecNoCw' => '此电台的固件不接受来自应用的 CW。Ten-Tec 在 Orion 固件 1.366 中加入了此功能。',
			'settings.station.tenTecKeyerOff' => '电台的内置键控器已关闭，因此会忽略应用发送的 CW。请在电台菜单中开启键控器。',
			'settings.station.guohetecTroubleshootingTitle' => '如果电台已连接但不显示频率',
			'settings.station.guohetecTroubleshooting' => 'Q900 有两种 CAT 协议，此条目使用其原生协议，而不是模仿 FT-817 的协议。请在此选择 **Guohetec Q900**，而不是 FT-817——模仿协议支持的命令更少，而且电台不会说明它正在使用哪一种。\n\n- **USB-C 线就是 CAT 连接**，它同时也连接声卡。在这条线上速率无关紧要；端口会忽略所设置的任何值。\n- **绝不要让任何程序拉高此端口的 RTS 或 DTR。** 在串口线上，这两条线用于 PTT 和键控。\n- **其他应用可能占用了端口**：WSJT-X、fldigi 和 rigctld 都会保持端口打开。\n- **第二代电台的行为与第一代不同。** 长按 Menu，然后选择 About：HW 2.0 即为第二代。\n\n此驱动根据制造商公布的协议编写，尚未在这些电台上实际运行过。如果它只部分可用，非常值得报告。',
			'settings.station.thetisTroubleshootingTitle' => '如果电台无法连接，或已连接但不跟随',
			'settings.station.thetisTroubleshooting' => '此项连接的是 **Thetis**（运行电台的程序），而不是电台本身：ANAN 没有自己的 CAT。\n\n- **Thetis 的 CAT 服务器必须在运行。** 在 Thetis 中，进入 Setup → Serial/Network/Midi CAT → Network，勾选 **Server Running**。它不是 TCI 服务器，那是另一回事。\n- **端口**为 13013，除非您在那里更改过。\n- **从另一台电脑连接时**，Thetis 的服务器必须监听其网络地址而不是 127.0.0.1，且其防火墙必须放行该端口。\n- **额定功率**是满驱动时的输出功率：大多数 ANAN 为 100 W，8000DLE 为 200 W，10E 为 10 W。此应用按它的比例设置功率。\n- **CW 消息通过 Thetis 的 CWX 键控器发出。** 如果某条消息没有发出，请在 Thetis 中打开 CWX 窗口后重试。\n\n此条目根据 Thetis 公布的 CAT 参考编写，尚未在电台上实际运行过。如果它只部分可用，非常值得报告。',
			'settings.station.tciTroubleshootingTitle' => '如果电台无法连接，或已连接但不跟随',
			'settings.station.thetisTciTroubleshooting' => '此项通过 **TCI** 连接到 **Thetis**（运行电台的程序），而不是电台本身：ANAN 没有自己的 CAT。Thetis 的 **TCI 服务器**必须在运行；它在 Thetis 的 Setup 中设置，与其 TCP/IP CAT 服务器分开。频谱显示需要 Thetis 2.10.3.13 或更高版本。',
			'settings.station.expertSdrTciTroubleshooting' => '此项通过 **TCI** 连接到 **ExpertSDR3**（运行电台的程序）。必须在 ExpertSDR3 的设置中开启其 **TCI 服务器**。',
			'settings.station.tciTroubleshooting' => '- **端口**为 50001，除非您在那里更改过。ExpertSDR2 使用的是 40001。\n- **从另一台电脑连接时**，服务器必须监听其网络地址而不是 127.0.0.1，且其防火墙必须放行该端口。\n- **额定功率**是满驱动时的输出功率。此应用按它的比例设置功率。\n\n此条目根据 TCI 规范编写，尚未在电台上实际运行过。如果它只部分可用，非常值得报告。',
			'settings.station.yaesuTroubleshootingTitle' => '如果电台已连接但不显示频率',
			'settings.station.yaesuTroubleshooting' => '电台正在接收命令，但没有响应。几乎总是以下原因之一：\n\n- **电台上的 CAT RTS 必须设为 OFF。** 开启时，电台会等待一条握手线，而此应用将其保持为低。在 Digirig、SignaLink 或大多数自制线缆上，这条线就是 PTT，拉高它会让您的发射机发射。如使用电台自带的 USB 端口，可改为在高级设置中开启 **保持 RTS 为高**。该设置的位置因型号而异（FT-891 上为菜单 **05-08**）。\n- **速率必须与电台的 CAT RATE 菜单一致。** 不一致时，电台会返回乱码或什么都不返回，而且从不报错。\n- **其他应用可能占用了端口**：WSJT-X、fldigi 和 rigctld 都会保持端口打开。\n- **模式遵循 FT-891 的对照表。** 大多数 Yaesu 电台与之相符，但模式编号不同的电台在这些模式上会显示和设置错误的模式。频率不受影响。',
			'settings.station.ftdx3000Troubleshooting' => '**菜单 037 CAT SELECT 必须设为 USB**，才能通过电台的 USB 端口使用 CAT；设为 RS232C 时，CAT 在背面的插孔上。\n\n此条目根据公开的 CAT 文档编写，尚未在 FTDX3000 上实测。如果它只能部分工作，请向我们报告。',
			'settings.station.yaesuRs232Troubleshooting' => '电台正在接收命令，但没有响应。几乎总是以下原因之一：\n\n- **CAT 插孔是 RS-232。** 需要 USB 转串口适配器和直通 DB-9 线缆——交叉（null-modem）线会交换信号线，电台将什么都收不到。\n- **电台上的 CAT RTS 必须设为 OFF。** 开启时，电台会等待一条握手线，而除非在高级设置中开启 **保持 RTS 为高**，此应用会将其保持为低。\n- **速率必须与电台的 CAT RATE 菜单一致。** 不一致时，电台会返回乱码或什么都不返回，而且从不报错。\n- **其他应用可能占用了端口**：WSJT-X、fldigi 和 rigctld 都会保持端口打开。\n\n此条目根据公开的 CAT 文档编写，尚未在这些电台上实测。如果它只能部分工作，请向我们报告。',
			'settings.station.yaesuUsbTroubleshooting' => '电台正在接收命令，但没有响应。几乎总是以下原因之一：\n\n- **使用电台两个 USB 端口中的第一个。** CAT 通常在第一个端口上（Windows 上为 **Enhanced** COM 端口）；第二个（**Standard**）用于 PTT 和键控。只要能区分两者，端口选择器都会指向第一个。\n- **在电台上关闭 CAT RTS，或开启“保持 RTS 为高”。** 当电台的 **CAT RTS** 菜单开启时，只要 RTS 为低，电台就保持沉默——它可能在端口打开时应答一次，然后再无回应。选择电台自带的 USB 端口会自动开启高级设置中的 **保持 RTS 为高**。在 Digirig、SignaLink 或大多数自制线缆上，RTS 就是 PTT，保持为高会让您的发射机发射：此时应改为在电台上关闭 CAT RTS。\n- **速率必须与电台的 CAT RATE 菜单一致。** 不一致时，电台会返回乱码或什么都不返回，而且从不报错。\n- **其他应用可能占用了端口**：WSJT-X、fldigi 和 rigctld 都会保持端口打开。',
			'settings.station.k4SerialNotes' => '连接 K4 背面的 USB-B (PC) 插座。USB-PC1 或 USB-PC2 都可用于 CAT；请选择未使用的端口，并使其与电台上的 Serial USB-PCn: Baud Rate 设置一致。此应用预填为 38400；如有需要请更改。其他应用必须使用另一个端口或以太网。\n\n此连接控制电台及其键控器；不会向此应用发送音频。',
			'settings.station.k4TcpNotes' => '将 K4 的以太网插座连接到您的本地网络。输入其主机名或 IP 地址，以及 CAT 端口 9200。当显示全景频谱或瀑布图时，此应用会使用同一主机上的固定端口 9201；更改 CAT 端口不会改变频谱端口。\n\n频谱显示的是主接收机。其缩放、参考电平调整和速度控制只影响此应用的显示。不支持音频流。',
			'settings.station.k4PowerTimeout' => 'K4 功率未更改，因为电台没有确认其输出范围。请重试。',
			'settings.station.k4RemoteNotes' => '在您的 K4 上启用远程访问，并输入其网络密码。主接收机和副接收机共用一条加密连接，用于电台控制和频谱。默认端口为 9204；远程连接时请输入您转发的端口。\n\n不支持音频播放和麦克风音频传输。',
			'settings.station.k4ReceiverMain' => '主',
			'settings.station.k4ReceiverSub' => '副',
			'settings.station.k4SubReceiverOff' => 'K4 副接收机已关闭',
			'settings.station.k4RemotePasswordRequired' => '请输入 K4 的网络密码以安全连接。',
			'settings.station.k4RemoteHandshakeFailed' => 'K4 无法建立安全连接。请检查其网络密码和远程访问设置。',
			'settings.station.k4RemoteUnreachable' => '无法访问 K4 的安全连接。请检查其地址、端口和远程访问设置。',
			'settings.station.k4PowerRange' => 'K4 功率必须为 0.1–110 W；当变频器毫瓦输出启用时，必须为 0.0001–0.01 W。',
			'settings.station.k3CwVoxOff' => 'CW 的 VOX 已关闭，因此电台只发出侧音。按电台上的 VOX 即可发射。',
			'settings.station.elecraftTroubleshootingTitle' => '如果电台已连接但不显示频率',
			'settings.station.elecraftTroubleshooting' => 'Elecraft 电台使用 Kenwood CAT 协议，KX2 和 KX3 都已用这种方式实测——VFO 双向同步、模式切换和 CW 零差拍均可正常工作。\n\n如果电台没有响应，几乎总是以下原因之一：\n\n- **速率必须一致**：与电台菜单中 **RS232** 下设置的速率相同。这些电台出厂为 38400。不一致时，电台会返回乱码或什么都不返回，而且从不报错。\n- **其他应用可能占用了端口**：WSJT-X、fldigi 和 rigctld 都会保持端口打开。\n\n**如果频率正确但模式错误**，请告诉我们。KX2 和 KX3 条目从电台状态回复中的某个位置读取模式，这个位置是根据我们见过的电台确定的；如果某个固件把它放在别处，只有您的报告才能让我们知道。\n\n目前还没有关于 K3 的任何报告，如果您在使用，请告诉我们结果。K4 有单独的条目。',
			'settings.station.lab599TroubleshootingTitle' => '如果电台已连接但不显示频率',
			'settings.station.lab599Troubleshooting' => 'TX-500 系列使用 Kenwood CAT 协议。频率和模式已通过 LiNK500MP 实测；功率和表头根据 Lab599 的 CAT 资料编写，因此无论结果如何，都请报告。\n\n- **速率必须与电台的 CAT 设置一致**，除非您更改过，否则为 9600。不一致时，电台会返回乱码或什么都不返回，而且从不报错。\n- **在电台上选择 CAT 协议。** TS-2000 涵盖频率、模式和功率。LAB599 还允许此应用将电台切换到 DIG、看到它在 DIG 下发射，并读取其供电电压。\n- **通过 LiNK500MP 时**，按住 VFO 旋钮约三秒，将 CAT 控制交给该接口。\n- **按连接方式设置 LiNK500MP 的模式**：蓝牙为模式 3，低功耗蓝牙为模式 4。在其他模式下，低功耗蓝牙扫描找不到它。\n- **通过蓝牙时**，LiNK500MP 会配对为两个串口，只有一个承载 CAT。如果电台保持沉默，请选择另一个。',
			'settings.station.lab599TroubleshootingIos' => 'TX-500 系列使用 Kenwood CAT 协议。频率和模式已通过 LiNK500MP 实测；功率和表头根据 Lab599 的 CAT 资料编写，因此无论结果如何，都请报告。\n\n- **扫描前先将 LiNK500MP 设为模式 4**，即其低功耗蓝牙模式。在其他模式下，iPhone 或 iPad 找不到它。\n- **将 CAT 控制交给 LiNK500MP**：按住电台的 VFO 旋钮约三秒。\n- **在电台上选择 CAT 协议。** TS-2000 涵盖频率、模式和功率。LAB599 还允许此应用将电台切换到 DIG、看到它在 DIG 下发射，并读取其供电电压。',
			'settings.station.rgoTroubleshootingTitle' => '如果电台已连接但不显示频率',
			'settings.station.rgoTroubleshooting' => 'RGO ONE 通过其 USB 端口使用 Kenwood CAT 协议，需固件 1.11 或更高版本（菜单 37 显示您的固件版本）。频率、模式、发射、功率、S 表和 CW 键控均已在电台上实测。\n\n- **使用 USB 端口。** 它显示为一个串口，以任何速率都能应答：菜单 22 只设置背面 TTL CAT 端口的速率。\n- **不要开启“保持 RTS 为高”和“保持 DTR 为高”**（在高级设置中）。菜单 32 和 33 开启时，电台会由 DTR 键控 CW，并在 RTS 为高时发射。\n- **其他应用可能占用了端口**：WSJT-X、fldigi 和 rigctld 都会保持端口打开。',
			'settings.station.kenwoodTroubleshootingTitle' => '如果电台已连接但不显示频率',
			'settings.station.kenwoodTroubleshooting' => '此驱动已在 Kenwood 的 TS-590SG 和 TS-480、QRP Labs 的 QMX 和 QCX-mini，以及 Elecraft 的 KX2 和 KX3 上验证。其余型号根据公开的 CAT 资料编写，因此无论结果如何，都请报告。\n\n如果电台没有响应，几乎总是以下原因之一：\n\n- **速率必须与电台的 CAT 菜单一致。** 不一致时，电台会返回乱码或什么都不返回，而且从不报错。\n- **其他应用可能占用了端口**：WSJT-X、fldigi 和 rigctld 都会保持端口打开。\n- **某些电台需要先在菜单中启用 CAT**，否则完全不响应。\n- **Kenwood 电台会等待 RTS**：其 CAT 端口将它用作握手信号，因此必须开启“保持 RTS 为高”（在高级设置中）。在它成为默认开启之前建立的连接可能处于关闭状态。在 Digirig 或其他通过 RTS 键控 PTT 的线缆上，请将其关闭，否则电台会发射。\n\n**一些 SDR 前端也使用相同的协议**，因此对它们也值得尝试此条目；Elecraft 电台单独列在 Elecraft 下。如果频率正确但模式错误或缺失，这正是各型号之间唯一不同的部分——应用会根据电台推断模式，失败时再直接查询，因此模式可能只是稍有延迟。',
			'settings.station.statusConnected' => '已连接',
			'settings.station.statusLost' => '已断开连接',
			'settings.station.notConfigured' => '未配置',
			'settings.station.currentConfiguration' => '当前配置',
			'settings.station.so2rRadioName' => ({required Object radio, required Object name}) => '${radio}: ${name}',
			'settings.station.so2rQueueMessages' => '消息排队等候，不打断发送',
			'settings.station.so2rQueueMessagesDescription' => '使用两台电台时，一台的消息会等另一台发送完毕，而不是打断它。',
			'settings.station.so2rSwitch' => 'SO2R 切换器',
			'settings.station.so2rSwitchBuiltIn' => ({required Object radio}) => '内置于 ${radio}',
			'settings.station.so2rSwitchComputer' => '此电脑',
			'settings.station.so2rSwitchSettings' => 'SO2R 切换器设置',
			'settings.station.so2rStereo' => '立体声：电台 A 在左，电台 B 在右',
			'settings.station.so2rListenWhileTransmitting' => '发射时收听另一台电台',
			'settings.station.noRadioBSelected' => '未选择电台 B',
			'settings.station.radioMode' => '电台模式',
			'settings.station.keyerNotSupported' => '当前电台不支持',
			'settings.station.catControlPreferences' => 'CAT 控制偏好设置',
			'settings.station.chooseTransceiver' => '选择电台',
			'settings.station.configurationSection' => '更多详情',
			'settings.station.noTransceiverSelected' => '未选择电台',
			'settings.station.makeMainVfo' => ({required Object name}) => '将 ${name} 用作主 VFO',
			'settings.station.sectionTransceivers' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, zero: '没有电台', other: '${count} 台电台', ), 
			'settings.station.sectionAntennas' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${count} 副天线', ), 
			'settings.station.sectionOtherEquipment' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${count} 件其他器材', ), 
			'settings.station.equipmentInventory' => '器材清单',
			'settings.station.equipmentInUse' => '电台控制',
			'settings.station.noTransceiver' => '无',
			'settings.station.peerRadioNotAvailable' => '不可用',
			'settings.station.peerRadioOnDevice' => ({required Object device}) => '位于 ${device}',
			'settings.station.peerRadioElsewhereTitle' => ({required Object radio}) => '${radio} 位于另一台设备上',
			'settings.station.peerRadioElsewhereMessage' => ({required Object device}) => '此电台连接在 ${device} 上。其连接和设置需在该设备上配置。',
			'settings.station.antennaInUse' => '使用中的天线',
			'settings.station.loggedKey' => '使用中的电键',
			'settings.station.chooseLocationSource' => '选择位置来源',
			'settings.station.locationFromThis' => ({required Object name}) => '从 ${name} 获取位置',
			'settings.station.systemLocation.windows' => 'Windows 定位服务',
			'settings.station.systemLocation.macos' => 'macOS 定位服务',
			'settings.station.systemLocation.linux' => 'Linux 定位服务',
			'settings.station.systemLocation.browser' => '浏览器位置',
			'settings.station.systemLocation.device' => '设备位置',
			'settings.station.scopeInUse' => '频谱来源',
			'settings.station.scopeRadiosOwn' => '电台自带的频谱显示',
			'settings.station.split' => '异频',
			'settings.station.splitSwap' => '交换 A/B',
			'settings.station.splitCopy' => '将 A 复制到 B',
			'settings.station.splitMode' => '模式',
			'settings.station.splitNormal' => '正常',
			'settings.station.splitNormalDetail' => '正常（A 接收，B 发射和调谐）',
			'settings.station.splitRunning' => 'Run',
			'settings.station.splitRunningDetail' => 'Run（A 接收和调谐，B 发射）',
			'settings.station.secondReceiver' => '第二接收机',
			'settings.station.secondReceiverFollows' => '第二接收机跟随',
			'settings.station.secondReceiverFollowsNothing' => '不跟随，独立调谐',
			'settings.station.secondReceiverFollowsReceive' => '接收频率',
			'settings.station.secondReceiverFollowsTransmit' => '发射频率',
			'settings.station.keyInUse' => 'CW 键控',
			'settings.station.phoneKeying' => '电话键控',
			'settings.station.phoneKeyingNone' => '无',
			'settings.station.phoneKeyingRadio' => ({required Object radio}) => '${radio} 中的存储',
			'settings.station.phoneKeyingComputer' => '此电脑上的音频',
			'settings.station.phoneKeyingComputerWords' => '此电脑上的音频和词语',
			'settings.station.phoneKeyingOff' => '电话键控已关闭',
			'settings.station.computerVoiceSettings' => '电脑音频',
			'settings.station.cwKeyingOptions' => 'CW 键控选项',
			'settings.station.noneSelected' => '无',
			'settings.station.moreSettings' => '更多设置',
			'settings.station.icomCivTroubleshootingTitle' => '如果同一台电台出现两个串口',
			'settings.station.icomCivTroubleshooting' => '包括 IC-705 在内的多款 Icom 电台会同时提供**两个** USB 串口（Icom 称为 Port A 和 Port B），默认都设为 CI-V。除此之外，此应用和您的操作系统都无法区分它们：同一个 USB 厂商/产品 ID 只是出现两次，有时在这里会带有 `#2` 后缀。**通常 Port A 才是正确的**——一般是操作系统或浏览器列出的第一个，在此应用能区分两个端口时，会将其标记为建议。如果命令已发出而电台始终没有响应，请改试另一个端口。',
			'settings.station.civAddressTroubleshootingTitle' => '如果电台始终没有响应',
			'settings.station.civAddressTroubleshooting' => '- **CI-V 地址必须与电台菜单一致。** 此条目预填了该型号的出厂地址，但多台电台共用 CI-V 总线时，正是需要更改这个地址的情况。发往错误地址的帧会被静默忽略，看起来就像线缆坏了一样。\n- **速率必须与电台的 CI-V BAUD RATE 一致**（USB 上为 CI-V USB Baud Rate）。请将电台设为与此处显示相同的数值，**不要用 Auto**。设为 Auto 时，包括 IC-7300 在内的一些电台连接后大约一分钟就会停止响应。\n- **其他应用可能占用了端口**：WSJT-X、fldigi 和 rigctld 都会保持端口打开。',
			'settings.station.civAddressFixedSpeedTroubleshooting' => ({required Object speed}) => '- **CI-V 地址必须与电台菜单一致。** 此条目预填了该型号的出厂地址，但多台电台共用 CI-V 总线时，正是需要更改这个地址的情况。发往错误地址的帧会被静默忽略，看起来就像线缆坏了一样。\n${speed}\n- **其他应用可能占用了端口**：WSJT-X、fldigi 和 rigctld 都会保持端口打开。',
			'settings.station.icomUsbSpeedFollows' => '- **没有速率需要设置。** 通过 USB 时，此电台以电脑所用的任何速率通信，而此条目始终使用 115200，即频谱显示所需的速率。',
			'settings.station.ic7610UsbSpeed' => '- **将 CI-V USB Baud Rate 设为 115200**，这是此条目始终使用的速率，因为频谱显示需要它——**不要用 Auto**。设为其他任何速率的电台都不会应答。',
			'settings.station.civTransceiveTitle' => '如果应用跟随电台较慢',
			'settings.station.civTransceive' => '如果应用需要数秒才能显示在电台上所做的频率或模式更改，请开启电台的 **CI-V Transceive** 设置（在大多数现款机型上位于 SET > Connectors > CI-V）。开启后，电台会在每次更改发生时立即报告。关闭时，应用只能在下次查询（每隔几秒）时才看到更改。',
			'settings.station.ic7300Mk2Note' => '\n- **IC-7300 MK2** 出厂地址为 `B6`，而不是此处预填的 `94`——请改选 IC-7300 MK2 条目。',
			'settings.station.ic705PortNote' => '\n- **IC-705** 提供两个 USB 串口，都以电台名称命名。CI-V 在其中的**第一个**上，只要能区分两者，端口选择器都会指向它。',
			'settings.station.ic7760PortNote' => '\n- **IC-7760** 在其提供的两个 USB 串口中的 **Port A** 上使用 CI-V。',
			'settings.station.x6100PortNote' => '\n- **X6100** 在其 **DEV** 端口上使用 CI-V——即它提供的两个串口中的第二个，也是端口选择器指向的那个。',
			'settings.station.rigctldTroubleshootingTitle' => '如果此应用无法连接',
			'settings.station.rigctldTroubleshooting' => '这会连接到**您自行运行的 rigctld 守护进程**，而不是直接连接电台——由 Hamlib 的后端与电台通信，支持数百种型号。\n\n- **守护进程必须已在运行**，例如 `rigctld -m 1035 -r /dev/ttyUSB0`。使用 `rigctl -l` 查找您电台的型号编号。\n- **从另一台电脑连接时**，请使用 `-T 0.0.0.0` 启动：默认情况下，rigctld 只接受来自其所在电脑的连接。\n- **端口**为 4532，除非您用 `-t` 启动守护进程。\n- 连接后如果没有频率，通常意味着守护进程本身无法访问电台。请在守护进程所在的电脑上用 `rigctl -m 2 f` 测试。',
			'settings.station.flrigTroubleshootingTitle' => '如果此应用无法连接',
			'settings.station.flrigTroubleshooting' => '这会连接到**您自行运行的 flrig 程序**，而不是直接连接电台——由 flrig 与电台通信，它支持大多数品牌和型号。\n\n- **flrig 必须已在运行**，并已配置好、连接上电台。\n- **端口**为 12345，除非您在 flrig 的配置中更改过（Config → Setup → Server）。\n- **从另一台电脑连接时**，请确保能访问 flrig 的服务器。它监听所有网络接口，但您的防火墙未必放行。\n- 连接后如果没有频率，通常说明 flrig 本身无法访问电台。请检查 flrig 的显示是否跟随旋钮变化。',
			'settings.station.hrdTroubleshootingTitle' => '如果此应用无法连接',
			'settings.station.hrdTroubleshooting' => '这会连接到**在您电脑上运行的 Ham Radio Deluxe 的 Rig Control**，而不是直接连接电台——由 HRD 与电台通信。\n\n- **Rig Control 必须已在运行**并已连接到电台。\n- **必须启用其 IP 服务器。** Rig Control 只通过它与其他程序通信。\n- **端口**为 7809，除非您在 IP 服务器设置中更改过。\n- **从另一台电脑连接时**，请确保防火墙允许该连接通过。\n\n此条目根据公开的 HRD 协议说明编写，尚未在 HRD 上实际测试。如果它只能部分工作，欢迎向我们报告。',
			'settings.station.n3fjpTroubleshootingTitle' => '如果此应用无法连接',
			'settings.station.n3fjpTroubleshooting' => '这会连接到**在您电脑上运行的 N3FJP 日志程序**，而不是直接连接电台——由 N3FJP 与电台通信。\n\n- **必须开启该程序的 API**：Settings → Application Program Interface，勾选 **TCP API Enabled**。\n- **端口**为 1100，除非您在那里更改过。\n- **N3FJP 必须设置好电台接口**，才能跟随或调谐电台。没有接口时，它只报告在其输入窗口中键入的内容。\n- N3FJP 只报告波段、模式和频率：不报告功率，也不报告发射状态。\n\n此条目根据 N3FJP 公开的 API 编写，尚未在 N3FJP 上实际测试。如果它只能部分工作，欢迎向我们报告。',
			'settings.station.commanderTroubleshootingTitle' => '如果此应用无法连接',
			'settings.station.commanderTroubleshooting' => '这会连接到**在您电脑上运行的 DXLab Commander**，而不是直接连接电台——由 Commander 与电台通信。\n\n- **Commander 必须已在运行**并已连接到电台。\n- **必须开启其网络服务**：即 Commander 配置窗口 Radio 面板中的 **Net Serv** 按钮。\n- **端口**为 52002，即从 Net Serv 的 **Base Port**（默认 52000，除非您更改过）开始的端口段中的第三个端口。\n- **从另一台电脑连接时**，请确保防火墙允许该连接通过。\n\n此条目根据 Commander 公开的 TCP 消息编写，尚未在 Commander 上实际测试。如果它只能部分工作，欢迎向我们报告。',
			'settings.station.ic705TroubleshootingTitle' => '如果电台始终没有响应',
			'settings.station.ic705Troubleshooting' => '电台只有**一个**远程控制会话。登录被忽略时，几乎总是有其他程序在使用它。\n\n- **关闭任何其他客户端。** 连接到同一电台的 wfview 或 RS-BA1 会占用这个会话，在此期间这里的登录会被直接忽略。\n- **检查电台的网络设置。** 必须开启 WLAN，电台必须在同一网络上，并且必须启用其远程控制（Network）功能。\n- **端口必须一致**：与电台的 Control Port 和 Serial Port（UDP）一致，或与转发到它们的端口一致。端口错误时电台毫无回应，和没开机一样。\n- 如果一直卡住，**请将电台的 WLAN 关闭再打开**。这样可以可靠地清除卡在电台上的会话。\n\n**密码错误会被明确拒绝**，而不是毫无回应。如果您看到的是这里而不是“被拒绝”的消息，问题就不在密码。',
			'settings.station.icomLanTroubleshooting' => '电台只有**一个**远程控制会话。登录被忽略时，几乎总是有其他程序在使用它。\n\n- **关闭任何其他客户端。** 连接到同一电台的 wfview、RS-BA1 或 Icom 的 Remote Utility 会占用这个会话，在此期间这里的登录会被直接忽略。\n- **检查电台的网络设置。** 其 LAN 端口必须与此设备连接到同一网络，必须开启其 **Network Control**，并且用户名和密码必须已在电台上设置为网络用户。\n- **端口必须一致**：与电台的 Control Port 和 Serial Port（UDP）一致，或与转发到它们的端口一致。端口错误时电台毫无回应，和没开机一样。\n- **如果能连接但始终没有应答**，这里的 CI-V 地址必须与电台的 CI-V ADDRESS 菜单一致。此条目预填了该型号的出厂地址。\n- 如果一直卡住，**请将电台关机再开机**。',
			'settings.station.statusStale' => '无响应',
			_ => null,
		} ?? switch (path) {
			'settings.station.statusDisconnected' => '未连接',
			'settings.station.statusConnecting' => '正在连接…',
			'settings.station.statusDisconnecting' => '正在断开连接…',
			'settings.station.statusError' => '连接失败',
			'settings.station.currentRadioSettings' => '当前电台设置',
			'settings.station.antennaBands' => '波段',
			'settings.station.antennaType' => '天线类型',
			'settings.station.antennaTypeRequired' => '请选择天线类型',
			'settings.station.antennaTypes.dipole' => '偶极天线',
			'settings.station.antennaTypes.vertical' => '垂直天线',
			'settings.station.antennaTypes.yagiBeam' => '八木 / 定向天线',
			'settings.station.antennaTypes.loop' => '环形天线',
			'settings.station.antennaTypes.longWire' => '长线 / EFHW',
			'settings.station.antennaTypes.otherType' => '其他',
			'settings.station.keyType' => '电键类型',
			'settings.station.keyTypeRequired' => '请选择电键类型',
			'settings.station.keyTypes.straight' => '手键',
			'settings.station.keyTypes.sideswiper' => '侧摆键',
			'settings.station.keyTypes.bug' => 'Bug 键（机械半自动）',
			'settings.station.keyTypes.fullyAutomatic' => '全自动键控器',
			'settings.station.keyTypes.singlePaddle' => '单桨键',
			'settings.station.keyTypes.dualPaddle' => '双桨键',
			'settings.station.keyTypes.computerDriven' => '电脑驱动',
			'settings.station.keyTypes.otherType' => '其他',
			'settings.station.softwareIntermediaries' => '中间软件',
			'settings.station.otherBrands' => '其他品牌',
			'settings.station.otherEquipment' => '其他器材（天线、电键等）',
			'settings.station.developmentTools' => '开发工具',
			'settings.station.newAntenna' => '新天线',
			'settings.station.newKey' => '新电键',
			'settings.station.newKeyer' => 'WinKeyer（K1EL 或兼容型号）',
			'settings.station.newMidiController' => 'MIDI 控制器',
			'settings.station.newGpsReceiver' => 'GPS 接收机（USB、串口或网络）',
			'settings.station.newGpsd' => 'gpsd（GPS 守护进程）',
			'settings.station.midi.name' => '名称',
			'settings.station.midi.device' => '设备',
			'settings.station.midi.deviceNone' => '请选择设备',
			'settings.station.midi.deviceMissing' => ({required Object name}) => '${name}（未连接）',
			'settings.station.midi.statusConnected' => '已连接',
			'settings.station.midi.statusWaiting' => '未连接——请插上或开启它',
			'settings.station.midi.statusNoDevice' => '请选择此控制器对应的设备',
			'settings.station.midi.statusUnavailable' => '此设备上无法使用 MIDI',
			'settings.station.midi.statusFailed' => ({required Object message}) => '无法打开：${message}',
			'settings.station.midi.lastMessage' => '最近一条消息',
			'settings.station.midi.lastNone' => '拨动一个控件，查看它发送的内容',
			'settings.station.midi.notMapped' => '未映射',
			'settings.station.midi.shortcut' => ({required Object command}) => '快捷键 ${command}',
			'settings.station.midi.sectionRadioA' => '电台 A',
			'settings.station.midi.sectionRadioB' => '电台 B',
			'settings.station.midi.radioBNeedsSo2r' => '电台 B 的控件仅在 SO2R 开启时有效。',
			'settings.station.midi.sectionKeying' => '消息',
			'settings.station.midi.learn' => '学习',
			'settings.station.midi.learning' => '拨动一个控件…',
			'settings.station.midi.clear' => '清除',
			'settings.station.midi.unmapped' => '—',
			'settings.station.midi.needsButton' => '需要按钮或打击垫——请换一个',
			'settings.station.midi.needsEncoder' => '需要发送 CC 的旋钮——请换一个',
			'settings.station.midi.needsFader' => '需要旋钮或推子——请换一个',
			'settings.station.midi.coding' => '编码',
			'settings.station.midi.codings.relative' => '相对（自动）',
			'settings.station.midi.codings.twos' => '相对（二进制补码）',
			'settings.station.midi.codings.offset64' => '相对（偏移 64）',
			'settings.station.midi.codings.sign' => '相对（符号位）',
			'settings.station.midi.codings.absolute' => '绝对旋钮',
			'settings.station.midi.step' => '步进',
			'settings.station.midi.stepCw' => 'CW 步进',
			'settings.station.midi.pttHold' => '按住',
			'settings.station.midi.pttToggle' => '切换',
			'settings.station.midi.pttMode' => 'PTT 模式',
			'settings.station.midi.settingsFor' => ({required Object target}) => '${target} 设置',
			'settings.station.midi.control.cc' => ({required Object number, required Object channel}) => 'CC ${number} · 通道 ${channel}',
			'settings.station.midi.control.note' => ({required Object number, required Object channel}) => '音符 ${number} · 通道 ${channel}',
			'settings.station.midi.control.pb' => ({required Object channel}) => '弯音 · 通道 ${channel}',
			'settings.station.midi.targets.vfoCoarse' => 'VFO 粗调',
			'settings.station.midi.targets.vfoFine' => 'VFO 微调',
			'settings.station.midi.targets.ptt' => 'PTT',
			'settings.station.midi.targets.power' => '功率',
			'settings.station.midi.targets.wpm' => '键控器速度',
			'settings.station.midi.targets.bandUp' => '波段上调',
			'settings.station.midi.targets.bandDown' => '波段下调',
			'settings.station.midi.targets.modeNext' => '下一模式',
			'settings.station.midi.targets.passbandLow' => '通带下沿',
			'settings.station.midi.targets.passbandHigh' => '通带上沿',
			'settings.station.midi.targets.afGain' => 'AF 增益',
			'settings.station.midi.targets.rfGain' => 'RF 增益',
			'settings.station.midi.targets.mute' => '静音',
			'settings.station.midi.targets.message' => ({required Object n}) => '消息 ${n}',
			'settings.station.midi.targets.stop' => '停止发射',
			'settings.station.midi.ignored.noRadio' => '无电台',
			'settings.station.midi.ignored.so2rOff' => 'SO2R 已关闭',
			'settings.station.midi.ignored.dataMode' => '未调到数字模式',
			'settings.station.midi.ignored.noPtt' => '此电台没有此应用可键控的 PTT',
			'settings.station.midi.ignored.notPhone' => '仅在电话模式下键控 PTT',
			'settings.station.midi.ignored.keyedElsewhere' => '已由别处键控——不作处理',
			'settings.station.midi.ignored.unsupported' => '电台不报告此项',
			'settings.station.midi.ignored.noMovement' => '未移动',
			'settings.station.midi.ignored.muteNeedsAf' => '此电台通过 AF 增益静音——请先拨动一次 AF 增益控件',
			'settings.station.keyViaRadio' => ({required Object radio}) => '${radio} 中的 CAT 键控器',
			'settings.station.keyOnDevice' => ({required Object device}) => '${device} 上的电键',
			'settings.station.trackStationInfo' => '为每个 QSO 记录台站信息',
			'settings.station.includeStationInfoInAdif' => '包含在 ADIF 导出中',
			'settings.station.whatToTrack' => '记录哪些内容？',
			'settings.station.trackFieldRig' => '电台',
			'settings.station.trackFieldPower' => '功率',
			'settings.station.watts' => '瓦',
			'settings.station.trackFieldAntenna' => '天线',
			'settings.station.trackFieldKey' => 'CW 电键',
			'settings.station.placeholderConnectDelay' => '连接延迟（ms）',
			'settings.station.placeholderConnectDelayDescription' => '模拟握手所需的时间。留空或 0 表示立即连接。',
			'settings.station.placeholderDropAfter' => '多久后断开（秒）',
			'settings.station.placeholderDropAfterDescription' => '自行关闭连接，以测试重连流程。留空或 0 表示从不断开。',
			'settings.station.placeholderFailConnect' => '总是连接失败',
			'settings.station.placeholderConnectFailure' => '此器材被设置为拒绝连接',
			'settings.station.placeholderFreq' => '频率（kHz）',
			'settings.station.placeholderFreqDescription' => '此电台的起始频率。之后此应用把它调谐到哪里，它就报告哪里。',
			'settings.station.placeholderMode' => '模式',
			'settings.station.placeholderModeDescription' => '此电台的起始模式，例如 USB、CW、FT8。',
			'settings.station.placeholderPower' => '功率（瓦）',
			'settings.station.placeholderPurpose' => '用这台电台来记下您正在使用哪台电台，以便记入日志',
			'settings.station.placeholderReplyDelay' => '回复延迟（ms）',
			'settings.station.placeholderReplyDelayDescription' => '此电台报告变化所需的时间。留空或 0 表示立即回复。',
			'settings.station.cwKeyerField' => 'CAT CW 键控器',
			'settings.station.cwKeyerFieldDescription' => '此电台是否通过 CAT 将文本键控为 CW。对于此应用不认识的电台，此项为关闭。',
			'settings.station.voiceMemories' => '语音存储',
			'settings.station.voiceMemoriesDescription' => '电台可通过 CAT 播放的语音存储数量。0 表示没有。',
			'settings.station.voiceMemoriesInvalid' => '整数，0 或更大',
			'settings.station.provides' => '提供',
			'settings.station.providesScope' => '频谱显示',
			'settings.station.providesKeyer' => 'CW 键控器',
			'settings.station.providesVoice' => '语音键控器',
			'settings.station.providesSwitch' => '天线开关',
			'settings.station.providesRotator' => '旋转器',
			'settings.station.providesAudioMixer' => '音频混音器',
			'settings.station.providesSo2rController' => 'SO2R 控制器',
			'settings.station.providesAntenna' => '天线',
			'settings.station.providesKey' => 'CW 电键',
			'settings.station.yaesuMeterCapture' => '捕获表头读数',
			'settings.station.yaesuBinaryMeterCaptureDescription' => '在发射时读取电台的输出功率表和 SWR 过高标志，并将原始值输出到日志。用于建立 Yaesu 未公布的刻度——这些值不会以表头形式显示。',
			'settings.station.kenwoodMeterCaptureDescription' => '在接收时读取电台的 S 表，在发射时读取其功率、SWR、COMP 和 ALC 表头，并将原始值输出到日志。用于建立 Kenwood 未公布的刻度。',
			'settings.station.yaesuMeterCaptureDescription' => '在发射时读取电台的 PO、SWR 和 ALC 表头，并将原始值输出到日志。用于建立 Yaesu 未公布的刻度——这些值不会以表头形式显示。',
			'settings.station.telemetryInterval' => '表头读取间隔（ms）',
			'settings.station.telemetryIntervalDescription' => '电台发射时多久读取一次表头。留空则使用此连接能承受的最快速度，上限 200 ms。',
			'settings.station.telemetryIntervalInvalid' => ({required Object min, required Object max}) => '整数毫秒，${min} 到 ${max}',
			'settings.station.pollInterval' => '空闲轮询间隔（ms）',
			'settings.station.pollIntervalDescription' => ({required Object fallback}) => '在频率和模式都没有变化时，多久向电台查询一次频率和模式。留空则为 ${fallback} ms。',
			'settings.station.pollIntervalInvalid' => ({required Object min, required Object max}) => '整数毫秒，${min} 到 ${max}',
			'settings.station.ratedPower' => '额定功率（W）',
			'settings.station.ratedPowerDescription' => '此电台满驱动时的输出功率。其 SDR 程序按它的比例设置功率。留空则为 100 W。',
			'settings.station.ratedPowerInvalid' => ({required Object max}) => '整数瓦数，1 到 ${max}',
			'settings.station.advancedSettings' => '高级设置',
			'settings.station.placeholderSwr' => 'SWR 读数',
			'settings.station.placeholderSwrDescription' => '此电台在发射时 SWR 表上报告的数值。高于 1.8 时面板会警告。',
			'settings.station.placeholderSwrInvalid' => '数字，1 或更大',
			'settings.station.keyerNone' => '无',
			'settings.station.cwDialect' => 'CW 键控格式',
			'settings.station.cwDialectDescription' => '此电台接受哪种格式的 KY 命令。“无”表示不通过 CAT 进行 CW 键控。',
			'settings.station.cwDialectKenwood' => 'Kenwood（KY，补齐到 24）',
			'settings.station.cwDialectElecraft' => 'Elecraft（KY 文本）',
			'settings.station.voiceDialect' => '语音键控器格式',
			'settings.station.voiceDialectDescription' => '此电台如何通过 CAT 播放语音存储。“无”表示不通过 CAT 播放语音存储。选择了格式但未设数量时，使用该格式的默认数量。',
			'settings.station.voiceDialectPb' => 'Kenwood（PB，TS-590 风格）',
			'settings.station.voiceDialectK4' => 'Elecraft K4（PB 和 DA）',
			'settings.station.voiceDialectKx' => 'Elecraft KX2/KX3（模拟按键）',
			'settings.station.voiceDialectK3' => 'Elecraft K3/K3S 配 KDVR3（模拟按键）',
			'settings.station.placeholderDiagnostic' => '模拟',
			'settings.station.placeholderWholeNumberInvalid' => '必须是整数，0 或更大',
			'settings.station.placeholderFreqInvalid' => '必须是以 kHz 为单位且大于零的频率',
			'settings.station.placeholderModeInvalid' => '必须是模式名称，例如 USB、CW、FT8',
			'settings.station.simulatedSwitchAntennas' => '天线',
			'settings.station.simulatedSwitchRadios' => '电台端口',
			'settings.station.simulatedSwitchCountInvalid' => ({required Object min, required Object max}) => '整数，${min} 到 ${max}',
			'settings.station.switchLayout' => '布局',
			'settings.station.switchLayoutDescription' => '您的电台插在开关的哪一侧。',
			'settings.station.switchLayoutRequired' => '请选择开关的接线方式',
			'settings.station.switchCommandRefused' => ({required Object command, required Object code}) => '开关拒绝了“${command}”（错误 ${code}）',
			'settings.station.switchBusyTransmitting' => '该端口正在发射——天线未切换',
			'settings.station.switchNoAntenna' => '无',
			'settings.station.switchLayoutSides' => ({required Object antennas, required Object radios}) => '${antennas} 副天线，${radios} 台电台',
			'settings.station.switchLayoutSidesOneRadio' => ({required Object antennas}) => '${antennas} 副天线，1 台电台',
			'settings.station.switchLayoutSidesOneAntenna' => ({required Object radios}) => '1 副天线，${radios} 台电台',
			'settings.station.switchCommonPort' => '公共端',
			'settings.station.dcnAddress' => '设备地址',
			'settings.station.dcnAddressDescription' => '模块 DIP 开关上设置的地址。同轴继电器模块出厂为 2。',
			'settings.station.dcnAddressRequired' => '必须是 1 到 99 之间的设备地址',
			'settings.station.switchPortLabel' => ({required Object port}) => '端口 ${port}',
			'settings.station.switchPortAutoHint' => '跟随波段数据',
			'settings.station.switchPortTransmittingHint' => '正在发射——现在无法更改',
			'settings.station.switchCurrentStateHeader' => '当前状态',
			'settings.station.switchCurrentStateDescription' => '每个电台端口当前接的是哪副天线。更改立即生效。',
			'settings.station.switchWiringHeader' => '接线',
			'settings.station.switchWiringDescription' => '按您熟悉的叫法为每个天线端口命名，并选择接在上面的是哪副天线。',
			'settings.station.switchPortNamePlaceholder' => '您给它起的名字',
			'settings.station.switchPortAntenna' => '天线',
			'settings.station.switchPortInhibitedHint' => '禁止发射',
			'settings.station.rotatorAxes' => '轴',
			'settings.station.rotatorAxesDescription' => '旋转器是只在方位角上转动，还是也在仰角上转动（G-5500 或类似型号）。',
			'settings.station.rotatorAxesAzimuth' => '仅方位角',
			'settings.station.rotatorAxesAzimuthElevation' => '方位角和仰角',
			'settings.station.rotatorAzimuthOffset' => '方位角偏移',
			'settings.station.rotatorAzimuthOffsetDescription' => '控制器的零点不是正北时，要加到其读数上的度数。转动会相应修正。',
			'settings.station.rotatorElevationOffset' => '仰角偏移',
			'settings.station.rotatorAzimuthMin' => '最小方位角',
			'settings.station.rotatorAzimuthMax' => '最大方位角',
			'settings.station.rotatorAzimuthMaxDescription' => '以控制器自身的度数计。有重叠区的旋转器可超过 360，此时会走较短的一边。',
			'settings.station.rotatorElevationMin' => '最小仰角',
			'settings.station.rotatorElevationMax' => '最大仰角',
			'settings.station.rotatorElevationMaxDescription' => '以控制器自身的度数计。可翻转的旋转器可超过 90。',
			'settings.station.rotatorDegreesInvalid' => ({required Object min, required Object max}) => '整数度数，${min} 到 ${max}',
			'settings.station.rotatorLimitsInvalid' => '下限必须低于上限',
			'settings.station.rotatorPollInterval' => '轮询间隔（ms）',
			'settings.station.rotatorPollIntervalDescription' => ({required Object fallback}) => '多久向旋转器查询一次指向。留空则为 ${fallback} ms。',
			'settings.station.rotatorAxesRequired' => '请选择旋转器转动的轴',
			'settings.station.rotatorRefused' => '控制器拒绝了命令。请检查它是否设为 GS-232 模式。',
			'settings.station.buddihexStuck' => '桅杆在到达上次发送的位置之前就停止了转动。请检查是否有东西阻挡，然后将它从当前位置转动超过 5° 以清除此提示。',
			'settings.station.buddihexCompassMissing' => '旋转器的控制器找不到其罗盘。请检查罗盘到控制器主板的接线。',
			'settings.station.buddihexCompassNotReady' => '旋转器的罗盘尚未就绪。如果此提示一直不消失，请将控制器关机再开机。',
			'settings.station.buddihexCompassCalibration' => '控制器启动时，旋转器的罗盘未通过校准检查。请将控制器关机再开机以重新检查。',
			'settings.station.buddihexFault' => '旋转器的控制器报告其罗盘故障。',
			'settings.station.buddihexTroubleshooting' => 'BuddiHex 旋转器的控制器通过 WiFi 在 UDP 端口 4210 上应答：\n\n- **在它自己的 WiFi 网络上**（即设置完成前它自己建立的网络，名称为 ESP- 加六个字母和数字），其地址为 192.168.4.1。请先让此设备加入该网络。\n- **在您的 WiFi 上**（在控制器网页中填入您的 WiFi 之后），请使用路由器分配给它的地址：路由器的设备列表中，控制器名为 ESP- 加同样的六个字母和数字。\n- **每次开机后都要校准其方向**：将天线指向正北，然后在控制器网页上按 Calibrate North。关机后它会忘记校准，在此之前报告的是罗盘的磁方位。\n- **在 Mac、iPhone 或 iPad 上**，Ham2K Power Logger 需要本地网络权限（设置 → 隐私与安全性 → 本地网络）。',
			'settings.station.rotctldRefused' => ({required Object code}) => 'rotctld 拒绝了该命令（Hamlib 错误 ${code}）。',
			'settings.station.rotctldReadFailed' => ({required Object code}) => 'rotctld 无法读取旋转器的指向（Hamlib 错误 ${code}）。',
			'settings.station.rotctldPastLimits' => ({required Object code}) => 'rotctld 以超出旋转器限位为由拒绝了该方位（Hamlib 错误 ${code}）。请检查启动 rotctld 时设置的限位。',
			'settings.station.rotctldTimedOut' => ({required Object code}) => 'rotctld 没有收到旋转器的应答（Hamlib 错误 ${code}）。请检查旋转器与运行 rotctld 的电脑之间的连接。',
			'settings.station.rotctldUnreadable' => '此端口上有程序应答，但不像 rotctld。请检查主机和端口。',
			'settings.station.rotctldTroubleshooting' => '这会连接到**您自行运行的 rotctld 守护进程**，而不是直接连接旋转器——由 Hamlib 的后端与控制器通信，它支持大多数控制器。\n\n- **守护进程必须已在运行**，例如 GS-232A 用 `rotctld -m 601 -r /dev/ttyUSB0`。用 `rotctl -l` 查找您控制器的型号编号。\n- **从另一台电脑连接时**，请在那台电脑的防火墙中放行 4533 端口。除非以 `-T` 启动，否则 rotctld 监听所有地址。\n- **端口**为 4533，除非您用 `-t` 启动了守护进程。\n- **PstRotator** 也能应答，需将其跟踪程序选为 **Gpredict** 并开启 Tracking。\n- 转动范围以 rotctld 强制执行的限位为准，限位由它自己报告——请在启动时用 `-C min_az=…,max_az=…` 设置。这里的偏移量适用于零点不是正北的控制器。',
			'settings.station.connectionRouted' => ({required Object port, required Object antenna}) => '${port}: ${antenna}',
			'settings.station.connectionDevices' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${count} 台设备', ), 
			'settings.station.gpsFix' => ({required Object grid, required Object satellites}) => '${grid} · ${satellites}',
			'settings.station.gpsSearching' => '正在搜索卫星',
			'settings.station.gpsSearchingWith' => ({required Object satellites}) => '正在搜索 · ${satellites}',
			'settings.station.gpsSatellites' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${count} 颗卫星', ), 
			'settings.station.everywareUser' => '用户名',
			'settings.station.everywareUserDescription' => '仅在服务器要求登录时填写。否则请留空。',
			'settings.station.everywarePassword' => '密码',
			'settings.station.everywareNeedsLogin' => '此服务器要求输入用户名和密码。',
			'settings.station.everywareLoginRefused' => '服务器拒绝了此用户名和密码。',
			'settings.station.everywareServerOffline' => '请先连接其 Everyware 服务器。',
			'settings.station.everywareRotorUnreachable' => '服务器无法访问此旋转器的控制器。',
			'settings.station.everywareDeviceGone' => '服务器上已没有此设备。',
			'settings.station.everywareNoDirectionOpen' => '所有方向都被另一个开关锁定。',
			'settings.station.everywarePositionLocked' => ({required Object position}) => '${position} 被另一个开关锁定。',
			'settings.station.everywareDevicesHeader' => '设备',
			'settings.station.everywareDevicesDescription' => '每个开启的设备都会成为独立的器材，出现在此列表和每个面板中。关闭则将其移除。',
			'settings.station.everywareDevicesDisconnected' => '连接后即可查看此服务器的旋转器和开关。',
			'settings.station.everywareDevicesLastSeen' => '未连接：以下是上次连接时服务器上的设备。',
			'settings.station.everywareKindRotor' => '旋转器',
			'settings.station.everywareKindSwitch' => '开关',
			'settings.station.everywareKindMap' => '定向开关',
			'settings.station.everywareKindBand' => '波段开关',
			'settings.station.everywareKindBank' => '通断开关组，尚不支持',
			'settings.station.everywareKindStack' => '堆叠，尚不支持',
			'settings.station.everywareFollowHeader' => '自动切换',
			'settings.station.everywareFollowRadio' => '跟随',
			'settings.station.everywareFollowRadioA' => '电台 A',
			'settings.station.everywareFollowRadioB' => '电台 B（SO2R）',
			'settings.station.everywareFollowBand' => '跟随电台的波段',
			'settings.station.everywareFollowBandDescription' => '每当主电台的频率变化时，选择覆盖该频率的档位。共享此台站的其他人也会看到它切换。',
			'settings.station.everywareFollowBearing' => '指向正在通联的台站',
			'settings.station.everywareFollowBearingDescription' => '每当呼号字段中的台站变化时，选择最接近该台站的方向。共享此台站的其他人也会看到它切换。',
			'settings.station.everywareTroubleshooting' => '此处连接的是 **GH Everyware 服务器**，即通过网络共享台站 Green Heron 旋转器和开关的程序。\n\n- **端口**为 17220，除非服务器设置在其他端口上。从台站网络外部连接时，路由器必须将该端口转发到服务器所在的电脑。\n- **用户和密码**仅在服务器开启了用户认证时填写。否则两项都留空。\n- **服务器可接受的客户端数量有限**，除非另行设置，否则为四个。满员时，请关闭另一个客户端后重新连接。\n- 连接后，在 **设备** 下勾选您需要的旋转器和开关。每一个都会成为独立的器材，出现在此列表和每个面板中。\n- **其他操作员可能共享此台站。** 在此转动旋转器或切换天线，会为所有人移动它。',
			'settings.station.pstRotatorTroubleshooting' => 'PstRotator 只有在为此设置好之后才会应答，否则不作任何回应：\n\n- 在 PstRotator 的 Setup 菜单中**开启 UDP Control**。\n- **端口要一致**：Communication → UDP Control Port，未更改时为 12000。PstRotator 会在下一个端口（12001）上应答，此设备上的该端口必须空闲。\n- **将 PstRotator 连接到其控制器。** 在此之前，它不会通过 UDP 作任何应答。\n- 在运行 PstRotator 的电脑上，以及负责监听应答的此设备上，**允许它通过防火墙**。\n- **在 Mac、iPhone 或 iPad 上**，Ham2K Power Logger 需要本地网络访问权限（设置 → 隐私与安全性 → 本地网络）。',
			'settings.station.rotatorCurrentStateHeader' => ({required Object position}) => '当前状态：${position}',
			'settings.station.rotatorDisconnected' => '已断开连接',
			'settings.station.rotatorAzimuthReading' => ({required Object degrees}) => '方位角 ${degrees}°',
			'settings.station.rotatorAzimuthReadingShort' => ({required Object degrees}) => '方位 ${degrees}°',
			'settings.station.rotatorElevationReading' => ({required Object degrees}) => '仰角 ${degrees}°',
			'settings.station.rotatorElevationReadingShort' => ({required Object degrees}) => '仰角 ${degrees}°',
			'settings.station.rotatorNoReading' => '正在等待控制器报告其位置…',
			'settings.station.rotatorNotResponding' => '无响应',
			'settings.station.rotatorHeldAtLimit' => ({required Object heading}) => '正在转向 ${heading}，至此旋转器限位允许的最远处',
			'settings.station.rotatorTargetAzimuth' => '转到方位角',
			'settings.station.rotatorTargetAzimuthShort' => '转到方位',
			'settings.station.rotatorTargetElevation' => '转到仰角',
			'settings.station.rotatorTargetElevationShort' => '转到仰角',
			'settings.station.rotatorAzimuthInvalid' => '必须在 0 到 360 之间',
			'settings.station.rotatorElevationInvalid' => '必须在 0 到 180 之间',
			'settings.station.rotatorTurn' => '转动',
			'settings.station.rotatorStop' => '停止',
			'settings.station.amplifierDisconnected' => '已断开连接',
			'settings.station.amplifierOperate' => '工作',
			'settings.station.amplifierStandby' => '待机',
			'settings.station.amplifierAntenna' => ({required Object port}) => '天线 ${port}',
			'settings.station.amplifierLevelLow' => '低',
			'settings.station.amplifierLevelMid' => '中',
			'settings.station.amplifierLevelHigh' => '高',
			'settings.station.amplifierOnAir' => ({required Object watts, required Object swr}) => '${watts} W，SWR ${swr}',
			'settings.station.amplifierTemperature' => ({required Object degrees}) => '${degrees}°',
			'settings.station.amplifierNoBand' => '无波段',
			'settings.station.amplifierAlarmLine' => ({required Object alarm}) => '告警：${alarm}',
			'settings.station.amplifierModelLine' => ({required Object model, required Object reading}) => '${model}: ${reading}',
			'settings.station.amplifierOff' => '已关机或无应答',
			'settings.station.amplifierWaiting' => '正在等待功放报告…',
			'settings.station.amplifierHeldOn' => '由此电脑保持开机。在此期间，功放自身的电源开关无法将其关闭：请使用“关机”。',
			'settings.station.amplifierKeyOperate' => '工作',
			'settings.station.amplifierKeyStandby' => '待机',
			'settings.station.amplifierKeyTune' => '调谐',
			'settings.station.amplifierKeyAntenna' => '天线',
			'settings.station.amplifierKeyInput' => '输入',
			'settings.station.amplifierKeyLevel' => '功率等级',
			'settings.station.amplifierKeyBandDown' => '波段下调',
			'settings.station.amplifierKeyBandUp' => '波段上调',
			'settings.station.amplifierPowerOn' => '开机',
			'settings.station.amplifierPowerOff' => '关机',
			'settings.station.amplifierPowerUnsupported' => '此连接无法开启功放。开机需要在电脑上使用功放自身端口的 DTR 线。',
			'settings.station.amplifierPowerFailed' => '端口未能更改其 DTR 线。',
			'settings.station.amplifierPowerDisconnected' => '未连接，因此没有向功放发送任何内容。',
			'settings.station.amplifierWarnings.amplifierAlarm' => '功放告警',
			'settings.station.amplifierWarnings.noAntenna' => '未选择天线',
			'settings.station.amplifierWarnings.antennaSwr' => '天线 SWR 过高',
			'settings.station.amplifierWarnings.noBand' => '无有效波段',
			'settings.station.amplifierWarnings.powerLimit' => '超出功率限制',
			'settings.station.amplifierWarnings.overheating' => '过热',
			'settings.station.amplifierWarnings.tunerUnavailable' => '天调不可用',
			'settings.station.amplifierWarnings.tuningWithoutPower' => '无功率调谐',
			'settings.station.amplifierWarnings.tunerBypassed' => '天调已旁路',
			'settings.station.amplifierWarnings.heldByRemote' => '被远程保持开机',
			'settings.station.amplifierWarnings.combinerOverheating' => '合成器过热',
			'settings.station.amplifierWarnings.combinerFault' => '合成器故障',
			'settings.station.amplifierWarnings.generic' => '警告',
			'settings.station.amplifierAlarms.swr' => 'SWR 超限',
			'settings.station.amplifierAlarms.protection' => '保护已触发',
			'settings.station.amplifierAlarms.overdrive' => '输入过激励',
			'settings.station.amplifierAlarms.overheating' => '过热',
			'settings.station.amplifierAlarms.combinerFault' => '合成器故障',
			'settings.station.amplifierAlarms.generic' => '已触发',
			'settings.station.configUnreadable' => '无法读取此电台保存的设置。请打开其设置并重新输入，或将其移除后重新添加。',
			'settings.station.serialUnavailableHere' => 'iPhone 和 iPad 上无法使用串口。请通过蓝牙或网络连接此电台。',
			'settings.station.transportUnavailableHere' => '此电台的连接方式在此设备上不可用。',
			'settings.station.autoConnectHeld' => '此应用上次连接此电台时停止了响应，因此这次没有自动连接。请按“连接”重试。',
			'settings.offlineData.title' => '离线数据',
			'settings.offlineData.noFiles' => '没有数据文件',
			'settings.offlineData.noFilesDescription' => '启用活动或查询扩展后，可在此下载其离线数据。',
			'settings.offlineData.refresh' => '刷新',
			'settings.offlineData.refreshing' => '正在刷新…',
			'settings.offlineData.updateAll' => '全部更新',
			'settings.offlineData.updatingAll' => '正在更新所有数据文件…',
			'settings.offlineData.neverDownloaded' => '从未下载',
			'settings.offlineData.updatedJustNow' => '刚刚更新',
			'settings.offlineData.updatedDaysAgo' => ({required Object days}) => '${days} 天前更新',
			'settings.offlineData.updatedDaysHoursAgo' => ({required Object days, required Object hours}) => '${days} 天 ${hours} 小时前更新',
			'settings.offlineData.updatedHoursAgo' => ({required Object hours}) => '${hours} 小时前更新',
			'settings.offlineData.updatedHoursMinutesAgo' => ({required Object hours, required Object minutes}) => '${hours} 小时 ${minutes} 分钟前更新',
			'settings.offlineData.updatedMinutesAgo' => ({required Object minutes}) => '${minutes} 分钟前更新',
			'settings.offlineData.lastDownloadRefused' => ({required Object imported, required Object existing}) => '上次下载只有 ${imported} / ${existing} 条记录，因此未被采用。刷新即可接受它。',
			'settings.offlineData.extensionsSection' => '扩展',
			'settings.profiles.notSet' => '未设置',
			'settings.profiles.personalInfo' => '个人信息',
			'settings.profiles.personalInfoNote' => '在提交需要时，这些信息可能会包含在生成的日志中',
			'settings.profiles.name' => '姓名',
			'settings.profiles.email' => '电子邮件',
			'settings.profiles.club' => '俱乐部',
			'settings.profiles.arrlSection' => 'ARRL 部门',
			'settings.profiles.racSection' => 'RAC 部门',
			'settings.profiles.section' => '部门',
			'settings.search.clear' => '清除',
			'settings.search.hint' => '搜索偏好设置',
			'settings.developer.developerModeDescription' => '启用开发者警告、调试日志和工具。',
			'settings.developer.experiments' => '实验',
			'settings.developer.showIdleMetrics' => '显示空闲指标',
			'settings.developer.showIdleMetricsDescription' => '在状态栏中显示扩展引擎在过去一秒内的空闲程度。点击可查看 10 秒和 60 秒的平均值。',
			'settings.developer.idleMetricsReadout' => ({required Object percent}) => '空闲 ${percent}%',
			'settings.developer.idleMetricsAverages' => '空闲平均：',
			'settings.developer.idleMetricsWindow' => ({required Object seconds, required Object percent}) => '${seconds}s ${percent}%',
			'settings.developer.experimentsEnabled' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '已启用 ${count} 个', ), 
			'settings.developer.patchTrack' => '代码推送通道',
			'settings.developer.patchTrackDescription' => '此设备跟随哪个空中代码推送通道。越激进的通道越早获得修复，但测试越少。代码推送在下次重启时生效。',
			'settings.developer.trackStable' => '稳定',
			'settings.developer.trackUnstable' => '不稳定',
			'settings.developer.trackBleeding' => '前沿',
			'settings.developer.checkingTrack' => ({required Object track}) => '正在“${track}”通道上检查代码推送…',
			'settings.developer.patchDownloaded' => '代码推送已下载——重启应用即可生效。',
			'settings.developer.noNewPatch' => ({required Object track}) => '“${track}”通道上没有新的代码推送。',
			'settings.developer.noPatchInstalled' => '未安装代码推送——正在运行发布的二进制文件。',
			'settings.developer.runningPatch' => ({required Object patch}) => '正在运行代码推送 #${patch}。',
			'settings.developer.deepLinks' => '深层链接',
			'settings.developer.registerUrlSchemes' => '注册 URL 协议',
			'settings.developer.registerUrlSchemesDescription' => '让 com.ham2k:// 链接打开此应用副本',
			'settings.developer.registerUrlSchemesDone' => '此副本现在会打开 com.ham2k:// 链接',
			'settings.developer.registerUrlSchemesFailed' => ({required Object error}) => '无法注册：${error}',
			'settings.developer.diagnostics' => '诊断',
			'settings.developer.importExport' => '导入 / 导出',
			'settings.developer.systemInformation' => '系统信息',
			'settings.developer.appVersion' => '应用版本',
			'settings.developer.dataFolder' => '数据文件夹',
			'settings.developer.worktree' => '工作树',
			'settings.developer.launchedAt' => '启动时间',
			'settings.developer.loading' => '（正在加载…）',
			'settings.developer.panelLoadFailed' => '无法加载此设置面板。',
			'settings.developer.extDevServer' => '扩展开发服务器',
			'settings.developer.extensionSettings' => '扩展设置',
			'settings.developer.extDevServerDescription' => '从您网络上的开发服务器加载扩展，并在您保存时重新加载。',
			'settings.developer.extDevServerAddress' => '服务器地址',
			'settings.developer.extDevServerHint' => '192.168.1.20:8787',
			'settings.developer.extDevServerConnect' => '连接',
			'settings.developer.extDevServerDisconnect' => '断开连接',
			'settings.developer.extDevServerConnecting' => '正在连接…',
			'settings.developer.extDevServerConnected' => ({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '正在提供 ${count} 个扩展：${keys}', ), 
			'settings.developer.extDevServerDisconnected' => '未连接',
			'settings.developer.extDevServerLastReload' => ({required Object key, required Object time}) => '上次重新加载：${key}，于 ${time}',
			'settings.developer.extDevServerBuildErrors' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${count} 个扩展构建失败', ), 
			'settings.developer.extDevServerRefused' => ({required Object reasons}) => '未从服务器加载：${reasons}',
			'settings.developer.extDevLink' => '此电脑上的开发工具',
			'settings.developer.extDevLinkListening' => ({required Object port}) => '在扩展文件夹中运行的 h2kext-dev 会向此处请求加载该扩展（端口 ${port}）。',
			'settings.developer.extDevLinkStarting' => '正在准备监听开发工具…',
			'settings.developer.extDevLinkUnavailable' => ({required Object ports}) => '开发工具无法连接此应用：端口 ${ports} 均已被占用。',
			'settings.developer.extDevLinkPortTaken' => ({required Object port}) => '开发工具无法连接此应用：端口 ${port} 已被占用。',
			'settings.developer.extDevLinkFailed' => ({required Object error}) => '开发工具无法连接此应用：${error}',
			'settings.developer.extDevLinkConnection' => ({required Object tool, required Object keys}) => '${tool}: ${keys}',
			'settings.developer.extDevLinkTitle' => ({required Object tool}) => '要运行来自 ${tool} 的扩展吗？',
			'settings.developer.extDevLinkBody' => ({required Object tool, required Object dir, required Object keys}) => '${tool} 请求从 ${dir} 加载 ${keys}，并在您保存时重新加载。',
			'settings.developer.extDevLinkWarning' => '它会一直运行到应用退出，拥有已安装扩展所能做的一切权限。仅当它是您自己启动的时才允许。',
			'settings.developer.extDevLinkAllow' => '允许',
			'settings.developer.extDevLinkDeny' => '不允许',
			'settings.developer.catalog' => '扩展目录',
			'settings.developer.catalogSearchTracks' => '目录搜索通道',
			'settings.developer.catalogSearchStable' => '仅稳定版',
			'settings.developer.catalogSearchUnstable' => '不稳定版及以上',
			'settings.developer.catalogSearchBleeding' => '前沿版及以上',
			'settings.about.notices' => '通知与消息',
			'settings.about.noticesDescription' => '公告和状态消息',
			'settings.about.releaseNotes' => '发布说明',
			'settings.about.copiedVersion' => '已将版本详情复制到剪贴板',
			'settings.about.credits' => '鸣谢',
			'settings.about.creditsDescription' => '打造此应用的人们',
			'settings.credits.title' => '鸣谢',
			'settings.credits.createdBy' => ({required Object callsign}) => '由${callsign}创建',
			'settings.credits.openSource' => ({required Object app}) => '${app} 是开源软件',
			'settings.credits.checkOutCode' => '在GitHub上查看代码并贡献！',
			'settings.credits.teamPoLo' => '团队PoLo',
			'settings.credits.creator' => '创造者 & 首席开发者',
			'settings.credits.developer' => '开发者',
			'settings.credits.leadSupport' => '首席支持及文档',
			'settings.credits.moreContributors' => '更多贡献者',
			'settings.credits.codeContributor' => ({required Object contributions}) => '代码贡献者：${contributions}',
			'settings.credits.documentation' => '文档',
			'settings.panels.settings' => '应用偏好设置',
			'settings.panels.settingsDescription' => '让应用按您想要的方式工作',
			'settings.panels.commonSettings' => '常用偏好设置',
			'settings.panels.syncDescription' => '备份日志并在设备间同步',
			'settings.panels.accountsDescription' => '服务凭证、离线数据等',
			'settings.panels.extensions' => '扩展与功能',
			'settings.panels.extensionsDescription' => '活动、竞赛、仪表盘面板及更多功能',
			'settings.panels.profilesDescription' => '操作员呼号和台站配置文件',
			'settings.panels.stationProfiles' => '台站配置文件',
			'settings.panels.developerSettings' => '开发者设置',
			'settings.panels.developerSettingsDescription' => '调试和开发工具',
			'settings.panels.about' => '关于',
			'settings.panels.aboutDescription' => '版本、鸣谢和法律信息',
			'settings.panels.unavailableTitle' => '部分设置不可用',
			'settings.panels.unavailableText' => '扩展运行时启动失败，因此缺少由扩展提供的设置。',
			'settings.panels.station' => '台站配置',
			'settings.panels.stationDescription' => 'CAT 控制及更多选项',
			'settings.panels.peers' => '其他设备',
			'settings.panels.peersDescription' => '连接附近的其他设备',
			'settings.showMoreSettings' => '显示更多设置',
			'settings.gridPrecision' => '网格精度',
			'settings.gridPrecisionOpts.six' => '6 位（FN31pr）',
			'settings.gridPrecisionOpts.eight' => '8 位（FN31pr55）',
			'settings.gridPrecisionDescription.six' => '当前使用 6 位网格',
			'settings.gridPrecisionDescription.eight' => '当前使用 8 位网格',
			'settings.systemLists.currentRadio' => '当前电台',
			'settings.systemLists.radioForPosition' => ({required Object position}) => '操作位 ${position} 的电台',
			'settings.systemLists.currentRadioPhrase' => '已配置的主电台',
			'settings.systemLists.radioForPositionPhrase' => ({required Object position}) => '为操作位 ${position} 选择的电台',
			'commands.enableSyncFirst' => '请先在设置中启用同步。',
			'commands.fullResyncStarted' => '已开始完全重新同步——本地数据已先行备份。',
			'commands.noDataFilesMatched' => ({required Object target}) => '没有与“${target}”匹配的数据文件。',
			'commands.reloadFailed' => ({required Object error}) => '重新加载失败：${error}',
			'commands.reloadingAll' => '正在重新加载所有数据文件…',
			'commands.reloadingTarget' => ({required Object target}) => '正在重新加载 ${target} 数据文件…',
			'commands.updatingAllDataFiles' => '正在检查所有数据文件的更新…',
			'commands.updatingDataFiles' => ({required Object names}) => '正在检查 ${names} 的更新…',
			'commands.updateDataFilesFailed' => ({required Object error}) => '更新失败：${error}',
			'commands.appUpdatesNotChecked' => '此构建不检查更新',
			'commands.appUpToDate' => '应用已是最新版本',
			'commands.appUpdateCheckFailed' => '无法检查应用更新',
			'commands.appUpdateNotOpened' => '有更新可用，但未能打开其商店页面',
			'commands.noCatalogExtensions' => '没有从目录安装的扩展',
			'commands.extensionCheckFailed' => '无法连接扩展目录',
			'commands.extensionCheckUnderWay' => '已在检查扩展目录——请稍后再试',
			'commands.extensionsUpToDate' => '扩展已是最新版本',
			'commands.extensionsReplaced' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${count} 个已安装的扩展已被替换——请查看相关通知', ), 
			'commands.extensionUpdatesFound' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '找到 ${count} 个扩展更新', ), 
			'commands.unknownExperiment' => ({required Object token}) => '未知实验“${token}”',
			'commands.experimentEnabled' => ({required Object name}) => '已启用 ${name}',
			'commands.experimentDisabled' => ({required Object name}) => '已禁用 ${name}',
			'commands.sentryTestSent' => '测试错误报告已发送到 Sentry',
			'commands.idleMetricsEnabled' => '已在状态栏中启用空闲指标',
			'commands.idleMetricsDisabled' => '已禁用空闲指标',
			'commands.sentryTestLocalOnly' => '此构建中已禁用 Sentry——测试错误仅在本地记录',
			'commands.noOperationOpen' => '该命令需要先打开一个操作',
			'commands.notInChasing' => '追逐在任何操作之外记录，因此该命令没有可更改的内容',
			'commands.operatorNotInChasing' => '追逐在任何操作之外记录：请在追逐台站中设置操作员',
			'commands.unknownSegmentKind' => ({required Object kind}) => '不知道如何标记“${kind}”',
			'commands.goUnavailable' => ({required Object place}) => '此应用中未开启 ${place}',
			'commands.goUnknown' => ({required Object to}) => '不知道如何转到“${to}”',
			'commands.goBlocked' => '请先关闭打开的对话框',
			'commands.operationAlreadyStarted' => '此操作已有开始标记',
			'commands.couldNotOpenLocation' => '已添加休息，但无法打开位置屏幕',
			'commands.noTestOperations' => '没有可清除的测试操作',
			'commands.purgeTestsUnavailable' => 'PURGETESTS 需要显示确认对话框，但此处无法显示',
			'commands.syncAllUnavailable' => 'SYNCALL 需要显示确认对话框，但此处无法显示',
			'commands.testOperationsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '已清除 ${count} 个测试操作', ), 
			'commands.purgeTestsSomeFailed' => ({required Object purged, required Object total}) => '已清除 ${purged} / ${total} 个测试操作——其余失败；请再次运行 PURGETESTS',
			'commands.testContactsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '已清除 ${count} 个不属于任何操作的测试通联', ), 
			'commands.purgeTestsContactsFailed' => '已清除测试操作，但不属于任何操作的测试通联清除失败；请再次运行 PURGETESTS',
			'commands.purgeTestsNothingToDo' => '未清除任何内容',
			'commands.receivedPurgesSomeFailed' => ({required Object removed, required Object total}) => '已移除 ${removed} / ${total} 个测试操作——其余失败；请再次点击“查看”',
			'commands.receivedPurgesFailed' => '无法移除这些测试操作——请再次点击“查看”',
			'commands.receivedPurgesPending' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${count} 个测试操作已在另一台设备上移除', ), 
			'commands.receivedPurgesReview' => '查看',
			'commands.settingOn' => '已开启',
			_ => null,
		} ?? switch (path) {
			'commands.settingOff' => '已关闭',
			'commands.settingEmpty' => '（空）',
			'commands.settingSecretSet' => '（已设置）',
			'commands.settingSecretUnset' => '（未设置）',
			'commands.settingSelectedCount' => ({required Object count}) => '已选择 ${count} 个',
			'commands.settingExpectsOnOff' => 'on 或 off',
			'commands.settingExpectsOneOf' => ({required Object choices}) => '以下之一：${choices}',
			'commands.settingExpectsNumber' => '一个数字',
			'commands.settingVanished' => ({required Object label}) => '“${label}”已不再可用',
			'commands.noCwKeyer' => '没有已连接的电台能键控 CW',
			'commands.noKeyer' => '没有已连接的电台能键控 CW 或播放语音存储',
			'commands.keyerNeedsOperation' => '请打开一个操作以使用 CW 键控器',
			'commands.esmExperimentOff' => '“Enter 发送消息”已关闭——使用 EXP ESM 开启',
			'commands.cwSending' => ({required Object text}) => '正在发送 CW：${text}',
			'commands.cwMessageError' => ({required Object n, required Object error}) => 'CW 消息 F${n}：${error}',
			'commands.cwMessageNotRendered' => ({required Object n}) => 'CW 消息 F${n} 未发送：扩展尚未就绪',
			'commands.voiceMessageError' => ({required Object n, required Object error}) => '语音消息 M${n}：${error}',
			'commands.voiceMessageNotRendered' => '扩展尚未就绪',
			'commands.so2rRadioCannotKey' => ({required Object radio}) => '未发送：电台 ${radio} 无法键控该内容',
			'commands.opStyleUnknown' => ({required Object opStyle}) => '不是有效的通联方式：${opStyle}',
			'commands.opStyleTrackingOff' => 'Run/S&P 跟踪已关闭——请在 设置 › 日志 中开启',
			'commands.opStyleNeedsOperation' => '请打开一个操作以设置 Run 或 S&P',
			'commands.so2rNoRadioB' => '未发送：请先在台站配置中选择电台 B，才能从此消息组键控',
			'commands.swapExperimentOff' => 'SO2R 已关闭——使用 EXP SO2R 开启',
			'commands.swapNeedsOperation' => '请打开一个操作以交换电台',
			'commands.swapNoRadioB' => '未交换：请在台站配置中选择电台 B',
			'commands.swapEditing' => '未交换：请先完成通联的编辑',
			'commands.swapOnAir' => ({required Object radio}) => '未交换：电台 ${radio} 正在发射',
			'commands.swapKeyerBusy' => ({required Object radio}) => '未交换：电台 ${radio} 有正在发送或等待发送的消息',
			'commands.swapLocked' => '未交换：此操作目前无法接受更改',
			'commands.swapDone' => '电台 A 和 B 已交换',
			'commands.swapNotConnected' => ({required Object radio}) => '已交换，但电台 ${radio} 未连接，没有移动',
			'commands.swapNoneConnected' => '已交换，但两台电台都未连接，因此都没有移动',
			'commands.swapSplitDone' => 'A 和 B 已交换',
			'commands.swapSplitOnAir' => '未交换：电台正在发射',
			'commands.swapNothing' => '无可交换：异频已关闭',
			'commands.settingNotStored' => ({required Object label}) => '“${label}”不接受该值',
			'commandDialog.hint' => '搜索呼号或输入命令',
			'commandDialog.noResults' => ({required Object text}) => '没有与“${text}”匹配的内容',
			'commandDialog.sectionCommands' => '命令',
			'commandDialog.sectionGoTo' => '转到',
			'commandDialog.sectionOperations' => '操作',
			'commandDialog.goHome' => '主页',
			'commandDialog.goSettings' => '设置',
			'commandDialog.goNewOperation' => '新操作',
			'commandDialog.sectionSuggestions' => '试试',
			'commandDialog.lookingUp' => '正在查询呼号…',
			'commandDialog.blockedByPane' => '面板或对话框打开时无法使用命令',
			'sets.newFolder' => '新建文件夹',
			'sets.deleteFolder' => '删除文件夹',
			'sets.deleteFolderConfirm' => ({required Object name}) => '删除文件夹 ${name}？其中的内容将上移一级。',
			'sets.rename' => '重命名',
			'sets.duplicate' => '复制',
			'sets.duplicateName' => ({required Object name}) => '${name} 副本',
			'sets.duplicateFailed' => ({required Object name, required Object error}) => '无法复制 ${name}：${error}',
			'sets.moveTo' => '移动到…',
			'sets.moveTitle' => ({required Object name}) => '将 ${name} 移动到',
			'sets.topLevel' => '顶层',
			'sets.export' => '导出…',
			'sets.import' => '导入…',
			'sets.delete' => '删除…',
			'sets.deleteSet' => '删除方案',
			'sets.deleteConfirm' => ({required Object name}) => '删除 ${name}？无法撤销。',
			'sets.deleteFailed' => ({required Object name, required Object error}) => '无法删除 ${name}：${error}',
			'sets.inUse' => '使用中',
			'sets.actions' => ({required Object name}) => '${name} 的动作',
			'sets.empty' => '空文件夹',
			'sets.exported' => ({required Object location}) => '已保存到 ${location}',
			'sets.exportedNamed' => ({required Object names}) => '已保存 ${names}',
			'sets.exportFailed' => ({required Object error}) => '无法导出：${error}',
			'sets.importPickerFailed' => ({required Object error}) => '无法打开文件：${error}',
			'sets.importFailed' => ({required Object filename, required Object error}) => '无法导入 ${filename}：${error}',
			'sets.imported' => ({required Object name}) => '已导入 ${name}',
			'sets.importUnreadable' => ({required Object filename, required Object problem}) => '${filename} 不是此应用能读取的方案：${problem}',
			'sets.problemUnreadable' => '它不是方案文件',
			'sets.problemWrongKind' => '其中是另一种类型的方案',
			'sets.problemNewerVersion' => '由较新版本的应用写入',
			'sets.problemMalformed' => '其中部分内容已损坏',
			'sets.extensionsFolder' => '扩展',
			'sets.offeredLocked' => ({required Object name, required Object extension, required Object manage}) => '${name} 来自 ${extension} 扩展。\n如需更改，请在 ${manage} 中复制它并使用副本。',
			'sets.importedWithProblems' => ({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '已导入 ${name}，有 ${n} 个问题', ), 
			'sets.problems' => '问题…',
			'sets.problemsTitle' => ({required Object name}) => '${name} 中的问题',
			'sets.problemCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${n} 个问题', ), 
			'themes.label' => '颜色主题',
			'themes.title' => '主题',
			'themes.manage' => '管理主题…',
			'themes.builtIn' => 'Ham2K',
			'themes.starterName' => '我的主题',
			'themes.fileLabel' => 'Ham2K 主题',
			'themes.fileStem' => '主题',
			'themes.missing' => '此主题不在此设备上',
			'themes.modeFixed.light' => '此主题始终使用浅色模式',
			'themes.modeFixed.dark' => '此主题始终使用深色模式',
			'themes.replaceTitle' => '替换主题',
			'themes.replaceText' => ({required Object name}) => '您已有 ${name}。要用此文件替换它，还是两者都保留？',
			'themes.replace' => '替换',
			'themes.keepBoth' => '两者都保留',
			'themes.allLayouts' => '所有布局的颜色主题',
			'themes.overrideOption' => '覆盖…',
			'themes.overrideEdit' => '编辑覆盖…',
			'themes.overrideTitle' => ({required Object name}) => '${name} 主题覆盖',
			'themes.overrideColors' => '颜色',
			'themes.overrideColorsHelp' => '像主题文件那样设置并调整颜色，覆盖上方所选的主题和模式。',
			'themes.overrideUnreadable' => '无法从此文本中读取覆盖设置。',
			'keyboardShortcuts.title' => '键盘快捷键',
			'keyboardShortcuts.description' => '自定义按键映射',
			'keyboardShortcuts.search' => '搜索命令和按键',
			'keyboardShortcuts.sets.label' => '快捷键方案',
			'keyboardShortcuts.sets.title' => '键盘快捷键方案',
			'keyboardShortcuts.sets.manage' => '管理快捷键方案…',
			'keyboardShortcuts.sets.appDefaults' => '应用默认',
			'keyboardShortcuts.sets.carriedName' => '我的快捷键',
			'keyboardShortcuts.sets.appDefaultsLocked' => '“应用默认”是应用自带的按键。如需更改，请在“管理快捷键方案…”中复制“应用默认”并使用副本。',
			'keyboardShortcuts.sets.fileLabel' => 'Ham2K 键盘快捷键',
			'keyboardShortcuts.sets.fileStem' => '键盘快捷键',
			'keyboardShortcuts.resetAll' => '全部重置',
			'keyboardShortcuts.resetAllTitle' => '重置所有快捷键？',
			'keyboardShortcuts.resetAllBody' => '每个命令都恢复为默认按键，绑定到键入命令的按键会被移除。',
			'keyboardShortcuts.resetAllKeepsMidi' => '命令会保留绑定到它们的 MIDI 控件。',
			'keyboardShortcuts.reset' => '重置',
			'keyboardShortcuts.noKey' => '无按键',
			'keyboardShortcuts.changed' => '已更改',
			'keyboardShortcuts.conflict' => ({required Object keys, required Object commands}) => '${keys} 也绑定到了 ${commands}',
			'keyboardShortcuts.groupApp' => '应用',
			'keyboardShortcuts.groupKeying' => '键控',
			'keyboardShortcuts.groupStation' => '台站',
			'keyboardShortcuts.groupLogging' => '日志',
			'keyboardShortcuts.groupCommands' => '命令',
			'keyboardShortcuts.groupFixed' => '固定按键',
			'keyboardShortcuts.contextApp' => '任何位置',
			'keyboardShortcuts.contextLogView' => '操作、追逐和日志视图',
			'keyboardShortcuts.contextOperation' => '操作视图，键控 CAT 电台时',
			'keyboardShortcuts.contextLogging' => '在日志面板中',
			'keyboardShortcuts.contextStation' => '操作和追逐视图',
			'keyboardShortcuts.addCommand' => '添加命令…',
			'keyboardShortcuts.unknownCommand' => ({required Object command}) => '未知命令：${command}',
			'keyboardShortcuts.command.commandDialog' => '打开命令对话框',
			'keyboardShortcuts.command.toggleTheme' => '在浅色和深色之间切换',
			'keyboardShortcuts.command.toggleLanguage' => '在英语和西班牙语之间切换',
			'keyboardShortcuts.command.fontScaleUp' => '放大文字',
			'keyboardShortcuts.command.fontScaleDown' => '缩小文字',
			'keyboardShortcuts.command.fontScaleReset' => '正常文字大小',
			'keyboardShortcuts.command.densityLooser' => '更宽松的布局',
			'keyboardShortcuts.command.densityDenser' => '更紧凑的布局',
			'keyboardShortcuts.command.densityAuto' => '自动布局密度',
			'keyboardShortcuts.command.find' => '在日志中查找',
			'keyboardShortcuts.command.keyerMessage' => ({required Object n}) => '发送消息 ${n}',
			'keyboardShortcuts.command.keyboardMode' => '开启或关闭键盘模式',
			'keyboardShortcuts.command.stopKeying' => '停止发送',
			'keyboardShortcuts.command.toggleStyle' => '在 Run 和 S&P 之间切换',
			'keyboardShortcuts.command.ptt' => '按键通话（PTT）',
			'keyboardShortcuts.command.so2rStereo' => 'SO2R：收听两台电台，或仅收听焦点所在的电台',
			'keyboardShortcuts.command.wipe' => '清空正在记录的通联',
			'keyboardShortcuts.command.nextSuggestion' => '下一个建议呼号',
			'keyboardShortcuts.command.previousSuggestion' => '上一个建议呼号',
			'keyboardShortcuts.command.vfoFineUp' => 'VFO 向上一个细步进',
			'keyboardShortcuts.command.vfoFineDown' => 'VFO 向下一个细步进',
			'keyboardShortcuts.command.vfoCoarseUp' => 'VFO 向上一个粗步进',
			'keyboardShortcuts.command.vfoCoarseDown' => 'VFO 向下一个粗步进',
			'keyboardShortcuts.command.spotsNext' => '波段内往上的下一个 Spot',
			'keyboardShortcuts.command.spotsPrevious' => '波段内往下的下一个 Spot',
			'keyboardShortcuts.command.spotsNextMult' => '波段内往上的下一个新倍数',
			'keyboardShortcuts.command.spotsPreviousMult' => '波段内往下的下一个新倍数',
			'keyboardShortcuts.fixed.callsign' => '输入呼号',
			'keyboardShortcuts.fixed.escape' => '停止发送、后退一步或关闭',
			'keyboardShortcuts.fixed.enter' => '记录通联',
			'keyboardShortcuts.fixed.space' => '下一个字段',
			'keyboardShortcuts.fixed.tab' => '下一个或上一个字段',
			'keyboardShortcuts.fixed.arrows' => '在字段、控制和日志之间移动',
			'keyboardShortcuts.fixed.walk' => '在日志中翻页，或跳到首尾',
			'keyboardShortcuts.fixed.undo' => '撤销清空或删除',
			'keyboardShortcuts.editor.addShortcut' => '添加快捷键',
			'keyboardShortcuts.editor.listening' => '请按下快捷键的按键…',
			'keyboardShortcuts.editor.listeningHint' => '按 Esc 停止监听',
			'keyboardShortcuts.editor.addMidi' => '添加 MIDI 控件',
			'keyboardShortcuts.editor.listeningMidi' => '请按下 MIDI 控制器上的按钮…',
			'keyboardShortcuts.editor.midiNoController' => '未连接 MIDI 控制器。请在台站配置中添加。',
			'keyboardShortcuts.editor.midiMappedInController' => ({required Object controller}) => '该控件已在 ${controller} 自身的设置中映射，其优先级高于快捷键。',
			'keyboardShortcuts.editor.midiAlready' => '该控件已在此处。',
			'keyboardShortcuts.editor.midiMoves' => ({required Object command}) => '它原本触发 ${command}；保存后将移到此处。',
			'keyboardShortcuts.editor.midiCap' => ({required Object control}) => 'MIDI ${control}',
			'keyboardShortcuts.editor.add' => '添加',
			'keyboardShortcuts.editor.refusedFixed' => ({required Object keys}) => '${keys} 属于日志字段或对话框，无法更改。',
			'keyboardShortcuts.editor.refusedCallsign' => ({required Object keys}) => '${keys} 用于输入呼号。请同时按住 Cmd、Ctrl 或 Alt。',
			'keyboardShortcuts.editor.reserved' => ({required Object keys}) => '系统可能会在应用收到 ${keys} 之前将其截获。',
			'keyboardShortcuts.editor.callField' => ({required Object keys}) => '${keys} 也会在呼号字段中输入，用于时间命令和波段标签。绑定后，快捷键在那里优先。',
			'keyboardShortcuts.editor.already' => ({required Object keys}) => '${keys} 已是此命令的按键之一。',
			'keyboardShortcuts.editor.takeIt' => ({required Object command, required Object keys}) => '从“${command}”取走 ${keys}',
			'keyboardShortcuts.editor.resetDefault' => '重置为默认',
			'keyboardShortcuts.editor.remove' => '移除',
			'keyboardShortcuts.editor.commandLabel' => '命令',
			'keyboardShortcuts.editor.commandHint' => '输入任何有效命令，或用“;”分隔多个命令',
			'keyboardShortcuts.editor.removeCommand' => '移除命令',
			'keyboardShortcuts.editor.commandUnknown' => ({required Object text}) => '没有名为“${text}”的命令',
			'keyboardShortcuts.editor.noShortcuts' => '尚无按键',
			'keyboardShortcuts.file.importTitle' => '导入快捷键',
			'keyboardShortcuts.file.writtenOn' => ({required Object platform}) => '此文件创建于 ${platform}。',
			'keyboardShortcuts.file.writtenOnUnknown' => '此文件未说明是在哪种键盘上创建的。',
			'keyboardShortcuts.file.translate' => '这些按键在此键盘上应各自对应哪个键？',
			'keyboardShortcuts.file.leaveOut' => '不导入这些快捷键',
			'keyboardShortcuts.file.unknown' => ({required Object commands}) => '此版本无法识别，因此已略过：${commands}',
			'keyboardShortcuts.file.unreadableChords' => ({required Object chords}) => '不是快捷键，因此已略过：${chords}',
			'keyboardShortcuts.file.refusedChords' => ({required Object chords}) => '应用自身保留的按键，因此已略过：${chords}',
			'keyboardShortcuts.file.conflicts' => ({required Object keys}) => '导入后绑定到多个命令：${keys}',
			'keyboardShortcuts.file.importAction' => '导入',
			'keyboardShortcuts.modifier.cmd' => '⌘ Command',
			'keyboardShortcuts.modifier.ctrl' => 'Ctrl',
			'keyboardShortcuts.modifier.meta' => 'Windows / Super',
			'keyboardShortcuts.platform.macos' => 'macOS',
			'keyboardShortcuts.platform.ios' => 'iPadOS',
			'keyboardShortcuts.platform.windows' => 'Windows',
			'keyboardShortcuts.platform.linux' => 'Linux',
			'keyboardShortcuts.platform.android' => 'Android',
			'expiredBuild.title' => '此构建已过期',
			'expiredBuild.body' => '请访问 ham2k.com 获取较新版本。',
			'expiredBuild.visit' => '访问 ham2k.com',
			'expiredBuild.dismiss' => '仍然继续',
			'staleness.codePushFloorTitle' => '有一项重要更新待应用',
			'staleness.codePushFloorBody' => '此版本包含一项您尚未获得的修复。',
			'staleness.restartToApply' => '重启应用即可生效。',
			'staleness.quitAndReopen' => '退出应用并重新打开即可生效。',
			'staleness.reopenToApply' => '关闭应用并重新打开即可生效。',
			'staleness.ignoreForNow' => '暂时忽略',
			'spotting.noQsoYet' => '尚未记录可 Spot 的 QSO。',
			'spotting.setFrequencyFirst' => '请先设置频率。',
			'spotting.nothingToSpot' => '没有可 Spot 的内容——此处没有扩展提供 Spot 功能。',
			'spotting.noSuchSource' => ({required Object source, required Object sources}) => '没有与“${source}”匹配的 Spot 来源——已安装：${sources}。',
			'spotting.sourceNotOffered' => ({required Object source, required Object sources}) => '“${source}”在此处不提供 Spot——可用：${sources}。',
			'spotting.selfSpotTo' => ({required Object sources}) => '向 ${sources} 发布自我 Spot？',
			'spotting.selfSpotToWithComment' => ({required Object sources, required Object comment}) => '向 ${sources} 发布自我 Spot，附带“${comment}”？',
			'spotting.selfSpottingTo' => ({required Object sources}) => '正在向 ${sources} 发布自我 Spot…',
			'spotting.selfSpottingToComment' => ({required Object sources, required Object comment}) => '正在向 ${sources} 发布自我 Spot：${comment}',
			'spotting.spotLastTo' => ({required Object sources}) => '向 ${sources} Spot 最后记录的 QSO？',
			'spotting.spotLastToWithComment' => ({required Object sources, required Object comment}) => '向 ${sources} Spot 最后记录的 QSO，附带“${comment}”？',
			'spotting.spottingLastTo' => ({required Object sources}) => '正在向 ${sources} Spot 最后一个 QSO…',
			'spotting.spottingLastToComment' => ({required Object sources, required Object comment}) => '正在向 ${sources} Spot 最后一个 QSO：${comment}',
			'spotting.spotCallTo' => ({required Object sources, required Object call}) => '向 ${sources} Spot ${call}？',
			'spotting.spotCallToWithComment' => ({required Object sources, required Object call, required Object comment}) => '向 ${sources} Spot ${call}，附带“${comment}”？',
			'spotting.spottingCallTo' => ({required Object sources, required Object call}) => '正在向 ${sources} Spot ${call}…',
			'spotting.spottingCallToComment' => ({required Object sources, required Object call, required Object comment}) => '正在向 ${sources} Spot ${call}：${comment}',
			'spotting.incompleteCall' => '无法 Spot 不完整的呼号——请先输完呼号。',
			'spotting.notACall' => ({required Object call}) => '无法 Spot ${call}——它不是呼号。',
			'spotting.needsLiveTime' => '只有使用实时时间时才能发布 Spot。',
			'spotting.spotFailed' => ({required Object source, required Object message}) => '${source} 失败：${message}',
			'spotting.unknownError' => '未知错误',
			'spotting.notSent' => 'Spot 未发送。',
			'spotting.allSkipped' => 'Spot 未发送：所有 Spot 来源都跳过了它。',
			'spotting.notRefreshedOffline' => '没有网络连接——Spot 未刷新',
			'spotting.noDestination' => 'Spot 未发送：没有可接收它的目标——请查看 Spot 设置中的“目标”。',
			'spotting.noAutoDestination' => '没有接收自动重新 Spot 的目标——请查看 Spot 设置中的“目标”。',
			'dataFiles.downloading' => '正在下载…',
			'dataFiles.upToDate' => '已是最新',
			'dataFiles.downloadFailedTitle' => ({required Object name}) => '无法下载 ${name}',
			'dataFiles.downloadFailedWebHint' => '这可能是网络问题，也可能是此链接的主机不支持从网页浏览器直接下载。请尝试桌面或移动应用，或换一个托管位置。',
			'dataFiles.downloadTimedOut' => '服务器响应时间过长。请稍后重试。',
			'dataFiles.downloadServerError' => ({required Object host, required Object status}) => '${host} 返回了错误（HTTP ${status}）。请稍后重试。',
			'dataFiles.downloadNotAvailable' => ({required Object host, required Object status}) => '${host} 无法提供此文件（HTTP ${status}）。请检查其地址是否仍然正确。',
			'dataFiles.downloadRefused' => ({required Object host}) => '${host} 不是此扩展可以下载的地址。',
			'dataFiles.downloadNotADatabase' => ({required Object host}) => '${host} 返回的不是该文件——通常是 Wi-Fi 网络的登录页面。请在联网后重试。',
			'dataFiles.n1mmHistoryNoMatch' => ({required Object stem}) => 'N1MM 没有 ${stem} 的呼号历史文件。',
			'dataFiles.n1mmHistoryUnavailable' => ({required Object stem}) => '从 N1MM 下载 ${stem} 的呼号历史失败。请稍后重试。',
			'dataFiles.processingFailedTitle' => ({required Object name}) => '无法处理 ${name}',
			'dataFiles.importTooSmall' => ({required Object existing, required Object imported}) => '下载的数据只有此设备上 ${existing} 条记录中的 ${imported} 条，因此保留了下载中缺少的记录。在 设置 › 离线数据 中刷新即可强制接受。',
			'dataFiles.importedRecords' => ({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '已为 ${label} 导入 ${count} 条记录。', ), 
			'dataFiles.importedData' => ({required Object label}) => '已为 ${label} 导入数据。',
			'dataFiles.cleanedUpTitle' => '已清理扩展数据',
			'dataFiles.removedData' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '已移除已卸载扩展的 ${count} 个数据文件的数据。', ), 
			'dataFiles.recordsProgress' => ({required Object end, required Object total}) => '${end} / ${total} 条记录',
			'dataFiles.recordsSoFar' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${count} 条记录', ), 
			'dataFiles.definitionUnavailable' => '文件来源未提供定义——其扩展可能正在重启或配置有误。请稍后重试。',
			'updates.updateAvailable' => '有更新可用',
			'updates.newVersionAvailable' => ({required Object version}) => '有新版本（${version}）可用。',
			'updates.getIt' => '获取',
			'updates.ok' => '确定',
			'updates.updateReady' => '更新已就绪',
			'updates.restartToApply' => '更新已下载。重启即可生效。',
			'updates.appliesNextLaunch' => '更新已下载。将在下次打开应用时生效。',
			'updates.restartNow' => '立即重启',
			'updates.reloadToUpdate' => '此页面有较新版本可用。重新加载即可获取。',
			'updates.reloadNow' => '立即重新加载',
			'updates.checkForUpdates' => '检查更新',
			'updates.checkingForUpdates' => '正在检查更新…',
			'updates.upToDate' => '已是最新',
			'updates.checkFailed' => '无法检查更新',
			'updates.automaticChecks' => '自动检查',
			'updates.automaticChecksDescription' => '从下次启动应用起，在后台查找新版本',
			'extensionService.runtimeNotReady' => '扩展运行时尚未就绪。',
			'extensionService.testFailed' => ({required Object error}) => '测试失败：${error}',
			'extensionService.connectedAs' => ({required Object identity}) => '已连接为 ${identity}',
			'extensionService.invalidFieldConfiguration' => '字段配置无效',
			'extensionService.invalidValue' => '无效值',
			'extensionService.validationError' => ({required Object error}) => '验证错误：${error}',
			'extensionService.actionFailed' => ({required Object error}) => '动作失败：${error}',
			'extensionService.commandFailed' => '命令运行失败',
			'extensionService.commandMayNotChangeSettings' => ({required Object name}) => '${name} 无法更改设置：它在安装时没有申请此权限',
			'extensionService.commandMayNotControlRadio' => ({required Object name}) => '${name} 无法控制电台：它在安装时没有申请此权限',
			'extensionService.commandDeveloperOnly' => ({required Object name}) => '${name} 无法运行该命令：这是应用自身的开发者命令',
			'extensionService.changedSetting' => ({required Object name, required Object setting, required Object value}) => '${name} 已将 ${setting} 设为 ${value}',
			'extensionService.switchedLayout' => ({required Object name, required Object layout}) => '${name} 已切换到 ${layout} 布局',
			'extensionService.addedLayout' => ({required Object name, required Object layout}) => '${name} 已添加 ${layout} 布局',
			'extensionService.changedLayout' => ({required Object name, required Object layout}) => '${name} 已更改 ${layout} 布局',
			'extensionService.removedLayout' => ({required Object name, required Object layout}) => '${name} 已移除 ${layout} 布局',
			'extensionService.changedTheme' => ({required Object name}) => '${name} 已更改颜色',
			'extensionService.restoredTheme' => ({required Object name}) => '${name} 已恢复您的颜色',
			'extensionService.settingChangeFailed' => ({required Object name}) => '${name} 无法更改设置',
			'extensionService.layoutChangeFailed' => ({required Object name}) => '${name} 无法更改布局',
			'extensionService.themeChangeFailed' => ({required Object name}) => '${name} 无法更改颜色',
			'extensionService.commandDescribeBy' => ({required Object describe, required Object extension}) => '${describe} · ${extension}',
			'extensionService.reportUnavailable' => '目前无法发送报告',
			'extensionService.stashUnavailable' => '目前无法访问 Ham2K File Stash',
			'extensionService.activitySearchSourcesFailed' => ({required Object names}) => '${names} 没有响应活动搜索，因此可能缺少部分结果。',
			'extensionService.activitySearchSomeSourcesFailed' => '部分活动扩展没有响应搜索，因此可能缺少部分结果。',
			'extensionService.timersSuspendedBudget' => ({required Object name}) => '${name} 在计时器中花费了太多时间。在扩展重启之前，其计时器已停止。',
			'extensionService.timersSuspendedFailures' => ({required Object name}) => '${name} 的计时器反复失败。在扩展重启之前，其计时器已停止。',
			'extensionService.timersSuspendedInterrupted' => ({required Object name}) => '${name} 卡在了一个计时器中。在扩展重启之前，其计时器已停止。',
			'gpsFollower.noPermissionTitle' => '实时 GPS 定位已暂停',
			'gpsFollower.noPermission' => '无法确定此设备的位置。请允许位置访问权限，以保持操作位置实时更新。',
			'operationLocationScreen.title' => '操作位置',
			'operationLocationScreen.selectedLocation' => '所选位置',
			'operationLocationScreen.gridSquare' => '梅登海德网格位置指示器',
			'operationLocationScreen.gridInvalid' => '需要 4、6、8 或 10 个字符，例如 FN31pr',
			'operationLocationScreen.suggestedLocations' => '建议位置',
			'operationLocationScreen.deviceGps' => '设备 GPS',
			'operationLocationScreen.peerGps' => ({required Object device}) => '来自 ${device} 的 GPS',
			'operationLocationScreen.receiverGps' => ({required Object receiver}) => '来自 ${receiver} 的 GPS',
			'operationLocationScreen.liveGps' => '实时 GPS 位置',
			'operationLocationScreen.liveGpsNow' => ({required Object grid}) => '当前为 ${grid}——每 5 分钟更新一次',
			'operationLocationScreen.locating' => '正在定位…',
			'operationLocationScreen.gpsUnavailable' => '位置不可用',
			'operationLocationScreen.permissionDenied' => '位置权限被拒绝',
			'operationLocationScreen.permissionBlocked' => '位置权限被阻止',
			'operationLocationScreen.moreDetails' => '更多详情',
			'operationLocationScreen.stateOrProvince' => '州或省（可选）',
			'operationLocationScreen.controlsUnavailableTitle' => '活动控制不可用',
			'operationLocationScreen.controlsUnavailableReason' => '这些参考仍可使用；只是无法访问其活动。',
			'operationLocationScreen.controlsUnavailableRetry' => '重试',
			'operationLocationScreen.county' => '县（可选）',
			'versionLabel.version' => ({required Object version}) => '版本 ${version}',
			'versionLabel.patch' => ({required Object patch}) => '补丁 ${patch}',
			'versionLabel.build' => ({required Object build}) => '构建 ${build}',
			'notices.emptyHistory' => '尚无通知',
			'notices.webStorageInMemory' => '此浏览器无法提供持久存储——日志仅保存在内存中，关闭此标签页时将会丢失。请使用最新版的 Chrome、Firefox、Safari 或 Edge。',
			'notices.webStorageUnreliable' => '此浏览器正在使用后备存储，在多个标签页下并不安全——请只保持一个标签页打开，并保持同步开启。',
			'notices.logFromNewerBuildTitle' => '此日志需要较新的版本',
			'notices.logFromNewerBuild' => ({required Object storage, required Object understood, required Object location}) => '您的日志由此应用的较新版本写入（存储版本 ${storage}；此版本只能识别 ${understood}），因此无法打开，新的通联也不会被保存。请重新安装较新的版本——或者，如果您确实想运行此构建，请将其指向另一个数据文件夹。日志位于 ${location}',
			'notices.logFromNewerBuildNoLocation' => ({required Object storage, required Object understood}) => '您的日志由此应用的较新版本写入（存储版本 ${storage}；此版本只能识别 ${understood}），因此无法打开，新的通联也不会被保存。请改用那个较新的版本打开此日志。',
			'notices.uncleanQuit' => '此应用上次在完成保存之前就关闭了，因此您最近的更改可能已丢失。',
			'notices.unfinishedImportTitle' => '有一次导入未完成',
			'notices.unfinishedImport' => ({required Object filename, required Object total}) => '此应用在完成导入 ${filename} 之前就关闭了，因此其 ${total} 个通联中可能有一部分缺失。请再次导入该文件以添加其余通联：日志中已有的通联会被匹配，不会重复添加。',
			'notices.quitDuringImportTitle' => '导入仍在进行',
			'notices.quitDuringImport' => ({required Object filename, required Object written, required Object total}) => '${filename} 仍在导入中（${written} / ${total} 个通联）。现在退出将在此处停止导入。',
			'notices.quitDuringImportKeep' => '继续导入',
			'notices.quitDuringImportQuit' => '仍然退出',
			'notices.preferencesRestoredTitle' => '已从备份恢复设置',
			'notices.preferencesRestored' => '无法读取设置文件，因此此应用恢复了它最近一份完好的副本。您在上一次会话中更改的内容可能需要重新设置。无法读取的文件保存在旁边，名为 shared_preferences.corrupt-….json。',
			'notices.preferencesResetTitle' => '设置已重置',
			'notices.preferencesReset' => '无法读取设置文件，且没有可用的备份，因此此应用以默认设置启动。无法读取的文件保存在应用的数据文件夹中，名为 shared_preferences.corrupt-….json。',
			'notices.autoConnectHeldTitle' => ({required Object name}) => '未自动连接 ${name}',
			'notices.autoConnectHeld' => ({required Object name}) => '此应用上次开始连接 ${name} 时停止了响应，因此这次没有连接它，以免再次出现问题。请检查电台是否已开机、线缆是否已插好，然后在设置中按其“连接”按钮。',
			'notices.keychainMoveTitle' => '部分密码无法迁移',
			'notices.keychainMove' => 'Ham2K Power Logger 现在以自己的名义将密码和登录信息保存在钥匙串中，但您的部分密码暂时无法迁移过去。在您做出选择之前，它会继续在原处使用这些密码。点击“重试”再试一次——macOS 可能会要求输入您的登录钥匙串密码——或者不使用这些密码继续，并在需要时重新输入。',
			'notices.keychainMoveRetry' => '重试',
			'notices.keychainMoveContinue' => '不使用这些密码继续',
			'notices.syncAccountReplacedTitle' => '此 Mac 正在与新账户同步',
			'notices.so2rSplit' => ({required Object radio}) => '电台 ${radio} 正在 SO2R 下异频工作。',
			'notices.so2rSplitEnd' => '结束异频',
			'notices.syncAccountReplaced' => ({required Object account, required Object previous}) => '此应用在将密码迁移到钥匙串时未能带上此 Mac 的同步身份，因此同步服务器将其放到了一个新账户（#${account}）上，您的日志现在正同步到那里。如需改为与之前的账户（#${previous}）同步，请在同步设置中将此 Mac 重新链接到该账户。',
			'syncAccount.anonymous' => ({required Object id}) => '匿名账户 (#${id})',
			'syncAccount.pendingConfirmation' => ({required Object email}) => '${email}（待确认）',
			'syncAccount.pendingConfirmationWithId' => ({required Object email, required Object id}) => '${email}（待确认 - #${id}）',
			'deepLink.needsAnOperation' => '请先开始一个操作，然后重新发送该通联',
			'deepLink.waitingInOperation' => '该通联正在此屏幕后面的操作中等待',
			'deepLink.waitingInChasing' => '该通联正在此屏幕后面的追逐中等待',
			'deepLink.unknownActivities' => ({required Object refs}) => '此设备没有对应 ${refs} 的活动，因此未添加这些参考',
			'deepLink.activitiesUnavailable' => ({required Object refs}) => '无法访问您的活动，因此未添加 ${refs}——请重试该链接',
			'deepLink.askTitle' => ({required Object sender}) => '来自 ${sender} 的链接',
			'deepLink.askTitleUnknown' => '来自其他应用的链接',
			'deepLink.askTune' => ({required Object where}) => '将电台调到 ${where}？',
			'deepLink.askQso' => ({required Object calls}) => '用 ${calls} 填写通联？',
			'deepLink.askQsoTuned' => ({required Object calls, required Object where}) => '用 ${calls} 填写通联，并将电台调到 ${where}？',
			'deepLink.askOperation' => ({required Object refs}) => '打开 ${refs} 的操作（如有需要则新建一个）？',
			'deepLink.askJoin' => '请求加入此链接对应的共享操作？',
			'deepLink.askRemember' => ({required Object sender}) => '不再询问来自 ${sender} 的链接',
			'deepLink.askRememberUnknown' => '不再询问来自任何其他应用的链接',
			'deepLink.allow' => '允许',
			'deepLink.deny' => '拒绝',
			'confirmDevice.title' => '确认设备',
			'confirmDevice.codePrompt' => '输入想要加入此账户的设备上显示的代码。',
			'confirmDevice.code' => '代码',
			'confirmDevice.lookUp' => '查询',
			'confirmDevice.codeNotFound' => '没有与该代码匹配的请求。代码在 10 分钟后过期——请让另一台设备生成新的代码。',
			'confirmDevice.linkExpired' => '该链接已过期。请让另一台设备显示新的二维码。',
			'confirmDevice.areYouSure' => ({required Object device}) => '将 ${device} 链接到此账户？',
			'confirmDevice.unnamedDevice' => '一台未命名的设备',
			'confirmDevice.grantWarning' => '它将能够读取和更改此账户中的每个操作和 QSO。',
			'confirmDevice.needsSyncTitle' => '此设备尚未同步',
			'confirmDevice.needsSyncText' => '请先开启 Ham2K Log Filer 同步并将此设备链接到账户，然后才能接纳其他设备。',
			'confirmDevice.malformedRequest' => '同步服务器发送了此应用无法读取的请求。请让另一台设备重试。',
			'confirmDevice.linkIt' => '链接设备',
			'switchAccounts.noAccountDetails' => '尚无账户详情',
			'switchAccounts.currentAccount' => '当前账户',
			'switchAccounts.otherAccounts' => '其他账户',
			'switchAccounts.linkToAnother' => '链接到其他账户',
			'switchAccounts.linkWithSibling' => '与其他 Ham2K 应用链接',
			'switchAccounts.linkWithPolo' => '与旧版中的账户链接',
			'switchAccounts.linkWithSiblingDescription' => '您安装了另一个 Ham2K 应用。与该应用使用的账户链接。',
			'switchAccounts.siblingPrompt' => ({required Object app}) => '请在 ${app} 中批准请求，然后返回这里。',
			'switchAccounts.openSiblingAgain' => ({required Object app}) => '再次打开 ${app}',
			'switchAccounts.siblingNoGrant' => '没有成功？请再次打开它，或返回并用其他方式链接。',
			'switchAccounts.siblingOpenFailed' => ({required Object app}) => '无法打开 ${app}。',
			'switchAccounts.siblingLinkRenewed' => ({required Object app}) => '链接已过期，新的链接已准备好——请再次打开 ${app}。',
			'switchAccounts.tryAgain' => '重试',
			'switchAccounts.linkWithQr' => '用二维码链接',
			'switchAccounts.linkWithQrDescription' => '从已在使用该账户的设备上扫描',
			'switchAccounts.linkWithEmail' => '用电子邮件地址链接',
			'switchAccounts.linkWithEmailDescription' => '通过代码或电子邮件链接确认',
			'switchAccounts.enterEmailPrompt' => '输入您希望此设备使用的账户的电子邮件地址。',
			'switchAccounts.emailAddress' => '电子邮件地址',
			'switchAccounts.linkAccount' => '链接账户',
			'switchAccounts.copiedCode' => '已将代码复制到剪贴板',
			'switchAccounts.copyCode' => '复制代码',
			'switchAccounts.codePrompt' => ({required Object email}) => '在已与 ${email} 链接的设备上打开 Ham2K 应用，并输入此代码以批准请求：',
			'switchAccounts.waitingForConfirmation' => '正在等待确认…',
			'switchAccounts.sendEmailInstead' => '改为发送确认邮件',
			'switchAccounts.emailSent' => ({required Object email}) => '已向 ${email} 发送电子邮件。请打开邮件并确认请求，以链接此设备。',
			'switchAccounts.resendEmail' => '重新发送邮件',
			'switchAccounts.qrPrompt' => '从已链接到目标账户的设备上扫描此二维码——例如用您手机上的 Ham2K 应用。',
			'switchAccounts.serverUnreachable' => '无法连接同步服务器。请稍后重试。',
			'switchAccounts.emailRequired' => '请输入要链接的电子邮件地址。',
			'switchAccounts.noAccountForEmail' => ({required Object email}) => '未找到 ${email} 的账户。',
			'switchAccounts.serverRejected' => ({required Object error}) => '同步服务器拒绝了请求：${error}',
			'switchAccounts.noLinkCode' => '同步服务器没有返回链接代码。请稍后重试。',
			'switchAccounts.noConfirmationCode' => '同步服务器没有发送确认代码。请稍后重试。',
			'switchAccounts.switchNotAccepted' => '该账户不接受切换。请改用电子邮件地址链接。',
			'switchAccounts.requestFailed' => '与同步服务器通信时出了问题。请稍后重试。',
			'switchAccounts.qsoCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${count} 个 QSO', ), 
			'switchAccounts.operationCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${count} 个操作', ), 
			'qsonImport.title' => '导入 QSON 操作',
			'qsonImport.description' => '从 QSON 文件创建新操作，即开发者模式在此处或 PoLo 中导出的文件。',
			'qsonImport.importing' => ({required Object filename}) => '正在导入 ${filename}…',
			'qsonImport.failed' => ({required Object filename, required Object error}) => '无法导入 ${filename}：${error}',
			'qsonImport.pickerFailed' => ({required Object error}) => '无法打开要导入的文件：${error}',
			'qsonImport.notUtf8' => ({required Object filename}) => '${filename} 不是 UTF-8 文本，因此不是 QSON 文件',
			'qsonImport.notJson' => ({required Object filename}) => '${filename} 不是 JSON 文件，因此不是 QSON 文件',
			'qsonImport.notOperation' => ({required Object filename}) => '${filename} 不包含 QSON 操作',
			'qsonImport.busy' => '已有导入正在进行。请等待其完成后再开始新的导入。',
			'adifImport.title' => '从 ADIF 导入 QSO',
			'adifImport.reading' => ({required Object filename}) => '正在读取 ${filename}…',
			'adifImport.comparing' => ({required Object filename}) => '正在将 ${filename} 与之前的导入进行比较…',
			'adifImport.totalInFile' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${formatted} 条记录', ), 
			'adifImport.totalInFileUnique' => ({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${total} 条记录，${unique} 个不重复的 QSO', ), 
			'adifImport.alreadyLogged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${formatted} 个已在您的日志中', ), 
			'adifImport.importedBefore' => ({required Object date}) => '此文件已于 ${date} 导入过',
			'adifImport.downloadCopy' => '下载副本',
			'adifImport.copyUnavailable' => ({required Object filename}) => '无法下载 ${filename} 的副本。',
			'adifImport.noCopyKept' => ({required Object filename}) => '未保留 ${filename} 的副本。',
			'adifImport.copySaved' => ({required Object location}) => '已保存到 ${location}',
			'adifImport.copySavedNamed' => ({required Object names}) => '已保存 ${names}',
			'adifImport.deletedSkipped' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${formatted} 个已从您的日志中删除，因此不再重新导入', ), 
			'adifImport.stationCallTitle' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${formatted} 个 QSO 未注明使用的是哪个呼号', ), 
			'adifImport.stationCallLabel' => '导入为',
			'adifImport.stationCallConfirm' => '继续',
			'adifImport.willImport' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '将导入 ${formatted} 个', ), 
			'adifImport.newContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${formatted} 个新通联', ), 
			'adifImport.merging' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${formatted} 个将与现有通联合并', ), 
			'adifImport.showChanges' => '显示更改',
			'adifImport.hideChanges' => '隐藏更改',
			'adifImport.replacedValue' => ({required Object field, required Object was, required Object now}) => '${field}：${was} → ${now}',
			'adifImport.emptyValue' => '（空）',
			'adifImport.filledFields' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '已填写 ${formatted} 个空字段', ), 
			'adifImport.moreContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '还有 ${formatted} 个通联', ), 
			'adifImport.noReplacements' => '您日志中的内容不会被替换',
			'adifImport.unusable' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${formatted} 个无法导入（没有呼号）', ), 
			'adifImport.flagged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${formatted} 个需要仔细检查', ), 
			'adifImport.missingRefs' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${formatted} 个通联的参考和确认信息无法读取', ), 
			'adifImport.partialRefs' => ({required num count, required Object formatted, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${formatted} 个通联来自 ${programs} 的参考或确认信息可能不完整', ), 
			'adifImport.stackingTypesUnknown' => '合并的通联可能会丢失一个参考——活动无法说明哪些类型可以叠加。取消并重试可避免此问题。',
			'adifImport.nothingToImport' => '此文件中没有可导入的内容',
			'adifImport.confirm' => '导入',
			'adifImport.importing' => ({required Object filename}) => '正在导入 ${filename}…',
			'adifImport.imported' => ({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '已从 ${filename} 导入 ${formatted} 个通联', ), 
			'adifImport.failed' => ({required Object filename, required Object error}) => '无法导入 ${filename}：${error}',
			'adifImport.notAdif' => ({required Object filename}) => '${filename} 看起来不是 ADIF 文件',
			'adifImport.needsManage' => '只有此共享操作的所有者或管理者才能向其中导入文件',
			'adifImport.needsAccountManage' => '只有此账户的所有者或管理者才能向其中导入文件',
			'adifImport.stationWarning' => ({required Object calls, required Object station}) => '警告：此 ADIF 包含来自 ${calls} 的 QSO，但如果继续，它们将作为 ${station} 导入。',
			'adifImport.stationCallJoin' => ' 和 ',
			'adifImport.noDate' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${formatted} 个没有日期，无法导入', ), 
			'adifImport.activationFound' => ({required Object refs}) => '此文件记录了 ${refs} 的一次激活。',
			'adifImport.addActivation' => '将其添加到此操作',
			'adifImport.recordFailed' => ({required Object filename}) => '无法保存导入 ${filename} 的记录，因此再次导入时将不会提示它之前已导入过。',
			'adifImport.shortfall' => ({required Object written, required Object planned}) => '只有 ${written} / ${planned} 个得以应用——在您决定期间日志发生了变化。',
			'adifImport.busy' => '已有导入正在进行。请等待其完成后再开始新的导入。',
			'adifImport.tooMany' => ({required Object filename, required Object limit}) => '${filename} 中的 QSO 超过 ${limit} 个，这是一个操作一次能导入的上限。',
			'adifImport.tooManyDeveloper' => ({required Object filename, required Object limit}) => '${filename} 中的 QSO 超过 ${limit} 个。向操作中导入 ADIF 是为了添加少量 QSO，而不是导入大型日志——后者请使用日志视图。如果您确定，可以在开发者模式下仍然导入。',
			'adifImport.importAnyway' => '仍然导入',
			'offline.statusOffline' => '互联网：离线',
			'offline.statusOnline' => '互联网：已连接',
			'offline.noRoute' => '完全没有网络连接。',
			'offline.unreachable' => '网络已连接，但没有服务器响应——通常是浏览器中有登录页面在等待。',
			'offline.reachable' => '所有服务均正常响应。',
			'offline.whatStops' => '查询、Spot 和数据文件已暂停。记录和附近设备同步不受影响。',
			'offline.servicesTitle' => '服务',
			'offline.noServices' => '尚无服务报告状态。',
			'offline.lastSuccess' => ({required Object when}) => '上次响应于 ${when} 之前',
			'offline.neverSucceeded' => '尚未响应',
			'offline.nextAttempt' => ({required Object when}) => '${when} 后再次尝试',
			'offline.nextAttemptNow' => '即将再次尝试',
			'offline.retry' => '立即重试',
			'offline.retrying' => '正在尝试…',
			'offline.retryReached' => '已恢复在线。',
			_ => null,
		} ?? switch (path) {
			'offline.retryUnreachable' => '仍然没有响应。',
			'offline.retryNotAttempted' => '目前没有需要发送的内容。',
			'offline.retryThrottled' => '刚刚尝试过——请稍等片刻。',
			'offline.retryDisabled' => '同步已关闭，因此没有可用于探测的服务。',
			'offline.syncService' => 'Ham2K LoFi 同步',
			'offline.retryInFlight' => '正在尝试——请稍候。',
			'exportSettings.defaultsDescription' => '所有导出的基本设置，参考活动和其他活动分别使用各自的文件名和标题模板。每种导出类型都可以提供自己的默认设置或自定义设置。',
			'exportSettings.referenceActivities' => '参考活动',
			'exportSettings.otherActivities' => '其他活动',
			'exportSettings.adifFields' => 'ADIF 字段',
			'exportSettings.loadFailed' => '无法加载导出设置。',
			'exportSettings.retry' => '重试',
			'exportSettings.compactFileNamesDescriptionOn' => '当前使用简洁文件名，例如 N0CALL@US-1234-20260715.adi。',
			'exportSettings.compactFileNamesDescriptionOff' => '当前使用描述性文件名，例如 2026-07-15 N0CALL at US-1234.adi。',
			'exportSettings.includePrivateDataDescriptionOn' => '当前在 ADIF 文件中包含姓名、地址、电子邮件、备注和精确位置。',
			'exportSettings.includePrivateDataDescriptionOff' => '当前省略姓名、地址、电子邮件和备注；位置仅精确到 6 位网格。',
			'exportSettings.includeLookupDataDescriptionOn' => '当前包含来自呼号查询服务的信息。',
			'exportSettings.includeLookupDataDescriptionOff' => '当前省略来自呼号查询服务的信息；保留手动输入的值。',
			'exportSettings.customTemplatesDescriptionOn' => '当前使用您的自定义模板，可在下方编辑。',
			'exportSettings.customTemplatesDescriptionOff' => '当前使用默认模板。您的自定义模板会保留以备后用。',
			'exportSettings.type' => '导出类型',
			'exportSettings.defaults' => '默认',
			'exportSettings.includeLookupData' => '包含查询数据',
			'exportSettings.customTemplates' => '自定义模板',
			'exportSettings.filenameTemplate' => '文件名模板',
			'exportSettings.compactFilenameTemplate' => '简洁文件名模板',
			'exportSettings.titleTemplate' => '标题模板',
			'exportSettings.adifNotesTemplate' => 'ADIF QSO 备注',
			'exportSettings.adifCommentTemplate' => 'ADIF QSO 评论',
			'exportSettings.adifQslMessageTemplate' => 'ADIF QSL 消息',
			'exportSettings.shared' => '设置适用于使用此导出类型的所有扩展。',
			'templateEditor.previewLabel' => '预览：',
			'templateEditor.reset' => '重置',
			'templateEditor.docs' => '模板文档',
			'templateEditor.preview' => '示例预览',
			'templateEditor.reference' => '模板参考',
			'templateEditor.attributes' => '可用属性',
			'templateEditor.filters' => '过滤器',
			'templateEditor.flowControl' => '流程控制',
			'templateEditor.unavailable' => '扩展就绪之前无法预览。',
			'templateEditor.empty' => '（输出为空）',
			'fileOpen.dropHint' => '将文件拖放到此处',
			'fileOpen.chooseTitle' => ({required Object filename}) => '打开 ${filename}',
			'fileOpen.cannotOpen' => ({required Object filename}) => '无法打开 ${filename}',
			'fileOpen.cannotOpenDetail' => '我们无法识别此文件的内容',
			'fileOpen.installExtension' => '安装扩展',
			'fileOpen.importKeyboardShortcuts' => '导入为键盘快捷键方案',
			'fileOpen.importCwMessages' => '导入为 CW 消息组',
			'fileOpen.importVoiceMessages' => '导入为语音消息组',
			'fileOpen.importTheme' => '导入为主题',
			'fileOpen.importIntoLogs' => '导入到日志',
			'fileOpen.importInto' => ({required Object name}) => '导入到 ${name}',
			'fileOpen.importAsOperation' => '导入为新操作',
			'fileOpen.importLayoutInto' => ({required Object view}) => '导入为 ${view} 布局',
			'fileOpen.importChaseClaims' => '导入到追逐',
			'sharedOperations.joined' => '您已加入共享操作',
			'sharedOperations.joinedFor' => ({required Object owner}) => '您已加入 ${owner} 的共享操作',
			'sharedOperations.asked' => '您已申请加入。将由所有者或管理者决定',
			'sharedOperations.askedTo' => ({required Object title, required Object owner}) => '您已申请加入 ${title}。将由 ${owner} 或管理者决定',
			'sharedOperations.unknownCode' => '没有共享操作使用此加入码',
			'sharedOperations.removed' => '此设备已被移出该操作',
			'sharedOperations.rateLimited' => '尝试次数过多。请稍后重试',
			'sharedOperations.rateLimitedFor' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '尝试次数过多。请在 ${count} 分钟后重试', ), 
			'sharedOperations.ownOperation' => '这是您自己的操作',
			'sharedOperations.unexpected' => '无法加入：无法理解服务器的响应',
			'sharedOperations.noAccount' => '请在设置中开启同步以加入共享操作',
			'sharedOperations.failed' => ({required Object error}) => '无法加入：${error}',
			'sharedOperations.unavailable' => '无法连接同步服务器以加入',
			'sharedOperations.noNearby' => '附近没有设备使用此加入码，且无法连接同步服务器',
			'sharedOperations.request' => ({required Object call}) => '${call} 申请加入',
			'sharedOperations.requestTo' => ({required Object call, required Object title}) => '${call} 申请加入 ${title}',
			'sharedOperations.requestOpen' => '打开',
			'sharedOperations.joinedTo' => ({required Object title}) => '您已加入 ${title}',
			'sharedOperations.declinedFor' => ({required Object owner}) => '您加入 ${owner} 的共享操作的申请已被拒绝',
			'sharedOperations.declined' => '您加入共享操作的申请已被拒绝',
			'sharedOperations.recoverFrom' => ({required Object device, required Object title}) => '从 ${device} 恢复 ${title}？',
			'sharedOperations.recoverAnyFrom' => ({required Object device}) => '从 ${device} 恢复您的共享操作？',
			'sharedOperations.recover' => '恢复',
			'sharedOperations.recoverLater' => '暂不',
			'sharedOperations.proposed.kept' => ({required Object title}) => '在您的设备离线期间，成员保留了 ${title}',
			'sharedOperations.proposed.keptAny' => '在您的设备离线期间，成员保留了您的一个共享操作',
			'sharedOperations.proposed.review' => '查看',
			'sharedOperations.proposed.title' => '成员保留的内容',
			'sharedOperations.proposed.body' => '在您的设备离线期间，成员的设备保留了此共享操作。接受后，它将连同成员保留的所有内容一起添加到您的日志中。',
			'sharedOperations.proposed.station' => ({required Object call}) => '台站：${call}',
			'sharedOperations.proposed.qsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${count} 次通联', ), 
			'sharedOperations.proposed.members' => ({required Object calls}) => '由 ${calls} 保留',
			'sharedOperations.proposed.accept' => '接受',
			'sharedOperations.proposed.unreadable' => '无法读取成员保留的内容。请稍后重试',
			'sharedOperations.proposed.gone' => '此操作已没有待接收的内容',
			'sharedOperations.proposed.notTaken' => '无法将此操作添加到您的日志',
			'sharedOperations.proposed.noRecord' => '成员保留了通联，但没有保留操作本身。请在他们同步后重试',
			'sharedOperations.ended.offer' => ({required Object title}) => '${title} 已结束。要在您的日志中保留一份副本吗？',
			'sharedOperations.ended.offerAny' => '一个共享操作已结束。要在您的日志中保留一份副本吗？',
			'sharedOperations.ended.keep' => '保留副本',
			'sharedOperations.ended.noThanks' => '不用了',
			'sharedOperations.ended.notKept' => ({required Object title}) => '无法保留 ${title} 的副本。要重试吗？',
			'sharedOperations.ended.untitled' => '一个共享操作',
			'sharedOperations.ended.purgedEnded' => ({required Object title}) => '已从此设备移除 ${title}：其共享已结束',
			'sharedOperations.ended.purgedRemoved' => ({required Object title}) => '已从此设备移除 ${title}：您已被移出',
			'sharedOperations.ended.purgedLeft' => ({required Object title}) => '已从此设备移除 ${title}：您已退出',
			'sharedOperations.noAnswer' => '附近使用此加入码的设备没有响应。请重试',
			'sharedOperations.refused.title' => '更改未保存',
			'sharedOperations.refused.sharingEnded' => '此共享操作已结束。您仍可查看，但无法更改',
			'sharedOperations.refused.notAdmitted' => '此设备当前未参与此共享操作，因此无法更改',
			'sharedOperations.refused.noMaker' => '必须开启同步并连接到您的账户，才能在此共享操作中记录',
			'sharedOperations.refused.viewOnly' => '您可以查看此共享操作，但不能在其中记录',
			'sharedOperations.refused.notOwnContact' => '在此共享操作中，您只能更改此设备记录的通联',
			'sharedOperations.refused.needsManage' => '只有此共享操作的所有者或管理者可以更改此项',
			'sharedOperations.refused.needsOwner' => '只有此共享操作的所有者可以更改此项',
			'diagInfo.title' => '诊断信息',
			'diagInfo.gathering' => '正在收集诊断信息…',
			'diagInfo.copy' => '复制',
			'diagInfo.copied' => '已将诊断信息复制到剪贴板',
			'diagInfo.send' => '发送到服务器',
			'diagInfo.sent' => '已发送。谢谢！',
			'diagInfo.notSent' => '此构建无法发送报告。请复制文本并发送给我们',
			'diagInfo.sendFailed' => '无法发送。请复制文本并发送给我们',
			'diagInfo.offline' => '您处于离线状态。请复制文本并发送给我们',
			'diagInfo.copyFailed' => '无法复制。请选中文本后手动复制',
			'wrapped.title' => ({required Object year}) => '${year} 年度回顾',
			'wrapped.close' => '关闭年度回顾',
			'wrapped.previous' => '上一页',
			'wrapped.next' => '下一页',
			'wrapped.shareMessage' => ({required Object year}) => '我的 ${year} 空中之年，由 Ham2K Power Logger 呈现 #Ham2KWrapped',
			'wrapped.fileName' => ({required Object year, required Object slide}) => 'wrapped-${year}-${slide}',
			'wrapped.shareFailed' => '无法分享此页。请重试。',
			'wrapped.saveFailed' => ({required Object error}) => '无法保存此页：${error}',
			'wrapped.copyFailed' => '剪贴板未能接收图片。请重试。',
			'wrapped.footer.whose' => ({required Object call}) => '${call} 的',
			'wrapped.intro.kicker' => '您的',
			'wrapped.intro.onTheAir' => '空中之年',
			'wrapped.intro.counting' => ({required Object percent}) => '正在调谐… ${percent}%',
			'wrapped.intro.error' => '无法读取您的日志',
			'wrapped.intro.notEnough' => ({required Object year, required Object count}) => '年度回顾需要 ${year} 年有 ${count} 个 QSO',
			'wrapped.intro.swipe' => '向上滑动，拆开您的这一年！',
			'wrapped.intro.swipeDesktop' => '向下滚动，拆开您的这一年！',
			'wrapped.totals.kicker' => '今年您记录了',
			'wrapped.totals.qsos' => '个 QSO',
			'wrapped.totals.operations' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '分布在 ${fmtCount} 个操作中', ), 
			'wrapped.totals.days' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '分布在 ${fmtCount} 天里', ), 
			'wrapped.totals.hours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '空中时间超过 ${fmtCount} 小时', ), 
			'wrapped.totals.minutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '空中时间超过 ${fmtCount} 分钟', ), 
			'wrapped.totals.everyMinutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${fmtCount} 分钟', ), 
			'wrapped.totals.everyHours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${fmtCount} 小时', ), 
			'wrapped.totals.every' => ({required Object every}) => '相当于每 ${every} 一个 QSO，',
			'wrapped.totals.allYear' => '贯穿全年。',
			'wrapped.bandsModes.kicker' => '您最常驻守的波段是',
			'wrapped.bandsModes.busiest' => ({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${freq} · ${fmtCount} 个 QSO', ), 
			'wrapped.bandsModes.cwLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${fmtCount} 个 CW QSO 让您成为', ), 
			'wrapped.bandsModes.phoneLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${fmtCount} 个电话 QSO 让您成为', ), 
			'wrapped.bandsModes.dataLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${fmtCount} 个数字模式 QSO 让您成为', ), 
			'wrapped.bandsModes.cwPersona' => 'CW 鉴赏家',
			'wrapped.bandsModes.phonePersona' => '电波之声',
			'wrapped.bandsModes.dataPersona' => '数字模式行家',
			'wrapped.activations.kicker' => '您外出激活了',
			'wrapped.activations.countLine' => ({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '共完成 ${fmtCount} 次 ${program} 激活', ), 
			'wrapped.activations.favorite' => '您最爱的地方',
			'wrapped.activations.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${fmtCount} 次激活', ), 
			'wrapped.hunting.kicker' => '在另一端，您猎取了',
			'wrapped.hunting.countLine' => ({required num count, required Object fmtCount, required Object program}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '共 ${fmtCount} 个 ${program} QSO', ), 
			'wrapped.hunting.favorite' => '您一再光顾的那一个',
			'wrapped.hunting.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${fmtCount} 个 QSO', ), 
			'wrapped.programRefs' => ({required Object unit, required Object program}) => '${unit}（${program}）',
			'wrapped.programs.pota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '个公园', ), 
			'wrapped.programs.sota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '座山峰', ), 
			'wrapped.programs.wwff' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '个自然保护区', ), 
			'wrapped.programs.gma' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '座山峰', ), 
			'wrapped.programs.wwbota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '个掩体', ), 
			'wrapped.programs.blha' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '座灯塔', ), 
			'wrapped.programs.ela' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '座灯塔', ), 
			'wrapped.programs.bca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '座城堡', ), 
			'wrapped.programs.eca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '座城堡', ), 
			'wrapped.programs.wca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '座城堡', ), 
			'wrapped.programs.llota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '个湖泊', ), 
			'wrapped.programs.siota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '座筒仓', ), 
			'wrapped.programs.tota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '座塔', ), 
			'wrapped.programs.mota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '座磨坊', ), 
			'wrapped.programs.zlota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '个地点', ), 
			'wrapped.programs.pga' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '个乡镇', ), 
			'wrapped.programs.generic' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '个参考', ), 
			'wrapped.people.kicker' => '您通联了',
			'wrapped.people.stations' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '个不同的台站', ), 
			'wrapped.people.once' => ({required Object fmtCount}) => '其中 ${fmtCount} 个只通联过一次',
			'wrapped.people.bestie' => '您的空中挚友',
			'wrapped.people.together' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '一起完成 ${fmtCount} 个 QSO', ), 
			'wrapped.people.regulars' => '还有这些常客',
			'wrapped.people.qsos' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '${fmtCount} 个 QSO', ), 
			'wrapped.dxcc.kicker' => '您的信号抵达了',
			'wrapped.dxcc.entities' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '个 DXCC 实体', ), 
			'wrapped.dxcc.continents' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '遍布 ${fmtCount} 个大洲', ), 
			'wrapped.dxcc.newToLog' => ({required Object fmtCount}) => '其中 ${fmtCount} 个是您日志中的新实体',
			'wrapped.dxcc.andMore' => ({required Object fmtCount}) => '还有 ${fmtCount} 个',
			'wrapped.dxcc.mostWorked' => '通联最多',
			'wrapped.map.kicker' => '您的 QSO 落在这些地方',
			'wrapped.map.gridSquares' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '个网格', ), 
			'wrapped.map.fields' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '分布在 ${fmtCount} 个梅登海德大区', ), 
			'wrapped.map.ours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '您还在 ${fmtCount} 个网格中操作过', ), 
			'wrapped.distance.kicker' => '您的信号传播了',
			'wrapped.distance.km' => '公里',
			'wrapped.distance.miles' => '英里',
			'wrapped.distance.moon' => ({required Object fmtCount}) => '相当于往返月球 ${fmtCount} 趟',
			'wrapped.distance.laps' => ({required Object fmtCount}) => '相当于绕地球 ${fmtCount} 圈',
			'wrapped.distance.partLap' => ({required Object percent}) => '相当于绕地球一圈的 ${percent}%',
			'wrapped.distance.longest' => '您最远的 QSO 达到',
			'wrapped.time.kicker' => '您的操作时段表明您是',
			'wrapped.time.nightOwl' => '夜猫子',
			'wrapped.time.nightOwlLine' => '天黑之后，波段更精彩',
			'wrapped.time.earlyBird' => '黎明巡逻队',
			'wrapped.time.earlyBirdLine' => '早餐之前就已上线',
			'wrapped.time.lunchBreak' => '午休操作员',
			'wrapped.time.lunchBreakLine' => '一手三明治，一手麦克风',
			'wrapped.time.weekendWarrior' => '周末战士',
			'wrapped.time.weekendWarriorLine' => '周六周日属于无线电',
			'wrapped.time.anytime' => '全天候操作员',
			'wrapped.time.anytimeLine' => '每个小时都是玩无线电的好时光',
			'wrapped.time.bestHour' => ({required num count, required Object fmtCount, required Object date, required Object time}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '最佳一小时：${fmtCount} 个 QSO，${date} ${time}', ), 
			'wrapped.time.busiestDay' => ({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(count, other: '最忙的一天：${date}，${fmtCount} 个 QSO', ), 
			'wrapped.endings.kicker' => '您通联的呼号，结尾字母覆盖了',
			'wrapped.endings.kickerAll' => '呼号结尾覆盖了每一个字母，',
			'wrapped.endings.aToZ' => 'A 到 Z',
			'wrapped.endings.ofLetters' => ({required Object total}) => '/ ${total} 个字母',
			'wrapped.endings.all' => '一个不落。',
			'wrapped.endings.missing' => ({required Object letters}) => '仍缺：${letters}',
			'wrapped.endings.missingCount' => ({required Object fmtCount}) => '还有 ${fmtCount} 个字母待寻找',
			'wrapped.endings.nextYear' => '明年可以追逐的目标',
			'wrapped.support.weWantTo' => '我们想要',
			'wrapped.support.thankYou' => '感谢您',
			'wrapped.support.trusting' => '将这么多 QSO 托付给 Ham2K！',
			'wrapped.support.isSupporter' => ({required Object year}) => '也感谢您成为 ${year} 年度支持者！',
			'wrapped.support.moreHelp' => '但我们始终需要更多帮助来维持这个项目。',
			'wrapped.support.isSubscriber' => '也感谢您的订阅！',
			'wrapped.support.badgeToo' => ({required Object year}) => '也想要 ${year} 徽章吗？',
			'wrapped.support.lastChance' => ({required Object year}) => '这是获得 ${year} 徽章的最后机会',
			'wrapped.support.openSource' => '此应用免费且开源。',
			'wrapped.support.relyOnYou' => '我们依靠像您这样的用户的支持来维持这个项目！',
			'wrapped.support.sharingHelps' => '今天不方便？分享您的年度回顾也是一种帮助。',
			'wrapped.support.become' => ({required Object year}) => '成为 ${year} 年度支持者',
			'wrapped.support.contributeMore' => '追加支持',
			'wrapped.notice.title' => '是时候回顾一下',
			'wrapped.notice.text' => ({required Object year}) => '您的 ${year} 年了',
			'wrapped.notice.go' => '开始吧！',
			'wrapped.settingsRow.title' => ({required Object year}) => '${year} 年度回顾',
			'wrapped.settingsRow.description' => '您的业余无线电之年！',
			_ => null,
		};
	}
}
