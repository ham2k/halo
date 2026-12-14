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
class TranslationsJa extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsJa({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  _meta = meta ?? TranslationMetadata(
		    locale: AppLocale.ja,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		_meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ja>.
	final TranslationMetadata<AppLocale, Translations> _meta;
	@override TranslationMetadata<AppLocale, Translations> get $meta => _meta;

	/// Access flat map
	@override dynamic operator[](String key) => _meta.getTranslation(key) ?? super[key];

	late final TranslationsJa _root = this; // ignore: unused_field

	@override 
	TranslationsJa $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsJa(meta: meta ?? this.$meta);

	// Translations
	@override late final _Translations$common$ja common = _Translations$common$ja._(_root);
	@override late final _Translations$onboarding$ja onboarding = _Translations$onboarding$ja._(_root);
	@override late final _Translations$startScreen$ja startScreen = _Translations$startScreen$ja._(_root);
	@override late final _Translations$testerOverlay$ja testerOverlay = _Translations$testerOverlay$ja._(_root);
	@override late final _Translations$extensionsPanel$ja extensionsPanel = _Translations$extensionsPanel$ja._(_root);
	@override late final _Translations$home$ja home = _Translations$home$ja._(_root);
	@override late final _Translations$chase$ja chase = _Translations$chase$ja._(_root);
	@override late final _Translations$dialogs$ja dialogs = _Translations$dialogs$ja._(_root);
	@override late final _Translations$operation$ja operation = _Translations$operation$ja._(_root);
	@override late final _Translations$map$ja map = _Translations$map$ja._(_root);
	@override late final _Translations$mapsView$ja mapsView = _Translations$mapsView$ja._(_root);
	@override late final _Translations$activitiesView$ja activitiesView = _Translations$activitiesView$ja._(_root);
	@override late final _Translations$loggingControls$ja loggingControls = _Translations$loggingControls$ja._(_root);
	@override late final _Translations$formChrome$ja formChrome = _Translations$formChrome$ja._(_root);
	@override late final _Translations$qsoEditForm$ja qsoEditForm = _Translations$qsoEditForm$ja._(_root);
	@override late final _Translations$qsoList$ja qsoList = _Translations$qsoList$ja._(_root);
	@override late final _Translations$loggingPanel$ja loggingPanel = _Translations$loggingPanel$ja._(_root);
	@override late final _Translations$fyi$ja fyi = _Translations$fyi$ja._(_root);
	@override late final _Translations$callInfo$ja callInfo = _Translations$callInfo$ja._(_root);
	@override late final _Translations$settings$ja settings = _Translations$settings$ja._(_root);
	@override late final _Translations$commands$ja commands = _Translations$commands$ja._(_root);
	@override late final _Translations$commandDialog$ja commandDialog = _Translations$commandDialog$ja._(_root);
	@override late final _Translations$sets$ja sets = _Translations$sets$ja._(_root);
	@override late final _Translations$themes$ja themes = _Translations$themes$ja._(_root);
	@override late final _Translations$keyboardShortcuts$ja keyboardShortcuts = _Translations$keyboardShortcuts$ja._(_root);
	@override late final _Translations$expiredBuild$ja expiredBuild = _Translations$expiredBuild$ja._(_root);
	@override late final _Translations$staleness$ja staleness = _Translations$staleness$ja._(_root);
	@override late final _Translations$spotting$ja spotting = _Translations$spotting$ja._(_root);
	@override late final _Translations$dataFiles$ja dataFiles = _Translations$dataFiles$ja._(_root);
	@override late final _Translations$updates$ja updates = _Translations$updates$ja._(_root);
	@override late final _Translations$extensionService$ja extensionService = _Translations$extensionService$ja._(_root);
	@override late final _Translations$gpsFollower$ja gpsFollower = _Translations$gpsFollower$ja._(_root);
	@override late final _Translations$operationLocationScreen$ja operationLocationScreen = _Translations$operationLocationScreen$ja._(_root);
	@override late final _Translations$versionLabel$ja versionLabel = _Translations$versionLabel$ja._(_root);
	@override late final _Translations$notices$ja notices = _Translations$notices$ja._(_root);
	@override late final _Translations$syncAccount$ja syncAccount = _Translations$syncAccount$ja._(_root);
	@override late final _Translations$deepLink$ja deepLink = _Translations$deepLink$ja._(_root);
	@override late final _Translations$confirmDevice$ja confirmDevice = _Translations$confirmDevice$ja._(_root);
	@override late final _Translations$switchAccounts$ja switchAccounts = _Translations$switchAccounts$ja._(_root);
	@override late final _Translations$qsonImport$ja qsonImport = _Translations$qsonImport$ja._(_root);
	@override late final _Translations$adifImport$ja adifImport = _Translations$adifImport$ja._(_root);
	@override late final _Translations$offline$ja offline = _Translations$offline$ja._(_root);
	@override late final _Translations$exportSettings$ja exportSettings = _Translations$exportSettings$ja._(_root);
	@override late final _Translations$templateEditor$ja templateEditor = _Translations$templateEditor$ja._(_root);
	@override late final _Translations$fileOpen$ja fileOpen = _Translations$fileOpen$ja._(_root);
	@override late final _Translations$sharedOperations$ja sharedOperations = _Translations$sharedOperations$ja._(_root);
	@override late final _Translations$diagInfo$ja diagInfo = _Translations$diagInfo$ja._(_root);
	@override late final _Translations$wrapped$ja wrapped = _Translations$wrapped$ja._(_root);
}

// Path: common
class _Translations$common$ja extends Translations$common$en {
	_Translations$common$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get save => '保存';
	@override String get ok => 'OK';
	@override String get cancel => 'キャンセル';
	@override String get delete => '削除';
	@override String get create => '作成';
	@override String get error => 'エラー';
	@override String get close => '閉じる';
	@override String get done => '完了';
	@override String get revert => '元に戻す';
	@override String get callsign => 'コールサイン';
	@override String get clear => 'クリア';
	@override String get dismiss => '閉じる';
	@override String get copyDetails => '詳細をコピー';
	@override String get expand => '展開';
	@override String get collapse => '折りたたむ';
	@override late final _Translations$common$list$ja list = _Translations$common$list$ja._(_root);
}

// Path: onboarding
class _Translations$onboarding$ja extends Translations$onboarding$en {
	_Translations$onboarding$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get welcomeHeading => 'Ham2K Power Loggerへようこそ！';
	@override String get welcomeBody => 'ご利用に合わせて設定するため、いくつか質問させてください。';
	@override String get skip => 'スキップ';
	@override String get kContinue => '続行';
	@override String get back => '戻る';
	@override String get next => '次へ';
	@override String get done => '完了';
	@override String get callsignTitle => 'コールサインは何ですか？';
	@override String get callsignBody => 'このアプリを活用するには、アマチュア無線の免許が必要です';
	@override String get callsignLabel => 'オペレーターのコールサイン';
	@override String get alreadyHaveAccount => 'すでにアカウントをお持ちですか？';
	@override String get foundSiblingTitle => '既存のアカウントにリンクしますか？';
	@override String foundSiblingBody({required Object app}) => 'このデバイスで${app}が見つかりました。このアプリを同じアカウントにリンクすると、コールサインとログが引き継がれます。';
	@override String get foundPoloBody => 'このデバイスで旧バージョンのHam2K Portable Loggerが見つかりました。このアプリを同じアカウントにリンクすると、コールサインとログが引き継がれます。';
	@override String get foundSiblingsBody => 'このデバイスで他のHam2Kアプリが見つかりました。このアプリをそのいずれかのアカウントにリンクすると、コールサインとログが引き継がれます。';
	@override String linkWithApp({required Object app}) => '${app}とリンク';
	@override String get linkWithPolo => '旧バージョンのアカウントとリンク';
	@override String get setUpFresh => '新規にセットアップ';
	@override String get activitiesTitle => 'お気に入りのアクティビティ';
	@override String get activitiesBody => 'これらの人気のアクティベーションプログラムに興味はありますか？';
	@override String get activitiesFooter => '（その他のオプションは設定にあります）';
	@override String get activityPota => 'Parks On The Air';
	@override String get activitySota => 'Summits On The Air';
	@override String get activityWwff => 'World Wide Flora & Fauna';
	@override String get syncTitle => 'クラウド同期';
	@override String get syncBody => 'Ham2K Log Filerはログのバックアップをクラウドに保存し、Ham2Kアプリを使っているすべてのデバイス間で同期します。';
	@override String get syncPricing => '無料です！有料サブスクリプションに加入すると、さらに高速になります。';
	@override String get syncLabel => 'クラウド同期を有効にする';
	@override String get syncOffWarning => '警告: デバイスの故障や紛失などで、オペレーションデータを失う可能性が高くなります。';
	@override String get notNow => '今はしない';
	@override String get consentTitle => 'データとプライバシー';
	@override String get consentUsageBody => 'アプリの改善に役立てるため、パフォーマンス、クラッシュ、アプリ使用状況のデータを収集させてください。';
	@override String get consentUsageLabel => 'アプリ使用データを共有';
	@override String get consentOperationBody => '一部の機能では、オペレーションデータを他のユーザーと共有する場合があります。共有はいつでも停止できます。';
	@override String get consentOperationLabel => 'オペレーションデータを共有';
	@override String get finishingSetupTitle => 'セットアップを完了しています…';
	@override String get finishingSetup => '参照データをダウンロード中…';
}

// Path: startScreen
class _Translations$startScreen$ja extends Translations$startScreen$en {
	_Translations$startScreen$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get credits => 'KI2Dと仲間たちによる';
}

// Path: testerOverlay
class _Translations$testerOverlay$ja extends Translations$testerOverlay$en {
	_Translations$testerOverlay$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get tape => '注意: 工事中';
	@override String get warningTitle => 'このアプリは開発中です';
	@override String get warningBody => 'ほとんどの機能はまだ足元が悪く、あちこちにつまずきやすい所があります。定期的にアップデートを確認してください。';
	@override String whatsNew({required Object build}) => 'ビルド${build}の新機能';
	@override String get thanks => 'このアプリの改善のために、ご自身のログを危険にさらしてくださり、ありがとうございます！';
}

// Path: extensionsPanel
class _Translations$extensionsPanel$ja extends Translations$extensionsPanel$en {
	_Translations$extensionsPanel$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get categoryActivity => 'アクティビティ';
	@override String get categoryAward => 'アワード';
	@override String get categoryContest => 'コンテスト';
	@override String get categoryLookup => 'コールサイン検索';
	@override String get categorySpots => 'スポットソース';
	@override String get categoryDashboard => 'ダッシュボードパネル';
	@override String get categoryIntegration => '連携';
	@override String get categoryOther => 'その他の拡張機能';
	@override String get searchHint => '拡張機能を検索';
	@override String get applying => '拡張機能の変更を適用しています。しばらくお待ちください…';
	@override String get noMatches => '検索に一致する拡張機能はありません';
	@override String get installFromFile => 'ファイルからインストール…';
	@override String installVersion({required Object version}) => 'バージョン ${version}';
	@override String screenshotLabel({required Object count, required Object n}) => 'スクリーンショット ${count}枚中${n}枚目';
	@override String get aboutSection => 'この拡張機能について';
	@override String moreScreenshots({required Object count}) => '+${count}';
	@override String get previousScreenshot => '前のスクリーンショット';
	@override String get nextScreenshot => '次のスクリーンショット';
	@override String get screenshotUnavailable => 'スクリーンショットを表示できません';
	@override String get canReach => 'この拡張機能がアクセスできるもの';
	@override String canHoldConnection({required Object host}) => '${host}（常時接続）';
	@override String get canHoldLocalConnection => 'ローカルネットワーク上のデバイス（常時接続）';
	@override String canHearProgram({required Object program}) => 'ローカルネットワーク上の${program}（送られてくるデータの待ち受け）';
	@override String canSendProgram({required Object program}) => 'ローカルネットワーク上の${program}（メッセージの送信）';
	@override String canHearAndSendProgram({required Object program}) => 'ローカルネットワーク上の${program}（送られてくるデータの待ち受けとメッセージの送信）';
	@override String get canUseLocation => '位置情報';
	@override String get canReadRadio => '無線機、アンテナ切替器、ローテーター（設定の読み取り）';
	@override String get canControlRadio => '無線機、アンテナ切替器、ローテーター（制御と送信: チューニング、出力、CW、ボイスメモリー、PTT、アンテナ、方位）';
	@override String get canCommandRadioRaw => '無線機（機種固有のプロトコルによる任意のコマンドの送信。送信や設定変更を行うコマンドも含む）';
	@override String get canReadCluster => 'DXクラスター（ユーザー本人としてログインし、送られてくる内容を読み取り）';
	@override String get canSpotCluster => 'DXクラスター（ユーザー本人としてログインし、本人名義でスポットを投稿）';
	@override String get canCommandCluster => 'DXクラスター（ユーザー本人としてログインし、本人名義で任意のコマンドを送信）';
	@override String get canSetUserAgent => 'サーバーに対して独自の名前を名乗る';
	@override String get canChangeSettings => '設定（コマンド経由または自動で、あらゆる設定を変更。コマンド経由では開発者モードと実験的機能も対象）';
	@override String get canControlLayouts => 'レイアウト（レイアウトの切り替え、パネルの前面表示、独自のレイアウトの追加）';
	@override String get canControlTheme => 'アプリの配色（実行中のあいだ、ビュー、レイアウト、パネルの配色をユーザーの設定より優先して変更）';
	@override String get canDownloadAnyUrl => '任意のWebアドレスにあるデータファイル（ユーザーが指定したアドレスなど）';
	@override String get canChangeDraft => '記録中のコンタクト（入力中に、コールを含むすべてのフィールドを変更）';
	@override String get canCapture => '取り込んだQSO（他のプログラムが記録したコンタクトを追加して受け入れ先のオペレーションに加え、それらのプログラムに合わせて変更や削除を行う）';
	@override String get noCapabilities => 'アプリ外へのアクセスは一切要求しません。';
	@override String get sandboxNote => '拡張機能はサンドボックス内で動作します。ファイルにはアクセスできず、ここに記載されたもの以外のネットワークにも接続できません。';
	@override String get installAction => 'インストール';
	@override String get updateAction => 'アップデート';
	@override String get installFailed => 'その拡張機能をインストールできませんでした';
	@override String get uninstallAction => '削除';
	@override String uninstallTitle({required Object name}) => '${name}を削除しますか？';
	@override String get uninstallBody => 'この拡張機能とその設定が削除されます。ログはそのまま残ります。';
	@override String installedMessage({required Object name}) => '${name}をインストールしました';
	@override String get installDownloading => 'ダウンロード中…';
	@override String get installWaiting => 'インストール待機中…';
	@override String get installInstalling => 'インストール中…';
	@override String get installAwaitingApproval => '承認を待っています…';
	@override String installAlreadyRunning({required Object name}) => '${name}はすでにインストール中です。';
	@override String updatedTo({required Object version}) => '${version}にアップデートしました';
	@override String installIncomplete({required Object name}) => '${name}のインストールが完了しませんでした。再インストールが必要な場合があります。';
	@override String uninstallFailed({required Object name}) => '${name}を削除できませんでした';
	@override String installedFrom({required Object source}) => '${source}からダウンロード';
	@override String secretsTitle({required Object name}) => '${name}の保存済みログイン情報';
	@override String secretsQuestion({required Object name, required Object source, required Object installedSource}) => '${name}を${source}からインストールしようとしていますが、現在お使いのバージョンは${installedSource}から入手したものです。そのバージョン用に保存したログイン情報とパスワードへのアクセスを許可しますか？';
	@override String get secretsAllow => '許可';
	@override String get secretsRemove => 'ログイン情報を削除';
	@override String get sourceHam2k => 'Ham2Kカタログ';
	@override String get sourceFile => 'ファイル';
	@override String secretsNotRemoved({required Object name}) => '${name}の保存済みログイン情報をすべて削除できなかったため、インストールされませんでした。現在お使いのバージョンはそのままです。';
	@override String secretsNotCarried({required Object name}) => '保存済みログイン情報を${name}にすべてコピーできなかったため、インストールされませんでした。置き換え対象の拡張機能はそのままです。';
	@override String installSourceUnknown({required Object name}) => 'インストール済みの${name}の入手元を判別できなかったため、アップデートされませんでした。';
	@override String downloadFailed({required Object source, required Object status}) => 'その拡張機能について${source}が${status}を返しました。';
	@override String get downloadTooLarge => 'そのダウンロードは拡張機能としては大きすぎます。';
	@override String get downloadNotSecure => 'そのダウンロードは安全でない場所にリダイレクトされました。';
	@override String get catalogLoading => 'カタログを読み込み中…';
	@override String get catalogUnreachable => 'カタログに接続できません';
	@override String get builtIn => 'ビルトイン';
	@override String get updateAvailableBadge => 'アップデートが利用可能';
	@override String get updatesAvailableTitle => '拡張機能のアップデート';
	@override String updateAvailableFor({required Object name}) => '${name}のアップデートが利用可能です。';
	@override String updatesAvailable({required Object names, required Object count}) => '${names}、さらに${count}件のアップデートが必要です。';
	@override String updatesAvailableFor({required Object names}) => '${names}のアップデートが必要です。';
	@override String get pendingUpdatesSection => '保留中のアップデート';
	@override String get updateAllAction => 'すべてアップデート';
	@override String get updatesUnderWay => 'それらのアップデートはすでに進行中です。';
	@override String get updatesNothingLeft => '拡張機能はすべて最新です。';
	@override String get updatesNoticeAction => '詳細';
	@override String updateAllTitle({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${count}件の拡張機能をアップデートしますか？',
	);
	@override String get upgradeDoneTitle => '拡張機能の準備ができました';
	@override String get upgradeDoneBody => '拡張機能はHam2K拡張機能カタログから提供されるようになったため、アプリの新しいバージョンを待たずにアップデートできます。';
	@override String upgradeDoneUnserved({required Object names}) => 'アップグレードされなかったもの: ${names}。';
	@override String upgradeDoneRefused({required Object names}) => '動作しなかったもの: ${names}。';
	@override String get upgradeDoneRefusedHint => 'これらはインストールされたままで、設定 › 拡張機能に印が付いています。そこでアップデートすると再び使えるようになります。';
	@override String get upgradeDoneUnservedHint => 'カタログにはこれらに直接代わるものがありません。使っていた機能をカバーする拡張機能をカタログで探してください。';
	@override String get retiredQp => 'QSOパーティー';
	@override String get retiredStateparks => '州立公園イベント';
	@override String upgradeDoneMissing({required Object count}) => '${count}件の拡張機能がまだ届いていません。次に拡張機能カタログに接続できたときにダウンロードされます。';
	@override String get runtimeDeadBody => '拡張機能が起動しませんでした。アプリを再起動すると再び動作するはずです。';
	@override String get refusedTitle => '一部の拡張機能が動作しませんでした';
	@override String get upgradeBusyTitle => 'まだセットアップ中です';
	@override String get upgradeRuntimeDeadTitle => '拡張機能が動作していません';
	@override String get restoreTitle => '一部の拡張機能が見つかりません';
	@override String get restoreBody => 'インストールしたこれらの拡張機能がこのデバイスにありません。Ham2K拡張機能カタログからもう一度ダウンロードできます:';
	@override String get restoreFromFile => 'ファイルからインストールしたものです。それぞれのファイルからもう一度インストールするか、登録を解除してください:';
	@override String get restoreOtherCatalog => '別の拡張機能カタログからインストールしたため、ここでは利用できません:';
	@override String get restoreForget => '登録解除';
	@override String get restoreInstall => 'インストール';
	@override String get restoreLater => '後で';
	@override String get restoreInstalling => '拡張機能をインストール中…';
	@override String get restoreDoneTitle => '拡張機能が元に戻りました';
	@override String restoreDoneBody({required Object names}) => '再インストールしました: ${names}。';
	@override String get restorePartialTitle => '一部の拡張機能をインストールできませんでした';
	@override String restoreFailed({required Object names}) => 'インストールできませんでした: ${names}。次回アプリを開いたときにもう一度ご案内します。';
	@override String get restoreBusyBody => 'アプリは拡張機能をまだセットアップ中です。次回アプリを開いたときにもう一度ご案内します。';
	@override String get restoreRuntimeDeadBody => '再インストールしましたが、拡張機能が起動しませんでした。アプリを再起動すると再び動作するはずです。';
	@override String revokedTitle({required Object name}) => '${name}は取り下げられました';
	@override String get revokedBody => 'カタログがこのバージョンを取り下げたため、無効化されました。';
	@override String forceDisabledTitle({required Object name}) => '${name}は無効化されました';
	@override String get forceDisabledBody => 'Ham2Kがこの拡張機能を当面のあいだ無効にしています。';
	@override String replacedTitle({required Object name}) => '${name}は置き換えられました';
	@override String replacedBody({required Object replacement}) => '${replacement}がその後継です。拡張機能の画面で切り替えられます。';
	@override String replacedBy({required Object name}) => '${name}に置き換えられました';
	@override String replacedByInstalled({required Object name}) => 'すでにインストール済みの${name}に置き換えられました';
	@override String get replaceAction => '置き換える';
	@override String replaceInstalledBody({required Object replacement}) => '設定は、すでにインストール済みの${replacement}に引き継がれます。ログはそのまま残ります。';
	@override String get downloadHashMismatch => 'ダウンロードした内容がカタログに記載された拡張機能と一致しません。';
	@override String catalogVersionUnknown({required Object key, required Object version}) => 'カタログに${key}のバージョン${version}はありません。';
	@override String get catalogLinkUnknown => 'そのカタログリンクは拡張機能のバージョンを示していません。';
	@override String catalogNoRelease({required Object key}) => 'カタログには、そのトラックの${key}のリリースがありません。';
	@override String get installFromLink => 'リンクからインストール';
	@override String get unstableReleaseWarning => 'これは不安定版のリリースで、公開者がまだ完成としていないものです。正しく動作しない可能性があり、今後も不安定版のアップデートを受け取ります。';
	@override String get assistantWarning => 'これはアシスタントです。運用中の操作をすべて見ていて、頼まれなくてもそれに応じて動作します。アシスタントはアプリの設定に直接アクセスでき、レイアウトを制御でき、オペレーション中に割り込むこともできます。本当に信頼できる提供元のものだけをインストールしてください。';
	@override String get bleedingReleaseWarning => 'これはブリーディングエッジ版のリリースです。開発途中のため、壊れたり設定が失われたりする可能性があります。今後もブリーディングエッジ版のアップデートを受け取ります。';
	@override String get channelUnstable => '不安定版';
	@override String get channelBleeding => 'ブリーディングエッジ';
	@override String get followsUnstable => '不安定版と安定版のリリースを受け取ります';
	@override String get followsBleeding => 'ブリーディングエッジ版、不安定版、安定版のリリースを受け取ります';
	@override String get followStableAction => '安定版リリースのみ受け取る';
	@override String get revokedBadge => '取り下げ済み';
	@override String get forceDisabledBadge => 'Ham2Kにより無効化';
	@override String get refusedBadge => '読み込み失敗';
	@override String get downloadNotHttps => 'そのダウンロードは安全な接続ではありません。';
	@override String downloadUnreachable({required Object source}) => 'その拡張機能について${source}に接続できませんでした。';
	@override String get detailsAction => '詳細';
	@override String get installedFromFile => 'ファイルからインストール済み';
	@override String get detailsWhatItDoes => '対応している機能';
	@override String get installedPreloaded => 'プリインストール済み';
	@override String get hookAccount => 'アカウントへのログイン';
	@override String get hookCallNotes => 'コールサインノート';
	@override String get hookDataFile => 'オフラインデータ';
	@override String get hookExport => 'エクスポート';
	@override String get hookLookup => 'コールサイン検索';
	@override String get hookScoring => 'スコア計算';
	@override String get hookSpots => 'スポット';
	@override String hookHunting({required Object program}) => '${program}のハンティング';
	@override String hookActivating({required Object program}) => '${program}のアクティベーション';
	@override String get suggestedSection => 'おすすめ';
	@override String moreAvailableSection({required Object count}) => '他にも利用可能（${count}件）';
}

// Path: home
class _Translations$home$ja extends Translations$home$en {
	_Translations$home$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get newOperation => '新しいオペレーション';
	@override String get stationCallsign => 'ステーションコールサイン';
	@override String get titleOptional => 'タイトル（任意）';
	@override String get emptyList => 'まだオペレーションがありません。作成してロギングを始めましょう。';
	@override String get quickLookup => 'クイック検索';
	@override late final _Translations$home$nav$ja nav = _Translations$home$nav$ja._(_root);
	@override late final _Translations$home$panels$ja panels = _Translations$home$panels$ja._(_root);
	@override String get toggleNav => 'ナビゲーションラベルの表示/非表示を切り替え';
	@override late final _Translations$home$logs$ja logs = _Translations$home$logs$ja._(_root);
}

// Path: chase
class _Translations$chase$ja extends Translations$chase$en {
	_Translations$chase$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get operatorPrefix => 'op';
	@override String get chasing => 'チェイス中';
	@override String goalsTwo({required Object first, required Object second}) => '${first}と${second}';
	@override String goalsMore({required Object first, required Object second}) => '${first}、${second}など';
	@override late final _Translations$chase$station$ja station = _Translations$chase$station$ja._(_root);
	@override late final _Translations$chase$periodInline$ja periodInline = _Translations$chase$periodInline$ja._(_root);
	@override late final _Translations$chase$periodStats$ja periodStats = _Translations$chase$periodStats$ja._(_root);
	@override late final _Translations$chase$period$ja period = _Translations$chase$period$ja._(_root);
	@override late final _Translations$chase$goals$ja goals = _Translations$chase$goals$ja._(_root);
	@override late final _Translations$chase$panels$ja panels = _Translations$chase$panels$ja._(_root);
	@override late final _Translations$chase$claims$ja claims = _Translations$chase$claims$ja._(_root);
	@override late final _Translations$chase$notice$ja notice = _Translations$chase$notice$ja._(_root);
	@override late final _Translations$chase$alerts$ja alerts = _Translations$chase$alerts$ja._(_root);
	@override String get checklists => 'チェイスの進捗';
	@override late final _Translations$chase$imports$ja imports = _Translations$chase$imports$ja._(_root);
}

// Path: dialogs
class _Translations$dialogs$ja extends Translations$dialogs$en {
	_Translations$dialogs$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get operationDetails => 'オペレーション詳細';
	@override String get activities => 'アクティビティ';
	@override String get stationCallsign => 'ステーションコールサイン';
	@override String get advanced => '詳細設定';
	@override String get operatingPosition => '運用ポジション（マルチステーション）';
	@override String get stationOwnerCall => 'ステーション所有者のコールサイン';
	@override String get assistance => 'アシスト';
	@override String get assistanceDescription => 'スポッティングサービスなどの情報源を利用します';
	@override String get selfSpotting => 'セルフスポッティング';
	@override String get selfSpottingDescription => '自局の周波数情報を報告する機能を許可します';
	@override String disabledByRules({required Object rules}) => '${rules}のルールに従うため無効';
	@override late final _Translations$dialogs$lookupDespiteAssistance$ja lookupDespiteAssistance = _Translations$dialogs$lookupDespiteAssistance$ja._(_root);
	@override String get notes => 'ノート';
	@override String get deleteOperationTitle => 'オペレーションを削除';
	@override String get purgeTestsTitle => 'テストオペレーションを完全削除';
	@override String get purgeTestsBody => 'これらのテストオペレーションとそのQSOを完全に削除します。この操作は元に戻せません。';
	@override String purgeTestsLooseQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'さらに、どのオペレーションにも属さないテストコンタクトが${count}件あります。',
	);
	@override String get purgeTestsAction => '完全削除';
	@override String get syncAllTitle => 'このデバイスのログを置き換えますか？';
	@override String syncAllBody({required Object qsos}) => 'SYNCALLは、このデバイスの${qsos}をバックアップしてから消去し、アカウントのログをサーバーからもう一度ダウンロードします。バックアップはこのデバイスのデータベースに残ります。';
	@override String syncAllUnsynced({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${n}件のQSOはまだ同期されていません。サーバーに届いていないため、消去すると二度と戻りません。',
	);
	@override String get syncAllAction => '消去して再同期';
	@override String get receivedPurgesTitle => '他のデバイスで削除されたテストオペレーション';
	@override String get receivedPurgesBody => 'これらは別のデバイスでテストオペレーションとして削除されました。ここでも削除しますか？これらとそのQSOは完全に削除され、元に戻せません。';
	@override String get receivedPurgesAction => '削除';
	@override late final _Translations$dialogs$callChange$ja callChange = _Translations$dialogs$callChange$ja._(_root);
}

// Path: operation
class _Translations$operation$ja extends Translations$operation$en {
	_Translations$operation$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get deletedReadOnly => 'このオペレーションは削除されています。記録や変更を行うには復元してください。';
	@override late final _Translations$operation$tabs$ja tabs = _Translations$operation$tabs$ja._(_root);
	@override late final _Translations$operation$positions$ja positions = _Translations$operation$positions$ja._(_root);
	@override String get deleteOperation => 'オペレーションを削除';
	@override String get loggingControlsStale => 'アクティビティのフィールドが最新でない可能性があります。オペレーションを開き直して更新してください';
	@override String get scoringQsos => 'QSOのスコアを計算中';
	@override String get vfoKeysNoFrequency => '基準になる周波数がありません。周波数を入力するか、無線機を接続してください';
	@override String get spotKeysNoneUp => 'バンドの上側にこれ以上スポットはありません';
	@override String get spotKeysNoneDown => 'バンドの下側にこれ以上スポットはありません';
	@override String get spotKeysNoMultUp => 'バンドの上側にこれ以上新しいマルチプライヤーはありません';
	@override String get spotKeysNoMultDown => 'バンドの下側にこれ以上新しいマルチプライヤーはありません';
	@override String get spotKeysWrappedUp => 'バンドの下端に戻りました';
	@override String get spotKeysWrappedDown => 'バンドの上端に戻りました';
	@override String get generalOperation => 'ジェネラルオペレーション';
	@override late final _Translations$operation$lifecycle$ja lifecycle = _Translations$operation$lifecycle$ja._(_root);
	@override String titleFor({required Object value}) => '${value}向け';
	@override String titleAt({required Object value}) => '${value}にて';
	@override String segmentNow({required Object description}) => '現在: ${description}';
	@override String get testOperationSuffix => 'テスト';
	@override late final _Translations$operation$menu$ja menu = _Translations$operation$menu$ja._(_root);
	@override late final _Translations$operation$layout$ja layout = _Translations$operation$layout$ja._(_root);
	@override late final _Translations$operation$export$ja export = _Translations$operation$export$ja._(_root);
	@override late final _Translations$operation$spots$ja spots = _Translations$operation$spots$ja._(_root);
	@override late final _Translations$operation$import$ja import = _Translations$operation$import$ja._(_root);
}

// Path: map
class _Translations$map$ja extends Translations$map$en {
	_Translations$map$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override late final _Translations$map$outlineIssue$ja outlineIssue = _Translations$map$outlineIssue$ja._(_root);
	@override String get outlinesDisclaimer => '輪郭は参考用です。ご自身でも確認してください！';
	@override String outlinesCredit({required Object sources}) => '輪郭: ${sources}';
	@override String boundariesCredit({required Object sources}) => '境界: ${sources}';
	@override String facilitiesCredit({required Object sources}) => '施設: ${sources}';
	@override String get fullCredits => 'データセットの全クレジット';
	@override String get fewerCredits => 'クレジットを減らす';
	@override String get emptyState => 'まだQSOの場所がありません。\nグリッドスクエア、州、国のあるQSOがここに表示されます。';
	@override String get unavailable => '現在、地図を利用できません。';
	@override String qthPopupTitle({required Object grid}) => 'QTH: ${grid}';
	@override String distanceKm({required Object distance}) => '${distance} km';
	@override String distanceMiles({required Object distance}) => '${distance} mi';
	@override String get flat => '平面';
	@override String get globe => '地球儀';
	@override String get zoomIn => '拡大';
	@override String get zoomOut => '縮小';
	@override String get resetNorth => '北を上に戻す';
	@override late final _Translations$map$postcard$ja postcard = _Translations$map$postcard$ja._(_root);
}

// Path: mapsView
class _Translations$mapsView$ja extends Translations$mapsView$en {
	_Translations$mapsView$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '地図';
	@override String get searchHint => '公園、山頂などを検索';
	@override String get activities => 'アクティビティ';
	@override String get layers => 'レイヤー';
	@override String get baseMap => 'ベースマップ';
	@override String get satellite => '衛星写真（Esri）';
	@override String get facilities => '公園の施設';
	@override String get boundaries => '境界';
	@override String get currentLocation => '現在地';
	@override String noMatches({required Object text}) => '「${text}」に一致するものはありません';
	@override String picksAt({required num count, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${where}の参照コード: ${count}件',
	);
	@override String get startOperation => 'これらの参照コードでオペレーションを開始';
}

// Path: activitiesView
class _Translations$activitiesView$ja extends Translations$activitiesView$en {
	_Translations$activitiesView$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'アクティビティ';
	@override String get activitiesCountZero => 'アクティビティが選択されていません';
	@override String get activitiesCountOne => '1件のアクティビティ';
	@override String activitiesCountOther({required Object count}) => '${count}件のアクティビティ';
	@override String get empty => 'まだアクティビティがありません。下の「候補と検索」から追加してください';
	@override String get removeActivity => '削除';
	@override String openReferenceLink({required Object name}) => '${name}を開く';
	@override String get editActivity => 'アクティビティを編集';
	@override String get chooseLocation => '複数ある場所のうち、今いる場所を選択';
	@override String changeLocation({required Object location}) => '現在の場所: ${location}。場所を変更';
	@override String pickedLocation({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${location}（${count}ヶ所中）',
	);
	@override String get manageExtensions => '拡張機能を管理';
	@override String get manage => '管理';
	@override String activitiesTitle1({required Object first}) => 'アクティビティの種類: ${first}';
	@override String activitiesTitle2({required Object first, required Object second}) => 'アクティビティの種類: ${first}と${second}';
	@override String activitiesTitleMore({required Object first, required Object second, required Object more}) => 'アクティビティの種類: ${first}、${second}、さらに${more}件';
	@override String get reference => '参照コード';
	@override String get invalidReference => '無効';
	@override String get duplicateReference => '追加済み';
	@override late final _Translations$activitiesView$gpsOrReference$ja gpsOrReference = _Translations$activitiesView$gpsOrReference$ja._(_root);
	@override String get searchHint => '名前、参照コードなどで検索…';
	@override String get noSuggestions => '一致なし';
	@override String get noSuggestionsHint => '上の欄で参照コードの名前または番号を検索してください';
	@override String get noSuggestionsExample => '（例: 「trail」や「4556」）';
	@override String get allOptions => 'アクティビティの種類';
	@override String get determiningLocation => '現在地を特定中…\n近くの参照コードを探すため、GPSの測位を待っています';
	@override String get locationUnavailableTitle => '位置情報を利用できません';
	@override String get locationDeniedTitle => '位置情報の権限が拒否されました';
	@override String get locationBlockedTitle => '位置情報の権限がブロックされています';
	@override String get noNearbyReason => '近くの参照コードを特定できません';
	@override String locationManualHint({required Object icon}) => '${icon}をタップして場所を手動で入力するか、\n名前で参照コードを検索してください';
	@override String get locationGrantAction => '位置情報へのアクセスを許可';
	@override String get locationSettingsAction => '設定を開く';
	@override String get locationSettingsUnavailable => 'システム設定で位置情報へのアクセスを許可してください';
	@override String get locationGrantRefused => 'まだ位置情報を取得できません。システムに再度拒否されました';
	@override String get searchUnavailableTitle => 'アクティビティ検索を利用できません';
	@override String get searchUnavailableReason => 'アクティビティの拡張機能が検索に応答できませんでした。しばらくしてからもう一度お試しください。';
	@override String get emptySheet => '下の「候補と検索」から追加してください';
	@override String get exports => 'エクスポート';
	@override String get exportLogs => 'ログをエクスポート';
	@override String get tools => 'ツール';
	@override String get toolsTitle => 'オペレーションツール';
	@override String get operationDetails => 'オペレーション詳細';
	@override String get share => '共有';
	@override String get shareOperation => 'オペレーションを共有…';
	@override String get sharingOperation => '共有中…';
	@override String get sharedOperation => '共有オペレーション';
	@override String get operatorTitle => 'オペレーター';
	@override String get joinCode => '参加コード';
	@override String get joinCodeHint => '他の人はこのコードを使ってこのオペレーションに参加できます';
	@override String get joinCodeNotSynced => '未同期';
	@override String get joinCodeWaiting => 'このデバイスが同期されるとコードが届きます。';
	@override String get newJoinCode => '新しいコード';
	@override String get copyJoinCode => 'コードをコピー';
	@override String get copiedJoinCode => '参加コードをコピーしました';
	@override String get sharingAutoAdmit => '新しいリクエストをすべて「閲覧者」として承認';
	@override String get sharingAutoAdmitOn => '参加コードを知っている人は、確認なしで「閲覧者」として追加されます';
	@override String get sharingAutoAdmitOff => 'メンバーを1人ずつ手動で承認する必要があります';
	@override String get shareFailed => 'このオペレーションを共有できませんでした';
	@override String get sharingRequests => 'リクエスト';
	@override String get sharingMembers => 'メンバー';
	@override String get sharingRemoved => '削除済み';
	@override String sharingDevice({required Object id}) => 'デバイス#${id}';
	@override String sharingDeviceNamed({required Object id, required Object name}) => 'デバイス#${id} - ${name}';
	@override String get sharingViewer => '閲覧者';
	@override String get sharingLogger => '記録者';
	@override String get sharingEditor => '編集者';
	@override String get sharingManager => '管理者';
	@override String get sharingDecline => '拒否';
	@override String get sharingRemove => '削除';
	@override String get sharingLetBackIn => '参加を再許可';
	@override String get sharingRefusedTitle => 'メンバーは変更されていません';
	@override String get sharingRefusedText => 'このメンバーについての別の決定が先に行われました。';
	@override String get archive => 'アーカイブ';
	@override String get deleteOperation => 'オペレーションを削除';
	@override String get undeleteOperation => 'オペレーションを復元';
	@override String get alreadySelected => '選択済み';
	@override String get selected => '選択中';
	@override String pickPosition({required Object index, required Object count}) => '${index} / ${count}';
	@override String get previousPick => '前の候補';
	@override String get nextPick => '次の候補';
	@override String get retiredReference => '廃止済み';
	@override String enableExtension({required Object name}) => '${name}を有効化';
	@override String get enableExtensionHint => 'この拡張機能は検索に一致しますが、現在有効になっていません';
	@override String get enableExtensionForRefHint => 'この拡張機能はこのオペレーションの参照コードの1つを扱いますが、現在有効になっていません';
	@override String extensionNotRunning({required Object name}) => '${name}は実行されていません';
	@override String get extensionNotRunningHint => 'この拡張機能は無効になっています。詳細は拡張機能の設定をご覧ください';
	@override String installExtension({required Object name}) => '${name}をインストール';
	@override String get installExtensionHint => 'この拡張機能は検索に一致しますが、インストールされていません';
	@override String get onlyCatalogMatches => '一致なし\nカタログ内の一部の拡張機能には結果があるかもしれません。\n下の「アクティビティの種類」からインストールしてください。';
	@override String get setupUnavailable => 'このアクティビティの設定を読み込めませんでした。「管理」からもう一度お試しください';
	@override String get controlsUnavailableTitle => 'アクティビティの操作を利用できません';
	@override String get controlsUnavailableReason => '参照コードは安全に保存されていますが、現在は編集できません。';
	@override String get controlsUnavailableRetry => '再試行';
	@override String get onlyDisabledMatches => '一致なし\n利用可能な一部の拡張機能には結果があるかもしれません。\n下の「アクティビティの種類」で有効にしてください。';
	@override String get onlyNotRunningMatches => '一致なし\n結果があるかもしれない一部の拡張機能が実行されていません。\n下の「アクティビティの種類」をご覧ください。';
	@override String get mapToggle => '地図';
	@override String get searchToggle => '検索';
	@override String get addToOperation => 'オペレーションに追加';
	@override String get addToOperationShort => '追加';
	@override String get mapEmptyState => '地図に表示する結果がありません';
	@override String get mapEmptyStateHint => 'リストに戻るか、別のものを検索してください';
	@override String get integrations => '連携';
}

// Path: loggingControls
class _Translations$loggingControls$ja extends Translations$loggingControls$en {
	_Translations$loggingControls$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get timeUtc => '時刻（UTC）';
	@override String get timeInvalid => '時刻として認識できません: 0802または08:02のように入力してください';
	@override String get dateInvalid => '日付として認識できません: 2026-12-12または20261212のように入力してください';
	@override String get date => '日付';
	@override String get now => '現在';
	@override String get manualTimeSettings => '手動時刻';
	@override String get manualTimeIncrement => 'QSOごとの増分';
	@override String get manualTimeIncrementNone => 'なし';
	@override String manualTimeIncrementMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${count}分',
	);
	@override String get frequency => '周波数';
	@override String get mode => 'モード';
	@override String get theirCall => '相手のコール';
	@override String get noteField => 'ノート';
	@override String get todoField => 'To-do';
	@override String get sent => '送信';
	@override String get rcvd => '受信';
	@override String get more => 'もっと見る';
	@override String get revert => '元に戻す';
	@override String get undoDelete => '削除を元に戻す';
	@override String get restore => '復元';
	@override String get wipe => '消去';
	@override String get undo => '元に戻す';
	@override String get pendingDeleteTapWarning => 'このQSOを削除するには、もう一度ゴミ箱をタップしてください';
	@override String get pendingDeleteClickWarning => 'このQSOを削除するには、もう一度ゴミ箱をクリックしてください';
	@override String get deletedQsoWarning => '削除されたQSO';
	@override String pendingDeleteEventTapWarning({required Object kind}) => 'この${kind}を削除するには、もう一度ゴミ箱をタップしてください';
	@override String pendingDeleteEventClickWarning({required Object kind}) => 'この${kind}を削除するには、もう一度ゴミ箱をクリックしてください';
	@override String deletedEventWarning({required Object kind}) => '削除された${kind}';
	@override String get timeControl => '時間';
	@override String get radioControl => '無線機';
	@override String get powerControl => 'パワー';
	@override String get notesControl => 'ノート';
	@override String get operatorControl => 'オペレーター';
	@override String get operatorField => 'オペレーター';
	@override String stationCallsOnAir({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'コール${count}件',
	);
	@override String get editStationCalls => 'リストを編集';
	@override String get stationCallsTitle => 'ステーションコールサイン';
	@override String get stationCallsHint => 'ここで追加したコールは、次のコンタクトから有効になります。ここでコールを削除しても、そのコールで記録済みのコンタクトはそのまま残ります。';
	@override String get stationCallsAdd => 'コールサインを追加';
	@override String get stationCallsAddButton => '追加';
	@override String stationCallsRemove({required Object call}) => '${call}を削除';
	@override String stationSaveFailed({required Object error}) => 'オペレーターまたはステーションコールを変更できませんでした: ${error}';
	@override String get power => 'パワー';
	@override String get powerUnit => 'W';
	@override String get controlSettings => 'ロギング操作';
	@override String get spottingControl => 'スポッティング';
	@override String get spottingSelfControl => 'セルフスポッティング';
	@override String spotSelfAt({required Object freq}) => '${freq}でセルフスポット';
	@override String spotOtherAt({required Object call, required Object freq}) => '${call}を${freq}でスポット';
	@override String spotTooLate({required Object call}) => '${call}のスポットには遅すぎます';
	@override String get spotNoFreq => '最初に周波数を設定してください';
	@override String get selfSpotDisabled => 'セルフスポット無効';
	@override String get spotComment => 'コメント';
	@override String get spottingAutoControl => '自動再スポット';
	@override String spotAutoEvery({required Object minutes}) => '${minutes} 分ごとに再スポット';
	@override String spotAutoNext({required Object time}) => '${time}後に自動再スポット。停止しますか？';
	@override String spotAutoInMinutes({required Object minutes}) => '${minutes}分後に自動';
	@override String spotAutoInSeconds({required Object seconds}) => '${seconds}秒後に自動';
	@override String spotAutoInCount({required Object seconds}) => '${seconds}後に自動';
	@override String get spotAutoNotStarted => '自動再スポットは開始されませんでした: スポットを送信できませんでした';
	@override String get spotAutoMoved => '自動再スポットは開始されませんでした: スポット中に周波数が変わりました';
	@override String get spotAutoStopped => '自動再スポットを停止しました';
	@override String get spotAutoLeftFreq => '自動再スポットを停止しました: 周波数が変わりました';
	@override String get spotAutoNoFreq => '自動再スポットを停止しました: 無線機から周波数を取得できません';
	@override String get spotBusy => '別のスポットをまだ送信中です';
	@override String get bandOrFreqRequired => '記録する前に周波数またはバンドを設定してください';
	@override String get modeRequired => '記録する前にモードを選択してください';
	@override String get localSpotNeedsFrequency => 'ローカルスポットには周波数が必要です';
	@override String get localSpotNeedsLiveTime => 'ローカルスポットは現在時刻のときにのみ作成されます';
	@override String get localSpotsOff => 'ローカルスポットは設定 › スポッティングでオフになっています';
	@override String incompleteExchange({required Object fields}) => '${fields}を入力するか、コピーできなかった箇所に「?」を入れてください';
	@override String incompleteExchangeShift({required Object fields}) => '${fields}を入力するか、コピーできなかった箇所に「?」を入れてください。Shift+Enterでそのまま記録します';
	@override String get missingBand => 'バンドなし';
	@override String get missingMode => 'モードなし';
	@override String saveFailed({required Object error}) => '保存できませんでした: ${error}';
	@override String deleteFailed({required Object error}) => '削除できませんでした: ${error}';
	@override String slideNotLogged({required Object call, required Object reason}) => '${call}は記録されませんでした。${reason}';
	@override String slideNotLoggedPlain({required Object call}) => '${call}は記録されませんでした';
	@override String get slideNoCall => 'スポットは記録されませんでした: コールサインがありません';
	@override String get slideEditOpen => '編集中のコンタクトがあります';
	@override String get slideEntryInProgress => 'ロギングパネルに入力中の内容があります';
	@override late final _Translations$loggingControls$info$ja info = _Translations$loggingControls$info$ja._(_root);
}

// Path: formChrome
class _Translations$formChrome$ja extends Translations$formChrome$en {
	_Translations$formChrome$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get untitled => '（無題）';
	@override String get showMore => 'さらに表示';
	@override String get showAll => 'すべて表示';
	@override String get showFewer => '表示を減らす';
	@override String get defaults => 'デフォルト';
	@override String get search => '検索';
	@override String get clear => 'クリア';
	@override String get openPage => 'ページを開く';
	@override String get connected => '接続済み';
	@override String get notConnected => '未接続';
	@override String get manage => '管理';
	@override String get connect => '接続';
	@override String get formTitle => 'フォーム';
	@override String addItem({required Object label}) => '${label}を追加';
	@override String editItem({required Object label}) => '${label}を編集';
	@override String multiselectStatus({required Object total, required Object shown, required Object selected}) => '${total}件中${shown}件を表示（${selected}件を選択中）';
	@override String validationError({required Object error}) => '検証エラー: ${error}';
	@override String transformationError({required Object error}) => '変換エラー: ${error}';
	@override String get notANumber => '数値ではありません';
	@override String actionError({required Object error}) => 'エラー: ${error}';
	@override String get removeItem => '削除';
	@override String deleteItemTitle({required Object name}) => '${name}を削除しますか？';
	@override String get storageUnavailable => 'ログイン情報を利用できません';
	@override String get notSaved => '未保存: この変更を保存できませんでした';
}

// Path: qsoEditForm
class _Translations$qsoEditForm$ja extends Translations$qsoEditForm$en {
	_Translations$qsoEditForm$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'QSOを編集';
	@override String get operatorCall => 'オペレーター';
	@override String get position => 'ポジション';
	@override String get ourGrid => '自局のグリッド';
	@override String get theirName => '名前';
	@override String get theirGrid => 'グリッド';
	@override String get theirState => '州';
	@override String get band => 'バンド';
	@override String get notes => 'ノート';
	@override String get sectionQso => 'QSO';
	@override String get sectionTheir => '相手の情報';
	@override String get sectionOur => '自局の情報';
	@override String get sectionNotes => 'ノート';
	@override String get theirCity => '都市';
	@override String get theirCounty => '郡';
	@override String get theirEntity => 'エンティティ';
	@override String get theirCqZone => 'CQゾーン';
	@override String get theirItuZone => 'ITUゾーン';
	@override String get theirArrlSection => 'ARRLセクション';
	@override String get theirLat => '緯度';
	@override String get theirLon => '経度';
	@override String get theirPower => '相手のパワー';
}

// Path: qsoList
class _Translations$qsoList$ja extends Translations$qsoList$en {
	_Translations$qsoList$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get empty => 'まだQSOがありません。誰かと交信しましょう！';
	@override String get bandOrModeWarning => 'バンドとモードが正しいか確認してください';
	@override String get today => '今日';
	@override String get yesterday => '昨日';
	@override String get tomorrow => '明日';
	@override late final _Translations$qsoList$find$ja find = _Translations$qsoList$find$ja._(_root);
}

// Path: loggingPanel
class _Translations$loggingPanel$ja extends Translations$loggingPanel$en {
	_Translations$loggingPanel$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get stats => 'オペレーションの統計';
	@override String get scoring => 'スコア';
	@override String get duplicates => '重複';
}

// Path: fyi
class _Translations$fyi$ja extends Translations$fyi$en {
	_Translations$fyi$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String swrAlert({required Object swr}) => 'SWRが高い ${swr}';
	@override String swrWarning({required Object swr}) => 'SWR ${swr}';
	@override String respotIn({required Object seconds}) => '${seconds}秒後に再スポット';
	@override String spottedBy({required Object spotter}) => '${spotter}がスポット';
	@override String spottedByOn({required Object spotter, required Object freq}) => '${spotter}が${freq}でスポット';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
}

// Path: callInfo
class _Translations$callInfo$ja extends Translations$callInfo$en {
	_Translations$callInfo$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get qrz => 'QRZ';
	@override String get showImage => '画像を表示';
	@override String loadPhotoFrom({required Object host}) => '${host}から写真を読み込む';
	@override String get imageUnavailable => '写真を利用できません';
	@override String get photo => '写真';
	@override String get notes => 'ノート';
	@override String distanceTo({required Object distance}) => '${distance} →';
	@override String distanceBearingTo({required Object distance, required Object bearing}) => '${distance}（${bearing}°）→';
	@override String distanceBearingsTo({required Object distance, required Object bearing, required Object reverse}) => '${distance}（${bearing}° / ${reverse}°）→';
	@override String distanceAway({required Object distance}) => '${distance} 離れた所';
	@override String distanceBearingAway({required Object distance, required Object bearing}) => '${distance}（${bearing}°）離れた所';
	@override String distanceBearingsAway({required Object distance, required Object bearing, required Object reverse}) => '${distance}（${bearing}° / ${reverse}°）離れた所';
	@override String get awayPortable => 'ポータブル';
	@override String get awayMobile => 'モービル';
	@override String get awayMaritimeMobile => 'マリタイムモービル';
	@override String get awayAeronauticalMobile => 'エアロノーティカルモービル';
	@override String get awayParachuteMobile => 'パラシュートモービル';
	@override String withAway({required Object place, required Object away}) => '${place}（${away}）';
	@override String get thisOpCountOne => '現在のオペレーションでのQSO数: 1 QSO';
	@override String thisOpCountOther({required Object count}) => '現在のオペレーションでのQSO数: ${count} QSO';
	@override String get otherOpsCountOne => '他のオペレーションでのQSO数: 1 QSO';
	@override String otherOpsCountOther({required Object count}) => '他のオペレーションでのQSO数: ${count} QSO';
	@override String andMore({required Object count}) => '…さらに${count}件';
	@override String withCall({required Object call}) => '${call}と共に';
	@override String fromOperation({required Object where}) => '${where}から';
	@override late final _Translations$callInfo$history$ja history = _Translations$callInfo$history$ja._(_root);
}

// Path: settings
class _Translations$settings$ja extends Translations$settings$en {
	_Translations$settings$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '設定';
	@override String get language => '言語';
	@override String languageSystem({required Object language}) => 'システム設定に従う（${language}）';
	@override late final _Translations$settings$theme$ja theme = _Translations$settings$theme$ja._(_root);
	@override late final _Translations$settings$themeDescription$ja themeDescription = _Translations$settings$themeDescription$ja._(_root);
	@override String get fontScale => 'フォントサイズ';
	@override late final _Translations$settings$fontScaleOpts$ja fontScaleOpts = _Translations$settings$fontScaleOpts$ja._(_root);
	@override late final _Translations$settings$keepDeviceAwake$ja keepDeviceAwake = _Translations$settings$keepDeviceAwake$ja._(_root);
	@override String get layoutDensity => 'レイアウト密度';
	@override late final _Translations$settings$layoutDensityOpts$ja layoutDensityOpts = _Translations$settings$layoutDensityOpts$ja._(_root);
	@override String layoutDensityClamped({required Object effective}) => 'ウィンドウの高さが足りないため、${effective}を使用しています';
	@override String get layoutDensityAtLimit => 'これが限界です';
	@override String get distanceUnits => '距離の単位';
	@override late final _Translations$settings$distanceUnitsOpts$ja distanceUnitsOpts = _Translations$settings$distanceUnitsOpts$ja._(_root);
	@override String get userInterface => 'ユーザーインターフェース';
	@override late final _Translations$settings$logging$ja logging = _Translations$settings$logging$ja._(_root);
	@override late final _Translations$settings$catServer$ja catServer = _Translations$settings$catServer$ja._(_root);
	@override late final _Translations$settings$cluster$ja cluster = _Translations$settings$cluster$ja._(_root);
	@override late final _Translations$settings$spotting$ja spotting = _Translations$settings$spotting$ja._(_root);
	@override late final _Translations$settings$radio$ja radio = _Translations$settings$radio$ja._(_root);
	@override late final _Translations$settings$help$ja help = _Translations$settings$help$ja._(_root);
	@override late final _Translations$settings$exports$ja exports = _Translations$settings$exports$ja._(_root);
	@override late final _Translations$settings$assistants$ja assistants = _Translations$settings$assistants$ja._(_root);
	@override late final _Translations$settings$agentLink$ja agentLink = _Translations$settings$agentLink$ja._(_root);
	@override late final _Translations$settings$extensionSections$ja extensionSections = _Translations$settings$extensionSections$ja._(_root);
	@override late final _Translations$settings$map$ja map = _Translations$settings$map$ja._(_root);
	@override late final _Translations$settings$integrations$ja integrations = _Translations$settings$integrations$ja._(_root);
	@override late final _Translations$settings$linkSenders$ja linkSenders = _Translations$settings$linkSenders$ja._(_root);
	@override late final _Translations$settings$privacy$ja privacy = _Translations$settings$privacy$ja._(_root);
	@override String get operatorCall => 'オペレーターのコールサイン';
	@override late final _Translations$settings$sync$ja sync = _Translations$settings$sync$ja._(_root);
	@override late final _Translations$settings$peers$ja peers = _Translations$settings$peers$ja._(_root);
	@override String get developerMode => '開発者モード';
	@override late final _Translations$settings$supporter$ja supporter = _Translations$settings$supporter$ja._(_root);
	@override late final _Translations$settings$syncPanel$ja syncPanel = _Translations$settings$syncPanel$ja._(_root);
	@override late final _Translations$settings$accounts$ja accounts = _Translations$settings$accounts$ja._(_root);
	@override late final _Translations$settings$station$ja station = _Translations$settings$station$ja._(_root);
	@override late final _Translations$settings$offlineData$ja offlineData = _Translations$settings$offlineData$ja._(_root);
	@override late final _Translations$settings$profiles$ja profiles = _Translations$settings$profiles$ja._(_root);
	@override late final _Translations$settings$search$ja search = _Translations$settings$search$ja._(_root);
	@override late final _Translations$settings$developer$ja developer = _Translations$settings$developer$ja._(_root);
	@override late final _Translations$settings$about$ja about = _Translations$settings$about$ja._(_root);
	@override late final _Translations$settings$credits$ja credits = _Translations$settings$credits$ja._(_root);
	@override late final _Translations$settings$panels$ja panels = _Translations$settings$panels$ja._(_root);
	@override String get showMoreSettings => 'さらに多くの設定を表示';
	@override String get gridPrecision => 'グリッドの精度';
	@override late final _Translations$settings$gridPrecisionOpts$ja gridPrecisionOpts = _Translations$settings$gridPrecisionOpts$ja._(_root);
	@override late final _Translations$settings$gridPrecisionDescription$ja gridPrecisionDescription = _Translations$settings$gridPrecisionDescription$ja._(_root);
	@override late final _Translations$settings$systemLists$ja systemLists = _Translations$settings$systemLists$ja._(_root);
}

// Path: commands
class _Translations$commands$ja extends Translations$commands$en {
	_Translations$commands$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get enableSyncFirst => '先に設定で同期を有効にしてください。';
	@override String get fullResyncStarted => '完全な再同期を開始しました。ローカルデータは先にバックアップ済みです。';
	@override String noDataFilesMatched({required Object target}) => '「${target}」に一致するデータファイルはありません。';
	@override String reloadFailed({required Object error}) => '再読み込みに失敗しました: ${error}';
	@override String get reloadingAll => 'すべてのデータファイルを再読み込み中…';
	@override String reloadingTarget({required Object target}) => '${target}のデータファイルを再読み込み中…';
	@override String get updatingAllDataFiles => 'すべてのデータファイルの更新を確認中…';
	@override String updatingDataFiles({required Object names}) => '${names}の更新を確認中…';
	@override String updateDataFilesFailed({required Object error}) => '更新に失敗しました: ${error}';
	@override String get appUpdatesNotChecked => 'このビルドはアップデートを確認しません';
	@override String get appUpToDate => 'アプリは最新です';
	@override String get appUpdateCheckFailed => 'アプリのアップデートを確認できませんでした';
	@override String get appUpdateNotOpened => 'アップデートが利用可能ですが、ストアのページを開けませんでした';
	@override String get noCatalogExtensions => 'カタログからインストールした拡張機能はありません';
	@override String get extensionCheckFailed => '拡張機能カタログに接続できませんでした';
	@override String get extensionCheckUnderWay => '拡張機能カタログをすでに確認中です。少ししてからもう一度お試しください';
	@override String get extensionsUpToDate => '拡張機能は最新です';
	@override String extensionsReplaced({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'インストール済みの拡張機能${count}件が置き換えられました。それぞれのお知らせをご覧ください',
	);
	@override String extensionUpdatesFound({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '拡張機能のアップデートが${count}件見つかりました',
	);
	@override String unknownExperiment({required Object token}) => '不明な実験「${token}」';
	@override String experimentEnabled({required Object name}) => '${name}を有効にしました';
	@override String experimentDisabled({required Object name}) => '${name}を無効にしました';
	@override String get sentryTestSent => 'テスト用のエラー報告をSentryに送信しました';
	@override String get idleMetricsEnabled => 'ステータスバーのアイドル指標を有効にしました';
	@override String get idleMetricsDisabled => 'アイドル指標を無効にしました';
	@override String get sentryTestLocalOnly => 'このビルドではSentryが無効です。テストエラーはローカルにのみ記録されました';
	@override String get noOperationOpen => 'このコマンドを使うには、オペレーションを開いている必要があります';
	@override String get notInChasing => 'チェイスはどのオペレーションにも属さずにログするため、そのコマンドで変更できるものはありません';
	@override String get operatorNotInChasing => 'チェイスはどのオペレーションにも属さずにログします：オペレーターはチェイス用ステーションで設定してください';
	@override String unknownSegmentKind({required Object kind}) => '「${kind}」をマークする方法が分かりません';
	@override String goUnavailable({required Object place}) => '${place}はこのアプリで有効になっていません';
	@override String goUnknown({required Object to}) => '「${to}」への移動方法が分かりません';
	@override String get goBlocked => '先に開いているダイアログを閉じてください';
	@override String get operationAlreadyStarted => 'このオペレーションにはすでに開始マーカーがあります';
	@override String get couldNotOpenLocation => '休憩を追加しましたが、場所の画面を開けませんでした';
	@override String get noTestOperations => '完全削除するテストオペレーションはありません';
	@override String get purgeTestsUnavailable => 'PURGETESTSには確認ダイアログの表示が必要ですが、ここでは利用できません';
	@override String get syncAllUnavailable => 'SYNCALLには確認ダイアログの表示が必要ですが、ここでは利用できません';
	@override String testOperationsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${count}件のテストオペレーションを完全削除しました',
	);
	@override String purgeTestsSomeFailed({required Object total, required Object purged}) => '${total}件中${purged}件のテストオペレーションを完全削除しました。残りは失敗しました。もう一度PURGETESTSをお試しください';
	@override String testContactsPurged({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'オペレーションに属さないテストコンタクト${count}件を完全削除しました',
	);
	@override String get purgeTestsContactsFailed => 'テストオペレーションは完全削除しましたが、オペレーションに属さないテストコンタクトの完全削除に失敗しました。もう一度PURGETESTSをお試しください';
	@override String get purgeTestsNothingToDo => '完全削除したものはありません';
	@override String receivedPurgesSomeFailed({required Object total, required Object removed}) => '${total}件中${removed}件のテストオペレーションを削除しました。残りは失敗しました。もう一度「確認」をお試しください';
	@override String get receivedPurgesFailed => 'それらのテストオペレーションを削除できませんでした。もう一度「確認」をお試しください';
	@override String receivedPurgesPending({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${count}件のテストオペレーションが別のデバイスで削除されました',
	);
	@override String get receivedPurgesReview => '確認';
	@override String get settingOn => 'オン';
	@override String get settingOff => 'オフ';
	@override String get settingEmpty => '（空）';
	@override String get settingSecretSet => '（設定済み）';
	@override String get settingSecretUnset => '（未設定）';
	@override String settingSelectedCount({required Object count}) => '${count}件選択中';
	@override String get settingExpectsOnOff => 'onまたはoff';
	@override String settingExpectsOneOf({required Object choices}) => '次のいずれか: ${choices}';
	@override String get settingExpectsNumber => '数値';
	@override String settingVanished({required Object label}) => '「${label}」は利用できなくなりました';
	@override String get noCwKeyer => 'CWをキーイングできる無線機が接続されていません';
	@override String get noKeyer => 'CWのキーイングやボイスメモリーの再生ができる無線機が接続されていません';
	@override String get keyerNeedsOperation => 'CWキーヤーを使うにはオペレーションを開いてください';
	@override String get esmExperimentOff => '「Enterでメッセージ送信」はオフです。EXP ESMでオンにしてください';
	@override String cwSending({required Object text}) => 'CW送信中: ${text}';
	@override String cwMessageError({required Object n, required Object error}) => 'CWメッセージF${n}: ${error}';
	@override String cwMessageNotRendered({required Object n}) => 'CWメッセージF${n}は送信されませんでした: 拡張機能の準備ができていません';
	@override String voiceMessageError({required Object n, required Object error}) => '電話メッセージM${n}: ${error}';
	@override String get voiceMessageNotRendered => '拡張機能の準備ができていません';
	@override String so2rRadioCannotKey({required Object radio}) => '送信されませんでした: 無線機${radio}はそれをキーイングできません';
	@override String opStyleUnknown({required Object opStyle}) => '運用スタイルではありません: ${opStyle}';
	@override String get opStyleTrackingOff => 'Run/S&Pの追跡はオフです。設定 › ロギングでオンにしてください';
	@override String get opStyleNeedsOperation => 'RunまたはS&Pを設定するには、オペレーションを開いてください';
	@override String get so2rNoRadioB => '送信されませんでした: このセットからキーイングするには、ステーション設定で無線機Bを選択してください';
	@override String get swapExperimentOff => 'SO2Rはオフです。EXP SO2Rでオンにしてください';
	@override String get swapNeedsOperation => '無線機を入れ替えるには、オペレーションを開いてください';
	@override String get swapNoRadioB => '入れ替えませんでした: ステーション設定で無線機Bを選択してください';
	@override String get swapEditing => '入れ替えませんでした: 先にコンタクトの編集を終えてください';
	@override String swapOnAir({required Object radio}) => '入れ替えませんでした: 無線機${radio}が送信中です';
	@override String swapKeyerBusy({required Object radio}) => '入れ替えませんでした: 無線機${radio}に送信中または送信待ちのメッセージがあります';
	@override String get swapLocked => '入れ替えませんでした: このオペレーションは現在変更できません';
	@override String get swapDone => '無線機AとBを入れ替えました';
	@override String swapNotConnected({required Object radio}) => '入れ替えましたが、無線機${radio}は未接続のため切り替わりませんでした';
	@override String get swapNoneConnected => '入れ替えましたが、どちらの無線機も未接続のため、どちらも切り替わりませんでした';
	@override String get swapSplitDone => 'AとBを入れ替えました';
	@override String get swapSplitOnAir => '入れ替えませんでした: 無線機が送信中です';
	@override String get swapNothing => '入れ替えるものがありません: スプリットはオフです';
	@override String settingNotStored({required Object label}) => '「${label}」はその値を受け付けませんでした';
}

// Path: commandDialog
class _Translations$commandDialog$ja extends Translations$commandDialog$en {
	_Translations$commandDialog$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get hint => 'コールサインを検索、またはコマンドを入力';
	@override String noResults({required Object text}) => '「${text}」に一致するものはありません';
	@override String get sectionCommands => 'コマンド';
	@override String get sectionGoTo => '移動';
	@override String get sectionOperations => 'オペレーション';
	@override String get goHome => 'ホーム';
	@override String get goSettings => '設定';
	@override String get goNewOperation => '新しいオペレーション';
	@override String get sectionSuggestions => '試してみる';
	@override String get lookingUp => 'コールサインを検索中…';
	@override String get blockedByPane => 'パネルやダイアログが開いている間はコマンドを使用できません';
}

// Path: sets
class _Translations$sets$ja extends Translations$sets$en {
	_Translations$sets$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get newFolder => '新しいフォルダー';
	@override String get deleteFolder => 'フォルダーを削除';
	@override String deleteFolderConfirm({required Object name}) => 'フォルダー「${name}」を削除しますか？中身は1つ上の階層に移動します。';
	@override String get rename => '名前を変更';
	@override String get duplicate => '複製';
	@override String duplicateName({required Object name}) => '${name}のコピー';
	@override String duplicateFailed({required Object name, required Object error}) => '${name}を複製できませんでした: ${error}';
	@override String get moveTo => '移動先…';
	@override String moveTitle({required Object name}) => '${name}の移動先';
	@override String get topLevel => '最上位';
	@override String get export => 'エクスポート…';
	@override String get import => 'インポート…';
	@override String get delete => '削除…';
	@override String get deleteSet => 'セットを削除';
	@override String deleteConfirm({required Object name}) => '${name}を削除しますか？この操作は元に戻せません。';
	@override String deleteFailed({required Object name, required Object error}) => '${name}を削除できませんでした: ${error}';
	@override String get inUse => '使用中';
	@override String actions({required Object name}) => '${name}の操作';
	@override String get empty => '空のフォルダー';
	@override String exported({required Object location}) => '${location}に保存しました';
	@override String exportedNamed({required Object names}) => '${names}を保存しました';
	@override String exportFailed({required Object error}) => 'エクスポートできませんでした: ${error}';
	@override String importPickerFailed({required Object error}) => 'ファイルを開けませんでした: ${error}';
	@override String importFailed({required Object filename, required Object error}) => '${filename}をインポートできませんでした: ${error}';
	@override String imported({required Object name}) => '${name}をインポートしました';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename}はこのアプリで読み込めるセットではありません: ${problem}';
	@override String get problemUnreadable => 'セットファイルではありません';
	@override String get problemWrongKind => '別の種類のセットが入っています';
	@override String get problemNewerVersion => 'より新しいバージョンのアプリで作成されています';
	@override String get problemMalformed => '一部が破損しています';
	@override String get extensionsFolder => '拡張機能';
	@override String offeredLocked({required Object name, required Object extension, required Object manage}) => '${name}は拡張機能「${extension}」が提供しています。\n変更するには、「${manage}」で複製して、そのコピーを使ってください。';
	@override String importedWithProblems({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${name}をインポートしましたが、${n}件の問題があります',
	);
	@override String get problems => '問題…';
	@override String problemsTitle({required Object name}) => '${name}の問題';
	@override String problemCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${n}件の問題',
	);
}

// Path: themes
class _Translations$themes$ja extends Translations$themes$en {
	_Translations$themes$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get label => 'カラーテーマ';
	@override String get title => 'テーマ';
	@override String get manage => 'テーマを管理…';
	@override String get builtIn => 'Ham2K';
	@override String get starterName => 'マイテーマ';
	@override String get fileLabel => 'Ham2Kテーマ';
	@override String get fileStem => 'テーマ';
	@override String get missing => 'このテーマはこのデバイスにありません';
	@override late final _Translations$themes$modeFixed$ja modeFixed = _Translations$themes$modeFixed$ja._(_root);
	@override String get replaceTitle => 'テーマを置き換える';
	@override String replaceText({required Object name}) => '${name}はすでにあります。このファイルで置き換えますか？それとも両方残しますか？';
	@override String get replace => '置き換える';
	@override String get keepBoth => '両方残す';
	@override String get allLayouts => 'すべてのレイアウトのカラーテーマ';
	@override String get overrideOption => '上書き…';
	@override String get overrideEdit => '上書きを編集…';
	@override String overrideTitle({required Object name}) => '${name}のテーマ上書き';
	@override String get overrideColors => '色';
	@override String get overrideColorsHelp => '上で選択したテーマとモードに重ねて、テーマファイルと同じ書き方で色を設定、調整します。';
	@override String get overrideUnreadable => 'このテキストは上書きとして読み取れません。';
}

// Path: keyboardShortcuts
class _Translations$keyboardShortcuts$ja extends Translations$keyboardShortcuts$en {
	_Translations$keyboardShortcuts$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'キーボードショートカット';
	@override String get description => 'キー割り当てをカスタマイズ';
	@override String get search => 'コマンドとキーを検索';
	@override late final _Translations$keyboardShortcuts$sets$ja sets = _Translations$keyboardShortcuts$sets$ja._(_root);
	@override String get resetAll => 'すべてリセット';
	@override String get resetAllTitle => 'すべてのショートカットをリセットしますか？';
	@override String get resetAllBody => 'すべてのコマンドがデフォルトのキーに戻り、入力したコマンドに割り当てたキーは削除されます。';
	@override String get resetAllKeepsMidi => 'コマンドに割り当てたMIDIコントロールはそのまま残ります。';
	@override String get reset => 'リセット';
	@override String get noKey => 'キーなし';
	@override String get changed => '変更済み';
	@override String conflict({required Object keys, required Object commands}) => '${keys}は${commands}にも割り当てられています';
	@override String get groupApp => 'アプリ';
	@override String get groupKeying => 'キーイング';
	@override String get groupStation => 'ステーション';
	@override String get groupLogging => 'ロギング';
	@override String get groupCommands => 'コマンド';
	@override String get groupFixed => '固定キー';
	@override String get contextApp => 'どこでも';
	@override String get contextLogView => 'オペレーション、チェイス、ログの各ビュー';
	@override String get contextOperation => 'オペレーションビューでCAT無線機をキーイングするとき';
	@override String get contextLogging => 'ロギングパネル内';
	@override String get contextStation => 'オペレーションビューとチェイスビュー';
	@override String get addCommand => 'コマンドを追加…';
	@override String unknownCommand({required Object command}) => '不明なコマンド: ${command}';
	@override late final _Translations$keyboardShortcuts$command$ja command = _Translations$keyboardShortcuts$command$ja._(_root);
	@override late final _Translations$keyboardShortcuts$fixed$ja fixed = _Translations$keyboardShortcuts$fixed$ja._(_root);
	@override late final _Translations$keyboardShortcuts$editor$ja editor = _Translations$keyboardShortcuts$editor$ja._(_root);
	@override late final _Translations$keyboardShortcuts$file$ja file = _Translations$keyboardShortcuts$file$ja._(_root);
	@override late final _Translations$keyboardShortcuts$modifier$ja modifier = _Translations$keyboardShortcuts$modifier$ja._(_root);
	@override late final _Translations$keyboardShortcuts$platform$ja platform = _Translations$keyboardShortcuts$platform$ja._(_root);
}

// Path: expiredBuild
class _Translations$expiredBuild$ja extends Translations$expiredBuild$en {
	_Translations$expiredBuild$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'このビルドは期限切れです';
	@override String get body => 'ham2k.comにアクセスして、新しいバージョンを入手してください。';
	@override String get visit => 'ham2k.comを開く';
	@override String get dismiss => 'このまま続行';
}

// Path: staleness
class _Translations$staleness$ja extends Translations$staleness$en {
	_Translations$staleness$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get codePushFloorTitle => '重要なアップデートが適用待ちです';
	@override String get codePushFloorBody => 'このバージョンには、まだ適用されていない修正があります。';
	@override String get restartToApply => '適用するにはアプリを再起動してください。';
	@override String get quitAndReopen => '適用するには、アプリを終了してもう一度開いてください。';
	@override String get reopenToApply => '適用するには、アプリを閉じてもう一度開いてください。';
	@override String get ignoreForNow => '今は無視';
}

// Path: spotting
class _Translations$spotting$ja extends Translations$spotting$en {
	_Translations$spotting$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get noQsoYet => 'スポットするQSOがまだ記録されていません。';
	@override String get setFrequencyFirst => '最初に周波数を設定してください。';
	@override String get nothingToSpot => 'スポットするものがありません。ここでスポッティングできる拡張機能がありません。';
	@override String noSuchSource({required Object source, required Object sources}) => '「${source}」に一致するスポットソースがありません。インストール済み: ${sources}。';
	@override String sourceNotOffered({required Object source, required Object sources}) => '「${source}」はここではスポッティングできません。利用可能: ${sources}。';
	@override String selfSpotTo({required Object sources}) => '${sources}にセルフスポットしますか？';
	@override String selfSpotToWithComment({required Object comment, required Object sources}) => '「${comment}」を付けて${sources}にセルフスポットしますか？';
	@override String selfSpottingTo({required Object sources}) => '${sources}にセルフスポット中…';
	@override String selfSpottingToComment({required Object sources, required Object comment}) => '${sources}にセルフスポット中: ${comment}';
	@override String spotLastTo({required Object sources}) => '最後に記録したQSOを${sources}にスポットしますか？';
	@override String spotLastToWithComment({required Object comment, required Object sources}) => '「${comment}」を付けて、最後に記録したQSOを${sources}にスポットしますか？';
	@override String spottingLastTo({required Object sources}) => '最後のQSOを${sources}にスポット中…';
	@override String spottingLastToComment({required Object sources, required Object comment}) => '最後のQSOを${sources}にスポット中: ${comment}';
	@override String spotCallTo({required Object call, required Object sources}) => '${call}を${sources}にスポットしますか？';
	@override String spotCallToWithComment({required Object comment, required Object call, required Object sources}) => '「${comment}」を付けて${call}を${sources}にスポットしますか？';
	@override String spottingCallTo({required Object call, required Object sources}) => '${call}を${sources}にスポット中…';
	@override String spottingCallToComment({required Object call, required Object sources, required Object comment}) => '${call}を${sources}にスポット中: ${comment}';
	@override String get incompleteCall => '入力途中のコールはスポットできません。先にコールサインを最後まで入力してください。';
	@override String notACall({required Object call}) => '${call}はコールサインではないため、スポットできません。';
	@override String get needsLiveTime => 'スポットできるのは、現在時刻のときだけです。';
	@override String spotFailed({required Object source, required Object message}) => '${source}でのスポットに失敗しました: ${message}';
	@override String get unknownError => '不明なエラー';
	@override String get notSent => 'スポットは送信されませんでした。';
	@override String get allSkipped => 'スポットは送信されませんでした: すべてのスポットソースがスキップしました。';
	@override String get notRefreshedOffline => '接続がないため、スポットは更新されませんでした';
	@override String get noDestination => 'スポットは送信されませんでした: 受け付ける投稿先がありません。スポッティング設定の「投稿先」を確認してください。';
	@override String get noAutoDestination => '自動再スポットを受け付ける投稿先がありません。スポッティング設定の「投稿先」を確認してください。';
}

// Path: dataFiles
class _Translations$dataFiles$ja extends Translations$dataFiles$en {
	_Translations$dataFiles$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get downloading => 'ダウンロード中…';
	@override String get upToDate => 'すでに最新です';
	@override String downloadFailedTitle({required Object name}) => '${name}をダウンロードできませんでした';
	@override String get downloadFailedWebHint => 'ネットワークの問題か、このリンクのホストがブラウザーからの直接ダウンロードに対応していない可能性があります。デスクトップ版またはモバイル版のアプリか、別のホスティング先をお試しください。';
	@override String get downloadTimedOut => 'サーバーの応答に時間がかかりすぎました。後でもう一度お試しください。';
	@override String downloadServerError({required Object host, required Object status}) => '${host}がエラーを返しました（HTTP ${status}）。後でもう一度お試しください。';
	@override String downloadNotAvailable({required Object host, required Object status}) => '${host}はこのファイルを提供できませんでした（HTTP ${status}）。アドレスが今も正しいか確認してください。';
	@override String downloadRefused({required Object host}) => '${host}は、この拡張機能がダウンロードを許可されているアドレスではありません。';
	@override String downloadNotADatabase({required Object host}) => '${host}はファイル以外のものを返しました。多くの場合、Wi-Fiネットワークのログインページです。オンラインになってからもう一度お試しください。';
	@override String n1mmHistoryNoMatch({required Object stem}) => 'N1MMには${stem}のコールヒストリーファイルがありません。';
	@override String n1mmHistoryUnavailable({required Object stem}) => 'N1MMから${stem}のコールヒストリーをダウンロードできませんでした。後でもう一度お試しください。';
	@override String processingFailedTitle({required Object name}) => '${name}を処理できませんでした';
	@override String importTooSmall({required Object existing, required Object imported}) => 'ダウンロードしたデータには、このデバイスにある${existing}件のレコードのうち${imported}件しか含まれていなかったため、含まれていないレコードはそのまま残しました。設定 › オフラインデータで更新すると、そのまま受け入れます。';
	@override String importedRecords({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${label}のレコードを${count}件インポートしました。',
	);
	@override String importedData({required Object label}) => '${label}のデータをインポートしました。';
	@override String get cleanedUpTitle => '拡張機能のデータを整理しました';
	@override String removedData({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'インストールされなくなった拡張機能のデータファイル${count}件分のデータを削除しました。',
	);
	@override String recordsProgress({required Object end, required Object total}) => '${end} / ${total}レコード';
	@override String recordsSoFar({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${count}レコード',
	);
	@override String get definitionUnavailable => 'ファイルの提供元から定義を取得できませんでした。拡張機能が再起動中か、設定に誤りがある可能性があります。しばらくしてからもう一度お試しください。';
}

// Path: updates
class _Translations$updates$ja extends Translations$updates$en {
	_Translations$updates$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get updateAvailable => 'アップデートが利用可能';
	@override String newVersionAvailable({required Object version}) => '新しいバージョン（${version}）が利用可能です。';
	@override String get getIt => '入手';
	@override String get ok => 'OK';
	@override String get updateReady => 'アップデートの準備完了';
	@override String get restartToApply => 'アップデートをダウンロードしました。適用するには再起動してください。';
	@override String get appliesNextLaunch => 'アップデートをダウンロードしました。次回アプリを開いたときに適用されます。';
	@override String get restartNow => '今すぐ再起動';
	@override String get reloadToUpdate => 'このページの新しいバージョンが利用可能です。再読み込みして入手してください。';
	@override String get reloadNow => '今すぐ再読み込み';
	@override String get checkForUpdates => 'アップデートを確認';
	@override String get checkingForUpdates => 'アップデートをチェック中…';
	@override String get upToDate => '最新です';
	@override String get checkFailed => 'アップデートを確認できませんでした';
	@override String get automaticChecks => '自動的に確認';
	@override String get automaticChecksDescription => '次回アプリを起動したときから、バックグラウンドで新しいバージョンを確認します';
}

// Path: extensionService
class _Translations$extensionService$ja extends Translations$extensionService$en {
	_Translations$extensionService$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get runtimeNotReady => '拡張機能ランタイムの準備ができていません。';
	@override String testFailed({required Object error}) => 'テストに失敗しました: ${error}';
	@override String connectedAs({required Object identity}) => '${identity}として接続済み';
	@override String get invalidFieldConfiguration => '無効なフィールド設定';
	@override String get invalidValue => '無効な値';
	@override String validationError({required Object error}) => '検証エラー: ${error}';
	@override String actionFailed({required Object error}) => '操作に失敗しました: ${error}';
	@override String get commandFailed => 'コマンドの実行に失敗しました';
	@override String commandMayNotChangeSettings({required Object name}) => '${name}は設定を変更できません: インストール時にその権限を求めていません';
	@override String commandMayNotControlRadio({required Object name}) => '${name}は無線機を制御できません: インストール時にその権限を求めていません';
	@override String commandDeveloperOnly({required Object name}) => '${name}はそのコマンドを実行できません: アプリ自体の開発者コマンドです';
	@override String changedSetting({required Object name, required Object setting, required Object value}) => '${name}が${setting}を${value}に設定しました';
	@override String switchedLayout({required Object name, required Object layout}) => '${name}が${layout}レイアウトに切り替えました';
	@override String addedLayout({required Object name, required Object layout}) => '${name}が${layout}レイアウトを追加しました';
	@override String changedLayout({required Object name, required Object layout}) => '${name}が${layout}レイアウトを変更しました';
	@override String removedLayout({required Object name, required Object layout}) => '${name}が${layout}レイアウトを削除しました';
	@override String changedTheme({required Object name}) => '${name}が配色を変更しました';
	@override String restoredTheme({required Object name}) => '${name}が配色を元に戻しました';
	@override String settingChangeFailed({required Object name}) => '${name}は設定を変更できませんでした';
	@override String layoutChangeFailed({required Object name}) => '${name}はレイアウトを変更できませんでした';
	@override String themeChangeFailed({required Object name}) => '${name}は配色を変更できませんでした';
	@override String commandDescribeBy({required Object describe, required Object extension}) => '${describe} · ${extension}';
	@override String get reportUnavailable => '現在、報告を送信できません';
	@override String get stashUnavailable => '現在、Ham2K File Stashに接続できません';
	@override String activitySearchSourcesFailed({required Object names}) => '${names}がアクティビティ検索に応答しなかったため、一部の結果が欠けている可能性があります。';
	@override String get activitySearchSomeSourcesFailed => '一部のアクティビティ拡張機能が検索に応答しなかったため、一部の結果が欠けている可能性があります。';
	@override String timersSuspendedBudget({required Object name}) => '${name}のタイマー処理に時間がかかりすぎました。拡張機能が再起動するまでタイマーは停止されます。';
	@override String timersSuspendedFailures({required Object name}) => '${name}のタイマーが失敗し続けました。拡張機能が再起動するまでタイマーは停止されます。';
	@override String timersSuspendedInterrupted({required Object name}) => '${name}がタイマーの処理中に止まりました。拡張機能が再起動するまで、そのタイマーは停止されます。';
}

// Path: gpsFollower
class _Translations$gpsFollower$ja extends Translations$gpsFollower$en {
	_Translations$gpsFollower$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get noPermissionTitle => 'リアルタイムのGPS位置情報は一時停止中です';
	@override String get noPermission => 'このデバイスの位置を特定できません。オペレーションの場所を最新に保つには、位置情報へのアクセスを許可してください。';
}

// Path: operationLocationScreen
class _Translations$operationLocationScreen$ja extends Translations$operationLocationScreen$en {
	_Translations$operationLocationScreen$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'オペレーション場所';
	@override String get selectedLocation => '選択された場所';
	@override String get gridSquare => 'メイデンヘッド・グリッドスクエアロケーター';
	@override String get gridInvalid => 'FN31prのように、4、6、8、10文字で入力してください';
	@override String get suggestedLocations => '提案された場所';
	@override String get deviceGps => 'デバイスGPS';
	@override String peerGps({required Object device}) => '${device}のGPS';
	@override String receiverGps({required Object receiver}) => '${receiver}のGPS';
	@override String get liveGps => 'リアルタイムのGPS位置情報';
	@override String liveGpsNow({required Object grid}) => '現在は${grid}、5分ごとに更新';
	@override String get locating => '検索中…';
	@override String get gpsUnavailable => '位置情報を利用できません';
	@override String get permissionDenied => '位置情報の権限が拒否されました';
	@override String get permissionBlocked => '位置情報の権限がブロックされています';
	@override String get moreDetails => '詳細';
	@override String get stateOrProvince => '州または都道府県（任意）';
	@override String get controlsUnavailableTitle => 'アクティビティの操作を利用できません';
	@override String get controlsUnavailableReason => 'これらの参照コードは引き続き使用できます。アクティビティに接続できなかっただけです。';
	@override String get controlsUnavailableRetry => '再試行';
	@override String get county => '郡（任意）';
}

// Path: versionLabel
class _Translations$versionLabel$ja extends Translations$versionLabel$en {
	_Translations$versionLabel$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String version({required Object version}) => 'バージョン ${version}';
	@override String patch({required Object patch}) => 'パッチ ${patch}';
	@override String build({required Object build}) => 'ビルド ${build}';
}

// Path: notices
class _Translations$notices$ja extends Translations$notices$en {
	_Translations$notices$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get emptyHistory => 'まだお知らせがありません';
	@override String get webStorageInMemory => 'このブラウザーは永続ストレージを提供できませんでした。ログはメモリー上にしかなく、このタブを閉じると失われます。最新のChrome、Firefox、Safari、またはEdgeを使用してください。';
	@override String get webStorageUnreliable => 'このブラウザーは、複数のタブでは安全でない代替ストレージを使用しています。タブは1つだけ開き、同期をオンのままにしてください。';
	@override String get logFromNewerBuildTitle => 'このログには新しいバージョンが必要です';
	@override String logFromNewerBuild({required Object storage, required Object understood, required Object location}) => 'ログはこのアプリの新しいバージョンで書き込まれているため（ストレージバージョン${storage}、このバージョンが扱えるのは${understood}）、開くことができず、新しいコンタクトも保存されません。新しいバージョンをもう一度インストールするか、このビルドを使うつもりだった場合は別のデータフォルダーを指定してください。ログの場所: ${location}';
	@override String logFromNewerBuildNoLocation({required Object storage, required Object understood}) => 'ログはこのアプリの新しいバージョンで書き込まれているため（ストレージバージョン${storage}、このバージョンが扱えるのは${understood}）、開くことができず、新しいコンタクトも保存されません。代わりに、その新しいバージョンでこのログを開いてください。';
	@override String get uncleanQuit => '前回、保存が完了する前にこのアプリが終了したため、直近の変更が失われている可能性があります。';
	@override String get unfinishedImportTitle => '完了していないインポートがあります';
	@override String unfinishedImport({required Object filename, required Object total}) => '${filename}のインポートが完了する前にこのアプリが終了したため、${total}件のコンタクトの一部が欠けている可能性があります。残りを追加するには、このファイルをもう一度インポートしてください。すでにログにあるコンタクトは照合されるため、二重に追加されることはありません。';
	@override String get quitDuringImportTitle => 'インポートがまだ実行中です';
	@override String quitDuringImport({required Object filename, required Object total, required Object written}) => '${filename}をまだインポート中です（コンタクト${total}件中${written}件）。今終了すると、インポートはそこで止まります。';
	@override String get quitDuringImportKeep => 'インポートを続ける';
	@override String get quitDuringImportQuit => 'それでも終了';
	@override String get preferencesRestoredTitle => '設定をバックアップから復元しました';
	@override String get preferencesRestored => '設定ファイルを読み取れなかったため、このアプリは最後の正常なコピーを復元しました。前回のセッションで変更した内容は、もう一度設定する必要があるかもしれません。読み取れなかったファイルは、shared_preferences.corrupt-….jsonという名前で同じ場所に保管されています。';
	@override String get preferencesResetTitle => '設定をリセットしました';
	@override String get preferencesReset => '設定ファイルを読み取れず、代わりに使えるバックアップもなかったため、このアプリはデフォルト設定で起動しました。読み取れなかったファイルは、shared_preferences.corrupt-….jsonという名前でアプリのデータフォルダーに保管されています。';
	@override String autoConnectHeldTitle({required Object name}) => '${name}は自動接続されませんでした';
	@override String autoConnectHeld({required Object name}) => '前回${name}への接続を開始したときにこのアプリが応答しなくなったため、再発を避けて今回は接続しませんでした。無線機の電源が入っていて、ケーブルが接続されていることを確認してから、設定でその無線機の「接続」を押してください。';
	@override String get keychainMoveTitle => '一部のパスワードを移動できませんでした';
	@override String get keychainMove => 'Ham2K Power Loggerは、パスワードとログイン情報を自身の名前でキーチェーンに保管するようになりましたが、一部はまだそこへ移動できていません。どちらかを選ぶまでは、現在の場所にあるものを使い続けます。「再試行」でもう一度試すか（macOSからログインキーチェーンのパスワードを求められることがあります）、移動せずに続行して、必要なところでもう一度入力してください。';
	@override String get keychainMoveRetry => '再試行';
	@override String get keychainMoveContinue => '移動せずに続行';
	@override String get syncAccountReplacedTitle => 'このMacは新しいアカウントと同期しています';
	@override String so2rSplit({required Object radio}) => '無線機${radio}はSO2Rでスプリット運用中です。';
	@override String get so2rSplitEnd => 'スプリットを終了';
	@override String syncAccountReplaced({required Object account, required Object previous}) => 'キーチェーン内のパスワードを移動した際に、このMacの同期用の識別情報を引き継げなかったため、同期サーバーがこのMacを新しいアカウント（#${account}）に割り当て、ログは現在そこに同期されています。以前のアカウント（#${previous}）と同期するには、同期設定でこのMacをそのアカウントにもう一度リンクしてください。';
}

// Path: syncAccount
class _Translations$syncAccount$ja extends Translations$syncAccount$en {
	_Translations$syncAccount$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String anonymous({required Object id}) => '匿名アカウント (#${id})';
	@override String pendingConfirmation({required Object email}) => '${email}（確認待ち）';
	@override String pendingConfirmationWithId({required Object email, required Object id}) => '${email}（確認待ち - #${id}）';
}

// Path: deepLink
class _Translations$deepLink$ja extends Translations$deepLink$en {
	_Translations$deepLink$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get needsAnOperation => '先にオペレーションを開始してから、そのコンタクトをもう一度送信してください';
	@override String get waitingInOperation => 'そのコンタクトは、この画面の後ろにあるオペレーションで待機しています';
	@override String get waitingInChasing => 'そのコンタクトは、この画面の後ろのチェイスで待機しています';
	@override String unknownActivities({required Object refs}) => 'このデバイスには${refs}のアクティビティがないため、その参照コードは除外されました';
	@override String activitiesUnavailable({required Object refs}) => 'アクティビティに接続できなかったため、${refs}は除外されました。そのリンクをもう一度お試しください';
	@override String askTitle({required Object sender}) => '${sender}からのリンク';
	@override String get askTitleUnknown => '他のアプリからのリンク';
	@override String askTune({required Object where}) => '無線機を${where}に合わせますか？';
	@override String askQso({required Object calls}) => '${calls}とのコンタクトを入力しますか？';
	@override String askQsoTuned({required Object calls, required Object where}) => '${calls}とのコンタクトを入力し、無線機を${where}に合わせますか？';
	@override String askOperation({required Object refs}) => '${refs}のオペレーションを開き、なければ新しく開始しますか？';
	@override String get askJoin => 'このリンクの共有オペレーションへの参加をリクエストしますか？';
	@override String askRemember({required Object sender}) => '${sender}からのリンクでは次回から確認しない';
	@override String get askRememberUnknown => '他のどのアプリからのリンクでも次回から確認しない';
	@override String get allow => '許可';
	@override String get deny => '拒否';
}

// Path: confirmDevice
class _Translations$confirmDevice$ja extends Translations$confirmDevice$en {
	_Translations$confirmDevice$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'デバイスを確認';
	@override String get codePrompt => 'このアカウントに参加しようとしているデバイスに表示されているコードを入力してください。';
	@override String get code => 'コード';
	@override String get lookUp => '検索';
	@override String get codeNotFound => 'そのコードに一致するリクエストはありません。コードは10分で期限切れになります。他のデバイスで新しいコードを表示してください。';
	@override String get linkExpired => 'そのリンクは期限切れです。他のデバイスで新しいQRコードを表示してください。';
	@override String areYouSure({required Object device}) => '${device}をこのアカウントにリンクしますか？';
	@override String get unnamedDevice => '名前のないデバイス';
	@override String get grantWarning => 'そのデバイスは、このアカウントのすべてのオペレーションとQSOを読み取り、変更できるようになります。';
	@override String get needsSyncTitle => 'このデバイスはまだ同期していません';
	@override String get needsSyncText => '別のデバイスを参加させるには、まずHam2K Log Filerの同期をオンにして、このデバイスをアカウントにリンクしてください。';
	@override String get malformedRequest => '同期サーバーから、このアプリが読み取れないリクエストが送られてきました。他のデバイスでもう一度お試しください。';
	@override String get linkIt => 'デバイスをリンク';
}

// Path: switchAccounts
class _Translations$switchAccounts$ja extends Translations$switchAccounts$en {
	_Translations$switchAccounts$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get noAccountDetails => 'まだアカウントの詳細がありません';
	@override String get currentAccount => '現在のアカウント';
	@override String get otherAccounts => 'その他のアカウント';
	@override String get linkToAnother => '別のアカウントにリンク';
	@override String get linkWithSibling => '他のHam2Kアプリとリンク';
	@override String get linkWithPolo => '旧バージョンのアカウントとリンク';
	@override String get linkWithSiblingDescription => '別のHam2Kアプリがインストールされています。そこで使用中のアカウントとリンクします。';
	@override String siblingPrompt({required Object app}) => '${app}でリクエストを承認してから、ここに戻ってください。';
	@override String openSiblingAgain({required Object app}) => '${app}をもう一度開く';
	@override String get siblingNoGrant => 'うまくいきませんか？もう一度開くか、戻って別の方法でリンクしてください。';
	@override String siblingOpenFailed({required Object app}) => '${app}を開けませんでした。';
	@override String siblingLinkRenewed({required Object app}) => 'リンクの期限が切れたため、新しいリンクを用意しました。${app}をもう一度開いてください。';
	@override String get tryAgain => '再試行';
	@override String get linkWithQr => 'QRコードでリンク';
	@override String get linkWithQrDescription => 'そのアカウントをすでに使用しているデバイスからスキャン';
	@override String get linkWithEmail => 'メールアドレスでリンク';
	@override String get linkWithEmailDescription => 'コードまたはメールのリンクで確認';
	@override String get enterEmailPrompt => 'このデバイスで使用するアカウントのメールアドレスを入力してください。';
	@override String get emailAddress => 'メールアドレス';
	@override String get linkAccount => 'アカウントをリンク';
	@override String get copiedCode => 'コードをクリップボードにコピーしました';
	@override String get copyCode => 'コードをコピー';
	@override String codePrompt({required Object email}) => '${email}ですでにリンクされているデバイスでHam2Kアプリを開き、このコードを入力してリクエストを承認してください:';
	@override String get waitingForConfirmation => '確認を待っています…';
	@override String get sendEmailInstead => '代わりに確認メールを送信';
	@override String emailSent({required Object email}) => '${email}にメールを送信しました。メールを開いてリクエストを確認し、このデバイスをリンクしてください。';
	@override String get resendEmail => 'メールを再送信';
	@override String get qrPrompt => '使用したいアカウントにすでにリンクされているデバイス（たとえばスマートフォンのHam2Kアプリ）で、このQRコードをスキャンしてください。';
	@override String get serverUnreachable => '同期サーバーに接続できませんでした。後でもう一度お試しください。';
	@override String get emailRequired => 'リンクするメールアドレスを入力してください。';
	@override String noAccountForEmail({required Object email}) => '${email}のアカウントが見つかりません。';
	@override String serverRejected({required Object error}) => '同期サーバーがリクエストを拒否しました: ${error}';
	@override String get noLinkCode => '同期サーバーがリンクコードを返しませんでした。後でもう一度お試しください。';
	@override String get noConfirmationCode => '同期サーバーが確認コードを送信しませんでした。後でもう一度お試しください。';
	@override String get switchNotAccepted => 'そのアカウントは切り替えを受け付けませんでした。代わりにメールアドレスでリンクしてみてください。';
	@override String get requestFailed => '同期サーバーとの通信で問題が発生しました。後でもう一度お試しください。';
	@override String qsoCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${count} QSO',
	);
	@override String operationCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${count}件のオペレーション',
	);
}

// Path: qsonImport
class _Translations$qsonImport$ja extends Translations$qsonImport$en {
	_Translations$qsonImport$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'QSONオペレーションをインポート';
	@override String get description => 'QSONファイルから新しいオペレーションを作成します。QSONファイルは、このアプリまたはPoLoの開発者モードでエクスポートしたものです。';
	@override String importing({required Object filename}) => '${filename}をインポート中…';
	@override String failed({required Object filename, required Object error}) => '${filename}をインポートできませんでした: ${error}';
	@override String pickerFailed({required Object error}) => 'インポートするファイルを開けませんでした: ${error}';
	@override String notUtf8({required Object filename}) => '${filename}はUTF-8テキストではないため、QSONファイルではありません';
	@override String notJson({required Object filename}) => '${filename}はJSONファイルではないため、QSONファイルではありません';
	@override String notOperation({required Object filename}) => '${filename}にはQSONオペレーションが含まれていません';
	@override String get busy => 'すでにインポートを実行中です。完了してから次のインポートを開始してください。';
}

// Path: adifImport
class _Translations$adifImport$ja extends Translations$adifImport$en {
	_Translations$adifImport$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ADIFからQSOをインポート';
	@override String reading({required Object filename}) => '${filename}を読み込み中…';
	@override String comparing({required Object filename}) => '${filename}を以前のインポートと比較中…';
	@override String totalInFile({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${formatted}レコード',
	);
	@override String totalInFileUnique({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${total}レコード、重複を除くと${unique} QSO',
	);
	@override String alreadyLogged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${formatted}件はすでにログにあります',
	);
	@override String importedBefore({required Object date}) => 'このファイルは${date}にインポート済みです';
	@override String get downloadCopy => 'ダウンロード';
	@override String copyUnavailable({required Object filename}) => '${filename}のコピーをダウンロードできませんでした。';
	@override String noCopyKept({required Object filename}) => '${filename}のコピーは保管されていません。';
	@override String copySaved({required Object location}) => '${location}に保存しました';
	@override String copySavedNamed({required Object names}) => '${names}を保存しました';
	@override String deletedSkipped({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${formatted}件はログから削除済みのため、再インポートしません',
	);
	@override String stationCallTitle({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${formatted}件のQSOには、どのコールを使用したかが記載されていません',
	);
	@override String get stationCallLabel => 'このコールとしてインポート';
	@override String get stationCallConfirm => '続行';
	@override String willImport({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${formatted}件をインポートします',
	);
	@override String newContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${formatted}件の新しいコンタクト',
	);
	@override String merging({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${formatted}件は既存のコンタクトと統合されます',
	);
	@override String get showChanges => '変更内容を表示';
	@override String get hideChanges => '変更内容を非表示';
	@override String replacedValue({required Object field, required Object was, required Object now}) => '${field}: ${was} → ${now}';
	@override String get emptyValue => '（空）';
	@override String filledFields({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '空のフィールド${formatted}件を補完',
	);
	@override String moreContacts({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'さらに${formatted}件のコンタクト',
	);
	@override String get noReplacements => 'ログの内容は何も置き換えられません';
	@override String unusable({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${formatted}件はインポートできません（コールサインなし）',
	);
	@override String flagged({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${formatted}件は詳しい確認が必要です',
	);
	@override String missingRefs({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${formatted}件のコンタクトの参照コードとコンファーム情報を読み取れませんでした',
	);
	@override String partialRefs({required num count, required Object formatted, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${formatted}件のコンタクトで、${programs}の参照コードまたはコンファーム情報が不完全な可能性があります',
	);
	@override String get stackingTypesUnknown => '統合されたコンタクトで参照コードが失われる可能性があります。どの種類を重ねられるかを、アクティビティから取得できませんでした。これを避けるには、キャンセルして再試行してください。';
	@override String get nothingToImport => 'このファイルにはインポートできるものがありません';
	@override String get confirm => 'インポート';
	@override String importing({required Object filename}) => '${filename}をインポート中…';
	@override String imported({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${filename}から${formatted}件のコンタクトをインポートしました',
	);
	@override String failed({required Object filename, required Object error}) => '${filename}をインポートできませんでした: ${error}';
	@override String notAdif({required Object filename}) => '${filename}はADIFファイルではないようです';
	@override String get needsManage => 'この共有オペレーションにファイルをインポートできるのは、所有者または管理者だけです';
	@override String get needsAccountManage => 'このアカウントにファイルをインポートできるのは、所有者または管理者だけです';
	@override String stationWarning({required Object calls, required Object station}) => '警告: このADIFには${calls}のQSOが含まれていますが、続行すると${station}としてインポートされます。';
	@override String get stationCallJoin => ' と ';
	@override String noDate({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${formatted}件は日付がないためインポートできません',
	);
	@override String activationFound({required Object refs}) => 'このファイルには${refs}のアクティベーションが記録されています。';
	@override String get addActivation => 'このオペレーションに追加';
	@override String recordFailed({required Object filename}) => '${filename}のインポート記録を保存できなかったため、もう一度インポートしてもインポート済みとは表示されません。';
	@override String shortfall({required Object planned, required Object written}) => '${planned}件中${written}件しか適用できませんでした。確認している間にログが変更されました。';
	@override String get busy => 'すでにインポートを実行中です。完了してから次のインポートを開始してください。';
	@override String tooMany({required Object filename, required Object limit}) => '${filename}のQSOは${limit}件を超えています。これは1つのオペレーションで一度にインポートできる上限です。';
	@override String tooManyDeveloper({required Object filename, required Object limit}) => '${filename}のQSOは${limit}件を超えています。オペレーションへのADIFインポートは少数のQSOを追加するためのもので、大きなログを取り込むためのものではありません。それにはログビューを使ってください。それでも構わない場合は、開発者モードでそのままインポートできます。';
	@override String get importAnyway => 'それでもインポート';
}

// Path: offline
class _Translations$offline$ja extends Translations$offline$en {
	_Translations$offline$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get statusOffline => 'インターネット: オフライン';
	@override String get statusOnline => 'インターネット: 接続済み';
	@override String get noRoute => 'ネットワーク接続がまったくありません。';
	@override String get unreachable => 'ネットワークには接続していますが、どのサーバーも応答していません。多くの場合、ブラウザーでログインページが待っています。';
	@override String get reachable => 'すべてのサービスが正常に応答しています。';
	@override String get whatStops => '検索、スポット、データファイルは一時停止中です。ロギングと近くのデバイスとの同期は停止していません。';
	@override String get servicesTitle => 'サービス';
	@override String get noServices => 'まだどのサービスからも報告がありません。';
	@override String lastSuccess({required Object when}) => '最後の応答は${when}前';
	@override String get neverSucceeded => 'まだ応答していません';
	@override String nextAttempt({required Object when}) => '次の試行は${when}後';
	@override String get nextAttemptNow => '次の試行はまもなく';
	@override String get retry => '今すぐ再試行';
	@override String get retrying => '試行中…';
	@override String get retryReached => 'オンラインに復帰しました。';
	@override String get retryUnreachable => 'まだ応答がありません。';
	@override String get retryNotAttempted => '現在送信するものはありません。';
	@override String get retryThrottled => '試行したばかりです。少しお待ちください。';
	@override String get retryDisabled => '同期がオフのため、確認に使えるものがありません。';
	@override String get syncService => 'Ham2K LoFi 同期';
	@override String get retryInFlight => 'すでに試行中です。しばらくお待ちください。';
}

// Path: exportSettings
class _Translations$exportSettings$ja extends Translations$exportSettings$en {
	_Translations$exportSettings$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get defaultsDescription => 'すべてのエクスポートの基本設定です。参照コードのあるアクティビティとその他のアクティビティで、ファイル名とタイトルのテンプレートが別々になっています。エクスポート種別ごとに、独自のデフォルトやカスタム設定を持たせることができます。';
	@override String get referenceActivities => '参照コードのあるアクティビティ';
	@override String get otherActivities => 'その他のアクティビティ';
	@override String get adifFields => 'ADIFフィールド';
	@override String get loadFailed => 'エクスポート設定を読み込めませんでした。';
	@override String get retry => '再試行';
	@override String get compactFileNamesDescriptionOn => 'コンパクトなファイル名を使用しています（例: N0CALL@US-1234-20260715.adi）。';
	@override String get compactFileNamesDescriptionOff => '説明的なファイル名を使用しています（例: 2026-07-15 N0CALL at US-1234.adi）。';
	@override String get includePrivateDataDescriptionOn => 'ADIFファイルに名前、住所、メールアドレス、ノート、正確な位置情報を含めています。';
	@override String get includePrivateDataDescriptionOff => '名前、住所、メールアドレス、ノートを除外し、位置情報を6桁のグリッドまでに制限しています。';
	@override String get includeLookupDataDescriptionOn => 'コールサイン検索サービスからの情報を含めています。';
	@override String get includeLookupDataDescriptionOff => 'コールサイン検索サービスからの情報を除外し、手動で入力した値は保持しています。';
	@override String get customTemplatesDescriptionOn => 'カスタムテンプレートが有効で、下で編集できます。';
	@override String get customTemplatesDescriptionOff => 'デフォルトテンプレートが有効です。カスタムテンプレートは後で使えるよう保持されています。';
	@override String get type => 'エクスポート種別';
	@override String get defaults => 'デフォルト';
	@override String get includeLookupData => '検索データを含める';
	@override String get customTemplates => 'カスタムテンプレート';
	@override String get filenameTemplate => 'ファイル名テンプレート';
	@override String get compactFilenameTemplate => 'コンパクトファイル名テンプレート';
	@override String get titleTemplate => 'タイトルテンプレート';
	@override String get adifNotesTemplate => 'ADIF QSOノート';
	@override String get adifCommentTemplate => 'ADIF QSOコメント';
	@override String get adifQslMessageTemplate => 'ADIF QSLメッセージ';
	@override String get shared => 'この設定は、このエクスポート種別を使用するすべての拡張機能に適用されます。';
}

// Path: templateEditor
class _Translations$templateEditor$ja extends Translations$templateEditor$en {
	_Translations$templateEditor$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get previewLabel => 'プレビュー:';
	@override String get reset => 'リセット';
	@override String get docs => 'テンプレートのドキュメント';
	@override String get preview => 'サンプルプレビュー';
	@override String get reference => 'テンプレートリファレンス';
	@override String get attributes => '利用可能な属性';
	@override String get filters => 'フィルター';
	@override String get flowControl => 'フロー制御';
	@override String get unavailable => '拡張機能の準備ができるまでプレビューは利用できません。';
	@override String get empty => '（空の出力）';
}

// Path: fileOpen
class _Translations$fileOpen$ja extends Translations$fileOpen$en {
	_Translations$fileOpen$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get dropHint => 'ここにファイルをドロップ';
	@override String chooseTitle({required Object filename}) => '${filename}を開く';
	@override String cannotOpen({required Object filename}) => '${filename}を開けません';
	@override String get cannotOpenDetail => 'このファイルの内容を認識できません';
	@override String get installExtension => '拡張機能をインストール';
	@override String get importKeyboardShortcuts => 'キーボードショートカットセットとしてインポート';
	@override String get importCwMessages => 'CWメッセージセットとしてインポート';
	@override String get importVoiceMessages => 'ボイスメッセージセットとしてインポート';
	@override String get importTheme => 'テーマとしてインポート';
	@override String get importIntoLogs => 'ログにインポート';
	@override String importInto({required Object name}) => '${name}にインポート';
	@override String get importAsOperation => '新しいオペレーションとしてインポート';
	@override String importLayoutInto({required Object view}) => '${view}のレイアウトとしてインポート';
	@override String get importChaseClaims => 'チェイスにインポート';
}

// Path: sharedOperations
class _Translations$sharedOperations$ja extends Translations$sharedOperations$en {
	_Translations$sharedOperations$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get joined => '共有オペレーションに参加しました';
	@override String joinedFor({required Object owner}) => '${owner}の共有オペレーションに参加しました';
	@override String get asked => '参加をリクエストしました。所有者または管理者が判断します';
	@override String askedTo({required Object title, required Object owner}) => '${title}への参加をリクエストしました。${owner}または管理者が判断します';
	@override String get unknownCode => 'その参加コードの共有オペレーションはありません';
	@override String get removed => 'このデバイスはそのオペレーションから削除されました';
	@override String get rateLimited => '試行回数が多すぎます。後でもう一度お試しください';
	@override String rateLimitedFor({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '試行回数が多すぎます。${count}分後にもう一度お試しください',
	);
	@override String get ownOperation => 'それは自分のオペレーションです';
	@override String get unexpected => '参加できませんでした: 応答を解釈できませんでした';
	@override String get noAccount => '共有オペレーションに参加するには、設定で同期をオンにしてください';
	@override String failed({required Object error}) => '参加できませんでした: ${error}';
	@override String get unavailable => '同期サーバーに接続できず、参加できませんでした';
	@override String get noNearby => 'その参加コードを持つデバイスが近くになく、同期サーバーにも接続できません';
	@override String request({required Object call}) => '${call}が参加を希望しています';
	@override String requestTo({required Object call, required Object title}) => '${call}が${title}への参加を希望しています';
	@override String get requestOpen => '開く';
	@override String joinedTo({required Object title}) => '${title}に参加しました';
	@override String declinedFor({required Object owner}) => '${owner}の共有オペレーションへの参加リクエストは拒否されました';
	@override String get declined => '共有オペレーションへの参加リクエストは拒否されました';
	@override String recoverFrom({required Object device, required Object title}) => '${device}から${title}を復元しますか？';
	@override String recoverAnyFrom({required Object device}) => '${device}から共有オペレーションを復元しますか？';
	@override String get recover => '復元';
	@override String get recoverLater => '今はしない';
	@override late final _Translations$sharedOperations$proposed$ja proposed = _Translations$sharedOperations$proposed$ja._(_root);
	@override late final _Translations$sharedOperations$ended$ja ended = _Translations$sharedOperations$ended$ja._(_root);
	@override String get noAnswer => 'その参加コードを持つ近くのデバイスが応答しませんでした。もう一度お試しください';
	@override late final _Translations$sharedOperations$refused$ja refused = _Translations$sharedOperations$refused$ja._(_root);
}

// Path: diagInfo
class _Translations$diagInfo$ja extends Translations$diagInfo$en {
	_Translations$diagInfo$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '診断情報';
	@override String get gathering => '診断情報を収集中…';
	@override String get copy => 'コピー';
	@override String get copied => '診断情報をクリップボードにコピーしました';
	@override String get send => 'サーバーに送信';
	@override String get sent => '送信しました。ありがとうございます！';
	@override String get notSent => 'このビルドでは報告を送信できません。代わりにテキストをコピーしてお送りください';
	@override String get sendFailed => '送信できませんでした。代わりにテキストをコピーしてお送りください';
	@override String get offline => 'オフラインです。代わりにテキストをコピーしてお送りください';
	@override String get copyFailed => 'コピーできませんでした。代わりにテキストを選択してコピーしてください';
}

// Path: wrapped
class _Translations$wrapped$ja extends Translations$wrapped$en {
	_Translations$wrapped$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => '${year} Wrapped';
	@override String get close => 'Wrappedを閉じる';
	@override String get previous => '前のスライド';
	@override String get next => '次のスライド';
	@override String shareMessage({required Object year}) => 'Ham2K Power Loggerで振り返る、私の${year}年のオンエア #Ham2KWrapped';
	@override String fileName({required Object year, required Object slide}) => 'wrapped-${year}-${slide}';
	@override String get shareFailed => 'スライドを共有できませんでした。もう一度お試しください。';
	@override String saveFailed({required Object error}) => 'スライドを保存できませんでした: ${error}';
	@override String get copyFailed => 'クリップボードに画像をコピーできませんでした。もう一度お試しください。';
	@override late final _Translations$wrapped$footer$ja footer = _Translations$wrapped$footer$ja._(_root);
	@override late final _Translations$wrapped$intro$ja intro = _Translations$wrapped$intro$ja._(_root);
	@override late final _Translations$wrapped$totals$ja totals = _Translations$wrapped$totals$ja._(_root);
	@override late final _Translations$wrapped$bandsModes$ja bandsModes = _Translations$wrapped$bandsModes$ja._(_root);
	@override late final _Translations$wrapped$activations$ja activations = _Translations$wrapped$activations$ja._(_root);
	@override late final _Translations$wrapped$hunting$ja hunting = _Translations$wrapped$hunting$ja._(_root);
	@override String programRefs({required Object program, required Object unit}) => '${program}の${unit}';
	@override late final _Translations$wrapped$programs$ja programs = _Translations$wrapped$programs$ja._(_root);
	@override late final _Translations$wrapped$people$ja people = _Translations$wrapped$people$ja._(_root);
	@override late final _Translations$wrapped$dxcc$ja dxcc = _Translations$wrapped$dxcc$ja._(_root);
	@override late final _Translations$wrapped$map$ja map = _Translations$wrapped$map$ja._(_root);
	@override late final _Translations$wrapped$distance$ja distance = _Translations$wrapped$distance$ja._(_root);
	@override late final _Translations$wrapped$time$ja time = _Translations$wrapped$time$ja._(_root);
	@override late final _Translations$wrapped$endings$ja endings = _Translations$wrapped$endings$ja._(_root);
	@override late final _Translations$wrapped$support$ja support = _Translations$wrapped$support$ja._(_root);
	@override late final _Translations$wrapped$notice$ja notice = _Translations$wrapped$notice$ja._(_root);
	@override late final _Translations$wrapped$settingsRow$ja settingsRow = _Translations$wrapped$settingsRow$ja._(_root);
}

// Path: common.list
class _Translations$common$list$ja extends Translations$common$list$en {
	_Translations$common$list$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String pair({required Object first, required Object second}) => '${first}と${second}';
	@override String more({required Object first, required Object rest}) => '${first}、${rest}';
}

// Path: home.nav
class _Translations$home$nav$ja extends Translations$home$nav$en {
	_Translations$home$nav$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get operations => 'オペレーション';
	@override String get chase => 'チェイス';
	@override String get logs => 'ログ';
	@override String get maps => '地図';
	@override String get settings => '設定';
}

// Path: home.panels
class _Translations$home$panels$ja extends Translations$home$panels$en {
	_Translations$home$panels$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get operations => 'オペレーションリスト';
	@override String get operationsDescription => 'オペレーションを新しい順に表示します。';
	@override String get version => '現在のバージョン';
	@override String get versionDescription => 'Ham2Kのマーク、このアプリの名前、実行中のビルドを表示します。';
}

// Path: home.logs
class _Translations$home$logs$ja extends Translations$home$logs$en {
	_Translations$home$logs$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ログ';
	@override String get titleFor => 'ログ:';
	@override String get emptyCallsigns => 'まだQSOが記録されていません';
	@override String emptyQsos({required Object call}) => '${call}のQSOはありません';
	@override String get mapNoSelection => 'QSOを選択すると地図に表示されます';
	@override String get searchHint => 'コールサインまたは名前で検索';
	@override String get noSearchMatches => '検索に一致するQSOはありません';
	@override String get readFailed => 'このログを読み取れませんでした';
	@override String get refreshFailed => 'このログを更新できなかったため、最後に読み取った時点の内容を表示しています';
	@override String get exportStale => 'このログを更新できなかったため、エクスポートしてもその後の変更は含まれません';
	@override late final _Translations$home$logs$unreadable$ja unreadable = _Translations$home$logs$unreadable$ja._(_root);
	@override String get titleAll => 'すべてのログ';
	@override String get allCallsigns => 'すべてのコールサイン';
	@override String get noOperation => 'オペレーションに属していません';
	@override String get unsavedTitle => '未保存の変更';
	@override String get unsavedBody => 'このQSOには保存されていない変更があります。';
	@override String get pendingDeleteBody => 'このQSOは削除対象としてマークされています。';
	@override String get editGone => '保存されませんでした: そのQSOはもうこのログにありません。';
	@override String get discard => '破棄';
	@override late final _Translations$home$logs$sheet$ja sheet = _Translations$home$logs$sheet$ja._(_root);
	@override late final _Translations$home$logs$groupBy$ja groupBy = _Translations$home$logs$groupBy$ja._(_root);
	@override late final _Translations$home$logs$period$ja period = _Translations$home$logs$period$ja._(_root);
	@override late final _Translations$home$logs$periodTitle$ja periodTitle = _Translations$home$logs$periodTitle$ja._(_root);
	@override late final _Translations$home$logs$columns$ja columns = _Translations$home$logs$columns$ja._(_root);
	@override late final _Translations$home$logs$imports$ja imports = _Translations$home$logs$imports$ja._(_root);
	@override late final _Translations$home$logs$qsl$ja qsl = _Translations$home$logs$qsl$ja._(_root);
	@override late final _Translations$home$logs$panels$ja panels = _Translations$home$logs$panels$ja._(_root);
	@override late final _Translations$home$logs$import$ja import = _Translations$home$logs$import$ja._(_root);
	@override late final _Translations$home$logs$review$ja review = _Translations$home$logs$review$ja._(_root);
}

// Path: chase.station
class _Translations$chase$station$ja extends Translations$chase$station$en {
	_Translations$chase$station$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'チェイス用ステーション';
	@override String get stationLabel => 'ステーション: ';
	@override String get operatorLabel => 'Op: ';
	@override String get noLocation => '場所なし';
}

// Path: chase.periodInline
class _Translations$chase$periodInline$ja extends Translations$chase$periodInline$en {
	_Translations$chase$periodInline$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get today => '今日';
	@override String get thisWeek => '今週';
	@override String get last14Days => '過去14日間';
	@override String get thisMonth => '今月';
}

// Path: chase.periodStats
class _Translations$chase$periodStats$ja extends Translations$chase$periodStats$en {
	_Translations$chase$periodStats$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get today => '今日の統計';
	@override String get thisWeek => '今週の統計';
	@override String get last14Days => '過去14日間の統計';
	@override String get thisMonth => '今月の統計';
}

// Path: chase.period
class _Translations$chase$period$ja extends Translations$chase$period$en {
	_Translations$chase$period$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get today => '今日';
	@override String get thisWeek => '今週';
	@override String get last14Days => '過去14日間';
	@override String get thisMonth => '今月';
}

// Path: chase.goals
class _Translations$chase$goals$ja extends Translations$chase$goals$en {
	_Translations$chase$goals$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'チェイス目標';
	@override String remove({required Object name}) => '${name}のチェイスをやめる';
	@override String get extensionsTitle => 'その他のチェイスプログラム';
	@override String setSetting({required Object label}) => '${label}を設定';
	@override String settingTitle({required Object program, required Object label}) => '${program}の${label}';
	@override String invalidGrid({required Object grid}) => '${grid}はグリッドスクエアではありません';
}

// Path: chase.panels
class _Translations$chase$panels$ja extends Translations$chase$panels$en {
	_Translations$chase$panels$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get logging => 'QSO';
	@override String get loggingDescription => 'ロギング操作と、その下に期間内にチェイスしたQSOを表示します。';
	@override String get info => 'Info';
	@override String get infoDescription => '記録中のコールサイン、または期間の統計を表示します。';
	@override String get spots => 'スポット';
	@override String get spotsDescription => 'オンエア中としてスポットされた、チェイスできるステーションを表示します。';
	@override String get map => '地図';
	@override String get mapDescription => '期間内のQSOと記録中のステーションを表示します。';
}

// Path: chase.claims
class _Translations$chase$claims$ja extends Translations$chase$claims$en {
	_Translations$chase$claims$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get checking => 'チェイス対象のQSOを確認中';
	@override String rebuilding({required Object program}) => '${program}についてログを確認中';
	@override String progress({required Object total, required Object done}) => '${total}件中${done}件のQSO';
}

// Path: chase.notice
class _Translations$chase$notice$ja extends Translations$chase$notice$en {
	_Translations$chase$notice$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String newRef({required Object program}) => '新しい${program}';
	@override String newRefGuess({required Object program}) => 'おそらく新しい${program}';
	@override String newBand({required Object program}) => '${program}の新しいバンド';
	@override String newBandGuess({required Object program}) => 'おそらく${program}の新しいバンド';
	@override String newMode({required Object program}) => '${program}の新しいモード';
	@override String newModeGuess({required Object program}) => 'おそらく${program}の新しいモード';
	@override String unconfirmed({required Object program}) => '${program}未確認';
	@override String programGuess({required Object notice}) => 'おそらく${notice}';
}

// Path: chase.alerts
class _Translations$chase$alerts$ja extends Translations$chase$alerts$en {
	_Translations$chase$alerts$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'アラート';
	@override String get newRef => '新しい参照コード';
	@override String get newBand => '新しいバンド';
	@override String get newMode => '新しいモード';
	@override String get unconfirmed => '未確認';
}

// Path: chase.imports
class _Translations$chase$imports$ja extends Translations$chase$imports$en {
	_Translations$chase$imports$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String importFrom({required Object label}) => '${label}をインポート';
	@override String pickTitle({required Object file}) => '${file}を次としてインポート';
	@override String done({required Object file, required Object program, required Object count}) => '${file}から${program}のエントリーを${count}件インポートしました';
	@override String doneSkipped({required Object file, required Object program, required Object count, required Object skipped}) => '${file}から${program}のエントリーを${count}件インポートし、読み取れなかった${skipped}件をスキップしました';
	@override String nothing({required Object file, required Object program}) => '${file}には${program}がインポートできるものがありません';
	@override String failed({required Object program, required Object file}) => '${program}は${file}を読み取れませんでした';
	@override String unreadable({required Object program, required Object file, required Object skipped}) => '${program}は${file}の${skipped}件のレコードを1件も読み取れませんでした';
	@override String noProgram({required Object file}) => '${file}をインポートできるチェイスプログラムはありません';
}

// Path: dialogs.lookupDespiteAssistance
class _Translations$dialogs$lookupDespiteAssistance$ja extends Translations$dialogs$lookupDespiteAssistance$en {
	_Translations$dialogs$lookupDespiteAssistance$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'オンラインで検索しますか？';
	@override String get body => 'このオペレーションではアシストが無効になっています。すべてのQSOを検索すると、今回に限りQRZなどのオンラインサービスを使用します。';
	@override String bodyRules({required Object rules}) => 'このオペレーションでは、${rules}のルールに従うためアシストが無効になっています。すべてのQSOを検索すると、今回に限りQRZなどのオンラインサービスを使用します。';
	@override String get action => 'オンラインで検索';
}

// Path: dialogs.callChange
class _Translations$dialogs$callChange$ja extends Translations$dialogs$callChange$en {
	_Translations$dialogs$callChange$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String invalidCallsign({required Object call}) => '無効なコールサイン: ${call}';
	@override String invalidCallsigns({required Object calls}) => '無効なコールサイン: ${calls}';
	@override String operatorSoFar({required Object previous, required Object typed}) => 'これまでは${previous}が運用していました。新しいコンタクトには${typed}が記録されます。';
	@override String operatorNoneSoFar({required Object typed}) => 'これまでオペレーターは記録されていません。新しいコンタクトには${typed}が記録されます。';
	@override String operatorSeveral({required Object calls, required Object typed}) => 'このオペレーションにはすでに${calls}によるコンタクトがあります。${typed}は新しいコンタクトにのみ記録されます。';
	@override String operatorRestamp({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '記録済みの${count}件すべてのコンタクトのオペレーターとしても${typed}を記録する',
	);
	@override String get operatorSeveralStations => '複数のステーションでオンエアする場合、オペレーターを個別に記録することには対応していません';
	@override String get contactsUnreadable => 'このオペレーションのコンタクトを読み取れなかったため、ここでコールサインを変更しても、コンタクトの更新は提案されません';
	@override String restampFailed({required Object error}) => '記録済みのコンタクトを更新できなかったため、変更は行われませんでした: ${error}';
	@override String restampShortfall({required Object planned, required Object written}) => '${planned}件中${written}件のコンタクトを更新しました。残りはもうこのオペレーションにありません';
}

// Path: operation.tabs
class _Translations$operation$tabs$ja extends Translations$operation$tabs$en {
	_Translations$operation$tabs$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String qsos({required Object count}) => '${count} QSO';
	@override String get info => 'Info';
	@override String get spots => 'スポット';
	@override String get map => '地図';
	@override String get qsosPlain => 'QSO';
	@override String get clock => '時計';
	@override String get weather => '天気';
	@override String get website => 'Webサイト';
	@override String get remoteScreen => 'リモート画面';
	@override String get solar => '太陽活動';
	@override String get radio => '無線機';
	@override String get summaries => 'オペレーション概要';
}

// Path: operation.positions
class _Translations$operation$positions$ja extends Translations$operation$positions$en {
	_Translations$operation$positions$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get nobodyYet => 'このオペレーションを共有している他の運用ポジションはまだありません。';
	@override String positionLabel({required Object number}) => 'ポジション: ${number}';
	@override String operatorLabel({required Object call}) => 'Op: ${call}';
	@override String get unnamedPosition => '別のポジション';
	@override String get thisDevice => '自局の運用ポジション';
	@override String get nameIn => ' @ ';
	@override String get panelTitle => 'ポジション';
	@override String get panelDescription => 'このオペレーションを共有している各運用ポジションが今記録している内容です。';
}

// Path: operation.lifecycle
class _Translations$operation$lifecycle$ja extends Translations$operation$lifecycle$en {
	_Translations$operation$lifecycle$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get paused => '一時停止中';
	@override String pausedFor({required Object time}) => '一時停止中（${time}）';
	@override String get completed => 'オペレーション完了';
	@override String get start => '開始を記録';
	@override String get pause => '一時停止';
	@override String get continueOperation => '続行';
	@override String get restart => '再開';
	@override String get exports => 'エクスポート';
	@override String get end => 'オペレーションを終了';
	@override String get moveFailed => 'オペレーションの状態を変更できませんでした';
	@override String get started => '開始';
	@override String get restarted => '再開';
	@override String restartedAfter({required Object time, required Object name}) => '${time}後に${name}';
	@override String get finished => '終了';
	@override String finishedWith({required Object name, required Object time, required Object qsos}) => '${name}、${time}で${qsos}';
	@override String lastExportAgo({required Object time}) => '最終エクスポート\n${time}';
	@override String lastExportOn({required Object date}) => '最終エクスポート\n${date}';
	@override String get justNow => 'たった今';
	@override String minutesAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${count}分前',
	);
	@override String hoursAgo({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${count}時間前',
	);
}

// Path: operation.menu
class _Translations$operation$menu$ja extends Translations$operation$menu$en {
	_Translations$operation$menu$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get showRstFields => 'RSTフィールドを表示';
	@override String get showStateField => '州フィールドを表示';
	@override String get showGridField => 'グリッドフィールドを表示';
	@override String get showOptionalFields => '任意のロギングフィールドを表示';
	@override String get includeOurExchange => 'ロギングフィールドに自局の交換情報を含める';
	@override String get showDeletedQsos => '削除したQSOを表示';
	@override String get showDeletedOps => '削除したオペレーションを表示';
	@override String get showQsoNumbers => 'QSO番号を表示';
	@override String get lookupAllQsos => 'すべてのQSOを検索';
	@override String get loggingSettingsTitle => 'ロギング設定';
	@override String get actionsSection => 'アクション';
}

// Path: operation.layout
class _Translations$operation$layout$ja extends Translations$operation$layout$en {
	_Translations$operation$layout$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'パネルを追加';
	@override String get availableSection => '利用可能なパネル';
	@override String panelSettings({required Object panel}) => '${panel}の設定';
	@override String get panelSettingsAction => 'パネル設定';
	@override String get panelImportFile => 'ファイルからインポート…';
	@override String get panelExportFile => 'ファイルにエクスポート…';
	@override String panelFileSaved({required Object location}) => '${location}に保存しました';
	@override String panelFileFailed({required Object error}) => 'ファイルを保存できませんでした: ${error}';
	@override String panelFileUnreadable({required Object error}) => 'そのファイルを読み込めませんでした: ${error}';
	@override String panelImportFailed({required Object panel}) => '${panel}はそのファイルを取り込めませんでした';
	@override String panelMenuFailed({required Object panel, required Object entry}) => '${panel}は「${entry}」を実行できませんでした';
	@override String panelSettingsFailed({required Object panel}) => '${panel}は設定を保存できませんでした';
	@override String get viewName => 'オペレーションビュー';
	@override String get viewOptions => 'ビューのレイアウトオプション';
	@override String get viewTitleBuiltIn => 'このビューはアプリに組み込まれており、名前も固定です';
	@override String get resetOptions => 'デフォルトに戻す';
	@override String get removePane => '削除';
	@override String resetPaneConfirm({required Object panel}) => '${panel}をデフォルトに戻しますか？';
	@override String get resetPaneConfirmBody => 'タイトル、ヘッダー、サイズがデフォルトに戻ります。レイアウトの他の部分はそのままです。';
	@override String get resetViewConfirm => 'このビューをデフォルトのレイアウトに戻しますか？';
	@override String get resetViewConfirmBody => 'パネルはデフォルトの配置に戻り、ビューと各パネルのオプションもデフォルトに戻ります。';
	@override String paneOptionsTitle({required Object panel}) => '${panel}のレイアウト設定';
	@override String get paneTitle => 'タイトル';
	@override String get paneShowHeader => 'ヘッダーを表示';
	@override String get paneShowHeaderTabset => 'このペインがグループを共有している間は常に表示されます。ヘッダーから他のペインに切り替えるためです';
	@override String get paneInherit => 'アプリと同じ';
	@override String get searchHint => 'パネルを検索';
	@override String get noPanelsMatch => '検索に一致するパネルはありません。';
	@override String get nothingToAdd => 'このビューには追加できるパネルがすでにすべてあります';
	@override String addPanel({required Object panel}) => '${panel}を追加';
	@override String showPreview({required Object panel}) => '${panel}をプレビュー';
	@override String missingExtension({required Object name}) => '拡張機能「${name}」が見つかりません';
	@override String get missingExtensionEnable => '有効にする';
	@override String get missingExtensionInstall => 'インストール…';
	@override String get missingExtensionWontRun => 'このバージョンは動作しません。設定 › 拡張機能でアップデートしてください。';
	@override String get missingExtensionUnavailable => 'このアプリでは利用できません';
	@override String get missingExtensionNotInCatalog => 'カタログにありません';
	@override String get missingExtensionCatalogUnreachable => 'カタログに接続できませんでした。もう一度お試しください';
	@override String get missingExtensionFailed => 'うまくいきませんでした。もう一度お試しください';
	@override String get previewUnavailable => 'このパネルのプレビュー画像を表示できませんでした。';
	@override String get nestedPaneTitle => 'その他';
	@override late final _Translations$operation$layout$layouts$ja layouts = _Translations$operation$layout$layouts$ja._(_root);
	@override String get editLayout => 'レイアウトを編集';
	@override String get editingLayout => 'レイアウトを編集中';
	@override String get editingLayoutShort => '編集中';
	@override String get revertLayout => 'レイアウトの変更を破棄';
	@override String get done => '完了';
	@override String get layoutUnreadableTitle => 'レイアウトを読み込めませんでした';
	@override String get layoutUnreadableBody => '保存されたレイアウトを読み込めなかったため、代わりにデフォルトの配置を表示しています。このまま使うことを選ぶまで、元のレイアウトは上書きされません。';
	@override String get layoutUnreadableAction => 'このレイアウトを使用';
	@override String panelRenderFailed({required Object panel}) => '${panel}を表示できませんでした';
	@override String panelOverCharacters({required Object panel, required Object max}) => '${panel}を表示できませんでした: ${max}文字を超える内容が送られました';
	@override String panelOverElements({required Object panel, required Object max}) => '${panel}を表示できませんでした: アートワークの要素が${max}個を超えています';
	@override String panelOverDepth({required Object panel, required Object max}) => '${panel}を表示できませんでした: アートワークのネストが${max}階層を超えています';
	@override String panelNotArtwork({required Object panel}) => '${panel}を表示できませんでした: アートワークが自己完結していません';
	@override String panelOverLayers({required Object panel, required Object max}) => '${panel}を表示できませんでした: シーンのレイヤーが${max}個を超えています';
	@override String panelOverControls({required Object panel, required Object max}) => '${panel}を表示できませんでした: シーンのコントロールが${max}個を超えています';
	@override String panelOverItems({required Object panel, required Object max}) => '${panel}を表示できませんでした: シーンの一部で項目が${max}個を超えています';
	@override String panelOverStringLength({required Object panel, required Object max}) => '${panel}を表示できませんでした: シーンの文字列が${max}文字を超えています';
	@override String panelOverLayoutDepth({required Object panel, required Object max}) => '${panel}を表示できませんでした: レイアウトのネストが${max}階層を超えています';
	@override String get panelRenderRetry => '再試行';
	@override String get panelActionFailed => 'パネルの操作に失敗しました。もう一度お試しください。';
	@override late final _Translations$operation$layout$panels$ja panels = _Translations$operation$layout$panels$ja._(_root);
	@override String get htmlPanelUnsupported => 'このパネルにはWebビューが必要ですが、このプラットフォームでは提供されていません';
	@override String get htmlPanelUnsupportedOnWeb => 'このパネルにはWeb版では提供できないサンドボックスが必要です';
}

// Path: operation.export
class _Translations$operation$export$ja extends Translations$operation$export$en {
	_Translations$operation$export$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'オペレーションのエクスポート';
	@override String titleWithCount({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'オペレーションのエクスポート: ${n} QSO',
	);
	@override String get logTitle => 'ログのエクスポート';
	@override String get chaseTitle => 'チェイスのエクスポート';
	@override String get filesTitle => 'ファイルのエクスポート';
	@override String get cloudSync => 'Ham2Kクラウド同期';
	@override String get syncNow => '今すぐ同期';
	@override String get syncOff => '同期はオフです';
	@override String syncFailed({required Object error}) => '同期に失敗しました: ${error}';
	@override String get syncNotRun => '同期は実行されませんでした。設定でHam2Kクラウド同期を確認してください。';
	@override String get syncedOperation => 'オペレーションは同期済みです';
	@override String get unsyncedOperation => 'オペレーションに未同期の変更があります';
	@override String qsosInOperation({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '現在のオペレーションでのQSO数: ${n} QSO',
	);
	@override String qsosToExport({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'エクスポート対象: ${n} QSO',
	);
	@override String get progressTitle => 'エクスポート中';
	@override String progressCount({required num count, required Object n, required Object done}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${n}件中${done}件のQSO',
	);
	@override String qsosSynced({required Object total}) => '全${total}件のQSOが同期済み';
	@override String qsosPending({required Object total, required Object pending}) => '${total}件中${pending}件のQSOが同期保留中';
	@override String eventsSynced({required Object total}) => '${total}件のイベントマーカーが同期済み';
	@override String eventsPending({required Object total, required Object pending}) => '${total}件中${pending}件のイベントマーカーが保留中';
	@override String get loading => 'エクスポートオプションを読み込み中…';
	@override String get noOptions => '利用できるエクスポート形式がありません（拡張機能ランタイムがまだ起動中？）';
	@override String get nothingLogged => 'エクスポートするものはまだありません。このオペレーションにはQSOがありません。';
	@override String get share => '共有';
	@override String saveFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${n}件のファイルを保存',
	);
	@override String shareFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${n}件のファイルを共有',
	);
	@override String exportFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${n}件のファイルをエクスポート',
	);
	@override String downloadFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${n}件のファイルをダウンロード',
	);
	@override String saveCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${n}件の結合ファイルを保存',
	);
	@override String saveAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '全${n}件のファイルを保存',
	);
	@override String shareCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${n}件の結合ファイルを共有',
	);
	@override String shareAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '全${n}件のファイルを共有',
	);
	@override String exportCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${n}件の結合ファイルをエクスポート',
	);
	@override String exportAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '全${n}件のファイルをエクスポート',
	);
	@override String downloadCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${n}件の結合ファイルをダウンロード',
	);
	@override String downloadAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '全${n}件のファイルをダウンロード',
	);
	@override String saveOne({required Object name}) => '${name}を保存';
	@override String shareOne({required Object name}) => '${name}を共有';
	@override String exportOne({required Object name}) => '${name}をエクスポート';
	@override String downloadOne({required Object name}) => '${name}をダウンロード';
	@override String stashFiles({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${n}件のファイルをスタッシュ',
	);
	@override String stashCombined({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${n}件の結合ファイルをスタッシュ',
	);
	@override String stashAll({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '全${n}件のファイルをスタッシュ',
	);
	@override String get settingsButton => 'エクスポート設定';
	@override String get settingsTitle => 'エクスポート設定';
	@override late final _Translations$operation$export$compactFileNames$ja compactFileNames = _Translations$operation$export$compactFileNames$ja._(_root);
	@override late final _Translations$operation$export$includePrivateData$ja includePrivateData = _Translations$operation$export$includePrivateData$ja._(_root);
	@override String get resultTitle => 'エクスポート完了';
	@override String get resultFailedTitle => 'エクスポート失敗';
	@override String get resultPartialTitle => 'エクスポート未完了';
	@override String get replaceTitle => '既存のファイルを置き換えますか？';
	@override String replace({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'このフォルダーにはすでに${count}件のファイルがあります: ${names}。置き換えますか？',
	);
	@override String get replaceConfirm => '置き換える';
	@override String notGenerated({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '次のファイルを作成できませんでした:',
	);
	@override String saveSuccess({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${n}件のファイルを${path}にエクスポートしました',
	);
	@override String saveSuccessNamed({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${n}件のファイルをエクスポートしました: ${path}',
	);
	@override String shareSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${n}件のファイルを共有しました',
	);
	@override String downloadSuccess({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${n}件のファイルをダウンロードしました',
	);
	@override String exportFailed({required Object error}) => 'エクスポートに失敗しました: ${error}';
	@override late final _Translations$operation$export$stash$ja stash = _Translations$operation$export$stash$ja._(_root);
	@override late final _Translations$operation$export$push$ja push = _Translations$operation$export$push$ja._(_root);
}

// Path: operation.spots
class _Translations$operation$spots$ja extends Translations$operation$spots$en {
	_Translations$operation$spots$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get empty => 'フィルターに一致するスポットはありません';
	@override String get disabledNoLocal => 'このオペレーションではスポットが無効で、手動入力のスポットもありません';
	@override String get disabledLocalOff => 'このオペレーションではスポットが無効です。設定 › スポッティングでローカルスポットを有効にしてください';
	@override String error({required Object error}) => 'スポットの読み込みに失敗しました: ${error}';
	@override String get unknownBand => 'その他';
	@override String get auto => '自動';
	@override String autoValue({required Object value}) => '自動（現在${value}）';
	@override String valueAuto({required Object value}) => '${value}（自動）';
	@override String get any => 'すべて';
	@override String get allBands => 'すべてのバンド';
	@override String get allModes => 'すべてのモード';
	@override String get phoneAndCw => '電話とCW';
	@override String spotsCount({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${count}スポット',
	);
	@override String spotsCountFiltered({required Object total, required Object count}) => '${total}件中${count}件のスポットを表示';
	@override String pendingUpdates({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '更新して${count}件の変更を表示',
	);
	@override String ageMinutes({required Object minutes}) => '${minutes}分';
	@override String get callsOfNote => '注目のコール';
	@override String get yourSpots => '自局のスポット';
	@override String get picks => 'アシスタントのおすすめ';
	@override String hiddenByAssistants({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${names}により${count}件のスポットが非表示',
	);
	@override String get showHidden => '表示';
	@override String get hideHidden => '非表示';
	@override String get allSpots => 'すべてのスポット';
	@override late final _Translations$operation$spots$continents$ja continents = _Translations$operation$spots$continents$ja._(_root);
	@override late final _Translations$operation$spots$filters$ja filters = _Translations$operation$spots$filters$ja._(_root);
	@override String get unavailableTitle => 'スポットを利用できません';
	@override String unavailableText({required Object sources}) => '${sources}が応答しませんでした。';
	@override String get failedTitle => 'スポットソースのエラー';
	@override String failedText({required Object sources}) => '${sources}がエラーを返しました。';
	@override String get slideLogIt => 'ログに記録';
	@override String get slideIgnore => '無視';
	@override String get slideRestore => '元に戻す';
	@override late final _Translations$operation$spots$logConflict$ja logConflict = _Translations$operation$spots$logConflict$ja._(_root);
}

// Path: operation.import
class _Translations$operation$import$ja extends Translations$operation$import$en {
	_Translations$operation$import$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get integrationsTitle => '連携';
	@override String integrationSettingsButton({required Object title}) => '${title}の設定';
	@override String get manageIntegrationExtensions => '連携用の拡張機能を管理…';
	@override String get importAdifAction => 'ADIFからQSOをインポート';
	@override String get protocolStatusReceiving => 'データ受信中';
	@override String get protocolStatusNoData => '最近データを受信していません';
	@override String protocolBindError({required Object error}) => '待ち受けを開始できませんでした: ${error}';
	@override String get protocolPortShared => 'ポートは別のアプリが使用中です';
	@override String captureFailed({required Object error}) => '受信したQSOを保存できなかったため、再試行しています: ${error}';
	@override String listenFor({required Object program}) => '${program}を待ち受ける';
	@override String listenerOffer({required Object program}) => '拡張機能をインストールすると、${program}で記録したQSOを取り込めます';
	@override String get heardSectionTitle => 'QSOを待ち受け中';
	@override String get senderThisComputer => 'このパソコン';
	@override String get senderNetwork => 'ネットワーク';
	@override String get senderNothingHeard => 'まだ何もありません';
	@override String senderComputer({required Object name, required Object address}) => '${name}（${address}）';
	@override String get thisDeviceNoAddress => '（このパソコンはネットワークに接続されていません）';
	@override String senderApps({required Object address, required Object apps}) => '${address}の${apps}';
	@override String senderAppsThisComputer({required Object apps}) => 'このパソコンの${apps}';
	@override String senderAppsNetwork({required Object apps}) => 'ネットワーク上の${apps}';
	@override String senderAdded({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${count}件のQSOを追加しました',
	);
	@override String senderWaiting({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${count}件のQSOが待機中',
	);
	@override String get senderAddToOperation => 'オペレーションに追加';
	@override String get senderAddToChasing => 'チェイスに追加';
	@override String get senderStopAdding => '追加を停止';
	@override String stationMismatch({required Object call}) => '${call}として記録されています（このオペレーションのステーションではありません）';
	@override String stationMismatchChasing({required Object call}) => '${call}として記録されています（チェイス用のステーションではありません）';
	@override String get discardAction => '破棄';
	@override String waitingStatus({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${programs}からの新しいQSO: ${count}件',
	);
	@override String get gapDialogTitle => '以前に取り込んだものも含めますか？';
	@override String gapDialogBody({required Object count}) => 'データが途切れる前に、さらに${count}件のQSOが取り込まれています。それらも含めますか？';
	@override String get gapDialogRecentOnly => '最近のものだけ';
	@override String gapDialogIncludeAll({required Object count}) => '${count}件すべてを含める';
}

// Path: map.outlineIssue
class _Translations$map$outlineIssue$ja extends Translations$map$outlineIssue$en {
	_Translations$map$outlineIssue$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get link => '問題がありますか？';
	@override String get title => '輪郭の問題を報告';
	@override String get reference => '対象の輪郭';
	@override String get severity => 'どの程度の問題ですか？';
	@override String get minor => '軽微';
	@override String get major => '重大';
	@override String get explanation => '何が問題ですか？';
	@override String get explanationHint => '輪郭のどこが、どう間違っているか';
	@override String get send => '送信';
	@override String get sending => '報告を送信しています。ありがとうございます';
	@override String get copy => '報告をコピー';
	@override String get notSent => '報告を送信できませんでした';
	@override String get copied => '報告をコピーしました';
	@override String get notCopied => '報告をコピーできませんでした';
}

// Path: map.postcard
class _Translations$map$postcard$ja extends Translations$map$postcard$en {
	_Translations$map$postcard$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get button => 'オペレーションのポストカード';
	@override String title({required Object title}) => '${title}のポストカード';
	@override String get portrait => '縦向き';
	@override String get landscape => '横向き';
	@override String get square => '正方形';
	@override String get save => '保存…';
	@override String get download => 'ダウンロード';
	@override String get share => '共有';
	@override String get copy => 'コピー';
	@override String get copied => 'クリップボードにコピーしました';
	@override String saved({required Object path}) => '${path}に保存しました';
	@override String downloaded({required Object name}) => '${name}をダウンロードしました';
	@override String savedMany({required Object count, required Object path}) => '${count}枚の画像を${path}に保存しました';
	@override String savedFiles({required Object names}) => '${names}を保存しました';
	@override String savePartial({required Object error, required Object names}) => '${error}（${names}はすでに保存済みです）';
	@override String savePartialFirst({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${error}（最初の${count}ページはすでに保存済みです）',
	);
	@override String get saveToPhotos => '「写真」に保存';
	@override String get saveToGallery => 'ギャラリーに保存';
	@override String get saveToFiles => '「ファイル」に保存…';
	@override String get savedToPhotos => '「写真」に保存しました';
	@override String savedManyToPhotos({required Object count}) => '${count}枚の画像を「写真」に保存しました';
	@override String get savedToGallery => 'ギャラリーに保存しました';
	@override String savedManyToGallery({required Object count}) => '${count}枚の画像をギャラリーに保存しました';
	@override String get photosDenied => 'このアプリの「写真」へのアクセスがオフになっています。「設定」で「写真の追加のみ」を許可してください';
	@override String get photosRestricted => 'このデバイスでは、スクリーンタイムまたはデバイスプロファイルによって「写真」への追加が制限されています';
	@override String downloadedMany({required Object count}) => '${count}枚の画像をダウンロード中です。ブラウザーに確認を求められたら許可してください';
	@override String get mapLeftOut => '地図を読み込めなかったため、省略しました';
	@override String withMapLeftOut({required Object outcome}) => '${outcome}（地図は読み込めなかったため省略しました）';
	@override String continued({required Object title}) => '${title}（続き）';
	@override String get previousPage => '前のページ';
	@override String get nextPage => '次のページ';
	@override String pageOf({required Object count, required Object page}) => '${count}ページ中${page}ページ目';
	@override String bandQsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${count} Q',
	);
	@override String get options => 'ポストカードのオプション';
	@override String get bandLegend => 'バンドの凡例を表示';
	@override String get grayline => 'グレーラインを表示';
	@override String get sectionsAndOrder => '概要のセクションと順序';
	@override String get sectionDays => '日ごと';
	@override String get reset => 'リセット';
	@override String failed({required Object error}) => 'ポストカードを作成できませんでした: ${error}';
	@override String get mapNotReady => '地図の読み込みが完了しませんでした。接続を確認して、もう一度お試しください。';
	@override String saveFailed({required Object error}) => 'ポストカードを保存できませんでした: ${error}';
	@override String get copyFailed => 'クリップボードに画像をコピーできませんでした。もう一度お試しください。';
	@override String get shareFailed => 'ポストカードを共有できませんでした。もう一度お試しください。';
	@override String get fileName => 'postcard';
}

// Path: activitiesView.gpsOrReference
class _Translations$activitiesView$gpsOrReference$ja extends Translations$activitiesView$gpsOrReference$en {
	_Translations$activitiesView$gpsOrReference$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'どの場所を使用しますか？';
	@override String body({required Object ref, required Object distance}) => 'GPSの位置情報は${ref}から${distance}離れています';
	@override String refBody({required Object ref, required Object other, required Object distance}) => '${ref}は${other}から${distance}離れています';
	@override String get gps => 'GPSの位置情報';
	@override String get currentGps => '現在のGPS位置情報';
	@override String get liveGps => 'リアルタイムのGPS位置情報';
	@override String liveGpsNow({required Object grid}) => '現在は${grid}、5分ごとに更新';
	@override String get liveGpsFailed => 'リアルタイムのGPS位置情報を変更できませんでした';
}

// Path: loggingControls.info
class _Translations$loggingControls$info$ja extends Translations$loggingControls$info$en {
	_Translations$loggingControls$info$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get noQsos => 'まだQSOがありません…オンエアしましょう！';
	@override String get qsoCountOne => '1 QSO';
	@override String qsoCountOther({required Object count}) => '${count} QSO';
	@override String qsosInTime({required Object time, required Object count}) => '${time}で${count}';
	@override String ratePerHour({required Object rate}) => '${rate} QSO/h';
	@override String rateWithSplit({required Object rate, required Object paused, required Object active}) => '${rate}（休止${paused}、運用${active}）';
	@override String ratePerDay({required Object rate}) => '${rate} QSO/日';
	@override String sinceLast({required Object time}) => '最後から${time}';
	@override String ratePer10({required Object rate}) => '最後の10件で${rate} Q/h';
	@override String ratePer100({required Object rate}) => '最後の100件で${rate} Q/h';
	@override String distanceTo({required Object distance}) => '${distance} →';
	@override String distanceBearingTo({required Object distance, required Object bearing}) => '${distance}（${bearing}°）→';
	@override String distanceBearingsTo({required Object distance, required Object bearing, required Object reverse}) => '${distance}（${bearing}° / ${reverse}°）→';
	@override String distanceAway({required Object distance}) => '${distance} 離れた所';
	@override String distanceBearingAway({required Object distance, required Object bearing}) => '${distance}（${bearing}°）離れた所';
	@override String distanceBearingsAway({required Object distance, required Object bearing, required Object reverse}) => '${distance}（${bearing}° / ${reverse}°）離れた所';
	@override String noticeFromScorer({required Object scorer, required Object notice}) => '${scorer}: ${notice}';
	@override String get noticeDupe => '重複！';
	@override String get noticeNewBand => '新しいバンド';
	@override String get noticeNewMode => '新しいモード';
	@override String get noticeNewDXCC => '新しいDXCC';
	@override String get noticeNewState => '新しい州';
	@override String get noticeNewProvince => '新しい都道府県';
	@override String get noticeNewDay => '新しい日';
	@override String get noticeNewRef => '新しい参照コード';
	@override String get noticeNewMult => '新しいマルチ';
	@override String get noticeNewZone => '新しいゾーン';
	@override String get noticeInvalidMode => 'モード違い';
	@override String get noticeInvalidBand => 'バンド違い';
	@override String get noticeInvalidCategory => '交信対象外';
	@override String get noticeOverTime => '時間超過';
	@override String get noticeWorkedBefore => '交信済み';
	@override String get noticeNewPark => '新しい公園';
	@override String get noticeNewSection => '新しいセクション';
	@override String get noticeBonusStation => 'ボーナス局！';
	@override String get noticeMissingExchange => '交換情報なし';
	@override String get noticeInvalidExchange => '交換情報が不正';
	@override String get noticeUnknownEvent => '不明なイベント';
	@override String get noticeIncompleteCall => 'コール不完全、得点対象外';
	@override String get noticeOurGrid => '自局のグリッドを設定';
	@override String get noticeRareCounty => 'レアな郡！';
	@override String get noticeOurLocation => '自局の郡を設定';
	@override String get noticeShortGrid => 'グリッドが短すぎます';
}

// Path: qsoList.find
class _Translations$qsoList$find$ja extends Translations$qsoList$find$en {
	_Translations$qsoList$find$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String menuItem({required Object shortcut}) => 'ログ内を検索（${shortcut}）';
	@override String get menuItemNoShortcut => 'ログ内を検索';
	@override String get hint => 'QSO番号またはコールサイン';
	@override String get noMatches => '一致なし';
	@override String get noOperationQsos => 'このオペレーションにQSOはありません';
	@override String get noPeriodQsos => 'この期間にQSOはありません';
	@override String get outsideQsosOne => '現在のオペレーション以外でのQSO数: 1 QSO';
	@override String outsideQsosOther({required Object count}) => '現在のオペレーション以外でのQSO数: ${count} QSO';
	@override String get pastQsosOne => '過去のQSO数: 1 QSO';
	@override String pastQsosOther({required Object count}) => '過去のQSO数: ${count} QSO';
}

// Path: callInfo.history
class _Translations$callInfo$history$ja extends Translations$callInfo$history$en {
	_Translations$callInfo$history$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String last7days({required Object n}) => '過去7日間: ${n}件';
	@override String today({required Object n}) => '今日: ${n}件';
	@override String qsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${n} QSO',
	);
}

// Path: settings.theme
class _Translations$settings$theme$ja extends Translations$settings$theme$en {
	_Translations$settings$theme$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'テーマモード';
	@override String get system => 'システム設定に従う';
	@override String get light => 'ライト';
	@override String get dark => 'ダーク';
}

// Path: settings.themeDescription
class _Translations$settings$themeDescription$ja extends Translations$settings$themeDescription$en {
	_Translations$settings$themeDescription$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get system => 'システム設定に従っています';
	@override String get light => '常にライトモード';
	@override String get dark => '常にダークモード';
}

// Path: settings.fontScaleOpts
class _Translations$settings$fontScaleOpts$ja extends Translations$settings$fontScaleOpts$en {
	_Translations$settings$fontScaleOpts$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get smallestMinusMinus => '最小--';
	@override String get smallestMinus => '最小-';
	@override String get smallest => '最小';
	@override String get smaller => '小さい';
	@override String get normal => '標準';
	@override String get larger => '大きい';
	@override String get largest => '最大';
	@override String get largestPlus => '最大+';
	@override String get largestPlusPlus => '最大++';
}

// Path: settings.keepDeviceAwake
class _Translations$settings$keepDeviceAwake$ja extends Translations$settings$keepDeviceAwake$en {
	_Translations$settings$keepDeviceAwake$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '端末のスリープを無効化';
	@override String get descriptionOn => 'ロギング画面の表示中と同期中はスリープを防止しています';
	@override String get descriptionOff => '通常どおりスリープを許可しています';
}

// Path: settings.layoutDensityOpts
class _Translations$settings$layoutDensityOpts$ja extends Translations$settings$layoutDensityOpts$en {
	_Translations$settings$layoutDensityOpts$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get auto => '自動';
	@override String get densest => '最高密度';
	@override String get dense => '高密度';
	@override String get normal => '標準';
	@override String get sparse => '低密度';
	@override String get sparsest => '最低密度';
}

// Path: settings.distanceUnitsOpts
class _Translations$settings$distanceUnitsOpts$ja extends Translations$settings$distanceUnitsOpts$en {
	_Translations$settings$distanceUnitsOpts$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get kilometers => 'キロメートル';
	@override String get miles => 'マイル';
}

// Path: settings.logging
class _Translations$settings$logging$ja extends Translations$settings$logging$en {
	_Translations$settings$logging$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ロギング';
	@override late final _Translations$settings$logging$leftieMode$ja leftieMode = _Translations$settings$logging$leftieMode$ja._(_root);
	@override late final _Translations$settings$logging$countryFlags$ja countryFlags = _Translations$settings$logging$countryFlags$ja._(_root);
	@override late final _Translations$settings$logging$countryFlagsDescription$ja countryFlagsDescription = _Translations$settings$logging$countryFlagsDescription$ja._(_root);
	@override late final _Translations$settings$logging$suggestDefaultOperator$ja suggestDefaultOperator = _Translations$settings$logging$suggestDefaultOperator$ja._(_root);
	@override late final _Translations$settings$logging$showBearing$ja showBearing = _Translations$settings$logging$showBearing$ja._(_root);
	@override late final _Translations$settings$logging$showReverseBearing$ja showReverseBearing = _Translations$settings$logging$showReverseBearing$ja._(_root);
	@override late final _Translations$settings$logging$swapLoggingFields$ja swapLoggingFields = _Translations$settings$logging$swapLoggingFields$ja._(_root);
	@override late final _Translations$settings$logging$swapLoggingFieldsDescription$ja swapLoggingFieldsDescription = _Translations$settings$logging$swapLoggingFieldsDescription$ja._(_root);
	@override late final _Translations$settings$logging$trackOpStyle$ja trackOpStyle = _Translations$settings$logging$trackOpStyle$ja._(_root);
	@override late final _Translations$settings$logging$trackOpStyleDescription$ja trackOpStyleDescription = _Translations$settings$logging$trackOpStyleDescription$ja._(_root);
	@override late final _Translations$settings$logging$alwaysShowStyle$ja alwaysShowStyle = _Translations$settings$logging$alwaysShowStyle$ja._(_root);
	@override late final _Translations$settings$logging$autoAdvanceFields$ja autoAdvanceFields = _Translations$settings$logging$autoAdvanceFields$ja._(_root);
	@override late final _Translations$settings$logging$defaultReport$ja defaultReport = _Translations$settings$logging$defaultReport$ja._(_root);
	@override late final _Translations$settings$logging$defaultReportCW$ja defaultReportCW = _Translations$settings$logging$defaultReportCW$ja._(_root);
	@override String invalidReport({required Object example}) => 'レポートが不完全です: ${example}のように数字で入力してください';
	@override late final _Translations$settings$logging$defaultReportFT8$ja defaultReportFT8 = _Translations$settings$logging$defaultReportFT8$ja._(_root);
	@override late final _Translations$settings$logging$numbersRow$ja numbersRow = _Translations$settings$logging$numbersRow$ja._(_root);
	@override late final _Translations$settings$logging$numbersRowExtra$ja numbersRowExtra = _Translations$settings$logging$numbersRowExtra$ja._(_root);
	@override late final _Translations$settings$logging$numbersRowVibrate$ja numbersRowVibrate = _Translations$settings$logging$numbersRowVibrate$ja._(_root);
	@override String get bands => '優先バンド';
	@override String get modes => '優先モード';
}

// Path: settings.catServer
class _Translations$settings$catServer$ja extends Translations$settings$catServer$en {
	_Translations$settings$catServer$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'CATサーバー';
	@override String get description => '他のアプリ（WSJT-X、ログプログラムなど）がHam2K Power Logger経由で無線機を制御できるようにします。';
	@override String get protocol => 'プロトコル';
	@override late final _Translations$settings$catServer$protocolOpts$ja protocolOpts = _Translations$settings$catServer$protocolOpts$ja._(_root);
	@override String get port => 'ポート';
	@override String get openAccess => 'オープンアクセス';
	@override String get openAccessOn => 'ローカルネットワーク上のどのパソコンからでも接続できます。';
	@override String get openAccessOff => 'このパソコン上のアプリのみ接続できます。';
	@override String get allowTransmit => 'アプリからの送信を許可';
	@override String allowTransmitOn({required Object minutes}) => 'アプリは無線機のPTTを、1回につき最大${minutes}分までオンにできます。';
	@override String allowTransmitOnNetwork({required Object minutes}) => 'ローカルネットワーク上のどのパソコンのアプリも、無線機のPTTを1回につき最大${minutes}分までオンにできます。';
	@override String get allowTransmitOff => 'アプリは無線機のPTTをオンにできません。VOXか、アプリ独自のPTT設定を使ってください。';
	@override String get allowTransmitUnsupported => 'メインVFOの無線機はHam2K Power LoggerからPTTをオンにできないため、アプリはこの無線機で送信できません。';
	@override String get off => 'オフ。';
	@override String starting({required Object protocol}) => '${protocol}、起動中…';
	@override String listening({required Object protocol, required Object port, required Object clients}) => '${protocol}、ポート${port}で待ち受け中。接続中のクライアント: ${clients}。';
	@override String listeningNoRadio({required Object protocol, required Object port}) => '${protocol}、ポート${port}で待ち受け中ですが、メインVFOの無線機が接続されていません。';
	@override String failed({required Object protocol, required Object port, required Object error}) => '${protocol}はポート${port}で待ち受けできません: ${error}';
	@override String portInUse({required Object protocol, required Object port}) => '${protocol}はポート${port}で待ち受けできません: 別のプログラム（多くの場合は${protocol}自体）が使用しています。そのプログラムを終了するか、別のポートを選択してください。';
	@override String portDenied({required Object protocol, required Object port}) => '${protocol}はポート${port}で待ち受けできません: このパソコンでは許可されていません。1024より大きいポートを選択してください。';
	@override String stopped({required Object protocol, required Object port}) => '${protocol}はポート${port}での待ち受けを停止しました。再試行中…';
}

// Path: settings.cluster
class _Translations$settings$cluster$ja extends Translations$settings$cluster$en {
	_Translations$settings$cluster$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'DXクラスター';
	@override String get description => '拡張機能がオペレーターとしてログインし、スポットの投稿と読み取りを行うサーバーです。';
	@override String get connect => 'クラスターに接続';
	@override String get connectOn => '拡張機能は必要なときにクラスターに接続します';
	@override String get connectOff => 'クラスターには何も接続しません';
	@override String get nodeFilters => 'クラスター側にフィルターを設定';
	@override String get nodeFiltersOn => '拡張機能がクラスターから送られる内容を絞り込みます。他のクラスター用プログラムにも適用されます';
	@override String get nodeFiltersOff => 'クラスターは、自分のコールに設定されているフィルターを通過したものをすべて送ります';
	@override String get console => 'コンソールを表示';
	@override String get consoleDescription => 'クラスターから送られる内容の表示と、コマンドの入力';
	@override String get consoleTitle => 'クラスターコンソール';
	@override String get consoleConnect => '接続';
	@override String get consoleDisconnect => '切断';
	@override String get consoleCommand => 'コマンド';
	@override String get consoleEmpty => 'まだ何もありません。接続するか、拡張機能がクラスターを使うまでお待ちください。';
	@override String consoleRetry({required Object command}) => '再送信中: ${command}';
	@override String consoleGaveUp({required Object command, required Object reason}) => '未送信: ${command}（${reason}）';
	@override String get server => 'クラスターサーバー';
	@override String get selectServer => 'サーバーを選択';
	@override String get serverOther => 'その他';
	@override String serverOtherIncomplete({required Object node}) => 'ホストが未入力のため、スポットは${node}に送られます';
	@override String get customHost => 'サーバー';
	@override String get customPort => 'ポート';
	@override String get password => 'パスワード';
	@override String get passwordDescription => '必要な場合のみ';
	@override String passwordStored({required Object node}) => '${node}のパスワードは保存済みです';
	@override String get scrollback => '保持する行数';
	@override String scrollbackOpt({required Object count}) => '${count}行';
	@override String get connection => '接続';
	@override String get statusIdle => '未接続。拡張機能が必要とするときに接続します。タップしてテストできます。';
	@override String statusConnecting({required Object node}) => '${node}に接続中…';
	@override String statusConnected({required Object call, required Object node}) => '${call}として${node}に接続済み。';
	@override String statusFailed({required Object node, required Object reason}) => '${node}に接続できませんでした: ${reason}';
	@override String get statusUnsupported => 'Web版では利用できません。';
	@override String get statusOff => 'オフ。使用するには「クラスターに接続」をオンにしてください。';
	@override late final _Translations$settings$cluster$errors$ja errors = _Translations$settings$cluster$errors$ja._(_root);
}

// Path: settings.spotting
class _Translations$settings$spotting$ja extends Translations$settings$spotting$en {
	_Translations$settings$spotting$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'スポッティング';
	@override String get respotInterval => '自動再スポットの間隔';
	@override String minutes({required Object minutes}) => '${minutes}分';
	@override String get autoRespotByDefault => 'デフォルトで自動再スポット';
	@override String get autoRespotByDefaultOn => 'スポットを投稿すると、自動再スポッティングが有効になります';
	@override String get autoRespotByDefaultOff => '自動再スポッティングを有効にするには手動の操作が必要です';
	@override String get pulseBeforeRespot => '自動再スポットの前に点滅';
	@override String pulseBeforeRespotOn({required Object seconds}) => '再スポットの前の${seconds}秒間、スポッティングチップが青く点滅します';
	@override String get pulseBeforeRespotOff => '自動再スポットの前に点滅しません';
	@override String get localSpots => 'ローカルスポットを有効にする';
	@override String get localSpotsDescription => '聞こえた局のコールをスポットリストに保存します';
	@override String get destinations => '投稿先';
	@override String get destinationAll => 'すべてのスポット';
	@override String get destinationQrvQrt => 'QRVとQRTのみ';
	@override String get destinationExceptAuto => '自動再スポット以外すべて';
	@override String get destinationNone => 'スポットを投稿しない';
}

// Path: settings.radio
class _Translations$settings$radio$ja extends Translations$settings$radio$en {
	_Translations$settings$radio$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'CAT制御';
	@override String get loggingAndCat => 'ロギングとCAT';
	@override String get tuningSection => 'チューニング';
	@override String get keyerSection => 'キーヤー';
	@override String get servicesSection => 'サービス';
	@override String get stationConfigurationSection => 'ステーション設定';
	@override String get moreSettings => 'その他のステーション設定';
	@override late final _Translations$settings$radio$units$ja units = _Translations$settings$radio$units$ja._(_root);
	@override late final _Translations$settings$radio$pttKey$ja pttKey = _Translations$settings$radio$pttKey$ja._(_root);
	@override late final _Translations$settings$radio$smartVfoSnap$ja smartVfoSnap = _Translations$settings$radio$smartVfoSnap$ja._(_root);
	@override late final _Translations$settings$radio$snapDebounce$ja snapDebounce = _Translations$settings$radio$snapDebounce$ja._(_root);
	@override late final _Translations$settings$radio$snapLongMove$ja snapLongMove = _Translations$settings$radio$snapLongMove$ja._(_root);
	@override late final _Translations$settings$radio$snapMinMove$ja snapMinMove = _Translations$settings$radio$snapMinMove$ja._(_root);
	@override late final _Translations$settings$radio$snapMinSpeed$ja snapMinSpeed = _Translations$settings$radio$snapMinSpeed$ja._(_root);
	@override late final _Translations$settings$radio$enterSends$ja enterSends = _Translations$settings$radio$enterSends$ja._(_root);
	@override late final _Translations$settings$radio$keyerSpeed$ja keyerSpeed = _Translations$settings$radio$keyerSpeed$ja._(_root);
	@override late final _Translations$settings$radio$cwMessages$ja cwMessages = _Translations$settings$radio$cwMessages$ja._(_root);
	@override late final _Translations$settings$radio$keyerControl$ja keyerControl = _Translations$settings$radio$keyerControl$ja._(_root);
	@override late final _Translations$settings$radio$voiceMessages$ja voiceMessages = _Translations$settings$radio$voiceMessages$ja._(_root);
	@override late final _Translations$settings$radio$voiceWords$ja voiceWords = _Translations$settings$radio$voiceWords$ja._(_root);
	@override late final _Translations$settings$radio$avoidZeroBeat$ja avoidZeroBeat = _Translations$settings$radio$avoidZeroBeat$ja._(_root);
	@override late final _Translations$settings$radio$zeroBeatRange$ja zeroBeatRange = _Translations$settings$radio$zeroBeatRange$ja._(_root);
}

// Path: settings.help
class _Translations$settings$help$ja extends Translations$settings$help$en {
	_Translations$settings$help$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ヘルプとリソース';
	@override String get description => 'コミュニティとサポート';
	@override String get forums => 'Ham2K フォーラム';
	@override String get forumsDescription => 'ヘルプを見つける、フィードバックを提供する、アイデアを議論する…';
	@override String get chat => 'Ham2K チャット';
	@override String get chatDescription => 'オンラインコミュニティのDiscordサーバー';
	@override String get youtube => 'Ham2K YouTube';
	@override String get youtubeDescription => 'ビデオとライブストリーム';
	@override String get instagram => 'Ham2K Instagram';
	@override String get instagramDescription => '写真はいくらあっても困りませんから…';
	@override String get bluesky => 'Ham2K BlueSky';
	@override String get blueskyDescription => '新着・更新情報についてフォローする';
	@override String get contact => 'お問い合わせ';
	@override String get contactDescription => 'help@ham2k.com、ただし先にフォーラムやチャットをお試しください！';
}

// Path: settings.exports
class _Translations$settings$exports$ja extends Translations$settings$exports$en {
	_Translations$settings$exports$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'エクスポートとインポート';
	@override String get fileOptions => 'ファイルのエクスポートオプション';
	@override String get services => 'サービス';
	@override String serviceAccount({required Object account, required Object identity}) => '${account}: ${identity}';
}

// Path: settings.assistants
class _Translations$settings$assistants$ja extends Translations$settings$assistants$en {
	_Translations$settings$assistants$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'アシスタント';
	@override String get on => 'オペレーションを開いている間、見守っています';
	@override String get off => 'オフ';
	@override String get connectedApps => '接続アプリ';
	@override String get connectedAppsHint => 'ClaudeやGeminiなど、このパソコン上のエージェントアプリは、許可を得たうえで、halo-mcpコマンドを通じてHam2K Power Loggerに接続できます。';
	@override String get setupCommand => 'halo-mcpコマンド';
	@override String get setupClaudeCode => 'Claude Codeに追加';
	@override String get setupOtherApps => '別のエージェントアプリに追加';
	@override String get setupOtherAppsDescription => 'Claude Desktop、Cursor、Gemini CLIなどが読み込むmcpServersエントリーをコピーします';
	@override String get setupCopied => 'クリップボードにコピーしました';
	@override String get setupNoCommand => 'このビルドのHam2K Power Loggerにはhalo-mcpコマンドが含まれていません。';
	@override String get setupMoveApp => 'Ham2K Power Loggerは一時的な場所から実行されています。エージェントアプリを設定するには、アプリケーションフォルダーに移動してから、そこで開いてください。';
	@override String connectedAppsPortInUse({required Object port}) => '別のプログラムがポート${port}を使用しているか、システムが予約しているため、エージェントアプリは接続できません。';
	@override String connectedAppsCannotListen({required Object port}) => 'Ham2K Power Loggerがポート${port}で待ち受けできなかったため、エージェントアプリは接続できません。再試行を続けています。';
	@override String get appWatch => '閲覧のみ';
	@override String get appChange => '閲覧と変更';
	@override String get appRemove => '削除';
	@override String appConnected({required Object access}) => '${access} · 現在接続中';
	@override String appLauncher({required Object name, required Object launcher}) => '${name}（${launcher}が起動）';
}

// Path: settings.agentLink
class _Translations$settings$agentLink$ja extends Translations$settings$agentLink$en {
	_Translations$settings$agentLink$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String title({required Object name}) => '${name}を許可しますか？';
	@override String body({required Object name}) => '${name}がHam2K Power Loggerの使用を求めています。';
	@override String bodyLauncher({required Object launcher, required Object name}) => '${launcher}が起動した${name}が、Ham2K Power Loggerの使用を求めています。';
	@override String get watch => '閲覧';
	@override String get watchDetail => 'オペレーションとそのQSO、スポット、無線機、機器の情報を読み取り、ロギング中の操作を見て、メッセージを表示します。';
	@override String get change => '変更';
	@override String get changeDetail => 'QSOの入力、スポットのマーク、無線機と機器の制御、設定とレイアウトの変更を行います。';
	@override String stoppedWaiting({required Object name}) => '${name}は待機をやめました。許可すると、次に接続したときに利用できるようになります。';
	@override String get warning => '自分で起動したアプリだけを許可してください。名前はアプリ自身が名乗っているものです。許可した内容は、設定の「接続アプリ」で変更や削除ができます。';
	@override String get deny => '許可しない';
	@override String get allow => '許可';
}

// Path: settings.extensionSections
class _Translations$settings$extensionSections$ja extends Translations$settings$extensionSections$en {
	_Translations$settings$extensionSections$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get activities => 'アクティビティ';
	@override String get hunting => 'ハンティング';
	@override String get contests => 'コンテスト';
	@override String get lookups => '検索';
	@override String get dashboard => 'ダッシュボード';
}

// Path: settings.map
class _Translations$settings$map$ja extends Translations$settings$map$en {
	_Translations$settings$map$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '地図';
	@override late final _Translations$settings$map$style$ja style = _Translations$settings$map$style$ja._(_root);
	@override late final _Translations$settings$map$showCallsigns$ja showCallsigns = _Translations$settings$map$showCallsigns$ja._(_root);
	@override late final _Translations$settings$map$showGrayline$ja showGrayline = _Translations$settings$map$showGrayline$ja._(_root);
	@override late final _Translations$settings$map$movement$ja movement = _Translations$settings$map$movement$ja._(_root);
	@override late final _Translations$settings$map$framing$ja framing = _Translations$settings$map$framing$ja._(_root);
	@override late final _Translations$settings$map$styleOpts$ja styleOpts = _Translations$settings$map$styleOpts$ja._(_root);
}

// Path: settings.integrations
class _Translations$settings$integrations$ja extends Translations$settings$integrations$en {
	_Translations$settings$integrations$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '連携';
}

// Path: settings.linkSenders
class _Translations$settings$linkSenders$ja extends Translations$settings$linkSenders$en {
	_Translations$settings$linkSenders$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '他のアプリからのリンク';
	@override String get unknownSender => 'その他すべてのアプリ';
	@override String get allowed => '許可済み';
	@override String get denied => '拒否済み';
	@override String get remove => '削除';
}

// Path: settings.privacy
class _Translations$settings$privacy$ja extends Translations$settings$privacy$en {
	_Translations$settings$privacy$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'プライバシー';
	@override late final _Translations$settings$privacy$shareAppData$ja shareAppData = _Translations$settings$privacy$shareAppData$ja._(_root);
	@override late final _Translations$settings$privacy$shareOpData$ja shareOpData = _Translations$settings$privacy$shareOpData$ja._(_root);
	@override String get privacyPolicy => 'プライバシーポリシー';
	@override String get termsOfService => '利用規約';
}

// Path: settings.sync
class _Translations$settings$sync$ja extends Translations$settings$sync$en {
	_Translations$settings$sync$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'クラウド同期';
	@override String get moreSettings => 'その他の同期設定';
	@override String get enable => '同期を有効にする';
	@override String get deviceKey => 'デバイスキー';
}

// Path: settings.peers
class _Translations$settings$peers$ja extends Translations$settings$peers$en {
	_Translations$settings$peers$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '他のデバイス';
	@override String get enable => '他のデバイスに接続';
	@override String get enableDescription => 'ローカルネットワーク経由で、オペレーション、ロギング、CAT、GPSを他のデバイスと共有できるようにします';
	@override String get bleEnable => 'Bluetoothで接続';
	@override String get bleDescription => 'ローカルネットワークがなくても、Bluetooth LEを使って接続します';
	@override String get thisDevice => 'このデバイス';
	@override String get deviceName => '名前';
	@override String get deviceNameHint => '他のデバイスに表示されるこのデバイスの名前';
	@override String get pairedDevices => 'リンク済みデバイス';
	@override String get noPairedDevices => 'まだリンク済みのデバイスがありません。リンクするには、このネットワーク上の別のデバイスでもこの設定をオンにしてください。';
	@override String deviceListProblem({required Object error}) => 'リンク済みデバイスを読み込めません: ${error}';
	@override String get nearby => '近くのデバイス';
	@override String get connected => '接続済み';
	@override String get viaBluetooth => 'Bluetooth経由';
	@override String get connecting => '接続中…';
	@override String get syncing => '同期中…';
	@override String get waitingForThem => '相手のデバイスを待っています';
	@override String get notConnected => '未接続';
	@override String get wantsToPair => 'このオペレーションの共有を求めています';
	@override String get allow => '許可';
	@override String get link => 'リンク';
	@override String get reject => '拒否';
	@override String get forget => 'リンク解除';
	@override String forgetTitle({required Object name}) => '${name}のリンクを解除しますか？';
	@override String get forgetBody => 'このデバイスとの同期が停止します。後でもう一度許可でき、記録済みのコンタクトはそのまま残ります。';
	@override String pairTitle({required Object name}) => '${name}とリンク';
	@override String get pairBody => 'このデバイスはローカルネットワーク上にあり、接続を求めています。';
	@override String get pairBodyBle => 'このデバイスは近くにあり、Bluetooth LEでの接続を求めています。';
	@override String get pairIdLabel => 'デバイスID';
	@override String get pairWarning => '見覚えのあるデバイスとだけリンクしてください。このネットワーク上のデバイスなら、どれでもリクエストを送信できます。';
	@override String get pairWarningBle => '見覚えのあるデバイスとだけリンクしてください。近くにあるデバイスなら、どれでもリクエストを送信できます。';
	@override String problem({required Object error}) => 'ローカルネットワークに接続できません: ${error}';
	@override String bleProblem({required Object error}) => 'Bluetooth: ${error}';
	@override String statusConnected({required Object device}) => '${device}に接続しました';
	@override String statusLost({required Object device}) => '${device}との接続が切れました';
	@override String statusLeft({required Object device}) => '${device}が退出しました';
	@override String contactsSkipped({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${device}からのコンタクト${formatted}件をここに保存できませんでした。ログの残りを同期できるよう、スキップしました。',
	);
	@override String statusPerma({required Object linked, required Object connected}) => '他のデバイス: ${linked}台中${connected}台が接続済み';
	@override String get screenEnable => '画面とウィンドウを共有';
	@override String get screenDescription => '他のデバイスが、このパソコンの画面やウィンドウを表示できるようにします';
	@override String get screenSources => '画面とウィンドウ';
	@override String get screenRefresh => 'リストを更新';
	@override String get screenUnsupportedPlatform => 'このデバイスは画面を共有できません。共有できるのはmacOSで、他のデバイスが共有した画面はどのデバイスでも表示できます。';
	@override String get screenUnsupportedVersion => '画面の共有にはmacOS 12.3以降が必要です。このデバイスでも、他のデバイスが共有した画面は表示できます。';
	@override String get screenNeedsPermission => 'このアプリが画面を共有するには、macOSで画面収録を許可する必要があります。';
	@override String get screenGrantPermission => '権限をリクエスト';
	@override String get screenRelaunchAfterGranting => 'システム設定の「プライバシーとセキュリティ」→「画面収録」で許可してから、このアプリを終了して開き直してください。macOSは、次回の起動時にしかこの変更をアプリに伝えません。';
	@override String screenProblem({required Object error}) => '画面共有: ${error}';
	@override String get screenChooseTitle => '共有する内容を選択';
	@override String get screenChooseButton => '共有する内容を選択…';
	@override String get screenTabScreens => '画面';
	@override String get screenTabApps => 'アプリ';
	@override String get screenTabWindows => 'ウィンドウ';
	@override String get screenTabEmpty => 'この種類のものは見つかりませんでした。';
	@override String get screenSharedSummaryNone => 'まだ何も選択されていません。';
	@override String get screenThisDevice => 'このデバイス';
	@override String screenSharedTo({required Object devices}) => '${devices}に表示中';
	@override String get screenSharedToNobody => '表示されていません';
	@override String screenStopSharing({required Object name}) => '${name}の共有を停止';
}

// Path: settings.supporter
class _Translations$settings$supporter$ja extends Translations$settings$supporter$en {
	_Translations$settings$supporter$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String isSupporter({required Object call}) => '${call} は Ham2K のサポーターです';
	@override String couldBeSupporter({required Object call}) => '${call} は Ham2K のサポーターになるかもしれません';
	@override String get contribute => '支援する';
	@override String badge({required Object year}) => '${year}年サポーターバッジ';
}

// Path: settings.syncPanel
class _Translations$settings$syncPanel$ja extends Translations$settings$syncPanel$en {
	_Translations$settings$syncPanel$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get subscription => 'サブスクリプション';
	@override String get subscribe => '加入する';
	@override String get subscribeDescription => '無料プランでは、直近7日分を2台のデバイス間で制限された速度で同期します。サブスクリプションに加入すると、すべてのオペレーションをすべてのデバイス間でフルスピードで同期します。';
	@override String get subscribed => '加入済み';
	@override String get subscribedDescription => 'ご加入ありがとうございます！すべてのデバイス間で、すべてがフルスピードで同期されます。タップして管理できます。';
	@override String get purchasePending => 'ブラウザーで購入を完了してください。完了するとここに表示されます。';
	@override String subscriptionRefused({required Object error}) => '同期サーバーがサブスクリプションを受け付けませんでした: ${error}';
	@override String get purchaseUnavailable => '購入は同期アカウントに登録されますが、そのアカウントに接続できませんでした。オンラインになってからもう一度お試しください。';
	@override String get manageUnavailable => 'サブスクリプションの管理ページを現在開けません。スマートフォンで購入したものは、そのスマートフォンのアプリストアで管理します。';
	@override String get configuration => '同期設定';
	@override String get enableTitle => 'Ham2K Log Filerと同期';
	@override String get enabledDescription => 'ログをバックアップし、デバイス間で同期しています';
	@override String get disabledDescription => 'オフ、このデバイスにのみ保存しています';
	@override String get syncing => '同期中';
	@override String get account => 'アカウント';
	@override String get refresh => '更新';
	@override String get switchAccounts => 'アカウントを切り替え';
	@override String get switchAccountsDescription => 'QRコードまたはメールで、このデバイスを別のアカウントにリンクします';
	@override String get connectionRequests => '接続リクエスト';
	@override String connectionRequestsDescription({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${n}台のデバイスがこのアカウントへの参加を待っています',
	);
	@override String get accountEmailTitle => 'アカウントのメールアドレス';
	@override String accountEmailSent({required Object email}) => '${email}に確認メールを送信しました。メール内のリンクを開いて変更を完了してください。';
	@override String get resendConfirmation => '確認メールを再送信';
	@override String resendConfirmationDescription({required Object email}) => '${email}の確認待ち';
	@override String accountEmailResent({required Object email}) => '${email}に再送信しました。';
	@override String get deviceLinked => 'そのデバイスはこのアカウントにリンクされました。';
	@override String get checking => '確認中…';
	@override String get notLinked => 'まだリンクされていません';
	@override String linkedAccount({required Object account, required Object id}) => '${account}（#${id}）';
	@override String get replaceDialogTitle => 'ローカルデータを置き換えますか？';
	@override String countOperations({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${n}件のオペレーション',
	);
	@override String countQsos({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${n} QSO',
	);
	@override String get counts => '同期データ';
	@override String countsLocal({required Object qsos, required Object operations}) => 'このデバイス: ${qsos} · ${operations}';
	@override String countsPending({required Object items}) => 'アップロード待ち: ${items}';
	@override String countsServer({required Object qsos, required Object operations}) => 'サーバー: ${qsos} · ${operations}';
	@override String get countsLocalChecking => 'このデバイス: 確認中…';
	@override String get countsServerChecking => 'サーバー: 確認中…';
	@override String get countsServerUnavailable => 'サーバー: 利用不可';
	@override String replaceDialogBody({required Object operations, required Object qsos}) => 'このデバイスの${operations}と${qsos}をバックアップしてから消去し、代わりにアカウントのデータをダウンロードします。バックアップはこのデバイスのデータベースに残ります。';
	@override String get replace => '置き換える';
	@override String get pendingBannerTitle => '新しいHam2K Log Filerアカウントを検出しました';
	@override String get pendingBannerBody => 'このデバイスにある既存のオペレーションとQSOを残してアカウントに結合するか、アカウントのデータで置き換えてください（どちらの場合も、バックアップはこのデバイスに残ります）。';
	@override String get combine => '結合';
	@override String get authIssueTitle => '同期の接続ができません';
	@override String get authIssueText => 'Ham2K Log Filerがこのデバイスを拒否し続けています。同期設定でコールサインを確認してください。';
	@override String stuckTitle({required Object time}) => '${time}以降、ログがバックアップされていません';
	@override String get stuckText => '同期の失敗が続いています。記録した内容は、同期できるまでこのデバイスだけに保存されます。';
	@override String get openSettings => '同期設定を開く';
}

// Path: settings.accounts
class _Translations$settings$accounts$ja extends Translations$settings$accounts$en {
	_Translations$settings$accounts$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'アカウント、サービス、データソース';
	@override String get none => 'アカウントを使う有効な拡張機能はありません';
	@override String get notConfigured => '未設定';
	@override String get connected => '接続済み';
	@override String get cancelLogin => 'ログインをキャンセル';
	@override String get openInBrowser => 'ブラウザーで開く';
	@override String loggedInAs({required Object identity}) => '${identity}としてログイン中';
	@override String get pressSaveToKeep => 'このアカウントの接続を保持するには、「保存」を押してください。';
	@override String connectedTo({required Object label}) => '${label}に接続済み';
	@override String get connect => '接続';
	@override String signsInAt({required Object extension, required Object host}) => '${extension}用に${host}でログインします';
	@override String oauthClientRegisteredTo({required Object owner, required Object extension}) => 'このログインは${owner}に登録されているため、${extension}では使用できません';
	@override String oauthAnsweredByAnother({required Object extension}) => '${extension}のログインに別のサービスが応答したため、中止されました';
	@override String get disconnect => '切断';
	@override String get connectedAs => '接続中のアカウント';
	@override String get test => 'テスト';
	@override String get chooseFile => 'ファイルを選択…';
	@override String get removeFile => '削除';
	@override String get noFileChosen => 'ファイルが選択されていません';
	@override String get fileChosen => 'ファイル選択済み';
	@override String fileTooLarge({required Object name, required Object size}) => '${name}は大きすぎます: このアカウントで使えるファイルは${size} KBまでです';
	@override String fileTooLargeBytes({required Object name, required Object size}) => '${name}は大きすぎます: このアカウントで使えるファイルは${size}バイトまでです';
	@override String fileUnreadable({required Object error}) => 'そのファイルを読み込めませんでした: ${error}';
	@override String fileEmpty({required Object name}) => '${name}は空です';
	@override String get certificatePassword => 'この証明書ファイルのパスワード';
	@override String certificateWrongPassword({required Object name}) => 'このパスワードでは${name}を開けません';
	@override String certificateNoKey({required Object name}) => '${name}には秘密鍵が含まれていないため、署名できません。鍵を含めて証明書を保存し直してください';
	@override String certificateNotPkcs12({required Object name}) => '${name}は証明書ファイル（.p12）ではありません';
	@override String certificateUnsupported({required Object name}) => '${name}に含まれる証明書は、このアプリでは署名に使用できません';
	@override String certificateNotOnDevice({required Object name}) => 'このデバイスには${name}の鍵がありません。ここから署名するには、ファイルをもう一度選択してください';
	@override String saveFailed({required Object error}) => '保存に失敗しました: ${error}';
	@override String loginFailed({required Object error}) => 'ログインに失敗しました: ${error}';
	@override String get lookupFailed => '現在アカウントを利用できません。しばらくしてからもう一度お試しください';
	@override String get browserLoginTitle => 'Webブラウザーでログインを完了してください';
	@override String get relayLoginWaiting => 'ログインの完了を待っています。完了すると自動的に続行します。';
	@override String get loginNoResponse => 'このデバイスにはまだログインの応答が届いていません。ブラウザーですでに完了している場合は、キャンセルしてもう一度接続してください。';
	@override String get relayLoginNotOpened => 'Ham2K Power Loggerはブラウザーを自動的に開けませんでした。下のボタンを使って、ログインページをご自身で開いてください。';
	@override String get relayLoginUnavailable => 'このログインの完了に必要な同期サーバーに接続できませんでした。接続を確認して、もう一度お試しください。';
	@override String get loginIncompleteResponse => 'ログインが正しく完了しませんでした。もう一度接続をお試しください。';
	@override String tokenExchangeFailed({required Object status}) => 'ログインサービスがコードの交換に応じませんでした（HTTP ${status}）';
	@override String tokenExchangeFailedCode({required Object status, required Object code}) => 'ログインサービスがコードの交換に応じませんでした（HTTP ${status}: ${code}）';
	@override String get tokenReplyUnreadable => 'ログインサービスの応答にトークンが含まれていませんでした';
	@override String get noKeyringTitle => 'アカウントのログイン情報を保存できません';
	@override String get noKeyringText => 'Ham2K Power Loggerはこのパソコンのキーリングサービスに接続できないため、アカウントのログイン情報を保存することも読み取ることもできません。これが解決するまで、アカウントの接続は失敗します。**gnome-keyring**、**KWallet**、**KeePassXC**のいずれかをインストールして起動するか、既存のキーリングのロックを解除してから、再起動してください。ロギング、エクスポート、データファイルには影響ありません。この状態が続く間、ログの同期はオフのままです。';
	@override String get noKeyringInline => 'ログイン情報を保存できません: このパソコンのキーリングに接続できません。gnome-keyring、KWallet、KeePassXCのいずれかをインストールして起動するか、既存のキーリングのロックを解除してください。';
	@override String get noSecureStorageInline => 'ログイン情報を保存できません: このパソコンのセキュアストレージに接続できません。';
}

// Path: settings.station
class _Translations$settings$station$ja extends Translations$settings$station$en {
	_Translations$settings$station$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ステーション設定とCAT制御';
	@override String get none => '機器が設定されていません';
	@override String get add => '追加';
	@override String get addTitle => '機器を追加';
	@override String get searchHint => '機器を検索';
	@override String get noMatches => '一致する機器はありません';
	@override String get detectedEquipment => '検出された機器';
	@override String discoveryUnavailable({required Object error}) => '無線機の待ち受けができません: ${error}';
	@override String get edit => '機器を編集';
	@override String get name => '名前';
	@override String get nameDescription => '呼び名です（例: 「左の無線機」）。任意です。';
	@override String get transport => '接続';
	@override String get transportOther => 'その他…';
	@override String get speExpertNotes => '- **先にSPEのTermプログラムを閉じてください。** リニアアンプのポートは一度に1つのプログラムしか使えず、USBポートとRS-232ポートを同時に使うこともできません。\n- **「電源オン」はリニアアンプの電源を入れたままにします。** SPE純正のプログラムと同じように、ポートのDTRラインをHighにして保持します。この状態はこのリニアアンプの設定として記憶されるため、接続のたびに再びHighになります。Highの間は、リニアアンプ本体の電源スイッチでは電源を切れません。「電源オフ」はDTRをLowにして、リニアアンプの電源を切ります。アプリを終了したり、ケーブルを抜いたりしたときにも、電源が切れることがあります。\n- **リニアアンプは自分でバンドを選びます。** アプリを使わないときと同じように、無線機のCATまたはバンドデータをもとに選びます。「バンドダウン」と「バンドアップ」は、手動で1つずつ切り替えるだけです。';
	@override String get serialTcpNotes => 'ネットワークシリアルブリッジ（ser2net、シリアルデバイスサーバー、socat）は、機器のシリアルポートをTCPソケットに橋渡しします。アプリは、ケーブルでつなぐのと同じように、ブリッジを通して機器と通信します。機器ではなく、ブリッジのアドレスとポートを入力してください。\n\n- **rawモード専用です。** telnetモードやRFC 2217モードのブリッジはストリームに独自のバイトを加えるため、機器には無意味なデータとして届きます。ser2netでは、接続のaccepterを`telnet`なしの単なる`tcp`にしてください。\n- **速度はブリッジが決めます。** ケーブルの場合と同じく、機器側の速度と一致している必要があります。「詳細設定」の「速度」も同じ値にしてください。アプリがその回線に合わせたペースで送信するようになります。KenwoodのRTSやSPEリニアアンプのDTRのように、機器が保持を必要とするラインも、ブリッジ側で保持する必要があります。アプリからは動かせません。\n- **クライアントは一度に1つだけです。** ほとんどのブリッジは1つのポートにつき1つの接続しか受け付けず、それ以外の接続はすぐに切断します。その場合、接続はブリッジが返した理由を表示して失敗します。理由が返されないときは、ステーションのログプログラム、WSJT-X、rigctldなど、他の何かがポートを使っている可能性があると表示します。\n- **アプリは接続後、0.5秒待ってから送信を始めます。** その間にブリッジがシリアルポートを開きます。それより前に届いたデータは、ブリッジが捨ててしまいます。';
	@override String get serialTcpBaudRateDescription => 'ブリッジが無線機のシリアルポートを動かす速度、つまり無線機のCAT速度です。実際の速度はブリッジ側の設定で決まります。ここでは、その回線の速度をアプリに伝えます。';
	@override String get moreBand => 'もっと見る';
	@override String get host => 'アドレス';
	@override String get hostDescription => 'ネットワーク上の無線機のホスト名またはIPアドレスです。';
	@override String get port => 'ポート';
	@override String get hostRequired => 'アドレスが必要です';
	@override String get portInvalid => 'ポートは1から65535の範囲で指定してください';
	@override String get listenPort => '待ち受けポート';
	@override String get listenPortDescription => 'GPSを共有するアプリの送信先に設定されているポートです。';
	@override String listeningOn({required Object port}) => 'ポート${port}で待ち受け中';
	@override String get connect => '接続';
	@override String get disconnect => '切断';
	@override String get stopConnecting => '接続を中止';
	@override String get remove => '削除';
	@override String removeTitle({required Object name}) => '${name}を削除しますか？';
	@override String get removeMessage => 'アプリから削除されるだけです。機器の設定はそのまま残ります。';
	@override String unknownType({required Object typeKey}) => '認識できない機器の種類「${typeKey}」';
	@override String get report => '報告';
	@override String get reportTitle => 'この無線機について報告';
	@override String get reportIntro => 'この無線機が実際には何の機種で、どのように動作したかを教えてください。報告はHam2Kチームが読むカードになります。動作させるまでの経緯を書いていただくと、同じリグを使う次のオペレーターの助けになるかもしれません。';
	@override String get reportManufacturer => 'メーカー';
	@override String get reportManufacturerDescription => '製造元です。例: Icom、Yaesu、Kenwood、Elecraft…';
	@override String get reportManufacturerRequired => 'メーカーが必要です';
	@override String get reportModel => '機種';
	@override String get reportModelDescription => '無線機本体の表記どおりの機種名です。例: 「IC-7300」、「FT-991A」。';
	@override String get reportModelRequired => '機種が必要です';
	@override String get reportOutcome => '結果はどうでしたか？';
	@override String get reportOutcomeWorks => '問題なく動作';
	@override String get reportOutcomeIssues => '動作したが問題あり';
	@override String get reportOutcomeFails => 'まったく動作しない';
	@override String get reportOutcomeRequired => '結果を教えてください';
	@override String get reportComments => 'コメント';
	@override String get reportCommentsPlaceholder => 'うまくいったこと、いかなかったこと、意外だったことなど。';
	@override String get reportHints => 'トラブルシューティングのヒント';
	@override String get reportHintsPlaceholder => '他のユーザーに向けたトラブルシューティングのヒントはありますか？';
	@override String get reportSend => '報告を送信';
	@override String get reportSending => '報告を送信中…';
	@override String reportSent({required Object ref}) => 'ありがとうございます。報告は${ref}として登録されました。';
	@override String get reportSentNoRef => 'ありがとうございます。報告を送信しました。';
	@override String reportFailed({required Object error}) => '報告は送信されませんでした: ${error}';
	@override String get troubleshootingNotes => 'トラブルシューティングノート';
	@override String get mainVfo => 'メインVFO';
	@override String get serialPort => 'シリアルポート';
	@override String get serialPortDescription => '無線機のCATインターフェースが現れるポートです。';
	@override String get serialPortRequired => 'シリアルポートを選択してください';
	@override String serialPortOrdinal({required Object total, required Object n}) => '${total}ポート中${n}番目';
	@override String get serialPortSuggested => '推奨';
	@override String get serialPortJustNow => '最近接続';
	@override String get serialPortNoDriver => 'ドライバーなし';
	@override String get serialDeviceRequest => 'USBデバイスを追加…';
	@override String get bleDevice => 'Bluetooth LEデバイス';
	@override String get bleDeviceDescription => '無線機を接続しているシリアルブリッジです（Mode 4のLiNK500MPやBLEシリアルアダプターなど）。';
	@override String get bleScan => 'Bluetooth LEデバイスをスキャン…';
	@override String get bleScanNoneFound => 'Bluetooth LEデバイスが見つかりません。ブリッジの電源が入っていて、近くにあり、Bluetooth LEモード（LiNK500MPではMode 4）になっていることを確認してください。';
	@override String bleScanFailed({required Object reason}) => 'Bluetooth LEのスキャンを実行できませんでした: ${reason}';
	@override String get bleOff => 'Bluetoothがオフになっています。';
	@override String get bleDenied => 'Bluetoothの権限が許可されていません。システム設定で許可してから、もう一度お試しください。';
	@override String get bleUnsupported => 'このデバイスはBluetooth LEに対応していません。';
	@override String get bleStarting => 'Bluetoothはまだ起動中です。しばらくしてからもう一度お試しください。';
	@override String get bleConnectFailed => 'Bluetooth LEデバイスに接続できません。電源が入っていて、近くにあり、他のアプリに接続されていないことを確認してください。';
	@override String bleNoSerialService({required Object services}) => 'このBluetooth LEデバイスには、アプリが認識できるシリアルサービスがありません。次のサービス情報を添えて報告してください: ${services}';
	@override String get baudRate => '速度（ボー）';
	@override String get baudRateDescription => '無線機のCATメニューと一致させてください。一致していないと、無線機は無意味なデータを返すだけで、エラーは出ません。';
	@override String get serialRtsHigh => 'RTSをHighに保持';
	@override String get serialRtsHighDescription => 'CAT RTSをオンにしたYaesuなど、RTSを待ってから応答する無線機専用です。Digirig、SignaLink、ほとんどの自作ケーブルではRTSがPTTになっており、Highに保持すると送信状態になります。';
	@override String get serialDtrHigh => 'DTRをHighに保持';
	@override String get serialDtrHighDescription => 'FT-817用の一部のRS-232ケーブルなど、DTRから電源を取るCATインターフェース専用です。多くのケーブルではDTRがCWのキーイングまたはPTTになっており、Highに保持すると送信状態になります。';
	@override String get serialUsbDriver => 'USBチップのドライバー';
	@override String get serialUsbDriverDescription => '「自動」でほとんどのアダプターを認識します。チップを選ぶのは、ポート一覧に「ドライバーなし」と表示されるアダプターだけにしてください。チップ名は、パッケージやUSBデバイスの一覧で確認できます。';
	@override String get serialUsbDriverAuto => '自動';
	@override String get civAddress => '無線機のCI-Vアドレス';
	@override String get civAddressDescription => '無線機のCI-Vメニューに表示される16進数です。IC-705の出荷時設定はA4です。';
	@override String get civAddressInvalid => 'CI-Vアドレスは01からFFまでの2桁の16進数です';
	@override String flexSliceLabel({required Object letter}) => 'スライス${letter}';
	@override String flexSliceOnThisApp({required Object letter}) => 'このアプリのスライス${letter}';
	@override String flexSliceOnApp({required Object app, required Object letter}) => '${app}のスライス${letter}';
	@override String flexSliceOnAppAt({required Object station, required Object app, required Object letter}) => '${station}の${app}のスライス${letter}';
	@override String flexSliceAt({required Object station, required Object letter}) => '${station}のスライス${letter}';
	@override String get flexNewSlice => '新しいスライス';
	@override String get flexNewSliceRefused => '無線機が新しいスライスを開きませんでした';
	@override String get flexCloseSliceRefused => '無線機がスライスを閉じませんでした';
	@override String get flexStationRefused => '無線機がこのアプリをステーションとして受け付けませんでした';
	@override String flexSliceOtherStation({required Object station}) => 'キーイングしていません: スライスを制御している${station}への接続をまだ試みています';
	@override String audioProblemOutput({required Object name}) => 'ここでは聞けません: 出力${name}が接続されていません';
	@override String get audioProblemOutputOpen => 'ここでは聞けません: 音声出力を開けませんでした';
	@override String get audioProblemRoute => 'ここでは聞けません: このアプリが音声をルーティングできませんでした';
	@override String audioProblemReceiveCard({required Object name}) => 'ここでは聞けません: サウンドカード${name}が接続されていません';
	@override String get audioProblemReceiveCardOpen => 'ここでは聞けません: そのサウンドカードを開けませんでした';
	@override String get audioProblemDaxChannels => 'ここでは聞けません: 無線機のDAXチャンネルがすべて使用中です';
	@override String get audioProblemStream => 'ここでは聞けません: 無線機が音声ストリームを拒否しました';
	@override String get audioProblemStreamUnanswered => 'ここでは聞けません: 音声を要求しても無線機が応答しませんでした';
	@override String audioProblemMicrophone({required Object name}) => 'ここでは話せません: マイク${name}が接続されていません';
	@override String get audioProblemMicrophoneOpen => 'ここでは話せません: マイクを開けませんでした';
	@override String get audioProblemTalkStream => 'ここでは話せません: 無線機がマイクのストリームを拒否しました';
	@override String audioProblemTalkCard({required Object name}) => 'ここでは話せません: サウンドカード${name}が接続されていません';
	@override String get audioProblemTalkCardOpen => 'ここでは話せません: そのサウンドカードを開けませんでした';
	@override String get audioProblemTalkCardRefused => '送信できません: 無線機がパソコンの音声を受け付けませんでした';
	@override String get audioProblemTalkNotReady => 'ここではまだ話せません: 無線機がマイクのストリームを受け取っていません';
	@override String get audioProblemIpv4 => 'このパソコン経由で音声を流せません: IPv4アドレスで無線機に接続してください';
	@override String get audioProblemEngine => 'このパソコン経由で音声を流せません: このアプリのオーディオエンジンを起動できませんでした';
	@override String get flexStationNameComputer => 'このパソコンのSmartSDR上の名前';
	@override String get flexStationNameDevice => 'このデバイスのSmartSDR上の名前';
	@override String get flexStationNameDescription => 'SmartSDRや無線機の他のステーションで、このアプリのスライスに表示される名前です。空欄の場合は、このシステムの名前になります。';
	@override String get flexCloseSlice => 'スライスを閉じる';
	@override String get flexSliceInvalid => '無線機のスライスをAからHの中から選択してください';
	@override String flexSliceMissing({required Object letter}) => 'スライス${letter}はこの無線機で使用されていません。別のスライスを選択するか、SmartSDRで作成してください';
	@override String get listenToAudio => '音声を聞く';
	@override String get fullDuplex => 'フルデュプレックス';
	@override String get fullDuplexOn => '送信中も、無線機の他のスライスは受信を続けます';
	@override String get fullDuplexOff => '送信中は、無線機の他のスライスがミュートされます';
	@override String get fullDuplexRefused => '無線機がフルデュプレックスの変更を受け付けませんでした';
	@override String get audioMixing => '音声ミキシング';
	@override String get audioVolume => '音量';
	@override String get audioOutput => '出力';
	@override String get audioOutputDefault => 'システムのデフォルト出力';
	@override String audioDevicesUnlisted({required Object name}) => '${name}（デバイスを一覧表示できませんでした）';
	@override String get audioOnThisComputer => 'このパソコン側';
	@override String get audioOnThisDevice => 'このデバイス側';
	@override String get audioOnTheRadio => '無線機側';
	@override String audioThroughCard({required Object name}) => '${name}経由';
	@override String audioMixRadioInSet({required Object set, required Object name}) => '${set}: ${name}';
	@override String audioMixRadioChannel({required Object name, required Object channel}) => '${name} ${channel}';
	@override String get audioBalanceLeftShort => 'L';
	@override String get audioBalanceRightShort => 'R';
	@override String audioBalanceOf({required Object name}) => '${name}のバランス';
	@override String get audioBalanceCentered => '中央';
	@override String audioBalanceLeft({required Object percent}) => '左に${percent}%';
	@override String audioBalanceRight({required Object percent}) => '右に${percent}%';
	@override String audioMute({required Object name}) => '${name}をミュート';
	@override String audioUnmute({required Object name}) => '${name}のミュートを解除';
	@override String get audioMixAllMuted => 'ミュート中';
	@override String audioMixMuted({required Object names}) => 'ミュート中: ${names}';
	@override String receiveAudioOutputMissing({required Object name}) => '${name}（未接続）';
	@override String get receiveAudioDelay => '受信音声の最大バッファリング';
	@override String get receiveAudioDelayDescription => '混雑したネットワークを乗り切るために、音声が無線機からどれだけ遅れてもよいかを指定します。短いほど遅れは少なくなりますが、特にWi-Fiでは音切れが増えます。';
	@override String get receiveAudioDelay40 => '短め、最大40 ms（有線ネットワーク）';
	@override String get receiveAudioDelay100 => '中間、最大100 ms';
	@override String get receiveAudioDelay250 => '長め、最大250 ms（Wi-Fi）';
	@override String get receiveAudioDelay500 => '最長、最大500 ms';
	@override String get microphone => 'マイク';
	@override String get microphoneDefault => 'システムのデフォルト入力';
	@override String get channelNotInUse => '未使用';
	@override String get channelHeldByUnknown => '別のプログラムが使用中';
	@override String get flexNoSlices => 'この無線機からスライスの報告がありません。SmartSDRが実行中で、このクライアントがサブスクライブできることを確認してください';
	@override String get spectrumUnsupported => 'この無線機はCAT経由でスペクトラムを送信しません';
	@override String get spectrumRequiresBaud => '115200 bpsのCATが必要です';
	@override String get spectrumNoRadio => '無線機が接続されていません';
	@override String get spectrumWaiting => '無線機のスペクトラムを待っています…';
	@override String get spectrumUnavailable => 'スペクトラム表示は利用できません';
	@override String get spectrumScopeUnavailable => 'このSDRは利用できません';
	@override String spectrumScopeFollows({required Object radio}) => 'このSDRは${radio}に追従しています';
	@override String get spectrumFlexNoSlice => 'Flexに、この無線機のバンドを表示するための空きスライスがありません';
	@override String get spectrumFlexNotConnected => 'Flexが接続されていません';
	@override String get spectrumFlexRefused => 'Flexが、この無線機のバンドを表示するためのスライスを開きませんでした';
	@override String get spectrumFlexSliceDisconnected => 'Flexのスライスの1つが切断されています';
	@override String get spectrumFlexOwnSlice => 'この無線機はFlex自身のスライスの1つで、独自のスコープを持っています';
	@override String get spectrumNoDaxChannel => 'この無線機のDAX IQチャンネルはすべて使用中です';
	@override String get spectrumNoPanadapter => 'このスライスには、無線機側にパンアダプターがありません';
	@override String spectrumStreamRefused({required Object code}) => '無線機がDAX IQストリームを拒否しました（エラー ${code}）';
	@override String get spectrumNoUdp => '無線機のスペクトラムデータがこのデバイスに届きません';
	@override String get spectrumTciNoIq => 'TCIサーバーからIQが届いていません。Thetisはバージョン2.10.3.13以降でIQを送信します。';
	@override String get spectrumK4Unavailable => 'K4のLANスペクトラムを受信できません。再試行中…';
	@override String get spectrumK4RemoteUnavailable => 'K4のリモートスペクトラムを受信できません';
	@override String get spectrumScopeRefused => '無線機がスコープのコマンドを拒否しました';
	@override String get spectrumOutOfRange => '無線機のスコープが表示可能な範囲外に設定されています';
	@override String get spectrumBandUnsupported => 'このバンドでは無線機のスコープを表示できません';
	@override String spectrumCropped({required Object why}) => 'より広いスイープから切り出して表示しています。${why}';
	@override String spectrumCroppedCap({required Object max}) => 'この無線機では、より狭いスイープがすでに${max}件実行中です';
	@override String get spectrumNoSweepToSpare => '無線機には他に回せるスイープがありません';
	@override String get spectrumSweepFailed => 'このより狭いスイープは動作しなくなりました';
	@override String get civScopeAdjust => 'バンドスコープを自動調整';
	@override String get civScopeAdjustApp => 'このアプリでバンドスコープを調整する';
	@override String get civScopeAdjustRadio => '無線機のバンドスコープ設定をそのまま使う';
	@override String get spectrumSdrNoRadio => 'リンクした無線機の周波数を待っています…';
	@override String get spectrumSdrNotConnected => 'SDRが接続されていません';
	@override String get spectrumSdrNoIf => 'このSDRの設定で無線機のIF周波数を設定してください';
	@override String get spectrumSdrUnreachable => 'SDRを無線機の周波数に合わせられないか、別のプログラムが別の周波数に合わせています';
	@override String get spectrumSdrServerClosed => 'SDRサーバーとの接続が終了しました。サーバーが使用中か、受信機が接続されていないか、サーバーに到達できない可能性があります';
	@override String get sdrTuning => 'アンテナ入力';
	@override String get sdrTuningDescription => '受信機の信号をどこから取るかを指定します。専用のアンテナの場合は無線機に追従して受信機が周波数を合わせ、無線機のIF出力の場合はIFに固定されます。';
	@override String get sdrTuningIndependent => '専用のアンテナ';
	@override String get sdrTuningIfTap => '無線機のIF出力';
	@override String get sdrIfHz => 'IF周波数（Hz）';
	@override String get sdrIfHzDescription => 'IF出力の場合のみ使用します。無線機のダイヤル周波数に対応するIF上の周波数で、たとえばFT-817では68330000です。';
	@override String get sdrIfInverted => 'IFが反転している';
	@override String get sdrGainDb => 'ゲイン（dB）';
	@override String get sdrGainDbDescription => '空欄にすると受信機の自動ゲインを使用します。';
	@override String get sdrOffsetHz => '周波数オフセット（Hz）';
	@override String get sdrOffsetHzDescription => 'アップコンバーター用です。受信機に送るすべての周波数にこの値を加算します。Ham It Upの場合は125000000です。';
	@override String get sdrPpm => '周波数補正（ppm）';
	@override String get rtlDirectSampling => 'ダイレクトサンプリング';
	@override String get rtlDirectSamplingDescription => 'アップコンバーターなしのRTL-SDR V3でHFを受信する場合に使用します。RTL-SDR V4はこの設定なしでHFを受信できます。';
	@override String get rtlDirectSamplingOff => 'オフ';
	@override String get rtlDirectSamplingI => 'Iブランチ';
	@override String get rtlDirectSamplingQ => 'Qブランチ';
	@override String get rtlTcpNotAServer => 'これはrtl_tcpサーバーではありません';
	@override String get rtlTcpNotes => 'ドングルを接続したパソコンで**自分で起動したrtl_tcpサーバー**に接続します。\n\n- **起動するには**、他のパソコンからも接続できるように`rtl_tcp -a 0.0.0.0`を実行します。同じパソコン上で使うなら`rtl_tcp`だけでかまいません。\n- **ポート**は、`-p`を指定して起動していなければ1234です。\n- **同時に使えるプログラムは1つだけ:** rtl_tcpが受け付けるクライアントは1つだけです。アプリはスペクトラム表示が出ている間だけ接続し、表示を閉じた数秒後に接続を解放します。\n- **Androidでは**、*SDR driver*アプリがスマートフォン上で同じサーバーを実行します。';
	@override String get rspTcpNotes => 'RSPを接続したパソコンで**自分で起動したrsp_tcpサーバー**に接続します。そのパソコンにはSDRplayのAPIがインストールされている必要があります。\n\n- **起動するには**、`rsp_tcp -a 0.0.0.0`を実行します。\n- **ポート**は、`-p`を指定して起動していなければ1234です。\n- **同時に使えるプログラムは1つだけ:** サーバーが受け付けるクライアントは1つだけです。アプリはスペクトラム表示が出ている間だけ接続します。';
	@override String get spyServerNoDevice => 'SpyServerに受信機が接続されていません';
	@override String get spyServerNotAServer => 'これはSpyServerではないか、このアプリが対応していないバージョンです';
	@override String get spyServerGarbled => 'SpyServerのストリームを読み取れませんでした';
	@override String get spyServerNoSpectrum => 'SpyServerがスペクトラムを送信していません';
	@override String get spyServerGain => 'ゲインステップ';
	@override String get spyServerGainDescription => '0から受信機の最大ステップまで。空欄にするとサーバー側のゲインをそのまま使用します。変更できるのは、サーバーに最初に接続したプログラムだけです。';
	@override String get sdrUsbSerial => 'シリアル番号';
	@override String get sdrUsbSerialDescription => '複数の受信機を接続している場合に、どれを使うかを指定します。空欄にすると最初に見つかった受信機を使用します。';
	@override String get sdrUsbGain => 'ゲインステップ';
	@override String get sdrUsbGainDescription => '0から21まで。空欄にすると受信機の自動ゲインを使用します。';
	@override String sdrUsbOpenFailed({required Object why}) => '受信機を開けませんでした: ${why}';
	@override String get sdrUsbUnavailable => 'このビルドのアプリではUSB接続の受信機を使用できません';
	@override String get sdrUsbSdrplayMissing => 'SDRplayのAPIがインストールされていません。このパソコン用のSDRplayのソフトウェアをインストールしてから、もう一度お試しください';
	@override String get sdrUsbSdrplayOnMac => 'Macでは、SDRplayの受信機はrsp_tcp経由で接続します。ネットワーク上のSDRplayとして追加してください';
	@override String get sdrUsbLost => '受信機が停止しました。接続されたままになっていますか？';
	@override String get sdrUsbNotes => '他のソフトウェアを使わずに、このパソコンのUSBに接続した受信機を直接開きます。\n\n- **同時に使えるプログラムは1つだけです。** 先にSDR#、SDR++、SpyServerを終了してください。\n- **Windowsで**受信機が見つからない場合は、WinUSBドライバーが必要です。Zadig、またはSDR#に付属のドライバーインストーラーでインストールしてください。\n- **Linuxでは**、root権限なしで受信機を開くためにudevルールが必要です。たとえば`/etc/udev/rules.d/52-airspy.rules`に次のように書きます:\n  Airspy R2またはMiniでは`SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"`、Airspy HF+では`ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"`とします。その後、受信機をいったん抜いて挿し直してください。';
	@override String get sdrUsbSdrplayNotes => '**SDRplayのAPI**を通じてSDRplayの受信機を開きます。このAPIはWindows用とLinux用のSDRplay純正ソフトウェアに付属しているので、先にそれをインストールしてください。\n\n- **同時に使えるプログラムは1つだけです。** 先にSDRuno、SDRconnect、SDR++を終了してください。\n- **Macでは**、代わりに`rsp_tcp`経由で受信機を接続し、ネットワーク上のSDRplayとして追加してください。\n- RSPduoは1台の受信機として、1番目のチューナーで使用します。';
	@override String get spyServerNotes => '受信機を接続したパソコンで動作している**AirspyのSpyServer**、または公開されているSpyServerに接続します。\n\n- **ポート**は、サーバーの`spyserver.config`で変更していなければ5555です。\n- **スペクトラムはサーバー側で計算され**、送られてくるのは毎秒数十キロバイト程度なので、インターネット経由でも使えます。\n- **受信機の周波数を変更できるのは、最初に接続したプログラムだけです。** 別のプログラムが接続している間は、受信機がすでに合わせている周波数の範囲だけが表示されます。\n- **接続してもすぐに切断される場合は、** サーバーが満員か、受信機が接続されていません。';
	@override String get n3fjpNoRig => 'N3FJPに無線機インターフェースが設定されていないため、無線機ではなくN3FJPに入力された内容に追従します';
	@override String get winkeyerKeyPort => 'キー出力';
	@override String get winkeyerKeyPortDescription => 'キーヤーの2つの出力ジャックのうち、無線機を接続している方を選択します。';
	@override String winkeyerKeyPortLabel({required Object n}) => 'ポート${n}';
	@override String get winkeyerPtt => 'キーヤーのPTTを使用';
	@override String get winkeyerPttDescription => 'リニアアンプやPTTが必要な無線機のために、同じジャックのPTTラインもオンにします。キージャックでキーイングする無線機では、オフのままにしてください。';
	@override String get winkeyerNoAnswer => 'このポートではWinKeyerからの応答がありませんでした';
	@override String get winkeyerStoppedAnswering => '送信中にWinKeyerが応答しなくなったため、メッセージは破棄されました';
	@override String get icomControlPort => '制御ポート（UDP）';
	@override String get icomControlPortDescription => '無線機の制御ポート（UDP）です。無線機のネットワーク設定で変更したり、別のポートに転送したりしていなければ50001です。';
	@override String get icomSerialPort => 'シリアルポート（UDP）';
	@override String get icomSerialPortDescription => '無線機のシリアルポート（UDP）です。無線機のネットワーク設定で変更したり、別のポートに転送したりしていなければ50002です。';
	@override String get icomPortsDiffer => '制御ポートとシリアルポートには異なる値を設定してください';
	@override String get radioUser => '無線機のユーザー名';
	@override String get radioPass => '無線機のパスワード';
	@override String get radioLoginDescription => 'WiFiのパスワードではなく、無線機のNetwork → Remoteのログイン情報です。';
	@override String get radioUserRequired => '無線機のリモート制御用のユーザー名が必要です';
	@override String get connectFailedBridgeClosed => 'ブリッジがすぐに接続を切りました。ステーション側で、ログプログラム、WSJT-X、rigctldなどの別のプログラムが無線機のポートを使用している可能性があります。';
	@override String connectFailedBridgeSaid({required Object said}) => 'ブリッジが「${said}」と返して、すぐに接続を切りました。';
	@override String get connectFailedBusy => 'デバイスは使用中です';
	@override String get connectFailedDenied => 'アクセスが拒否されました';
	@override String get connectFailedDevice => 'デバイスが見つかりません';
	@override String get connectFailedUnsupported => 'このUSBアダプターのチップを認識できるドライバーがありません。チップの種類がわかる場合は、詳細設定の「USBチップのドライバー」で選択してください。';
	@override String get connectFailedLines => 'RTS/DTRを設定どおりに保持できなかったため、ポートを閉じました。別のプログラムがハードウェアハンドシェイクをオンのままにした可能性があります。ケーブルを抜き差ししてください。';
	@override String get connectFailedNetwork => 'ネットワーク上で無線機が見つかりません。アドレスが正しいか、無線機の電源が入っていて接続できる状態かを確認してください。';
	@override String connectFailedListenPort({required Object port}) => 'このデバイスのポート${port}はすでに使用中です。そのポートで待ち受けている他のプログラムを閉じるか、ポートを変更してください。';
	@override String connectFailedListen({required Object port}) => 'ポート${port}で待ち受けできませんでした。1024から65535までのポートを選択してください。';
	@override String connectFailedListenDetail({required Object port, required Object detail}) => 'ポート${port}で待ち受けできませんでした: ${detail}';
	@override String get gpsdNoDevice => 'gpsdにGPS受信機がありません';
	@override String gpsdSaid({required Object message}) => 'gpsdが拒否しました: ${message}';
	@override String get gpsWaiting => 'NMEAデータを待機中';
	@override String connectFailedReplyPort({required Object port}) => 'このデバイスのポート${port}はすでに使用中ですが、応答はそのポートに届きます。そのポートで待ち受けている他のプログラム（別のPstRotatorノードを含む）を閉じるか、ポートを変更してください。';
	@override String get connectFailedTimeout => '無線機が時間内に応答しませんでした。無線機の電源が入っていて接続できる状態かを確認してください。';
	@override late final _Translations$settings$station$models$ja models = _Translations$settings$station$models$ja._(_root);
	@override late final _Translations$settings$station$transports$ja transports = _Translations$settings$station$transports$ja._(_root);
	@override String get troubleshootingTitle => '無線機に接続できても周波数が表示されない場合';
	@override String get ft891Troubleshooting => '無線機はコマンドを受信していますが、応答していません。ほとんどの場合、原因は次のいずれかです:\n\n- **無線機側でCAT RTSをオフにするか、「RTSをHighに保持」をオンにします。** **CAT RTS**がオン（FT-891のメニュー**05-08**）の場合、RTSがLowの間は無線機が応答しません。ポートを開いた直後に一度だけ応答し、その後は何も返さないこともあります。無線機本体のUSBポートを選択すると、詳細設定の**RTSをHighに保持**がオンになります。Digirig、SignaLink、ほとんどの自作ケーブルではRTSがPTTになっているため、Highに保持すると送信状態になってしまいます。その場合は、無線機側でCAT RTSをオフにしてください。\n- **速度を合わせてください。** 無線機のCAT RATE（メニュー**05-06**）と同じ速度にします。合っていないと、無線機は意味のないデータを返すか何も返さず、エラーも返しません。\n- **別のアプリがポートを使用している可能性があります**: WSJT-X、fldigi、rigctldはいずれもポートを開いたままにします。';
	@override String get yaesuBinaryTroubleshootingTitle => '無線機に接続できても周波数が表示されない場合';
	@override String get yaesuBinaryTroubleshooting => 'この無線機はYaesuの旧式の5バイトCATを使用しており、何か問題があるとまったく応答しません。ほとんどの場合、原因は次のいずれかです:\n\n- **ケーブルにレベル変換が必要です。** 背面のCATジャックはRS-232でもUSBでもないため、CT-62または同等のアダプターが必要です。普通のオーディオケーブルやデータケーブルではCATは使えません。\n- **速度を合わせてください。** 無線機のCAT RATEメニュー（FT-817では **#14**、FT-857やFT-897では **#19**）と同じ速度にします。合っていないと、無線機は何も返さず、エラーも返しません。\n- **このポートのRTSやDTRは絶対にHighにしないでください。** これらの無線機用のケーブルのほとんどでは、この2つのラインがPTTとキーイングになっています。DTRから電源を取る古いインターフェースだけは例外で、その場合は詳細設定の**DTRをHighに保持**をオンにしてください。\n- **別のアプリがポートを使用している可能性があります**: WSJT-X、fldigi、rigctldはいずれもポートを開いたままにします。\n\nこのドライバーはYaesuが公開しているCATコマンド表をもとに作成したもので、これらの無線機の実機では動作確認していません。中途半端にしか動作しない場合は、ぜひ報告してください。';
	@override String get tenTecTroubleshootingTitle => '無線機に接続できても周波数が表示されない場合';
	@override String get tenTecEagleTroubleshooting => '- **背面のUSB-BポートがCAT接続です。** 無線機はUSBシリアルポートとして認識されます。WindowsではTen-TecのUSB to UARTドライバーが必要で、デバイスマネージャーには「USB to UART (COMx)」と表示されます。\n- **別のアプリがポートを使用している可能性があります**: WSJT-X、fldigi、rigctldはいずれもポートを開いたままにし、Ten-Tecのファームウェアアップデーターも同様です。\n- **アプリからフィルター幅を設定すると、無線機の電源を入れ直すまでBWツマミでは変更できなくなります。** これは無線機の仕様です。\n\nこのドライバーはTen-Tecのプログラマー向けリファレンスガイドをもとに作成したものです。中途半端にしか動作しない場合は、無線機のメニューで確認できるファームウェアバージョンを添えて、ぜひ報告してください。';
	@override String get tenTecOrionTroubleshooting => '- **SERIAL DATAポートにはDB-9のストレートケーブルを使ってください。** クロスケーブルは使えません。\n- **この項目はRTSをHighに保持します。** OrionがRTSとCTSをハンドシェイクに使うためです。DigirigのようにRTSでPTTをオンにするインターフェースでは、詳細設定の「RTSをHighに保持」をオフにしてください。オフにしないと、アプリが接続したとたんに無線機が送信を始めます。\n- **アプリからCWを送信するには、無線機の内蔵キーヤーをオンにする必要があります。** オフの場合、無線機はアプリから送られた内容を無視します。\n- **別のアプリがポートを使用している可能性があります**: WSJT-X、fldigi、rigctldはいずれもポートを開いたままにします。\n\nこのドライバーはTen-Tecのプログラマー向けリファレンスガイドをもとに作成したもので、Orionの実機では動作確認していません。中途半端にしか動作しない場合は、無線機のメニューで確認できるファームウェアバージョンを添えて、ぜひ報告してください。';
	@override String get tenTecNoCw => 'この無線機のファームウェアは、アプリからのCW送信に対応していません。Ten-Tecがこの機能を追加したのはOrionのファームウェア1.366です。';
	@override String get tenTecKeyerOff => '無線機の内蔵キーヤーがオフのため、アプリから送信したCWは無視されます。無線機のメニューでキーヤーをオンにしてください。';
	@override String get guohetecTroubleshootingTitle => '無線機に接続できても周波数が表示されない場合';
	@override String get guohetecTroubleshooting => 'Q900にはCATプロトコルが2つあり、この項目ではFT-817互換のプロトコルではなく、Q900独自のプロトコルを使用します。ここではFT-817ではなく**Guohetec Q900**を選択してください。FT-817互換のプロトコルは対応するコマンドが少なく、無線機はどちらを使っているかを知らせません。\n\n- **USB-CケーブルがCAT接続です。** サウンドカードも同じケーブルで接続されます。速度は関係ありません。このポートはどの設定値でも無視します。\n- **このポートのRTSやDTRは絶対にHighにしないでください。** シリアルケーブルでは、この2つのラインがPTTとキーイングになっています。\n- **別のアプリがポートを使用している可能性があります**: WSJT-X、fldigi、rigctldはいずれもポートを開いたままにします。\n- **第2世代の無線機は第1世代と動作が異なります。** Menuを長押ししてからAboutを選択し、HW 2.0と表示されれば第2世代です。\n\nこのドライバーはメーカーが公開しているプロトコルをもとに作成したもので、これらの無線機の実機では動作確認していません。中途半端にしか動作しない場合は、ぜひ報告してください。';
	@override String get thetisTroubleshootingTitle => '無線機に接続できない場合、または接続できても追従しない場合';
	@override String get thetisTroubleshooting => '無線機そのものではなく、無線機を動かすプログラムである**Thetis**に接続します。ANAN自体にはCATがありません。\n\n- **ThetisのCATサーバーが動作している必要があります。** ThetisでSetup → Serial/Network/Midi CAT → Networkを開き、**Server Running**にチェックを入れてください。これはTCIサーバーとは別のものです。\n- **ポート**は、Thetis側で変更していなければ13013です。\n- **別のパソコンから接続する場合**は、Thetisのサーバーが127.0.0.1ではなくネットワークアドレスで待ち受けている必要があり、そのパソコンのファイアウォールでポートを通す必要があります。\n- **定格出力**は、フルドライブ時の出力です。ほとんどのANANでは100 W、8000DLEでは200 W、10Eでは10 Wです。アプリは出力をこの値に対する割合で設定します。\n- **CWメッセージはThetisのCWXキーヤーから送信されます。** 送信されない場合は、ThetisでCWXウィンドウを開いてから、もう一度お試しください。\n\nこの項目はThetisが公開しているCATリファレンスをもとに作成したもので、無線機の実機では動作確認していません。中途半端にしか動作しない場合は、ぜひ報告してください。';
	@override String get tciTroubleshootingTitle => '無線機に接続できない場合、または接続できても追従しない場合';
	@override String get thetisTciTroubleshooting => '無線機そのものではなく、無線機を動かすプログラムである**Thetis**に**TCI**で接続します。ANAN自体にはCATがありません。Thetisの**TCIサーバー**が動作している必要があります。これはThetisのSetupで、TCP/IP CATサーバーとは別に設定します。バンドスコープにはThetis 2.10.3.13以降が必要です。';
	@override String get expertSdrTciTroubleshooting => '無線機を動かすプログラムである**ExpertSDR3**に**TCI**で接続します。ExpertSDR3の設定で**TCIサーバー**をオンにしておく必要があります。';
	@override String get tciTroubleshooting => '- **ポート**は、プログラム側で変更していなければ50001です。ExpertSDR2では40001でした。\n- **別のパソコンから接続する場合**は、サーバーが127.0.0.1ではなくネットワークアドレスで待ち受けている必要があり、そのパソコンのファイアウォールでポートを通す必要があります。\n- **定格出力**は、フルドライブ時の出力です。アプリは出力をこの値に対する割合で設定します。\n\nこの項目はTCIの仕様書をもとに作成したもので、無線機の実機では動作確認していません。中途半端にしか動作しない場合は、ぜひ報告してください。';
	@override String get yaesuTroubleshootingTitle => '無線機に接続できても周波数が表示されない場合';
	@override String get yaesuTroubleshooting => '無線機はコマンドを受信していますが、応答していません。ほとんどの場合、原因は次のいずれかです:\n\n- **無線機側でCAT RTSをOFFにする必要があります。** オンのままだと、無線機はアプリがLowに保っているハンドシェイクラインを待ち続けます。Digirig、SignaLink、たいていの自作ケーブルではその同じラインがPTTなので、Highにすると送信状態になってしまいます。無線機本体のUSBポートを使う場合は、代わりに「詳細設定」の**RTSをHighに保持**を使えます。CAT RTSの設定がある場所は機種によって異なります（FT-891ではメニュー**05-08**）。\n- **速度を合わせてください。** 無線機のCAT RATEメニューと同じ速度にします。一致しないと、無線機は無意味なデータを返すか何も返さず、エラーにはなりません。\n- **別のアプリがポートを使っている可能性があります**: WSJT-X、fldigi、rigctldはいずれもポートを開いたままにします。\n- **モードはFT-891の対応表に従います。** Yaesuのほとんどの機種はこれと同じですが、モードの番号の割り当てが違う無線機では、そのモードが誤って表示・設定されます。周波数には影響しません。';
	@override String get ftdx3000Troubleshooting => '無線機のUSBポートでCATを使うには、**メニュー037 CAT SELECTをUSBにする必要があります**。RS232Cに設定されていると、CATは背面のジャックに出ます。\n\nこの項目は公開されているCAT資料をもとに作成したもので、FTDX3000の実機では確認していません。中途半端にしか動作しない場合は、ぜひ報告してください。';
	@override String get yaesuRs232Troubleshooting => '無線機はコマンドを受信していますが、応答していません。ほとんどの場合、原因は次のいずれかです:\n\n- **CATジャックはRS-232です。** USBシリアル変換アダプターとDB-9のストレートケーブルが必要です。クロスケーブルではラインが入れ替わり、無線機には何も届きません。\n- **無線機側でCAT RTSをOFFにする必要があります。** オンのままだと、「詳細設定」の**RTSをHighに保持**がオンでない限り、無線機はアプリがLowに保っているハンドシェイクラインを待ち続けます。\n- **速度を合わせてください。** 無線機のCAT RATEメニューと同じ速度にします。一致しないと、無線機は無意味なデータを返すか何も返さず、エラーにはなりません。\n- **別のアプリがポートを使っている可能性があります**: WSJT-X、fldigi、rigctldはいずれもポートを開いたままにします。\n\nこの項目は公開されているCAT資料をもとに作成したもので、これらの無線機の実機では確認していません。中途半端にしか動作しない場合は、ぜひ報告してください。';
	@override String get yaesuUsbTroubleshooting => '無線機はコマンドを受信していますが、応答していません。ほとんどの場合、原因は次のいずれかです:\n\n- **無線機の2つのUSBポートのうち1つ目を使ってください。** CATは通常1つ目（Windowsでは**Enhanced** COMポート）にあり、2つ目（**Standard**）はPTTとキーイング用です。ポートの選択リストは、2つを見分けられる場合は1つ目を指します。\n- **無線機側でCAT RTSをオフにするか、「RTSをHighに保持」をオンにしてください。** 無線機の**CAT RTS**メニューがオンだと、RTSがLowの間、無線機は応答しません。ポートを開いた直後に一度だけ応答して、その後は何も返さないこともあります。無線機本体のUSBポートを選ぶと、「詳細設定」の**RTSをHighに保持**がオンになります。Digirig、SignaLink、たいていの自作ケーブルではRTSがPTTなので、Highに保持すると送信状態になってしまいます。その場合は、代わりに無線機側でCAT RTSをオフにしてください。\n- **速度を合わせてください。** 無線機のCAT RATEメニューと同じ速度にします。一致しないと、無線機は無意味なデータを返すか何も返さず、エラーにはなりません。\n- **別のアプリがポートを使っている可能性があります**: WSJT-X、fldigi、rigctldはいずれもポートを開いたままにします。';
	@override String get k4SerialNotes => 'K4背面のUSB-B（PC）端子に接続してください。CATにはUSB-PC1とUSB-PC2のどちらも使えます。使っていないポートを選び、無線機側のSerial USB-PCn: Baud Rate設定と速度を合わせてください。このアプリは38400をあらかじめ入力します。必要に応じて変更してください。他のアプリは、もう一方のポートかEthernetを使う必要があります。\n\nこの接続では無線機とそのキーヤーを制御します。このアプリに音声は送られません。';
	@override String get k4TcpNotes => 'K4のEthernet端子をローカルネットワークに接続してください。K4のホスト名またはIPアドレスと、CATポート9200を入力します。パンアダプターやウォーターフォールを表示している間、このアプリは同じホストの固定ポート9201を使います。CATポートを変更しても、スペクトラム用のポートは変わりません。\n\nスペクトラムにはメイン受信機が表示されます。ズーム、リファレンスレベルの調整、速度の操作は、このアプリの表示だけに影響します。音声ストリーミングはサポートされていません。';
	@override String get k4PowerTimeout => '無線機から出力範囲の確認が返らなかったため、K4の出力は変更されませんでした。もう一度お試しください。';
	@override String get k4RemoteNotes => 'K4でリモートアクセスを有効にし、そのネットワークパスワードを入力してください。MainとSubは、無線機の制御とスペクトラムのために1つの暗号化された接続を共有します。デフォルトのポートは9204です。外部からリモート接続する場合は、ポート転送で設定したポートを入力してください。\n\n音声の再生とマイクのストリーミングはサポートされていません。';
	@override String get k4ReceiverMain => 'Main';
	@override String get k4ReceiverSub => 'Sub';
	@override String get k4SubReceiverOff => 'K4のサブ受信機がオフです';
	@override String get k4RemotePasswordRequired => '安全に接続するには、K4のネットワークパスワードを入力してください。';
	@override String get k4RemoteHandshakeFailed => 'K4との安全な接続を確立できませんでした。K4のネットワークパスワードとリモートアクセスの設定を確認してください。';
	@override String get k4RemoteUnreachable => 'K4の安全な接続先に到達できませんでした。K4のアドレス、ポート、リモートアクセスの設定を確認してください。';
	@override String get k4PowerRange => 'K4の出力は0.1〜110 W、トランスバーターのミリワット出力が有効な場合は0.0001〜0.01 Wの範囲にしてください。';
	@override String get k3CwVoxOff => 'CWのVOXがオフのため、無線機はサイドトーンしか出しません。無線機のVOXを短く押すとオンエアできます。';
	@override String get elecraftTroubleshootingTitle => '無線機に接続できても周波数が表示されない場合';
	@override String get elecraftTroubleshooting => 'ElecraftのリグはKenwood CATプロトコルで通信します。KX2とKX3はどちらもこの方法で動作を確認済みで、VFOの双方向の追従、モードの切り替え、CWのゼロインがすべて動作します。\n\n無線機が応答しない場合、ほとんどは次のいずれかが原因です:\n\n- **速度を合わせてください。** 無線機のメニューの**RS232**で設定した速度と同じにします。出荷時は38400です。一致しないと、無線機は無意味なデータを返すか何も返さず、エラーにはなりません。\n- **別のアプリがポートを使っている可能性があります**: WSJT-X、fldigi、rigctldはいずれもポートを開いたままにします。\n\n**周波数は正しいのにモードが違う場合**は、お知らせください。KX2とKX3の項目は、無線機のステータス応答の中の決まった位置からモードを読み取っています。その位置は確認できたリグをもとに決めたもので、別の位置にモードを入れるファームウェアがあっても、報告をいただかない限り分かりません。\n\nK3については、動くとも動かないとも報告がありません。お使いの方は結果をお知らせください。K4には専用の項目があります。';
	@override String get lab599TroubleshootingTitle => '無線機に接続できても周波数が表示されない場合';
	@override String get lab599Troubleshooting => 'TX-500シリーズはKenwood CATプロトコルで通信します。周波数とモードはLiNK500MP経由で動作を確認済みです。出力とメーターはLab599のCATリファレンスをもとに作成したものなので、動いても動かなくても結果をお知らせください。\n\n- **速度を合わせてください。** 無線機のCAT設定と同じ速度にします。変更していなければ9600です。一致しないと、無線機は無意味なデータを返すか何も返さず、エラーにはなりません。\n- **無線機側でCATプロトコルを選んでください。** TS-2000では周波数、モード、出力を扱えます。LAB599ではさらに、アプリから無線機をDIGに切り替え、DIGでの送信を検出し、電源電圧を読み取れます。\n- **LiNK500MP経由の場合**は、メインダイヤルを3秒ほど長押しして、CAT制御をインターフェースに渡してください。\n- **接続方法に合わせてLiNK500MPのモードを設定してください**: BluetoothならMode 3、Bluetooth LEならMode 4です。それ以外のモードでは、Bluetooth LEのスキャンで見つかりません。\n- **Bluetooth経由の場合**、LiNK500MPは2つのシリアルポートとしてペアリングされ、CATが通るのは片方だけです。無線機が応答しないままなら、もう一方を選んでください。';
	@override String get lab599TroubleshootingIos => 'TX-500シリーズはKenwood CATプロトコルで通信します。周波数とモードはLiNK500MP経由で動作を確認済みです。出力とメーターはLab599のCATリファレンスをもとに作成したものなので、動いても動かなくても結果をお知らせください。\n\n- **LiNK500MPをMode 4にしてください。** スキャンする前に、Bluetooth LE用のこのモードにしておきます。それ以外のモードでは、iPhoneやiPadから見つけられません。\n- **CAT制御をLiNK500MPに渡してください**: 無線機のメインダイヤルを3秒ほど長押しします。\n- **無線機側でCATプロトコルを選んでください。** TS-2000では周波数、モード、出力を扱えます。LAB599ではさらに、アプリから無線機をDIGに切り替え、DIGでの送信を検出し、電源電圧を読み取れます。';
	@override String get rgoTroubleshootingTitle => '無線機に接続できても周波数が表示されない場合';
	@override String get rgoTroubleshooting => 'RGO ONEは、ファームウェア1.11以降でUSBポートからKenwood CATプロトコルで通信します（お使いのバージョンはメニュー37で確認できます）。周波数、モード、送信、出力、Sメーター、CWキーイングは、すべて実機で動作を確認済みです。\n\n- **USBポートを使ってください。** シリアルポートとして表示され、どの速度でも応答します。メニュー22で設定するのは、背面のTTL CATポートの速度だけです。\n- **「RTSをHighに保持」と「DTRをHighに保持」はオフのままにしてください**（「詳細設定」にあります）。メニュー32と33がオンだと、無線機はDTRでCWをキーイングし、RTSで送信します。\n- **別のアプリがポートを使っている可能性があります**: WSJT-X、fldigi、rigctldはいずれもポートを開いたままにします。';
	@override String get kenwoodTroubleshootingTitle => '無線機に接続できても周波数が表示されない場合';
	@override String get kenwoodTroubleshooting => 'このドライバーは、KenwoodのTS-590SGとTS-480、QRP LabsのQMXとQCX-mini、ElecraftのKX2とKX3で動作を確認済みです。その他の機種は公開されているCATリファレンスをもとに作成したものなので、動いても動かなくても結果をお知らせください。\n\n無線機が応答しない場合、ほとんどは次のいずれかが原因です:\n\n- **速度を合わせてください。** 無線機のCATメニューと同じ速度にします。一致しないと、無線機は無意味なデータを返すか何も返さず、エラーにはなりません。\n- **別のアプリがポートを使っている可能性があります**: WSJT-X、fldigi、rigctldはいずれもポートを開いたままにします。\n- **メニューでCATを有効にする必要があるリグもあります**。有効にするまでは、まったく応答しません。\n- **Kenwoodの無線機はRTSを待ちます**: CATポートがRTSをハンドシェイクに使うため、「詳細設定」の「RTSをHighに保持」をオンにする必要があります。この設定がデフォルトでオンになる前に作った接続では、オフになっていることがあります。DigirigなどRTSでPTTをオンにするケーブルでは、オフにしてください。オンのままだと無線機が送信してしまいます。\n\n**いくつかのSDRフロントエンドもこれと同じプロトコルで通信します**。そうした機器でも、この項目を試す価値があります。ElecraftのリグはElecraftの下に別に掲載しています。周波数は正しいのにモードが違う、または表示されない場合、そこだけが機種によって異なる部分です。アプリは無線機からの情報でモードを判断し、できなければ直接問い合わせるので、モードの表示が遅れているだけかもしれません。';
	@override String get statusConnected => '接続済み';
	@override String get statusLost => '切断';
	@override String get notConfigured => '未設定';
	@override String get currentConfiguration => '現在の設定';
	@override String so2rRadioName({required Object radio, required Object name}) => '${radio}: ${name}';
	@override String get so2rQueueMessages => 'メッセージを割り込ませずに待機させる';
	@override String get so2rQueueMessagesDescription => '無線機が2台のとき、一方へのメッセージは、もう一方の送信を止めずに、その送信が終わるまで待ちます。';
	@override String get so2rSwitch => 'SO2R切替器';
	@override String so2rSwitchBuiltIn({required Object radio}) => '${radio}に内蔵';
	@override String get so2rSwitchComputer => 'このパソコン';
	@override String get so2rSwitchSettings => 'SO2R切替器の設定';
	@override String get so2rStereo => 'ステレオ: 無線機Aは左、無線機Bは右';
	@override String get so2rListenWhileTransmitting => '送信中にもう一方の無線機を聞く';
	@override String get noRadioBSelected => '無線機Bが選択されていません';
	@override String get radioMode => '無線機のモード';
	@override String get keyerNotSupported => '現在の無線機ではサポートされていません';
	@override String get catControlPreferences => 'CAT制御の設定';
	@override String get chooseTransceiver => '無線機を選択';
	@override String get configurationSection => '詳細';
	@override String get noTransceiverSelected => '無線機が選択されていません';
	@override String makeMainVfo({required Object name}) => '${name}をメインVFOに使用';
	@override String sectionTransceivers({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		zero: '無線機なし',
		other: '無線機${count}台',
	);
	@override String sectionAntennas({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'アンテナ${count}本',
	);
	@override String sectionOtherEquipment({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'その他の機器${count}台',
	);
	@override String get equipmentInventory => '機器一覧';
	@override String get equipmentInUse => '無線機操作';
	@override String get noTransceiver => 'なし';
	@override String get peerRadioNotAvailable => '利用不可';
	@override String peerRadioOnDevice({required Object device}) => '${device}に接続';
	@override String peerRadioElsewhereTitle({required Object radio}) => '${radio}は別のデバイスに接続されています';
	@override String peerRadioElsewhereMessage({required Object device}) => 'この無線機は${device}に接続されています。接続と設定は、そのデバイスで行います。';
	@override String get antennaInUse => '使用中のアンテナ';
	@override String get loggedKey => '使用中の電鍵';
	@override String get chooseLocationSource => '位置情報の取得元を選択';
	@override String locationFromThis({required Object name}) => '${name}から位置情報を取得';
	@override late final _Translations$settings$station$systemLocation$ja systemLocation = _Translations$settings$station$systemLocation$ja._(_root);
	@override String get scopeInUse => 'スペクトラムの取得元';
	@override String get scopeRadiosOwn => '無線機自体のスコープ';
	@override String get split => 'スプリット';
	@override String get splitSwap => 'A/Bを入れ替え';
	@override String get splitCopy => 'AをBにコピー';
	@override String get splitMode => 'モード';
	@override String get splitNormal => '通常';
	@override String get splitNormalDetail => '通常（Aで受信、Bで送信とチューニング）';
	@override String get splitRunning => 'ランニング';
	@override String get splitRunningDetail => 'ランニング（Aで受信とチューニング、Bで送信）';
	@override String get secondReceiver => '第2受信機';
	@override String get secondReceiverFollows => '第2受信機の追従先';
	@override String get secondReceiverFollowsNothing => 'なし、単独でチューニング';
	@override String get secondReceiverFollowsReceive => '受信周波数';
	@override String get secondReceiverFollowsTransmit => '送信周波数';
	@override String get keyInUse => 'CWキーイング';
	@override String get phoneKeying => '電話キーイング';
	@override String get phoneKeyingNone => 'なし';
	@override String phoneKeyingRadio({required Object radio}) => '${radio}のメモリー';
	@override String get phoneKeyingComputer => 'このパソコンの音声';
	@override String get phoneKeyingComputerWords => 'このパソコンの音声と単語';
	@override String get phoneKeyingOff => '電話キーイングはオフです';
	@override String get computerVoiceSettings => 'パソコンの音声';
	@override String get cwKeyingOptions => 'CWキーイングのオプション';
	@override String get noneSelected => 'なし';
	@override String get moreSettings => 'その他の設定';
	@override String get icomCivTroubleshootingTitle => '同じ無線機にシリアルポートが2つ表示される場合';
	@override String get icomCivTroubleshooting => 'IC-705をはじめとするいくつかのIcomの無線機は、USBシリアルポートを同時に**2つ**提供し（IcomはPort A、Port Bと呼んでいます）、どちらもデフォルトでCI-Vに設定されています。このアプリもOSも、それ以上は2つを見分けられません。同じUSBベンダー/プロダクトIDが2回表示されるだけで、ここでは末尾に`#2`が付くこともあります。**たいていはPort Aが正解です**。通常はOSやブラウザーが最初に表示するほうで、このアプリが2つのポートを見分けられる場合は、そちらに「推奨」と表示します。コマンドを送っても無線機がまったく応答しない場合は、次にもう一方のポートを試してください。';
	@override String get civAddressTroubleshootingTitle => '無線機がまったく応答しない場合';
	@override String get civAddressTroubleshooting => '- **CI-Vアドレスを合わせてください。** 無線機のメニューと同じにします。この項目には機種の出荷時のアドレスがあらかじめ入力されていますが、CI-Vバスを共有しているリグでは、まさにそのアドレスが変更されているものです。違うアドレスに送られたフレームは黙って無視されるため、ケーブルの断線とまったく同じに見えます。\n- **速度を合わせてください。** 無線機のCI-V BAUD RATE（USBの場合はCI-V USB Baud Rate）と同じにします。無線機はここに表示されている数値と同じに設定し、**Autoにはしないでください**。Autoにすると、IC-7300など一部の無線機は、接続してから1分ほどで応答しなくなります。\n- **別のアプリがポートを使っている可能性があります**: WSJT-X、fldigi、rigctldはいずれもポートを開いたままにします。';
	@override String civAddressFixedSpeedTroubleshooting({required Object speed}) => '- **CI-Vアドレスを合わせてください。** 無線機のメニューと同じにします。この項目には機種の出荷時のアドレスがあらかじめ入力されていますが、CI-Vバスを共有しているリグでは、まさにそのアドレスが変更されているものです。違うアドレスに送られたフレームは黙って無視されるため、ケーブルの断線とまったく同じに見えます。\n${speed}\n- **別のアプリがポートを使っている可能性があります**: WSJT-X、fldigi、rigctldはいずれもポートを開いたままにします。';
	@override String get icomUsbSpeedFollows => '- **設定する速度はありません。** USB経由では、この無線機はパソコン側の速度に合わせて通信します。この項目は常に、スコープに必要な速度である115200を使います。';
	@override String get ic7610UsbSpeed => '- **CI-V USB Baud Rateを115200に設定してください**。スコープに必要なため、この項目は常にこの速度を使います。**Autoにはしないでください**。それ以外の速度に設定された無線機は、何も応答しません。';
	@override String get civTransceiveTitle => 'アプリが無線機の変化に追従するのが遅い場合';
	@override String get civTransceive => '無線機で変更した周波数やモードがアプリに表示されるまで数秒かかる場合は、無線機の**CI-V Transceive**設定をオンにしてください（現行のほとんどの機種では、SET > Connectors > CI-Vにあります）。オンにすると、無線機は変更があるたびにすぐ知らせます。オフだと、アプリは数秒ごとに問い合わせたときにしか変更が分かりません。';
	@override String get ic7300Mk2Note => '\n- **IC-7300 MK2**の出荷時のアドレスは、ここにあらかじめ入力されている`94`ではなく`B6`です。代わりにIC-7300 MK2の項目を選んでください。';
	@override String get ic705PortNote => '\n- **IC-705**は2つのUSBシリアルポートを提供し、どちらにも無線機の名前が付いています。CI-Vはそのうち**1つ目**にあり、ポートの選択リストは、2つを見分けられる場合はそちらを指します。';
	@override String get ic7760PortNote => '\n- **IC-7760**は、提供する2つのUSBシリアルポートのうち**Port A**でCI-Vを扱います。';
	@override String get x6100PortNote => '\n- **X6100**は**DEV**ポートでCI-Vを扱います。提供する2つのシリアルポートのうち2つ目で、ポートの選択リストはこちらを指します。';
	@override String get rigctldTroubleshootingTitle => 'アプリが接続できない場合';
	@override String get rigctldTroubleshooting => 'これは無線機に直接ではなく、**自分で実行しているrigctldデーモン**に接続します。無線機との通信はHamlibのバックエンドが行い、数百の機種に対応しています。\n\n- **デーモンをあらかじめ実行しておく必要があります**。例: `rigctld -m 1035 -r /dev/ttyUSB0`。無線機の機種番号は`rigctl -l`で調べられます。\n- **別のパソコンから接続する場合**は、`-T 0.0.0.0`を付けて起動してください。デフォルトでは、rigctldは自身が動いているパソコンからの接続しか受け付けません。\n- **ポート**は、デーモンを`-t`付きで起動していなければ4532です。\n- 接続できたのに周波数が表示されない場合は、たいていデーモン自体が無線機と通信できていません。デーモンを実行しているパソコンで`rigctl -m 2 f`を実行して確認してください。';
	@override String get flrigTroubleshootingTitle => 'アプリが接続できない場合';
	@override String get flrigTroubleshooting => 'これは無線機に直接つながるのではなく、**ご自身で起動しておくflrig**に接続します。無線機とのやり取りはflrigが行い、ほとんどのメーカーと機種に対応しています。\n\n- **flrigをあらかじめ起動し**、flrig側で無線機を設定して接続しておく必要があります。\n- **ポート**は、flrigの設定（Config → Setup → Server）で変更していなければ12345です。\n- **別のパソコンから接続する場合**は、flrigのサーバーに到達できることを確認してください。flrigはすべてのインターフェースで待ち受けますが、ファイアウォールが通さないことがあります。\n- 接続後に周波数が表示されないときは、たいていflrig自体が無線機と通信できていません。flrigの表示がダイヤルの動きに追従しているか確認してください。';
	@override String get hrdTroubleshootingTitle => 'アプリが接続できない場合';
	@override String get hrdTroubleshooting => 'これは無線機に直接つながるのではなく、**パソコンで実行中のHam Radio DeluxeのRig Control**に接続します。無線機とのやり取りはHRDが行います。\n\n- **Rig Controlをあらかじめ起動し**、無線機に接続しておく必要があります。\n- **Rig ControlのIPサーバーを有効にする必要があります**。Rig Controlが他のプログラムとやり取りするのは、このIPサーバー経由だけです。\n- **ポート**は、IPサーバーの設定で変更していなければ7809です。\n- **別のパソコンから接続する場合**は、ファイアウォールが接続を通すことを確認してください。\n\nこの項目はHRDのプロトコルについて公開されている説明をもとに作成したもので、実際のHRDでは動作確認していません。中途半端にしか動作しない場合は、ぜひ報告してください。';
	@override String get n3fjpTroubleshootingTitle => 'アプリが接続できない場合';
	@override String get n3fjpTroubleshooting => 'これは無線機に直接つながるのではなく、**パソコンで実行中のN3FJPのログプログラム**に接続します。無線機とのやり取りはN3FJPが行います。\n\n- **プログラムのAPIをオンにする必要があります**: Settings → Application Program Interfaceで**TCP API Enabled**にチェックを入れます。\n- **ポート**は、そこで変更していなければ1100です。\n- 無線機に追従したり周波数を合わせたりするには、**N3FJPに無線機インターフェースが設定されている必要があります**。設定されていない場合は、入力ウィンドウに入力された内容だけが報告されます。\n- N3FJPが報告するのはバンド、モード、周波数だけです。出力や送信状態は報告されません。\n\nこの項目はN3FJPが公開しているAPIをもとに作成したもので、実際のN3FJPでは動作確認していません。中途半端にしか動作しない場合は、ぜひ報告してください。';
	@override String get commanderTroubleshootingTitle => 'アプリが接続できない場合';
	@override String get commanderTroubleshooting => 'これは無線機に直接つながるのではなく、**パソコンで実行中のDXLab Commander**に接続します。無線機とのやり取りはCommanderが行います。\n\n- **Commanderをあらかじめ起動し**、無線機に接続しておく必要があります。\n- **Commanderのネットワークサービスをオンにする必要があります**: CommanderのConfigurationウィンドウのRadioパネルにある**Net Serv**ボタンです。\n- **ポート**は52002です。Net Servの**Base Port**（変更していなければ52000）から始まるブロックの3番目のポートです。\n- **別のパソコンから接続する場合**は、ファイアウォールが接続を通すことを確認してください。\n\nこの項目はCommanderが公開しているTCPメッセージをもとに作成したもので、実際のCommanderでは動作確認していません。中途半端にしか動作しない場合は、ぜひ報告してください。';
	@override String get ic705TroubleshootingTitle => '無線機がまったく応答しない場合';
	@override String get ic705Troubleshooting => 'この無線機のリモート制御セッションは**1つだけ**です。ログインが無視されるときは、ほぼ間違いなく他の何かがそのセッションを使っています。\n\n- **他のクライアントを終了してください**。同じ無線機に接続しているwfviewやRS-BA1がその1つのセッションを占有している間、ここからのログインは無視されるだけです。\n- **無線機のネットワーク設定を確認してください**。WLANがオンで、無線機が同じネットワーク上にあり、リモート制御（Network）機能が有効になっている必要があります。\n- **ポートを一致させてください**。無線機のControl PortとSerial Port（UDP）、またはそこへ転送しているポートと同じにします。ポートが違っていると、電源が入っていない無線機と同じで何も返ってきません。\n- 状態が変わらないときは、**無線機のWLANを一度オフにしてからオンにしてください**。無線機側に残ったままのセッションを確実に解消できます。\n\n**パスワードが間違っている場合ははっきり拒否され**、無応答にはなりません。「拒否」のメッセージではなくここに来たのであれば、原因はパスワードではありません。';
	@override String get icomLanTroubleshooting => 'この無線機のリモート制御セッションは**1つだけ**です。ログインが無視されるときは、ほぼ間違いなく他の何かがそのセッションを使っています。\n\n- **他のクライアントを終了してください**。同じ無線機に接続しているwfview、RS-BA1、IcomのRemote Utilityがその1つのセッションを占有している間、ここからのログインは無視されるだけです。\n- **無線機のネットワーク設定を確認してください**。無線機のLANポートがこのデバイスと同じネットワークにつながっていて、**Network Control**がオンで、ユーザー名とパスワードが無線機にネットワークユーザーとして登録されている必要があります。\n- **ポートを一致させてください**。無線機のControl PortとSerial Port（UDP）、またはそこへ転送しているポートと同じにします。ポートが違っていると、電源が入っていない無線機と同じで何も返ってきません。\n- **接続できても応答がない場合**は、ここのCI-Vアドレスを無線機のCI-V ADDRESSメニューと一致させる必要があります。この項目には、その機種の出荷時のアドレスがあらかじめ入力されています。\n- 状態が変わらないときは、**無線機の電源を入れ直してください**。';
	@override String get statusStale => '応答なし';
	@override String get statusDisconnected => '未接続';
	@override String get statusConnecting => '接続中…';
	@override String get statusDisconnecting => '切断中…';
	@override String get statusError => '接続に失敗しました';
	@override String get currentRadioSettings => '現在の無線機の設定';
	@override String get antennaBands => 'バンド';
	@override String get antennaType => 'アンテナの種類';
	@override String get antennaTypeRequired => 'アンテナの種類を選択してください';
	@override late final _Translations$settings$station$antennaTypes$ja antennaTypes = _Translations$settings$station$antennaTypes$ja._(_root);
	@override String get keyType => '電鍵の種類';
	@override String get keyTypeRequired => '電鍵の種類を選択してください';
	@override late final _Translations$settings$station$keyTypes$ja keyTypes = _Translations$settings$station$keyTypes$ja._(_root);
	@override String get softwareIntermediaries => '中継ソフトウェア';
	@override String get otherBrands => 'その他のメーカー';
	@override String get otherEquipment => 'その他の機器（アンテナ、電鍵など）';
	@override String get developmentTools => '開発ツール';
	@override String get newAntenna => '新しいアンテナ';
	@override String get newKey => '新しい電鍵';
	@override String get newKeyer => 'WinKeyer（K1ELまたは互換機）';
	@override String get newMidiController => 'MIDIコントローラー';
	@override String get newGpsReceiver => 'GPS受信機（USB、シリアル、ネットワーク）';
	@override String get newGpsd => 'gpsd（GPSデーモン）';
	@override late final _Translations$settings$station$midi$ja midi = _Translations$settings$station$midi$ja._(_root);
	@override String keyViaRadio({required Object radio}) => '${radio}のCATキーヤー';
	@override String keyOnDevice({required Object device}) => '${device}の電鍵';
	@override String get trackStationInfo => 'QSOごとにステーション情報を記録';
	@override String get includeStationInfoInAdif => 'ADIFエクスポートに含める';
	@override String get whatToTrack => '何を記録しますか？';
	@override String get trackFieldRig => '無線機';
	@override String get trackFieldPower => 'パワー';
	@override String get watts => 'ワット';
	@override String get trackFieldAntenna => 'アンテナ';
	@override String get trackFieldKey => '電鍵';
	@override String get placeholderConnectDelay => '接続遅延（ms）';
	@override String get placeholderConnectDelayDescription => 'シミュレートするハンドシェイクにかかる時間です。空欄または0ならすぐに接続します。';
	@override String get placeholderDropAfter => '切断までの時間（秒）';
	@override String get placeholderDropAfterDescription => '再接続の動作を試すために、接続を自動的に切断します。空欄または0なら切断しません。';
	@override String get placeholderFailConnect => '常に接続に失敗させる';
	@override String get placeholderConnectFailure => 'この機器は接続を拒否するよう設定されています';
	@override String get placeholderFreq => '周波数（kHz）';
	@override String get placeholderFreqDescription => 'この無線機の開始時の周波数です。その後は、アプリが合わせた周波数をそのまま報告します。';
	@override String get placeholderMode => 'モード';
	@override String get placeholderModeDescription => 'この無線機の開始時のモードです。例: USB、CW、FT8。';
	@override String get placeholderPower => 'パワー（ワット）';
	@override String get placeholderPurpose => 'どのリグを使っているかをログに記録しておくための無線機です';
	@override String get placeholderReplyDelay => '応答遅延（ms）';
	@override String get placeholderReplyDelayDescription => 'この無線機が変更を報告するまでにかかる時間です。空欄または0ならすぐに応答します。';
	@override String get cwKeyerField => 'CAT CWキーヤー';
	@override String get cwKeyerFieldDescription => 'この無線機が、CAT経由で送られたテキストからCWを送出できるかどうかです。アプリが知らないリグではオフです。';
	@override String get voiceMemories => 'ボイスメモリー';
	@override String get voiceMemoriesDescription => '無線機がCAT経由で再生できるボイスメモリーの数です。ない場合は0にします。';
	@override String get voiceMemoriesInvalid => '0以上の整数';
	@override String get provides => '提供する機能';
	@override String get providesScope => 'バンドスコープ';
	@override String get providesKeyer => 'CWキーヤー';
	@override String get providesVoice => 'ボイスキーヤー';
	@override String get providesSwitch => 'アンテナ切替器';
	@override String get providesRotator => 'ローテーター';
	@override String get providesAudioMixer => '音声ミキサー';
	@override String get providesSo2rController => 'SO2Rコントローラー';
	@override String get providesAntenna => 'アンテナ';
	@override String get providesKey => '電鍵';
	@override String get yaesuMeterCapture => 'メーターの値を記録';
	@override String get yaesuBinaryMeterCaptureDescription => '送信中に無線機の出力メーターと高SWRフラグを読み取り、生の値をログに出力します。Yaesuが公開していない目盛りを作るためのもので、値はメーターとしては表示されません。';
	@override String get kenwoodMeterCaptureDescription => '受信中は無線機のSメーターを、送信中は出力、SWR、COMP、ALCの各メーターを読み取り、生の値をログに出力します。Kenwoodが公開していない目盛りを作るためのものです。';
	@override String get yaesuMeterCaptureDescription => '送信中に無線機のPO、SWR、ALCの各メーターを読み取り、生の値をログに出力します。Yaesuが公開していない目盛りを作るためのもので、値はメーターとしては表示されません。';
	@override String get telemetryInterval => 'メーター読み取り間隔（ms）';
	@override String get telemetryIntervalDescription => '送信中に無線機のメーターを読み取る間隔です。空欄にすると、この接続で可能な最速（200 ms以内）で読み取ります。';
	@override String telemetryIntervalInvalid({required Object min, required Object max}) => '${min}〜${max}の整数（ミリ秒）';
	@override String get pollInterval => 'アイドル時のポーリング間隔（ms）';
	@override String pollIntervalDescription({required Object fallback}) => '周波数もモードも変化していない間に、無線機へ問い合わせる間隔です。空欄にすると${fallback} msになります。';
	@override String pollIntervalInvalid({required Object min, required Object max}) => '${min}〜${max}の整数（ミリ秒）';
	@override String get ratedPower => '定格出力（W）';
	@override String get ratedPowerDescription => 'この無線機のフルドライブ時の出力です。SDRプログラムは、出力をこの値に対する割合で設定します。空欄にすると100 Wになります。';
	@override String ratedPowerInvalid({required Object max}) => '1〜${max}の整数（ワット）';
	@override String get advancedSettings => '詳細設定';
	@override String get placeholderSwr => 'SWRの値';
	@override String get placeholderSwrDescription => '送信中にこの無線機がSWRメーターの値として報告する数値です。1.8を超えるとパネルに警告が出ます。';
	@override String get placeholderSwrInvalid => '1以上の数値';
	@override String get keyerNone => 'なし';
	@override String get cwDialect => 'CWキーイングの方式';
	@override String get cwDialectDescription => 'この無線機が受け付けるKYコマンドの形式です。「なし」の場合、CAT経由のCWキーイングは行いません。';
	@override String get cwDialectKenwood => 'Kenwood（KY、24文字にパディング）';
	@override String get cwDialectElecraft => 'Elecraft（KYテキスト）';
	@override String get voiceDialect => 'ボイスキーヤーの方式';
	@override String get voiceDialectDescription => 'この無線機がCAT経由でボイスメモリーを再生する方式です。「なし」の場合、CAT経由のボイスメモリーは使いません。方式を選んで数を指定しない場合は、その方式のデフォルトの数が使われます。';
	@override String get voiceDialectPb => 'Kenwood（PB、TS-590方式）';
	@override String get voiceDialectK4 => 'Elecraft K4（PBとDA）';
	@override String get voiceDialectKx => 'Elecraft KX2/KX3（スイッチタップ）';
	@override String get voiceDialectK3 => 'KDVR3搭載のElecraft K3/K3S（スイッチタップ）';
	@override String get placeholderDiagnostic => 'シミュレーション';
	@override String get placeholderWholeNumberInvalid => '0以上の整数を入力してください';
	@override String get placeholderFreqInvalid => '0より大きいkHz単位の周波数を入力してください';
	@override String get placeholderModeInvalid => 'モード名を入力してください（例: USB、CW、FT8）';
	@override String get simulatedSwitchAntennas => 'アンテナ';
	@override String get simulatedSwitchRadios => '無線機ポート';
	@override String simulatedSwitchCountInvalid({required Object min, required Object max}) => '${min}〜${max}の整数';
	@override String get switchLayout => 'レイアウト';
	@override String get switchLayoutDescription => '無線機を切替器のどちら側につないでいるかです。';
	@override String get switchLayoutRequired => '切替器の配線を選択してください';
	@override String switchCommandRefused({required Object command, required Object code}) => '切替器が「${command}」を拒否しました（エラー${code}）';
	@override String get switchBusyTransmitting => 'そのポートは送信中のため、アンテナは変更されませんでした';
	@override String get switchNoAntenna => 'なし';
	@override String switchLayoutSides({required Object antennas, required Object radios}) => 'アンテナ${antennas}本、無線機${radios}台';
	@override String switchLayoutSidesOneRadio({required Object antennas}) => 'アンテナ${antennas}本、無線機1台';
	@override String switchLayoutSidesOneAntenna({required Object radios}) => 'アンテナ1本、無線機${radios}台';
	@override String get switchCommonPort => '共通';
	@override String get dcnAddress => 'デバイスアドレス';
	@override String get dcnAddressDescription => 'モジュールのDIPスイッチで設定したアドレスです。同軸リレーモジュールの出荷時の設定は2です。';
	@override String get dcnAddressRequired => '1〜99のデバイスアドレスを入力してください';
	@override String switchPortLabel({required Object port}) => 'ポート${port}';
	@override String get switchPortAutoHint => 'バンドデータに追従';
	@override String get switchPortTransmittingHint => '送信中のため今は変更できません';
	@override String get switchCurrentStateHeader => '現在の状態';
	@override String get switchCurrentStateDescription => '各無線機ポートが今どのアンテナにつながっているかです。変更はすぐに反映されます。';
	@override String get switchWiringHeader => '配線';
	@override String get switchWiringDescription => '各アンテナポートに分かりやすい名前を付け、そこにつないでいるアンテナを選択してください。';
	@override String get switchPortNamePlaceholder => '自分で付ける名前';
	@override String get switchPortAntenna => 'アンテナ';
	@override String get switchPortInhibitedHint => '送信禁止';
	@override String get rotatorAxes => '軸';
	@override String get rotatorAxesDescription => 'ローテーターが方位角だけを回すのか、仰角も回すのか（G-5500など）です。';
	@override String get rotatorAxesAzimuth => '方位角のみ';
	@override String get rotatorAxesAzimuthElevation => '方位角と仰角';
	@override String get rotatorAzimuthOffset => '方位角オフセット';
	@override String get rotatorAzimuthOffsetDescription => 'コントローラーの0度が真北でない場合に、コントローラーの読み値に加える度数です。回転の指示もこれに合わせて補正されます。';
	@override String get rotatorElevationOffset => '仰角オフセット';
	@override String get rotatorAzimuthMin => '方位角の下限';
	@override String get rotatorAzimuthMax => '方位角の上限';
	@override String get rotatorAzimuthMaxDescription => 'コントローラー側の度数で指定します。オーバーラップのあるローテーターでは360より大きくします。その場合は回転の少ない方向に回ります。';
	@override String get rotatorElevationMin => '仰角の下限';
	@override String get rotatorElevationMax => '仰角の上限';
	@override String get rotatorElevationMaxDescription => 'コントローラー側の度数で指定します。反転（フリップ）できるローテーターでは90より大きくします。';
	@override String rotatorDegreesInvalid({required Object min, required Object max}) => '${min}〜${max}の整数（度）';
	@override String get rotatorLimitsInvalid => '下限は上限より小さくしてください';
	@override String get rotatorPollInterval => 'ポーリング間隔（ms）';
	@override String rotatorPollIntervalDescription({required Object fallback}) => 'ローテーターに向きを問い合わせる間隔です。空欄にすると${fallback} msになります。';
	@override String get rotatorAxesRequired => 'ローテーターが回る軸を選択してください';
	@override String get rotatorRefused => 'コントローラーがコマンドを拒否しました。GS-232モードに設定されているか確認してください。';
	@override String get buddihexStuck => 'マストが、最後に指示した位置の手前で止まりました。何かが引っかかっていないか確認してください。そのうえで今の位置から5°を超えて回すと、この表示は消えます。';
	@override String get buddihexCompassMissing => 'ローテーターのコントローラーがコンパスを検出できません。コンパスとコントローラー基板の間の配線を確認してください。';
	@override String get buddihexCompassNotReady => 'ローテーターのコンパスがまだ準備できていません。この表示が消えない場合は、コントローラーの電源を入れ直してください。';
	@override String get buddihexCompassCalibration => 'コントローラーの起動時に、ローテーターのコンパスがキャリブレーションのチェックに失敗しました。もう一度チェックするには、コントローラーの電源を入れ直してください。';
	@override String get buddihexFault => 'ローテーターのコントローラーがコンパスの異常を報告しています。';
	@override String get buddihexTroubleshooting => 'BuddiHexローテーターのコントローラーは、WiFi経由のUDPポート4210で応答します:\n\n- **コントローラー自身のWiFiネットワーク**（設定が済むまでコントローラーが作るネットワークで、名前はESP-に英数字6文字が続きます）では、アドレスは192.168.4.1です。先にこのデバイスをそのネットワークに接続してください。\n- **お使いのWiFi**では、コントローラーのWebページでそのWiFiを設定したあと、ルーターが割り当てたアドレスを使います。ルーターのデバイス一覧には、コントローラーがESP-と同じ英数字6文字の名前で表示されます。\n- **電源を入れるたびに方位をキャリブレーションしてください**。アンテナを真北に向けてから、コントローラーのWebページでCalibrate Northを押します。電源を切るとキャリブレーションは失われ、やり直すまではコンパスの磁気方位が報告されます。\n- **Mac、iPhone、iPad**では、Ham2K Power Loggerにローカルネットワークへのアクセスを許可する必要があります（設定 → プライバシーとセキュリティ → ローカルネットワーク）。';
	@override String rotctldRefused({required Object code}) => 'rotctldがコマンドを拒否しました（Hamlibエラー${code}）。';
	@override String rotctldReadFailed({required Object code}) => 'rotctldがローテーターの向きを読み取れませんでした（Hamlibエラー${code}）。';
	@override String rotctldPastLimits({required Object code}) => 'rotctldが、その方位はローテーターの範囲外だとして拒否しました（Hamlibエラー${code}）。rotctldの起動時に指定した範囲を確認してください。';
	@override String rotctldTimedOut({required Object code}) => 'rotctldにローテーターからの応答がありませんでした（Hamlibエラー${code}）。ローテーターと、rotctldを実行しているパソコンとの接続を確認してください。';
	@override String get rotctldUnreadable => 'このポートで何かが応答していますが、rotctldの応答ではありません。ホストとポートを確認してください。';
	@override String get rotctldTroubleshooting => 'これはローテーターに直接つながるのではなく、**ご自身で起動しておくrotctldデーモン**に接続します。コントローラーとのやり取りはHamlibのバックエンドが行い、ほとんどのコントローラーに対応しています。\n\n- **デーモンをあらかじめ起動しておく必要があります**。たとえばGS-232Aなら`rotctld -m 601 -r /dev/ttyUSB0`です。お使いのコントローラーの機種番号は`rotctl -l`で調べられます。\n- **別のパソコンから接続する場合**は、rotctldを実行しているパソコンのファイアウォールでポート4533を許可してください。rotctldは、`-T`を付けて起動しない限りすべてのアドレスで待ち受けます。\n- **ポート**は、デーモンを`-t`付きで起動していなければ4533です。\n- **PstRotator**も応答します。トラッカーに**Gpredict**を選択し、Trackingをオンにしてください。\n- 回転できるのはrotctldが設定している範囲までで、その範囲はrotctld自身が報告します。範囲は起動時に`-C min_az=…,max_az=…`で指定します。ここのオフセットは、0度が真北でないコントローラーのためのものです。';
	@override String connectionRouted({required Object port, required Object antenna}) => '${port}: ${antenna}';
	@override String connectionDevices({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${count}台のデバイス',
	);
	@override String gpsFix({required Object grid, required Object satellites}) => '${grid} · ${satellites}';
	@override String get gpsSearching => '衛星を検索中';
	@override String gpsSearchingWith({required Object satellites}) => '検索中 · ${satellites}';
	@override String gpsSatellites({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '衛星${count}個',
	);
	@override String get everywareUser => 'ユーザー';
	@override String get everywareUserDescription => 'サーバーがログインを求める場合のみ入力します。それ以外は空欄のままにしてください。';
	@override String get everywarePassword => 'パスワード';
	@override String get everywareNeedsLogin => 'このサーバーにはユーザーとパスワードが必要です。';
	@override String get everywareLoginRefused => 'サーバーがこのユーザーとパスワードを拒否しました。';
	@override String get everywareServerOffline => '先にEverywareサーバーに接続してください。';
	@override String get everywareRotorUnreachable => 'サーバーがこのローテーターのコントローラーと通信できません。';
	@override String get everywareDeviceGone => 'このデバイスはサーバーからなくなっています。';
	@override String get everywareNoDirectionOpen => 'すべての方向が別の切替器によってロックアウトされています。';
	@override String everywarePositionLocked({required Object position}) => '${position}は別の切替器によってロックアウトされています。';
	@override String get everywareDevicesHeader => 'デバイス';
	@override String get everywareDevicesDescription => 'オンにしたデバイスは、それぞれ独立した機器としてこのリストとすべてのパネルに表示されます。オフにすると削除されます。';
	@override String get everywareDevicesDisconnected => '接続すると、このサーバーのローテーターと切替器が表示されます。';
	@override String get everywareDevicesLastSeen => '未接続: 前回の接続時にサーバーにあったデバイスです。';
	@override String get everywareKindRotor => 'ローテーター';
	@override String get everywareKindSwitch => '切替器';
	@override String get everywareKindMap => '方向切替器';
	@override String get everywareKindBand => 'バンド切替器';
	@override String get everywareKindBank => 'オン/オフスイッチバンク（まだ対応していません）';
	@override String get everywareKindStack => 'スタック、未対応';
	@override String get everywareFollowHeader => '自動切り替え';
	@override String get everywareFollowRadio => '追従先';
	@override String get everywareFollowRadioA => '無線機A';
	@override String get everywareFollowRadioB => '無線機B（SO2R）';
	@override String get everywareFollowBand => '無線機のバンドに追従';
	@override String get everywareFollowBandDescription => 'メインの無線機の周波数が変わるたびに、その周波数に対応するポジションを選択します。ステーションを共有している他の人にも切り替わりが見えます。';
	@override String get everywareFollowBearing => '交信中の局の方向に向ける';
	@override String get everywareFollowBearingDescription => 'コールフィールドの局が変わるたびに、その局に最も近い方向を選択します。ステーションを共有している他の人にも切り替わりが見えます。';
	@override String get everywareTroubleshooting => 'ここでは**GH Everywareサーバー**に接続します。ステーションのGreen Heron製ローテーターや切替器をネットワーク経由で共有するプログラムです。\n\n- **ポート**は、サーバーを別のポートに設定していなければ17220です。ステーションのネットワークの外から接続する場合は、ルーターでそのポートをサーバーのパソコンに転送する必要があります。\n- **ユーザー名とパスワード**は、サーバーでユーザー認証がオンになっている場合だけ必要です。それ以外は両方とも空欄のままにしてください。\n- **サーバーが受け付けるクライアントの数には上限があり**、変更していなければ4台です。満杯のときは、他のクライアントを閉じてから接続し直してください。\n- 接続したら、**デバイス**で使いたいローテーターと切替器にチェックを入れてください。それぞれが独立した機器として、このリストとすべてのパネルに表示されます。\n- **他のオペレーターがステーションを共有していることがあります。** ここでローテーターを回したりアンテナを切り替えたりすると、全員の分が動きます。';
	@override String get pstRotatorTroubleshooting => 'PstRotatorは、そのための設定が済んでいるときだけ応答し、それ以外はまったく何も返しません:\n\n- PstRotatorのSetupメニューで**UDP Controlをオンにしてください**。\n- **ポートを合わせてください**: Communication → UDP Control Port、変更していなければ12000です。PstRotatorは1つ上のポート（12001）で応答するため、このデバイスでそのポートが空いている必要があります。\n- **PstRotatorをコントローラーに接続してください。** 接続されるまで、UDPでは何も応答しません。\n- PstRotatorを実行しているパソコンと、応答を待ち受けるこのデバイスの両方で、**ファイアウォールの通過を許可してください**。\n- **Mac、iPhone、iPadでは**、Ham2K Power Loggerにローカルネットワークへのアクセスが必要です（設定 → プライバシーとセキュリティ → ローカルネットワーク）。';
	@override String rotatorCurrentStateHeader({required Object position}) => '現在の状態: ${position}';
	@override String get rotatorDisconnected => '切断';
	@override String rotatorAzimuthReading({required Object degrees}) => '方位角${degrees}°';
	@override String rotatorAzimuthReadingShort({required Object degrees}) => 'AZ ${degrees}°';
	@override String rotatorElevationReading({required Object degrees}) => '仰角${degrees}°';
	@override String rotatorElevationReadingShort({required Object degrees}) => 'EL ${degrees}°';
	@override String get rotatorNoReading => 'コントローラーからの位置の報告を待っています…';
	@override String get rotatorNotResponding => '応答なし';
	@override String rotatorHeldAtLimit({required Object heading}) => '${heading}に向けて、このローテーターの可動範囲いっぱいまで回転中';
	@override String get rotatorTargetAzimuth => '回転先の方位角';
	@override String get rotatorTargetAzimuthShort => '回転先AZ';
	@override String get rotatorTargetElevation => '回転先の仰角';
	@override String get rotatorTargetElevationShort => '回転先EL';
	@override String get rotatorAzimuthInvalid => '0〜360で入力してください';
	@override String get rotatorElevationInvalid => '0〜180で入力してください';
	@override String get rotatorTurn => '回転';
	@override String get rotatorStop => '停止';
	@override String get amplifierDisconnected => '切断';
	@override String get amplifierOperate => 'オペレート';
	@override String get amplifierStandby => 'スタンバイ';
	@override String amplifierAntenna({required Object port}) => 'ANT ${port}';
	@override String get amplifierLevelLow => '低';
	@override String get amplifierLevelMid => '中';
	@override String get amplifierLevelHigh => '高';
	@override String amplifierOnAir({required Object watts, required Object swr}) => '${watts} W、SWR ${swr}';
	@override String amplifierTemperature({required Object degrees}) => '${degrees}°';
	@override String get amplifierNoBand => 'バンドなし';
	@override String amplifierAlarmLine({required Object alarm}) => 'アラーム: ${alarm}';
	@override String amplifierModelLine({required Object model, required Object reading}) => '${model}: ${reading}';
	@override String get amplifierOff => '電源オフ、または応答なし';
	@override String get amplifierWaiting => 'リニアアンプからの報告を待っています…';
	@override String get amplifierHeldOn => 'このパソコンが電源オンの状態を保持しています。その間は本体の電源スイッチでは切れません。「電源オフ」を使ってください。';
	@override String get amplifierKeyOperate => 'オペレート';
	@override String get amplifierKeyStandby => 'スタンバイ';
	@override String get amplifierKeyTune => 'チューン';
	@override String get amplifierKeyAntenna => 'アンテナ';
	@override String get amplifierKeyInput => '入力';
	@override String get amplifierKeyLevel => '出力レベル';
	@override String get amplifierKeyBandDown => 'バンドダウン';
	@override String get amplifierKeyBandUp => 'バンドアップ';
	@override String get amplifierPowerOn => '電源オン';
	@override String get amplifierPowerOff => '電源オフ';
	@override String get amplifierPowerUnsupported => 'この接続ではリニアアンプの電源を入れられません。電源を入れるには、パソコンでリニアアンプ自身のポートのDTR線を使う必要があります。';
	@override String get amplifierPowerFailed => 'ポートのDTR線を切り替えられませんでした。';
	@override String get amplifierPowerDisconnected => '未接続のため、リニアアンプには何も送信されませんでした。';
	@override late final _Translations$settings$station$amplifierWarnings$ja amplifierWarnings = _Translations$settings$station$amplifierWarnings$ja._(_root);
	@override late final _Translations$settings$station$amplifierAlarms$ja amplifierAlarms = _Translations$settings$station$amplifierAlarms$ja._(_root);
	@override String get configUnreadable => 'この無線機の保存済み設定を読み取れませんでした。設定を開いて再入力するか、削除して追加し直してください。';
	@override String get serialUnavailableHere => 'iPhoneやiPadではシリアルポートを利用できません。この無線機にはBluetoothまたはネットワークで接続してください。';
	@override String get transportUnavailableHere => 'この無線機の接続方法は、このデバイスでは利用できません。';
	@override String get autoConnectHeld => '前回この無線機に接続したときにこのアプリが応答しなくなったため、今回は自動では接続しませんでした。もう一度試すには「接続」を押してください。';
}

// Path: settings.offlineData
class _Translations$settings$offlineData$ja extends Translations$settings$offlineData$en {
	_Translations$settings$offlineData$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'オフラインデータ';
	@override String get noFiles => 'データファイルなし';
	@override String get noFilesDescription => 'アクティビティや検索の拡張機能を有効にすると、ここでオフラインデータをダウンロードできます。';
	@override String get refresh => '更新';
	@override String get refreshing => '更新中…';
	@override String get updateAll => 'すべて更新';
	@override String get updatingAll => 'すべてのデータファイルを更新中…';
	@override String get neverDownloaded => '未ダウンロード';
	@override String get updatedJustNow => 'たった今更新';
	@override String updatedDaysAgo({required Object days}) => '${days}日前に更新';
	@override String updatedDaysHoursAgo({required Object days, required Object hours}) => '${days}日${hours}時間前に更新';
	@override String updatedHoursAgo({required Object hours}) => '${hours}時間前に更新';
	@override String updatedHoursMinutesAgo({required Object hours, required Object minutes}) => '${hours}時間${minutes}分前に更新';
	@override String updatedMinutesAgo({required Object minutes}) => '${minutes}分前に更新';
	@override String lastDownloadRefused({required Object existing, required Object imported}) => '前回のダウンロードは${existing}件中${imported}件のレコードしかなかったため、使用しませんでした。受け入れるには更新してください。';
	@override String get extensionsSection => '拡張機能';
}

// Path: settings.profiles
class _Translations$settings$profiles$ja extends Translations$settings$profiles$en {
	_Translations$settings$profiles$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get notSet => '未設定';
	@override String get personalInfo => '個人情報';
	@override String get personalInfoNote => '提出に関係する場合、生成されるログに含まれることがあります';
	@override String get name => '名前';
	@override String get email => 'メールアドレス';
	@override String get club => 'クラブ';
	@override String get arrlSection => 'ARRLセクション';
	@override String get racSection => 'RACセクション';
	@override String get section => 'セクション';
}

// Path: settings.search
class _Translations$settings$search$ja extends Translations$settings$search$en {
	_Translations$settings$search$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get clear => 'クリア';
	@override String get hint => '設定を検索';
}

// Path: settings.developer
class _Translations$settings$developer$ja extends Translations$settings$developer$en {
	_Translations$settings$developer$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get developerModeDescription => '開発者向けの警告、デバッグログ、ツールを有効にします。';
	@override String get experiments => '実験';
	@override String get showIdleMetrics => 'アイドル指標を表示';
	@override String get showIdleMetricsDescription => '拡張機能エンジンが直近1秒間にどれだけアイドルだったかをステータスバーに表示します。タップすると10秒と60秒の平均が表示されます。';
	@override String idleMetricsReadout({required Object percent}) => 'アイドル${percent}%';
	@override String get idleMetricsAverages => 'アイドル平均:';
	@override String idleMetricsWindow({required Object seconds, required Object percent}) => '${seconds}秒 ${percent}%';
	@override String experimentsEnabled({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${count}件有効',
	);
	@override String get patchTrack => 'コードプッシュのトラック';
	@override String get patchTrackDescription => 'このデバイスがどのOTAコードプッシュのリングに従うかを選びます。冒険的なリングほど修正が早く届きますが、テストは少なくなります。コードプッシュは次回の再起動時に適用されます。';
	@override String get trackStable => '安定版';
	@override String get trackUnstable => '不安定版';
	@override String get trackBleeding => 'ブリーディングエッジ';
	@override String checkingTrack({required Object track}) => '「${track}」のコードプッシュを確認中…';
	@override String get patchDownloaded => 'コードプッシュをダウンロードしました。適用するにはアプリを再起動してください。';
	@override String noNewPatch({required Object track}) => '「${track}」に新しいコードプッシュはありません。';
	@override String get noPatchInstalled => 'コードプッシュはインストールされていません。リリースバイナリを実行中です。';
	@override String runningPatch({required Object patch}) => 'コードプッシュ#${patch}を実行中です。';
	@override String get deepLinks => 'ディープリンク';
	@override String get registerUrlSchemes => 'URLスキームを登録';
	@override String get registerUrlSchemesDescription => 'com.ham2k://のリンクを、このアプリのこのコピーで開けるようにします';
	@override String get registerUrlSchemesDone => 'このコピーでcom.ham2k://のリンクが開くようになりました';
	@override String registerUrlSchemesFailed({required Object error}) => '登録できませんでした: ${error}';
	@override String get diagnostics => '診断';
	@override String get importExport => 'インポート / エクスポート';
	@override String get systemInformation => 'システム情報';
	@override String get appVersion => 'アプリのバージョン';
	@override String get dataFolder => 'データフォルダー';
	@override String get worktree => 'ワークツリー';
	@override String get launchedAt => '起動日時';
	@override String get loading => '（読み込み中…）';
	@override String get panelLoadFailed => 'この設定パネルを読み込めませんでした。';
	@override String get extDevServer => '拡張機能開発サーバー';
	@override String get extensionSettings => '拡張機能の設定';
	@override String get extDevServerDescription => 'ネットワーク上の開発サーバーから拡張機能を読み込み、保存するたびに再読み込みします。';
	@override String get extDevServerAddress => 'サーバーアドレス';
	@override String get extDevServerHint => '192.168.1.20:8787';
	@override String get extDevServerConnect => '接続';
	@override String get extDevServerDisconnect => '切断';
	@override String get extDevServerConnecting => '接続中…';
	@override String extDevServerConnected({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${count}件の拡張機能を提供中: ${keys}',
	);
	@override String get extDevServerDisconnected => '未接続';
	@override String extDevServerLastReload({required Object key, required Object time}) => '最後の再読み込み: ${key}（${time}）';
	@override String extDevServerBuildErrors({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${count}件の拡張機能がビルドに失敗しています',
	);
	@override String extDevServerRefused({required Object reasons}) => 'サーバーから読み込みませんでした: ${reasons}';
	@override String get extDevLink => 'このパソコンの開発ツール';
	@override String extDevLinkListening({required Object port}) => '拡張機能のフォルダーでh2kext-devを実行すると、その拡張機能の読み込みがここに要求されます（ポート${port}）。';
	@override String get extDevLinkStarting => '開発ツールの待ち受けを準備中…';
	@override String extDevLinkUnavailable({required Object ports}) => '開発ツールからこのアプリに接続できません: ポート${ports}がすべて使用中です。';
	@override String extDevLinkPortTaken({required Object port}) => '開発ツールからこのアプリに接続できません: ポート${port}が使用中です。';
	@override String extDevLinkFailed({required Object error}) => '開発ツールからこのアプリに接続できません: ${error}';
	@override String extDevLinkConnection({required Object tool, required Object keys}) => '${tool}: ${keys}';
	@override String extDevLinkTitle({required Object tool}) => '${tool}から拡張機能を実行しますか？';
	@override String extDevLinkBody({required Object tool, required Object dir, required Object keys}) => '${tool}が、${dir}から${keys}を読み込み、保存するたびに再読み込みすることを求めています。';
	@override String get extDevLinkWarning => 'アプリを終了するまで実行され、インストール済みの拡張機能にできることはすべて実行できます。自分で起動した場合にのみ許可してください。';
	@override String get extDevLinkAllow => '許可';
	@override String get extDevLinkDeny => '許可しない';
	@override String get catalog => '拡張機能カタログ';
	@override String get catalogSearchTracks => 'カタログ検索のトラック';
	@override String get catalogSearchStable => '安定版のみ';
	@override String get catalogSearchUnstable => '不安定版以上';
	@override String get catalogSearchBleeding => 'ブリーディングエッジ以上';
}

// Path: settings.about
class _Translations$settings$about$ja extends Translations$settings$about$en {
	_Translations$settings$about$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get notices => 'お知らせとメッセージ';
	@override String get noticesDescription => 'アナウンスとステータスメッセージ';
	@override String get releaseNotes => 'リリースノート';
	@override String get copiedVersion => 'バージョン情報をクリップボードにコピーしました';
	@override String get credits => 'クレジット';
	@override String get creditsDescription => 'このアプリを作っている人たち';
}

// Path: settings.credits
class _Translations$settings$credits$ja extends Translations$settings$credits$en {
	_Translations$settings$credits$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'クレジット';
	@override String createdBy({required Object callsign}) => '作成者: ${callsign}';
	@override String openSource({required Object app}) => '${app}はオープンソースです';
	@override String get checkOutCode => 'GitHubでコードを確認して貢献してください！';
	@override String get teamPoLo => 'チームPoLo';
	@override String get creator => '作成者＆開発リーダー';
	@override String get developer => '開発者';
	@override String get leadSupport => 'リードサポート & ドキュメント';
	@override String get moreContributors => 'その他の貢献者';
	@override String codeContributor({required Object contributions}) => 'コード貢献者: ${contributions}';
	@override String get documentation => 'ドキュメント';
}

// Path: settings.panels
class _Translations$settings$panels$ja extends Translations$settings$panels$en {
	_Translations$settings$panels$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get settings => 'アプリの設定';
	@override String get settingsDescription => 'アプリを自分好みに設定';
	@override String get commonSettings => '共通の設定';
	@override String get syncDescription => 'ログをバックアップし、デバイス間で同期';
	@override String get accountsDescription => 'サービスの認証情報、オフラインデータなど';
	@override String get extensions => '拡張機能とアプリ機能';
	@override String get extensionsDescription => 'アクティビティ、コンテスト、ダッシュボードパネルなどの機能';
	@override String get profilesDescription => 'オペレーターのコールサインとステーションプロファイル';
	@override String get stationProfiles => 'ステーションプロファイル';
	@override String get developerSettings => '開発者設定';
	@override String get developerSettingsDescription => 'デバッグと開発用ツール';
	@override String get about => 'アプリについて';
	@override String get aboutDescription => 'バージョン、クレジット、法的情報';
	@override String get unavailableTitle => '一部の設定を利用できません';
	@override String get unavailableText => '拡張機能ランタイムの起動に失敗したため、拡張機能が提供する設定は表示されません。';
	@override String get station => 'ステーション設定';
	@override String get stationDescription => 'CAT制御とその他のオプション';
	@override String get peers => '他のデバイス';
	@override String get peersDescription => '近くの他のデバイスに接続';
}

// Path: settings.gridPrecisionOpts
class _Translations$settings$gridPrecisionOpts$ja extends Translations$settings$gridPrecisionOpts$en {
	_Translations$settings$gridPrecisionOpts$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get six => '6桁（FN31pr）';
	@override String get eight => '8桁（FN31pr55）';
}

// Path: settings.gridPrecisionDescription
class _Translations$settings$gridPrecisionDescription$ja extends Translations$settings$gridPrecisionDescription$en {
	_Translations$settings$gridPrecisionDescription$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get six => '6桁';
	@override String get eight => '8桁';
}

// Path: settings.systemLists
class _Translations$settings$systemLists$ja extends Translations$settings$systemLists$en {
	_Translations$settings$systemLists$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get currentRadio => '現在の無線機';
	@override String radioForPosition({required Object position}) => 'ポジション${position}の無線機';
	@override String get currentRadioPhrase => '設定されているメインの無線機';
	@override String radioForPositionPhrase({required Object position}) => 'ポジション${position}に選択されている無線機';
}

// Path: themes.modeFixed
class _Translations$themes$modeFixed$ja extends Translations$themes$modeFixed$en {
	_Translations$themes$modeFixed$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get light => 'このテーマは常にライトモードです';
	@override String get dark => 'このテーマは常にダークモードです';
}

// Path: keyboardShortcuts.sets
class _Translations$keyboardShortcuts$sets$ja extends Translations$keyboardShortcuts$sets$en {
	_Translations$keyboardShortcuts$sets$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get label => 'ショートカットセット';
	@override String get title => 'キーボードショートカットセット';
	@override String get manage => 'ショートカットセットを管理…';
	@override String get appDefaults => 'アプリのデフォルト';
	@override String get carriedName => 'マイショートカット';
	@override String get appDefaultsLocked => '「アプリのデフォルト」はアプリ標準のキー割り当てです。変更するには、「ショートカットセットを管理…」で「アプリのデフォルト」を複製して、そのコピーを使ってください。';
	@override String get fileLabel => 'Ham2Kキーボードショートカット';
	@override String get fileStem => 'キーボードショートカット';
}

// Path: keyboardShortcuts.command
class _Translations$keyboardShortcuts$command$ja extends Translations$keyboardShortcuts$command$en {
	_Translations$keyboardShortcuts$command$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get commandDialog => 'コマンドダイアログを開く';
	@override String get toggleTheme => 'ライトとダークを切り替える';
	@override String get toggleLanguage => '英語とスペイン語を切り替える';
	@override String get fontScaleUp => '文字を大きく';
	@override String get fontScaleDown => '文字を小さく';
	@override String get fontScaleReset => '標準の文字サイズ';
	@override String get densityLooser => 'ゆったりしたレイアウト';
	@override String get densityDenser => '詰めたレイアウト';
	@override String get densityAuto => 'レイアウト密度を自動に';
	@override String get find => 'ログ内を検索';
	@override String keyerMessage({required Object n}) => 'メッセージ${n}を送信';
	@override String get keyboardMode => 'キーボードモードのオン/オフ';
	@override String get stopKeying => '送信を停止';
	@override String get toggleStyle => 'RunとS&Pを切り替える';
	@override String get ptt => 'PTT（プッシュトゥトーク）';
	@override String get so2rStereo => 'SO2R: 両方の無線機を聞く、またはフォーカス中の無線機だけを聞く';
	@override String get wipe => '入力中のコンタクトをクリア';
	@override String get nextSuggestion => '次のコール候補';
	@override String get previousSuggestion => '前のコール候補';
	@override String get vfoFineUp => 'VFOを細かいステップで1つ上げる';
	@override String get vfoFineDown => 'VFOを細かいステップで1つ下げる';
	@override String get vfoCoarseUp => 'VFOを粗いステップで1つ上げる';
	@override String get vfoCoarseDown => 'VFOを粗いステップで1つ下げる';
	@override String get spotsNext => '上の周波数にある次のスポット';
	@override String get spotsPrevious => '下の周波数にある次のスポット';
	@override String get spotsNextMult => '上の周波数にある次の新しいマルチ';
	@override String get spotsPreviousMult => '下の周波数にある次の新しいマルチ';
}

// Path: keyboardShortcuts.fixed
class _Translations$keyboardShortcuts$fixed$ja extends Translations$keyboardShortcuts$fixed$en {
	_Translations$keyboardShortcuts$fixed$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get callsign => 'コールサインの入力';
	@override String get escape => '送信を停止、1つ戻る、または閉じる';
	@override String get enter => 'コンタクトを記録';
	@override String get space => '次のフィールド';
	@override String get tab => '次または前のフィールド';
	@override String get arrows => 'フィールド、操作、ログの間を移動';
	@override String get walk => 'ログをページ送り、または先頭や末尾へ移動';
	@override String get undo => '消去や削除を元に戻す';
}

// Path: keyboardShortcuts.editor
class _Translations$keyboardShortcuts$editor$ja extends Translations$keyboardShortcuts$editor$en {
	_Translations$keyboardShortcuts$editor$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get addShortcut => 'ショートカットを追加';
	@override String get listening => 'ショートカットにするキーを押してください…';
	@override String get listeningHint => 'Escで中止';
	@override String get addMidi => 'MIDIコントロールを追加';
	@override String get listeningMidi => 'MIDIコントローラーのボタンを押してください…';
	@override String get midiNoController => 'MIDIコントローラーが接続されていません。ステーション設定で追加してください。';
	@override String midiMappedInController({required Object controller}) => 'そのコントロールは${controller}自体の設定で割り当てられており、ショートカットよりそちらが優先されます。';
	@override String get midiAlready => 'そのコントロールはすでにここにあります。';
	@override String midiMoves({required Object command}) => '現在は${command}に割り当てられています。保存するとここに移動します。';
	@override String midiCap({required Object control}) => 'MIDI ${control}';
	@override String get add => '追加';
	@override String refusedFixed({required Object keys}) => '${keys}はロギングフィールドまたはダイアログ用のキーのため、変更できません。';
	@override String refusedCallsign({required Object keys}) => '${keys}はコールサインの入力に使われます。Cmd、Ctrl、Altのいずれかと一緒に押してください。';
	@override String reserved({required Object keys}) => '${keys}は、アプリに届く前にシステムに取られる可能性があります。';
	@override String callField({required Object keys}) => '${keys}は、時間コマンドやバンドタグのためにコールフィールドでも入力されます。割り当てると、そこではショートカットが優先されます。';
	@override String already({required Object keys}) => '${keys}はすでにこのコマンドのキーの1つです。';
	@override String takeIt({required Object keys, required Object command}) => '${keys}を「${command}」から移す';
	@override String get resetDefault => 'デフォルトに戻す';
	@override String get remove => '削除';
	@override String get commandLabel => 'コマンド';
	@override String get commandHint => '有効なコマンド、または「;」で区切った複数のコマンドを入力';
	@override String get removeCommand => 'コマンドを削除';
	@override String commandUnknown({required Object text}) => '「${text}」というコマンドはありません';
	@override String get noShortcuts => 'まだキーがありません';
}

// Path: keyboardShortcuts.file
class _Translations$keyboardShortcuts$file$ja extends Translations$keyboardShortcuts$file$en {
	_Translations$keyboardShortcuts$file$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get importTitle => 'ショートカットをインポート';
	@override String writtenOn({required Object platform}) => '${platform}で書き出されました。';
	@override String get writtenOnUnknown => 'このファイルには、どのキーボードで書き出されたかの記載がありません。';
	@override String get translate => 'これらのキーは、このキーボードではそれぞれどのキーにしますか？';
	@override String get leaveOut => 'それらのショートカットを除外';
	@override String unknown({required Object commands}) => 'このバージョンにはないコマンドのため除外: ${commands}';
	@override String unreadableChords({required Object chords}) => 'ショートカットではないため除外: ${chords}';
	@override String refusedChords({required Object chords}) => 'アプリ自体が使うキーのため除外: ${chords}';
	@override String conflicts({required Object keys}) => 'インポート後、複数のコマンドに割り当てられます: ${keys}';
	@override String get importAction => 'インポート';
}

// Path: keyboardShortcuts.modifier
class _Translations$keyboardShortcuts$modifier$ja extends Translations$keyboardShortcuts$modifier$en {
	_Translations$keyboardShortcuts$modifier$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get cmd => '⌘ Command';
	@override String get ctrl => 'Ctrl';
	@override String get meta => 'Windows / Super';
}

// Path: keyboardShortcuts.platform
class _Translations$keyboardShortcuts$platform$ja extends Translations$keyboardShortcuts$platform$en {
	_Translations$keyboardShortcuts$platform$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get macos => 'macOS';
	@override String get ios => 'iPadOS';
	@override String get windows => 'Windows';
	@override String get linux => 'Linux';
	@override String get android => 'Android';
}

// Path: sharedOperations.proposed
class _Translations$sharedOperations$proposed$ja extends Translations$sharedOperations$proposed$en {
	_Translations$sharedOperations$proposed$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String kept({required Object title}) => '自分のデバイスが不在の間、メンバーが${title}を保持していました';
	@override String get keptAny => '自分のデバイスが不在の間、メンバーが共有オペレーションの1つを保持していました';
	@override String get review => '確認';
	@override String get title => 'メンバーが保持していた内容';
	@override String get body => '自分のデバイスが不在の間、メンバーのデバイスがこの共有オペレーションを保持していました。承認すると、保持されていた内容がすべてログに追加されます。';
	@override String station({required Object call}) => 'ステーション: ${call}';
	@override String qsos({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${count}件のコンタクト',
	);
	@override String members({required Object calls}) => '保持していたメンバー: ${calls}';
	@override String get accept => '承認';
	@override String get unreadable => 'メンバーが保持していた内容を読み取れませんでした。後でもう一度お試しください';
	@override String get gone => 'このオペレーションで保留中のものはもうありません';
	@override String get notTaken => 'このオペレーションをログに追加できませんでした';
	@override String get noRecord => 'メンバーが保持していたのはコンタクトだけで、オペレーション自体はありませんでした。メンバーの同期後にもう一度お試しください';
}

// Path: sharedOperations.ended
class _Translations$sharedOperations$ended$ja extends Translations$sharedOperations$ended$en {
	_Translations$sharedOperations$ended$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String offer({required Object title}) => '${title}は終了しました。コピーをログに残しますか？';
	@override String get offerAny => '共有オペレーションが終了しました。コピーをログに残しますか？';
	@override String get keep => 'コピーを残す';
	@override String get noThanks => 'いいえ、結構です';
	@override String notKept({required Object title}) => '${title}のコピーを残せませんでした。もう一度試しますか？';
	@override String get untitled => '共有オペレーション';
	@override String purgedEnded({required Object title}) => '共有が終了したため、${title}をこのデバイスから削除しました';
	@override String purgedRemoved({required Object title}) => 'メンバーから削除されたため、${title}をこのデバイスから削除しました';
	@override String purgedLeft({required Object title}) => '退出したため、${title}をこのデバイスから削除しました';
}

// Path: sharedOperations.refused
class _Translations$sharedOperations$refused$ja extends Translations$sharedOperations$refused$en {
	_Translations$sharedOperations$refused$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '変更は保存されていません';
	@override String get sharingEnded => 'この共有オペレーションは終了しました。閲覧はできますが、変更はできません';
	@override String get notAdmitted => 'このデバイスは現在この共有オペレーションに参加していないため、変更できません';
	@override String get noMaker => 'この共有オペレーションに記録するには、同期をオンにしてアカウントに接続する必要があります';
	@override String get viewOnly => 'この共有オペレーションは閲覧できますが、記録はできません';
	@override String get notOwnContact => 'この共有オペレーションでは、このデバイスで記録したコンタクトだけを変更できます';
	@override String get needsManage => 'それを変更できるのは、この共有オペレーションの所有者または管理者だけです';
	@override String get needsOwner => 'それを変更できるのは、この共有オペレーションの所有者だけです';
}

// Path: wrapped.footer
class _Translations$wrapped$footer$ja extends Translations$wrapped$footer$en {
	_Translations$wrapped$footer$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String whose({required Object call}) => '${call}の';
}

// Path: wrapped.intro
class _Translations$wrapped$intro$ja extends Translations$wrapped$intro$en {
	_Translations$wrapped$intro$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'あなたの';
	@override String get onTheAir => 'オンエアの1年';
	@override String counting({required Object percent}) => 'チューニング中… ${percent}%';
	@override String get error => 'ログを読み取れませんでした';
	@override String notEnough({required Object year, required Object count}) => 'Wrappedには${year}年のQSOが${count}件必要です';
	@override String get swipe => '上にスワイプして、この1年を振り返りましょう！';
	@override String get swipeDesktop => '下にスクロールして、この1年を振り返りましょう！';
}

// Path: wrapped.totals
class _Translations$wrapped$totals$ja extends Translations$wrapped$totals$en {
	_Translations$wrapped$totals$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get kicker => '今年記録したのは';
	@override String get qsos => 'QSO';
	@override String operations({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${fmtCount}件のオペレーションで',
	);
	@override String days({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${fmtCount}日にわたって',
	);
	@override String hours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'オンエア時間は${fmtCount}時間',
	);
	@override String minutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'オンエア時間は${fmtCount}分',
	);
	@override String everyMinutes({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${fmtCount}分',
	);
	@override String everyHours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${fmtCount}時間',
	);
	@override String every({required Object every}) => '${every}ごとに1 QSOのペースを、';
	@override String get allYear => '1年間ずっと。';
}

// Path: wrapped.bandsModes
class _Translations$wrapped$bandsModes$ja extends Translations$wrapped$bandsModes$en {
	_Translations$wrapped$bandsModes$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get kicker => '今年のホームグラウンドは';
	@override String busiest({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${freq} · ${fmtCount} QSO',
	);
	@override String cwLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'CWで${fmtCount} QSOのあなたは',
	);
	@override String phoneLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '電話で${fmtCount} QSOのあなたは',
	);
	@override String dataLine({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'デジタルで${fmtCount} QSOのあなたは',
	);
	@override String get cwPersona => 'CWの達人';
	@override String get phonePersona => '電波に乗る声の主';
	@override String get dataPersona => 'デジタルの使い手';
}

// Path: wrapped.activations
class _Translations$wrapped$activations$ja extends Translations$wrapped$activations$en {
	_Translations$wrapped$activations$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get kicker => '出かけてアクティベートしたのは';
	@override String countLine({required num count, required Object program, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '成立した${program}アクティベーション${fmtCount}回で',
	);
	@override String get favorite => 'お気に入りの場所';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'アクティベーション${fmtCount}回',
	);
}

// Path: wrapped.hunting
class _Translations$wrapped$hunting$ja extends Translations$wrapped$hunting$en {
	_Translations$wrapped$hunting$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get kicker => '立場を変えて、ハンティングしたのは';
	@override String countLine({required num count, required Object program, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${program}の${fmtCount} QSOで',
	);
	@override String get favorite => '何度も追いかけた場所';
	@override String favoriteCount({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${fmtCount} QSO',
	);
}

// Path: wrapped.programs
class _Translations$wrapped$programs$ja extends Translations$wrapped$programs$en {
	_Translations$wrapped$programs$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String pota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '公園',
	);
	@override String sota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '山頂',
	);
	@override String wwff({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '自然保護区',
	);
	@override String gma({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '山頂',
	);
	@override String wwbota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '防空壕',
	);
	@override String blha({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '灯台',
	);
	@override String ela({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '灯台',
	);
	@override String bca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '城',
	);
	@override String eca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '城',
	);
	@override String wca({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '城',
	);
	@override String llota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '湖',
	);
	@override String siota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'サイロ',
	);
	@override String tota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '塔',
	);
	@override String mota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'ミル',
	);
	@override String zlota({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '場所',
	);
	@override String pga({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'グミナ',
	);
	@override String generic({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '参照コード',
	);
}

// Path: wrapped.people
class _Translations$wrapped$people$ja extends Translations$wrapped$people$en {
	_Translations$wrapped$people$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get kicker => '交信したのは';
	@override String stations({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '異なるステーション',
	);
	@override String once({required Object fmtCount}) => 'そのうち${fmtCount}局は1回だけ';
	@override String get bestie => 'オンエアの大親友';
	@override String together({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '一緒に${fmtCount} QSO',
	);
	@override String get regulars => 'こちらも常連さん';
	@override String qsos({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${fmtCount} QSO',
	);
}

// Path: wrapped.dxcc
class _Translations$wrapped$dxcc$ja extends Translations$wrapped$dxcc$en {
	_Translations$wrapped$dxcc$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get kicker => '電波が届いたのは';
	@override String entities({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'DXCCエンティティ',
	);
	@override String continents({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${fmtCount}大陸で',
	);
	@override String newToLog({required Object fmtCount}) => '${fmtCount}エンティティがログに初登場';
	@override String andMore({required Object fmtCount}) => 'さらに${fmtCount}件';
	@override String get mostWorked => '最多交信';
}

// Path: wrapped.map
class _Translations$wrapped$map$ja extends Translations$wrapped$map$en {
	_Translations$wrapped$map$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get kicker => 'QSOが届いた場所';
	@override String gridSquares({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'グリッドスクエア',
	);
	@override String fields({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'メイデンヘッドの${fmtCount}フィールドにわたって',
	);
	@override String ours({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '運用した場所は${fmtCount}グリッドスクエア',
	);
}

// Path: wrapped.distance
class _Translations$wrapped$distance$ja extends Translations$wrapped$distance$en {
	_Translations$wrapped$distance$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get kicker => '電波が旅した距離は';
	@override String get km => 'キロメートル';
	@override String get miles => 'マイル';
	@override String moon({required Object fmtCount}) => '月まで${fmtCount}回行ける距離';
	@override String laps({required Object fmtCount}) => '地球${fmtCount}周分の距離';
	@override String partLap({required Object percent}) => '地球1周の${percent}%にあたる距離';
	@override String get longest => '最長距離のQSOは';
}

// Path: wrapped.time
class _Translations$wrapped$time$ja extends Translations$wrapped$time$en {
	_Translations$wrapped$time$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get kicker => '運用時間帯から見たあなたは';
	@override String get nightOwl => '夜ふかしフクロウ';
	@override String get nightOwlLine => 'バンドは日が暮れてからが本番';
	@override String get earlyBird => '夜明けのパトロール隊';
	@override String get earlyBirdLine => '朝食前からオンエア';
	@override String get lunchBreak => '昼休みオペレーター';
	@override String get lunchBreakLine => '片手にサンドイッチ、もう片手にマイク';
	@override String get weekendWarrior => '週末の戦士';
	@override String get weekendWarriorLine => '土曜と日曜は無線の日';
	@override String get anytime => 'いつでもオペレーター';
	@override String get anytimeLine => 'どの時間も無線日和';
	@override String bestHour({required num count, required Object date, required Object time, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '最高の1時間: ${date} ${time}に${fmtCount} QSO',
	);
	@override String busiestDay({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '最も忙しかった日: ${date}に${fmtCount} QSO',
	);
}

// Path: wrapped.endings
class _Translations$wrapped$endings$ja extends Translations$wrapped$endings$en {
	_Translations$wrapped$endings$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get kicker => '交信したコールの末尾は';
	@override String get kickerAll => 'あらゆる文字で終わるコールと交信、';
	@override String get aToZ => 'AからZまで';
	@override String ofLetters({required Object total}) => '文字（全${total}文字中）';
	@override String get all => 'ひとつ残らず。';
	@override String missing({required Object letters}) => 'まだない文字: ${letters}';
	@override String missingCount({required Object fmtCount}) => '見つけていない文字はあと${fmtCount}文字';
	@override String get nextYear => '来年チェイスする楽しみ';
}

// Path: wrapped.support
class _Translations$wrapped$support$ja extends Translations$wrapped$support$en {
	_Translations$wrapped$support$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get weWantTo => '心から';
	@override String get thankYou => 'ありがとうございます';
	@override String get trusting => 'これだけのQSOをHam2Kに任せてくださって！';
	@override String isSupporter({required Object year}) => 'そして、${year}年のサポーターでいてくださりありがとうございます！';
	@override String get moreHelp => 'それでも、このプロジェクトを続けていくには、さらなるご支援がいつでも助けになります。';
	@override String get isSubscriber => 'そして、サブスクリプションにご加入いただきありがとうございます！';
	@override String badgeToo({required Object year}) => '${year}年のバッジも欲しくありませんか？';
	@override String lastChance({required Object year}) => '${year}年のバッジを手に入れる最後のチャンスです';
	@override String get openSource => 'このアプリは無料のオープンソースです。';
	@override String get relyOnYou => 'このプロジェクトは、皆さんのようなユーザーのご支援に支えられて続いています！';
	@override String get sharingHelps => '今日はやめておきますか？Wrappedを共有していただくだけでも助けになります。';
	@override String become({required Object year}) => '${year}年のサポーターになる';
	@override String get contributeMore => 'さらに支援する';
}

// Path: wrapped.notice
class _Translations$wrapped$notice$ja extends Translations$wrapped$notice$en {
	_Translations$wrapped$notice$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '振り返りの時間です';
	@override String text({required Object year}) => '${year}年のあなたの記録';
	@override String get go => '始めましょう！';
}

// Path: wrapped.settingsRow
class _Translations$wrapped$settingsRow$ja extends Translations$wrapped$settingsRow$en {
	_Translations$wrapped$settingsRow$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String title({required Object year}) => '${year} Wrapped';
	@override String get description => 'アマチュア無線で過ごした1年！';
}

// Path: home.logs.unreadable
class _Translations$home$logs$unreadable$ja extends Translations$home$logs$unreadable$en {
	_Translations$home$logs$unreadable$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String banner({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'このログの${n}件のQSOを読み取れませんでした',
	);
	@override String exportRefused({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'このログの${n}件のQSOを読み取れなかったため、エクスポートするとそれらが抜け落ちます',
	);
	@override String get details => '詳細…';
	@override String get title => '読み取れなかったQSO';
	@override String get intro => 'これらのQSOはこのデバイスに保存されていますが、データが破損しているため、ログには含まれていません。詳細をコピーして、サポートへの問い合わせに添えて送ってください。';
	@override String notJson({required Object detail}) => '有効なJSONではありません: ${detail}';
	@override String notAnObject({required Object detail}) => 'QSOレコードではありません: データはJSONの${detail}です';
	@override String operation({required Object title}) => 'オペレーション: ${title}';
	@override String get unknownOperation => 'このデバイスにオペレーションが見つかりません';
	@override String get operationLookupFailed => 'オペレーションを検索できませんでした';
	@override String storedData({required Object count}) => '保存されているデータ（${count}文字）';
	@override String get copied => '詳細をクリップボードにコピーしました';
	@override String get notCopied => '詳細をコピーできませんでした';
}

// Path: home.logs.sheet
class _Translations$home$logs$sheet$ja extends Translations$home$logs$sheet$en {
	_Translations$home$logs$sheet$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get callsigns => 'ステーションコールサイン';
	@override String get groupBy => 'グループ化';
	@override String get period => '期間';
}

// Path: home.logs.groupBy
class _Translations$home$logs$groupBy$ja extends Translations$home$logs$groupBy$en {
	_Translations$home$logs$groupBy$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get none => 'グループ化なし';
	@override String get date => '日付';
	@override String get dx => 'DX';
	@override String get unknownContinent => '不明な大陸';
	@override String get unknownEntity => '不明なエンティティ';
	@override String get unknownDate => '日付なし';
}

// Path: home.logs.period
class _Translations$home$logs$period$ja extends Translations$home$logs$period$en {
	_Translations$home$logs$period$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get thisMonth => '今月';
	@override String get last3Months => '過去3ヶ月';
	@override String get thisYear => '今年';
	@override String get lastYear => '昨年';
	@override String get allTime => '全期間';
	@override String get custom => 'カスタム範囲';
}

// Path: home.logs.periodTitle
class _Translations$home$logs$periodTitle$ja extends Translations$home$logs$periodTitle$en {
	_Translations$home$logs$periodTitle$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String inSpan({required Object span}) => '（${span}）';
	@override String get custom => 'カスタム範囲';
}

// Path: home.logs.columns
class _Translations$home$logs$columns$ja extends Translations$home$logs$columns$en {
	_Translations$home$logs$columns$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get date => '日付';
	@override String get time => '時間';
	@override String get freq => '周波数';
	@override String get mode => 'モード';
	@override String get call => 'コール';
	@override String get name => '名前';
	@override String get station => 'ステーション';
	@override String get band => 'バンド';
	@override String get sent => '送信';
	@override String get rcvd => '受信';
	@override String get grid => 'グリッド';
	@override String get state => '州';
	@override String get country => '国';
	@override String get refs => '参照コード';
	@override String get qsl => 'QSL';
}

// Path: home.logs.imports
class _Translations$home$logs$imports$ja extends Translations$home$logs$imports$en {
	_Translations$home$logs$imports$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'インポート';
	@override String get adif => 'ADIFをインポート…';
	@override String get adifDescription => 'ADIFファイル内のコンタクトをログに追加します';
	@override String get pullSection => 'サービスから取得';
	@override String pullFrom({required Object service, required Object destination}) => '${service} · ${destination}';
	@override String lastPulled({required Object date}) => '最終取得: ${date}';
	@override String get neverPulled => '未取得: 初回の取得ですべてを取り込みます';
	@override String get pullEverything => 'すべて取得';
	@override String pulling({required Object service}) => '${service}から取得中…';
	@override String pullFailed({required Object service, required Object error}) => '${service}から取得できませんでした: ${error}';
	@override String get pullsUnavailable => '現在サービスを利用できません';
}

// Path: home.logs.qsl
class _Translations$home$logs$qsl$ja extends Translations$home$logs$qsl$en {
	_Translations$home$logs$qsl$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get lotw => 'LoTW';
	@override String get card => 'QSLカード';
	@override String get qrz => 'QRZ.com';
	@override String get eqsl => 'eQSL';
	@override String get clublog => 'Club Log';
}

// Path: home.logs.panels
class _Translations$home$logs$panels$ja extends Translations$home$logs$panels$en {
	_Translations$home$logs$panels$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get qsos => 'QSOログ';
	@override String get qsosDescription => '選択したコールサインのQSOを、すべてのオペレーションにわたって表示します。';
	@override String get info => 'Info';
	@override String get infoDescription => 'QSOの合計数、または選択したQSOのコールサイン検索結果を表示します。';
	@override String get map => '地図';
	@override String get mapDescription => '選択したQSOの場所を表示します。';
}

// Path: home.logs.import
class _Translations$home$logs$import$ja extends Translations$home$logs$import$en {
	_Translations$home$logs$import$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String fileCallsigns({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'コールサイン: ${calls}',
	);
	@override String get noStationCall => 'ステーションコールサインなし';
	@override String date({required Object date}) => '日付: ${date}';
	@override String dateRange({required Object range}) => '日付範囲: ${range}';
	@override String get skippedOne => '1件のレコードを読み取れませんでした';
	@override String skippedOther({required Object count}) => '${count}件のレコードを読み取れませんでした';
	@override String get readingTitle => 'ADIFファイルを読み込み中…';
	@override String get parsingTitle => 'レコードを解析中…';
	@override String get comparingTitle => '以前のインポートと比較中…';
	@override String get checkingTitle => '重複を確認中…';
	@override String get importingTitle => 'QSOをインポート中…';
	@override String readingDetail({required Object kb}) => '${kb} Kb';
	@override String checkingDetail({required Object total, required Object done}) => '${total}件中${done}件を確認済み';
	@override String parsingDetail({required Object total, required Object done}) => '${total} Kb中${done} Kb';
	@override String comparingDetail({required Object total, required Object done}) => '${total}件中${done}件を比較済み';
	@override String importingDetail({required Object total, required Object imported}) => '${total}件中${imported}件をインポート済み';
}

// Path: home.logs.review
class _Translations$home$logs$review$ja extends Translations$home$logs$review$en {
	_Translations$home$logs$review$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get sheet => 'レビューセット';
	@override String get title => 'レビュー';
	@override String get column => '問題';
	@override String count({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'レビュー対象のQSO: ${n}件',
	);
	@override String get pin => '後のために残す';
	@override String get unpin => '残すのをやめる';
	@override String get dismissAll => 'すべて無視';
	@override String get close => 'ログに戻る';
	@override String get dismiss => '無視';
	@override String get restore => '元に戻す';
	@override String get edited => 'その後編集済み';
	@override String get empty => 'ここにはレビューするものが残っていません';
	@override String get gone => 'そのレビューセットはもうありません';
}

// Path: operation.layout.layouts
class _Translations$operation$layout$layouts$ja extends Translations$operation$layout$layouts$en {
	_Translations$operation$layout$layouts$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get defaultName => 'デフォルト';
	@override String untitledName({required Object number}) => 'レイアウト${number}';
	@override String switcherLabel({required Object name}) => 'レイアウト: ${name}';
	@override String get menuNew => '新規…';
	@override String get menuExport => 'エクスポート…';
	@override String get menuImport => 'インポート…';
	@override String get menuTitle => 'レイアウト';
	@override String get newTitle => '新しいレイアウト';
	@override String get editTitle => 'レイアウトを編集';
	@override String get edit => '編集';
	@override String get duplicateCurrent => '現在のレイアウトを複製';
	@override String get startFromDefault => 'デフォルトのレイアウトから始める';
	@override String get nameLabel => '名前';
	@override String get descriptionLabel => '説明';
	@override String get create => '作成';
	@override String leaveEditTitle({required Object name}) => '「${name}」の変更を保存しますか？';
	@override String get leaveEditBody => 'このレイアウトには保存されていない変更があります。';
	@override String get discard => '破棄';
	@override String get deleteTitle => 'このレイアウトを削除しますか？';
	@override String deleteBody({required Object name}) => 'レイアウト「${name}」を削除してもよろしいですか？';
	@override String get exportTitle => 'レイアウトをエクスポート';
	@override String get exportPick => 'エクスポートするパネル';
	@override String get tabSet => 'タブセット';
	@override String get exportAction => 'エクスポート';
	@override String exported({required Object location}) => 'レイアウトを${location}に保存しました';
	@override String exportFailed({required Object error}) => 'レイアウトをエクスポートできませんでした: ${error}';
	@override String get importTitle => 'レイアウトをインポート';
	@override String importFromOtherView({required Object view}) => '${view}ビュー用に作られたレイアウトです。そのビューにしかないパネルは除外されます。';
	@override String get viewHome => 'ホーム';
	@override String get viewOperation => 'オペレーション';
	@override String get viewLogs => 'ログ';
	@override String get viewChase => 'チェイス';
	@override String get importAsNew => '新しいレイアウトとして';
	@override String get importReplace => 'このレイアウトと置き換え';
	@override String get importAdd => 'このレイアウトに追加';
	@override String get importAddHint => 'パネルは右側の新しい列に追加されます。';
	@override String get importPick => 'インポートするパネル';
	@override String get importReplaceSettings => 'ここで設定済みのパネルの設定を置き換える';
	@override String get importAction => 'インポート';
	@override String importUnreadable({required Object filename, required Object problem}) => '${filename}はこのアプリで読み込めるレイアウトではありません: ${problem}';
	@override String problemNotYaml({required Object line}) => 'テキストが有効なYAMLではありません（${line}行目）';
	@override String get problemNotLayoutFile => 'Ham2Kのレイアウトファイルではありません';
	@override String get problemNewerVersion => 'より新しいバージョンのアプリで作成されています';
	@override String get problemNoArrangement => '配置が含まれていません';
	@override String get problemMalformed => '一部がレイアウト形式に従っていません';
	@override String get problemTooLarge => '大きすぎます';
	@override String importPickerFailed({required Object error}) => 'ファイルを開けませんでした: ${error}';
	@override String importFailed({required Object error}) => 'レイアウトをインポートできませんでした: ${error}';
	@override String duplicateFailed({required Object error}) => 'レイアウトをコピーできませんでした: ${error}';
	@override String get importNothing => 'パネルが選択されていないため、何もインポートされませんでした。';
	@override String importSkipped({required Object panels}) => '除外: ${panels}';
	@override String importKeptPinned({required Object panels}) => '${panels}は残しました。小画面用の配置に欠かせないためです。';
	@override String get notOffered => 'このビューでは利用できません';
	@override String get alreadyPlaced => 'すでにこのレイアウトにあります';
	@override String needsExtension({required Object name}) => '${name}が必要です';
	@override String get listRecoveredTitle => 'レイアウト名を読み込めませんでした';
	@override String get listRecoveredBody => 'このビューのレイアウト一覧を読み込めませんでした。レイアウト自体はすべて残っており、名前の代わりに番号が付いています。';
}

// Path: operation.layout.panels
class _Translations$operation$layout$panels$ja extends Translations$operation$layout$panels$en {
	_Translations$operation$layout$panels$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get loggingDescription => 'ログと入力フィールド';
	@override String get infoDescription => '交信中の相手局についてわかっている情報';
	@override String get infoTheme => 'テーマ';
	@override String get infoThemeApp => '自動';
	@override String get infoThemeGray => 'グレー';
	@override String get infoThemeMuted => '控えめ';
	@override String get infoThemeContrast => 'コントラスト';
	@override String get infoThemeTeal => 'ティール';
	@override String get infoChecklistStyle => 'チェックリストのスタイル';
	@override String get infoHighlightPending => '未交信を強調';
	@override String get infoHighlightWorked => '交信済みを強調';
	@override String get spotsDescription => 'DXクラスターとアクティビティプログラムからのスポット';
	@override String get mapDescription => 'コンタクトの位置';
	@override String get summariesDescription => 'オペレーションの統計とスコアを、選んだセクションと順序で表示';
	@override String get summariesSections => 'セクションと順序';
	@override String get summariesDays => '日ごと';
	@override String get summariesReset => 'リストをリセット';
	@override String get summariesAllHidden => 'すべてのセクションが非表示です。このパネルの設定で表示するものを選択してください。';
	@override String get clockDescription => '任意のタイムゾーンの時計';
	@override String get clockFace => '文字盤';
	@override String get clockFaceLcd => 'LCD';
	@override String get clockFaceAnalog => 'アナログ';
	@override String get clockZone => 'タイムゾーン';
	@override String get clockZoneUtc => 'UTC';
	@override String get clockZoneDevice => 'このデバイス';
	@override String get clockShowSeconds => '秒を表示';
	@override String get weatherDescription => '運用場所の現在の天気と今後8時間の予報';
	@override String get weatherUseOperationLocation => 'オペレーションの場所を使用';
	@override String get weatherLocation => '場所';
	@override String get weatherLocationDescription => 'グリッドスクエア（FN31pr）または緯度,経度。「オペレーションの場所を使用」がオンの間は無視されます。';
	@override String get weatherNoLocation => '場所が設定されていません。このパネルの設定で場所を指定するか、場所が設定されたオペレーション内に配置してください。';
	@override String weatherBadLocation({required Object location}) => '場所「${location}」を読み取れませんでした。FN31prのようなグリッドスクエアか、42.36,-71.06のような形式で入力してください。';
	@override String get weatherUnreachable => 'Open-Meteoに接続できませんでした。ネットワークに接続されていない可能性があります。まもなく再試行します。';
	@override String get weatherUnreadable => 'Open-Meteoは応答しましたが、読み取れる内容ではありませんでした。まもなく再試行します。';
	@override String weatherGusts({required Object speed}) => '突風 ${speed}';
	@override String get panelAgeNow => 'たった今';
	@override String panelAgeMinutes({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${count}分前',
	);
	@override String panelAgeHours({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${count}時間前',
	);
	@override late final _Translations$operation$layout$panels$weatherConditions$ja weatherConditions = _Translations$operation$layout$panels$weatherConditions$ja._(_root);
	@override String get websiteDescription => '任意のWebページをペインに表示';
	@override String get websiteUrl => 'アドレス';
	@override String get websiteRefresh => '更新';
	@override String get websiteRefreshNever => 'しない';
	@override String get websiteRefresh1 => '1分ごと';
	@override String get websiteRefresh5 => '5分ごと';
	@override String get websiteRefresh15 => '15分ごと';
	@override String get websiteTitle => 'パネル名';
	@override String get websiteRefreshNow => '更新する';
	@override String get websiteNoUrl => 'アドレスがまだありません。このパネルの設定を開いてページを選択してください。';
	@override String get websiteBadUrl => 'Webアドレスではないようです。https:// で始まる必要があります';
	@override String get websiteNotHttps => 'ここに表示できるのはhttps:// のアドレスのみです。';
	@override String get websiteUnsupported => 'このシステムではパネルにWebページを表示できません。';
	@override String get websiteOpenExternally => 'ブラウザーで開く';
	@override String websiteLoadFailed({required Object reason}) => 'ページを読み込めませんでした: ${reason}';
	@override String websiteBack({required Object site}) => '${site}に戻る';
	@override String get remoteScreenDescription => '他のデバイスが共有している画面、アプリ、ウィンドウ。';
	@override String get remoteScreenTarget => '画面';
	@override String get remoteScreenChoose => '画面を選択…';
	@override String get remoteScreenPickerTitle => '共有画面';
	@override String get remoteScreenPickerEmpty => '画面を共有しているデバイスはありません。表示したいデバイスで、設定 → 他のデバイスの「画面とウィンドウを共有」をオンにしてください。';
	@override String get remoteScreenUnset => '画面が選択されていません。このパネルの設定を開き、他のデバイスが共有している画面を選択してください。';
	@override String get remoteScreenConnecting => '接続中…';
	@override String get remoteScreenPeerAway => 'そのデバイスは現在接続されていません。';
	@override String get remoteScreenNotOffered => 'そのデバイスはこの画面の共有を停止しました。';
	@override String get remoteScreenNoListener => 'そのデバイスは接続を受け付けられません。ファイアウォールを確認してください。';
	@override String get remoteScreenNoLan => '画面はローカルネットワーク経由でのみ共有され、Bluetoothでは共有されません。';
	@override String get remoteScreenRefused => 'そのデバイスはこの画面の共有を拒否しました。';
	@override String get remoteScreenAdjust => '表示を調整';
	@override String get remoteScreenDetail => '画質';
	@override String get remoteScreenDetailStandard => '標準';
	@override String get remoteScreenDetailHigh => '高';
	@override String get remoteScreenDetailMaximum => '最大';
	@override String get remoteScreenAdjustDone => 'OK';
	@override String get remoteScreenZoomIn => '拡大';
	@override String get remoteScreenZoomOut => '縮小';
	@override String get remoteScreenStopped => 'その画面またはウィンドウはもう表示されていません。';
	@override String get remoteScreenCaptureFailed => 'そのデバイスはその画面をキャプチャできませんでした。画面収録の権限が必要な可能性があります。';
	@override String get remoteScreenNoAnswer => 'そのデバイスは応答しませんでした。画面共有がオンになっていない可能性があります。';
	@override String get remoteScreenNoMedia => '映像用の接続を開けませんでした。このデバイスのファイアウォールを確認してください。';
	@override String get remoteScreenWrongAddress => 'そのデバイスは、別のネットワークアドレスから届いたため、映像用の接続を拒否しました。このデバイスが複数のネットワークに接続している場合は、1つだけを使用してください。';
	@override String get solarDescription => '太陽活動と地磁気の状況、バンドごとの伝搬';
	@override String get solarUnreachable => 'hamqsl.comに接続できませんでした。ネットワークに接続されていない可能性があります。まもなく再試行します。';
	@override String get solarUnreadable => 'hamqsl.comは応答しましたが、使用できるデータではありませんでした。まもなく再試行します。';
	@override String get solarAIndex => 'A';
	@override String get solarKIndex => 'Kp';
	@override String get solarBandDay => '昼';
	@override String get solarBandNight => '夜';
	@override String get solarBandGood => '良好';
	@override String get solarBandFair => '普通';
	@override String get solarBandPoor => '不良';
	@override String solarSources({required Object primary, required Object secondary}) => '出典: ${primary}、${secondary}';
	@override String get remoteScreenDegraded => '接続が不安定です。フレームをスキップしています。';
	@override String get remoteScreenStalled => 'フレームが届かなくなりました。この接続は遅すぎる可能性があります。';
	@override String get radioDescription => 'CAT制御による無線機のフロントパネル（周波数、モード、出力）';
	@override String get radioStyle => 'スタイル';
	@override String get radioStyleLcd => 'LCD';
	@override String get radioStyleModern => 'モダン';
	@override String get radioRadio => '無線機';
	@override String radioAutoNamed({required Object name}) => 'VFO A — ${name}';
	@override String get radioAutoNone => 'VFO A — 無線機が指定されていません';
	@override String get radioNoRadio => '表示する無線機がありません。このパネルの設定で選択するか、ステーション設定で追加してください。';
	@override String get radioNotConfigured => 'この無線機はまだ設定されていません。ステーション設定でポートまたはアドレスを選択してください。';
	@override String get radioNoFrequency => '—';
	@override String get radioOff => '無線機が接続されていません';
	@override String get radioWatts => 'W';
	@override String get radioConnect => 'この無線機を接続';
	@override String get radioDisconnect => 'この無線機を切断';
	@override String get radioStopConnecting => 'この無線機への接続を中止';
	@override String get radioStale => 'データなし';
	@override String get radioTransmitting => 'TX';
	@override String get radioSwr => 'SWR';
	@override String get radioAlc => 'ALC';
	@override String get radioComp => 'COMP';
	@override String get radioVolts => 'V';
	@override String get radioSwrHigh => 'SWRが高い';
	@override String get rotatorNoRotator => '表示するローテーターがありません。このパネルの設定で選択するか、ステーション設定で追加してください。';
	@override String get rotatorNoLocation => '地図の中心にする場所がありません。このパネルの設定で指定してください。';
	@override String get rotatorDisconnected => '切断';
	@override String get rotatorNoReading => '—';
	@override String get rotatorNotResponding => '応答なし';
	@override String get rotatorResetView => '地図全体をもう一度表示';
	@override String get mapResetView => 'パネル本来の表示に戻す';
	@override String rotatorElevation({required Object degrees}) => '仰角${degrees}°';
	@override String get rotatorNorth => 'N';
	@override String get rotatorEast => 'E';
	@override String get rotatorSouth => 'S';
	@override String get rotatorWest => 'W';
}

// Path: operation.export.compactFileNames
class _Translations$operation$export$compactFileNames$ja extends Translations$operation$export$compactFileNames$en {
	_Translations$operation$export$compactFileNames$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'コンパクトファイル名を使用';
	@override String get descriptionOn => 'アップロード用の短いファイル名を使用しています（例: N0CALL@US-1234-20260727.adi）';
	@override String get descriptionOff => '読みやすいファイル名を使用しています（例: 2026-07-27 N0CALL at US-1234.adi）';
}

// Path: operation.export.includePrivateData
class _Translations$operation$export$includePrivateData$ja extends Translations$operation$export$includePrivateData$en {
	_Translations$operation$export$includePrivateData$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '非公開情報を含める';
	@override String get descriptionOn => '名前、住所、メールアドレス、グリッドスクエア、ノートを含めています';
	@override String get descriptionOff => '名前、住所、メールアドレス、グリッドスクエア、ノートを除外しています';
	@override String get note => 'Full ADIF Exportには常にすべてが含まれます';
}

// Path: operation.export.stash
class _Translations$operation$export$stash$ja extends Translations$operation$export$stash$en {
	_Translations$operation$export$stash$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get needsEmailTitle => '先にメールアドレスを追加してください';
	@override String get needsEmailBody => 'Ham2K File Stashは、LoFiアカウントのメールアドレス宛てにファイルを送信します。stash.ham2k.netへのログインにもそのアドレスを使います。このアカウントにはまだ確認済みのメールアドレスがありません。設定 › クラウド同期で追加してください。';
	@override String get openSyncSettings => 'クラウド同期を開く';
	@override String get replaceTitle => '最近のスタッシュが置き換えられます';
	@override String replaceBody({required Object name}) => '「${name}」を送信してから6時間経っておらず、まだダウンロードされていません。無料アカウントで一度に保持できるスタッシュは1つだけのため、今送信すると置き換えられます。';
	@override String get replaceConfirm => 'それでも送信';
	@override String get failedTitle => 'Ham2K File Stashに送信できませんでした';
	@override String get sentTitle => 'Ham2K File Stashに送信しました';
	@override String retrieve({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: 'ファイルは、任意のブラウザーで **[stash.ham2k.net](https://stash.ham2k.net)** にアクセスして取得できます。',
	);
	@override String get mayHaveArrived => 'スタッシュから応答がありません。ファイルは届いている可能性があります。再送信する前にstash.ham2k.netを確認してください';
	@override String get notSent => '未送信';
	@override String notArrived({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '次の${n}件のファイルは届きませんでした:',
	);
	@override String get emailOffer => 'また、ご希望であれば、直接リンクを記載したメールをお送りできます。';
	@override String get emailMe => 'リンクをメールで送信';
	@override String get emailSent => 'ダウンロードリンクをメールでお送りしました。';
	@override String emailFailed({required Object error}) => 'メールを送信できませんでした: ${error}';
	@override String get freeTier => '無料アカウントでは一度に保持できるスタッシュは1つだけです。サブスクライバーは必要な数だけ保持できます。';
	@override String sentStatus({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${n}件のファイルをHam2K File Stash（stash.ham2k.net）に送信しました',
	);
}

// Path: operation.export.push
class _Translations$operation$export$push$ja extends Translations$operation$export$push$en {
	_Translations$operation$export$push$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '同期とサービスへの送信';
	@override String get pushOnlyTitle => 'サービスへ送信';
	@override String toSend({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '送信するQSO: ${n}件',
	);
	@override String toDelete({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '削除: ${n}件',
	);
	@override String toSendTo({required num count, required Object destination, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${destination}へ送信するQSO: ${n}件',
	);
	@override String allSent({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '全${n}件のQSOを送信済み',
	);
	@override String allSentTo({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '全${n}件のQSOを${destination}に送信済み',
	);
	@override String sentSoFar({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${n}件のQSOを送信済み',
	);
	@override String get nothingToSend => '送信するものなし';
	@override String get done => '完了';
	@override String pending({required Object count}) => '${count}件が保留中';
	@override String completed({required Object count}) => '${count}件が完了';
	@override String get button => '送信';
	@override String buttonFor({required Object name}) => '送信: ${name}';
	@override String progress({required Object total, required Object done}) => '${total}件中${done}件を送信中…';
	@override String failed({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count,
		other: '${n}件が失敗しました。最初のエラー: ${error}',
	);
	@override String pushFailed({required Object error}) => '送信に失敗しました: ${error}';
	@override String get timedOut => 'サービスからの応答に時間がかかりすぎたため、送信を中止しました。完了するにはもう一度送信してください。';
	@override String loadFailed({required Object error}) => 'サービスを確認できませんでした: ${error}';
	@override String get checkFailed => '確認できませんでした';
	@override String get review => '確認';
	@override String reviewFor({required Object name}) => '${name}が受け付けなかったQSOを確認';
	@override String get reviewNotKept => '予期しない理由により、エラーやその他の問題の確認用リストを作成できませんでした。もう一度送信してお試しください。';
}

// Path: operation.spots.continents
class _Translations$operation$spots$continents$ja extends Translations$operation$spots$continents$en {
	_Translations$operation$spots$continents$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get af => 'アフリカ';
	@override String get as => 'アジア';
	@override String get eu => 'ヨーロッパ';
	@override String get na => '北アメリカ';
	@override String get oc => 'オセアニア';
	@override String get sa => '南アメリカ';
	@override String get an => '南極';
}

// Path: operation.spots.filters
class _Translations$operation$spots$filters$ja extends Translations$operation$spots$filters$en {
	_Translations$operation$spots$filters$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'スポットのフィルター';
	@override String get band => 'バンド';
	@override String get mode => 'モード';
	@override String get age => '経過時間';
	@override String get sources => 'ソース';
	@override String get continent => '大陸';
	@override String get sorting => '並び替え';
	@override String get sortByTime => 'スポット時間順';
	@override String get sortByFrequency => '周波数順';
	@override String get sortByWanted => 'モストウォンテッド順';
	@override String get groupByBand => 'バンドでグループ化';
	@override String get groupCallsWithNotes => 'ノート付きコールをグループ化';
	@override String get alertingOnly => 'アラート付きのスポットのみ';
	@override String get sourceNoReply => '応答なし';
	@override String get sourceError => 'エラー';
	@override String get sourceLocal => 'ここで入力';
}

// Path: operation.spots.logConflict
class _Translations$operation$spots$logConflict$ja extends Translations$operation$spots$logConflict$en {
	_Translations$operation$spots$logConflict$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ロギングパネルは使用中です';
	@override String get editingBody => '記録済みのコンタクトを編集中です。代わりにこのスポットを記録しますか？それとも戻って編集を完了しますか？';
	@override String get composingBody => 'コンタクトの入力を始めています。代わりにこのスポットを記録しますか？それとも戻って入力を完了しますか？';
	@override String get goBack => '戻る';
	@override String get clearAndLog => 'クリアしてスポットを記録';
}

// Path: settings.logging.leftieMode
class _Translations$settings$logging$leftieMode$ja extends Translations$settings$logging$leftieMode$en {
	_Translations$settings$logging$leftieMode$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '左利きモード';
	@override String get descriptionOn => '左利き用レイアウトを使用しています';
	@override String get descriptionOff => '右利き用レイアウトを使用しています';
}

// Path: settings.logging.countryFlags
class _Translations$settings$logging$countryFlags$ja extends Translations$settings$logging$countryFlags$en {
	_Translations$settings$logging$countryFlags$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '国旗';
	@override String get dx => 'DXコンタクトのみ表示';
	@override String get all => 'すべてのコンタクトに国旗を表示';
	@override String get none => '国旗を表示しない';
}

// Path: settings.logging.countryFlagsDescription
class _Translations$settings$logging$countryFlagsDescription$ja extends Translations$settings$logging$countryFlagsDescription$en {
	_Translations$settings$logging$countryFlagsDescription$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get dx => 'DXコンタクトのみに国旗を表示しています';
	@override String get all => 'すべてのコンタクトに国旗を表示しています';
	@override String get none => '国旗を表示していません';
}

// Path: settings.logging.suggestDefaultOperator
class _Translations$settings$logging$suggestDefaultOperator$ja extends Translations$settings$logging$suggestDefaultOperator$en {
	_Translations$settings$logging$suggestDefaultOperator$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'オペレーターを提案';
	@override String get descriptionOn => '別のステーションコールサインで運用するオペレーションでは、自分のコールサインをオペレーターとして提案しています';
	@override String get descriptionOff => '入力しない限り、オペレーターを空欄のままにしています';
}

// Path: settings.logging.showBearing
class _Translations$settings$logging$showBearing$ja extends Translations$settings$logging$showBearing$en {
	_Translations$settings$logging$showBearing$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '方位を表示';
	@override String get descriptionOn => '局への推定方位を表示しています';
	@override String get descriptionOff => '方位情報を表示していません';
}

// Path: settings.logging.showReverseBearing
class _Translations$settings$logging$showReverseBearing$ja extends Translations$settings$logging$showReverseBearing$en {
	_Translations$settings$logging$showReverseBearing$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '逆方位も表示';
	@override String get descriptionOn => '局からの方位も「45° / 225°」のように表示しています';
	@override String get descriptionOff => '局への方位のみを表示しています';
}

// Path: settings.logging.swapLoggingFields
class _Translations$settings$logging$swapLoggingFields$ja extends Translations$settings$logging$swapLoggingFields$en {
	_Translations$settings$logging$swapLoggingFields$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ロギングフィールドの入れ替え';
	@override String get oursFirst => '自局を先に';
	@override String get theirsFirst => '相手局を先に';
	@override String get byStyle => 'Run / S&Pに応じて';
}

// Path: settings.logging.swapLoggingFieldsDescription
class _Translations$settings$logging$swapLoggingFieldsDescription$ja extends Translations$settings$logging$swapLoggingFieldsDescription$en {
	_Translations$settings$logging$swapLoggingFieldsDescription$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get oursFirst => '常に自局のフィールドを先に表示しています';
	@override String get theirsFirst => '常に相手局のフィールドを先に表示しています';
	@override String get byStyle => '呼び回り（S&P）中は相手局のフィールドを先に表示しています';
}

// Path: settings.logging.trackOpStyle
class _Translations$settings$logging$trackOpStyle$ja extends Translations$settings$logging$trackOpStyle$en {
	_Translations$settings$logging$trackOpStyle$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Run / S&Pの運用スタイルを追跡';
	@override String get never => '追跡しない';
	@override String get keyer => 'キーヤー使用時';
	@override String get always => '常に';
}

// Path: settings.logging.trackOpStyleDescription
class _Translations$settings$logging$trackOpStyleDescription$ja extends Translations$settings$logging$trackOpStyleDescription$en {
	_Translations$settings$logging$trackOpStyleDescription$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get never => 'ランニングか呼び回り（S&P）かを追跡していません';
	@override String get keyer => 'オペレーション中にメッセージを送出するか、自分でRunまたはS&Pを選ぶと追跡しています';
	@override String get always => 'ランニングか呼び回り（S&P）かを追跡し、各コンタクトに記録しています';
}

// Path: settings.logging.alwaysShowStyle
class _Translations$settings$logging$alwaysShowStyle$ja extends Translations$settings$logging$alwaysShowStyle$en {
	_Translations$settings$logging$alwaysShowStyle$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'Run/S&Pインジケーターを常に表示';
	@override String get descriptionOn => 'ランニング中もS&P中も表示しています';
	@override String get descriptionOff => 'ランニング中のみ表示しています';
}

// Path: settings.logging.autoAdvanceFields
class _Translations$settings$logging$autoAdvanceFields$ja extends Translations$settings$logging$autoAdvanceFields$en {
	_Translations$settings$logging$autoAdvanceFields$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'フィールドの自動移動';
	@override String get description => '値をすべて入力すると自動で次のフィールドへ進みます（*印の付いた一部のフィールドのみ）';
}

// Path: settings.logging.defaultReport
class _Translations$settings$logging$defaultReport$ja extends Translations$settings$logging$defaultReport$en {
	_Translations$settings$logging$defaultReport$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'デフォルトレポート（電話）';
	@override String get description => 'SSB、FM、AMで送信または受信を空欄にした場合に使用します';
}

// Path: settings.logging.defaultReportCW
class _Translations$settings$logging$defaultReportCW$ja extends Translations$settings$logging$defaultReportCW$en {
	_Translations$settings$logging$defaultReportCW$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'デフォルトレポート（CWとデータ）';
	@override String get description => 'CW、RTTY、その他のデータモードで送信または受信を空欄にした場合に使用します';
}

// Path: settings.logging.defaultReportFT8
class _Translations$settings$logging$defaultReportFT8$ja extends Translations$settings$logging$defaultReportFT8$en {
	_Translations$settings$logging$defaultReportFT8$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'デフォルトレポート（FT8と微弱信号モード）';
	@override String get description => 'FT8、FT4、JS8、Q65、JT系モードで送信または受信を空欄にした場合に使用します';
}

// Path: settings.logging.numbersRow
class _Translations$settings$logging$numbersRow$ja extends Translations$settings$logging$numbersRow$en {
	_Translations$settings$logging$numbersRow$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '数字行';
	@override String get description => 'ロギング中、キーボードの上に数字キーの行を表示します';
}

// Path: settings.logging.numbersRowExtra
class _Translations$settings$logging$numbersRowExtra$ja extends Translations$settings$logging$numbersRowExtra$en {
	_Translations$settings$logging$numbersRowExtra$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'スラッシュとピリオドのキー';
	@override String get description => '状況に応じたキーを追加します: コールサインでは「/」、数値では「.」';
}

// Path: settings.logging.numbersRowVibrate
class _Translations$settings$logging$numbersRowVibrate$ja extends Translations$settings$logging$numbersRowVibrate$en {
	_Translations$settings$logging$numbersRowVibrate$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'キーを押したときに振動';
	@override String get description => '数字キーをタップしたときの触覚フィードバック';
}

// Path: settings.catServer.protocolOpts
class _Translations$settings$catServer$protocolOpts$ja extends Translations$settings$catServer$protocolOpts$en {
	_Translations$settings$catServer$protocolOpts$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get off => '無効';
	@override String get rigctld => 'Hamlib rigctld';
	@override String get flrig => 'flrig';
	@override String get hrd => 'Ham Radio Deluxe®';
	@override String get n3fjp => 'N3FJP';
}

// Path: settings.cluster.errors
class _Translations$settings$cluster$errors$ja extends Translations$settings$cluster$errors$en {
	_Translations$settings$cluster$errors$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get noCall => 'ログインに使うオペレーターのコールサインがありません';
	@override String get connectFailed => 'ノードに到達できませんでした';
	@override String get needsPassword => 'ノードがパスワードを求めていますが、保存されていません';
	@override String get loginFailed => 'ノードがログインを受け付けませんでした';
	@override String get disconnected => 'ノードが接続を閉じました';
	@override String get timeout => 'ノードが応答しませんでした';
	@override String get off => '「クラスターに接続」がオフです';
}

// Path: settings.radio.units
class _Translations$settings$radio$units$ja extends Translations$settings$radio$units$en {
	_Translations$settings$radio$units$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get ms => 'ms';
	@override String get kHz => 'kHz';
	@override String get kHzPerSecond => 'kHz/s';
	@override String get hz => 'Hz';
}

// Path: settings.radio.pttKey
class _Translations$settings$radio$pttKey$ja extends Translations$settings$radio$pttKey$en {
	_Translations$settings$radio$pttKey$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'キーボードでPTTを操作';
	@override late final _Translations$settings$radio$pttKey$modes$ja modes = _Translations$settings$radio$pttKey$modes$ja._(_root);
	@override late final _Translations$settings$radio$pttKey$descriptions$ja descriptions = _Translations$settings$radio$pttKey$descriptions$ja._(_root);
	@override String get key => 'PTTキー';
	@override String get pill => 'TX';
	@override String get transmitting => '送信中';
}

// Path: settings.radio.smartVfoSnap
class _Translations$settings$radio$smartVfoSnap$ja extends Translations$settings$radio$smartVfoSnap$en {
	_Translations$settings$radio$smartVfoSnap$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'スマートVFOスナップ';
	@override String get descriptionOn => 'ダイヤルを回し終えると、周波数を切りのよいステップに丸めています。電話モードのみ。';
	@override String get descriptionOff => '合わせた周波数をそのまま保っています。';
}

// Path: settings.radio.snapDebounce
class _Translations$settings$radio$snapDebounce$ja extends Translations$settings$radio$snapDebounce$en {
	_Translations$settings$radio$snapDebounce$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'スマートスナップ: 静止待ち時間';
	@override String get description => '周波数を丸める前に、ダイヤルが止まっている必要のある時間です。短くするとすぐに反応し、長くするとゆっくり回す余裕ができます。';
}

// Path: settings.radio.snapLongMove
class _Translations$settings$radio$snapLongMove$ja extends Translations$settings$radio$snapLongMove$en {
	_Translations$settings$radio$snapLongMove$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'スマートスナップ: 大きな移動';
	@override String get description => 'これ以上動かすと、回し終わりがどれだけゆっくりでも、周波数をkHz単位に丸めます。';
}

// Path: settings.radio.snapMinMove
class _Translations$settings$radio$snapMinMove$ja extends Translations$settings$radio$snapMinMove$en {
	_Translations$settings$radio$snapMinMove$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'スマートスナップ: 最小の移動';
	@override String get description => 'これより小さく動かしたときは周波数を丸めないので、微調整はそのまま残ります。';
}

// Path: settings.radio.snapMinSpeed
class _Translations$settings$radio$snapMinSpeed$ja extends Translations$settings$radio$snapMinSpeed$en {
	_Translations$settings$radio$snapMinSpeed$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'スマートスナップ: 最も遅い移動';
	@override String get description => 'これより遅くダイヤルを回したときは、大きな移動でない限り周波数を丸めません。';
}

// Path: settings.radio.enterSends
class _Translations$settings$radio$enterSends$ja extends Translations$settings$radio$enterSends$en {
	_Translations$settings$radio$enterSends$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get pillOff => 'ESMオフ';
	@override String get pillRun => 'ESM Run';
	@override String get pillSp => 'ESM S&P';
	@override String get field => 'Enterでメッセージ送信';
	@override String get off => 'オフ';
	@override String get run => 'Run';
	@override String get sp => 'S&P';
	@override String semantics({required Object state}) => 'Enterでメッセージ送信: ${state}。タップして変更。';
}

// Path: settings.radio.keyerSpeed
class _Translations$settings$radio$keyerSpeed$ja extends Translations$settings$radio$keyerSpeed$en {
	_Translations$settings$radio$keyerSpeed$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'キーヤー速度';
	@override String get unit => 'WPM';
	@override String pill({required Object wpm}) => '${wpm} wpm';
}

// Path: settings.radio.cwMessages
class _Translations$settings$radio$cwMessages$ja extends Translations$settings$radio$cwMessages$en {
	_Translations$settings$radio$cwMessages$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'CWキーヤーメッセージ';
	@override String get notSupported => '現在の無線機はCWキーイングに対応していません';
	@override String key({required Object n}) => 'M${n}';
	@override String messageTitle({required Object n}) => 'メッセージ${n}';
	@override String get labelField => 'ラベル';
	@override String labelKey({required Object n}) => 'F${n}のラベル';
	@override String get details => '詳細';
	@override String get empty => '（空）';
	@override String get sets => 'メッセージセット';
	@override String get setDefault => 'デフォルト';
	@override String get setPota => 'POTA';
	@override String get setEsm => 'ESMメッセージ';
	@override String get setSaved => 'マイメッセージ';
	@override String get setsTitle => 'CWメッセージセット';
	@override String get manageSets => 'CWセットを管理…';
	@override String get fileLabel => 'Ham2K CWメッセージセット';
	@override String get fileStem => 'CWメッセージ';
	@override String get repeat => 'メッセージ1を繰り返す';
	@override String get repeatShort => 'M1を繰り返す';
	@override String get cooldown => '繰り返しまでの待ち時間';
	@override String cooldownSeconds({required Object n}) => '${n}秒';
	@override String get repeatWait => '繰り返し中';
	@override String get keyboard => '入力して送信';
	@override String get keyboardField => '入力して送信';
	@override String get help => 'ヘルプ';
	@override String get helpTitle => 'CWメッセージの書き方';
	@override String get helpIntro => 'メッセージでは、次の値を使ったテンプレートが使えます:';
	@override String get helpOpCall => '自局のコールサイン';
	@override String get helpQsoCall => '相手のコールサイン（//スタックでは、記録されるコール）';
	@override String get helpQsoFullCall => '有効なコールがあれば相手のコールサイン。部分コールの場合は空欄';
	@override String get helpQsoPartial => '部分コール。完全で有効なコールがある場合は空欄';
	@override String get helpQsoNextCall => '//スタックで、次に記録対象として選択されるコール（完全で有効なコールがある場合）';
	@override String get helpQsoNextPartial => '//スタックで、現在のコンタクトを記録した後の次の部分コール';
	@override String get helpQsoName => '相手の名前（入力した値、なければ検索結果から）';
	@override String get helpQsoState => '相手の州（入力した値、なければ検索結果から）';
	@override String get helpKeyerMsg => 'メッセージ1の送信内容を、別のメッセージの中に入れます。メッセージ1〜8で使えます';
	@override String get helpQsoRst => '送信するレポート';
	@override String get helpQsoSerial => '自局のシリアル番号（番号を送るコンテストの場合）';
	@override String get helpPad => 'その桁数になるまでゼロで埋めます: 7は007として送信';
	@override String get helpCut => '略数字。0はT、9はN: 599は5NNとして送信';
	@override String get helpCutDigits => '略す数字を引用符で囲んで指定します。0はT、1はA、5はE、9はN';
	@override String get helpFullExample => '完全な例:';
	@override String get helpExample => 'W1AW 5NN TT7を送信';
	@override String get helpEsmIntro => '「Enterでメッセージ送信」がオンのときは、N1MMと同じように、Enterを押すとファンクションキーに割り当てたメッセージを送信します。ESMメッセージセットの初期内容は次のとおりです:';
	@override String get helpEsmCq => 'Run時、コールフィールドが空のままEnterを押すとCQを出します';
	@override String get helpEsmExchange => '自局の交換情報: Run時は相手のコールの後、S&P時は相手が応答した後';
	@override String get helpEsmThanks => 'コンタクトを記録した後のお礼: qsoは記録したコンタクト、nextはその次のコンタクト';
	@override String get helpEsmMyCall => 'S&P時、応答する相手局に送る自局のコール';
	@override String get helpEsmHisCall => 'Run時、自局の交換情報の前に送る相手のコール';
	@override String get helpEsmAgain => '相手の交換情報がまったく取れなかったときに聞き返します';
	@override String get helpEsmStackThanks => '//スタック用のおすすめF3: お礼を送ってから、スタックの次の局を呼んで自局の交換情報を送るか、部分コールを聞き返します（TU KR?）。残りがなければTUだけを送ります';
}

// Path: settings.radio.keyerControl
class _Translations$settings$radio$keyerControl$ja extends Translations$settings$radio$keyerControl$en {
	_Translations$settings$radio$keyerControl$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get label => 'キーヤー';
	@override String get cw => 'WPM';
	@override String cwSpeed({required Object wpm}) => '${wpm} WPM';
	@override String get voice => 'ボイス';
}

// Path: settings.radio.voiceMessages
class _Translations$settings$radio$voiceMessages$ja extends Translations$settings$radio$voiceMessages$en {
	_Translations$settings$radio$voiceMessages$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '電話キーヤーメッセージ';
	@override String get notSupported => '現在の無線機は電話メッセージに対応していません';
	@override String key({required Object n}) => 'M${n}';
	@override String message({required Object n}) => 'メッセージ${n}';
	@override String messageTitle({required Object n}) => 'ボイスメモリー${n}';
	@override String get labelField => 'ラベル';
	@override String labelKey({required Object n}) => 'ボイスメモリー${n}のラベル';
	@override String durationSeconds({required Object n}) => '${n}秒';
	@override String get emptyOnRadio => '空';
	@override String get notMeasured => '長さ不明';
	@override String get recordButton => '録音';
	@override String get stopButton => '停止';
	@override String get repeat => 'メッセージ1を繰り返す';
	@override String recordHelpTitle({required Object model}) => '${model}の注意点:';
	@override String namedOnDevice({required Object device}) => 'これらのメモリーは${device}の無線機にあります。名前と長さはそのデバイスのものです。';
	@override String get namedOnRadio => '無線機に保存され、無線機の他のクライアントからも見えます。';
	@override String get recordHelpYaesuDvs => '無線機に[REC]の表示が出るのを待ってから、PTTボタンを押したままメッセージを録音してください。余計なクリック音が入らないよう、PTTを離す前にこのアプリの「停止」ボタンを押して録音を終えてください。';
	@override String get recordHelpFt891 => '[REC]の表示が4回以上点滅するのを待ってから、PTTボタンを押したままメッセージを録音してください。余計なクリック音が入らないよう、PTTを離す前にこのアプリの「停止」ボタンを押して録音を終えてください。';
	@override String get recordHelpK3 => '声のピークでALCが5目盛り振れるようにMICゲインを調整します。REC（PTTではありません）をタップしてからM1〜M4をタップして話し、もう一度RECをタップして止めます。RECを長押しすると、無線機の2つのバンクが切り替わります。';
	@override String get pill => 'ボイス';
	@override String play({required Object n}) => 'メモリー${n}を再生';
	@override String get stop => '停止';
	@override String record({required Object n}) => 'メモリー${n}を録音';
	@override String get stopRecording => '録音を停止';
	@override String get playing => '再生中…';
	@override String get recording => '録音中…';
	@override String recordingMemory({required Object label}) => '${label}を録音中';
	@override String get doubtful => '無線機は再生しましたか？すぐにアイドル状態だと応答しました。';
	@override String get recordOnRadio => 'メモリーは無線機本体で録音する必要があります。';
	@override String get sets => 'メッセージセット';
	@override String get soundFilesSet => 'このパソコン上のサウンドファイル';
	@override String get openFileButton => 'ファイルを開く';
	@override String deleteSetConfirm({required Object name}) => '${name}とその録音を削除しますか？この操作は元に戻せません。';
	@override String get setsTitle => 'ボイスメッセージセット';
	@override String get manageSets => 'ボイスセットを管理…';
	@override String get fileLabel => 'Ham2Kボイスメッセージセット';
	@override String get fileStem => 'ボイスメッセージ';
	@override String get output => '音声の出力先';
	@override String outputFor({required Object radio}) => '無線機${radio}の音声の出力先';
	@override String get input => '録音元';
	@override String get outputRadio => 'ネットワーク経由で無線機に送信';
	@override String get inputDefault => 'システムのデフォルト';
	@override String get pickDevice => 'サウンドデバイスを選択';
	@override String deviceMissing({required Object name}) => '${name}（未接続）';
	@override String get lead => 'PTTオン後の遅延';
	@override String get tail => 'PTTオフまでの遅延';
	@override String millis({required Object n}) => '${n} ms';
	@override String get listenButton => '試聴';
	@override String get notRecorded => '未録音';
	@override String get unplayable => 'このファイルは再生できません';
	@override String get problemNoOutput => 'メッセージを再生する前に、無線機に音声を送るサウンドデバイスを選択してください。';
	@override String get problemOutputMissing => '無線機に音声を送るサウンドデバイスが接続されていません。';
	@override String get problemInputMissing => '録音デバイスが接続されていません。';
	@override String get problemDeviceFailed => 'サウンドデバイスを開けませんでした。';
	@override String get problemNotRecorded => 'そのメッセージはまだ録音されていません。';
	@override String get problemRecordingSilent => '録音デバイスが音を拾わなかったため、メッセージは元のままです。入力と、このアプリにマイクの使用が許可されているかを確認してください。';
	@override String get problemRadioAudioUnavailable => '無線機は現在、アプリからの音声を受け付けていません。無線機とのネットワーク接続が必要です。';
	@override String get problemSourceRefused => '無線機が送信音声をアプリに切り替えなかったため、メッセージを停止しました。アプリの音声を送信するように無線機を設定してください。';
	@override String get problemCannotKey => 'この無線機はCATでPTTをオンにできないため、パソコンからメッセージを送り込めません。';
	@override String get problemUnplayable => 'そのメッセージのファイルは、アプリが再生できるサウンドファイルではありません。WAV、FLAC、MP3のいずれかのファイルを使うか、録音し直してください。';
	@override String get problemRecordingFailed => '録音が途中で切れたため、メッセージは元のままです。録音デバイスがまだ接続されているか、ディスクに空きがあるかを確認してください。';
	@override String get problemFileFailed => '録音をメッセージの場所に保存できなかったため、メッセージは元のままです。';
	@override String problemWordsMissing({required Object words}) => 'そのメッセージには、まだ録音していない単語が必要です: ${words}。';
	@override String problemTemplateFailed({required Object error}) => 'そのメッセージのテンプレートに問題があります: ${error}';
	@override String get problemNoOperation => '録音した単語で読み上げるメッセージは、読み上げる対象のコンタクトがあるオペレーションまたはチェイスの中で再生されます。';
	@override String get problemNothingSaid => 'そのメッセージには、このコンタクトで読み上げる内容がありません。';
	@override String get templateField => '録音した単語で読み上げる';
	@override String get templateHelp => '空欄のままにすると録音を再生します。入力すると、録音した単語を使い、コンタクトごとに次の値を当てはめてメッセージを読み上げます:';
	@override String get help => 'ヘルプ';
	@override String get helpTitle => '録音した単語でメッセージを読み上げる';
	@override String get helpFullExample => 'メッセージ全体の例:';
	@override String get helpExample => '相手のコール、相手に送るレポート、そして「QSL?」の録音';
	@override String get playOnRadio => '無線機で再生';
	@override String get templateHelpCall => '相手のコール';
	@override String get templateHelpReport => '相手に送るレポート';
	@override String get templateHelpMessage => 'メッセージ2の録音を、そのまま再生';
	@override String get voiced => '録音した単語で読み上げ';
	@override String willSay({required Object words}) => '読み上げ: ${words}';
	@override String willSayMissing({required Object words}) => '未録音: ${words}';
	@override String get previewNoOperation => '読み上げる内容を確認するには、オペレーションを開いてください。';
	@override String get wordsDescription => 'コールや数字などを自分の声で読み上げます。';
}

// Path: settings.radio.voiceWords
class _Translations$settings$radio$voiceWords$ja extends Translations$settings$radio$voiceWords$en {
	_Translations$settings$radio$voiceWords$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '単語の録音';
	@override String get callField => '単語を録音するオペレーター';
	@override String get intro => '各単語や数字は、コールサインを言うときのように、続けて素早く3回録音します。長いフレーズは1回だけ録音します。録音は5つまで追加でき、メッセージではそれらを混ぜて使うので、毎回違った聞こえ方になります。';
	@override String get recordAnother => 'もう1つ録音';
	@override String reading({required Object n}) => '録音${n}';
	@override String takeOpening({required Object n}) => '最初のテイク${n}';
	@override String takeMiddle({required Object n}) => '中間のテイク${n}';
	@override String takeClosing({required Object n}) => '最後のテイク${n}';
	@override String get deleteReading => '録音を削除';
	@override String deleteReadingTitle({required Object word}) => '「${word}」のこの録音を削除しますか？';
	@override String get recordAll => 'すべて録音';
	@override String get deleteAll => 'すべて削除';
	@override String deleteAllTitle({required Object call}) => '${call}の録音をすべて削除しますか？';
	@override String get recordAllIntro => 'オンエアで言うときのようにそれぞれを読み上げてから、停止してください。言った単語が1つずつ再生されるので、採用して次に進むか、録音し直してください。';
	@override String recordAllSet({required Object n, required Object total, required Object missing}) => 'セット${n}: ${total}件中${missing}件が未録音';
	@override String get recordAllDone => 'すべての単語で、各テイクが5つずつそろっています。';
	@override String get reRecord => '録音し直す（Backspace）';
	@override String get acceptNext => '次へ（スペース）';
	@override String get recordSpace => '録音（スペース）';
	@override String get stopSpace => '停止（スペース）';
	@override String get skip => 'スキップ';
	@override String get splitWordCount => 'すべての単語を見つけられませんでした。もう少しはっきりと、もう一度読み上げてください。';
	@override String recordingOne({required Object word}) => '「${word} ${word} ${word}」と言ってから、「停止」を押してください。';
	@override String recordingOnce({required Object words}) => '「${words}」と言ってから、「停止」を押してください。';
	@override String get notRecorded => '未録音';
	@override String get addPhrase => 'フレーズを追加';
	@override String get phraseField => 'フレーズ（メッセージに書くとおりに入力）';
	@override String get deletePhrase => 'フレーズを削除';
	@override String get tryField => '試しに読み上げる';
	@override String get pauseLetters => '文字間の間隔';
	@override String get pauseWords => '単語間の間隔';
	@override String pauseValue({required Object ms}) => '${ms} ms';
	@override String get speed => '速度';
	@override String speedValue({required Object speed}) => '${speed}×';
	@override String get advancedSettings => '詳細設定';
	@override String get splitSilent => '録音が無音です。';
	@override String get splitNotThreeTakes => '3回分のテイクを見つけられませんでした。単語を続けて3回言って、もう一度お試しください。';
	@override String get splitLineCount => '読み上げの中からすべての単語を見つけられませんでした。それぞれ3回ずつ、単語と単語の間で一息おいて読み上げてください。';
	@override String get splitLinesTooClose => '単語を区別できませんでした。単語と単語の間をもう少し長くあけてください。';
}

// Path: settings.radio.avoidZeroBeat
class _Translations$settings$radio$avoidZeroBeat$ja extends Translations$settings$radio$avoidZeroBeat$en {
	_Translations$settings$radio$avoidZeroBeat$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'スポットへのゼロインを避ける';
	@override String get descriptionOn => '無線機を接続しているときは、CWスポットから数Hzずらして周波数を合わせ、応答する全員が同じトーンで呼ばないようにしています。';
	@override String get descriptionOff => 'スポットされた周波数ちょうどに合わせています。';
}

// Path: settings.radio.zeroBeatRange
class _Translations$settings$radio$zeroBeatRange$ja extends Translations$settings$radio$zeroBeatRange$en {
	_Translations$settings$radio$zeroBeatRange$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'ゼロイン: 回避範囲';
	@override String get description => 'スポットされた周波数から上下どちらかにどれだけ離すかを指定します。オフセットがゼロ付近になることはありません。それではまたゼロインになってしまうためです。';
}

// Path: settings.map.style
class _Translations$settings$map$style$ja extends Translations$settings$map$style$en {
	_Translations$settings$map$style$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '地図スタイル';
}

// Path: settings.map.showCallsigns
class _Translations$settings$map$showCallsigns$ja extends Translations$settings$map$showCallsigns$en {
	_Translations$settings$map$showCallsigns$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'コールサインを表示';
	@override String get description => '各コンタクトを、コールサイン入りのピル型ラベルにバンドの色で表示します';
}

// Path: settings.map.showGrayline
class _Translations$settings$map$showGrayline$ja extends Translations$settings$map$showGrayline$en {
	_Translations$settings$map$showGrayline$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'グレーラインを表示';
	@override String get description => '地球の夜の側を暗くし、薄明をグラデーションで表示します';
}

// Path: settings.map.movement
class _Translations$settings$map$movement$ja extends Translations$settings$map$movement$en {
	_Translations$settings$map$movement$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '地図の動き';
	@override String get zoomLine => '現在のQSOのラインにズーム';
	@override String get zoomLocation => '現在のQSOの場所にズーム';
	@override String get centerLine => '現在のQSOのラインを中心に表示';
	@override String get centerLocation => '現在のQSOの場所を中心に表示';
	@override String get none => '地図の表示を変更しない';
}

// Path: settings.map.framing
class _Translations$settings$map$framing$ja extends Translations$settings$map$framing$en {
	_Translations$settings$map$framing$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => '地図の表示範囲';
	@override String get allQsos => 'すべてのQSOが収まるように表示';
	@override String get country => '自局の国が収まるように表示';
	@override String get continent => '自局の大陸が収まるように表示';
	@override String get world => '世界全体を表示';
	@override String get none => '地図の表示を変更しない';
}

// Path: settings.map.styleOpts
class _Translations$settings$map$styleOpts$ja extends Translations$settings$map$styleOpts$en {
	_Translations$settings$map$styleOpts$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get automatic => '自動';
	@override String get liberty => 'Liberty';
	@override String get bright => 'Bright';
	@override String get positron => 'Positron';
	@override String get voyager => 'Voyager';
	@override String get darkMatter => 'Dark Matter';
}

// Path: settings.privacy.shareAppData
class _Translations$settings$privacy$shareAppData$ja extends Translations$settings$privacy$shareAppData$en {
	_Translations$settings$privacy$shareAppData$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'アプリ使用データを共有';
	@override String get descriptionOn => 'アプリの改善に役立てるため、使用状況、設定、クラッシュ、パフォーマンスデータを共有しています';
	@override String get descriptionOff => 'アプリの使用データを非公開にしています。\nHam2Kチームはクラッシュやその他の問題を検出できません。';
}

// Path: settings.privacy.shareOpData
class _Translations$settings$privacy$shareOpData$ja extends Translations$settings$privacy$shareOpData$en {
	_Translations$settings$privacy$shareOpData$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get title => 'オペレーションデータを共有';
	@override String get descriptionOn => '一部のオペレーションデータを公開し、他のユーザーと共有しています';
	@override String get descriptionOff => 'オペレーションデータを非公開にしています';
}

// Path: settings.station.models
class _Translations$settings$station$models$ja extends Translations$settings$station$models$en {
	_Translations$settings$station$models$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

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
	@override String get yaesuGeneric => 'Yaesu - 汎用';
	@override String get icomGeneric => 'Icom - 汎用';
	@override String get kenwoodGeneric => 'Kenwood - 汎用';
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
	@override String get elecraftGeneric => 'Elecraft - 汎用';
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
	@override String get rigctld => 'rigctld経由で制御する無線機';
	@override String get rigctldNodeName => 'マイ無線機（rigctld経由）';
	@override String get flrig => 'flrig経由で制御する無線機';
	@override String get flrigNodeName => 'マイ無線機（flrig経由）';
	@override String get hrd => 'Ham Radio Deluxe®経由で制御する無線機';
	@override String get hrdNodeName => 'マイ無線機（HRD経由）';
	@override String get n3fjp => 'N3FJP経由で制御する無線機';
	@override String get n3fjpNodeName => 'マイ無線機（N3FJP経由）';
	@override String get commander => 'DXLab Commander経由で制御する無線機';
	@override String get commanderNodeName => 'マイ無線機（Commander経由）';
	@override String get antenna => 'アンテナ';
	@override String get key => '電鍵';
	@override String get midiController => 'MIDIコントローラー';
	@override String get winkeyer => 'WinKeyer';
	@override String get nmeaGps => 'GPS受信機';
	@override String get gpsd => 'gpsd';
	@override String get placeholderRadio => 'シミュレーション無線機';
	@override String get placeholderRadioNodeName => 'シミュレーション無線機';
	@override String get simulatedRotator => 'シミュレーションローテーター';
	@override String get simulatedSwitch => 'シミュレーションアンテナ切替器';
	@override String get antennaGenius => '4O3A Antenna Genius';
	@override String get sierraCoax => 'Sierra Radio CX-1 Coax Switch';
	@override String get gs232a => 'Yaesu GS-232Aローテーターインターフェース';
	@override String get pstRotator => 'PstRotator（UDP制御）';
	@override String get buddihex => 'BuddiHex Mast Rotator (MastWerks)';
	@override String get rotctld => 'Hamlib rotctld';
	@override String get everywareServer => 'Green Heron Everywareサーバー';
	@override String get everywareRotor => 'Green Heron Everywareローテーター';
	@override String get everywareSwitch => 'Green Heron Everyware切替器';
	@override String get everywareDirectional => 'Green Heron Everyware方向切替器';
	@override String get otrsp => 'SO2R切替器（OTRSP）';
	@override String get rigSelectPro => 'DX Engineering RigSelect Pro';
	@override String get ycccSo2r => 'YCCC SO2R Box';
	@override String get so2rduino => 'SO2Rduino';
	@override String get rtlSdr => 'RTL-SDR';
	@override String get nesdr => 'Nooelec NESDR';
	@override String get sdrplay => 'SDRplay RSP';
	@override String get airspy => 'Airspy R2 / Mini';
	@override String get airspyHf => 'Airspy HF+';
	@override String get spyServer => 'SpyServer（すべての受信機）';
	@override String get speExpert => 'SPE Expert 1.3K-FA、1.5K-FA、2K-FA';
	@override String get speExpertNode => 'SPE Expert';
}

// Path: settings.station.transports
class _Translations$settings$station$transports$ja extends Translations$settings$station$transports$en {
	_Translations$settings$station$transports$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get network => 'ネットワーク/WiFi';
	@override String get networkListen => 'ネットワーク/WiFi（待ち受け）';
	@override String get tci => 'TCI';
	@override String get secureNetwork => 'セキュアネットワーク/WiFi';
	@override String get usbSerial => 'USBシリアル';
	@override String get wifi => 'ネットワーク/WiFi';
	@override String get bluetoothSerial => 'Bluetoothシリアル';
	@override String get bleSerial => 'Bluetooth LE';
	@override String get serialTcp => 'TCP経由のシリアル';
	@override String get placeholder => 'プレースホルダー';
	@override String get usb => 'USB';
	@override String get everywareServer => 'Everywareサーバー経由';
}

// Path: settings.station.systemLocation
class _Translations$settings$station$systemLocation$ja extends Translations$settings$station$systemLocation$en {
	_Translations$settings$station$systemLocation$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get windows => 'Windowsの位置情報サービス';
	@override String get macos => 'macOSの位置情報サービス';
	@override String get linux => 'Linuxの位置情報サービス';
	@override String get browser => 'ブラウザーの位置情報';
	@override String get device => 'デバイスの位置情報';
}

// Path: settings.station.antennaTypes
class _Translations$settings$station$antennaTypes$ja extends Translations$settings$station$antennaTypes$en {
	_Translations$settings$station$antennaTypes$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get dipole => 'ダイポール';
	@override String get vertical => 'バーチカル';
	@override String get yagiBeam => '八木 / ビーム';
	@override String get loop => 'ループ';
	@override String get longWire => 'ロングワイヤー / EFHW';
	@override String get otherType => 'その他';
}

// Path: settings.station.keyTypes
class _Translations$settings$station$keyTypes$ja extends Translations$settings$station$keyTypes$en {
	_Translations$settings$station$keyTypes$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get straight => '縦振れ電鍵';
	@override String get sideswiper => '複式電鍵（サイドスワイパー）';
	@override String get bug => 'バグキー（機械式半自動）';
	@override String get fullyAutomatic => '全自動キーヤー';
	@override String get singlePaddle => 'シングルパドル';
	@override String get dualPaddle => 'デュアルパドル';
	@override String get computerDriven => 'パソコン制御';
	@override String get otherType => 'その他';
}

// Path: settings.station.midi
class _Translations$settings$station$midi$ja extends Translations$settings$station$midi$en {
	_Translations$settings$station$midi$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get name => '名前';
	@override String get device => 'デバイス';
	@override String get deviceNone => 'デバイスを選択';
	@override String deviceMissing({required Object name}) => '${name}（未接続）';
	@override String get statusConnected => '接続済み';
	@override String get statusWaiting => '未接続です。接続するか電源を入れてください';
	@override String get statusNoDevice => 'このコントローラーにあたるデバイスを選択してください';
	@override String get statusUnavailable => 'このデバイスではMIDIを利用できません';
	@override String statusFailed({required Object message}) => '開けませんでした: ${message}';
	@override String get lastMessage => '最後のメッセージ';
	@override String get lastNone => 'ツマミやボタンを動かすと、送られてくる内容が表示されます';
	@override String get notMapped => '未割り当て';
	@override String shortcut({required Object command}) => 'ショートカット: ${command}';
	@override String get sectionRadioA => '無線機A';
	@override String get sectionRadioB => '無線機B';
	@override String get radioBNeedsSo2r => '無線機Bの操作は、SO2Rがオンのときだけ働きます。';
	@override String get sectionKeying => 'メッセージ';
	@override String get learn => '学習';
	@override String get learning => 'ツマミやボタンを動かしてください…';
	@override String get clear => 'クリア';
	@override String get unmapped => '—';
	@override String get needsButton => 'ボタンかパッドが必要です。別のもので試してください';
	@override String get needsEncoder => 'CCを送るツマミが必要です。別のもので試してください';
	@override String get needsFader => 'ツマミかスライダーが必要です。別のもので試してください';
	@override String get coding => 'エンコード方式';
	@override late final _Translations$settings$station$midi$codings$ja codings = _Translations$settings$station$midi$codings$ja._(_root);
	@override String get step => 'ステップ';
	@override String get stepCw => 'CWのステップ';
	@override String get pttHold => '押している間';
	@override String get pttToggle => 'トグル';
	@override String get pttMode => 'PTTモード';
	@override String settingsFor({required Object target}) => '${target}の設定';
	@override late final _Translations$settings$station$midi$control$ja control = _Translations$settings$station$midi$control$ja._(_root);
	@override late final _Translations$settings$station$midi$targets$ja targets = _Translations$settings$station$midi$targets$ja._(_root);
	@override late final _Translations$settings$station$midi$ignored$ja ignored = _Translations$settings$station$midi$ignored$ja._(_root);
}

// Path: settings.station.amplifierWarnings
class _Translations$settings$station$amplifierWarnings$ja extends Translations$settings$station$amplifierWarnings$en {
	_Translations$settings$station$amplifierWarnings$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get amplifierAlarm => 'リニアアンプのアラーム';
	@override String get noAntenna => 'アンテナが選択されていません';
	@override String get antennaSwr => 'アンテナのSWRが高い';
	@override String get noBand => '有効なバンドなし';
	@override String get powerLimit => '出力の上限を超過';
	@override String get overheating => '過熱';
	@override String get tunerUnavailable => 'アンテナチューナーを使用できません';
	@override String get tuningWithoutPower => '出力なしでチューニング中';
	@override String get tunerBypassed => 'アンテナチューナーをバイパス中';
	@override String get heldByRemote => 'リモートで電源オンを保持中';
	@override String get combinerOverheating => 'コンバイナーの過熱';
	@override String get combinerFault => 'コンバイナーの異常';
	@override String get generic => '警告';
}

// Path: settings.station.amplifierAlarms
class _Translations$settings$station$amplifierAlarms$ja extends Translations$settings$station$amplifierAlarms$en {
	_Translations$settings$station$amplifierAlarms$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get swr => 'SWRが上限を超過';
	@override String get protection => '保護回路が作動';
	@override String get overdrive => '入力オーバードライブ';
	@override String get overheating => '過熱';
	@override String get combinerFault => 'コンバイナーの異常';
	@override String get generic => '保護が作動';
}

// Path: operation.layout.panels.weatherConditions
class _Translations$operation$layout$panels$weatherConditions$ja extends Translations$operation$layout$panels$weatherConditions$en {
	_Translations$operation$layout$panels$weatherConditions$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get unknown => '不明';
	@override String get sunny => '晴れ';
	@override String get clear => '快晴';
	@override String get mainlySunny => 'おおむね晴れ';
	@override String get mainlyClear => 'おおむね快晴';
	@override String get partlyCloudy => '晴れ時々曇り';
	@override String get cloudy => '曇り';
	@override String get foggy => '霧';
	@override String get rimeFog => '着氷性の霧';
	@override String get lightDrizzle => '弱い霧雨';
	@override String get drizzle => '霧雨';
	@override String get heavyDrizzle => '強い霧雨';
	@override String get lightFreezingDrizzle => '弱い着氷性の霧雨';
	@override String get freezingDrizzle => '着氷性の霧雨';
	@override String get lightRain => '弱い雨';
	@override String get rain => '雨';
	@override String get heavyRain => '強い雨';
	@override String get lightFreezingRain => '弱い着氷性の雨';
	@override String get freezingRain => '着氷性の雨';
	@override String get lightSnow => '弱い雪';
	@override String get snow => '雪';
	@override String get heavySnow => '大雪';
	@override String get snowGrains => '霧雪';
	@override String get lightShowers => '弱いにわか雨';
	@override String get showers => 'にわか雨';
	@override String get heavyShowers => '強いにわか雨';
	@override String get lightSnowShowers => '弱いにわか雪';
	@override String get snowShowers => 'にわか雪';
	@override String get thunderstorm => '雷雨';
	@override String get lightThunderstormsWithHail => 'ひょうを伴う弱い雷雨';
	@override String get thunderstormWithHail => 'ひょうを伴う雷雨';
}

// Path: settings.radio.pttKey.modes
class _Translations$settings$radio$pttKey$modes$ja extends Translations$settings$radio$pttKey$modes$en {
	_Translations$settings$radio$pttKey$modes$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get off => 'しない';
	@override String get toggle => 'トグル';
	@override String get hold => '押している間';
}

// Path: settings.radio.pttKey.descriptions
class _Translations$settings$radio$pttKey$descriptions$ja extends Translations$settings$radio$pttKey$descriptions$en {
	_Translations$settings$radio$pttKey$descriptions$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get off => 'キーボードではPTTをオンにしません。';
	@override String get toggle => '電話モードでは、PTTキーを押すとPTTがオンになり、もう一度押すとオフになります。1分経つと自動的にオフになります。';
	@override String get hold => '電話モードでは、PTTキーを押している間、最大1分間、無線機が送信します。';
}

// Path: settings.station.midi.codings
class _Translations$settings$station$midi$codings$ja extends Translations$settings$station$midi$codings$en {
	_Translations$settings$station$midi$codings$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get relative => '相対（自動）';
	@override String get twos => '相対（2の補数）';
	@override String get offset64 => '相対（オフセット64）';
	@override String get sign => '相対（符号ビット）';
	@override String get absolute => '絶対値のツマミ';
}

// Path: settings.station.midi.control
class _Translations$settings$station$midi$control$ja extends Translations$settings$station$midi$control$en {
	_Translations$settings$station$midi$control$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String cc({required Object number, required Object channel}) => 'CC ${number} · ch ${channel}';
	@override String note({required Object number, required Object channel}) => 'ノート ${number} · ch ${channel}';
	@override String pb({required Object channel}) => 'ピッチベンド · ch ${channel}';
}

// Path: settings.station.midi.targets
class _Translations$settings$station$midi$targets$ja extends Translations$settings$station$midi$targets$en {
	_Translations$settings$station$midi$targets$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get vfoCoarse => 'VFO粗調整';
	@override String get vfoFine => 'VFO微調整';
	@override String get ptt => 'PTT';
	@override String get power => 'パワー';
	@override String get wpm => 'キーヤー速度';
	@override String get bandUp => 'バンドアップ';
	@override String get bandDown => 'バンドダウン';
	@override String get modeNext => '次のモード';
	@override String get passbandLow => '通過帯域の下端';
	@override String get passbandHigh => '通過帯域の上端';
	@override String get afGain => 'AFゲイン';
	@override String get rfGain => 'RFゲイン';
	@override String get mute => 'ミュート';
	@override String message({required Object n}) => 'メッセージ${n}';
	@override String get stop => '送信を停止';
}

// Path: settings.station.midi.ignored
class _Translations$settings$station$midi$ignored$ja extends Translations$settings$station$midi$ignored$en {
	_Translations$settings$station$midi$ignored$ja._(TranslationsJa root) : this._root = root, super.internal(root);

	final TranslationsJa _root; // ignore: unused_field

	// Translations
	@override String get noRadio => '無線機なし';
	@override String get so2rOff => 'SO2Rがオフ';
	@override String get dataMode => 'デジタルモードでは周波数を動かしません';
	@override String get noPtt => 'この無線機にはアプリから操作できるPTTがありません';
	@override String get notPhone => 'PTTは電話モードでのみ働きます';
	@override String get keyedElsewhere => 'すでに別のところから送信中のため、何もしません';
	@override String get unsupported => '無線機がこの値を報告しません';
	@override String get noMovement => '動きなし';
	@override String get muteNeedsAf => 'この無線機はAFゲインでミュートします。先にAFゲインのツマミを一度動かしてください';
}

/// The flat map containing all translations for locale <ja>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsJa {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'common.save' => '保存',
			'common.ok' => 'OK',
			'common.cancel' => 'キャンセル',
			'common.delete' => '削除',
			'common.create' => '作成',
			'common.error' => 'エラー',
			'common.close' => '閉じる',
			'common.done' => '完了',
			'common.revert' => '元に戻す',
			'common.callsign' => 'コールサイン',
			'common.clear' => 'クリア',
			'common.dismiss' => '閉じる',
			'common.copyDetails' => '詳細をコピー',
			'common.expand' => '展開',
			'common.collapse' => '折りたたむ',
			'common.list.pair' => ({required Object first, required Object second}) => '${first}と${second}',
			'common.list.more' => ({required Object first, required Object rest}) => '${first}、${rest}',
			'onboarding.welcomeHeading' => 'Ham2K Power Loggerへようこそ！',
			'onboarding.welcomeBody' => 'ご利用に合わせて設定するため、いくつか質問させてください。',
			'onboarding.skip' => 'スキップ',
			'onboarding.kContinue' => '続行',
			'onboarding.back' => '戻る',
			'onboarding.next' => '次へ',
			'onboarding.done' => '完了',
			'onboarding.callsignTitle' => 'コールサインは何ですか？',
			'onboarding.callsignBody' => 'このアプリを活用するには、アマチュア無線の免許が必要です',
			'onboarding.callsignLabel' => 'オペレーターのコールサイン',
			'onboarding.alreadyHaveAccount' => 'すでにアカウントをお持ちですか？',
			'onboarding.foundSiblingTitle' => '既存のアカウントにリンクしますか？',
			'onboarding.foundSiblingBody' => ({required Object app}) => 'このデバイスで${app}が見つかりました。このアプリを同じアカウントにリンクすると、コールサインとログが引き継がれます。',
			'onboarding.foundPoloBody' => 'このデバイスで旧バージョンのHam2K Portable Loggerが見つかりました。このアプリを同じアカウントにリンクすると、コールサインとログが引き継がれます。',
			'onboarding.foundSiblingsBody' => 'このデバイスで他のHam2Kアプリが見つかりました。このアプリをそのいずれかのアカウントにリンクすると、コールサインとログが引き継がれます。',
			'onboarding.linkWithApp' => ({required Object app}) => '${app}とリンク',
			'onboarding.linkWithPolo' => '旧バージョンのアカウントとリンク',
			'onboarding.setUpFresh' => '新規にセットアップ',
			'onboarding.activitiesTitle' => 'お気に入りのアクティビティ',
			'onboarding.activitiesBody' => 'これらの人気のアクティベーションプログラムに興味はありますか？',
			'onboarding.activitiesFooter' => '（その他のオプションは設定にあります）',
			'onboarding.activityPota' => 'Parks On The Air',
			'onboarding.activitySota' => 'Summits On The Air',
			'onboarding.activityWwff' => 'World Wide Flora & Fauna',
			'onboarding.syncTitle' => 'クラウド同期',
			'onboarding.syncBody' => 'Ham2K Log Filerはログのバックアップをクラウドに保存し、Ham2Kアプリを使っているすべてのデバイス間で同期します。',
			'onboarding.syncPricing' => '無料です！有料サブスクリプションに加入すると、さらに高速になります。',
			'onboarding.syncLabel' => 'クラウド同期を有効にする',
			'onboarding.syncOffWarning' => '警告: デバイスの故障や紛失などで、オペレーションデータを失う可能性が高くなります。',
			'onboarding.notNow' => '今はしない',
			'onboarding.consentTitle' => 'データとプライバシー',
			'onboarding.consentUsageBody' => 'アプリの改善に役立てるため、パフォーマンス、クラッシュ、アプリ使用状況のデータを収集させてください。',
			'onboarding.consentUsageLabel' => 'アプリ使用データを共有',
			'onboarding.consentOperationBody' => '一部の機能では、オペレーションデータを他のユーザーと共有する場合があります。共有はいつでも停止できます。',
			'onboarding.consentOperationLabel' => 'オペレーションデータを共有',
			'onboarding.finishingSetupTitle' => 'セットアップを完了しています…',
			'onboarding.finishingSetup' => '参照データをダウンロード中…',
			'startScreen.credits' => 'KI2Dと仲間たちによる',
			'testerOverlay.tape' => '注意: 工事中',
			'testerOverlay.warningTitle' => 'このアプリは開発中です',
			'testerOverlay.warningBody' => 'ほとんどの機能はまだ足元が悪く、あちこちにつまずきやすい所があります。定期的にアップデートを確認してください。',
			'testerOverlay.whatsNew' => ({required Object build}) => 'ビルド${build}の新機能',
			'testerOverlay.thanks' => 'このアプリの改善のために、ご自身のログを危険にさらしてくださり、ありがとうございます！',
			'extensionsPanel.categoryActivity' => 'アクティビティ',
			'extensionsPanel.categoryAward' => 'アワード',
			'extensionsPanel.categoryContest' => 'コンテスト',
			'extensionsPanel.categoryLookup' => 'コールサイン検索',
			'extensionsPanel.categorySpots' => 'スポットソース',
			'extensionsPanel.categoryDashboard' => 'ダッシュボードパネル',
			'extensionsPanel.categoryIntegration' => '連携',
			'extensionsPanel.categoryOther' => 'その他の拡張機能',
			'extensionsPanel.searchHint' => '拡張機能を検索',
			'extensionsPanel.applying' => '拡張機能の変更を適用しています。しばらくお待ちください…',
			'extensionsPanel.noMatches' => '検索に一致する拡張機能はありません',
			'extensionsPanel.installFromFile' => 'ファイルからインストール…',
			'extensionsPanel.installVersion' => ({required Object version}) => 'バージョン ${version}',
			'extensionsPanel.screenshotLabel' => ({required Object count, required Object n}) => 'スクリーンショット ${count}枚中${n}枚目',
			'extensionsPanel.aboutSection' => 'この拡張機能について',
			'extensionsPanel.moreScreenshots' => ({required Object count}) => '+${count}',
			'extensionsPanel.previousScreenshot' => '前のスクリーンショット',
			'extensionsPanel.nextScreenshot' => '次のスクリーンショット',
			'extensionsPanel.screenshotUnavailable' => 'スクリーンショットを表示できません',
			'extensionsPanel.canReach' => 'この拡張機能がアクセスできるもの',
			'extensionsPanel.canHoldConnection' => ({required Object host}) => '${host}（常時接続）',
			'extensionsPanel.canHoldLocalConnection' => 'ローカルネットワーク上のデバイス（常時接続）',
			'extensionsPanel.canHearProgram' => ({required Object program}) => 'ローカルネットワーク上の${program}（送られてくるデータの待ち受け）',
			'extensionsPanel.canSendProgram' => ({required Object program}) => 'ローカルネットワーク上の${program}（メッセージの送信）',
			'extensionsPanel.canHearAndSendProgram' => ({required Object program}) => 'ローカルネットワーク上の${program}（送られてくるデータの待ち受けとメッセージの送信）',
			'extensionsPanel.canUseLocation' => '位置情報',
			'extensionsPanel.canReadRadio' => '無線機、アンテナ切替器、ローテーター（設定の読み取り）',
			'extensionsPanel.canControlRadio' => '無線機、アンテナ切替器、ローテーター（制御と送信: チューニング、出力、CW、ボイスメモリー、PTT、アンテナ、方位）',
			'extensionsPanel.canCommandRadioRaw' => '無線機（機種固有のプロトコルによる任意のコマンドの送信。送信や設定変更を行うコマンドも含む）',
			'extensionsPanel.canReadCluster' => 'DXクラスター（ユーザー本人としてログインし、送られてくる内容を読み取り）',
			'extensionsPanel.canSpotCluster' => 'DXクラスター（ユーザー本人としてログインし、本人名義でスポットを投稿）',
			'extensionsPanel.canCommandCluster' => 'DXクラスター（ユーザー本人としてログインし、本人名義で任意のコマンドを送信）',
			'extensionsPanel.canSetUserAgent' => 'サーバーに対して独自の名前を名乗る',
			'extensionsPanel.canChangeSettings' => '設定（コマンド経由または自動で、あらゆる設定を変更。コマンド経由では開発者モードと実験的機能も対象）',
			'extensionsPanel.canControlLayouts' => 'レイアウト（レイアウトの切り替え、パネルの前面表示、独自のレイアウトの追加）',
			'extensionsPanel.canControlTheme' => 'アプリの配色（実行中のあいだ、ビュー、レイアウト、パネルの配色をユーザーの設定より優先して変更）',
			'extensionsPanel.canDownloadAnyUrl' => '任意のWebアドレスにあるデータファイル（ユーザーが指定したアドレスなど）',
			'extensionsPanel.canChangeDraft' => '記録中のコンタクト（入力中に、コールを含むすべてのフィールドを変更）',
			'extensionsPanel.canCapture' => '取り込んだQSO（他のプログラムが記録したコンタクトを追加して受け入れ先のオペレーションに加え、それらのプログラムに合わせて変更や削除を行う）',
			'extensionsPanel.noCapabilities' => 'アプリ外へのアクセスは一切要求しません。',
			'extensionsPanel.sandboxNote' => '拡張機能はサンドボックス内で動作します。ファイルにはアクセスできず、ここに記載されたもの以外のネットワークにも接続できません。',
			'extensionsPanel.installAction' => 'インストール',
			'extensionsPanel.updateAction' => 'アップデート',
			'extensionsPanel.installFailed' => 'その拡張機能をインストールできませんでした',
			'extensionsPanel.uninstallAction' => '削除',
			'extensionsPanel.uninstallTitle' => ({required Object name}) => '${name}を削除しますか？',
			'extensionsPanel.uninstallBody' => 'この拡張機能とその設定が削除されます。ログはそのまま残ります。',
			'extensionsPanel.installedMessage' => ({required Object name}) => '${name}をインストールしました',
			'extensionsPanel.installDownloading' => 'ダウンロード中…',
			'extensionsPanel.installWaiting' => 'インストール待機中…',
			'extensionsPanel.installInstalling' => 'インストール中…',
			'extensionsPanel.installAwaitingApproval' => '承認を待っています…',
			'extensionsPanel.installAlreadyRunning' => ({required Object name}) => '${name}はすでにインストール中です。',
			'extensionsPanel.updatedTo' => ({required Object version}) => '${version}にアップデートしました',
			'extensionsPanel.installIncomplete' => ({required Object name}) => '${name}のインストールが完了しませんでした。再インストールが必要な場合があります。',
			'extensionsPanel.uninstallFailed' => ({required Object name}) => '${name}を削除できませんでした',
			'extensionsPanel.installedFrom' => ({required Object source}) => '${source}からダウンロード',
			'extensionsPanel.secretsTitle' => ({required Object name}) => '${name}の保存済みログイン情報',
			'extensionsPanel.secretsQuestion' => ({required Object name, required Object source, required Object installedSource}) => '${name}を${source}からインストールしようとしていますが、現在お使いのバージョンは${installedSource}から入手したものです。そのバージョン用に保存したログイン情報とパスワードへのアクセスを許可しますか？',
			'extensionsPanel.secretsAllow' => '許可',
			'extensionsPanel.secretsRemove' => 'ログイン情報を削除',
			'extensionsPanel.sourceHam2k' => 'Ham2Kカタログ',
			'extensionsPanel.sourceFile' => 'ファイル',
			'extensionsPanel.secretsNotRemoved' => ({required Object name}) => '${name}の保存済みログイン情報をすべて削除できなかったため、インストールされませんでした。現在お使いのバージョンはそのままです。',
			'extensionsPanel.secretsNotCarried' => ({required Object name}) => '保存済みログイン情報を${name}にすべてコピーできなかったため、インストールされませんでした。置き換え対象の拡張機能はそのままです。',
			'extensionsPanel.installSourceUnknown' => ({required Object name}) => 'インストール済みの${name}の入手元を判別できなかったため、アップデートされませんでした。',
			'extensionsPanel.downloadFailed' => ({required Object source, required Object status}) => 'その拡張機能について${source}が${status}を返しました。',
			'extensionsPanel.downloadTooLarge' => 'そのダウンロードは拡張機能としては大きすぎます。',
			'extensionsPanel.downloadNotSecure' => 'そのダウンロードは安全でない場所にリダイレクトされました。',
			'extensionsPanel.catalogLoading' => 'カタログを読み込み中…',
			'extensionsPanel.catalogUnreachable' => 'カタログに接続できません',
			'extensionsPanel.builtIn' => 'ビルトイン',
			'extensionsPanel.updateAvailableBadge' => 'アップデートが利用可能',
			'extensionsPanel.updatesAvailableTitle' => '拡張機能のアップデート',
			'extensionsPanel.updateAvailableFor' => ({required Object name}) => '${name}のアップデートが利用可能です。',
			'extensionsPanel.updatesAvailable' => ({required Object names, required Object count}) => '${names}、さらに${count}件のアップデートが必要です。',
			'extensionsPanel.updatesAvailableFor' => ({required Object names}) => '${names}のアップデートが必要です。',
			'extensionsPanel.pendingUpdatesSection' => '保留中のアップデート',
			'extensionsPanel.updateAllAction' => 'すべてアップデート',
			'extensionsPanel.updatesUnderWay' => 'それらのアップデートはすでに進行中です。',
			'extensionsPanel.updatesNothingLeft' => '拡張機能はすべて最新です。',
			'extensionsPanel.updatesNoticeAction' => '詳細',
			'extensionsPanel.updateAllTitle' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${count}件の拡張機能をアップデートしますか？', ), 
			'extensionsPanel.upgradeDoneTitle' => '拡張機能の準備ができました',
			'extensionsPanel.upgradeDoneBody' => '拡張機能はHam2K拡張機能カタログから提供されるようになったため、アプリの新しいバージョンを待たずにアップデートできます。',
			'extensionsPanel.upgradeDoneUnserved' => ({required Object names}) => 'アップグレードされなかったもの: ${names}。',
			'extensionsPanel.upgradeDoneRefused' => ({required Object names}) => '動作しなかったもの: ${names}。',
			'extensionsPanel.upgradeDoneRefusedHint' => 'これらはインストールされたままで、設定 › 拡張機能に印が付いています。そこでアップデートすると再び使えるようになります。',
			'extensionsPanel.upgradeDoneUnservedHint' => 'カタログにはこれらに直接代わるものがありません。使っていた機能をカバーする拡張機能をカタログで探してください。',
			'extensionsPanel.retiredQp' => 'QSOパーティー',
			'extensionsPanel.retiredStateparks' => '州立公園イベント',
			'extensionsPanel.upgradeDoneMissing' => ({required Object count}) => '${count}件の拡張機能がまだ届いていません。次に拡張機能カタログに接続できたときにダウンロードされます。',
			'extensionsPanel.runtimeDeadBody' => '拡張機能が起動しませんでした。アプリを再起動すると再び動作するはずです。',
			'extensionsPanel.refusedTitle' => '一部の拡張機能が動作しませんでした',
			'extensionsPanel.upgradeBusyTitle' => 'まだセットアップ中です',
			'extensionsPanel.upgradeRuntimeDeadTitle' => '拡張機能が動作していません',
			'extensionsPanel.restoreTitle' => '一部の拡張機能が見つかりません',
			'extensionsPanel.restoreBody' => 'インストールしたこれらの拡張機能がこのデバイスにありません。Ham2K拡張機能カタログからもう一度ダウンロードできます:',
			'extensionsPanel.restoreFromFile' => 'ファイルからインストールしたものです。それぞれのファイルからもう一度インストールするか、登録を解除してください:',
			'extensionsPanel.restoreOtherCatalog' => '別の拡張機能カタログからインストールしたため、ここでは利用できません:',
			'extensionsPanel.restoreForget' => '登録解除',
			'extensionsPanel.restoreInstall' => 'インストール',
			'extensionsPanel.restoreLater' => '後で',
			'extensionsPanel.restoreInstalling' => '拡張機能をインストール中…',
			'extensionsPanel.restoreDoneTitle' => '拡張機能が元に戻りました',
			'extensionsPanel.restoreDoneBody' => ({required Object names}) => '再インストールしました: ${names}。',
			'extensionsPanel.restorePartialTitle' => '一部の拡張機能をインストールできませんでした',
			'extensionsPanel.restoreFailed' => ({required Object names}) => 'インストールできませんでした: ${names}。次回アプリを開いたときにもう一度ご案内します。',
			'extensionsPanel.restoreBusyBody' => 'アプリは拡張機能をまだセットアップ中です。次回アプリを開いたときにもう一度ご案内します。',
			'extensionsPanel.restoreRuntimeDeadBody' => '再インストールしましたが、拡張機能が起動しませんでした。アプリを再起動すると再び動作するはずです。',
			'extensionsPanel.revokedTitle' => ({required Object name}) => '${name}は取り下げられました',
			'extensionsPanel.revokedBody' => 'カタログがこのバージョンを取り下げたため、無効化されました。',
			'extensionsPanel.forceDisabledTitle' => ({required Object name}) => '${name}は無効化されました',
			'extensionsPanel.forceDisabledBody' => 'Ham2Kがこの拡張機能を当面のあいだ無効にしています。',
			'extensionsPanel.replacedTitle' => ({required Object name}) => '${name}は置き換えられました',
			'extensionsPanel.replacedBody' => ({required Object replacement}) => '${replacement}がその後継です。拡張機能の画面で切り替えられます。',
			'extensionsPanel.replacedBy' => ({required Object name}) => '${name}に置き換えられました',
			'extensionsPanel.replacedByInstalled' => ({required Object name}) => 'すでにインストール済みの${name}に置き換えられました',
			'extensionsPanel.replaceAction' => '置き換える',
			'extensionsPanel.replaceInstalledBody' => ({required Object replacement}) => '設定は、すでにインストール済みの${replacement}に引き継がれます。ログはそのまま残ります。',
			'extensionsPanel.downloadHashMismatch' => 'ダウンロードした内容がカタログに記載された拡張機能と一致しません。',
			'extensionsPanel.catalogVersionUnknown' => ({required Object key, required Object version}) => 'カタログに${key}のバージョン${version}はありません。',
			'extensionsPanel.catalogLinkUnknown' => 'そのカタログリンクは拡張機能のバージョンを示していません。',
			'extensionsPanel.catalogNoRelease' => ({required Object key}) => 'カタログには、そのトラックの${key}のリリースがありません。',
			'extensionsPanel.installFromLink' => 'リンクからインストール',
			'extensionsPanel.unstableReleaseWarning' => 'これは不安定版のリリースで、公開者がまだ完成としていないものです。正しく動作しない可能性があり、今後も不安定版のアップデートを受け取ります。',
			'extensionsPanel.assistantWarning' => 'これはアシスタントです。運用中の操作をすべて見ていて、頼まれなくてもそれに応じて動作します。アシスタントはアプリの設定に直接アクセスでき、レイアウトを制御でき、オペレーション中に割り込むこともできます。本当に信頼できる提供元のものだけをインストールしてください。',
			'extensionsPanel.bleedingReleaseWarning' => 'これはブリーディングエッジ版のリリースです。開発途中のため、壊れたり設定が失われたりする可能性があります。今後もブリーディングエッジ版のアップデートを受け取ります。',
			'extensionsPanel.channelUnstable' => '不安定版',
			'extensionsPanel.channelBleeding' => 'ブリーディングエッジ',
			'extensionsPanel.followsUnstable' => '不安定版と安定版のリリースを受け取ります',
			'extensionsPanel.followsBleeding' => 'ブリーディングエッジ版、不安定版、安定版のリリースを受け取ります',
			'extensionsPanel.followStableAction' => '安定版リリースのみ受け取る',
			'extensionsPanel.revokedBadge' => '取り下げ済み',
			'extensionsPanel.forceDisabledBadge' => 'Ham2Kにより無効化',
			'extensionsPanel.refusedBadge' => '読み込み失敗',
			'extensionsPanel.downloadNotHttps' => 'そのダウンロードは安全な接続ではありません。',
			'extensionsPanel.downloadUnreachable' => ({required Object source}) => 'その拡張機能について${source}に接続できませんでした。',
			'extensionsPanel.detailsAction' => '詳細',
			'extensionsPanel.installedFromFile' => 'ファイルからインストール済み',
			'extensionsPanel.detailsWhatItDoes' => '対応している機能',
			'extensionsPanel.installedPreloaded' => 'プリインストール済み',
			'extensionsPanel.hookAccount' => 'アカウントへのログイン',
			'extensionsPanel.hookCallNotes' => 'コールサインノート',
			'extensionsPanel.hookDataFile' => 'オフラインデータ',
			'extensionsPanel.hookExport' => 'エクスポート',
			'extensionsPanel.hookLookup' => 'コールサイン検索',
			'extensionsPanel.hookScoring' => 'スコア計算',
			'extensionsPanel.hookSpots' => 'スポット',
			'extensionsPanel.hookHunting' => ({required Object program}) => '${program}のハンティング',
			'extensionsPanel.hookActivating' => ({required Object program}) => '${program}のアクティベーション',
			'extensionsPanel.suggestedSection' => 'おすすめ',
			'extensionsPanel.moreAvailableSection' => ({required Object count}) => '他にも利用可能（${count}件）',
			'home.newOperation' => '新しいオペレーション',
			'home.stationCallsign' => 'ステーションコールサイン',
			'home.titleOptional' => 'タイトル（任意）',
			'home.emptyList' => 'まだオペレーションがありません。作成してロギングを始めましょう。',
			'home.quickLookup' => 'クイック検索',
			'home.nav.operations' => 'オペレーション',
			'home.nav.chase' => 'チェイス',
			'home.nav.logs' => 'ログ',
			'home.nav.maps' => '地図',
			'home.nav.settings' => '設定',
			'home.panels.operations' => 'オペレーションリスト',
			'home.panels.operationsDescription' => 'オペレーションを新しい順に表示します。',
			'home.panels.version' => '現在のバージョン',
			'home.panels.versionDescription' => 'Ham2Kのマーク、このアプリの名前、実行中のビルドを表示します。',
			'home.toggleNav' => 'ナビゲーションラベルの表示/非表示を切り替え',
			'home.logs.title' => 'ログ',
			'home.logs.titleFor' => 'ログ:',
			'home.logs.emptyCallsigns' => 'まだQSOが記録されていません',
			'home.logs.emptyQsos' => ({required Object call}) => '${call}のQSOはありません',
			'home.logs.mapNoSelection' => 'QSOを選択すると地図に表示されます',
			'home.logs.searchHint' => 'コールサインまたは名前で検索',
			'home.logs.noSearchMatches' => '検索に一致するQSOはありません',
			'home.logs.readFailed' => 'このログを読み取れませんでした',
			'home.logs.refreshFailed' => 'このログを更新できなかったため、最後に読み取った時点の内容を表示しています',
			'home.logs.exportStale' => 'このログを更新できなかったため、エクスポートしてもその後の変更は含まれません',
			'home.logs.unreadable.banner' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'このログの${n}件のQSOを読み取れませんでした', ), 
			'home.logs.unreadable.exportRefused' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'このログの${n}件のQSOを読み取れなかったため、エクスポートするとそれらが抜け落ちます', ), 
			'home.logs.unreadable.details' => '詳細…',
			'home.logs.unreadable.title' => '読み取れなかったQSO',
			'home.logs.unreadable.intro' => 'これらのQSOはこのデバイスに保存されていますが、データが破損しているため、ログには含まれていません。詳細をコピーして、サポートへの問い合わせに添えて送ってください。',
			'home.logs.unreadable.notJson' => ({required Object detail}) => '有効なJSONではありません: ${detail}',
			'home.logs.unreadable.notAnObject' => ({required Object detail}) => 'QSOレコードではありません: データはJSONの${detail}です',
			'home.logs.unreadable.operation' => ({required Object title}) => 'オペレーション: ${title}',
			'home.logs.unreadable.unknownOperation' => 'このデバイスにオペレーションが見つかりません',
			'home.logs.unreadable.operationLookupFailed' => 'オペレーションを検索できませんでした',
			'home.logs.unreadable.storedData' => ({required Object count}) => '保存されているデータ（${count}文字）',
			'home.logs.unreadable.copied' => '詳細をクリップボードにコピーしました',
			'home.logs.unreadable.notCopied' => '詳細をコピーできませんでした',
			'home.logs.titleAll' => 'すべてのログ',
			'home.logs.allCallsigns' => 'すべてのコールサイン',
			'home.logs.noOperation' => 'オペレーションに属していません',
			'home.logs.unsavedTitle' => '未保存の変更',
			'home.logs.unsavedBody' => 'このQSOには保存されていない変更があります。',
			'home.logs.pendingDeleteBody' => 'このQSOは削除対象としてマークされています。',
			'home.logs.editGone' => '保存されませんでした: そのQSOはもうこのログにありません。',
			'home.logs.discard' => '破棄',
			'home.logs.sheet.callsigns' => 'ステーションコールサイン',
			'home.logs.sheet.groupBy' => 'グループ化',
			'home.logs.sheet.period' => '期間',
			'home.logs.groupBy.none' => 'グループ化なし',
			'home.logs.groupBy.date' => '日付',
			'home.logs.groupBy.dx' => 'DX',
			'home.logs.groupBy.unknownContinent' => '不明な大陸',
			'home.logs.groupBy.unknownEntity' => '不明なエンティティ',
			'home.logs.groupBy.unknownDate' => '日付なし',
			'home.logs.period.thisMonth' => '今月',
			'home.logs.period.last3Months' => '過去3ヶ月',
			'home.logs.period.thisYear' => '今年',
			'home.logs.period.lastYear' => '昨年',
			'home.logs.period.allTime' => '全期間',
			'home.logs.period.custom' => 'カスタム範囲',
			'home.logs.periodTitle.inSpan' => ({required Object span}) => '（${span}）',
			'home.logs.periodTitle.custom' => 'カスタム範囲',
			'home.logs.columns.date' => '日付',
			'home.logs.columns.time' => '時間',
			'home.logs.columns.freq' => '周波数',
			'home.logs.columns.mode' => 'モード',
			'home.logs.columns.call' => 'コール',
			'home.logs.columns.name' => '名前',
			'home.logs.columns.station' => 'ステーション',
			'home.logs.columns.band' => 'バンド',
			'home.logs.columns.sent' => '送信',
			'home.logs.columns.rcvd' => '受信',
			'home.logs.columns.grid' => 'グリッド',
			'home.logs.columns.state' => '州',
			'home.logs.columns.country' => '国',
			'home.logs.columns.refs' => '参照コード',
			'home.logs.columns.qsl' => 'QSL',
			'home.logs.imports.title' => 'インポート',
			'home.logs.imports.adif' => 'ADIFをインポート…',
			'home.logs.imports.adifDescription' => 'ADIFファイル内のコンタクトをログに追加します',
			'home.logs.imports.pullSection' => 'サービスから取得',
			'home.logs.imports.pullFrom' => ({required Object service, required Object destination}) => '${service} · ${destination}',
			'home.logs.imports.lastPulled' => ({required Object date}) => '最終取得: ${date}',
			'home.logs.imports.neverPulled' => '未取得: 初回の取得ですべてを取り込みます',
			'home.logs.imports.pullEverything' => 'すべて取得',
			'home.logs.imports.pulling' => ({required Object service}) => '${service}から取得中…',
			'home.logs.imports.pullFailed' => ({required Object service, required Object error}) => '${service}から取得できませんでした: ${error}',
			'home.logs.imports.pullsUnavailable' => '現在サービスを利用できません',
			'home.logs.qsl.lotw' => 'LoTW',
			'home.logs.qsl.card' => 'QSLカード',
			'home.logs.qsl.qrz' => 'QRZ.com',
			'home.logs.qsl.eqsl' => 'eQSL',
			'home.logs.qsl.clublog' => 'Club Log',
			'home.logs.panels.qsos' => 'QSOログ',
			'home.logs.panels.qsosDescription' => '選択したコールサインのQSOを、すべてのオペレーションにわたって表示します。',
			'home.logs.panels.info' => 'Info',
			'home.logs.panels.infoDescription' => 'QSOの合計数、または選択したQSOのコールサイン検索結果を表示します。',
			'home.logs.panels.map' => '地図',
			'home.logs.panels.mapDescription' => '選択したQSOの場所を表示します。',
			'home.logs.import.fileCallsigns' => ({required num count, required Object calls}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'コールサイン: ${calls}', ), 
			'home.logs.import.noStationCall' => 'ステーションコールサインなし',
			'home.logs.import.date' => ({required Object date}) => '日付: ${date}',
			'home.logs.import.dateRange' => ({required Object range}) => '日付範囲: ${range}',
			'home.logs.import.skippedOne' => '1件のレコードを読み取れませんでした',
			'home.logs.import.skippedOther' => ({required Object count}) => '${count}件のレコードを読み取れませんでした',
			'home.logs.import.readingTitle' => 'ADIFファイルを読み込み中…',
			'home.logs.import.parsingTitle' => 'レコードを解析中…',
			'home.logs.import.comparingTitle' => '以前のインポートと比較中…',
			'home.logs.import.checkingTitle' => '重複を確認中…',
			'home.logs.import.importingTitle' => 'QSOをインポート中…',
			'home.logs.import.readingDetail' => ({required Object kb}) => '${kb} Kb',
			'home.logs.import.checkingDetail' => ({required Object total, required Object done}) => '${total}件中${done}件を確認済み',
			'home.logs.import.parsingDetail' => ({required Object total, required Object done}) => '${total} Kb中${done} Kb',
			'home.logs.import.comparingDetail' => ({required Object total, required Object done}) => '${total}件中${done}件を比較済み',
			'home.logs.import.importingDetail' => ({required Object total, required Object imported}) => '${total}件中${imported}件をインポート済み',
			'home.logs.review.sheet' => 'レビューセット',
			'home.logs.review.title' => 'レビュー',
			'home.logs.review.column' => '問題',
			'home.logs.review.count' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'レビュー対象のQSO: ${n}件', ), 
			'home.logs.review.pin' => '後のために残す',
			'home.logs.review.unpin' => '残すのをやめる',
			'home.logs.review.dismissAll' => 'すべて無視',
			'home.logs.review.close' => 'ログに戻る',
			'home.logs.review.dismiss' => '無視',
			'home.logs.review.restore' => '元に戻す',
			'home.logs.review.edited' => 'その後編集済み',
			'home.logs.review.empty' => 'ここにはレビューするものが残っていません',
			'home.logs.review.gone' => 'そのレビューセットはもうありません',
			'chase.operatorPrefix' => 'op',
			'chase.chasing' => 'チェイス中',
			'chase.goalsTwo' => ({required Object first, required Object second}) => '${first}と${second}',
			'chase.goalsMore' => ({required Object first, required Object second}) => '${first}、${second}など',
			'chase.station.title' => 'チェイス用ステーション',
			'chase.station.stationLabel' => 'ステーション: ',
			'chase.station.operatorLabel' => 'Op: ',
			'chase.station.noLocation' => '場所なし',
			'chase.periodInline.today' => '今日',
			'chase.periodInline.thisWeek' => '今週',
			'chase.periodInline.last14Days' => '過去14日間',
			'chase.periodInline.thisMonth' => '今月',
			'chase.periodStats.today' => '今日の統計',
			'chase.periodStats.thisWeek' => '今週の統計',
			'chase.periodStats.last14Days' => '過去14日間の統計',
			'chase.periodStats.thisMonth' => '今月の統計',
			'chase.period.today' => '今日',
			'chase.period.thisWeek' => '今週',
			'chase.period.last14Days' => '過去14日間',
			'chase.period.thisMonth' => '今月',
			'chase.goals.title' => 'チェイス目標',
			'chase.goals.remove' => ({required Object name}) => '${name}のチェイスをやめる',
			'chase.goals.extensionsTitle' => 'その他のチェイスプログラム',
			'chase.goals.setSetting' => ({required Object label}) => '${label}を設定',
			'chase.goals.settingTitle' => ({required Object program, required Object label}) => '${program}の${label}',
			'chase.goals.invalidGrid' => ({required Object grid}) => '${grid}はグリッドスクエアではありません',
			'chase.panels.logging' => 'QSO',
			'chase.panels.loggingDescription' => 'ロギング操作と、その下に期間内にチェイスしたQSOを表示します。',
			'chase.panels.info' => 'Info',
			'chase.panels.infoDescription' => '記録中のコールサイン、または期間の統計を表示します。',
			'chase.panels.spots' => 'スポット',
			'chase.panels.spotsDescription' => 'オンエア中としてスポットされた、チェイスできるステーションを表示します。',
			'chase.panels.map' => '地図',
			'chase.panels.mapDescription' => '期間内のQSOと記録中のステーションを表示します。',
			'chase.claims.checking' => 'チェイス対象のQSOを確認中',
			'chase.claims.rebuilding' => ({required Object program}) => '${program}についてログを確認中',
			'chase.claims.progress' => ({required Object total, required Object done}) => '${total}件中${done}件のQSO',
			'chase.notice.newRef' => ({required Object program}) => '新しい${program}',
			'chase.notice.newRefGuess' => ({required Object program}) => 'おそらく新しい${program}',
			'chase.notice.newBand' => ({required Object program}) => '${program}の新しいバンド',
			'chase.notice.newBandGuess' => ({required Object program}) => 'おそらく${program}の新しいバンド',
			'chase.notice.newMode' => ({required Object program}) => '${program}の新しいモード',
			'chase.notice.newModeGuess' => ({required Object program}) => 'おそらく${program}の新しいモード',
			'chase.notice.unconfirmed' => ({required Object program}) => '${program}未確認',
			'chase.notice.programGuess' => ({required Object notice}) => 'おそらく${notice}',
			'chase.alerts.title' => 'アラート',
			'chase.alerts.newRef' => '新しい参照コード',
			'chase.alerts.newBand' => '新しいバンド',
			'chase.alerts.newMode' => '新しいモード',
			'chase.alerts.unconfirmed' => '未確認',
			'chase.checklists' => 'チェイスの進捗',
			'chase.imports.importFrom' => ({required Object label}) => '${label}をインポート',
			'chase.imports.pickTitle' => ({required Object file}) => '${file}を次としてインポート',
			'chase.imports.done' => ({required Object file, required Object program, required Object count}) => '${file}から${program}のエントリーを${count}件インポートしました',
			'chase.imports.doneSkipped' => ({required Object file, required Object program, required Object count, required Object skipped}) => '${file}から${program}のエントリーを${count}件インポートし、読み取れなかった${skipped}件をスキップしました',
			'chase.imports.nothing' => ({required Object file, required Object program}) => '${file}には${program}がインポートできるものがありません',
			'chase.imports.failed' => ({required Object program, required Object file}) => '${program}は${file}を読み取れませんでした',
			'chase.imports.unreadable' => ({required Object program, required Object file, required Object skipped}) => '${program}は${file}の${skipped}件のレコードを1件も読み取れませんでした',
			'chase.imports.noProgram' => ({required Object file}) => '${file}をインポートできるチェイスプログラムはありません',
			'dialogs.operationDetails' => 'オペレーション詳細',
			'dialogs.activities' => 'アクティビティ',
			'dialogs.stationCallsign' => 'ステーションコールサイン',
			'dialogs.advanced' => '詳細設定',
			'dialogs.operatingPosition' => '運用ポジション（マルチステーション）',
			'dialogs.stationOwnerCall' => 'ステーション所有者のコールサイン',
			'dialogs.assistance' => 'アシスト',
			'dialogs.assistanceDescription' => 'スポッティングサービスなどの情報源を利用します',
			'dialogs.selfSpotting' => 'セルフスポッティング',
			'dialogs.selfSpottingDescription' => '自局の周波数情報を報告する機能を許可します',
			'dialogs.disabledByRules' => ({required Object rules}) => '${rules}のルールに従うため無効',
			'dialogs.lookupDespiteAssistance.title' => 'オンラインで検索しますか？',
			'dialogs.lookupDespiteAssistance.body' => 'このオペレーションではアシストが無効になっています。すべてのQSOを検索すると、今回に限りQRZなどのオンラインサービスを使用します。',
			'dialogs.lookupDespiteAssistance.bodyRules' => ({required Object rules}) => 'このオペレーションでは、${rules}のルールに従うためアシストが無効になっています。すべてのQSOを検索すると、今回に限りQRZなどのオンラインサービスを使用します。',
			'dialogs.lookupDespiteAssistance.action' => 'オンラインで検索',
			'dialogs.notes' => 'ノート',
			'dialogs.deleteOperationTitle' => 'オペレーションを削除',
			'dialogs.purgeTestsTitle' => 'テストオペレーションを完全削除',
			'dialogs.purgeTestsBody' => 'これらのテストオペレーションとそのQSOを完全に削除します。この操作は元に戻せません。',
			'dialogs.purgeTestsLooseQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'さらに、どのオペレーションにも属さないテストコンタクトが${count}件あります。', ), 
			'dialogs.purgeTestsAction' => '完全削除',
			'dialogs.syncAllTitle' => 'このデバイスのログを置き換えますか？',
			'dialogs.syncAllBody' => ({required Object qsos}) => 'SYNCALLは、このデバイスの${qsos}をバックアップしてから消去し、アカウントのログをサーバーからもう一度ダウンロードします。バックアップはこのデバイスのデータベースに残ります。',
			'dialogs.syncAllUnsynced' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${n}件のQSOはまだ同期されていません。サーバーに届いていないため、消去すると二度と戻りません。', ), 
			'dialogs.syncAllAction' => '消去して再同期',
			'dialogs.receivedPurgesTitle' => '他のデバイスで削除されたテストオペレーション',
			'dialogs.receivedPurgesBody' => 'これらは別のデバイスでテストオペレーションとして削除されました。ここでも削除しますか？これらとそのQSOは完全に削除され、元に戻せません。',
			'dialogs.receivedPurgesAction' => '削除',
			'dialogs.callChange.invalidCallsign' => ({required Object call}) => '無効なコールサイン: ${call}',
			'dialogs.callChange.invalidCallsigns' => ({required Object calls}) => '無効なコールサイン: ${calls}',
			'dialogs.callChange.operatorSoFar' => ({required Object previous, required Object typed}) => 'これまでは${previous}が運用していました。新しいコンタクトには${typed}が記録されます。',
			'dialogs.callChange.operatorNoneSoFar' => ({required Object typed}) => 'これまでオペレーターは記録されていません。新しいコンタクトには${typed}が記録されます。',
			'dialogs.callChange.operatorSeveral' => ({required Object calls, required Object typed}) => 'このオペレーションにはすでに${calls}によるコンタクトがあります。${typed}は新しいコンタクトにのみ記録されます。',
			'dialogs.callChange.operatorRestamp' => ({required num count, required Object typed}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '記録済みの${count}件すべてのコンタクトのオペレーターとしても${typed}を記録する', ), 
			'dialogs.callChange.operatorSeveralStations' => '複数のステーションでオンエアする場合、オペレーターを個別に記録することには対応していません',
			'dialogs.callChange.contactsUnreadable' => 'このオペレーションのコンタクトを読み取れなかったため、ここでコールサインを変更しても、コンタクトの更新は提案されません',
			'dialogs.callChange.restampFailed' => ({required Object error}) => '記録済みのコンタクトを更新できなかったため、変更は行われませんでした: ${error}',
			'dialogs.callChange.restampShortfall' => ({required Object planned, required Object written}) => '${planned}件中${written}件のコンタクトを更新しました。残りはもうこのオペレーションにありません',
			'operation.deletedReadOnly' => 'このオペレーションは削除されています。記録や変更を行うには復元してください。',
			'operation.tabs.qsos' => ({required Object count}) => '${count} QSO',
			'operation.tabs.info' => 'Info',
			'operation.tabs.spots' => 'スポット',
			'operation.tabs.map' => '地図',
			'operation.tabs.qsosPlain' => 'QSO',
			'operation.tabs.clock' => '時計',
			'operation.tabs.weather' => '天気',
			'operation.tabs.website' => 'Webサイト',
			'operation.tabs.remoteScreen' => 'リモート画面',
			'operation.tabs.solar' => '太陽活動',
			'operation.tabs.radio' => '無線機',
			'operation.tabs.summaries' => 'オペレーション概要',
			'operation.positions.nobodyYet' => 'このオペレーションを共有している他の運用ポジションはまだありません。',
			'operation.positions.positionLabel' => ({required Object number}) => 'ポジション: ${number}',
			'operation.positions.operatorLabel' => ({required Object call}) => 'Op: ${call}',
			'operation.positions.unnamedPosition' => '別のポジション',
			'operation.positions.thisDevice' => '自局の運用ポジション',
			'operation.positions.nameIn' => ' @ ',
			'operation.positions.panelTitle' => 'ポジション',
			'operation.positions.panelDescription' => 'このオペレーションを共有している各運用ポジションが今記録している内容です。',
			'operation.deleteOperation' => 'オペレーションを削除',
			'operation.loggingControlsStale' => 'アクティビティのフィールドが最新でない可能性があります。オペレーションを開き直して更新してください',
			'operation.scoringQsos' => 'QSOのスコアを計算中',
			'operation.vfoKeysNoFrequency' => '基準になる周波数がありません。周波数を入力するか、無線機を接続してください',
			'operation.spotKeysNoneUp' => 'バンドの上側にこれ以上スポットはありません',
			'operation.spotKeysNoneDown' => 'バンドの下側にこれ以上スポットはありません',
			'operation.spotKeysNoMultUp' => 'バンドの上側にこれ以上新しいマルチプライヤーはありません',
			'operation.spotKeysNoMultDown' => 'バンドの下側にこれ以上新しいマルチプライヤーはありません',
			'operation.spotKeysWrappedUp' => 'バンドの下端に戻りました',
			'operation.spotKeysWrappedDown' => 'バンドの上端に戻りました',
			'operation.generalOperation' => 'ジェネラルオペレーション',
			'operation.lifecycle.paused' => '一時停止中',
			'operation.lifecycle.pausedFor' => ({required Object time}) => '一時停止中（${time}）',
			'operation.lifecycle.completed' => 'オペレーション完了',
			'operation.lifecycle.start' => '開始を記録',
			'operation.lifecycle.pause' => '一時停止',
			'operation.lifecycle.continueOperation' => '続行',
			'operation.lifecycle.restart' => '再開',
			'operation.lifecycle.exports' => 'エクスポート',
			'operation.lifecycle.end' => 'オペレーションを終了',
			'operation.lifecycle.moveFailed' => 'オペレーションの状態を変更できませんでした',
			'operation.lifecycle.started' => '開始',
			'operation.lifecycle.restarted' => '再開',
			'operation.lifecycle.restartedAfter' => ({required Object time, required Object name}) => '${time}後に${name}',
			'operation.lifecycle.finished' => '終了',
			'operation.lifecycle.finishedWith' => ({required Object name, required Object time, required Object qsos}) => '${name}、${time}で${qsos}',
			'operation.lifecycle.lastExportAgo' => ({required Object time}) => '最終エクスポート\n${time}',
			'operation.lifecycle.lastExportOn' => ({required Object date}) => '最終エクスポート\n${date}',
			'operation.lifecycle.justNow' => 'たった今',
			'operation.lifecycle.minutesAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${count}分前', ), 
			'operation.lifecycle.hoursAgo' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${count}時間前', ), 
			'operation.titleFor' => ({required Object value}) => '${value}向け',
			'operation.titleAt' => ({required Object value}) => '${value}にて',
			'operation.segmentNow' => ({required Object description}) => '現在: ${description}',
			'operation.testOperationSuffix' => 'テスト',
			'operation.menu.showRstFields' => 'RSTフィールドを表示',
			'operation.menu.showStateField' => '州フィールドを表示',
			'operation.menu.showGridField' => 'グリッドフィールドを表示',
			'operation.menu.showOptionalFields' => '任意のロギングフィールドを表示',
			'operation.menu.includeOurExchange' => 'ロギングフィールドに自局の交換情報を含める',
			'operation.menu.showDeletedQsos' => '削除したQSOを表示',
			'operation.menu.showDeletedOps' => '削除したオペレーションを表示',
			'operation.menu.showQsoNumbers' => 'QSO番号を表示',
			'operation.menu.lookupAllQsos' => 'すべてのQSOを検索',
			'operation.menu.loggingSettingsTitle' => 'ロギング設定',
			'operation.menu.actionsSection' => 'アクション',
			'operation.layout.title' => 'パネルを追加',
			'operation.layout.availableSection' => '利用可能なパネル',
			'operation.layout.panelSettings' => ({required Object panel}) => '${panel}の設定',
			'operation.layout.panelSettingsAction' => 'パネル設定',
			'operation.layout.panelImportFile' => 'ファイルからインポート…',
			'operation.layout.panelExportFile' => 'ファイルにエクスポート…',
			_ => null,
		} ?? switch (path) {
			'operation.layout.panelFileSaved' => ({required Object location}) => '${location}に保存しました',
			'operation.layout.panelFileFailed' => ({required Object error}) => 'ファイルを保存できませんでした: ${error}',
			'operation.layout.panelFileUnreadable' => ({required Object error}) => 'そのファイルを読み込めませんでした: ${error}',
			'operation.layout.panelImportFailed' => ({required Object panel}) => '${panel}はそのファイルを取り込めませんでした',
			'operation.layout.panelMenuFailed' => ({required Object panel, required Object entry}) => '${panel}は「${entry}」を実行できませんでした',
			'operation.layout.panelSettingsFailed' => ({required Object panel}) => '${panel}は設定を保存できませんでした',
			'operation.layout.viewName' => 'オペレーションビュー',
			'operation.layout.viewOptions' => 'ビューのレイアウトオプション',
			'operation.layout.viewTitleBuiltIn' => 'このビューはアプリに組み込まれており、名前も固定です',
			'operation.layout.resetOptions' => 'デフォルトに戻す',
			'operation.layout.removePane' => '削除',
			'operation.layout.resetPaneConfirm' => ({required Object panel}) => '${panel}をデフォルトに戻しますか？',
			'operation.layout.resetPaneConfirmBody' => 'タイトル、ヘッダー、サイズがデフォルトに戻ります。レイアウトの他の部分はそのままです。',
			'operation.layout.resetViewConfirm' => 'このビューをデフォルトのレイアウトに戻しますか？',
			'operation.layout.resetViewConfirmBody' => 'パネルはデフォルトの配置に戻り、ビューと各パネルのオプションもデフォルトに戻ります。',
			'operation.layout.paneOptionsTitle' => ({required Object panel}) => '${panel}のレイアウト設定',
			'operation.layout.paneTitle' => 'タイトル',
			'operation.layout.paneShowHeader' => 'ヘッダーを表示',
			'operation.layout.paneShowHeaderTabset' => 'このペインがグループを共有している間は常に表示されます。ヘッダーから他のペインに切り替えるためです',
			'operation.layout.paneInherit' => 'アプリと同じ',
			'operation.layout.searchHint' => 'パネルを検索',
			'operation.layout.noPanelsMatch' => '検索に一致するパネルはありません。',
			'operation.layout.nothingToAdd' => 'このビューには追加できるパネルがすでにすべてあります',
			'operation.layout.addPanel' => ({required Object panel}) => '${panel}を追加',
			'operation.layout.showPreview' => ({required Object panel}) => '${panel}をプレビュー',
			'operation.layout.missingExtension' => ({required Object name}) => '拡張機能「${name}」が見つかりません',
			'operation.layout.missingExtensionEnable' => '有効にする',
			'operation.layout.missingExtensionInstall' => 'インストール…',
			'operation.layout.missingExtensionWontRun' => 'このバージョンは動作しません。設定 › 拡張機能でアップデートしてください。',
			'operation.layout.missingExtensionUnavailable' => 'このアプリでは利用できません',
			'operation.layout.missingExtensionNotInCatalog' => 'カタログにありません',
			'operation.layout.missingExtensionCatalogUnreachable' => 'カタログに接続できませんでした。もう一度お試しください',
			'operation.layout.missingExtensionFailed' => 'うまくいきませんでした。もう一度お試しください',
			'operation.layout.previewUnavailable' => 'このパネルのプレビュー画像を表示できませんでした。',
			'operation.layout.nestedPaneTitle' => 'その他',
			'operation.layout.layouts.defaultName' => 'デフォルト',
			'operation.layout.layouts.untitledName' => ({required Object number}) => 'レイアウト${number}',
			'operation.layout.layouts.switcherLabel' => ({required Object name}) => 'レイアウト: ${name}',
			'operation.layout.layouts.menuNew' => '新規…',
			'operation.layout.layouts.menuExport' => 'エクスポート…',
			'operation.layout.layouts.menuImport' => 'インポート…',
			'operation.layout.layouts.menuTitle' => 'レイアウト',
			'operation.layout.layouts.newTitle' => '新しいレイアウト',
			'operation.layout.layouts.editTitle' => 'レイアウトを編集',
			'operation.layout.layouts.edit' => '編集',
			'operation.layout.layouts.duplicateCurrent' => '現在のレイアウトを複製',
			'operation.layout.layouts.startFromDefault' => 'デフォルトのレイアウトから始める',
			'operation.layout.layouts.nameLabel' => '名前',
			'operation.layout.layouts.descriptionLabel' => '説明',
			'operation.layout.layouts.create' => '作成',
			'operation.layout.layouts.leaveEditTitle' => ({required Object name}) => '「${name}」の変更を保存しますか？',
			'operation.layout.layouts.leaveEditBody' => 'このレイアウトには保存されていない変更があります。',
			'operation.layout.layouts.discard' => '破棄',
			'operation.layout.layouts.deleteTitle' => 'このレイアウトを削除しますか？',
			'operation.layout.layouts.deleteBody' => ({required Object name}) => 'レイアウト「${name}」を削除してもよろしいですか？',
			'operation.layout.layouts.exportTitle' => 'レイアウトをエクスポート',
			'operation.layout.layouts.exportPick' => 'エクスポートするパネル',
			'operation.layout.layouts.tabSet' => 'タブセット',
			'operation.layout.layouts.exportAction' => 'エクスポート',
			'operation.layout.layouts.exported' => ({required Object location}) => 'レイアウトを${location}に保存しました',
			'operation.layout.layouts.exportFailed' => ({required Object error}) => 'レイアウトをエクスポートできませんでした: ${error}',
			'operation.layout.layouts.importTitle' => 'レイアウトをインポート',
			'operation.layout.layouts.importFromOtherView' => ({required Object view}) => '${view}ビュー用に作られたレイアウトです。そのビューにしかないパネルは除外されます。',
			'operation.layout.layouts.viewHome' => 'ホーム',
			'operation.layout.layouts.viewOperation' => 'オペレーション',
			'operation.layout.layouts.viewLogs' => 'ログ',
			'operation.layout.layouts.viewChase' => 'チェイス',
			'operation.layout.layouts.importAsNew' => '新しいレイアウトとして',
			'operation.layout.layouts.importReplace' => 'このレイアウトと置き換え',
			'operation.layout.layouts.importAdd' => 'このレイアウトに追加',
			'operation.layout.layouts.importAddHint' => 'パネルは右側の新しい列に追加されます。',
			'operation.layout.layouts.importPick' => 'インポートするパネル',
			'operation.layout.layouts.importReplaceSettings' => 'ここで設定済みのパネルの設定を置き換える',
			'operation.layout.layouts.importAction' => 'インポート',
			'operation.layout.layouts.importUnreadable' => ({required Object filename, required Object problem}) => '${filename}はこのアプリで読み込めるレイアウトではありません: ${problem}',
			'operation.layout.layouts.problemNotYaml' => ({required Object line}) => 'テキストが有効なYAMLではありません（${line}行目）',
			'operation.layout.layouts.problemNotLayoutFile' => 'Ham2Kのレイアウトファイルではありません',
			'operation.layout.layouts.problemNewerVersion' => 'より新しいバージョンのアプリで作成されています',
			'operation.layout.layouts.problemNoArrangement' => '配置が含まれていません',
			'operation.layout.layouts.problemMalformed' => '一部がレイアウト形式に従っていません',
			'operation.layout.layouts.problemTooLarge' => '大きすぎます',
			'operation.layout.layouts.importPickerFailed' => ({required Object error}) => 'ファイルを開けませんでした: ${error}',
			'operation.layout.layouts.importFailed' => ({required Object error}) => 'レイアウトをインポートできませんでした: ${error}',
			'operation.layout.layouts.duplicateFailed' => ({required Object error}) => 'レイアウトをコピーできませんでした: ${error}',
			'operation.layout.layouts.importNothing' => 'パネルが選択されていないため、何もインポートされませんでした。',
			'operation.layout.layouts.importSkipped' => ({required Object panels}) => '除外: ${panels}',
			'operation.layout.layouts.importKeptPinned' => ({required Object panels}) => '${panels}は残しました。小画面用の配置に欠かせないためです。',
			'operation.layout.layouts.notOffered' => 'このビューでは利用できません',
			'operation.layout.layouts.alreadyPlaced' => 'すでにこのレイアウトにあります',
			'operation.layout.layouts.needsExtension' => ({required Object name}) => '${name}が必要です',
			'operation.layout.layouts.listRecoveredTitle' => 'レイアウト名を読み込めませんでした',
			'operation.layout.layouts.listRecoveredBody' => 'このビューのレイアウト一覧を読み込めませんでした。レイアウト自体はすべて残っており、名前の代わりに番号が付いています。',
			'operation.layout.editLayout' => 'レイアウトを編集',
			'operation.layout.editingLayout' => 'レイアウトを編集中',
			'operation.layout.editingLayoutShort' => '編集中',
			'operation.layout.revertLayout' => 'レイアウトの変更を破棄',
			'operation.layout.done' => '完了',
			'operation.layout.layoutUnreadableTitle' => 'レイアウトを読み込めませんでした',
			'operation.layout.layoutUnreadableBody' => '保存されたレイアウトを読み込めなかったため、代わりにデフォルトの配置を表示しています。このまま使うことを選ぶまで、元のレイアウトは上書きされません。',
			'operation.layout.layoutUnreadableAction' => 'このレイアウトを使用',
			'operation.layout.panelRenderFailed' => ({required Object panel}) => '${panel}を表示できませんでした',
			'operation.layout.panelOverCharacters' => ({required Object panel, required Object max}) => '${panel}を表示できませんでした: ${max}文字を超える内容が送られました',
			'operation.layout.panelOverElements' => ({required Object panel, required Object max}) => '${panel}を表示できませんでした: アートワークの要素が${max}個を超えています',
			'operation.layout.panelOverDepth' => ({required Object panel, required Object max}) => '${panel}を表示できませんでした: アートワークのネストが${max}階層を超えています',
			'operation.layout.panelNotArtwork' => ({required Object panel}) => '${panel}を表示できませんでした: アートワークが自己完結していません',
			'operation.layout.panelOverLayers' => ({required Object panel, required Object max}) => '${panel}を表示できませんでした: シーンのレイヤーが${max}個を超えています',
			'operation.layout.panelOverControls' => ({required Object panel, required Object max}) => '${panel}を表示できませんでした: シーンのコントロールが${max}個を超えています',
			'operation.layout.panelOverItems' => ({required Object panel, required Object max}) => '${panel}を表示できませんでした: シーンの一部で項目が${max}個を超えています',
			'operation.layout.panelOverStringLength' => ({required Object panel, required Object max}) => '${panel}を表示できませんでした: シーンの文字列が${max}文字を超えています',
			'operation.layout.panelOverLayoutDepth' => ({required Object panel, required Object max}) => '${panel}を表示できませんでした: レイアウトのネストが${max}階層を超えています',
			'operation.layout.panelRenderRetry' => '再試行',
			'operation.layout.panelActionFailed' => 'パネルの操作に失敗しました。もう一度お試しください。',
			'operation.layout.panels.loggingDescription' => 'ログと入力フィールド',
			'operation.layout.panels.infoDescription' => '交信中の相手局についてわかっている情報',
			'operation.layout.panels.infoTheme' => 'テーマ',
			'operation.layout.panels.infoThemeApp' => '自動',
			'operation.layout.panels.infoThemeGray' => 'グレー',
			'operation.layout.panels.infoThemeMuted' => '控えめ',
			'operation.layout.panels.infoThemeContrast' => 'コントラスト',
			'operation.layout.panels.infoThemeTeal' => 'ティール',
			'operation.layout.panels.infoChecklistStyle' => 'チェックリストのスタイル',
			'operation.layout.panels.infoHighlightPending' => '未交信を強調',
			'operation.layout.panels.infoHighlightWorked' => '交信済みを強調',
			'operation.layout.panels.spotsDescription' => 'DXクラスターとアクティビティプログラムからのスポット',
			'operation.layout.panels.mapDescription' => 'コンタクトの位置',
			'operation.layout.panels.summariesDescription' => 'オペレーションの統計とスコアを、選んだセクションと順序で表示',
			'operation.layout.panels.summariesSections' => 'セクションと順序',
			'operation.layout.panels.summariesDays' => '日ごと',
			'operation.layout.panels.summariesReset' => 'リストをリセット',
			'operation.layout.panels.summariesAllHidden' => 'すべてのセクションが非表示です。このパネルの設定で表示するものを選択してください。',
			'operation.layout.panels.clockDescription' => '任意のタイムゾーンの時計',
			'operation.layout.panels.clockFace' => '文字盤',
			'operation.layout.panels.clockFaceLcd' => 'LCD',
			'operation.layout.panels.clockFaceAnalog' => 'アナログ',
			'operation.layout.panels.clockZone' => 'タイムゾーン',
			'operation.layout.panels.clockZoneUtc' => 'UTC',
			'operation.layout.panels.clockZoneDevice' => 'このデバイス',
			'operation.layout.panels.clockShowSeconds' => '秒を表示',
			'operation.layout.panels.weatherDescription' => '運用場所の現在の天気と今後8時間の予報',
			'operation.layout.panels.weatherUseOperationLocation' => 'オペレーションの場所を使用',
			'operation.layout.panels.weatherLocation' => '場所',
			'operation.layout.panels.weatherLocationDescription' => 'グリッドスクエア（FN31pr）または緯度,経度。「オペレーションの場所を使用」がオンの間は無視されます。',
			'operation.layout.panels.weatherNoLocation' => '場所が設定されていません。このパネルの設定で場所を指定するか、場所が設定されたオペレーション内に配置してください。',
			'operation.layout.panels.weatherBadLocation' => ({required Object location}) => '場所「${location}」を読み取れませんでした。FN31prのようなグリッドスクエアか、42.36,-71.06のような形式で入力してください。',
			'operation.layout.panels.weatherUnreachable' => 'Open-Meteoに接続できませんでした。ネットワークに接続されていない可能性があります。まもなく再試行します。',
			'operation.layout.panels.weatherUnreadable' => 'Open-Meteoは応答しましたが、読み取れる内容ではありませんでした。まもなく再試行します。',
			'operation.layout.panels.weatherGusts' => ({required Object speed}) => '突風 ${speed}',
			'operation.layout.panels.panelAgeNow' => 'たった今',
			'operation.layout.panels.panelAgeMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${count}分前', ), 
			'operation.layout.panels.panelAgeHours' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${count}時間前', ), 
			'operation.layout.panels.weatherConditions.unknown' => '不明',
			'operation.layout.panels.weatherConditions.sunny' => '晴れ',
			'operation.layout.panels.weatherConditions.clear' => '快晴',
			'operation.layout.panels.weatherConditions.mainlySunny' => 'おおむね晴れ',
			'operation.layout.panels.weatherConditions.mainlyClear' => 'おおむね快晴',
			'operation.layout.panels.weatherConditions.partlyCloudy' => '晴れ時々曇り',
			'operation.layout.panels.weatherConditions.cloudy' => '曇り',
			'operation.layout.panels.weatherConditions.foggy' => '霧',
			'operation.layout.panels.weatherConditions.rimeFog' => '着氷性の霧',
			'operation.layout.panels.weatherConditions.lightDrizzle' => '弱い霧雨',
			'operation.layout.panels.weatherConditions.drizzle' => '霧雨',
			'operation.layout.panels.weatherConditions.heavyDrizzle' => '強い霧雨',
			'operation.layout.panels.weatherConditions.lightFreezingDrizzle' => '弱い着氷性の霧雨',
			'operation.layout.panels.weatherConditions.freezingDrizzle' => '着氷性の霧雨',
			'operation.layout.panels.weatherConditions.lightRain' => '弱い雨',
			'operation.layout.panels.weatherConditions.rain' => '雨',
			'operation.layout.panels.weatherConditions.heavyRain' => '強い雨',
			'operation.layout.panels.weatherConditions.lightFreezingRain' => '弱い着氷性の雨',
			'operation.layout.panels.weatherConditions.freezingRain' => '着氷性の雨',
			'operation.layout.panels.weatherConditions.lightSnow' => '弱い雪',
			'operation.layout.panels.weatherConditions.snow' => '雪',
			'operation.layout.panels.weatherConditions.heavySnow' => '大雪',
			'operation.layout.panels.weatherConditions.snowGrains' => '霧雪',
			'operation.layout.panels.weatherConditions.lightShowers' => '弱いにわか雨',
			'operation.layout.panels.weatherConditions.showers' => 'にわか雨',
			'operation.layout.panels.weatherConditions.heavyShowers' => '強いにわか雨',
			'operation.layout.panels.weatherConditions.lightSnowShowers' => '弱いにわか雪',
			'operation.layout.panels.weatherConditions.snowShowers' => 'にわか雪',
			'operation.layout.panels.weatherConditions.thunderstorm' => '雷雨',
			'operation.layout.panels.weatherConditions.lightThunderstormsWithHail' => 'ひょうを伴う弱い雷雨',
			'operation.layout.panels.weatherConditions.thunderstormWithHail' => 'ひょうを伴う雷雨',
			'operation.layout.panels.websiteDescription' => '任意のWebページをペインに表示',
			'operation.layout.panels.websiteUrl' => 'アドレス',
			'operation.layout.panels.websiteRefresh' => '更新',
			'operation.layout.panels.websiteRefreshNever' => 'しない',
			'operation.layout.panels.websiteRefresh1' => '1分ごと',
			'operation.layout.panels.websiteRefresh5' => '5分ごと',
			'operation.layout.panels.websiteRefresh15' => '15分ごと',
			'operation.layout.panels.websiteTitle' => 'パネル名',
			'operation.layout.panels.websiteRefreshNow' => '更新する',
			'operation.layout.panels.websiteNoUrl' => 'アドレスがまだありません。このパネルの設定を開いてページを選択してください。',
			'operation.layout.panels.websiteBadUrl' => 'Webアドレスではないようです。https:// で始まる必要があります',
			'operation.layout.panels.websiteNotHttps' => 'ここに表示できるのはhttps:// のアドレスのみです。',
			'operation.layout.panels.websiteUnsupported' => 'このシステムではパネルにWebページを表示できません。',
			'operation.layout.panels.websiteOpenExternally' => 'ブラウザーで開く',
			'operation.layout.panels.websiteLoadFailed' => ({required Object reason}) => 'ページを読み込めませんでした: ${reason}',
			'operation.layout.panels.websiteBack' => ({required Object site}) => '${site}に戻る',
			'operation.layout.panels.remoteScreenDescription' => '他のデバイスが共有している画面、アプリ、ウィンドウ。',
			'operation.layout.panels.remoteScreenTarget' => '画面',
			'operation.layout.panels.remoteScreenChoose' => '画面を選択…',
			'operation.layout.panels.remoteScreenPickerTitle' => '共有画面',
			'operation.layout.panels.remoteScreenPickerEmpty' => '画面を共有しているデバイスはありません。表示したいデバイスで、設定 → 他のデバイスの「画面とウィンドウを共有」をオンにしてください。',
			'operation.layout.panels.remoteScreenUnset' => '画面が選択されていません。このパネルの設定を開き、他のデバイスが共有している画面を選択してください。',
			'operation.layout.panels.remoteScreenConnecting' => '接続中…',
			'operation.layout.panels.remoteScreenPeerAway' => 'そのデバイスは現在接続されていません。',
			'operation.layout.panels.remoteScreenNotOffered' => 'そのデバイスはこの画面の共有を停止しました。',
			'operation.layout.panels.remoteScreenNoListener' => 'そのデバイスは接続を受け付けられません。ファイアウォールを確認してください。',
			'operation.layout.panels.remoteScreenNoLan' => '画面はローカルネットワーク経由でのみ共有され、Bluetoothでは共有されません。',
			'operation.layout.panels.remoteScreenRefused' => 'そのデバイスはこの画面の共有を拒否しました。',
			'operation.layout.panels.remoteScreenAdjust' => '表示を調整',
			'operation.layout.panels.remoteScreenDetail' => '画質',
			'operation.layout.panels.remoteScreenDetailStandard' => '標準',
			'operation.layout.panels.remoteScreenDetailHigh' => '高',
			'operation.layout.panels.remoteScreenDetailMaximum' => '最大',
			'operation.layout.panels.remoteScreenAdjustDone' => 'OK',
			'operation.layout.panels.remoteScreenZoomIn' => '拡大',
			'operation.layout.panels.remoteScreenZoomOut' => '縮小',
			'operation.layout.panels.remoteScreenStopped' => 'その画面またはウィンドウはもう表示されていません。',
			'operation.layout.panels.remoteScreenCaptureFailed' => 'そのデバイスはその画面をキャプチャできませんでした。画面収録の権限が必要な可能性があります。',
			'operation.layout.panels.remoteScreenNoAnswer' => 'そのデバイスは応答しませんでした。画面共有がオンになっていない可能性があります。',
			'operation.layout.panels.remoteScreenNoMedia' => '映像用の接続を開けませんでした。このデバイスのファイアウォールを確認してください。',
			'operation.layout.panels.remoteScreenWrongAddress' => 'そのデバイスは、別のネットワークアドレスから届いたため、映像用の接続を拒否しました。このデバイスが複数のネットワークに接続している場合は、1つだけを使用してください。',
			'operation.layout.panels.solarDescription' => '太陽活動と地磁気の状況、バンドごとの伝搬',
			'operation.layout.panels.solarUnreachable' => 'hamqsl.comに接続できませんでした。ネットワークに接続されていない可能性があります。まもなく再試行します。',
			'operation.layout.panels.solarUnreadable' => 'hamqsl.comは応答しましたが、使用できるデータではありませんでした。まもなく再試行します。',
			'operation.layout.panels.solarAIndex' => 'A',
			'operation.layout.panels.solarKIndex' => 'Kp',
			'operation.layout.panels.solarBandDay' => '昼',
			'operation.layout.panels.solarBandNight' => '夜',
			'operation.layout.panels.solarBandGood' => '良好',
			'operation.layout.panels.solarBandFair' => '普通',
			'operation.layout.panels.solarBandPoor' => '不良',
			'operation.layout.panels.solarSources' => ({required Object primary, required Object secondary}) => '出典: ${primary}、${secondary}',
			'operation.layout.panels.remoteScreenDegraded' => '接続が不安定です。フレームをスキップしています。',
			'operation.layout.panels.remoteScreenStalled' => 'フレームが届かなくなりました。この接続は遅すぎる可能性があります。',
			'operation.layout.panels.radioDescription' => 'CAT制御による無線機のフロントパネル（周波数、モード、出力）',
			'operation.layout.panels.radioStyle' => 'スタイル',
			'operation.layout.panels.radioStyleLcd' => 'LCD',
			'operation.layout.panels.radioStyleModern' => 'モダン',
			'operation.layout.panels.radioRadio' => '無線機',
			'operation.layout.panels.radioAutoNamed' => ({required Object name}) => 'VFO A — ${name}',
			'operation.layout.panels.radioAutoNone' => 'VFO A — 無線機が指定されていません',
			'operation.layout.panels.radioNoRadio' => '表示する無線機がありません。このパネルの設定で選択するか、ステーション設定で追加してください。',
			'operation.layout.panels.radioNotConfigured' => 'この無線機はまだ設定されていません。ステーション設定でポートまたはアドレスを選択してください。',
			'operation.layout.panels.radioNoFrequency' => '—',
			'operation.layout.panels.radioOff' => '無線機が接続されていません',
			'operation.layout.panels.radioWatts' => 'W',
			'operation.layout.panels.radioConnect' => 'この無線機を接続',
			'operation.layout.panels.radioDisconnect' => 'この無線機を切断',
			'operation.layout.panels.radioStopConnecting' => 'この無線機への接続を中止',
			'operation.layout.panels.radioStale' => 'データなし',
			'operation.layout.panels.radioTransmitting' => 'TX',
			'operation.layout.panels.radioSwr' => 'SWR',
			'operation.layout.panels.radioAlc' => 'ALC',
			'operation.layout.panels.radioComp' => 'COMP',
			'operation.layout.panels.radioVolts' => 'V',
			'operation.layout.panels.radioSwrHigh' => 'SWRが高い',
			'operation.layout.panels.rotatorNoRotator' => '表示するローテーターがありません。このパネルの設定で選択するか、ステーション設定で追加してください。',
			'operation.layout.panels.rotatorNoLocation' => '地図の中心にする場所がありません。このパネルの設定で指定してください。',
			'operation.layout.panels.rotatorDisconnected' => '切断',
			'operation.layout.panels.rotatorNoReading' => '—',
			'operation.layout.panels.rotatorNotResponding' => '応答なし',
			'operation.layout.panels.rotatorResetView' => '地図全体をもう一度表示',
			'operation.layout.panels.mapResetView' => 'パネル本来の表示に戻す',
			'operation.layout.panels.rotatorElevation' => ({required Object degrees}) => '仰角${degrees}°',
			'operation.layout.panels.rotatorNorth' => 'N',
			'operation.layout.panels.rotatorEast' => 'E',
			'operation.layout.panels.rotatorSouth' => 'S',
			'operation.layout.panels.rotatorWest' => 'W',
			'operation.layout.htmlPanelUnsupported' => 'このパネルにはWebビューが必要ですが、このプラットフォームでは提供されていません',
			'operation.layout.htmlPanelUnsupportedOnWeb' => 'このパネルにはWeb版では提供できないサンドボックスが必要です',
			'operation.export.title' => 'オペレーションのエクスポート',
			'operation.export.titleWithCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'オペレーションのエクスポート: ${n} QSO', ), 
			'operation.export.logTitle' => 'ログのエクスポート',
			'operation.export.chaseTitle' => 'チェイスのエクスポート',
			'operation.export.filesTitle' => 'ファイルのエクスポート',
			'operation.export.cloudSync' => 'Ham2Kクラウド同期',
			'operation.export.syncNow' => '今すぐ同期',
			'operation.export.syncOff' => '同期はオフです',
			'operation.export.syncFailed' => ({required Object error}) => '同期に失敗しました: ${error}',
			'operation.export.syncNotRun' => '同期は実行されませんでした。設定でHam2Kクラウド同期を確認してください。',
			'operation.export.syncedOperation' => 'オペレーションは同期済みです',
			'operation.export.unsyncedOperation' => 'オペレーションに未同期の変更があります',
			'operation.export.qsosInOperation' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '現在のオペレーションでのQSO数: ${n} QSO', ), 
			'operation.export.qsosToExport' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'エクスポート対象: ${n} QSO', ), 
			'operation.export.progressTitle' => 'エクスポート中',
			'operation.export.progressCount' => ({required num count, required Object n, required Object done}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${n}件中${done}件のQSO', ), 
			'operation.export.qsosSynced' => ({required Object total}) => '全${total}件のQSOが同期済み',
			'operation.export.qsosPending' => ({required Object total, required Object pending}) => '${total}件中${pending}件のQSOが同期保留中',
			'operation.export.eventsSynced' => ({required Object total}) => '${total}件のイベントマーカーが同期済み',
			'operation.export.eventsPending' => ({required Object total, required Object pending}) => '${total}件中${pending}件のイベントマーカーが保留中',
			'operation.export.loading' => 'エクスポートオプションを読み込み中…',
			'operation.export.noOptions' => '利用できるエクスポート形式がありません（拡張機能ランタイムがまだ起動中？）',
			'operation.export.nothingLogged' => 'エクスポートするものはまだありません。このオペレーションにはQSOがありません。',
			'operation.export.share' => '共有',
			'operation.export.saveFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${n}件のファイルを保存', ), 
			'operation.export.shareFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${n}件のファイルを共有', ), 
			'operation.export.exportFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${n}件のファイルをエクスポート', ), 
			'operation.export.downloadFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${n}件のファイルをダウンロード', ), 
			'operation.export.saveCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${n}件の結合ファイルを保存', ), 
			'operation.export.saveAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '全${n}件のファイルを保存', ), 
			'operation.export.shareCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${n}件の結合ファイルを共有', ), 
			'operation.export.shareAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '全${n}件のファイルを共有', ), 
			'operation.export.exportCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${n}件の結合ファイルをエクスポート', ), 
			'operation.export.exportAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '全${n}件のファイルをエクスポート', ), 
			'operation.export.downloadCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${n}件の結合ファイルをダウンロード', ), 
			'operation.export.downloadAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '全${n}件のファイルをダウンロード', ), 
			'operation.export.saveOne' => ({required Object name}) => '${name}を保存',
			'operation.export.shareOne' => ({required Object name}) => '${name}を共有',
			'operation.export.exportOne' => ({required Object name}) => '${name}をエクスポート',
			'operation.export.downloadOne' => ({required Object name}) => '${name}をダウンロード',
			'operation.export.stashFiles' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${n}件のファイルをスタッシュ', ), 
			'operation.export.stashCombined' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${n}件の結合ファイルをスタッシュ', ), 
			'operation.export.stashAll' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '全${n}件のファイルをスタッシュ', ), 
			'operation.export.settingsButton' => 'エクスポート設定',
			'operation.export.settingsTitle' => 'エクスポート設定',
			'operation.export.compactFileNames.title' => 'コンパクトファイル名を使用',
			'operation.export.compactFileNames.descriptionOn' => 'アップロード用の短いファイル名を使用しています（例: N0CALL@US-1234-20260727.adi）',
			'operation.export.compactFileNames.descriptionOff' => '読みやすいファイル名を使用しています（例: 2026-07-27 N0CALL at US-1234.adi）',
			'operation.export.includePrivateData.title' => '非公開情報を含める',
			'operation.export.includePrivateData.descriptionOn' => '名前、住所、メールアドレス、グリッドスクエア、ノートを含めています',
			'operation.export.includePrivateData.descriptionOff' => '名前、住所、メールアドレス、グリッドスクエア、ノートを除外しています',
			'operation.export.includePrivateData.note' => 'Full ADIF Exportには常にすべてが含まれます',
			'operation.export.resultTitle' => 'エクスポート完了',
			'operation.export.resultFailedTitle' => 'エクスポート失敗',
			'operation.export.resultPartialTitle' => 'エクスポート未完了',
			'operation.export.replaceTitle' => '既存のファイルを置き換えますか？',
			'operation.export.replace' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'このフォルダーにはすでに${count}件のファイルがあります: ${names}。置き換えますか？', ), 
			'operation.export.replaceConfirm' => '置き換える',
			'operation.export.notGenerated' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '次のファイルを作成できませんでした:', ), 
			'operation.export.saveSuccess' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${n}件のファイルを${path}にエクスポートしました', ), 
			'operation.export.saveSuccessNamed' => ({required num count, required Object n, required Object path}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${n}件のファイルをエクスポートしました: ${path}', ), 
			'operation.export.shareSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${n}件のファイルを共有しました', ), 
			'operation.export.downloadSuccess' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${n}件のファイルをダウンロードしました', ), 
			'operation.export.exportFailed' => ({required Object error}) => 'エクスポートに失敗しました: ${error}',
			'operation.export.stash.needsEmailTitle' => '先にメールアドレスを追加してください',
			'operation.export.stash.needsEmailBody' => 'Ham2K File Stashは、LoFiアカウントのメールアドレス宛てにファイルを送信します。stash.ham2k.netへのログインにもそのアドレスを使います。このアカウントにはまだ確認済みのメールアドレスがありません。設定 › クラウド同期で追加してください。',
			'operation.export.stash.openSyncSettings' => 'クラウド同期を開く',
			'operation.export.stash.replaceTitle' => '最近のスタッシュが置き換えられます',
			'operation.export.stash.replaceBody' => ({required Object name}) => '「${name}」を送信してから6時間経っておらず、まだダウンロードされていません。無料アカウントで一度に保持できるスタッシュは1つだけのため、今送信すると置き換えられます。',
			'operation.export.stash.replaceConfirm' => 'それでも送信',
			'operation.export.stash.failedTitle' => 'Ham2K File Stashに送信できませんでした',
			'operation.export.stash.sentTitle' => 'Ham2K File Stashに送信しました',
			'operation.export.stash.retrieve' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'ファイルは、任意のブラウザーで **[stash.ham2k.net](https://stash.ham2k.net)** にアクセスして取得できます。', ), 
			'operation.export.stash.mayHaveArrived' => 'スタッシュから応答がありません。ファイルは届いている可能性があります。再送信する前にstash.ham2k.netを確認してください',
			'operation.export.stash.notSent' => '未送信',
			'operation.export.stash.notArrived' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '次の${n}件のファイルは届きませんでした:', ), 
			'operation.export.stash.emailOffer' => 'また、ご希望であれば、直接リンクを記載したメールをお送りできます。',
			'operation.export.stash.emailMe' => 'リンクをメールで送信',
			'operation.export.stash.emailSent' => 'ダウンロードリンクをメールでお送りしました。',
			'operation.export.stash.emailFailed' => ({required Object error}) => 'メールを送信できませんでした: ${error}',
			'operation.export.stash.freeTier' => '無料アカウントでは一度に保持できるスタッシュは1つだけです。サブスクライバーは必要な数だけ保持できます。',
			'operation.export.stash.sentStatus' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${n}件のファイルをHam2K File Stash（stash.ham2k.net）に送信しました', ), 
			'operation.export.push.title' => '同期とサービスへの送信',
			'operation.export.push.pushOnlyTitle' => 'サービスへ送信',
			'operation.export.push.toSend' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '送信するQSO: ${n}件', ), 
			'operation.export.push.toDelete' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '削除: ${n}件', ), 
			'operation.export.push.toSendTo' => ({required num count, required Object destination, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${destination}へ送信するQSO: ${n}件', ), 
			'operation.export.push.allSent' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '全${n}件のQSOを送信済み', ), 
			'operation.export.push.allSentTo' => ({required num count, required Object n, required Object destination}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '全${n}件のQSOを${destination}に送信済み', ), 
			'operation.export.push.sentSoFar' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${n}件のQSOを送信済み', ), 
			'operation.export.push.nothingToSend' => '送信するものなし',
			'operation.export.push.done' => '完了',
			'operation.export.push.pending' => ({required Object count}) => '${count}件が保留中',
			'operation.export.push.completed' => ({required Object count}) => '${count}件が完了',
			'operation.export.push.button' => '送信',
			'operation.export.push.buttonFor' => ({required Object name}) => '送信: ${name}',
			'operation.export.push.progress' => ({required Object total, required Object done}) => '${total}件中${done}件を送信中…',
			'operation.export.push.failed' => ({required num count, required Object n, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${n}件が失敗しました。最初のエラー: ${error}', ), 
			'operation.export.push.pushFailed' => ({required Object error}) => '送信に失敗しました: ${error}',
			'operation.export.push.timedOut' => 'サービスからの応答に時間がかかりすぎたため、送信を中止しました。完了するにはもう一度送信してください。',
			'operation.export.push.loadFailed' => ({required Object error}) => 'サービスを確認できませんでした: ${error}',
			'operation.export.push.checkFailed' => '確認できませんでした',
			'operation.export.push.review' => '確認',
			'operation.export.push.reviewFor' => ({required Object name}) => '${name}が受け付けなかったQSOを確認',
			'operation.export.push.reviewNotKept' => '予期しない理由により、エラーやその他の問題の確認用リストを作成できませんでした。もう一度送信してお試しください。',
			'operation.spots.empty' => 'フィルターに一致するスポットはありません',
			'operation.spots.disabledNoLocal' => 'このオペレーションではスポットが無効で、手動入力のスポットもありません',
			'operation.spots.disabledLocalOff' => 'このオペレーションではスポットが無効です。設定 › スポッティングでローカルスポットを有効にしてください',
			'operation.spots.error' => ({required Object error}) => 'スポットの読み込みに失敗しました: ${error}',
			'operation.spots.unknownBand' => 'その他',
			'operation.spots.auto' => '自動',
			'operation.spots.autoValue' => ({required Object value}) => '自動（現在${value}）',
			'operation.spots.valueAuto' => ({required Object value}) => '${value}（自動）',
			'operation.spots.any' => 'すべて',
			'operation.spots.allBands' => 'すべてのバンド',
			'operation.spots.allModes' => 'すべてのモード',
			'operation.spots.phoneAndCw' => '電話とCW',
			'operation.spots.spotsCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${count}スポット', ), 
			'operation.spots.spotsCountFiltered' => ({required Object total, required Object count}) => '${total}件中${count}件のスポットを表示',
			'operation.spots.pendingUpdates' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '更新して${count}件の変更を表示', ), 
			'operation.spots.ageMinutes' => ({required Object minutes}) => '${minutes}分',
			'operation.spots.callsOfNote' => '注目のコール',
			'operation.spots.yourSpots' => '自局のスポット',
			'operation.spots.picks' => 'アシスタントのおすすめ',
			'operation.spots.hiddenByAssistants' => ({required num count, required Object names}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${names}により${count}件のスポットが非表示', ), 
			'operation.spots.showHidden' => '表示',
			'operation.spots.hideHidden' => '非表示',
			'operation.spots.allSpots' => 'すべてのスポット',
			'operation.spots.continents.af' => 'アフリカ',
			'operation.spots.continents.as' => 'アジア',
			'operation.spots.continents.eu' => 'ヨーロッパ',
			'operation.spots.continents.na' => '北アメリカ',
			'operation.spots.continents.oc' => 'オセアニア',
			'operation.spots.continents.sa' => '南アメリカ',
			'operation.spots.continents.an' => '南極',
			'operation.spots.filters.title' => 'スポットのフィルター',
			'operation.spots.filters.band' => 'バンド',
			'operation.spots.filters.mode' => 'モード',
			'operation.spots.filters.age' => '経過時間',
			'operation.spots.filters.sources' => 'ソース',
			'operation.spots.filters.continent' => '大陸',
			'operation.spots.filters.sorting' => '並び替え',
			'operation.spots.filters.sortByTime' => 'スポット時間順',
			'operation.spots.filters.sortByFrequency' => '周波数順',
			'operation.spots.filters.sortByWanted' => 'モストウォンテッド順',
			'operation.spots.filters.groupByBand' => 'バンドでグループ化',
			'operation.spots.filters.groupCallsWithNotes' => 'ノート付きコールをグループ化',
			'operation.spots.filters.alertingOnly' => 'アラート付きのスポットのみ',
			'operation.spots.filters.sourceNoReply' => '応答なし',
			'operation.spots.filters.sourceError' => 'エラー',
			'operation.spots.filters.sourceLocal' => 'ここで入力',
			'operation.spots.unavailableTitle' => 'スポットを利用できません',
			'operation.spots.unavailableText' => ({required Object sources}) => '${sources}が応答しませんでした。',
			'operation.spots.failedTitle' => 'スポットソースのエラー',
			'operation.spots.failedText' => ({required Object sources}) => '${sources}がエラーを返しました。',
			'operation.spots.slideLogIt' => 'ログに記録',
			'operation.spots.slideIgnore' => '無視',
			'operation.spots.slideRestore' => '元に戻す',
			'operation.spots.logConflict.title' => 'ロギングパネルは使用中です',
			'operation.spots.logConflict.editingBody' => '記録済みのコンタクトを編集中です。代わりにこのスポットを記録しますか？それとも戻って編集を完了しますか？',
			'operation.spots.logConflict.composingBody' => 'コンタクトの入力を始めています。代わりにこのスポットを記録しますか？それとも戻って入力を完了しますか？',
			'operation.spots.logConflict.goBack' => '戻る',
			'operation.spots.logConflict.clearAndLog' => 'クリアしてスポットを記録',
			'operation.import.integrationsTitle' => '連携',
			'operation.import.integrationSettingsButton' => ({required Object title}) => '${title}の設定',
			'operation.import.manageIntegrationExtensions' => '連携用の拡張機能を管理…',
			'operation.import.importAdifAction' => 'ADIFからQSOをインポート',
			'operation.import.protocolStatusReceiving' => 'データ受信中',
			'operation.import.protocolStatusNoData' => '最近データを受信していません',
			'operation.import.protocolBindError' => ({required Object error}) => '待ち受けを開始できませんでした: ${error}',
			'operation.import.protocolPortShared' => 'ポートは別のアプリが使用中です',
			'operation.import.captureFailed' => ({required Object error}) => '受信したQSOを保存できなかったため、再試行しています: ${error}',
			'operation.import.listenFor' => ({required Object program}) => '${program}を待ち受ける',
			'operation.import.listenerOffer' => ({required Object program}) => '拡張機能をインストールすると、${program}で記録したQSOを取り込めます',
			'operation.import.heardSectionTitle' => 'QSOを待ち受け中',
			'operation.import.senderThisComputer' => 'このパソコン',
			'operation.import.senderNetwork' => 'ネットワーク',
			'operation.import.senderNothingHeard' => 'まだ何もありません',
			'operation.import.senderComputer' => ({required Object name, required Object address}) => '${name}（${address}）',
			'operation.import.thisDeviceNoAddress' => '（このパソコンはネットワークに接続されていません）',
			'operation.import.senderApps' => ({required Object address, required Object apps}) => '${address}の${apps}',
			'operation.import.senderAppsThisComputer' => ({required Object apps}) => 'このパソコンの${apps}',
			'operation.import.senderAppsNetwork' => ({required Object apps}) => 'ネットワーク上の${apps}',
			'operation.import.senderAdded' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${count}件のQSOを追加しました', ), 
			'operation.import.senderWaiting' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${count}件のQSOが待機中', ), 
			'operation.import.senderAddToOperation' => 'オペレーションに追加',
			'operation.import.senderAddToChasing' => 'チェイスに追加',
			'operation.import.senderStopAdding' => '追加を停止',
			'operation.import.stationMismatch' => ({required Object call}) => '${call}として記録されています（このオペレーションのステーションではありません）',
			'operation.import.stationMismatchChasing' => ({required Object call}) => '${call}として記録されています（チェイス用のステーションではありません）',
			'operation.import.discardAction' => '破棄',
			'operation.import.waitingStatus' => ({required num count, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${programs}からの新しいQSO: ${count}件', ), 
			'operation.import.gapDialogTitle' => '以前に取り込んだものも含めますか？',
			'operation.import.gapDialogBody' => ({required Object count}) => 'データが途切れる前に、さらに${count}件のQSOが取り込まれています。それらも含めますか？',
			'operation.import.gapDialogRecentOnly' => '最近のものだけ',
			'operation.import.gapDialogIncludeAll' => ({required Object count}) => '${count}件すべてを含める',
			'map.outlineIssue.link' => '問題がありますか？',
			'map.outlineIssue.title' => '輪郭の問題を報告',
			'map.outlineIssue.reference' => '対象の輪郭',
			'map.outlineIssue.severity' => 'どの程度の問題ですか？',
			'map.outlineIssue.minor' => '軽微',
			'map.outlineIssue.major' => '重大',
			'map.outlineIssue.explanation' => '何が問題ですか？',
			'map.outlineIssue.explanationHint' => '輪郭のどこが、どう間違っているか',
			'map.outlineIssue.send' => '送信',
			'map.outlineIssue.sending' => '報告を送信しています。ありがとうございます',
			'map.outlineIssue.copy' => '報告をコピー',
			'map.outlineIssue.notSent' => '報告を送信できませんでした',
			'map.outlineIssue.copied' => '報告をコピーしました',
			'map.outlineIssue.notCopied' => '報告をコピーできませんでした',
			'map.outlinesDisclaimer' => '輪郭は参考用です。ご自身でも確認してください！',
			'map.outlinesCredit' => ({required Object sources}) => '輪郭: ${sources}',
			'map.boundariesCredit' => ({required Object sources}) => '境界: ${sources}',
			'map.facilitiesCredit' => ({required Object sources}) => '施設: ${sources}',
			'map.fullCredits' => 'データセットの全クレジット',
			'map.fewerCredits' => 'クレジットを減らす',
			'map.emptyState' => 'まだQSOの場所がありません。\nグリッドスクエア、州、国のあるQSOがここに表示されます。',
			'map.unavailable' => '現在、地図を利用できません。',
			'map.qthPopupTitle' => ({required Object grid}) => 'QTH: ${grid}',
			'map.distanceKm' => ({required Object distance}) => '${distance} km',
			'map.distanceMiles' => ({required Object distance}) => '${distance} mi',
			'map.flat' => '平面',
			'map.globe' => '地球儀',
			'map.zoomIn' => '拡大',
			'map.zoomOut' => '縮小',
			'map.resetNorth' => '北を上に戻す',
			'map.postcard.button' => 'オペレーションのポストカード',
			'map.postcard.title' => ({required Object title}) => '${title}のポストカード',
			'map.postcard.portrait' => '縦向き',
			'map.postcard.landscape' => '横向き',
			'map.postcard.square' => '正方形',
			'map.postcard.save' => '保存…',
			'map.postcard.download' => 'ダウンロード',
			'map.postcard.share' => '共有',
			'map.postcard.copy' => 'コピー',
			'map.postcard.copied' => 'クリップボードにコピーしました',
			'map.postcard.saved' => ({required Object path}) => '${path}に保存しました',
			'map.postcard.downloaded' => ({required Object name}) => '${name}をダウンロードしました',
			'map.postcard.savedMany' => ({required Object count, required Object path}) => '${count}枚の画像を${path}に保存しました',
			'map.postcard.savedFiles' => ({required Object names}) => '${names}を保存しました',
			'map.postcard.savePartial' => ({required Object error, required Object names}) => '${error}（${names}はすでに保存済みです）',
			_ => null,
		} ?? switch (path) {
			'map.postcard.savePartialFirst' => ({required num count, required Object error}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${error}（最初の${count}ページはすでに保存済みです）', ), 
			'map.postcard.saveToPhotos' => '「写真」に保存',
			'map.postcard.saveToGallery' => 'ギャラリーに保存',
			'map.postcard.saveToFiles' => '「ファイル」に保存…',
			'map.postcard.savedToPhotos' => '「写真」に保存しました',
			'map.postcard.savedManyToPhotos' => ({required Object count}) => '${count}枚の画像を「写真」に保存しました',
			'map.postcard.savedToGallery' => 'ギャラリーに保存しました',
			'map.postcard.savedManyToGallery' => ({required Object count}) => '${count}枚の画像をギャラリーに保存しました',
			'map.postcard.photosDenied' => 'このアプリの「写真」へのアクセスがオフになっています。「設定」で「写真の追加のみ」を許可してください',
			'map.postcard.photosRestricted' => 'このデバイスでは、スクリーンタイムまたはデバイスプロファイルによって「写真」への追加が制限されています',
			'map.postcard.downloadedMany' => ({required Object count}) => '${count}枚の画像をダウンロード中です。ブラウザーに確認を求められたら許可してください',
			'map.postcard.mapLeftOut' => '地図を読み込めなかったため、省略しました',
			'map.postcard.withMapLeftOut' => ({required Object outcome}) => '${outcome}（地図は読み込めなかったため省略しました）',
			'map.postcard.continued' => ({required Object title}) => '${title}（続き）',
			'map.postcard.previousPage' => '前のページ',
			'map.postcard.nextPage' => '次のページ',
			'map.postcard.pageOf' => ({required Object count, required Object page}) => '${count}ページ中${page}ページ目',
			'map.postcard.bandQsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${count} Q', ), 
			'map.postcard.options' => 'ポストカードのオプション',
			'map.postcard.bandLegend' => 'バンドの凡例を表示',
			'map.postcard.grayline' => 'グレーラインを表示',
			'map.postcard.sectionsAndOrder' => '概要のセクションと順序',
			'map.postcard.sectionDays' => '日ごと',
			'map.postcard.reset' => 'リセット',
			'map.postcard.failed' => ({required Object error}) => 'ポストカードを作成できませんでした: ${error}',
			'map.postcard.mapNotReady' => '地図の読み込みが完了しませんでした。接続を確認して、もう一度お試しください。',
			'map.postcard.saveFailed' => ({required Object error}) => 'ポストカードを保存できませんでした: ${error}',
			'map.postcard.copyFailed' => 'クリップボードに画像をコピーできませんでした。もう一度お試しください。',
			'map.postcard.shareFailed' => 'ポストカードを共有できませんでした。もう一度お試しください。',
			'map.postcard.fileName' => 'postcard',
			'mapsView.title' => '地図',
			'mapsView.searchHint' => '公園、山頂などを検索',
			'mapsView.activities' => 'アクティビティ',
			'mapsView.layers' => 'レイヤー',
			'mapsView.baseMap' => 'ベースマップ',
			'mapsView.satellite' => '衛星写真（Esri）',
			'mapsView.facilities' => '公園の施設',
			'mapsView.boundaries' => '境界',
			'mapsView.currentLocation' => '現在地',
			'mapsView.noMatches' => ({required Object text}) => '「${text}」に一致するものはありません',
			'mapsView.picksAt' => ({required num count, required Object where}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${where}の参照コード: ${count}件', ), 
			'mapsView.startOperation' => 'これらの参照コードでオペレーションを開始',
			'activitiesView.title' => 'アクティビティ',
			'activitiesView.activitiesCountZero' => 'アクティビティが選択されていません',
			'activitiesView.activitiesCountOne' => '1件のアクティビティ',
			'activitiesView.activitiesCountOther' => ({required Object count}) => '${count}件のアクティビティ',
			'activitiesView.empty' => 'まだアクティビティがありません。下の「候補と検索」から追加してください',
			'activitiesView.removeActivity' => '削除',
			'activitiesView.openReferenceLink' => ({required Object name}) => '${name}を開く',
			'activitiesView.editActivity' => 'アクティビティを編集',
			'activitiesView.chooseLocation' => '複数ある場所のうち、今いる場所を選択',
			'activitiesView.changeLocation' => ({required Object location}) => '現在の場所: ${location}。場所を変更',
			'activitiesView.pickedLocation' => ({required num count, required Object location}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${location}（${count}ヶ所中）', ), 
			'activitiesView.manageExtensions' => '拡張機能を管理',
			'activitiesView.manage' => '管理',
			'activitiesView.activitiesTitle1' => ({required Object first}) => 'アクティビティの種類: ${first}',
			'activitiesView.activitiesTitle2' => ({required Object first, required Object second}) => 'アクティビティの種類: ${first}と${second}',
			'activitiesView.activitiesTitleMore' => ({required Object first, required Object second, required Object more}) => 'アクティビティの種類: ${first}、${second}、さらに${more}件',
			'activitiesView.reference' => '参照コード',
			'activitiesView.invalidReference' => '無効',
			'activitiesView.duplicateReference' => '追加済み',
			'activitiesView.gpsOrReference.title' => 'どの場所を使用しますか？',
			'activitiesView.gpsOrReference.body' => ({required Object ref, required Object distance}) => 'GPSの位置情報は${ref}から${distance}離れています',
			'activitiesView.gpsOrReference.refBody' => ({required Object ref, required Object other, required Object distance}) => '${ref}は${other}から${distance}離れています',
			'activitiesView.gpsOrReference.gps' => 'GPSの位置情報',
			'activitiesView.gpsOrReference.currentGps' => '現在のGPS位置情報',
			'activitiesView.gpsOrReference.liveGps' => 'リアルタイムのGPS位置情報',
			'activitiesView.gpsOrReference.liveGpsNow' => ({required Object grid}) => '現在は${grid}、5分ごとに更新',
			'activitiesView.gpsOrReference.liveGpsFailed' => 'リアルタイムのGPS位置情報を変更できませんでした',
			'activitiesView.searchHint' => '名前、参照コードなどで検索…',
			'activitiesView.noSuggestions' => '一致なし',
			'activitiesView.noSuggestionsHint' => '上の欄で参照コードの名前または番号を検索してください',
			'activitiesView.noSuggestionsExample' => '（例: 「trail」や「4556」）',
			'activitiesView.allOptions' => 'アクティビティの種類',
			'activitiesView.determiningLocation' => '現在地を特定中…\n近くの参照コードを探すため、GPSの測位を待っています',
			'activitiesView.locationUnavailableTitle' => '位置情報を利用できません',
			'activitiesView.locationDeniedTitle' => '位置情報の権限が拒否されました',
			'activitiesView.locationBlockedTitle' => '位置情報の権限がブロックされています',
			'activitiesView.noNearbyReason' => '近くの参照コードを特定できません',
			'activitiesView.locationManualHint' => ({required Object icon}) => '${icon}をタップして場所を手動で入力するか、\n名前で参照コードを検索してください',
			'activitiesView.locationGrantAction' => '位置情報へのアクセスを許可',
			'activitiesView.locationSettingsAction' => '設定を開く',
			'activitiesView.locationSettingsUnavailable' => 'システム設定で位置情報へのアクセスを許可してください',
			'activitiesView.locationGrantRefused' => 'まだ位置情報を取得できません。システムに再度拒否されました',
			'activitiesView.searchUnavailableTitle' => 'アクティビティ検索を利用できません',
			'activitiesView.searchUnavailableReason' => 'アクティビティの拡張機能が検索に応答できませんでした。しばらくしてからもう一度お試しください。',
			'activitiesView.emptySheet' => '下の「候補と検索」から追加してください',
			'activitiesView.exports' => 'エクスポート',
			'activitiesView.exportLogs' => 'ログをエクスポート',
			'activitiesView.tools' => 'ツール',
			'activitiesView.toolsTitle' => 'オペレーションツール',
			'activitiesView.operationDetails' => 'オペレーション詳細',
			'activitiesView.share' => '共有',
			'activitiesView.shareOperation' => 'オペレーションを共有…',
			'activitiesView.sharingOperation' => '共有中…',
			'activitiesView.sharedOperation' => '共有オペレーション',
			'activitiesView.operatorTitle' => 'オペレーター',
			'activitiesView.joinCode' => '参加コード',
			'activitiesView.joinCodeHint' => '他の人はこのコードを使ってこのオペレーションに参加できます',
			'activitiesView.joinCodeNotSynced' => '未同期',
			'activitiesView.joinCodeWaiting' => 'このデバイスが同期されるとコードが届きます。',
			'activitiesView.newJoinCode' => '新しいコード',
			'activitiesView.copyJoinCode' => 'コードをコピー',
			'activitiesView.copiedJoinCode' => '参加コードをコピーしました',
			'activitiesView.sharingAutoAdmit' => '新しいリクエストをすべて「閲覧者」として承認',
			'activitiesView.sharingAutoAdmitOn' => '参加コードを知っている人は、確認なしで「閲覧者」として追加されます',
			'activitiesView.sharingAutoAdmitOff' => 'メンバーを1人ずつ手動で承認する必要があります',
			'activitiesView.shareFailed' => 'このオペレーションを共有できませんでした',
			'activitiesView.sharingRequests' => 'リクエスト',
			'activitiesView.sharingMembers' => 'メンバー',
			'activitiesView.sharingRemoved' => '削除済み',
			'activitiesView.sharingDevice' => ({required Object id}) => 'デバイス#${id}',
			'activitiesView.sharingDeviceNamed' => ({required Object id, required Object name}) => 'デバイス#${id} - ${name}',
			'activitiesView.sharingViewer' => '閲覧者',
			'activitiesView.sharingLogger' => '記録者',
			'activitiesView.sharingEditor' => '編集者',
			'activitiesView.sharingManager' => '管理者',
			'activitiesView.sharingDecline' => '拒否',
			'activitiesView.sharingRemove' => '削除',
			'activitiesView.sharingLetBackIn' => '参加を再許可',
			'activitiesView.sharingRefusedTitle' => 'メンバーは変更されていません',
			'activitiesView.sharingRefusedText' => 'このメンバーについての別の決定が先に行われました。',
			'activitiesView.archive' => 'アーカイブ',
			'activitiesView.deleteOperation' => 'オペレーションを削除',
			'activitiesView.undeleteOperation' => 'オペレーションを復元',
			'activitiesView.alreadySelected' => '選択済み',
			'activitiesView.selected' => '選択中',
			'activitiesView.pickPosition' => ({required Object index, required Object count}) => '${index} / ${count}',
			'activitiesView.previousPick' => '前の候補',
			'activitiesView.nextPick' => '次の候補',
			'activitiesView.retiredReference' => '廃止済み',
			'activitiesView.enableExtension' => ({required Object name}) => '${name}を有効化',
			'activitiesView.enableExtensionHint' => 'この拡張機能は検索に一致しますが、現在有効になっていません',
			'activitiesView.enableExtensionForRefHint' => 'この拡張機能はこのオペレーションの参照コードの1つを扱いますが、現在有効になっていません',
			'activitiesView.extensionNotRunning' => ({required Object name}) => '${name}は実行されていません',
			'activitiesView.extensionNotRunningHint' => 'この拡張機能は無効になっています。詳細は拡張機能の設定をご覧ください',
			'activitiesView.installExtension' => ({required Object name}) => '${name}をインストール',
			'activitiesView.installExtensionHint' => 'この拡張機能は検索に一致しますが、インストールされていません',
			'activitiesView.onlyCatalogMatches' => '一致なし\nカタログ内の一部の拡張機能には結果があるかもしれません。\n下の「アクティビティの種類」からインストールしてください。',
			'activitiesView.setupUnavailable' => 'このアクティビティの設定を読み込めませんでした。「管理」からもう一度お試しください',
			'activitiesView.controlsUnavailableTitle' => 'アクティビティの操作を利用できません',
			'activitiesView.controlsUnavailableReason' => '参照コードは安全に保存されていますが、現在は編集できません。',
			'activitiesView.controlsUnavailableRetry' => '再試行',
			'activitiesView.onlyDisabledMatches' => '一致なし\n利用可能な一部の拡張機能には結果があるかもしれません。\n下の「アクティビティの種類」で有効にしてください。',
			'activitiesView.onlyNotRunningMatches' => '一致なし\n結果があるかもしれない一部の拡張機能が実行されていません。\n下の「アクティビティの種類」をご覧ください。',
			'activitiesView.mapToggle' => '地図',
			'activitiesView.searchToggle' => '検索',
			'activitiesView.addToOperation' => 'オペレーションに追加',
			'activitiesView.addToOperationShort' => '追加',
			'activitiesView.mapEmptyState' => '地図に表示する結果がありません',
			'activitiesView.mapEmptyStateHint' => 'リストに戻るか、別のものを検索してください',
			'activitiesView.integrations' => '連携',
			'loggingControls.timeUtc' => '時刻（UTC）',
			'loggingControls.timeInvalid' => '時刻として認識できません: 0802または08:02のように入力してください',
			'loggingControls.dateInvalid' => '日付として認識できません: 2026-12-12または20261212のように入力してください',
			'loggingControls.date' => '日付',
			'loggingControls.now' => '現在',
			'loggingControls.manualTimeSettings' => '手動時刻',
			'loggingControls.manualTimeIncrement' => 'QSOごとの増分',
			'loggingControls.manualTimeIncrementNone' => 'なし',
			'loggingControls.manualTimeIncrementMinutes' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${count}分', ), 
			'loggingControls.frequency' => '周波数',
			'loggingControls.mode' => 'モード',
			'loggingControls.theirCall' => '相手のコール',
			'loggingControls.noteField' => 'ノート',
			'loggingControls.todoField' => 'To-do',
			'loggingControls.sent' => '送信',
			'loggingControls.rcvd' => '受信',
			'loggingControls.more' => 'もっと見る',
			'loggingControls.revert' => '元に戻す',
			'loggingControls.undoDelete' => '削除を元に戻す',
			'loggingControls.restore' => '復元',
			'loggingControls.wipe' => '消去',
			'loggingControls.undo' => '元に戻す',
			'loggingControls.pendingDeleteTapWarning' => 'このQSOを削除するには、もう一度ゴミ箱をタップしてください',
			'loggingControls.pendingDeleteClickWarning' => 'このQSOを削除するには、もう一度ゴミ箱をクリックしてください',
			'loggingControls.deletedQsoWarning' => '削除されたQSO',
			'loggingControls.pendingDeleteEventTapWarning' => ({required Object kind}) => 'この${kind}を削除するには、もう一度ゴミ箱をタップしてください',
			'loggingControls.pendingDeleteEventClickWarning' => ({required Object kind}) => 'この${kind}を削除するには、もう一度ゴミ箱をクリックしてください',
			'loggingControls.deletedEventWarning' => ({required Object kind}) => '削除された${kind}',
			'loggingControls.timeControl' => '時間',
			'loggingControls.radioControl' => '無線機',
			'loggingControls.powerControl' => 'パワー',
			'loggingControls.notesControl' => 'ノート',
			'loggingControls.operatorControl' => 'オペレーター',
			'loggingControls.operatorField' => 'オペレーター',
			'loggingControls.stationCallsOnAir' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'コール${count}件', ), 
			'loggingControls.editStationCalls' => 'リストを編集',
			'loggingControls.stationCallsTitle' => 'ステーションコールサイン',
			'loggingControls.stationCallsHint' => 'ここで追加したコールは、次のコンタクトから有効になります。ここでコールを削除しても、そのコールで記録済みのコンタクトはそのまま残ります。',
			'loggingControls.stationCallsAdd' => 'コールサインを追加',
			'loggingControls.stationCallsAddButton' => '追加',
			'loggingControls.stationCallsRemove' => ({required Object call}) => '${call}を削除',
			'loggingControls.stationSaveFailed' => ({required Object error}) => 'オペレーターまたはステーションコールを変更できませんでした: ${error}',
			'loggingControls.power' => 'パワー',
			'loggingControls.powerUnit' => 'W',
			'loggingControls.controlSettings' => 'ロギング操作',
			'loggingControls.spottingControl' => 'スポッティング',
			'loggingControls.spottingSelfControl' => 'セルフスポッティング',
			'loggingControls.spotSelfAt' => ({required Object freq}) => '${freq}でセルフスポット',
			'loggingControls.spotOtherAt' => ({required Object call, required Object freq}) => '${call}を${freq}でスポット',
			'loggingControls.spotTooLate' => ({required Object call}) => '${call}のスポットには遅すぎます',
			'loggingControls.spotNoFreq' => '最初に周波数を設定してください',
			'loggingControls.selfSpotDisabled' => 'セルフスポット無効',
			'loggingControls.spotComment' => 'コメント',
			'loggingControls.spottingAutoControl' => '自動再スポット',
			'loggingControls.spotAutoEvery' => ({required Object minutes}) => '${minutes} 分ごとに再スポット',
			'loggingControls.spotAutoNext' => ({required Object time}) => '${time}後に自動再スポット。停止しますか？',
			'loggingControls.spotAutoInMinutes' => ({required Object minutes}) => '${minutes}分後に自動',
			'loggingControls.spotAutoInSeconds' => ({required Object seconds}) => '${seconds}秒後に自動',
			'loggingControls.spotAutoInCount' => ({required Object seconds}) => '${seconds}後に自動',
			'loggingControls.spotAutoNotStarted' => '自動再スポットは開始されませんでした: スポットを送信できませんでした',
			'loggingControls.spotAutoMoved' => '自動再スポットは開始されませんでした: スポット中に周波数が変わりました',
			'loggingControls.spotAutoStopped' => '自動再スポットを停止しました',
			'loggingControls.spotAutoLeftFreq' => '自動再スポットを停止しました: 周波数が変わりました',
			'loggingControls.spotAutoNoFreq' => '自動再スポットを停止しました: 無線機から周波数を取得できません',
			'loggingControls.spotBusy' => '別のスポットをまだ送信中です',
			'loggingControls.bandOrFreqRequired' => '記録する前に周波数またはバンドを設定してください',
			'loggingControls.modeRequired' => '記録する前にモードを選択してください',
			'loggingControls.localSpotNeedsFrequency' => 'ローカルスポットには周波数が必要です',
			'loggingControls.localSpotNeedsLiveTime' => 'ローカルスポットは現在時刻のときにのみ作成されます',
			'loggingControls.localSpotsOff' => 'ローカルスポットは設定 › スポッティングでオフになっています',
			'loggingControls.incompleteExchange' => ({required Object fields}) => '${fields}を入力するか、コピーできなかった箇所に「?」を入れてください',
			'loggingControls.incompleteExchangeShift' => ({required Object fields}) => '${fields}を入力するか、コピーできなかった箇所に「?」を入れてください。Shift+Enterでそのまま記録します',
			'loggingControls.missingBand' => 'バンドなし',
			'loggingControls.missingMode' => 'モードなし',
			'loggingControls.saveFailed' => ({required Object error}) => '保存できませんでした: ${error}',
			'loggingControls.deleteFailed' => ({required Object error}) => '削除できませんでした: ${error}',
			'loggingControls.slideNotLogged' => ({required Object call, required Object reason}) => '${call}は記録されませんでした。${reason}',
			'loggingControls.slideNotLoggedPlain' => ({required Object call}) => '${call}は記録されませんでした',
			'loggingControls.slideNoCall' => 'スポットは記録されませんでした: コールサインがありません',
			'loggingControls.slideEditOpen' => '編集中のコンタクトがあります',
			'loggingControls.slideEntryInProgress' => 'ロギングパネルに入力中の内容があります',
			'loggingControls.info.noQsos' => 'まだQSOがありません…オンエアしましょう！',
			'loggingControls.info.qsoCountOne' => '1 QSO',
			'loggingControls.info.qsoCountOther' => ({required Object count}) => '${count} QSO',
			'loggingControls.info.qsosInTime' => ({required Object time, required Object count}) => '${time}で${count}',
			'loggingControls.info.ratePerHour' => ({required Object rate}) => '${rate} QSO/h',
			'loggingControls.info.rateWithSplit' => ({required Object rate, required Object paused, required Object active}) => '${rate}（休止${paused}、運用${active}）',
			'loggingControls.info.ratePerDay' => ({required Object rate}) => '${rate} QSO/日',
			'loggingControls.info.sinceLast' => ({required Object time}) => '最後から${time}',
			'loggingControls.info.ratePer10' => ({required Object rate}) => '最後の10件で${rate} Q/h',
			'loggingControls.info.ratePer100' => ({required Object rate}) => '最後の100件で${rate} Q/h',
			'loggingControls.info.distanceTo' => ({required Object distance}) => '${distance} →',
			'loggingControls.info.distanceBearingTo' => ({required Object distance, required Object bearing}) => '${distance}（${bearing}°）→',
			'loggingControls.info.distanceBearingsTo' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance}（${bearing}° / ${reverse}°）→',
			'loggingControls.info.distanceAway' => ({required Object distance}) => '${distance} 離れた所',
			'loggingControls.info.distanceBearingAway' => ({required Object distance, required Object bearing}) => '${distance}（${bearing}°）離れた所',
			'loggingControls.info.distanceBearingsAway' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance}（${bearing}° / ${reverse}°）離れた所',
			'loggingControls.info.noticeFromScorer' => ({required Object scorer, required Object notice}) => '${scorer}: ${notice}',
			'loggingControls.info.noticeDupe' => '重複！',
			'loggingControls.info.noticeNewBand' => '新しいバンド',
			'loggingControls.info.noticeNewMode' => '新しいモード',
			'loggingControls.info.noticeNewDXCC' => '新しいDXCC',
			'loggingControls.info.noticeNewState' => '新しい州',
			'loggingControls.info.noticeNewProvince' => '新しい都道府県',
			'loggingControls.info.noticeNewDay' => '新しい日',
			'loggingControls.info.noticeNewRef' => '新しい参照コード',
			'loggingControls.info.noticeNewMult' => '新しいマルチ',
			'loggingControls.info.noticeNewZone' => '新しいゾーン',
			'loggingControls.info.noticeInvalidMode' => 'モード違い',
			'loggingControls.info.noticeInvalidBand' => 'バンド違い',
			'loggingControls.info.noticeInvalidCategory' => '交信対象外',
			'loggingControls.info.noticeOverTime' => '時間超過',
			'loggingControls.info.noticeWorkedBefore' => '交信済み',
			'loggingControls.info.noticeNewPark' => '新しい公園',
			'loggingControls.info.noticeNewSection' => '新しいセクション',
			'loggingControls.info.noticeBonusStation' => 'ボーナス局！',
			'loggingControls.info.noticeMissingExchange' => '交換情報なし',
			'loggingControls.info.noticeInvalidExchange' => '交換情報が不正',
			'loggingControls.info.noticeUnknownEvent' => '不明なイベント',
			'loggingControls.info.noticeIncompleteCall' => 'コール不完全、得点対象外',
			'loggingControls.info.noticeOurGrid' => '自局のグリッドを設定',
			'loggingControls.info.noticeRareCounty' => 'レアな郡！',
			'loggingControls.info.noticeOurLocation' => '自局の郡を設定',
			'loggingControls.info.noticeShortGrid' => 'グリッドが短すぎます',
			'formChrome.untitled' => '（無題）',
			'formChrome.showMore' => 'さらに表示',
			'formChrome.showAll' => 'すべて表示',
			'formChrome.showFewer' => '表示を減らす',
			'formChrome.defaults' => 'デフォルト',
			'formChrome.search' => '検索',
			'formChrome.clear' => 'クリア',
			'formChrome.openPage' => 'ページを開く',
			'formChrome.connected' => '接続済み',
			'formChrome.notConnected' => '未接続',
			'formChrome.manage' => '管理',
			'formChrome.connect' => '接続',
			'formChrome.formTitle' => 'フォーム',
			'formChrome.addItem' => ({required Object label}) => '${label}を追加',
			'formChrome.editItem' => ({required Object label}) => '${label}を編集',
			'formChrome.multiselectStatus' => ({required Object total, required Object shown, required Object selected}) => '${total}件中${shown}件を表示（${selected}件を選択中）',
			'formChrome.validationError' => ({required Object error}) => '検証エラー: ${error}',
			'formChrome.transformationError' => ({required Object error}) => '変換エラー: ${error}',
			'formChrome.notANumber' => '数値ではありません',
			'formChrome.actionError' => ({required Object error}) => 'エラー: ${error}',
			'formChrome.removeItem' => '削除',
			'formChrome.deleteItemTitle' => ({required Object name}) => '${name}を削除しますか？',
			'formChrome.storageUnavailable' => 'ログイン情報を利用できません',
			'formChrome.notSaved' => '未保存: この変更を保存できませんでした',
			'qsoEditForm.title' => 'QSOを編集',
			'qsoEditForm.operatorCall' => 'オペレーター',
			'qsoEditForm.position' => 'ポジション',
			'qsoEditForm.ourGrid' => '自局のグリッド',
			'qsoEditForm.theirName' => '名前',
			'qsoEditForm.theirGrid' => 'グリッド',
			'qsoEditForm.theirState' => '州',
			'qsoEditForm.band' => 'バンド',
			'qsoEditForm.notes' => 'ノート',
			'qsoEditForm.sectionQso' => 'QSO',
			'qsoEditForm.sectionTheir' => '相手の情報',
			'qsoEditForm.sectionOur' => '自局の情報',
			'qsoEditForm.sectionNotes' => 'ノート',
			'qsoEditForm.theirCity' => '都市',
			'qsoEditForm.theirCounty' => '郡',
			'qsoEditForm.theirEntity' => 'エンティティ',
			'qsoEditForm.theirCqZone' => 'CQゾーン',
			'qsoEditForm.theirItuZone' => 'ITUゾーン',
			'qsoEditForm.theirArrlSection' => 'ARRLセクション',
			'qsoEditForm.theirLat' => '緯度',
			'qsoEditForm.theirLon' => '経度',
			'qsoEditForm.theirPower' => '相手のパワー',
			'qsoList.empty' => 'まだQSOがありません。誰かと交信しましょう！',
			'qsoList.bandOrModeWarning' => 'バンドとモードが正しいか確認してください',
			'qsoList.today' => '今日',
			'qsoList.yesterday' => '昨日',
			'qsoList.tomorrow' => '明日',
			'qsoList.find.menuItem' => ({required Object shortcut}) => 'ログ内を検索（${shortcut}）',
			'qsoList.find.menuItemNoShortcut' => 'ログ内を検索',
			'qsoList.find.hint' => 'QSO番号またはコールサイン',
			'qsoList.find.noMatches' => '一致なし',
			'qsoList.find.noOperationQsos' => 'このオペレーションにQSOはありません',
			'qsoList.find.noPeriodQsos' => 'この期間にQSOはありません',
			'qsoList.find.outsideQsosOne' => '現在のオペレーション以外でのQSO数: 1 QSO',
			'qsoList.find.outsideQsosOther' => ({required Object count}) => '現在のオペレーション以外でのQSO数: ${count} QSO',
			'qsoList.find.pastQsosOne' => '過去のQSO数: 1 QSO',
			'qsoList.find.pastQsosOther' => ({required Object count}) => '過去のQSO数: ${count} QSO',
			'loggingPanel.stats' => 'オペレーションの統計',
			'loggingPanel.scoring' => 'スコア',
			'loggingPanel.duplicates' => '重複',
			'fyi.swrAlert' => ({required Object swr}) => 'SWRが高い ${swr}',
			'fyi.swrWarning' => ({required Object swr}) => 'SWR ${swr}',
			'fyi.respotIn' => ({required Object seconds}) => '${seconds}秒後に再スポット',
			'fyi.spottedBy' => ({required Object spotter}) => '${spotter}がスポット',
			'fyi.spottedByOn' => ({required Object spotter, required Object freq}) => '${spotter}が${freq}でスポット',
			'fyi.run' => 'Run',
			'fyi.sp' => 'S&P',
			'callInfo.qrz' => 'QRZ',
			'callInfo.showImage' => '画像を表示',
			'callInfo.loadPhotoFrom' => ({required Object host}) => '${host}から写真を読み込む',
			'callInfo.imageUnavailable' => '写真を利用できません',
			'callInfo.photo' => '写真',
			'callInfo.notes' => 'ノート',
			'callInfo.distanceTo' => ({required Object distance}) => '${distance} →',
			'callInfo.distanceBearingTo' => ({required Object distance, required Object bearing}) => '${distance}（${bearing}°）→',
			'callInfo.distanceBearingsTo' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance}（${bearing}° / ${reverse}°）→',
			'callInfo.distanceAway' => ({required Object distance}) => '${distance} 離れた所',
			'callInfo.distanceBearingAway' => ({required Object distance, required Object bearing}) => '${distance}（${bearing}°）離れた所',
			'callInfo.distanceBearingsAway' => ({required Object distance, required Object bearing, required Object reverse}) => '${distance}（${bearing}° / ${reverse}°）離れた所',
			'callInfo.awayPortable' => 'ポータブル',
			'callInfo.awayMobile' => 'モービル',
			'callInfo.awayMaritimeMobile' => 'マリタイムモービル',
			'callInfo.awayAeronauticalMobile' => 'エアロノーティカルモービル',
			'callInfo.awayParachuteMobile' => 'パラシュートモービル',
			'callInfo.withAway' => ({required Object place, required Object away}) => '${place}（${away}）',
			'callInfo.thisOpCountOne' => '現在のオペレーションでのQSO数: 1 QSO',
			'callInfo.thisOpCountOther' => ({required Object count}) => '現在のオペレーションでのQSO数: ${count} QSO',
			'callInfo.otherOpsCountOne' => '他のオペレーションでのQSO数: 1 QSO',
			'callInfo.otherOpsCountOther' => ({required Object count}) => '他のオペレーションでのQSO数: ${count} QSO',
			'callInfo.andMore' => ({required Object count}) => '…さらに${count}件',
			'callInfo.withCall' => ({required Object call}) => '${call}と共に',
			'callInfo.fromOperation' => ({required Object where}) => '${where}から',
			'callInfo.history.last7days' => ({required Object n}) => '過去7日間: ${n}件',
			'callInfo.history.today' => ({required Object n}) => '今日: ${n}件',
			'callInfo.history.qsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${n} QSO', ), 
			'settings.title' => '設定',
			'settings.language' => '言語',
			'settings.languageSystem' => ({required Object language}) => 'システム設定に従う（${language}）',
			'settings.theme.title' => 'テーマモード',
			'settings.theme.system' => 'システム設定に従う',
			'settings.theme.light' => 'ライト',
			'settings.theme.dark' => 'ダーク',
			'settings.themeDescription.system' => 'システム設定に従っています',
			'settings.themeDescription.light' => '常にライトモード',
			'settings.themeDescription.dark' => '常にダークモード',
			'settings.fontScale' => 'フォントサイズ',
			'settings.fontScaleOpts.smallestMinusMinus' => '最小--',
			'settings.fontScaleOpts.smallestMinus' => '最小-',
			'settings.fontScaleOpts.smallest' => '最小',
			'settings.fontScaleOpts.smaller' => '小さい',
			'settings.fontScaleOpts.normal' => '標準',
			'settings.fontScaleOpts.larger' => '大きい',
			'settings.fontScaleOpts.largest' => '最大',
			'settings.fontScaleOpts.largestPlus' => '最大+',
			'settings.fontScaleOpts.largestPlusPlus' => '最大++',
			'settings.keepDeviceAwake.title' => '端末のスリープを無効化',
			'settings.keepDeviceAwake.descriptionOn' => 'ロギング画面の表示中と同期中はスリープを防止しています',
			'settings.keepDeviceAwake.descriptionOff' => '通常どおりスリープを許可しています',
			'settings.layoutDensity' => 'レイアウト密度',
			'settings.layoutDensityOpts.auto' => '自動',
			'settings.layoutDensityOpts.densest' => '最高密度',
			'settings.layoutDensityOpts.dense' => '高密度',
			'settings.layoutDensityOpts.normal' => '標準',
			'settings.layoutDensityOpts.sparse' => '低密度',
			'settings.layoutDensityOpts.sparsest' => '最低密度',
			'settings.layoutDensityClamped' => ({required Object effective}) => 'ウィンドウの高さが足りないため、${effective}を使用しています',
			'settings.layoutDensityAtLimit' => 'これが限界です',
			'settings.distanceUnits' => '距離の単位',
			'settings.distanceUnitsOpts.kilometers' => 'キロメートル',
			'settings.distanceUnitsOpts.miles' => 'マイル',
			'settings.userInterface' => 'ユーザーインターフェース',
			'settings.logging.title' => 'ロギング',
			'settings.logging.leftieMode.title' => '左利きモード',
			'settings.logging.leftieMode.descriptionOn' => '左利き用レイアウトを使用しています',
			'settings.logging.leftieMode.descriptionOff' => '右利き用レイアウトを使用しています',
			'settings.logging.countryFlags.title' => '国旗',
			'settings.logging.countryFlags.dx' => 'DXコンタクトのみ表示',
			'settings.logging.countryFlags.all' => 'すべてのコンタクトに国旗を表示',
			'settings.logging.countryFlags.none' => '国旗を表示しない',
			'settings.logging.countryFlagsDescription.dx' => 'DXコンタクトのみに国旗を表示しています',
			'settings.logging.countryFlagsDescription.all' => 'すべてのコンタクトに国旗を表示しています',
			'settings.logging.countryFlagsDescription.none' => '国旗を表示していません',
			'settings.logging.suggestDefaultOperator.title' => 'オペレーターを提案',
			'settings.logging.suggestDefaultOperator.descriptionOn' => '別のステーションコールサインで運用するオペレーションでは、自分のコールサインをオペレーターとして提案しています',
			'settings.logging.suggestDefaultOperator.descriptionOff' => '入力しない限り、オペレーターを空欄のままにしています',
			'settings.logging.showBearing.title' => '方位を表示',
			'settings.logging.showBearing.descriptionOn' => '局への推定方位を表示しています',
			'settings.logging.showBearing.descriptionOff' => '方位情報を表示していません',
			'settings.logging.showReverseBearing.title' => '逆方位も表示',
			'settings.logging.showReverseBearing.descriptionOn' => '局からの方位も「45° / 225°」のように表示しています',
			'settings.logging.showReverseBearing.descriptionOff' => '局への方位のみを表示しています',
			'settings.logging.swapLoggingFields.title' => 'ロギングフィールドの入れ替え',
			'settings.logging.swapLoggingFields.oursFirst' => '自局を先に',
			'settings.logging.swapLoggingFields.theirsFirst' => '相手局を先に',
			'settings.logging.swapLoggingFields.byStyle' => 'Run / S&Pに応じて',
			'settings.logging.swapLoggingFieldsDescription.oursFirst' => '常に自局のフィールドを先に表示しています',
			'settings.logging.swapLoggingFieldsDescription.theirsFirst' => '常に相手局のフィールドを先に表示しています',
			'settings.logging.swapLoggingFieldsDescription.byStyle' => '呼び回り（S&P）中は相手局のフィールドを先に表示しています',
			'settings.logging.trackOpStyle.title' => 'Run / S&Pの運用スタイルを追跡',
			'settings.logging.trackOpStyle.never' => '追跡しない',
			'settings.logging.trackOpStyle.keyer' => 'キーヤー使用時',
			'settings.logging.trackOpStyle.always' => '常に',
			'settings.logging.trackOpStyleDescription.never' => 'ランニングか呼び回り（S&P）かを追跡していません',
			'settings.logging.trackOpStyleDescription.keyer' => 'オペレーション中にメッセージを送出するか、自分でRunまたはS&Pを選ぶと追跡しています',
			'settings.logging.trackOpStyleDescription.always' => 'ランニングか呼び回り（S&P）かを追跡し、各コンタクトに記録しています',
			'settings.logging.alwaysShowStyle.title' => 'Run/S&Pインジケーターを常に表示',
			'settings.logging.alwaysShowStyle.descriptionOn' => 'ランニング中もS&P中も表示しています',
			'settings.logging.alwaysShowStyle.descriptionOff' => 'ランニング中のみ表示しています',
			'settings.logging.autoAdvanceFields.title' => 'フィールドの自動移動',
			'settings.logging.autoAdvanceFields.description' => '値をすべて入力すると自動で次のフィールドへ進みます（*印の付いた一部のフィールドのみ）',
			'settings.logging.defaultReport.title' => 'デフォルトレポート（電話）',
			'settings.logging.defaultReport.description' => 'SSB、FM、AMで送信または受信を空欄にした場合に使用します',
			'settings.logging.defaultReportCW.title' => 'デフォルトレポート（CWとデータ）',
			'settings.logging.defaultReportCW.description' => 'CW、RTTY、その他のデータモードで送信または受信を空欄にした場合に使用します',
			'settings.logging.invalidReport' => ({required Object example}) => 'レポートが不完全です: ${example}のように数字で入力してください',
			'settings.logging.defaultReportFT8.title' => 'デフォルトレポート（FT8と微弱信号モード）',
			'settings.logging.defaultReportFT8.description' => 'FT8、FT4、JS8、Q65、JT系モードで送信または受信を空欄にした場合に使用します',
			'settings.logging.numbersRow.title' => '数字行',
			'settings.logging.numbersRow.description' => 'ロギング中、キーボードの上に数字キーの行を表示します',
			'settings.logging.numbersRowExtra.title' => 'スラッシュとピリオドのキー',
			'settings.logging.numbersRowExtra.description' => '状況に応じたキーを追加します: コールサインでは「/」、数値では「.」',
			'settings.logging.numbersRowVibrate.title' => 'キーを押したときに振動',
			'settings.logging.numbersRowVibrate.description' => '数字キーをタップしたときの触覚フィードバック',
			'settings.logging.bands' => '優先バンド',
			'settings.logging.modes' => '優先モード',
			'settings.catServer.title' => 'CATサーバー',
			'settings.catServer.description' => '他のアプリ（WSJT-X、ログプログラムなど）がHam2K Power Logger経由で無線機を制御できるようにします。',
			'settings.catServer.protocol' => 'プロトコル',
			'settings.catServer.protocolOpts.off' => '無効',
			'settings.catServer.protocolOpts.rigctld' => 'Hamlib rigctld',
			'settings.catServer.protocolOpts.flrig' => 'flrig',
			'settings.catServer.protocolOpts.hrd' => 'Ham Radio Deluxe®',
			'settings.catServer.protocolOpts.n3fjp' => 'N3FJP',
			'settings.catServer.port' => 'ポート',
			'settings.catServer.openAccess' => 'オープンアクセス',
			'settings.catServer.openAccessOn' => 'ローカルネットワーク上のどのパソコンからでも接続できます。',
			'settings.catServer.openAccessOff' => 'このパソコン上のアプリのみ接続できます。',
			'settings.catServer.allowTransmit' => 'アプリからの送信を許可',
			'settings.catServer.allowTransmitOn' => ({required Object minutes}) => 'アプリは無線機のPTTを、1回につき最大${minutes}分までオンにできます。',
			'settings.catServer.allowTransmitOnNetwork' => ({required Object minutes}) => 'ローカルネットワーク上のどのパソコンのアプリも、無線機のPTTを1回につき最大${minutes}分までオンにできます。',
			'settings.catServer.allowTransmitOff' => 'アプリは無線機のPTTをオンにできません。VOXか、アプリ独自のPTT設定を使ってください。',
			'settings.catServer.allowTransmitUnsupported' => 'メインVFOの無線機はHam2K Power LoggerからPTTをオンにできないため、アプリはこの無線機で送信できません。',
			'settings.catServer.off' => 'オフ。',
			'settings.catServer.starting' => ({required Object protocol}) => '${protocol}、起動中…',
			'settings.catServer.listening' => ({required Object protocol, required Object port, required Object clients}) => '${protocol}、ポート${port}で待ち受け中。接続中のクライアント: ${clients}。',
			'settings.catServer.listeningNoRadio' => ({required Object protocol, required Object port}) => '${protocol}、ポート${port}で待ち受け中ですが、メインVFOの無線機が接続されていません。',
			'settings.catServer.failed' => ({required Object protocol, required Object port, required Object error}) => '${protocol}はポート${port}で待ち受けできません: ${error}',
			'settings.catServer.portInUse' => ({required Object protocol, required Object port}) => '${protocol}はポート${port}で待ち受けできません: 別のプログラム（多くの場合は${protocol}自体）が使用しています。そのプログラムを終了するか、別のポートを選択してください。',
			'settings.catServer.portDenied' => ({required Object protocol, required Object port}) => '${protocol}はポート${port}で待ち受けできません: このパソコンでは許可されていません。1024より大きいポートを選択してください。',
			'settings.catServer.stopped' => ({required Object protocol, required Object port}) => '${protocol}はポート${port}での待ち受けを停止しました。再試行中…',
			'settings.cluster.title' => 'DXクラスター',
			'settings.cluster.description' => '拡張機能がオペレーターとしてログインし、スポットの投稿と読み取りを行うサーバーです。',
			'settings.cluster.connect' => 'クラスターに接続',
			'settings.cluster.connectOn' => '拡張機能は必要なときにクラスターに接続します',
			'settings.cluster.connectOff' => 'クラスターには何も接続しません',
			'settings.cluster.nodeFilters' => 'クラスター側にフィルターを設定',
			'settings.cluster.nodeFiltersOn' => '拡張機能がクラスターから送られる内容を絞り込みます。他のクラスター用プログラムにも適用されます',
			'settings.cluster.nodeFiltersOff' => 'クラスターは、自分のコールに設定されているフィルターを通過したものをすべて送ります',
			'settings.cluster.console' => 'コンソールを表示',
			'settings.cluster.consoleDescription' => 'クラスターから送られる内容の表示と、コマンドの入力',
			'settings.cluster.consoleTitle' => 'クラスターコンソール',
			'settings.cluster.consoleConnect' => '接続',
			'settings.cluster.consoleDisconnect' => '切断',
			'settings.cluster.consoleCommand' => 'コマンド',
			'settings.cluster.consoleEmpty' => 'まだ何もありません。接続するか、拡張機能がクラスターを使うまでお待ちください。',
			'settings.cluster.consoleRetry' => ({required Object command}) => '再送信中: ${command}',
			'settings.cluster.consoleGaveUp' => ({required Object command, required Object reason}) => '未送信: ${command}（${reason}）',
			'settings.cluster.server' => 'クラスターサーバー',
			'settings.cluster.selectServer' => 'サーバーを選択',
			'settings.cluster.serverOther' => 'その他',
			'settings.cluster.serverOtherIncomplete' => ({required Object node}) => 'ホストが未入力のため、スポットは${node}に送られます',
			'settings.cluster.customHost' => 'サーバー',
			_ => null,
		} ?? switch (path) {
			'settings.cluster.customPort' => 'ポート',
			'settings.cluster.password' => 'パスワード',
			'settings.cluster.passwordDescription' => '必要な場合のみ',
			'settings.cluster.passwordStored' => ({required Object node}) => '${node}のパスワードは保存済みです',
			'settings.cluster.scrollback' => '保持する行数',
			'settings.cluster.scrollbackOpt' => ({required Object count}) => '${count}行',
			'settings.cluster.connection' => '接続',
			'settings.cluster.statusIdle' => '未接続。拡張機能が必要とするときに接続します。タップしてテストできます。',
			'settings.cluster.statusConnecting' => ({required Object node}) => '${node}に接続中…',
			'settings.cluster.statusConnected' => ({required Object call, required Object node}) => '${call}として${node}に接続済み。',
			'settings.cluster.statusFailed' => ({required Object node, required Object reason}) => '${node}に接続できませんでした: ${reason}',
			'settings.cluster.statusUnsupported' => 'Web版では利用できません。',
			'settings.cluster.statusOff' => 'オフ。使用するには「クラスターに接続」をオンにしてください。',
			'settings.cluster.errors.noCall' => 'ログインに使うオペレーターのコールサインがありません',
			'settings.cluster.errors.connectFailed' => 'ノードに到達できませんでした',
			'settings.cluster.errors.needsPassword' => 'ノードがパスワードを求めていますが、保存されていません',
			'settings.cluster.errors.loginFailed' => 'ノードがログインを受け付けませんでした',
			'settings.cluster.errors.disconnected' => 'ノードが接続を閉じました',
			'settings.cluster.errors.timeout' => 'ノードが応答しませんでした',
			'settings.cluster.errors.off' => '「クラスターに接続」がオフです',
			'settings.spotting.title' => 'スポッティング',
			'settings.spotting.respotInterval' => '自動再スポットの間隔',
			'settings.spotting.minutes' => ({required Object minutes}) => '${minutes}分',
			'settings.spotting.autoRespotByDefault' => 'デフォルトで自動再スポット',
			'settings.spotting.autoRespotByDefaultOn' => 'スポットを投稿すると、自動再スポッティングが有効になります',
			'settings.spotting.autoRespotByDefaultOff' => '自動再スポッティングを有効にするには手動の操作が必要です',
			'settings.spotting.pulseBeforeRespot' => '自動再スポットの前に点滅',
			'settings.spotting.pulseBeforeRespotOn' => ({required Object seconds}) => '再スポットの前の${seconds}秒間、スポッティングチップが青く点滅します',
			'settings.spotting.pulseBeforeRespotOff' => '自動再スポットの前に点滅しません',
			'settings.spotting.localSpots' => 'ローカルスポットを有効にする',
			'settings.spotting.localSpotsDescription' => '聞こえた局のコールをスポットリストに保存します',
			'settings.spotting.destinations' => '投稿先',
			'settings.spotting.destinationAll' => 'すべてのスポット',
			'settings.spotting.destinationQrvQrt' => 'QRVとQRTのみ',
			'settings.spotting.destinationExceptAuto' => '自動再スポット以外すべて',
			'settings.spotting.destinationNone' => 'スポットを投稿しない',
			'settings.radio.title' => 'CAT制御',
			'settings.radio.loggingAndCat' => 'ロギングとCAT',
			'settings.radio.tuningSection' => 'チューニング',
			'settings.radio.keyerSection' => 'キーヤー',
			'settings.radio.servicesSection' => 'サービス',
			'settings.radio.stationConfigurationSection' => 'ステーション設定',
			'settings.radio.moreSettings' => 'その他のステーション設定',
			'settings.radio.units.ms' => 'ms',
			'settings.radio.units.kHz' => 'kHz',
			'settings.radio.units.kHzPerSecond' => 'kHz/s',
			'settings.radio.units.hz' => 'Hz',
			'settings.radio.pttKey.title' => 'キーボードでPTTを操作',
			'settings.radio.pttKey.modes.off' => 'しない',
			'settings.radio.pttKey.modes.toggle' => 'トグル',
			'settings.radio.pttKey.modes.hold' => '押している間',
			'settings.radio.pttKey.descriptions.off' => 'キーボードではPTTをオンにしません。',
			'settings.radio.pttKey.descriptions.toggle' => '電話モードでは、PTTキーを押すとPTTがオンになり、もう一度押すとオフになります。1分経つと自動的にオフになります。',
			'settings.radio.pttKey.descriptions.hold' => '電話モードでは、PTTキーを押している間、最大1分間、無線機が送信します。',
			'settings.radio.pttKey.key' => 'PTTキー',
			'settings.radio.pttKey.pill' => 'TX',
			'settings.radio.pttKey.transmitting' => '送信中',
			'settings.radio.smartVfoSnap.title' => 'スマートVFOスナップ',
			'settings.radio.smartVfoSnap.descriptionOn' => 'ダイヤルを回し終えると、周波数を切りのよいステップに丸めています。電話モードのみ。',
			'settings.radio.smartVfoSnap.descriptionOff' => '合わせた周波数をそのまま保っています。',
			'settings.radio.snapDebounce.title' => 'スマートスナップ: 静止待ち時間',
			'settings.radio.snapDebounce.description' => '周波数を丸める前に、ダイヤルが止まっている必要のある時間です。短くするとすぐに反応し、長くするとゆっくり回す余裕ができます。',
			'settings.radio.snapLongMove.title' => 'スマートスナップ: 大きな移動',
			'settings.radio.snapLongMove.description' => 'これ以上動かすと、回し終わりがどれだけゆっくりでも、周波数をkHz単位に丸めます。',
			'settings.radio.snapMinMove.title' => 'スマートスナップ: 最小の移動',
			'settings.radio.snapMinMove.description' => 'これより小さく動かしたときは周波数を丸めないので、微調整はそのまま残ります。',
			'settings.radio.snapMinSpeed.title' => 'スマートスナップ: 最も遅い移動',
			'settings.radio.snapMinSpeed.description' => 'これより遅くダイヤルを回したときは、大きな移動でない限り周波数を丸めません。',
			'settings.radio.enterSends.pillOff' => 'ESMオフ',
			'settings.radio.enterSends.pillRun' => 'ESM Run',
			'settings.radio.enterSends.pillSp' => 'ESM S&P',
			'settings.radio.enterSends.field' => 'Enterでメッセージ送信',
			'settings.radio.enterSends.off' => 'オフ',
			'settings.radio.enterSends.run' => 'Run',
			'settings.radio.enterSends.sp' => 'S&P',
			'settings.radio.enterSends.semantics' => ({required Object state}) => 'Enterでメッセージ送信: ${state}。タップして変更。',
			'settings.radio.keyerSpeed.title' => 'キーヤー速度',
			'settings.radio.keyerSpeed.unit' => 'WPM',
			'settings.radio.keyerSpeed.pill' => ({required Object wpm}) => '${wpm} wpm',
			'settings.radio.cwMessages.title' => 'CWキーヤーメッセージ',
			'settings.radio.cwMessages.notSupported' => '現在の無線機はCWキーイングに対応していません',
			'settings.radio.cwMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.cwMessages.messageTitle' => ({required Object n}) => 'メッセージ${n}',
			'settings.radio.cwMessages.labelField' => 'ラベル',
			'settings.radio.cwMessages.labelKey' => ({required Object n}) => 'F${n}のラベル',
			'settings.radio.cwMessages.details' => '詳細',
			'settings.radio.cwMessages.empty' => '（空）',
			'settings.radio.cwMessages.sets' => 'メッセージセット',
			'settings.radio.cwMessages.setDefault' => 'デフォルト',
			'settings.radio.cwMessages.setPota' => 'POTA',
			'settings.radio.cwMessages.setEsm' => 'ESMメッセージ',
			'settings.radio.cwMessages.setSaved' => 'マイメッセージ',
			'settings.radio.cwMessages.setsTitle' => 'CWメッセージセット',
			'settings.radio.cwMessages.manageSets' => 'CWセットを管理…',
			'settings.radio.cwMessages.fileLabel' => 'Ham2K CWメッセージセット',
			'settings.radio.cwMessages.fileStem' => 'CWメッセージ',
			'settings.radio.cwMessages.repeat' => 'メッセージ1を繰り返す',
			'settings.radio.cwMessages.repeatShort' => 'M1を繰り返す',
			'settings.radio.cwMessages.cooldown' => '繰り返しまでの待ち時間',
			'settings.radio.cwMessages.cooldownSeconds' => ({required Object n}) => '${n}秒',
			'settings.radio.cwMessages.repeatWait' => '繰り返し中',
			'settings.radio.cwMessages.keyboard' => '入力して送信',
			'settings.radio.cwMessages.keyboardField' => '入力して送信',
			'settings.radio.cwMessages.help' => 'ヘルプ',
			'settings.radio.cwMessages.helpTitle' => 'CWメッセージの書き方',
			'settings.radio.cwMessages.helpIntro' => 'メッセージでは、次の値を使ったテンプレートが使えます:',
			'settings.radio.cwMessages.helpOpCall' => '自局のコールサイン',
			'settings.radio.cwMessages.helpQsoCall' => '相手のコールサイン（//スタックでは、記録されるコール）',
			'settings.radio.cwMessages.helpQsoFullCall' => '有効なコールがあれば相手のコールサイン。部分コールの場合は空欄',
			'settings.radio.cwMessages.helpQsoPartial' => '部分コール。完全で有効なコールがある場合は空欄',
			'settings.radio.cwMessages.helpQsoNextCall' => '//スタックで、次に記録対象として選択されるコール（完全で有効なコールがある場合）',
			'settings.radio.cwMessages.helpQsoNextPartial' => '//スタックで、現在のコンタクトを記録した後の次の部分コール',
			'settings.radio.cwMessages.helpQsoName' => '相手の名前（入力した値、なければ検索結果から）',
			'settings.radio.cwMessages.helpQsoState' => '相手の州（入力した値、なければ検索結果から）',
			'settings.radio.cwMessages.helpKeyerMsg' => 'メッセージ1の送信内容を、別のメッセージの中に入れます。メッセージ1〜8で使えます',
			'settings.radio.cwMessages.helpQsoRst' => '送信するレポート',
			'settings.radio.cwMessages.helpQsoSerial' => '自局のシリアル番号（番号を送るコンテストの場合）',
			'settings.radio.cwMessages.helpPad' => 'その桁数になるまでゼロで埋めます: 7は007として送信',
			'settings.radio.cwMessages.helpCut' => '略数字。0はT、9はN: 599は5NNとして送信',
			'settings.radio.cwMessages.helpCutDigits' => '略す数字を引用符で囲んで指定します。0はT、1はA、5はE、9はN',
			'settings.radio.cwMessages.helpFullExample' => '完全な例:',
			'settings.radio.cwMessages.helpExample' => 'W1AW 5NN TT7を送信',
			'settings.radio.cwMessages.helpEsmIntro' => '「Enterでメッセージ送信」がオンのときは、N1MMと同じように、Enterを押すとファンクションキーに割り当てたメッセージを送信します。ESMメッセージセットの初期内容は次のとおりです:',
			'settings.radio.cwMessages.helpEsmCq' => 'Run時、コールフィールドが空のままEnterを押すとCQを出します',
			'settings.radio.cwMessages.helpEsmExchange' => '自局の交換情報: Run時は相手のコールの後、S&P時は相手が応答した後',
			'settings.radio.cwMessages.helpEsmThanks' => 'コンタクトを記録した後のお礼: qsoは記録したコンタクト、nextはその次のコンタクト',
			'settings.radio.cwMessages.helpEsmMyCall' => 'S&P時、応答する相手局に送る自局のコール',
			'settings.radio.cwMessages.helpEsmHisCall' => 'Run時、自局の交換情報の前に送る相手のコール',
			'settings.radio.cwMessages.helpEsmAgain' => '相手の交換情報がまったく取れなかったときに聞き返します',
			'settings.radio.cwMessages.helpEsmStackThanks' => '//スタック用のおすすめF3: お礼を送ってから、スタックの次の局を呼んで自局の交換情報を送るか、部分コールを聞き返します（TU KR?）。残りがなければTUだけを送ります',
			'settings.radio.keyerControl.label' => 'キーヤー',
			'settings.radio.keyerControl.cw' => 'WPM',
			'settings.radio.keyerControl.cwSpeed' => ({required Object wpm}) => '${wpm} WPM',
			'settings.radio.keyerControl.voice' => 'ボイス',
			'settings.radio.voiceMessages.title' => '電話キーヤーメッセージ',
			'settings.radio.voiceMessages.notSupported' => '現在の無線機は電話メッセージに対応していません',
			'settings.radio.voiceMessages.key' => ({required Object n}) => 'M${n}',
			'settings.radio.voiceMessages.message' => ({required Object n}) => 'メッセージ${n}',
			'settings.radio.voiceMessages.messageTitle' => ({required Object n}) => 'ボイスメモリー${n}',
			'settings.radio.voiceMessages.labelField' => 'ラベル',
			'settings.radio.voiceMessages.labelKey' => ({required Object n}) => 'ボイスメモリー${n}のラベル',
			'settings.radio.voiceMessages.durationSeconds' => ({required Object n}) => '${n}秒',
			'settings.radio.voiceMessages.emptyOnRadio' => '空',
			'settings.radio.voiceMessages.notMeasured' => '長さ不明',
			'settings.radio.voiceMessages.recordButton' => '録音',
			'settings.radio.voiceMessages.stopButton' => '停止',
			'settings.radio.voiceMessages.repeat' => 'メッセージ1を繰り返す',
			'settings.radio.voiceMessages.recordHelpTitle' => ({required Object model}) => '${model}の注意点:',
			'settings.radio.voiceMessages.namedOnDevice' => ({required Object device}) => 'これらのメモリーは${device}の無線機にあります。名前と長さはそのデバイスのものです。',
			'settings.radio.voiceMessages.namedOnRadio' => '無線機に保存され、無線機の他のクライアントからも見えます。',
			'settings.radio.voiceMessages.recordHelpYaesuDvs' => '無線機に[REC]の表示が出るのを待ってから、PTTボタンを押したままメッセージを録音してください。余計なクリック音が入らないよう、PTTを離す前にこのアプリの「停止」ボタンを押して録音を終えてください。',
			'settings.radio.voiceMessages.recordHelpFt891' => '[REC]の表示が4回以上点滅するのを待ってから、PTTボタンを押したままメッセージを録音してください。余計なクリック音が入らないよう、PTTを離す前にこのアプリの「停止」ボタンを押して録音を終えてください。',
			'settings.radio.voiceMessages.recordHelpK3' => '声のピークでALCが5目盛り振れるようにMICゲインを調整します。REC（PTTではありません）をタップしてからM1〜M4をタップして話し、もう一度RECをタップして止めます。RECを長押しすると、無線機の2つのバンクが切り替わります。',
			'settings.radio.voiceMessages.pill' => 'ボイス',
			'settings.radio.voiceMessages.play' => ({required Object n}) => 'メモリー${n}を再生',
			'settings.radio.voiceMessages.stop' => '停止',
			'settings.radio.voiceMessages.record' => ({required Object n}) => 'メモリー${n}を録音',
			'settings.radio.voiceMessages.stopRecording' => '録音を停止',
			'settings.radio.voiceMessages.playing' => '再生中…',
			'settings.radio.voiceMessages.recording' => '録音中…',
			'settings.radio.voiceMessages.recordingMemory' => ({required Object label}) => '${label}を録音中',
			'settings.radio.voiceMessages.doubtful' => '無線機は再生しましたか？すぐにアイドル状態だと応答しました。',
			'settings.radio.voiceMessages.recordOnRadio' => 'メモリーは無線機本体で録音する必要があります。',
			'settings.radio.voiceMessages.sets' => 'メッセージセット',
			'settings.radio.voiceMessages.soundFilesSet' => 'このパソコン上のサウンドファイル',
			'settings.radio.voiceMessages.openFileButton' => 'ファイルを開く',
			'settings.radio.voiceMessages.deleteSetConfirm' => ({required Object name}) => '${name}とその録音を削除しますか？この操作は元に戻せません。',
			'settings.radio.voiceMessages.setsTitle' => 'ボイスメッセージセット',
			'settings.radio.voiceMessages.manageSets' => 'ボイスセットを管理…',
			'settings.radio.voiceMessages.fileLabel' => 'Ham2Kボイスメッセージセット',
			'settings.radio.voiceMessages.fileStem' => 'ボイスメッセージ',
			'settings.radio.voiceMessages.output' => '音声の出力先',
			'settings.radio.voiceMessages.outputFor' => ({required Object radio}) => '無線機${radio}の音声の出力先',
			'settings.radio.voiceMessages.input' => '録音元',
			'settings.radio.voiceMessages.outputRadio' => 'ネットワーク経由で無線機に送信',
			'settings.radio.voiceMessages.inputDefault' => 'システムのデフォルト',
			'settings.radio.voiceMessages.pickDevice' => 'サウンドデバイスを選択',
			'settings.radio.voiceMessages.deviceMissing' => ({required Object name}) => '${name}（未接続）',
			'settings.radio.voiceMessages.lead' => 'PTTオン後の遅延',
			'settings.radio.voiceMessages.tail' => 'PTTオフまでの遅延',
			'settings.radio.voiceMessages.millis' => ({required Object n}) => '${n} ms',
			'settings.radio.voiceMessages.listenButton' => '試聴',
			'settings.radio.voiceMessages.notRecorded' => '未録音',
			'settings.radio.voiceMessages.unplayable' => 'このファイルは再生できません',
			'settings.radio.voiceMessages.problemNoOutput' => 'メッセージを再生する前に、無線機に音声を送るサウンドデバイスを選択してください。',
			'settings.radio.voiceMessages.problemOutputMissing' => '無線機に音声を送るサウンドデバイスが接続されていません。',
			'settings.radio.voiceMessages.problemInputMissing' => '録音デバイスが接続されていません。',
			'settings.radio.voiceMessages.problemDeviceFailed' => 'サウンドデバイスを開けませんでした。',
			'settings.radio.voiceMessages.problemNotRecorded' => 'そのメッセージはまだ録音されていません。',
			'settings.radio.voiceMessages.problemRecordingSilent' => '録音デバイスが音を拾わなかったため、メッセージは元のままです。入力と、このアプリにマイクの使用が許可されているかを確認してください。',
			'settings.radio.voiceMessages.problemRadioAudioUnavailable' => '無線機は現在、アプリからの音声を受け付けていません。無線機とのネットワーク接続が必要です。',
			'settings.radio.voiceMessages.problemSourceRefused' => '無線機が送信音声をアプリに切り替えなかったため、メッセージを停止しました。アプリの音声を送信するように無線機を設定してください。',
			'settings.radio.voiceMessages.problemCannotKey' => 'この無線機はCATでPTTをオンにできないため、パソコンからメッセージを送り込めません。',
			'settings.radio.voiceMessages.problemUnplayable' => 'そのメッセージのファイルは、アプリが再生できるサウンドファイルではありません。WAV、FLAC、MP3のいずれかのファイルを使うか、録音し直してください。',
			'settings.radio.voiceMessages.problemRecordingFailed' => '録音が途中で切れたため、メッセージは元のままです。録音デバイスがまだ接続されているか、ディスクに空きがあるかを確認してください。',
			'settings.radio.voiceMessages.problemFileFailed' => '録音をメッセージの場所に保存できなかったため、メッセージは元のままです。',
			'settings.radio.voiceMessages.problemWordsMissing' => ({required Object words}) => 'そのメッセージには、まだ録音していない単語が必要です: ${words}。',
			'settings.radio.voiceMessages.problemTemplateFailed' => ({required Object error}) => 'そのメッセージのテンプレートに問題があります: ${error}',
			'settings.radio.voiceMessages.problemNoOperation' => '録音した単語で読み上げるメッセージは、読み上げる対象のコンタクトがあるオペレーションまたはチェイスの中で再生されます。',
			'settings.radio.voiceMessages.problemNothingSaid' => 'そのメッセージには、このコンタクトで読み上げる内容がありません。',
			'settings.radio.voiceMessages.templateField' => '録音した単語で読み上げる',
			'settings.radio.voiceMessages.templateHelp' => '空欄のままにすると録音を再生します。入力すると、録音した単語を使い、コンタクトごとに次の値を当てはめてメッセージを読み上げます:',
			'settings.radio.voiceMessages.help' => 'ヘルプ',
			'settings.radio.voiceMessages.helpTitle' => '録音した単語でメッセージを読み上げる',
			'settings.radio.voiceMessages.helpFullExample' => 'メッセージ全体の例:',
			'settings.radio.voiceMessages.helpExample' => '相手のコール、相手に送るレポート、そして「QSL?」の録音',
			'settings.radio.voiceMessages.playOnRadio' => '無線機で再生',
			'settings.radio.voiceMessages.templateHelpCall' => '相手のコール',
			'settings.radio.voiceMessages.templateHelpReport' => '相手に送るレポート',
			'settings.radio.voiceMessages.templateHelpMessage' => 'メッセージ2の録音を、そのまま再生',
			'settings.radio.voiceMessages.voiced' => '録音した単語で読み上げ',
			'settings.radio.voiceMessages.willSay' => ({required Object words}) => '読み上げ: ${words}',
			'settings.radio.voiceMessages.willSayMissing' => ({required Object words}) => '未録音: ${words}',
			'settings.radio.voiceMessages.previewNoOperation' => '読み上げる内容を確認するには、オペレーションを開いてください。',
			'settings.radio.voiceMessages.wordsDescription' => 'コールや数字などを自分の声で読み上げます。',
			'settings.radio.voiceWords.title' => '単語の録音',
			'settings.radio.voiceWords.callField' => '単語を録音するオペレーター',
			'settings.radio.voiceWords.intro' => '各単語や数字は、コールサインを言うときのように、続けて素早く3回録音します。長いフレーズは1回だけ録音します。録音は5つまで追加でき、メッセージではそれらを混ぜて使うので、毎回違った聞こえ方になります。',
			'settings.radio.voiceWords.recordAnother' => 'もう1つ録音',
			'settings.radio.voiceWords.reading' => ({required Object n}) => '録音${n}',
			'settings.radio.voiceWords.takeOpening' => ({required Object n}) => '最初のテイク${n}',
			'settings.radio.voiceWords.takeMiddle' => ({required Object n}) => '中間のテイク${n}',
			'settings.radio.voiceWords.takeClosing' => ({required Object n}) => '最後のテイク${n}',
			'settings.radio.voiceWords.deleteReading' => '録音を削除',
			'settings.radio.voiceWords.deleteReadingTitle' => ({required Object word}) => '「${word}」のこの録音を削除しますか？',
			'settings.radio.voiceWords.recordAll' => 'すべて録音',
			'settings.radio.voiceWords.deleteAll' => 'すべて削除',
			'settings.radio.voiceWords.deleteAllTitle' => ({required Object call}) => '${call}の録音をすべて削除しますか？',
			'settings.radio.voiceWords.recordAllIntro' => 'オンエアで言うときのようにそれぞれを読み上げてから、停止してください。言った単語が1つずつ再生されるので、採用して次に進むか、録音し直してください。',
			'settings.radio.voiceWords.recordAllSet' => ({required Object n, required Object total, required Object missing}) => 'セット${n}: ${total}件中${missing}件が未録音',
			'settings.radio.voiceWords.recordAllDone' => 'すべての単語で、各テイクが5つずつそろっています。',
			'settings.radio.voiceWords.reRecord' => '録音し直す（Backspace）',
			'settings.radio.voiceWords.acceptNext' => '次へ（スペース）',
			'settings.radio.voiceWords.recordSpace' => '録音（スペース）',
			'settings.radio.voiceWords.stopSpace' => '停止（スペース）',
			'settings.radio.voiceWords.skip' => 'スキップ',
			'settings.radio.voiceWords.splitWordCount' => 'すべての単語を見つけられませんでした。もう少しはっきりと、もう一度読み上げてください。',
			'settings.radio.voiceWords.recordingOne' => ({required Object word}) => '「${word} ${word} ${word}」と言ってから、「停止」を押してください。',
			'settings.radio.voiceWords.recordingOnce' => ({required Object words}) => '「${words}」と言ってから、「停止」を押してください。',
			'settings.radio.voiceWords.notRecorded' => '未録音',
			'settings.radio.voiceWords.addPhrase' => 'フレーズを追加',
			'settings.radio.voiceWords.phraseField' => 'フレーズ（メッセージに書くとおりに入力）',
			'settings.radio.voiceWords.deletePhrase' => 'フレーズを削除',
			'settings.radio.voiceWords.tryField' => '試しに読み上げる',
			'settings.radio.voiceWords.pauseLetters' => '文字間の間隔',
			'settings.radio.voiceWords.pauseWords' => '単語間の間隔',
			'settings.radio.voiceWords.pauseValue' => ({required Object ms}) => '${ms} ms',
			'settings.radio.voiceWords.speed' => '速度',
			'settings.radio.voiceWords.speedValue' => ({required Object speed}) => '${speed}×',
			'settings.radio.voiceWords.advancedSettings' => '詳細設定',
			'settings.radio.voiceWords.splitSilent' => '録音が無音です。',
			'settings.radio.voiceWords.splitNotThreeTakes' => '3回分のテイクを見つけられませんでした。単語を続けて3回言って、もう一度お試しください。',
			'settings.radio.voiceWords.splitLineCount' => '読み上げの中からすべての単語を見つけられませんでした。それぞれ3回ずつ、単語と単語の間で一息おいて読み上げてください。',
			'settings.radio.voiceWords.splitLinesTooClose' => '単語を区別できませんでした。単語と単語の間をもう少し長くあけてください。',
			'settings.radio.avoidZeroBeat.title' => 'スポットへのゼロインを避ける',
			'settings.radio.avoidZeroBeat.descriptionOn' => '無線機を接続しているときは、CWスポットから数Hzずらして周波数を合わせ、応答する全員が同じトーンで呼ばないようにしています。',
			'settings.radio.avoidZeroBeat.descriptionOff' => 'スポットされた周波数ちょうどに合わせています。',
			'settings.radio.zeroBeatRange.title' => 'ゼロイン: 回避範囲',
			'settings.radio.zeroBeatRange.description' => 'スポットされた周波数から上下どちらかにどれだけ離すかを指定します。オフセットがゼロ付近になることはありません。それではまたゼロインになってしまうためです。',
			'settings.help.title' => 'ヘルプとリソース',
			'settings.help.description' => 'コミュニティとサポート',
			'settings.help.forums' => 'Ham2K フォーラム',
			'settings.help.forumsDescription' => 'ヘルプを見つける、フィードバックを提供する、アイデアを議論する…',
			'settings.help.chat' => 'Ham2K チャット',
			'settings.help.chatDescription' => 'オンラインコミュニティのDiscordサーバー',
			'settings.help.youtube' => 'Ham2K YouTube',
			'settings.help.youtubeDescription' => 'ビデオとライブストリーム',
			'settings.help.instagram' => 'Ham2K Instagram',
			'settings.help.instagramDescription' => '写真はいくらあっても困りませんから…',
			'settings.help.bluesky' => 'Ham2K BlueSky',
			'settings.help.blueskyDescription' => '新着・更新情報についてフォローする',
			'settings.help.contact' => 'お問い合わせ',
			'settings.help.contactDescription' => 'help@ham2k.com、ただし先にフォーラムやチャットをお試しください！',
			'settings.exports.title' => 'エクスポートとインポート',
			'settings.exports.fileOptions' => 'ファイルのエクスポートオプション',
			'settings.exports.services' => 'サービス',
			'settings.exports.serviceAccount' => ({required Object account, required Object identity}) => '${account}: ${identity}',
			'settings.assistants.title' => 'アシスタント',
			'settings.assistants.on' => 'オペレーションを開いている間、見守っています',
			'settings.assistants.off' => 'オフ',
			'settings.assistants.connectedApps' => '接続アプリ',
			'settings.assistants.connectedAppsHint' => 'ClaudeやGeminiなど、このパソコン上のエージェントアプリは、許可を得たうえで、halo-mcpコマンドを通じてHam2K Power Loggerに接続できます。',
			'settings.assistants.setupCommand' => 'halo-mcpコマンド',
			'settings.assistants.setupClaudeCode' => 'Claude Codeに追加',
			'settings.assistants.setupOtherApps' => '別のエージェントアプリに追加',
			'settings.assistants.setupOtherAppsDescription' => 'Claude Desktop、Cursor、Gemini CLIなどが読み込むmcpServersエントリーをコピーします',
			'settings.assistants.setupCopied' => 'クリップボードにコピーしました',
			'settings.assistants.setupNoCommand' => 'このビルドのHam2K Power Loggerにはhalo-mcpコマンドが含まれていません。',
			'settings.assistants.setupMoveApp' => 'Ham2K Power Loggerは一時的な場所から実行されています。エージェントアプリを設定するには、アプリケーションフォルダーに移動してから、そこで開いてください。',
			'settings.assistants.connectedAppsPortInUse' => ({required Object port}) => '別のプログラムがポート${port}を使用しているか、システムが予約しているため、エージェントアプリは接続できません。',
			'settings.assistants.connectedAppsCannotListen' => ({required Object port}) => 'Ham2K Power Loggerがポート${port}で待ち受けできなかったため、エージェントアプリは接続できません。再試行を続けています。',
			'settings.assistants.appWatch' => '閲覧のみ',
			'settings.assistants.appChange' => '閲覧と変更',
			'settings.assistants.appRemove' => '削除',
			'settings.assistants.appConnected' => ({required Object access}) => '${access} · 現在接続中',
			'settings.assistants.appLauncher' => ({required Object name, required Object launcher}) => '${name}（${launcher}が起動）',
			'settings.agentLink.title' => ({required Object name}) => '${name}を許可しますか？',
			'settings.agentLink.body' => ({required Object name}) => '${name}がHam2K Power Loggerの使用を求めています。',
			'settings.agentLink.bodyLauncher' => ({required Object launcher, required Object name}) => '${launcher}が起動した${name}が、Ham2K Power Loggerの使用を求めています。',
			'settings.agentLink.watch' => '閲覧',
			'settings.agentLink.watchDetail' => 'オペレーションとそのQSO、スポット、無線機、機器の情報を読み取り、ロギング中の操作を見て、メッセージを表示します。',
			'settings.agentLink.change' => '変更',
			'settings.agentLink.changeDetail' => 'QSOの入力、スポットのマーク、無線機と機器の制御、設定とレイアウトの変更を行います。',
			'settings.agentLink.stoppedWaiting' => ({required Object name}) => '${name}は待機をやめました。許可すると、次に接続したときに利用できるようになります。',
			'settings.agentLink.warning' => '自分で起動したアプリだけを許可してください。名前はアプリ自身が名乗っているものです。許可した内容は、設定の「接続アプリ」で変更や削除ができます。',
			'settings.agentLink.deny' => '許可しない',
			'settings.agentLink.allow' => '許可',
			'settings.extensionSections.activities' => 'アクティビティ',
			'settings.extensionSections.hunting' => 'ハンティング',
			'settings.extensionSections.contests' => 'コンテスト',
			'settings.extensionSections.lookups' => '検索',
			'settings.extensionSections.dashboard' => 'ダッシュボード',
			'settings.map.title' => '地図',
			'settings.map.style.title' => '地図スタイル',
			'settings.map.showCallsigns.title' => 'コールサインを表示',
			'settings.map.showCallsigns.description' => '各コンタクトを、コールサイン入りのピル型ラベルにバンドの色で表示します',
			'settings.map.showGrayline.title' => 'グレーラインを表示',
			'settings.map.showGrayline.description' => '地球の夜の側を暗くし、薄明をグラデーションで表示します',
			'settings.map.movement.title' => '地図の動き',
			'settings.map.movement.zoomLine' => '現在のQSOのラインにズーム',
			'settings.map.movement.zoomLocation' => '現在のQSOの場所にズーム',
			'settings.map.movement.centerLine' => '現在のQSOのラインを中心に表示',
			'settings.map.movement.centerLocation' => '現在のQSOの場所を中心に表示',
			'settings.map.movement.none' => '地図の表示を変更しない',
			'settings.map.framing.title' => '地図の表示範囲',
			'settings.map.framing.allQsos' => 'すべてのQSOが収まるように表示',
			'settings.map.framing.country' => '自局の国が収まるように表示',
			'settings.map.framing.continent' => '自局の大陸が収まるように表示',
			'settings.map.framing.world' => '世界全体を表示',
			'settings.map.framing.none' => '地図の表示を変更しない',
			'settings.map.styleOpts.automatic' => '自動',
			'settings.map.styleOpts.liberty' => 'Liberty',
			'settings.map.styleOpts.bright' => 'Bright',
			'settings.map.styleOpts.positron' => 'Positron',
			'settings.map.styleOpts.voyager' => 'Voyager',
			'settings.map.styleOpts.darkMatter' => 'Dark Matter',
			'settings.integrations.title' => '連携',
			'settings.linkSenders.title' => '他のアプリからのリンク',
			'settings.linkSenders.unknownSender' => 'その他すべてのアプリ',
			'settings.linkSenders.allowed' => '許可済み',
			'settings.linkSenders.denied' => '拒否済み',
			'settings.linkSenders.remove' => '削除',
			'settings.privacy.title' => 'プライバシー',
			'settings.privacy.shareAppData.title' => 'アプリ使用データを共有',
			'settings.privacy.shareAppData.descriptionOn' => 'アプリの改善に役立てるため、使用状況、設定、クラッシュ、パフォーマンスデータを共有しています',
			'settings.privacy.shareAppData.descriptionOff' => 'アプリの使用データを非公開にしています。\nHam2Kチームはクラッシュやその他の問題を検出できません。',
			'settings.privacy.shareOpData.title' => 'オペレーションデータを共有',
			'settings.privacy.shareOpData.descriptionOn' => '一部のオペレーションデータを公開し、他のユーザーと共有しています',
			'settings.privacy.shareOpData.descriptionOff' => 'オペレーションデータを非公開にしています',
			'settings.privacy.privacyPolicy' => 'プライバシーポリシー',
			'settings.privacy.termsOfService' => '利用規約',
			'settings.operatorCall' => 'オペレーターのコールサイン',
			'settings.sync.title' => 'クラウド同期',
			'settings.sync.moreSettings' => 'その他の同期設定',
			'settings.sync.enable' => '同期を有効にする',
			'settings.sync.deviceKey' => 'デバイスキー',
			'settings.peers.title' => '他のデバイス',
			'settings.peers.enable' => '他のデバイスに接続',
			'settings.peers.enableDescription' => 'ローカルネットワーク経由で、オペレーション、ロギング、CAT、GPSを他のデバイスと共有できるようにします',
			'settings.peers.bleEnable' => 'Bluetoothで接続',
			'settings.peers.bleDescription' => 'ローカルネットワークがなくても、Bluetooth LEを使って接続します',
			'settings.peers.thisDevice' => 'このデバイス',
			'settings.peers.deviceName' => '名前',
			'settings.peers.deviceNameHint' => '他のデバイスに表示されるこのデバイスの名前',
			'settings.peers.pairedDevices' => 'リンク済みデバイス',
			'settings.peers.noPairedDevices' => 'まだリンク済みのデバイスがありません。リンクするには、このネットワーク上の別のデバイスでもこの設定をオンにしてください。',
			'settings.peers.deviceListProblem' => ({required Object error}) => 'リンク済みデバイスを読み込めません: ${error}',
			'settings.peers.nearby' => '近くのデバイス',
			'settings.peers.connected' => '接続済み',
			'settings.peers.viaBluetooth' => 'Bluetooth経由',
			'settings.peers.connecting' => '接続中…',
			'settings.peers.syncing' => '同期中…',
			'settings.peers.waitingForThem' => '相手のデバイスを待っています',
			'settings.peers.notConnected' => '未接続',
			'settings.peers.wantsToPair' => 'このオペレーションの共有を求めています',
			'settings.peers.allow' => '許可',
			'settings.peers.link' => 'リンク',
			'settings.peers.reject' => '拒否',
			'settings.peers.forget' => 'リンク解除',
			'settings.peers.forgetTitle' => ({required Object name}) => '${name}のリンクを解除しますか？',
			'settings.peers.forgetBody' => 'このデバイスとの同期が停止します。後でもう一度許可でき、記録済みのコンタクトはそのまま残ります。',
			'settings.peers.pairTitle' => ({required Object name}) => '${name}とリンク',
			'settings.peers.pairBody' => 'このデバイスはローカルネットワーク上にあり、接続を求めています。',
			'settings.peers.pairBodyBle' => 'このデバイスは近くにあり、Bluetooth LEでの接続を求めています。',
			'settings.peers.pairIdLabel' => 'デバイスID',
			'settings.peers.pairWarning' => '見覚えのあるデバイスとだけリンクしてください。このネットワーク上のデバイスなら、どれでもリクエストを送信できます。',
			'settings.peers.pairWarningBle' => '見覚えのあるデバイスとだけリンクしてください。近くにあるデバイスなら、どれでもリクエストを送信できます。',
			'settings.peers.problem' => ({required Object error}) => 'ローカルネットワークに接続できません: ${error}',
			'settings.peers.bleProblem' => ({required Object error}) => 'Bluetooth: ${error}',
			'settings.peers.statusConnected' => ({required Object device}) => '${device}に接続しました',
			'settings.peers.statusLost' => ({required Object device}) => '${device}との接続が切れました',
			'settings.peers.statusLeft' => ({required Object device}) => '${device}が退出しました',
			'settings.peers.contactsSkipped' => ({required num count, required Object device, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${device}からのコンタクト${formatted}件をここに保存できませんでした。ログの残りを同期できるよう、スキップしました。', ), 
			'settings.peers.statusPerma' => ({required Object linked, required Object connected}) => '他のデバイス: ${linked}台中${connected}台が接続済み',
			'settings.peers.screenEnable' => '画面とウィンドウを共有',
			'settings.peers.screenDescription' => '他のデバイスが、このパソコンの画面やウィンドウを表示できるようにします',
			'settings.peers.screenSources' => '画面とウィンドウ',
			'settings.peers.screenRefresh' => 'リストを更新',
			'settings.peers.screenUnsupportedPlatform' => 'このデバイスは画面を共有できません。共有できるのはmacOSで、他のデバイスが共有した画面はどのデバイスでも表示できます。',
			'settings.peers.screenUnsupportedVersion' => '画面の共有にはmacOS 12.3以降が必要です。このデバイスでも、他のデバイスが共有した画面は表示できます。',
			'settings.peers.screenNeedsPermission' => 'このアプリが画面を共有するには、macOSで画面収録を許可する必要があります。',
			'settings.peers.screenGrantPermission' => '権限をリクエスト',
			'settings.peers.screenRelaunchAfterGranting' => 'システム設定の「プライバシーとセキュリティ」→「画面収録」で許可してから、このアプリを終了して開き直してください。macOSは、次回の起動時にしかこの変更をアプリに伝えません。',
			'settings.peers.screenProblem' => ({required Object error}) => '画面共有: ${error}',
			'settings.peers.screenChooseTitle' => '共有する内容を選択',
			'settings.peers.screenChooseButton' => '共有する内容を選択…',
			'settings.peers.screenTabScreens' => '画面',
			'settings.peers.screenTabApps' => 'アプリ',
			'settings.peers.screenTabWindows' => 'ウィンドウ',
			'settings.peers.screenTabEmpty' => 'この種類のものは見つかりませんでした。',
			'settings.peers.screenSharedSummaryNone' => 'まだ何も選択されていません。',
			'settings.peers.screenThisDevice' => 'このデバイス',
			'settings.peers.screenSharedTo' => ({required Object devices}) => '${devices}に表示中',
			'settings.peers.screenSharedToNobody' => '表示されていません',
			'settings.peers.screenStopSharing' => ({required Object name}) => '${name}の共有を停止',
			'settings.developerMode' => '開発者モード',
			'settings.supporter.isSupporter' => ({required Object call}) => '${call} は Ham2K のサポーターです',
			'settings.supporter.couldBeSupporter' => ({required Object call}) => '${call} は Ham2K のサポーターになるかもしれません',
			'settings.supporter.contribute' => '支援する',
			'settings.supporter.badge' => ({required Object year}) => '${year}年サポーターバッジ',
			'settings.syncPanel.subscription' => 'サブスクリプション',
			'settings.syncPanel.subscribe' => '加入する',
			'settings.syncPanel.subscribeDescription' => '無料プランでは、直近7日分を2台のデバイス間で制限された速度で同期します。サブスクリプションに加入すると、すべてのオペレーションをすべてのデバイス間でフルスピードで同期します。',
			'settings.syncPanel.subscribed' => '加入済み',
			'settings.syncPanel.subscribedDescription' => 'ご加入ありがとうございます！すべてのデバイス間で、すべてがフルスピードで同期されます。タップして管理できます。',
			'settings.syncPanel.purchasePending' => 'ブラウザーで購入を完了してください。完了するとここに表示されます。',
			'settings.syncPanel.subscriptionRefused' => ({required Object error}) => '同期サーバーがサブスクリプションを受け付けませんでした: ${error}',
			'settings.syncPanel.purchaseUnavailable' => '購入は同期アカウントに登録されますが、そのアカウントに接続できませんでした。オンラインになってからもう一度お試しください。',
			'settings.syncPanel.manageUnavailable' => 'サブスクリプションの管理ページを現在開けません。スマートフォンで購入したものは、そのスマートフォンのアプリストアで管理します。',
			'settings.syncPanel.configuration' => '同期設定',
			'settings.syncPanel.enableTitle' => 'Ham2K Log Filerと同期',
			'settings.syncPanel.enabledDescription' => 'ログをバックアップし、デバイス間で同期しています',
			'settings.syncPanel.disabledDescription' => 'オフ、このデバイスにのみ保存しています',
			'settings.syncPanel.syncing' => '同期中',
			'settings.syncPanel.account' => 'アカウント',
			'settings.syncPanel.refresh' => '更新',
			'settings.syncPanel.switchAccounts' => 'アカウントを切り替え',
			'settings.syncPanel.switchAccountsDescription' => 'QRコードまたはメールで、このデバイスを別のアカウントにリンクします',
			'settings.syncPanel.connectionRequests' => '接続リクエスト',
			'settings.syncPanel.connectionRequestsDescription' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${n}台のデバイスがこのアカウントへの参加を待っています', ), 
			'settings.syncPanel.accountEmailTitle' => 'アカウントのメールアドレス',
			'settings.syncPanel.accountEmailSent' => ({required Object email}) => '${email}に確認メールを送信しました。メール内のリンクを開いて変更を完了してください。',
			'settings.syncPanel.resendConfirmation' => '確認メールを再送信',
			'settings.syncPanel.resendConfirmationDescription' => ({required Object email}) => '${email}の確認待ち',
			'settings.syncPanel.accountEmailResent' => ({required Object email}) => '${email}に再送信しました。',
			'settings.syncPanel.deviceLinked' => 'そのデバイスはこのアカウントにリンクされました。',
			'settings.syncPanel.checking' => '確認中…',
			'settings.syncPanel.notLinked' => 'まだリンクされていません',
			'settings.syncPanel.linkedAccount' => ({required Object account, required Object id}) => '${account}（#${id}）',
			'settings.syncPanel.replaceDialogTitle' => 'ローカルデータを置き換えますか？',
			'settings.syncPanel.countOperations' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${n}件のオペレーション', ), 
			'settings.syncPanel.countQsos' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${n} QSO', ), 
			'settings.syncPanel.counts' => '同期データ',
			'settings.syncPanel.countsLocal' => ({required Object qsos, required Object operations}) => 'このデバイス: ${qsos} · ${operations}',
			'settings.syncPanel.countsPending' => ({required Object items}) => 'アップロード待ち: ${items}',
			'settings.syncPanel.countsServer' => ({required Object qsos, required Object operations}) => 'サーバー: ${qsos} · ${operations}',
			'settings.syncPanel.countsLocalChecking' => 'このデバイス: 確認中…',
			'settings.syncPanel.countsServerChecking' => 'サーバー: 確認中…',
			'settings.syncPanel.countsServerUnavailable' => 'サーバー: 利用不可',
			'settings.syncPanel.replaceDialogBody' => ({required Object operations, required Object qsos}) => 'このデバイスの${operations}と${qsos}をバックアップしてから消去し、代わりにアカウントのデータをダウンロードします。バックアップはこのデバイスのデータベースに残ります。',
			'settings.syncPanel.replace' => '置き換える',
			'settings.syncPanel.pendingBannerTitle' => '新しいHam2K Log Filerアカウントを検出しました',
			'settings.syncPanel.pendingBannerBody' => 'このデバイスにある既存のオペレーションとQSOを残してアカウントに結合するか、アカウントのデータで置き換えてください（どちらの場合も、バックアップはこのデバイスに残ります）。',
			'settings.syncPanel.combine' => '結合',
			'settings.syncPanel.authIssueTitle' => '同期の接続ができません',
			'settings.syncPanel.authIssueText' => 'Ham2K Log Filerがこのデバイスを拒否し続けています。同期設定でコールサインを確認してください。',
			'settings.syncPanel.stuckTitle' => ({required Object time}) => '${time}以降、ログがバックアップされていません',
			'settings.syncPanel.stuckText' => '同期の失敗が続いています。記録した内容は、同期できるまでこのデバイスだけに保存されます。',
			'settings.syncPanel.openSettings' => '同期設定を開く',
			'settings.accounts.title' => 'アカウント、サービス、データソース',
			'settings.accounts.none' => 'アカウントを使う有効な拡張機能はありません',
			'settings.accounts.notConfigured' => '未設定',
			'settings.accounts.connected' => '接続済み',
			'settings.accounts.cancelLogin' => 'ログインをキャンセル',
			'settings.accounts.openInBrowser' => 'ブラウザーで開く',
			'settings.accounts.loggedInAs' => ({required Object identity}) => '${identity}としてログイン中',
			'settings.accounts.pressSaveToKeep' => 'このアカウントの接続を保持するには、「保存」を押してください。',
			'settings.accounts.connectedTo' => ({required Object label}) => '${label}に接続済み',
			'settings.accounts.connect' => '接続',
			'settings.accounts.signsInAt' => ({required Object extension, required Object host}) => '${extension}用に${host}でログインします',
			'settings.accounts.oauthClientRegisteredTo' => ({required Object owner, required Object extension}) => 'このログインは${owner}に登録されているため、${extension}では使用できません',
			'settings.accounts.oauthAnsweredByAnother' => ({required Object extension}) => '${extension}のログインに別のサービスが応答したため、中止されました',
			'settings.accounts.disconnect' => '切断',
			'settings.accounts.connectedAs' => '接続中のアカウント',
			'settings.accounts.test' => 'テスト',
			'settings.accounts.chooseFile' => 'ファイルを選択…',
			'settings.accounts.removeFile' => '削除',
			'settings.accounts.noFileChosen' => 'ファイルが選択されていません',
			'settings.accounts.fileChosen' => 'ファイル選択済み',
			'settings.accounts.fileTooLarge' => ({required Object name, required Object size}) => '${name}は大きすぎます: このアカウントで使えるファイルは${size} KBまでです',
			'settings.accounts.fileTooLargeBytes' => ({required Object name, required Object size}) => '${name}は大きすぎます: このアカウントで使えるファイルは${size}バイトまでです',
			'settings.accounts.fileUnreadable' => ({required Object error}) => 'そのファイルを読み込めませんでした: ${error}',
			'settings.accounts.fileEmpty' => ({required Object name}) => '${name}は空です',
			'settings.accounts.certificatePassword' => 'この証明書ファイルのパスワード',
			'settings.accounts.certificateWrongPassword' => ({required Object name}) => 'このパスワードでは${name}を開けません',
			'settings.accounts.certificateNoKey' => ({required Object name}) => '${name}には秘密鍵が含まれていないため、署名できません。鍵を含めて証明書を保存し直してください',
			'settings.accounts.certificateNotPkcs12' => ({required Object name}) => '${name}は証明書ファイル（.p12）ではありません',
			'settings.accounts.certificateUnsupported' => ({required Object name}) => '${name}に含まれる証明書は、このアプリでは署名に使用できません',
			'settings.accounts.certificateNotOnDevice' => ({required Object name}) => 'このデバイスには${name}の鍵がありません。ここから署名するには、ファイルをもう一度選択してください',
			'settings.accounts.saveFailed' => ({required Object error}) => '保存に失敗しました: ${error}',
			'settings.accounts.loginFailed' => ({required Object error}) => 'ログインに失敗しました: ${error}',
			'settings.accounts.lookupFailed' => '現在アカウントを利用できません。しばらくしてからもう一度お試しください',
			'settings.accounts.browserLoginTitle' => 'Webブラウザーでログインを完了してください',
			'settings.accounts.relayLoginWaiting' => 'ログインの完了を待っています。完了すると自動的に続行します。',
			'settings.accounts.loginNoResponse' => 'このデバイスにはまだログインの応答が届いていません。ブラウザーですでに完了している場合は、キャンセルしてもう一度接続してください。',
			'settings.accounts.relayLoginNotOpened' => 'Ham2K Power Loggerはブラウザーを自動的に開けませんでした。下のボタンを使って、ログインページをご自身で開いてください。',
			'settings.accounts.relayLoginUnavailable' => 'このログインの完了に必要な同期サーバーに接続できませんでした。接続を確認して、もう一度お試しください。',
			'settings.accounts.loginIncompleteResponse' => 'ログインが正しく完了しませんでした。もう一度接続をお試しください。',
			'settings.accounts.tokenExchangeFailed' => ({required Object status}) => 'ログインサービスがコードの交換に応じませんでした（HTTP ${status}）',
			'settings.accounts.tokenExchangeFailedCode' => ({required Object status, required Object code}) => 'ログインサービスがコードの交換に応じませんでした（HTTP ${status}: ${code}）',
			'settings.accounts.tokenReplyUnreadable' => 'ログインサービスの応答にトークンが含まれていませんでした',
			'settings.accounts.noKeyringTitle' => 'アカウントのログイン情報を保存できません',
			_ => null,
		} ?? switch (path) {
			'settings.accounts.noKeyringText' => 'Ham2K Power Loggerはこのパソコンのキーリングサービスに接続できないため、アカウントのログイン情報を保存することも読み取ることもできません。これが解決するまで、アカウントの接続は失敗します。**gnome-keyring**、**KWallet**、**KeePassXC**のいずれかをインストールして起動するか、既存のキーリングのロックを解除してから、再起動してください。ロギング、エクスポート、データファイルには影響ありません。この状態が続く間、ログの同期はオフのままです。',
			'settings.accounts.noKeyringInline' => 'ログイン情報を保存できません: このパソコンのキーリングに接続できません。gnome-keyring、KWallet、KeePassXCのいずれかをインストールして起動するか、既存のキーリングのロックを解除してください。',
			'settings.accounts.noSecureStorageInline' => 'ログイン情報を保存できません: このパソコンのセキュアストレージに接続できません。',
			'settings.station.title' => 'ステーション設定とCAT制御',
			'settings.station.none' => '機器が設定されていません',
			'settings.station.add' => '追加',
			'settings.station.addTitle' => '機器を追加',
			'settings.station.searchHint' => '機器を検索',
			'settings.station.noMatches' => '一致する機器はありません',
			'settings.station.detectedEquipment' => '検出された機器',
			'settings.station.discoveryUnavailable' => ({required Object error}) => '無線機の待ち受けができません: ${error}',
			'settings.station.edit' => '機器を編集',
			'settings.station.name' => '名前',
			'settings.station.nameDescription' => '呼び名です（例: 「左の無線機」）。任意です。',
			'settings.station.transport' => '接続',
			'settings.station.transportOther' => 'その他…',
			'settings.station.speExpertNotes' => '- **先にSPEのTermプログラムを閉じてください。** リニアアンプのポートは一度に1つのプログラムしか使えず、USBポートとRS-232ポートを同時に使うこともできません。\n- **「電源オン」はリニアアンプの電源を入れたままにします。** SPE純正のプログラムと同じように、ポートのDTRラインをHighにして保持します。この状態はこのリニアアンプの設定として記憶されるため、接続のたびに再びHighになります。Highの間は、リニアアンプ本体の電源スイッチでは電源を切れません。「電源オフ」はDTRをLowにして、リニアアンプの電源を切ります。アプリを終了したり、ケーブルを抜いたりしたときにも、電源が切れることがあります。\n- **リニアアンプは自分でバンドを選びます。** アプリを使わないときと同じように、無線機のCATまたはバンドデータをもとに選びます。「バンドダウン」と「バンドアップ」は、手動で1つずつ切り替えるだけです。',
			'settings.station.serialTcpNotes' => 'ネットワークシリアルブリッジ（ser2net、シリアルデバイスサーバー、socat）は、機器のシリアルポートをTCPソケットに橋渡しします。アプリは、ケーブルでつなぐのと同じように、ブリッジを通して機器と通信します。機器ではなく、ブリッジのアドレスとポートを入力してください。\n\n- **rawモード専用です。** telnetモードやRFC 2217モードのブリッジはストリームに独自のバイトを加えるため、機器には無意味なデータとして届きます。ser2netでは、接続のaccepterを`telnet`なしの単なる`tcp`にしてください。\n- **速度はブリッジが決めます。** ケーブルの場合と同じく、機器側の速度と一致している必要があります。「詳細設定」の「速度」も同じ値にしてください。アプリがその回線に合わせたペースで送信するようになります。KenwoodのRTSやSPEリニアアンプのDTRのように、機器が保持を必要とするラインも、ブリッジ側で保持する必要があります。アプリからは動かせません。\n- **クライアントは一度に1つだけです。** ほとんどのブリッジは1つのポートにつき1つの接続しか受け付けず、それ以外の接続はすぐに切断します。その場合、接続はブリッジが返した理由を表示して失敗します。理由が返されないときは、ステーションのログプログラム、WSJT-X、rigctldなど、他の何かがポートを使っている可能性があると表示します。\n- **アプリは接続後、0.5秒待ってから送信を始めます。** その間にブリッジがシリアルポートを開きます。それより前に届いたデータは、ブリッジが捨ててしまいます。',
			'settings.station.serialTcpBaudRateDescription' => 'ブリッジが無線機のシリアルポートを動かす速度、つまり無線機のCAT速度です。実際の速度はブリッジ側の設定で決まります。ここでは、その回線の速度をアプリに伝えます。',
			'settings.station.moreBand' => 'もっと見る',
			'settings.station.host' => 'アドレス',
			'settings.station.hostDescription' => 'ネットワーク上の無線機のホスト名またはIPアドレスです。',
			'settings.station.port' => 'ポート',
			'settings.station.hostRequired' => 'アドレスが必要です',
			'settings.station.portInvalid' => 'ポートは1から65535の範囲で指定してください',
			'settings.station.listenPort' => '待ち受けポート',
			'settings.station.listenPortDescription' => 'GPSを共有するアプリの送信先に設定されているポートです。',
			'settings.station.listeningOn' => ({required Object port}) => 'ポート${port}で待ち受け中',
			'settings.station.connect' => '接続',
			'settings.station.disconnect' => '切断',
			'settings.station.stopConnecting' => '接続を中止',
			'settings.station.remove' => '削除',
			'settings.station.removeTitle' => ({required Object name}) => '${name}を削除しますか？',
			'settings.station.removeMessage' => 'アプリから削除されるだけです。機器の設定はそのまま残ります。',
			'settings.station.unknownType' => ({required Object typeKey}) => '認識できない機器の種類「${typeKey}」',
			'settings.station.report' => '報告',
			'settings.station.reportTitle' => 'この無線機について報告',
			'settings.station.reportIntro' => 'この無線機が実際には何の機種で、どのように動作したかを教えてください。報告はHam2Kチームが読むカードになります。動作させるまでの経緯を書いていただくと、同じリグを使う次のオペレーターの助けになるかもしれません。',
			'settings.station.reportManufacturer' => 'メーカー',
			'settings.station.reportManufacturerDescription' => '製造元です。例: Icom、Yaesu、Kenwood、Elecraft…',
			'settings.station.reportManufacturerRequired' => 'メーカーが必要です',
			'settings.station.reportModel' => '機種',
			'settings.station.reportModelDescription' => '無線機本体の表記どおりの機種名です。例: 「IC-7300」、「FT-991A」。',
			'settings.station.reportModelRequired' => '機種が必要です',
			'settings.station.reportOutcome' => '結果はどうでしたか？',
			'settings.station.reportOutcomeWorks' => '問題なく動作',
			'settings.station.reportOutcomeIssues' => '動作したが問題あり',
			'settings.station.reportOutcomeFails' => 'まったく動作しない',
			'settings.station.reportOutcomeRequired' => '結果を教えてください',
			'settings.station.reportComments' => 'コメント',
			'settings.station.reportCommentsPlaceholder' => 'うまくいったこと、いかなかったこと、意外だったことなど。',
			'settings.station.reportHints' => 'トラブルシューティングのヒント',
			'settings.station.reportHintsPlaceholder' => '他のユーザーに向けたトラブルシューティングのヒントはありますか？',
			'settings.station.reportSend' => '報告を送信',
			'settings.station.reportSending' => '報告を送信中…',
			'settings.station.reportSent' => ({required Object ref}) => 'ありがとうございます。報告は${ref}として登録されました。',
			'settings.station.reportSentNoRef' => 'ありがとうございます。報告を送信しました。',
			'settings.station.reportFailed' => ({required Object error}) => '報告は送信されませんでした: ${error}',
			'settings.station.troubleshootingNotes' => 'トラブルシューティングノート',
			'settings.station.mainVfo' => 'メインVFO',
			'settings.station.serialPort' => 'シリアルポート',
			'settings.station.serialPortDescription' => '無線機のCATインターフェースが現れるポートです。',
			'settings.station.serialPortRequired' => 'シリアルポートを選択してください',
			'settings.station.serialPortOrdinal' => ({required Object total, required Object n}) => '${total}ポート中${n}番目',
			'settings.station.serialPortSuggested' => '推奨',
			'settings.station.serialPortJustNow' => '最近接続',
			'settings.station.serialPortNoDriver' => 'ドライバーなし',
			'settings.station.serialDeviceRequest' => 'USBデバイスを追加…',
			'settings.station.bleDevice' => 'Bluetooth LEデバイス',
			'settings.station.bleDeviceDescription' => '無線機を接続しているシリアルブリッジです（Mode 4のLiNK500MPやBLEシリアルアダプターなど）。',
			'settings.station.bleScan' => 'Bluetooth LEデバイスをスキャン…',
			'settings.station.bleScanNoneFound' => 'Bluetooth LEデバイスが見つかりません。ブリッジの電源が入っていて、近くにあり、Bluetooth LEモード（LiNK500MPではMode 4）になっていることを確認してください。',
			'settings.station.bleScanFailed' => ({required Object reason}) => 'Bluetooth LEのスキャンを実行できませんでした: ${reason}',
			'settings.station.bleOff' => 'Bluetoothがオフになっています。',
			'settings.station.bleDenied' => 'Bluetoothの権限が許可されていません。システム設定で許可してから、もう一度お試しください。',
			'settings.station.bleUnsupported' => 'このデバイスはBluetooth LEに対応していません。',
			'settings.station.bleStarting' => 'Bluetoothはまだ起動中です。しばらくしてからもう一度お試しください。',
			'settings.station.bleConnectFailed' => 'Bluetooth LEデバイスに接続できません。電源が入っていて、近くにあり、他のアプリに接続されていないことを確認してください。',
			'settings.station.bleNoSerialService' => ({required Object services}) => 'このBluetooth LEデバイスには、アプリが認識できるシリアルサービスがありません。次のサービス情報を添えて報告してください: ${services}',
			'settings.station.baudRate' => '速度（ボー）',
			'settings.station.baudRateDescription' => '無線機のCATメニューと一致させてください。一致していないと、無線機は無意味なデータを返すだけで、エラーは出ません。',
			'settings.station.serialRtsHigh' => 'RTSをHighに保持',
			'settings.station.serialRtsHighDescription' => 'CAT RTSをオンにしたYaesuなど、RTSを待ってから応答する無線機専用です。Digirig、SignaLink、ほとんどの自作ケーブルではRTSがPTTになっており、Highに保持すると送信状態になります。',
			'settings.station.serialDtrHigh' => 'DTRをHighに保持',
			'settings.station.serialDtrHighDescription' => 'FT-817用の一部のRS-232ケーブルなど、DTRから電源を取るCATインターフェース専用です。多くのケーブルではDTRがCWのキーイングまたはPTTになっており、Highに保持すると送信状態になります。',
			'settings.station.serialUsbDriver' => 'USBチップのドライバー',
			'settings.station.serialUsbDriverDescription' => '「自動」でほとんどのアダプターを認識します。チップを選ぶのは、ポート一覧に「ドライバーなし」と表示されるアダプターだけにしてください。チップ名は、パッケージやUSBデバイスの一覧で確認できます。',
			'settings.station.serialUsbDriverAuto' => '自動',
			'settings.station.civAddress' => '無線機のCI-Vアドレス',
			'settings.station.civAddressDescription' => '無線機のCI-Vメニューに表示される16進数です。IC-705の出荷時設定はA4です。',
			'settings.station.civAddressInvalid' => 'CI-Vアドレスは01からFFまでの2桁の16進数です',
			'settings.station.flexSliceLabel' => ({required Object letter}) => 'スライス${letter}',
			'settings.station.flexSliceOnThisApp' => ({required Object letter}) => 'このアプリのスライス${letter}',
			'settings.station.flexSliceOnApp' => ({required Object app, required Object letter}) => '${app}のスライス${letter}',
			'settings.station.flexSliceOnAppAt' => ({required Object station, required Object app, required Object letter}) => '${station}の${app}のスライス${letter}',
			'settings.station.flexSliceAt' => ({required Object station, required Object letter}) => '${station}のスライス${letter}',
			'settings.station.flexNewSlice' => '新しいスライス',
			'settings.station.flexNewSliceRefused' => '無線機が新しいスライスを開きませんでした',
			'settings.station.flexCloseSliceRefused' => '無線機がスライスを閉じませんでした',
			'settings.station.flexStationRefused' => '無線機がこのアプリをステーションとして受け付けませんでした',
			'settings.station.flexSliceOtherStation' => ({required Object station}) => 'キーイングしていません: スライスを制御している${station}への接続をまだ試みています',
			'settings.station.audioProblemOutput' => ({required Object name}) => 'ここでは聞けません: 出力${name}が接続されていません',
			'settings.station.audioProblemOutputOpen' => 'ここでは聞けません: 音声出力を開けませんでした',
			'settings.station.audioProblemRoute' => 'ここでは聞けません: このアプリが音声をルーティングできませんでした',
			'settings.station.audioProblemReceiveCard' => ({required Object name}) => 'ここでは聞けません: サウンドカード${name}が接続されていません',
			'settings.station.audioProblemReceiveCardOpen' => 'ここでは聞けません: そのサウンドカードを開けませんでした',
			'settings.station.audioProblemDaxChannels' => 'ここでは聞けません: 無線機のDAXチャンネルがすべて使用中です',
			'settings.station.audioProblemStream' => 'ここでは聞けません: 無線機が音声ストリームを拒否しました',
			'settings.station.audioProblemStreamUnanswered' => 'ここでは聞けません: 音声を要求しても無線機が応答しませんでした',
			'settings.station.audioProblemMicrophone' => ({required Object name}) => 'ここでは話せません: マイク${name}が接続されていません',
			'settings.station.audioProblemMicrophoneOpen' => 'ここでは話せません: マイクを開けませんでした',
			'settings.station.audioProblemTalkStream' => 'ここでは話せません: 無線機がマイクのストリームを拒否しました',
			'settings.station.audioProblemTalkCard' => ({required Object name}) => 'ここでは話せません: サウンドカード${name}が接続されていません',
			'settings.station.audioProblemTalkCardOpen' => 'ここでは話せません: そのサウンドカードを開けませんでした',
			'settings.station.audioProblemTalkCardRefused' => '送信できません: 無線機がパソコンの音声を受け付けませんでした',
			'settings.station.audioProblemTalkNotReady' => 'ここではまだ話せません: 無線機がマイクのストリームを受け取っていません',
			'settings.station.audioProblemIpv4' => 'このパソコン経由で音声を流せません: IPv4アドレスで無線機に接続してください',
			'settings.station.audioProblemEngine' => 'このパソコン経由で音声を流せません: このアプリのオーディオエンジンを起動できませんでした',
			'settings.station.flexStationNameComputer' => 'このパソコンのSmartSDR上の名前',
			'settings.station.flexStationNameDevice' => 'このデバイスのSmartSDR上の名前',
			'settings.station.flexStationNameDescription' => 'SmartSDRや無線機の他のステーションで、このアプリのスライスに表示される名前です。空欄の場合は、このシステムの名前になります。',
			'settings.station.flexCloseSlice' => 'スライスを閉じる',
			'settings.station.flexSliceInvalid' => '無線機のスライスをAからHの中から選択してください',
			'settings.station.flexSliceMissing' => ({required Object letter}) => 'スライス${letter}はこの無線機で使用されていません。別のスライスを選択するか、SmartSDRで作成してください',
			'settings.station.listenToAudio' => '音声を聞く',
			'settings.station.fullDuplex' => 'フルデュプレックス',
			'settings.station.fullDuplexOn' => '送信中も、無線機の他のスライスは受信を続けます',
			'settings.station.fullDuplexOff' => '送信中は、無線機の他のスライスがミュートされます',
			'settings.station.fullDuplexRefused' => '無線機がフルデュプレックスの変更を受け付けませんでした',
			'settings.station.audioMixing' => '音声ミキシング',
			'settings.station.audioVolume' => '音量',
			'settings.station.audioOutput' => '出力',
			'settings.station.audioOutputDefault' => 'システムのデフォルト出力',
			'settings.station.audioDevicesUnlisted' => ({required Object name}) => '${name}（デバイスを一覧表示できませんでした）',
			'settings.station.audioOnThisComputer' => 'このパソコン側',
			'settings.station.audioOnThisDevice' => 'このデバイス側',
			'settings.station.audioOnTheRadio' => '無線機側',
			'settings.station.audioThroughCard' => ({required Object name}) => '${name}経由',
			'settings.station.audioMixRadioInSet' => ({required Object set, required Object name}) => '${set}: ${name}',
			'settings.station.audioMixRadioChannel' => ({required Object name, required Object channel}) => '${name} ${channel}',
			'settings.station.audioBalanceLeftShort' => 'L',
			'settings.station.audioBalanceRightShort' => 'R',
			'settings.station.audioBalanceOf' => ({required Object name}) => '${name}のバランス',
			'settings.station.audioBalanceCentered' => '中央',
			'settings.station.audioBalanceLeft' => ({required Object percent}) => '左に${percent}%',
			'settings.station.audioBalanceRight' => ({required Object percent}) => '右に${percent}%',
			'settings.station.audioMute' => ({required Object name}) => '${name}をミュート',
			'settings.station.audioUnmute' => ({required Object name}) => '${name}のミュートを解除',
			'settings.station.audioMixAllMuted' => 'ミュート中',
			'settings.station.audioMixMuted' => ({required Object names}) => 'ミュート中: ${names}',
			'settings.station.receiveAudioOutputMissing' => ({required Object name}) => '${name}（未接続）',
			'settings.station.receiveAudioDelay' => '受信音声の最大バッファリング',
			'settings.station.receiveAudioDelayDescription' => '混雑したネットワークを乗り切るために、音声が無線機からどれだけ遅れてもよいかを指定します。短いほど遅れは少なくなりますが、特にWi-Fiでは音切れが増えます。',
			'settings.station.receiveAudioDelay40' => '短め、最大40 ms（有線ネットワーク）',
			'settings.station.receiveAudioDelay100' => '中間、最大100 ms',
			'settings.station.receiveAudioDelay250' => '長め、最大250 ms（Wi-Fi）',
			'settings.station.receiveAudioDelay500' => '最長、最大500 ms',
			'settings.station.microphone' => 'マイク',
			'settings.station.microphoneDefault' => 'システムのデフォルト入力',
			'settings.station.channelNotInUse' => '未使用',
			'settings.station.channelHeldByUnknown' => '別のプログラムが使用中',
			'settings.station.flexNoSlices' => 'この無線機からスライスの報告がありません。SmartSDRが実行中で、このクライアントがサブスクライブできることを確認してください',
			'settings.station.spectrumUnsupported' => 'この無線機はCAT経由でスペクトラムを送信しません',
			'settings.station.spectrumRequiresBaud' => '115200 bpsのCATが必要です',
			'settings.station.spectrumNoRadio' => '無線機が接続されていません',
			'settings.station.spectrumWaiting' => '無線機のスペクトラムを待っています…',
			'settings.station.spectrumUnavailable' => 'スペクトラム表示は利用できません',
			'settings.station.spectrumScopeUnavailable' => 'このSDRは利用できません',
			'settings.station.spectrumScopeFollows' => ({required Object radio}) => 'このSDRは${radio}に追従しています',
			'settings.station.spectrumFlexNoSlice' => 'Flexに、この無線機のバンドを表示するための空きスライスがありません',
			'settings.station.spectrumFlexNotConnected' => 'Flexが接続されていません',
			'settings.station.spectrumFlexRefused' => 'Flexが、この無線機のバンドを表示するためのスライスを開きませんでした',
			'settings.station.spectrumFlexSliceDisconnected' => 'Flexのスライスの1つが切断されています',
			'settings.station.spectrumFlexOwnSlice' => 'この無線機はFlex自身のスライスの1つで、独自のスコープを持っています',
			'settings.station.spectrumNoDaxChannel' => 'この無線機のDAX IQチャンネルはすべて使用中です',
			'settings.station.spectrumNoPanadapter' => 'このスライスには、無線機側にパンアダプターがありません',
			'settings.station.spectrumStreamRefused' => ({required Object code}) => '無線機がDAX IQストリームを拒否しました（エラー ${code}）',
			'settings.station.spectrumNoUdp' => '無線機のスペクトラムデータがこのデバイスに届きません',
			'settings.station.spectrumTciNoIq' => 'TCIサーバーからIQが届いていません。Thetisはバージョン2.10.3.13以降でIQを送信します。',
			'settings.station.spectrumK4Unavailable' => 'K4のLANスペクトラムを受信できません。再試行中…',
			'settings.station.spectrumK4RemoteUnavailable' => 'K4のリモートスペクトラムを受信できません',
			'settings.station.spectrumScopeRefused' => '無線機がスコープのコマンドを拒否しました',
			'settings.station.spectrumOutOfRange' => '無線機のスコープが表示可能な範囲外に設定されています',
			'settings.station.spectrumBandUnsupported' => 'このバンドでは無線機のスコープを表示できません',
			'settings.station.spectrumCropped' => ({required Object why}) => 'より広いスイープから切り出して表示しています。${why}',
			'settings.station.spectrumCroppedCap' => ({required Object max}) => 'この無線機では、より狭いスイープがすでに${max}件実行中です',
			'settings.station.spectrumNoSweepToSpare' => '無線機には他に回せるスイープがありません',
			'settings.station.spectrumSweepFailed' => 'このより狭いスイープは動作しなくなりました',
			'settings.station.civScopeAdjust' => 'バンドスコープを自動調整',
			'settings.station.civScopeAdjustApp' => 'このアプリでバンドスコープを調整する',
			'settings.station.civScopeAdjustRadio' => '無線機のバンドスコープ設定をそのまま使う',
			'settings.station.spectrumSdrNoRadio' => 'リンクした無線機の周波数を待っています…',
			'settings.station.spectrumSdrNotConnected' => 'SDRが接続されていません',
			'settings.station.spectrumSdrNoIf' => 'このSDRの設定で無線機のIF周波数を設定してください',
			'settings.station.spectrumSdrUnreachable' => 'SDRを無線機の周波数に合わせられないか、別のプログラムが別の周波数に合わせています',
			'settings.station.spectrumSdrServerClosed' => 'SDRサーバーとの接続が終了しました。サーバーが使用中か、受信機が接続されていないか、サーバーに到達できない可能性があります',
			'settings.station.sdrTuning' => 'アンテナ入力',
			'settings.station.sdrTuningDescription' => '受信機の信号をどこから取るかを指定します。専用のアンテナの場合は無線機に追従して受信機が周波数を合わせ、無線機のIF出力の場合はIFに固定されます。',
			'settings.station.sdrTuningIndependent' => '専用のアンテナ',
			'settings.station.sdrTuningIfTap' => '無線機のIF出力',
			'settings.station.sdrIfHz' => 'IF周波数（Hz）',
			'settings.station.sdrIfHzDescription' => 'IF出力の場合のみ使用します。無線機のダイヤル周波数に対応するIF上の周波数で、たとえばFT-817では68330000です。',
			'settings.station.sdrIfInverted' => 'IFが反転している',
			'settings.station.sdrGainDb' => 'ゲイン（dB）',
			'settings.station.sdrGainDbDescription' => '空欄にすると受信機の自動ゲインを使用します。',
			'settings.station.sdrOffsetHz' => '周波数オフセット（Hz）',
			'settings.station.sdrOffsetHzDescription' => 'アップコンバーター用です。受信機に送るすべての周波数にこの値を加算します。Ham It Upの場合は125000000です。',
			'settings.station.sdrPpm' => '周波数補正（ppm）',
			'settings.station.rtlDirectSampling' => 'ダイレクトサンプリング',
			'settings.station.rtlDirectSamplingDescription' => 'アップコンバーターなしのRTL-SDR V3でHFを受信する場合に使用します。RTL-SDR V4はこの設定なしでHFを受信できます。',
			'settings.station.rtlDirectSamplingOff' => 'オフ',
			'settings.station.rtlDirectSamplingI' => 'Iブランチ',
			'settings.station.rtlDirectSamplingQ' => 'Qブランチ',
			'settings.station.rtlTcpNotAServer' => 'これはrtl_tcpサーバーではありません',
			'settings.station.rtlTcpNotes' => 'ドングルを接続したパソコンで**自分で起動したrtl_tcpサーバー**に接続します。\n\n- **起動するには**、他のパソコンからも接続できるように`rtl_tcp -a 0.0.0.0`を実行します。同じパソコン上で使うなら`rtl_tcp`だけでかまいません。\n- **ポート**は、`-p`を指定して起動していなければ1234です。\n- **同時に使えるプログラムは1つだけ:** rtl_tcpが受け付けるクライアントは1つだけです。アプリはスペクトラム表示が出ている間だけ接続し、表示を閉じた数秒後に接続を解放します。\n- **Androidでは**、*SDR driver*アプリがスマートフォン上で同じサーバーを実行します。',
			'settings.station.rspTcpNotes' => 'RSPを接続したパソコンで**自分で起動したrsp_tcpサーバー**に接続します。そのパソコンにはSDRplayのAPIがインストールされている必要があります。\n\n- **起動するには**、`rsp_tcp -a 0.0.0.0`を実行します。\n- **ポート**は、`-p`を指定して起動していなければ1234です。\n- **同時に使えるプログラムは1つだけ:** サーバーが受け付けるクライアントは1つだけです。アプリはスペクトラム表示が出ている間だけ接続します。',
			'settings.station.spyServerNoDevice' => 'SpyServerに受信機が接続されていません',
			'settings.station.spyServerNotAServer' => 'これはSpyServerではないか、このアプリが対応していないバージョンです',
			'settings.station.spyServerGarbled' => 'SpyServerのストリームを読み取れませんでした',
			'settings.station.spyServerNoSpectrum' => 'SpyServerがスペクトラムを送信していません',
			'settings.station.spyServerGain' => 'ゲインステップ',
			'settings.station.spyServerGainDescription' => '0から受信機の最大ステップまで。空欄にするとサーバー側のゲインをそのまま使用します。変更できるのは、サーバーに最初に接続したプログラムだけです。',
			'settings.station.sdrUsbSerial' => 'シリアル番号',
			'settings.station.sdrUsbSerialDescription' => '複数の受信機を接続している場合に、どれを使うかを指定します。空欄にすると最初に見つかった受信機を使用します。',
			'settings.station.sdrUsbGain' => 'ゲインステップ',
			'settings.station.sdrUsbGainDescription' => '0から21まで。空欄にすると受信機の自動ゲインを使用します。',
			'settings.station.sdrUsbOpenFailed' => ({required Object why}) => '受信機を開けませんでした: ${why}',
			'settings.station.sdrUsbUnavailable' => 'このビルドのアプリではUSB接続の受信機を使用できません',
			'settings.station.sdrUsbSdrplayMissing' => 'SDRplayのAPIがインストールされていません。このパソコン用のSDRplayのソフトウェアをインストールしてから、もう一度お試しください',
			'settings.station.sdrUsbSdrplayOnMac' => 'Macでは、SDRplayの受信機はrsp_tcp経由で接続します。ネットワーク上のSDRplayとして追加してください',
			'settings.station.sdrUsbLost' => '受信機が停止しました。接続されたままになっていますか？',
			'settings.station.sdrUsbNotes' => '他のソフトウェアを使わずに、このパソコンのUSBに接続した受信機を直接開きます。\n\n- **同時に使えるプログラムは1つだけです。** 先にSDR#、SDR++、SpyServerを終了してください。\n- **Windowsで**受信機が見つからない場合は、WinUSBドライバーが必要です。Zadig、またはSDR#に付属のドライバーインストーラーでインストールしてください。\n- **Linuxでは**、root権限なしで受信機を開くためにudevルールが必要です。たとえば`/etc/udev/rules.d/52-airspy.rules`に次のように書きます:\n  Airspy R2またはMiniでは`SUBSYSTEM=="usb", ATTR{idVendor}=="1d50", ATTR{idProduct}=="60a1", MODE="0666"`、Airspy HF+では`ATTR{idVendor}=="03eb", ATTR{idProduct}=="800c"`とします。その後、受信機をいったん抜いて挿し直してください。',
			'settings.station.sdrUsbSdrplayNotes' => '**SDRplayのAPI**を通じてSDRplayの受信機を開きます。このAPIはWindows用とLinux用のSDRplay純正ソフトウェアに付属しているので、先にそれをインストールしてください。\n\n- **同時に使えるプログラムは1つだけです。** 先にSDRuno、SDRconnect、SDR++を終了してください。\n- **Macでは**、代わりに`rsp_tcp`経由で受信機を接続し、ネットワーク上のSDRplayとして追加してください。\n- RSPduoは1台の受信機として、1番目のチューナーで使用します。',
			'settings.station.spyServerNotes' => '受信機を接続したパソコンで動作している**AirspyのSpyServer**、または公開されているSpyServerに接続します。\n\n- **ポート**は、サーバーの`spyserver.config`で変更していなければ5555です。\n- **スペクトラムはサーバー側で計算され**、送られてくるのは毎秒数十キロバイト程度なので、インターネット経由でも使えます。\n- **受信機の周波数を変更できるのは、最初に接続したプログラムだけです。** 別のプログラムが接続している間は、受信機がすでに合わせている周波数の範囲だけが表示されます。\n- **接続してもすぐに切断される場合は、** サーバーが満員か、受信機が接続されていません。',
			'settings.station.n3fjpNoRig' => 'N3FJPに無線機インターフェースが設定されていないため、無線機ではなくN3FJPに入力された内容に追従します',
			'settings.station.winkeyerKeyPort' => 'キー出力',
			'settings.station.winkeyerKeyPortDescription' => 'キーヤーの2つの出力ジャックのうち、無線機を接続している方を選択します。',
			'settings.station.winkeyerKeyPortLabel' => ({required Object n}) => 'ポート${n}',
			'settings.station.winkeyerPtt' => 'キーヤーのPTTを使用',
			'settings.station.winkeyerPttDescription' => 'リニアアンプやPTTが必要な無線機のために、同じジャックのPTTラインもオンにします。キージャックでキーイングする無線機では、オフのままにしてください。',
			'settings.station.winkeyerNoAnswer' => 'このポートではWinKeyerからの応答がありませんでした',
			'settings.station.winkeyerStoppedAnswering' => '送信中にWinKeyerが応答しなくなったため、メッセージは破棄されました',
			'settings.station.icomControlPort' => '制御ポート（UDP）',
			'settings.station.icomControlPortDescription' => '無線機の制御ポート（UDP）です。無線機のネットワーク設定で変更したり、別のポートに転送したりしていなければ50001です。',
			'settings.station.icomSerialPort' => 'シリアルポート（UDP）',
			'settings.station.icomSerialPortDescription' => '無線機のシリアルポート（UDP）です。無線機のネットワーク設定で変更したり、別のポートに転送したりしていなければ50002です。',
			'settings.station.icomPortsDiffer' => '制御ポートとシリアルポートには異なる値を設定してください',
			'settings.station.radioUser' => '無線機のユーザー名',
			'settings.station.radioPass' => '無線機のパスワード',
			'settings.station.radioLoginDescription' => 'WiFiのパスワードではなく、無線機のNetwork → Remoteのログイン情報です。',
			'settings.station.radioUserRequired' => '無線機のリモート制御用のユーザー名が必要です',
			'settings.station.connectFailedBridgeClosed' => 'ブリッジがすぐに接続を切りました。ステーション側で、ログプログラム、WSJT-X、rigctldなどの別のプログラムが無線機のポートを使用している可能性があります。',
			'settings.station.connectFailedBridgeSaid' => ({required Object said}) => 'ブリッジが「${said}」と返して、すぐに接続を切りました。',
			'settings.station.connectFailedBusy' => 'デバイスは使用中です',
			'settings.station.connectFailedDenied' => 'アクセスが拒否されました',
			'settings.station.connectFailedDevice' => 'デバイスが見つかりません',
			'settings.station.connectFailedUnsupported' => 'このUSBアダプターのチップを認識できるドライバーがありません。チップの種類がわかる場合は、詳細設定の「USBチップのドライバー」で選択してください。',
			'settings.station.connectFailedLines' => 'RTS/DTRを設定どおりに保持できなかったため、ポートを閉じました。別のプログラムがハードウェアハンドシェイクをオンのままにした可能性があります。ケーブルを抜き差ししてください。',
			'settings.station.connectFailedNetwork' => 'ネットワーク上で無線機が見つかりません。アドレスが正しいか、無線機の電源が入っていて接続できる状態かを確認してください。',
			'settings.station.connectFailedListenPort' => ({required Object port}) => 'このデバイスのポート${port}はすでに使用中です。そのポートで待ち受けている他のプログラムを閉じるか、ポートを変更してください。',
			'settings.station.connectFailedListen' => ({required Object port}) => 'ポート${port}で待ち受けできませんでした。1024から65535までのポートを選択してください。',
			'settings.station.connectFailedListenDetail' => ({required Object port, required Object detail}) => 'ポート${port}で待ち受けできませんでした: ${detail}',
			'settings.station.gpsdNoDevice' => 'gpsdにGPS受信機がありません',
			'settings.station.gpsdSaid' => ({required Object message}) => 'gpsdが拒否しました: ${message}',
			'settings.station.gpsWaiting' => 'NMEAデータを待機中',
			'settings.station.connectFailedReplyPort' => ({required Object port}) => 'このデバイスのポート${port}はすでに使用中ですが、応答はそのポートに届きます。そのポートで待ち受けている他のプログラム（別のPstRotatorノードを含む）を閉じるか、ポートを変更してください。',
			'settings.station.connectFailedTimeout' => '無線機が時間内に応答しませんでした。無線機の電源が入っていて接続できる状態かを確認してください。',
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
			'settings.station.models.yaesuGeneric' => 'Yaesu - 汎用',
			'settings.station.models.icomGeneric' => 'Icom - 汎用',
			'settings.station.models.kenwoodGeneric' => 'Kenwood - 汎用',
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
			'settings.station.models.elecraftGeneric' => 'Elecraft - 汎用',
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
			'settings.station.models.rigctld' => 'rigctld経由で制御する無線機',
			'settings.station.models.rigctldNodeName' => 'マイ無線機（rigctld経由）',
			'settings.station.models.flrig' => 'flrig経由で制御する無線機',
			'settings.station.models.flrigNodeName' => 'マイ無線機（flrig経由）',
			'settings.station.models.hrd' => 'Ham Radio Deluxe®経由で制御する無線機',
			'settings.station.models.hrdNodeName' => 'マイ無線機（HRD経由）',
			'settings.station.models.n3fjp' => 'N3FJP経由で制御する無線機',
			'settings.station.models.n3fjpNodeName' => 'マイ無線機（N3FJP経由）',
			'settings.station.models.commander' => 'DXLab Commander経由で制御する無線機',
			'settings.station.models.commanderNodeName' => 'マイ無線機（Commander経由）',
			'settings.station.models.antenna' => 'アンテナ',
			'settings.station.models.key' => '電鍵',
			'settings.station.models.midiController' => 'MIDIコントローラー',
			'settings.station.models.winkeyer' => 'WinKeyer',
			'settings.station.models.nmeaGps' => 'GPS受信機',
			'settings.station.models.gpsd' => 'gpsd',
			'settings.station.models.placeholderRadio' => 'シミュレーション無線機',
			'settings.station.models.placeholderRadioNodeName' => 'シミュレーション無線機',
			'settings.station.models.simulatedRotator' => 'シミュレーションローテーター',
			'settings.station.models.simulatedSwitch' => 'シミュレーションアンテナ切替器',
			'settings.station.models.antennaGenius' => '4O3A Antenna Genius',
			'settings.station.models.sierraCoax' => 'Sierra Radio CX-1 Coax Switch',
			'settings.station.models.gs232a' => 'Yaesu GS-232Aローテーターインターフェース',
			'settings.station.models.pstRotator' => 'PstRotator（UDP制御）',
			'settings.station.models.buddihex' => 'BuddiHex Mast Rotator (MastWerks)',
			'settings.station.models.rotctld' => 'Hamlib rotctld',
			'settings.station.models.everywareServer' => 'Green Heron Everywareサーバー',
			'settings.station.models.everywareRotor' => 'Green Heron Everywareローテーター',
			'settings.station.models.everywareSwitch' => 'Green Heron Everyware切替器',
			'settings.station.models.everywareDirectional' => 'Green Heron Everyware方向切替器',
			'settings.station.models.otrsp' => 'SO2R切替器（OTRSP）',
			'settings.station.models.rigSelectPro' => 'DX Engineering RigSelect Pro',
			'settings.station.models.ycccSo2r' => 'YCCC SO2R Box',
			'settings.station.models.so2rduino' => 'SO2Rduino',
			'settings.station.models.rtlSdr' => 'RTL-SDR',
			'settings.station.models.nesdr' => 'Nooelec NESDR',
			'settings.station.models.sdrplay' => 'SDRplay RSP',
			'settings.station.models.airspy' => 'Airspy R2 / Mini',
			'settings.station.models.airspyHf' => 'Airspy HF+',
			'settings.station.models.spyServer' => 'SpyServer（すべての受信機）',
			'settings.station.models.speExpert' => 'SPE Expert 1.3K-FA、1.5K-FA、2K-FA',
			'settings.station.models.speExpertNode' => 'SPE Expert',
			'settings.station.transports.network' => 'ネットワーク/WiFi',
			'settings.station.transports.networkListen' => 'ネットワーク/WiFi（待ち受け）',
			'settings.station.transports.tci' => 'TCI',
			'settings.station.transports.secureNetwork' => 'セキュアネットワーク/WiFi',
			'settings.station.transports.usbSerial' => 'USBシリアル',
			'settings.station.transports.wifi' => 'ネットワーク/WiFi',
			'settings.station.transports.bluetoothSerial' => 'Bluetoothシリアル',
			'settings.station.transports.bleSerial' => 'Bluetooth LE',
			'settings.station.transports.serialTcp' => 'TCP経由のシリアル',
			'settings.station.transports.placeholder' => 'プレースホルダー',
			'settings.station.transports.usb' => 'USB',
			'settings.station.transports.everywareServer' => 'Everywareサーバー経由',
			'settings.station.troubleshootingTitle' => '無線機に接続できても周波数が表示されない場合',
			'settings.station.ft891Troubleshooting' => '無線機はコマンドを受信していますが、応答していません。ほとんどの場合、原因は次のいずれかです:\n\n- **無線機側でCAT RTSをオフにするか、「RTSをHighに保持」をオンにします。** **CAT RTS**がオン（FT-891のメニュー**05-08**）の場合、RTSがLowの間は無線機が応答しません。ポートを開いた直後に一度だけ応答し、その後は何も返さないこともあります。無線機本体のUSBポートを選択すると、詳細設定の**RTSをHighに保持**がオンになります。Digirig、SignaLink、ほとんどの自作ケーブルではRTSがPTTになっているため、Highに保持すると送信状態になってしまいます。その場合は、無線機側でCAT RTSをオフにしてください。\n- **速度を合わせてください。** 無線機のCAT RATE（メニュー**05-06**）と同じ速度にします。合っていないと、無線機は意味のないデータを返すか何も返さず、エラーも返しません。\n- **別のアプリがポートを使用している可能性があります**: WSJT-X、fldigi、rigctldはいずれもポートを開いたままにします。',
			'settings.station.yaesuBinaryTroubleshootingTitle' => '無線機に接続できても周波数が表示されない場合',
			'settings.station.yaesuBinaryTroubleshooting' => 'この無線機はYaesuの旧式の5バイトCATを使用しており、何か問題があるとまったく応答しません。ほとんどの場合、原因は次のいずれかです:\n\n- **ケーブルにレベル変換が必要です。** 背面のCATジャックはRS-232でもUSBでもないため、CT-62または同等のアダプターが必要です。普通のオーディオケーブルやデータケーブルではCATは使えません。\n- **速度を合わせてください。** 無線機のCAT RATEメニュー（FT-817では **#14**、FT-857やFT-897では **#19**）と同じ速度にします。合っていないと、無線機は何も返さず、エラーも返しません。\n- **このポートのRTSやDTRは絶対にHighにしないでください。** これらの無線機用のケーブルのほとんどでは、この2つのラインがPTTとキーイングになっています。DTRから電源を取る古いインターフェースだけは例外で、その場合は詳細設定の**DTRをHighに保持**をオンにしてください。\n- **別のアプリがポートを使用している可能性があります**: WSJT-X、fldigi、rigctldはいずれもポートを開いたままにします。\n\nこのドライバーはYaesuが公開しているCATコマンド表をもとに作成したもので、これらの無線機の実機では動作確認していません。中途半端にしか動作しない場合は、ぜひ報告してください。',
			'settings.station.tenTecTroubleshootingTitle' => '無線機に接続できても周波数が表示されない場合',
			'settings.station.tenTecEagleTroubleshooting' => '- **背面のUSB-BポートがCAT接続です。** 無線機はUSBシリアルポートとして認識されます。WindowsではTen-TecのUSB to UARTドライバーが必要で、デバイスマネージャーには「USB to UART (COMx)」と表示されます。\n- **別のアプリがポートを使用している可能性があります**: WSJT-X、fldigi、rigctldはいずれもポートを開いたままにし、Ten-Tecのファームウェアアップデーターも同様です。\n- **アプリからフィルター幅を設定すると、無線機の電源を入れ直すまでBWツマミでは変更できなくなります。** これは無線機の仕様です。\n\nこのドライバーはTen-Tecのプログラマー向けリファレンスガイドをもとに作成したものです。中途半端にしか動作しない場合は、無線機のメニューで確認できるファームウェアバージョンを添えて、ぜひ報告してください。',
			'settings.station.tenTecOrionTroubleshooting' => '- **SERIAL DATAポートにはDB-9のストレートケーブルを使ってください。** クロスケーブルは使えません。\n- **この項目はRTSをHighに保持します。** OrionがRTSとCTSをハンドシェイクに使うためです。DigirigのようにRTSでPTTをオンにするインターフェースでは、詳細設定の「RTSをHighに保持」をオフにしてください。オフにしないと、アプリが接続したとたんに無線機が送信を始めます。\n- **アプリからCWを送信するには、無線機の内蔵キーヤーをオンにする必要があります。** オフの場合、無線機はアプリから送られた内容を無視します。\n- **別のアプリがポートを使用している可能性があります**: WSJT-X、fldigi、rigctldはいずれもポートを開いたままにします。\n\nこのドライバーはTen-Tecのプログラマー向けリファレンスガイドをもとに作成したもので、Orionの実機では動作確認していません。中途半端にしか動作しない場合は、無線機のメニューで確認できるファームウェアバージョンを添えて、ぜひ報告してください。',
			'settings.station.tenTecNoCw' => 'この無線機のファームウェアは、アプリからのCW送信に対応していません。Ten-Tecがこの機能を追加したのはOrionのファームウェア1.366です。',
			'settings.station.tenTecKeyerOff' => '無線機の内蔵キーヤーがオフのため、アプリから送信したCWは無視されます。無線機のメニューでキーヤーをオンにしてください。',
			'settings.station.guohetecTroubleshootingTitle' => '無線機に接続できても周波数が表示されない場合',
			'settings.station.guohetecTroubleshooting' => 'Q900にはCATプロトコルが2つあり、この項目ではFT-817互換のプロトコルではなく、Q900独自のプロトコルを使用します。ここではFT-817ではなく**Guohetec Q900**を選択してください。FT-817互換のプロトコルは対応するコマンドが少なく、無線機はどちらを使っているかを知らせません。\n\n- **USB-CケーブルがCAT接続です。** サウンドカードも同じケーブルで接続されます。速度は関係ありません。このポートはどの設定値でも無視します。\n- **このポートのRTSやDTRは絶対にHighにしないでください。** シリアルケーブルでは、この2つのラインがPTTとキーイングになっています。\n- **別のアプリがポートを使用している可能性があります**: WSJT-X、fldigi、rigctldはいずれもポートを開いたままにします。\n- **第2世代の無線機は第1世代と動作が異なります。** Menuを長押ししてからAboutを選択し、HW 2.0と表示されれば第2世代です。\n\nこのドライバーはメーカーが公開しているプロトコルをもとに作成したもので、これらの無線機の実機では動作確認していません。中途半端にしか動作しない場合は、ぜひ報告してください。',
			'settings.station.thetisTroubleshootingTitle' => '無線機に接続できない場合、または接続できても追従しない場合',
			'settings.station.thetisTroubleshooting' => '無線機そのものではなく、無線機を動かすプログラムである**Thetis**に接続します。ANAN自体にはCATがありません。\n\n- **ThetisのCATサーバーが動作している必要があります。** ThetisでSetup → Serial/Network/Midi CAT → Networkを開き、**Server Running**にチェックを入れてください。これはTCIサーバーとは別のものです。\n- **ポート**は、Thetis側で変更していなければ13013です。\n- **別のパソコンから接続する場合**は、Thetisのサーバーが127.0.0.1ではなくネットワークアドレスで待ち受けている必要があり、そのパソコンのファイアウォールでポートを通す必要があります。\n- **定格出力**は、フルドライブ時の出力です。ほとんどのANANでは100 W、8000DLEでは200 W、10Eでは10 Wです。アプリは出力をこの値に対する割合で設定します。\n- **CWメッセージはThetisのCWXキーヤーから送信されます。** 送信されない場合は、ThetisでCWXウィンドウを開いてから、もう一度お試しください。\n\nこの項目はThetisが公開しているCATリファレンスをもとに作成したもので、無線機の実機では動作確認していません。中途半端にしか動作しない場合は、ぜひ報告してください。',
			'settings.station.tciTroubleshootingTitle' => '無線機に接続できない場合、または接続できても追従しない場合',
			'settings.station.thetisTciTroubleshooting' => '無線機そのものではなく、無線機を動かすプログラムである**Thetis**に**TCI**で接続します。ANAN自体にはCATがありません。Thetisの**TCIサーバー**が動作している必要があります。これはThetisのSetupで、TCP/IP CATサーバーとは別に設定します。バンドスコープにはThetis 2.10.3.13以降が必要です。',
			'settings.station.expertSdrTciTroubleshooting' => '無線機を動かすプログラムである**ExpertSDR3**に**TCI**で接続します。ExpertSDR3の設定で**TCIサーバー**をオンにしておく必要があります。',
			'settings.station.tciTroubleshooting' => '- **ポート**は、プログラム側で変更していなければ50001です。ExpertSDR2では40001でした。\n- **別のパソコンから接続する場合**は、サーバーが127.0.0.1ではなくネットワークアドレスで待ち受けている必要があり、そのパソコンのファイアウォールでポートを通す必要があります。\n- **定格出力**は、フルドライブ時の出力です。アプリは出力をこの値に対する割合で設定します。\n\nこの項目はTCIの仕様書をもとに作成したもので、無線機の実機では動作確認していません。中途半端にしか動作しない場合は、ぜひ報告してください。',
			'settings.station.yaesuTroubleshootingTitle' => '無線機に接続できても周波数が表示されない場合',
			'settings.station.yaesuTroubleshooting' => '無線機はコマンドを受信していますが、応答していません。ほとんどの場合、原因は次のいずれかです:\n\n- **無線機側でCAT RTSをOFFにする必要があります。** オンのままだと、無線機はアプリがLowに保っているハンドシェイクラインを待ち続けます。Digirig、SignaLink、たいていの自作ケーブルではその同じラインがPTTなので、Highにすると送信状態になってしまいます。無線機本体のUSBポートを使う場合は、代わりに「詳細設定」の**RTSをHighに保持**を使えます。CAT RTSの設定がある場所は機種によって異なります（FT-891ではメニュー**05-08**）。\n- **速度を合わせてください。** 無線機のCAT RATEメニューと同じ速度にします。一致しないと、無線機は無意味なデータを返すか何も返さず、エラーにはなりません。\n- **別のアプリがポートを使っている可能性があります**: WSJT-X、fldigi、rigctldはいずれもポートを開いたままにします。\n- **モードはFT-891の対応表に従います。** Yaesuのほとんどの機種はこれと同じですが、モードの番号の割り当てが違う無線機では、そのモードが誤って表示・設定されます。周波数には影響しません。',
			'settings.station.ftdx3000Troubleshooting' => '無線機のUSBポートでCATを使うには、**メニュー037 CAT SELECTをUSBにする必要があります**。RS232Cに設定されていると、CATは背面のジャックに出ます。\n\nこの項目は公開されているCAT資料をもとに作成したもので、FTDX3000の実機では確認していません。中途半端にしか動作しない場合は、ぜひ報告してください。',
			'settings.station.yaesuRs232Troubleshooting' => '無線機はコマンドを受信していますが、応答していません。ほとんどの場合、原因は次のいずれかです:\n\n- **CATジャックはRS-232です。** USBシリアル変換アダプターとDB-9のストレートケーブルが必要です。クロスケーブルではラインが入れ替わり、無線機には何も届きません。\n- **無線機側でCAT RTSをOFFにする必要があります。** オンのままだと、「詳細設定」の**RTSをHighに保持**がオンでない限り、無線機はアプリがLowに保っているハンドシェイクラインを待ち続けます。\n- **速度を合わせてください。** 無線機のCAT RATEメニューと同じ速度にします。一致しないと、無線機は無意味なデータを返すか何も返さず、エラーにはなりません。\n- **別のアプリがポートを使っている可能性があります**: WSJT-X、fldigi、rigctldはいずれもポートを開いたままにします。\n\nこの項目は公開されているCAT資料をもとに作成したもので、これらの無線機の実機では確認していません。中途半端にしか動作しない場合は、ぜひ報告してください。',
			'settings.station.yaesuUsbTroubleshooting' => '無線機はコマンドを受信していますが、応答していません。ほとんどの場合、原因は次のいずれかです:\n\n- **無線機の2つのUSBポートのうち1つ目を使ってください。** CATは通常1つ目（Windowsでは**Enhanced** COMポート）にあり、2つ目（**Standard**）はPTTとキーイング用です。ポートの選択リストは、2つを見分けられる場合は1つ目を指します。\n- **無線機側でCAT RTSをオフにするか、「RTSをHighに保持」をオンにしてください。** 無線機の**CAT RTS**メニューがオンだと、RTSがLowの間、無線機は応答しません。ポートを開いた直後に一度だけ応答して、その後は何も返さないこともあります。無線機本体のUSBポートを選ぶと、「詳細設定」の**RTSをHighに保持**がオンになります。Digirig、SignaLink、たいていの自作ケーブルではRTSがPTTなので、Highに保持すると送信状態になってしまいます。その場合は、代わりに無線機側でCAT RTSをオフにしてください。\n- **速度を合わせてください。** 無線機のCAT RATEメニューと同じ速度にします。一致しないと、無線機は無意味なデータを返すか何も返さず、エラーにはなりません。\n- **別のアプリがポートを使っている可能性があります**: WSJT-X、fldigi、rigctldはいずれもポートを開いたままにします。',
			'settings.station.k4SerialNotes' => 'K4背面のUSB-B（PC）端子に接続してください。CATにはUSB-PC1とUSB-PC2のどちらも使えます。使っていないポートを選び、無線機側のSerial USB-PCn: Baud Rate設定と速度を合わせてください。このアプリは38400をあらかじめ入力します。必要に応じて変更してください。他のアプリは、もう一方のポートかEthernetを使う必要があります。\n\nこの接続では無線機とそのキーヤーを制御します。このアプリに音声は送られません。',
			'settings.station.k4TcpNotes' => 'K4のEthernet端子をローカルネットワークに接続してください。K4のホスト名またはIPアドレスと、CATポート9200を入力します。パンアダプターやウォーターフォールを表示している間、このアプリは同じホストの固定ポート9201を使います。CATポートを変更しても、スペクトラム用のポートは変わりません。\n\nスペクトラムにはメイン受信機が表示されます。ズーム、リファレンスレベルの調整、速度の操作は、このアプリの表示だけに影響します。音声ストリーミングはサポートされていません。',
			'settings.station.k4PowerTimeout' => '無線機から出力範囲の確認が返らなかったため、K4の出力は変更されませんでした。もう一度お試しください。',
			'settings.station.k4RemoteNotes' => 'K4でリモートアクセスを有効にし、そのネットワークパスワードを入力してください。MainとSubは、無線機の制御とスペクトラムのために1つの暗号化された接続を共有します。デフォルトのポートは9204です。外部からリモート接続する場合は、ポート転送で設定したポートを入力してください。\n\n音声の再生とマイクのストリーミングはサポートされていません。',
			'settings.station.k4ReceiverMain' => 'Main',
			'settings.station.k4ReceiverSub' => 'Sub',
			'settings.station.k4SubReceiverOff' => 'K4のサブ受信機がオフです',
			'settings.station.k4RemotePasswordRequired' => '安全に接続するには、K4のネットワークパスワードを入力してください。',
			'settings.station.k4RemoteHandshakeFailed' => 'K4との安全な接続を確立できませんでした。K4のネットワークパスワードとリモートアクセスの設定を確認してください。',
			'settings.station.k4RemoteUnreachable' => 'K4の安全な接続先に到達できませんでした。K4のアドレス、ポート、リモートアクセスの設定を確認してください。',
			'settings.station.k4PowerRange' => 'K4の出力は0.1〜110 W、トランスバーターのミリワット出力が有効な場合は0.0001〜0.01 Wの範囲にしてください。',
			'settings.station.k3CwVoxOff' => 'CWのVOXがオフのため、無線機はサイドトーンしか出しません。無線機のVOXを短く押すとオンエアできます。',
			'settings.station.elecraftTroubleshootingTitle' => '無線機に接続できても周波数が表示されない場合',
			'settings.station.elecraftTroubleshooting' => 'ElecraftのリグはKenwood CATプロトコルで通信します。KX2とKX3はどちらもこの方法で動作を確認済みで、VFOの双方向の追従、モードの切り替え、CWのゼロインがすべて動作します。\n\n無線機が応答しない場合、ほとんどは次のいずれかが原因です:\n\n- **速度を合わせてください。** 無線機のメニューの**RS232**で設定した速度と同じにします。出荷時は38400です。一致しないと、無線機は無意味なデータを返すか何も返さず、エラーにはなりません。\n- **別のアプリがポートを使っている可能性があります**: WSJT-X、fldigi、rigctldはいずれもポートを開いたままにします。\n\n**周波数は正しいのにモードが違う場合**は、お知らせください。KX2とKX3の項目は、無線機のステータス応答の中の決まった位置からモードを読み取っています。その位置は確認できたリグをもとに決めたもので、別の位置にモードを入れるファームウェアがあっても、報告をいただかない限り分かりません。\n\nK3については、動くとも動かないとも報告がありません。お使いの方は結果をお知らせください。K4には専用の項目があります。',
			'settings.station.lab599TroubleshootingTitle' => '無線機に接続できても周波数が表示されない場合',
			'settings.station.lab599Troubleshooting' => 'TX-500シリーズはKenwood CATプロトコルで通信します。周波数とモードはLiNK500MP経由で動作を確認済みです。出力とメーターはLab599のCATリファレンスをもとに作成したものなので、動いても動かなくても結果をお知らせください。\n\n- **速度を合わせてください。** 無線機のCAT設定と同じ速度にします。変更していなければ9600です。一致しないと、無線機は無意味なデータを返すか何も返さず、エラーにはなりません。\n- **無線機側でCATプロトコルを選んでください。** TS-2000では周波数、モード、出力を扱えます。LAB599ではさらに、アプリから無線機をDIGに切り替え、DIGでの送信を検出し、電源電圧を読み取れます。\n- **LiNK500MP経由の場合**は、メインダイヤルを3秒ほど長押しして、CAT制御をインターフェースに渡してください。\n- **接続方法に合わせてLiNK500MPのモードを設定してください**: BluetoothならMode 3、Bluetooth LEならMode 4です。それ以外のモードでは、Bluetooth LEのスキャンで見つかりません。\n- **Bluetooth経由の場合**、LiNK500MPは2つのシリアルポートとしてペアリングされ、CATが通るのは片方だけです。無線機が応答しないままなら、もう一方を選んでください。',
			'settings.station.lab599TroubleshootingIos' => 'TX-500シリーズはKenwood CATプロトコルで通信します。周波数とモードはLiNK500MP経由で動作を確認済みです。出力とメーターはLab599のCATリファレンスをもとに作成したものなので、動いても動かなくても結果をお知らせください。\n\n- **LiNK500MPをMode 4にしてください。** スキャンする前に、Bluetooth LE用のこのモードにしておきます。それ以外のモードでは、iPhoneやiPadから見つけられません。\n- **CAT制御をLiNK500MPに渡してください**: 無線機のメインダイヤルを3秒ほど長押しします。\n- **無線機側でCATプロトコルを選んでください。** TS-2000では周波数、モード、出力を扱えます。LAB599ではさらに、アプリから無線機をDIGに切り替え、DIGでの送信を検出し、電源電圧を読み取れます。',
			'settings.station.rgoTroubleshootingTitle' => '無線機に接続できても周波数が表示されない場合',
			'settings.station.rgoTroubleshooting' => 'RGO ONEは、ファームウェア1.11以降でUSBポートからKenwood CATプロトコルで通信します（お使いのバージョンはメニュー37で確認できます）。周波数、モード、送信、出力、Sメーター、CWキーイングは、すべて実機で動作を確認済みです。\n\n- **USBポートを使ってください。** シリアルポートとして表示され、どの速度でも応答します。メニュー22で設定するのは、背面のTTL CATポートの速度だけです。\n- **「RTSをHighに保持」と「DTRをHighに保持」はオフのままにしてください**（「詳細設定」にあります）。メニュー32と33がオンだと、無線機はDTRでCWをキーイングし、RTSで送信します。\n- **別のアプリがポートを使っている可能性があります**: WSJT-X、fldigi、rigctldはいずれもポートを開いたままにします。',
			'settings.station.kenwoodTroubleshootingTitle' => '無線機に接続できても周波数が表示されない場合',
			'settings.station.kenwoodTroubleshooting' => 'このドライバーは、KenwoodのTS-590SGとTS-480、QRP LabsのQMXとQCX-mini、ElecraftのKX2とKX3で動作を確認済みです。その他の機種は公開されているCATリファレンスをもとに作成したものなので、動いても動かなくても結果をお知らせください。\n\n無線機が応答しない場合、ほとんどは次のいずれかが原因です:\n\n- **速度を合わせてください。** 無線機のCATメニューと同じ速度にします。一致しないと、無線機は無意味なデータを返すか何も返さず、エラーにはなりません。\n- **別のアプリがポートを使っている可能性があります**: WSJT-X、fldigi、rigctldはいずれもポートを開いたままにします。\n- **メニューでCATを有効にする必要があるリグもあります**。有効にするまでは、まったく応答しません。\n- **Kenwoodの無線機はRTSを待ちます**: CATポートがRTSをハンドシェイクに使うため、「詳細設定」の「RTSをHighに保持」をオンにする必要があります。この設定がデフォルトでオンになる前に作った接続では、オフになっていることがあります。DigirigなどRTSでPTTをオンにするケーブルでは、オフにしてください。オンのままだと無線機が送信してしまいます。\n\n**いくつかのSDRフロントエンドもこれと同じプロトコルで通信します**。そうした機器でも、この項目を試す価値があります。ElecraftのリグはElecraftの下に別に掲載しています。周波数は正しいのにモードが違う、または表示されない場合、そこだけが機種によって異なる部分です。アプリは無線機からの情報でモードを判断し、できなければ直接問い合わせるので、モードの表示が遅れているだけかもしれません。',
			'settings.station.statusConnected' => '接続済み',
			'settings.station.statusLost' => '切断',
			'settings.station.notConfigured' => '未設定',
			'settings.station.currentConfiguration' => '現在の設定',
			'settings.station.so2rRadioName' => ({required Object radio, required Object name}) => '${radio}: ${name}',
			'settings.station.so2rQueueMessages' => 'メッセージを割り込ませずに待機させる',
			'settings.station.so2rQueueMessagesDescription' => '無線機が2台のとき、一方へのメッセージは、もう一方の送信を止めずに、その送信が終わるまで待ちます。',
			'settings.station.so2rSwitch' => 'SO2R切替器',
			'settings.station.so2rSwitchBuiltIn' => ({required Object radio}) => '${radio}に内蔵',
			'settings.station.so2rSwitchComputer' => 'このパソコン',
			'settings.station.so2rSwitchSettings' => 'SO2R切替器の設定',
			'settings.station.so2rStereo' => 'ステレオ: 無線機Aは左、無線機Bは右',
			'settings.station.so2rListenWhileTransmitting' => '送信中にもう一方の無線機を聞く',
			'settings.station.noRadioBSelected' => '無線機Bが選択されていません',
			'settings.station.radioMode' => '無線機のモード',
			'settings.station.keyerNotSupported' => '現在の無線機ではサポートされていません',
			'settings.station.catControlPreferences' => 'CAT制御の設定',
			'settings.station.chooseTransceiver' => '無線機を選択',
			'settings.station.configurationSection' => '詳細',
			'settings.station.noTransceiverSelected' => '無線機が選択されていません',
			'settings.station.makeMainVfo' => ({required Object name}) => '${name}をメインVFOに使用',
			'settings.station.sectionTransceivers' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, zero: '無線機なし', other: '無線機${count}台', ), 
			'settings.station.sectionAntennas' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'アンテナ${count}本', ), 
			'settings.station.sectionOtherEquipment' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'その他の機器${count}台', ), 
			'settings.station.equipmentInventory' => '機器一覧',
			'settings.station.equipmentInUse' => '無線機操作',
			'settings.station.noTransceiver' => 'なし',
			'settings.station.peerRadioNotAvailable' => '利用不可',
			'settings.station.peerRadioOnDevice' => ({required Object device}) => '${device}に接続',
			'settings.station.peerRadioElsewhereTitle' => ({required Object radio}) => '${radio}は別のデバイスに接続されています',
			'settings.station.peerRadioElsewhereMessage' => ({required Object device}) => 'この無線機は${device}に接続されています。接続と設定は、そのデバイスで行います。',
			'settings.station.antennaInUse' => '使用中のアンテナ',
			'settings.station.loggedKey' => '使用中の電鍵',
			'settings.station.chooseLocationSource' => '位置情報の取得元を選択',
			'settings.station.locationFromThis' => ({required Object name}) => '${name}から位置情報を取得',
			'settings.station.systemLocation.windows' => 'Windowsの位置情報サービス',
			'settings.station.systemLocation.macos' => 'macOSの位置情報サービス',
			'settings.station.systemLocation.linux' => 'Linuxの位置情報サービス',
			'settings.station.systemLocation.browser' => 'ブラウザーの位置情報',
			'settings.station.systemLocation.device' => 'デバイスの位置情報',
			'settings.station.scopeInUse' => 'スペクトラムの取得元',
			'settings.station.scopeRadiosOwn' => '無線機自体のスコープ',
			'settings.station.split' => 'スプリット',
			'settings.station.splitSwap' => 'A/Bを入れ替え',
			'settings.station.splitCopy' => 'AをBにコピー',
			'settings.station.splitMode' => 'モード',
			'settings.station.splitNormal' => '通常',
			'settings.station.splitNormalDetail' => '通常（Aで受信、Bで送信とチューニング）',
			'settings.station.splitRunning' => 'ランニング',
			'settings.station.splitRunningDetail' => 'ランニング（Aで受信とチューニング、Bで送信）',
			'settings.station.secondReceiver' => '第2受信機',
			'settings.station.secondReceiverFollows' => '第2受信機の追従先',
			'settings.station.secondReceiverFollowsNothing' => 'なし、単独でチューニング',
			'settings.station.secondReceiverFollowsReceive' => '受信周波数',
			'settings.station.secondReceiverFollowsTransmit' => '送信周波数',
			'settings.station.keyInUse' => 'CWキーイング',
			'settings.station.phoneKeying' => '電話キーイング',
			'settings.station.phoneKeyingNone' => 'なし',
			'settings.station.phoneKeyingRadio' => ({required Object radio}) => '${radio}のメモリー',
			'settings.station.phoneKeyingComputer' => 'このパソコンの音声',
			'settings.station.phoneKeyingComputerWords' => 'このパソコンの音声と単語',
			'settings.station.phoneKeyingOff' => '電話キーイングはオフです',
			'settings.station.computerVoiceSettings' => 'パソコンの音声',
			'settings.station.cwKeyingOptions' => 'CWキーイングのオプション',
			'settings.station.noneSelected' => 'なし',
			'settings.station.moreSettings' => 'その他の設定',
			'settings.station.icomCivTroubleshootingTitle' => '同じ無線機にシリアルポートが2つ表示される場合',
			'settings.station.icomCivTroubleshooting' => 'IC-705をはじめとするいくつかのIcomの無線機は、USBシリアルポートを同時に**2つ**提供し（IcomはPort A、Port Bと呼んでいます）、どちらもデフォルトでCI-Vに設定されています。このアプリもOSも、それ以上は2つを見分けられません。同じUSBベンダー/プロダクトIDが2回表示されるだけで、ここでは末尾に`#2`が付くこともあります。**たいていはPort Aが正解です**。通常はOSやブラウザーが最初に表示するほうで、このアプリが2つのポートを見分けられる場合は、そちらに「推奨」と表示します。コマンドを送っても無線機がまったく応答しない場合は、次にもう一方のポートを試してください。',
			'settings.station.civAddressTroubleshootingTitle' => '無線機がまったく応答しない場合',
			'settings.station.civAddressTroubleshooting' => '- **CI-Vアドレスを合わせてください。** 無線機のメニューと同じにします。この項目には機種の出荷時のアドレスがあらかじめ入力されていますが、CI-Vバスを共有しているリグでは、まさにそのアドレスが変更されているものです。違うアドレスに送られたフレームは黙って無視されるため、ケーブルの断線とまったく同じに見えます。\n- **速度を合わせてください。** 無線機のCI-V BAUD RATE（USBの場合はCI-V USB Baud Rate）と同じにします。無線機はここに表示されている数値と同じに設定し、**Autoにはしないでください**。Autoにすると、IC-7300など一部の無線機は、接続してから1分ほどで応答しなくなります。\n- **別のアプリがポートを使っている可能性があります**: WSJT-X、fldigi、rigctldはいずれもポートを開いたままにします。',
			'settings.station.civAddressFixedSpeedTroubleshooting' => ({required Object speed}) => '- **CI-Vアドレスを合わせてください。** 無線機のメニューと同じにします。この項目には機種の出荷時のアドレスがあらかじめ入力されていますが、CI-Vバスを共有しているリグでは、まさにそのアドレスが変更されているものです。違うアドレスに送られたフレームは黙って無視されるため、ケーブルの断線とまったく同じに見えます。\n${speed}\n- **別のアプリがポートを使っている可能性があります**: WSJT-X、fldigi、rigctldはいずれもポートを開いたままにします。',
			'settings.station.icomUsbSpeedFollows' => '- **設定する速度はありません。** USB経由では、この無線機はパソコン側の速度に合わせて通信します。この項目は常に、スコープに必要な速度である115200を使います。',
			'settings.station.ic7610UsbSpeed' => '- **CI-V USB Baud Rateを115200に設定してください**。スコープに必要なため、この項目は常にこの速度を使います。**Autoにはしないでください**。それ以外の速度に設定された無線機は、何も応答しません。',
			'settings.station.civTransceiveTitle' => 'アプリが無線機の変化に追従するのが遅い場合',
			'settings.station.civTransceive' => '無線機で変更した周波数やモードがアプリに表示されるまで数秒かかる場合は、無線機の**CI-V Transceive**設定をオンにしてください（現行のほとんどの機種では、SET > Connectors > CI-Vにあります）。オンにすると、無線機は変更があるたびにすぐ知らせます。オフだと、アプリは数秒ごとに問い合わせたときにしか変更が分かりません。',
			'settings.station.ic7300Mk2Note' => '\n- **IC-7300 MK2**の出荷時のアドレスは、ここにあらかじめ入力されている`94`ではなく`B6`です。代わりにIC-7300 MK2の項目を選んでください。',
			'settings.station.ic705PortNote' => '\n- **IC-705**は2つのUSBシリアルポートを提供し、どちらにも無線機の名前が付いています。CI-Vはそのうち**1つ目**にあり、ポートの選択リストは、2つを見分けられる場合はそちらを指します。',
			'settings.station.ic7760PortNote' => '\n- **IC-7760**は、提供する2つのUSBシリアルポートのうち**Port A**でCI-Vを扱います。',
			'settings.station.x6100PortNote' => '\n- **X6100**は**DEV**ポートでCI-Vを扱います。提供する2つのシリアルポートのうち2つ目で、ポートの選択リストはこちらを指します。',
			'settings.station.rigctldTroubleshootingTitle' => 'アプリが接続できない場合',
			'settings.station.rigctldTroubleshooting' => 'これは無線機に直接ではなく、**自分で実行しているrigctldデーモン**に接続します。無線機との通信はHamlibのバックエンドが行い、数百の機種に対応しています。\n\n- **デーモンをあらかじめ実行しておく必要があります**。例: `rigctld -m 1035 -r /dev/ttyUSB0`。無線機の機種番号は`rigctl -l`で調べられます。\n- **別のパソコンから接続する場合**は、`-T 0.0.0.0`を付けて起動してください。デフォルトでは、rigctldは自身が動いているパソコンからの接続しか受け付けません。\n- **ポート**は、デーモンを`-t`付きで起動していなければ4532です。\n- 接続できたのに周波数が表示されない場合は、たいていデーモン自体が無線機と通信できていません。デーモンを実行しているパソコンで`rigctl -m 2 f`を実行して確認してください。',
			'settings.station.flrigTroubleshootingTitle' => 'アプリが接続できない場合',
			'settings.station.flrigTroubleshooting' => 'これは無線機に直接つながるのではなく、**ご自身で起動しておくflrig**に接続します。無線機とのやり取りはflrigが行い、ほとんどのメーカーと機種に対応しています。\n\n- **flrigをあらかじめ起動し**、flrig側で無線機を設定して接続しておく必要があります。\n- **ポート**は、flrigの設定（Config → Setup → Server）で変更していなければ12345です。\n- **別のパソコンから接続する場合**は、flrigのサーバーに到達できることを確認してください。flrigはすべてのインターフェースで待ち受けますが、ファイアウォールが通さないことがあります。\n- 接続後に周波数が表示されないときは、たいていflrig自体が無線機と通信できていません。flrigの表示がダイヤルの動きに追従しているか確認してください。',
			'settings.station.hrdTroubleshootingTitle' => 'アプリが接続できない場合',
			'settings.station.hrdTroubleshooting' => 'これは無線機に直接つながるのではなく、**パソコンで実行中のHam Radio DeluxeのRig Control**に接続します。無線機とのやり取りはHRDが行います。\n\n- **Rig Controlをあらかじめ起動し**、無線機に接続しておく必要があります。\n- **Rig ControlのIPサーバーを有効にする必要があります**。Rig Controlが他のプログラムとやり取りするのは、このIPサーバー経由だけです。\n- **ポート**は、IPサーバーの設定で変更していなければ7809です。\n- **別のパソコンから接続する場合**は、ファイアウォールが接続を通すことを確認してください。\n\nこの項目はHRDのプロトコルについて公開されている説明をもとに作成したもので、実際のHRDでは動作確認していません。中途半端にしか動作しない場合は、ぜひ報告してください。',
			'settings.station.n3fjpTroubleshootingTitle' => 'アプリが接続できない場合',
			'settings.station.n3fjpTroubleshooting' => 'これは無線機に直接つながるのではなく、**パソコンで実行中のN3FJPのログプログラム**に接続します。無線機とのやり取りはN3FJPが行います。\n\n- **プログラムのAPIをオンにする必要があります**: Settings → Application Program Interfaceで**TCP API Enabled**にチェックを入れます。\n- **ポート**は、そこで変更していなければ1100です。\n- 無線機に追従したり周波数を合わせたりするには、**N3FJPに無線機インターフェースが設定されている必要があります**。設定されていない場合は、入力ウィンドウに入力された内容だけが報告されます。\n- N3FJPが報告するのはバンド、モード、周波数だけです。出力や送信状態は報告されません。\n\nこの項目はN3FJPが公開しているAPIをもとに作成したもので、実際のN3FJPでは動作確認していません。中途半端にしか動作しない場合は、ぜひ報告してください。',
			'settings.station.commanderTroubleshootingTitle' => 'アプリが接続できない場合',
			'settings.station.commanderTroubleshooting' => 'これは無線機に直接つながるのではなく、**パソコンで実行中のDXLab Commander**に接続します。無線機とのやり取りはCommanderが行います。\n\n- **Commanderをあらかじめ起動し**、無線機に接続しておく必要があります。\n- **Commanderのネットワークサービスをオンにする必要があります**: CommanderのConfigurationウィンドウのRadioパネルにある**Net Serv**ボタンです。\n- **ポート**は52002です。Net Servの**Base Port**（変更していなければ52000）から始まるブロックの3番目のポートです。\n- **別のパソコンから接続する場合**は、ファイアウォールが接続を通すことを確認してください。\n\nこの項目はCommanderが公開しているTCPメッセージをもとに作成したもので、実際のCommanderでは動作確認していません。中途半端にしか動作しない場合は、ぜひ報告してください。',
			'settings.station.ic705TroubleshootingTitle' => '無線機がまったく応答しない場合',
			'settings.station.ic705Troubleshooting' => 'この無線機のリモート制御セッションは**1つだけ**です。ログインが無視されるときは、ほぼ間違いなく他の何かがそのセッションを使っています。\n\n- **他のクライアントを終了してください**。同じ無線機に接続しているwfviewやRS-BA1がその1つのセッションを占有している間、ここからのログインは無視されるだけです。\n- **無線機のネットワーク設定を確認してください**。WLANがオンで、無線機が同じネットワーク上にあり、リモート制御（Network）機能が有効になっている必要があります。\n- **ポートを一致させてください**。無線機のControl PortとSerial Port（UDP）、またはそこへ転送しているポートと同じにします。ポートが違っていると、電源が入っていない無線機と同じで何も返ってきません。\n- 状態が変わらないときは、**無線機のWLANを一度オフにしてからオンにしてください**。無線機側に残ったままのセッションを確実に解消できます。\n\n**パスワードが間違っている場合ははっきり拒否され**、無応答にはなりません。「拒否」のメッセージではなくここに来たのであれば、原因はパスワードではありません。',
			'settings.station.icomLanTroubleshooting' => 'この無線機のリモート制御セッションは**1つだけ**です。ログインが無視されるときは、ほぼ間違いなく他の何かがそのセッションを使っています。\n\n- **他のクライアントを終了してください**。同じ無線機に接続しているwfview、RS-BA1、IcomのRemote Utilityがその1つのセッションを占有している間、ここからのログインは無視されるだけです。\n- **無線機のネットワーク設定を確認してください**。無線機のLANポートがこのデバイスと同じネットワークにつながっていて、**Network Control**がオンで、ユーザー名とパスワードが無線機にネットワークユーザーとして登録されている必要があります。\n- **ポートを一致させてください**。無線機のControl PortとSerial Port（UDP）、またはそこへ転送しているポートと同じにします。ポートが違っていると、電源が入っていない無線機と同じで何も返ってきません。\n- **接続できても応答がない場合**は、ここのCI-Vアドレスを無線機のCI-V ADDRESSメニューと一致させる必要があります。この項目には、その機種の出荷時のアドレスがあらかじめ入力されています。\n- 状態が変わらないときは、**無線機の電源を入れ直してください**。',
			'settings.station.statusStale' => '応答なし',
			_ => null,
		} ?? switch (path) {
			'settings.station.statusDisconnected' => '未接続',
			'settings.station.statusConnecting' => '接続中…',
			'settings.station.statusDisconnecting' => '切断中…',
			'settings.station.statusError' => '接続に失敗しました',
			'settings.station.currentRadioSettings' => '現在の無線機の設定',
			'settings.station.antennaBands' => 'バンド',
			'settings.station.antennaType' => 'アンテナの種類',
			'settings.station.antennaTypeRequired' => 'アンテナの種類を選択してください',
			'settings.station.antennaTypes.dipole' => 'ダイポール',
			'settings.station.antennaTypes.vertical' => 'バーチカル',
			'settings.station.antennaTypes.yagiBeam' => '八木 / ビーム',
			'settings.station.antennaTypes.loop' => 'ループ',
			'settings.station.antennaTypes.longWire' => 'ロングワイヤー / EFHW',
			'settings.station.antennaTypes.otherType' => 'その他',
			'settings.station.keyType' => '電鍵の種類',
			'settings.station.keyTypeRequired' => '電鍵の種類を選択してください',
			'settings.station.keyTypes.straight' => '縦振れ電鍵',
			'settings.station.keyTypes.sideswiper' => '複式電鍵（サイドスワイパー）',
			'settings.station.keyTypes.bug' => 'バグキー（機械式半自動）',
			'settings.station.keyTypes.fullyAutomatic' => '全自動キーヤー',
			'settings.station.keyTypes.singlePaddle' => 'シングルパドル',
			'settings.station.keyTypes.dualPaddle' => 'デュアルパドル',
			'settings.station.keyTypes.computerDriven' => 'パソコン制御',
			'settings.station.keyTypes.otherType' => 'その他',
			'settings.station.softwareIntermediaries' => '中継ソフトウェア',
			'settings.station.otherBrands' => 'その他のメーカー',
			'settings.station.otherEquipment' => 'その他の機器（アンテナ、電鍵など）',
			'settings.station.developmentTools' => '開発ツール',
			'settings.station.newAntenna' => '新しいアンテナ',
			'settings.station.newKey' => '新しい電鍵',
			'settings.station.newKeyer' => 'WinKeyer（K1ELまたは互換機）',
			'settings.station.newMidiController' => 'MIDIコントローラー',
			'settings.station.newGpsReceiver' => 'GPS受信機（USB、シリアル、ネットワーク）',
			'settings.station.newGpsd' => 'gpsd（GPSデーモン）',
			'settings.station.midi.name' => '名前',
			'settings.station.midi.device' => 'デバイス',
			'settings.station.midi.deviceNone' => 'デバイスを選択',
			'settings.station.midi.deviceMissing' => ({required Object name}) => '${name}（未接続）',
			'settings.station.midi.statusConnected' => '接続済み',
			'settings.station.midi.statusWaiting' => '未接続です。接続するか電源を入れてください',
			'settings.station.midi.statusNoDevice' => 'このコントローラーにあたるデバイスを選択してください',
			'settings.station.midi.statusUnavailable' => 'このデバイスではMIDIを利用できません',
			'settings.station.midi.statusFailed' => ({required Object message}) => '開けませんでした: ${message}',
			'settings.station.midi.lastMessage' => '最後のメッセージ',
			'settings.station.midi.lastNone' => 'ツマミやボタンを動かすと、送られてくる内容が表示されます',
			'settings.station.midi.notMapped' => '未割り当て',
			'settings.station.midi.shortcut' => ({required Object command}) => 'ショートカット: ${command}',
			'settings.station.midi.sectionRadioA' => '無線機A',
			'settings.station.midi.sectionRadioB' => '無線機B',
			'settings.station.midi.radioBNeedsSo2r' => '無線機Bの操作は、SO2Rがオンのときだけ働きます。',
			'settings.station.midi.sectionKeying' => 'メッセージ',
			'settings.station.midi.learn' => '学習',
			'settings.station.midi.learning' => 'ツマミやボタンを動かしてください…',
			'settings.station.midi.clear' => 'クリア',
			'settings.station.midi.unmapped' => '—',
			'settings.station.midi.needsButton' => 'ボタンかパッドが必要です。別のもので試してください',
			'settings.station.midi.needsEncoder' => 'CCを送るツマミが必要です。別のもので試してください',
			'settings.station.midi.needsFader' => 'ツマミかスライダーが必要です。別のもので試してください',
			'settings.station.midi.coding' => 'エンコード方式',
			'settings.station.midi.codings.relative' => '相対（自動）',
			'settings.station.midi.codings.twos' => '相対（2の補数）',
			'settings.station.midi.codings.offset64' => '相対（オフセット64）',
			'settings.station.midi.codings.sign' => '相対（符号ビット）',
			'settings.station.midi.codings.absolute' => '絶対値のツマミ',
			'settings.station.midi.step' => 'ステップ',
			'settings.station.midi.stepCw' => 'CWのステップ',
			'settings.station.midi.pttHold' => '押している間',
			'settings.station.midi.pttToggle' => 'トグル',
			'settings.station.midi.pttMode' => 'PTTモード',
			'settings.station.midi.settingsFor' => ({required Object target}) => '${target}の設定',
			'settings.station.midi.control.cc' => ({required Object number, required Object channel}) => 'CC ${number} · ch ${channel}',
			'settings.station.midi.control.note' => ({required Object number, required Object channel}) => 'ノート ${number} · ch ${channel}',
			'settings.station.midi.control.pb' => ({required Object channel}) => 'ピッチベンド · ch ${channel}',
			'settings.station.midi.targets.vfoCoarse' => 'VFO粗調整',
			'settings.station.midi.targets.vfoFine' => 'VFO微調整',
			'settings.station.midi.targets.ptt' => 'PTT',
			'settings.station.midi.targets.power' => 'パワー',
			'settings.station.midi.targets.wpm' => 'キーヤー速度',
			'settings.station.midi.targets.bandUp' => 'バンドアップ',
			'settings.station.midi.targets.bandDown' => 'バンドダウン',
			'settings.station.midi.targets.modeNext' => '次のモード',
			'settings.station.midi.targets.passbandLow' => '通過帯域の下端',
			'settings.station.midi.targets.passbandHigh' => '通過帯域の上端',
			'settings.station.midi.targets.afGain' => 'AFゲイン',
			'settings.station.midi.targets.rfGain' => 'RFゲイン',
			'settings.station.midi.targets.mute' => 'ミュート',
			'settings.station.midi.targets.message' => ({required Object n}) => 'メッセージ${n}',
			'settings.station.midi.targets.stop' => '送信を停止',
			'settings.station.midi.ignored.noRadio' => '無線機なし',
			'settings.station.midi.ignored.so2rOff' => 'SO2Rがオフ',
			'settings.station.midi.ignored.dataMode' => 'デジタルモードでは周波数を動かしません',
			'settings.station.midi.ignored.noPtt' => 'この無線機にはアプリから操作できるPTTがありません',
			'settings.station.midi.ignored.notPhone' => 'PTTは電話モードでのみ働きます',
			'settings.station.midi.ignored.keyedElsewhere' => 'すでに別のところから送信中のため、何もしません',
			'settings.station.midi.ignored.unsupported' => '無線機がこの値を報告しません',
			'settings.station.midi.ignored.noMovement' => '動きなし',
			'settings.station.midi.ignored.muteNeedsAf' => 'この無線機はAFゲインでミュートします。先にAFゲインのツマミを一度動かしてください',
			'settings.station.keyViaRadio' => ({required Object radio}) => '${radio}のCATキーヤー',
			'settings.station.keyOnDevice' => ({required Object device}) => '${device}の電鍵',
			'settings.station.trackStationInfo' => 'QSOごとにステーション情報を記録',
			'settings.station.includeStationInfoInAdif' => 'ADIFエクスポートに含める',
			'settings.station.whatToTrack' => '何を記録しますか？',
			'settings.station.trackFieldRig' => '無線機',
			'settings.station.trackFieldPower' => 'パワー',
			'settings.station.watts' => 'ワット',
			'settings.station.trackFieldAntenna' => 'アンテナ',
			'settings.station.trackFieldKey' => '電鍵',
			'settings.station.placeholderConnectDelay' => '接続遅延（ms）',
			'settings.station.placeholderConnectDelayDescription' => 'シミュレートするハンドシェイクにかかる時間です。空欄または0ならすぐに接続します。',
			'settings.station.placeholderDropAfter' => '切断までの時間（秒）',
			'settings.station.placeholderDropAfterDescription' => '再接続の動作を試すために、接続を自動的に切断します。空欄または0なら切断しません。',
			'settings.station.placeholderFailConnect' => '常に接続に失敗させる',
			'settings.station.placeholderConnectFailure' => 'この機器は接続を拒否するよう設定されています',
			'settings.station.placeholderFreq' => '周波数（kHz）',
			'settings.station.placeholderFreqDescription' => 'この無線機の開始時の周波数です。その後は、アプリが合わせた周波数をそのまま報告します。',
			'settings.station.placeholderMode' => 'モード',
			'settings.station.placeholderModeDescription' => 'この無線機の開始時のモードです。例: USB、CW、FT8。',
			'settings.station.placeholderPower' => 'パワー（ワット）',
			'settings.station.placeholderPurpose' => 'どのリグを使っているかをログに記録しておくための無線機です',
			'settings.station.placeholderReplyDelay' => '応答遅延（ms）',
			'settings.station.placeholderReplyDelayDescription' => 'この無線機が変更を報告するまでにかかる時間です。空欄または0ならすぐに応答します。',
			'settings.station.cwKeyerField' => 'CAT CWキーヤー',
			'settings.station.cwKeyerFieldDescription' => 'この無線機が、CAT経由で送られたテキストからCWを送出できるかどうかです。アプリが知らないリグではオフです。',
			'settings.station.voiceMemories' => 'ボイスメモリー',
			'settings.station.voiceMemoriesDescription' => '無線機がCAT経由で再生できるボイスメモリーの数です。ない場合は0にします。',
			'settings.station.voiceMemoriesInvalid' => '0以上の整数',
			'settings.station.provides' => '提供する機能',
			'settings.station.providesScope' => 'バンドスコープ',
			'settings.station.providesKeyer' => 'CWキーヤー',
			'settings.station.providesVoice' => 'ボイスキーヤー',
			'settings.station.providesSwitch' => 'アンテナ切替器',
			'settings.station.providesRotator' => 'ローテーター',
			'settings.station.providesAudioMixer' => '音声ミキサー',
			'settings.station.providesSo2rController' => 'SO2Rコントローラー',
			'settings.station.providesAntenna' => 'アンテナ',
			'settings.station.providesKey' => '電鍵',
			'settings.station.yaesuMeterCapture' => 'メーターの値を記録',
			'settings.station.yaesuBinaryMeterCaptureDescription' => '送信中に無線機の出力メーターと高SWRフラグを読み取り、生の値をログに出力します。Yaesuが公開していない目盛りを作るためのもので、値はメーターとしては表示されません。',
			'settings.station.kenwoodMeterCaptureDescription' => '受信中は無線機のSメーターを、送信中は出力、SWR、COMP、ALCの各メーターを読み取り、生の値をログに出力します。Kenwoodが公開していない目盛りを作るためのものです。',
			'settings.station.yaesuMeterCaptureDescription' => '送信中に無線機のPO、SWR、ALCの各メーターを読み取り、生の値をログに出力します。Yaesuが公開していない目盛りを作るためのもので、値はメーターとしては表示されません。',
			'settings.station.telemetryInterval' => 'メーター読み取り間隔（ms）',
			'settings.station.telemetryIntervalDescription' => '送信中に無線機のメーターを読み取る間隔です。空欄にすると、この接続で可能な最速（200 ms以内）で読み取ります。',
			'settings.station.telemetryIntervalInvalid' => ({required Object min, required Object max}) => '${min}〜${max}の整数（ミリ秒）',
			'settings.station.pollInterval' => 'アイドル時のポーリング間隔（ms）',
			'settings.station.pollIntervalDescription' => ({required Object fallback}) => '周波数もモードも変化していない間に、無線機へ問い合わせる間隔です。空欄にすると${fallback} msになります。',
			'settings.station.pollIntervalInvalid' => ({required Object min, required Object max}) => '${min}〜${max}の整数（ミリ秒）',
			'settings.station.ratedPower' => '定格出力（W）',
			'settings.station.ratedPowerDescription' => 'この無線機のフルドライブ時の出力です。SDRプログラムは、出力をこの値に対する割合で設定します。空欄にすると100 Wになります。',
			'settings.station.ratedPowerInvalid' => ({required Object max}) => '1〜${max}の整数（ワット）',
			'settings.station.advancedSettings' => '詳細設定',
			'settings.station.placeholderSwr' => 'SWRの値',
			'settings.station.placeholderSwrDescription' => '送信中にこの無線機がSWRメーターの値として報告する数値です。1.8を超えるとパネルに警告が出ます。',
			'settings.station.placeholderSwrInvalid' => '1以上の数値',
			'settings.station.keyerNone' => 'なし',
			'settings.station.cwDialect' => 'CWキーイングの方式',
			'settings.station.cwDialectDescription' => 'この無線機が受け付けるKYコマンドの形式です。「なし」の場合、CAT経由のCWキーイングは行いません。',
			'settings.station.cwDialectKenwood' => 'Kenwood（KY、24文字にパディング）',
			'settings.station.cwDialectElecraft' => 'Elecraft（KYテキスト）',
			'settings.station.voiceDialect' => 'ボイスキーヤーの方式',
			'settings.station.voiceDialectDescription' => 'この無線機がCAT経由でボイスメモリーを再生する方式です。「なし」の場合、CAT経由のボイスメモリーは使いません。方式を選んで数を指定しない場合は、その方式のデフォルトの数が使われます。',
			'settings.station.voiceDialectPb' => 'Kenwood（PB、TS-590方式）',
			'settings.station.voiceDialectK4' => 'Elecraft K4（PBとDA）',
			'settings.station.voiceDialectKx' => 'Elecraft KX2/KX3（スイッチタップ）',
			'settings.station.voiceDialectK3' => 'KDVR3搭載のElecraft K3/K3S（スイッチタップ）',
			'settings.station.placeholderDiagnostic' => 'シミュレーション',
			'settings.station.placeholderWholeNumberInvalid' => '0以上の整数を入力してください',
			'settings.station.placeholderFreqInvalid' => '0より大きいkHz単位の周波数を入力してください',
			'settings.station.placeholderModeInvalid' => 'モード名を入力してください（例: USB、CW、FT8）',
			'settings.station.simulatedSwitchAntennas' => 'アンテナ',
			'settings.station.simulatedSwitchRadios' => '無線機ポート',
			'settings.station.simulatedSwitchCountInvalid' => ({required Object min, required Object max}) => '${min}〜${max}の整数',
			'settings.station.switchLayout' => 'レイアウト',
			'settings.station.switchLayoutDescription' => '無線機を切替器のどちら側につないでいるかです。',
			'settings.station.switchLayoutRequired' => '切替器の配線を選択してください',
			'settings.station.switchCommandRefused' => ({required Object command, required Object code}) => '切替器が「${command}」を拒否しました（エラー${code}）',
			'settings.station.switchBusyTransmitting' => 'そのポートは送信中のため、アンテナは変更されませんでした',
			'settings.station.switchNoAntenna' => 'なし',
			'settings.station.switchLayoutSides' => ({required Object antennas, required Object radios}) => 'アンテナ${antennas}本、無線機${radios}台',
			'settings.station.switchLayoutSidesOneRadio' => ({required Object antennas}) => 'アンテナ${antennas}本、無線機1台',
			'settings.station.switchLayoutSidesOneAntenna' => ({required Object radios}) => 'アンテナ1本、無線機${radios}台',
			'settings.station.switchCommonPort' => '共通',
			'settings.station.dcnAddress' => 'デバイスアドレス',
			'settings.station.dcnAddressDescription' => 'モジュールのDIPスイッチで設定したアドレスです。同軸リレーモジュールの出荷時の設定は2です。',
			'settings.station.dcnAddressRequired' => '1〜99のデバイスアドレスを入力してください',
			'settings.station.switchPortLabel' => ({required Object port}) => 'ポート${port}',
			'settings.station.switchPortAutoHint' => 'バンドデータに追従',
			'settings.station.switchPortTransmittingHint' => '送信中のため今は変更できません',
			'settings.station.switchCurrentStateHeader' => '現在の状態',
			'settings.station.switchCurrentStateDescription' => '各無線機ポートが今どのアンテナにつながっているかです。変更はすぐに反映されます。',
			'settings.station.switchWiringHeader' => '配線',
			'settings.station.switchWiringDescription' => '各アンテナポートに分かりやすい名前を付け、そこにつないでいるアンテナを選択してください。',
			'settings.station.switchPortNamePlaceholder' => '自分で付ける名前',
			'settings.station.switchPortAntenna' => 'アンテナ',
			'settings.station.switchPortInhibitedHint' => '送信禁止',
			'settings.station.rotatorAxes' => '軸',
			'settings.station.rotatorAxesDescription' => 'ローテーターが方位角だけを回すのか、仰角も回すのか（G-5500など）です。',
			'settings.station.rotatorAxesAzimuth' => '方位角のみ',
			'settings.station.rotatorAxesAzimuthElevation' => '方位角と仰角',
			'settings.station.rotatorAzimuthOffset' => '方位角オフセット',
			'settings.station.rotatorAzimuthOffsetDescription' => 'コントローラーの0度が真北でない場合に、コントローラーの読み値に加える度数です。回転の指示もこれに合わせて補正されます。',
			'settings.station.rotatorElevationOffset' => '仰角オフセット',
			'settings.station.rotatorAzimuthMin' => '方位角の下限',
			'settings.station.rotatorAzimuthMax' => '方位角の上限',
			'settings.station.rotatorAzimuthMaxDescription' => 'コントローラー側の度数で指定します。オーバーラップのあるローテーターでは360より大きくします。その場合は回転の少ない方向に回ります。',
			'settings.station.rotatorElevationMin' => '仰角の下限',
			'settings.station.rotatorElevationMax' => '仰角の上限',
			'settings.station.rotatorElevationMaxDescription' => 'コントローラー側の度数で指定します。反転（フリップ）できるローテーターでは90より大きくします。',
			'settings.station.rotatorDegreesInvalid' => ({required Object min, required Object max}) => '${min}〜${max}の整数（度）',
			'settings.station.rotatorLimitsInvalid' => '下限は上限より小さくしてください',
			'settings.station.rotatorPollInterval' => 'ポーリング間隔（ms）',
			'settings.station.rotatorPollIntervalDescription' => ({required Object fallback}) => 'ローテーターに向きを問い合わせる間隔です。空欄にすると${fallback} msになります。',
			'settings.station.rotatorAxesRequired' => 'ローテーターが回る軸を選択してください',
			'settings.station.rotatorRefused' => 'コントローラーがコマンドを拒否しました。GS-232モードに設定されているか確認してください。',
			'settings.station.buddihexStuck' => 'マストが、最後に指示した位置の手前で止まりました。何かが引っかかっていないか確認してください。そのうえで今の位置から5°を超えて回すと、この表示は消えます。',
			'settings.station.buddihexCompassMissing' => 'ローテーターのコントローラーがコンパスを検出できません。コンパスとコントローラー基板の間の配線を確認してください。',
			'settings.station.buddihexCompassNotReady' => 'ローテーターのコンパスがまだ準備できていません。この表示が消えない場合は、コントローラーの電源を入れ直してください。',
			'settings.station.buddihexCompassCalibration' => 'コントローラーの起動時に、ローテーターのコンパスがキャリブレーションのチェックに失敗しました。もう一度チェックするには、コントローラーの電源を入れ直してください。',
			'settings.station.buddihexFault' => 'ローテーターのコントローラーがコンパスの異常を報告しています。',
			'settings.station.buddihexTroubleshooting' => 'BuddiHexローテーターのコントローラーは、WiFi経由のUDPポート4210で応答します:\n\n- **コントローラー自身のWiFiネットワーク**（設定が済むまでコントローラーが作るネットワークで、名前はESP-に英数字6文字が続きます）では、アドレスは192.168.4.1です。先にこのデバイスをそのネットワークに接続してください。\n- **お使いのWiFi**では、コントローラーのWebページでそのWiFiを設定したあと、ルーターが割り当てたアドレスを使います。ルーターのデバイス一覧には、コントローラーがESP-と同じ英数字6文字の名前で表示されます。\n- **電源を入れるたびに方位をキャリブレーションしてください**。アンテナを真北に向けてから、コントローラーのWebページでCalibrate Northを押します。電源を切るとキャリブレーションは失われ、やり直すまではコンパスの磁気方位が報告されます。\n- **Mac、iPhone、iPad**では、Ham2K Power Loggerにローカルネットワークへのアクセスを許可する必要があります（設定 → プライバシーとセキュリティ → ローカルネットワーク）。',
			'settings.station.rotctldRefused' => ({required Object code}) => 'rotctldがコマンドを拒否しました（Hamlibエラー${code}）。',
			'settings.station.rotctldReadFailed' => ({required Object code}) => 'rotctldがローテーターの向きを読み取れませんでした（Hamlibエラー${code}）。',
			'settings.station.rotctldPastLimits' => ({required Object code}) => 'rotctldが、その方位はローテーターの範囲外だとして拒否しました（Hamlibエラー${code}）。rotctldの起動時に指定した範囲を確認してください。',
			'settings.station.rotctldTimedOut' => ({required Object code}) => 'rotctldにローテーターからの応答がありませんでした（Hamlibエラー${code}）。ローテーターと、rotctldを実行しているパソコンとの接続を確認してください。',
			'settings.station.rotctldUnreadable' => 'このポートで何かが応答していますが、rotctldの応答ではありません。ホストとポートを確認してください。',
			'settings.station.rotctldTroubleshooting' => 'これはローテーターに直接つながるのではなく、**ご自身で起動しておくrotctldデーモン**に接続します。コントローラーとのやり取りはHamlibのバックエンドが行い、ほとんどのコントローラーに対応しています。\n\n- **デーモンをあらかじめ起動しておく必要があります**。たとえばGS-232Aなら`rotctld -m 601 -r /dev/ttyUSB0`です。お使いのコントローラーの機種番号は`rotctl -l`で調べられます。\n- **別のパソコンから接続する場合**は、rotctldを実行しているパソコンのファイアウォールでポート4533を許可してください。rotctldは、`-T`を付けて起動しない限りすべてのアドレスで待ち受けます。\n- **ポート**は、デーモンを`-t`付きで起動していなければ4533です。\n- **PstRotator**も応答します。トラッカーに**Gpredict**を選択し、Trackingをオンにしてください。\n- 回転できるのはrotctldが設定している範囲までで、その範囲はrotctld自身が報告します。範囲は起動時に`-C min_az=…,max_az=…`で指定します。ここのオフセットは、0度が真北でないコントローラーのためのものです。',
			'settings.station.connectionRouted' => ({required Object port, required Object antenna}) => '${port}: ${antenna}',
			'settings.station.connectionDevices' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${count}台のデバイス', ), 
			'settings.station.gpsFix' => ({required Object grid, required Object satellites}) => '${grid} · ${satellites}',
			'settings.station.gpsSearching' => '衛星を検索中',
			'settings.station.gpsSearchingWith' => ({required Object satellites}) => '検索中 · ${satellites}',
			'settings.station.gpsSatellites' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '衛星${count}個', ), 
			'settings.station.everywareUser' => 'ユーザー',
			'settings.station.everywareUserDescription' => 'サーバーがログインを求める場合のみ入力します。それ以外は空欄のままにしてください。',
			'settings.station.everywarePassword' => 'パスワード',
			'settings.station.everywareNeedsLogin' => 'このサーバーにはユーザーとパスワードが必要です。',
			'settings.station.everywareLoginRefused' => 'サーバーがこのユーザーとパスワードを拒否しました。',
			'settings.station.everywareServerOffline' => '先にEverywareサーバーに接続してください。',
			'settings.station.everywareRotorUnreachable' => 'サーバーがこのローテーターのコントローラーと通信できません。',
			'settings.station.everywareDeviceGone' => 'このデバイスはサーバーからなくなっています。',
			'settings.station.everywareNoDirectionOpen' => 'すべての方向が別の切替器によってロックアウトされています。',
			'settings.station.everywarePositionLocked' => ({required Object position}) => '${position}は別の切替器によってロックアウトされています。',
			'settings.station.everywareDevicesHeader' => 'デバイス',
			'settings.station.everywareDevicesDescription' => 'オンにしたデバイスは、それぞれ独立した機器としてこのリストとすべてのパネルに表示されます。オフにすると削除されます。',
			'settings.station.everywareDevicesDisconnected' => '接続すると、このサーバーのローテーターと切替器が表示されます。',
			'settings.station.everywareDevicesLastSeen' => '未接続: 前回の接続時にサーバーにあったデバイスです。',
			'settings.station.everywareKindRotor' => 'ローテーター',
			'settings.station.everywareKindSwitch' => '切替器',
			'settings.station.everywareKindMap' => '方向切替器',
			'settings.station.everywareKindBand' => 'バンド切替器',
			'settings.station.everywareKindBank' => 'オン/オフスイッチバンク（まだ対応していません）',
			'settings.station.everywareKindStack' => 'スタック、未対応',
			'settings.station.everywareFollowHeader' => '自動切り替え',
			'settings.station.everywareFollowRadio' => '追従先',
			'settings.station.everywareFollowRadioA' => '無線機A',
			'settings.station.everywareFollowRadioB' => '無線機B（SO2R）',
			'settings.station.everywareFollowBand' => '無線機のバンドに追従',
			'settings.station.everywareFollowBandDescription' => 'メインの無線機の周波数が変わるたびに、その周波数に対応するポジションを選択します。ステーションを共有している他の人にも切り替わりが見えます。',
			'settings.station.everywareFollowBearing' => '交信中の局の方向に向ける',
			'settings.station.everywareFollowBearingDescription' => 'コールフィールドの局が変わるたびに、その局に最も近い方向を選択します。ステーションを共有している他の人にも切り替わりが見えます。',
			'settings.station.everywareTroubleshooting' => 'ここでは**GH Everywareサーバー**に接続します。ステーションのGreen Heron製ローテーターや切替器をネットワーク経由で共有するプログラムです。\n\n- **ポート**は、サーバーを別のポートに設定していなければ17220です。ステーションのネットワークの外から接続する場合は、ルーターでそのポートをサーバーのパソコンに転送する必要があります。\n- **ユーザー名とパスワード**は、サーバーでユーザー認証がオンになっている場合だけ必要です。それ以外は両方とも空欄のままにしてください。\n- **サーバーが受け付けるクライアントの数には上限があり**、変更していなければ4台です。満杯のときは、他のクライアントを閉じてから接続し直してください。\n- 接続したら、**デバイス**で使いたいローテーターと切替器にチェックを入れてください。それぞれが独立した機器として、このリストとすべてのパネルに表示されます。\n- **他のオペレーターがステーションを共有していることがあります。** ここでローテーターを回したりアンテナを切り替えたりすると、全員の分が動きます。',
			'settings.station.pstRotatorTroubleshooting' => 'PstRotatorは、そのための設定が済んでいるときだけ応答し、それ以外はまったく何も返しません:\n\n- PstRotatorのSetupメニューで**UDP Controlをオンにしてください**。\n- **ポートを合わせてください**: Communication → UDP Control Port、変更していなければ12000です。PstRotatorは1つ上のポート（12001）で応答するため、このデバイスでそのポートが空いている必要があります。\n- **PstRotatorをコントローラーに接続してください。** 接続されるまで、UDPでは何も応答しません。\n- PstRotatorを実行しているパソコンと、応答を待ち受けるこのデバイスの両方で、**ファイアウォールの通過を許可してください**。\n- **Mac、iPhone、iPadでは**、Ham2K Power Loggerにローカルネットワークへのアクセスが必要です（設定 → プライバシーとセキュリティ → ローカルネットワーク）。',
			'settings.station.rotatorCurrentStateHeader' => ({required Object position}) => '現在の状態: ${position}',
			'settings.station.rotatorDisconnected' => '切断',
			'settings.station.rotatorAzimuthReading' => ({required Object degrees}) => '方位角${degrees}°',
			'settings.station.rotatorAzimuthReadingShort' => ({required Object degrees}) => 'AZ ${degrees}°',
			'settings.station.rotatorElevationReading' => ({required Object degrees}) => '仰角${degrees}°',
			'settings.station.rotatorElevationReadingShort' => ({required Object degrees}) => 'EL ${degrees}°',
			'settings.station.rotatorNoReading' => 'コントローラーからの位置の報告を待っています…',
			'settings.station.rotatorNotResponding' => '応答なし',
			'settings.station.rotatorHeldAtLimit' => ({required Object heading}) => '${heading}に向けて、このローテーターの可動範囲いっぱいまで回転中',
			'settings.station.rotatorTargetAzimuth' => '回転先の方位角',
			'settings.station.rotatorTargetAzimuthShort' => '回転先AZ',
			'settings.station.rotatorTargetElevation' => '回転先の仰角',
			'settings.station.rotatorTargetElevationShort' => '回転先EL',
			'settings.station.rotatorAzimuthInvalid' => '0〜360で入力してください',
			'settings.station.rotatorElevationInvalid' => '0〜180で入力してください',
			'settings.station.rotatorTurn' => '回転',
			'settings.station.rotatorStop' => '停止',
			'settings.station.amplifierDisconnected' => '切断',
			'settings.station.amplifierOperate' => 'オペレート',
			'settings.station.amplifierStandby' => 'スタンバイ',
			'settings.station.amplifierAntenna' => ({required Object port}) => 'ANT ${port}',
			'settings.station.amplifierLevelLow' => '低',
			'settings.station.amplifierLevelMid' => '中',
			'settings.station.amplifierLevelHigh' => '高',
			'settings.station.amplifierOnAir' => ({required Object watts, required Object swr}) => '${watts} W、SWR ${swr}',
			'settings.station.amplifierTemperature' => ({required Object degrees}) => '${degrees}°',
			'settings.station.amplifierNoBand' => 'バンドなし',
			'settings.station.amplifierAlarmLine' => ({required Object alarm}) => 'アラーム: ${alarm}',
			'settings.station.amplifierModelLine' => ({required Object model, required Object reading}) => '${model}: ${reading}',
			'settings.station.amplifierOff' => '電源オフ、または応答なし',
			'settings.station.amplifierWaiting' => 'リニアアンプからの報告を待っています…',
			'settings.station.amplifierHeldOn' => 'このパソコンが電源オンの状態を保持しています。その間は本体の電源スイッチでは切れません。「電源オフ」を使ってください。',
			'settings.station.amplifierKeyOperate' => 'オペレート',
			'settings.station.amplifierKeyStandby' => 'スタンバイ',
			'settings.station.amplifierKeyTune' => 'チューン',
			'settings.station.amplifierKeyAntenna' => 'アンテナ',
			'settings.station.amplifierKeyInput' => '入力',
			'settings.station.amplifierKeyLevel' => '出力レベル',
			'settings.station.amplifierKeyBandDown' => 'バンドダウン',
			'settings.station.amplifierKeyBandUp' => 'バンドアップ',
			'settings.station.amplifierPowerOn' => '電源オン',
			'settings.station.amplifierPowerOff' => '電源オフ',
			'settings.station.amplifierPowerUnsupported' => 'この接続ではリニアアンプの電源を入れられません。電源を入れるには、パソコンでリニアアンプ自身のポートのDTR線を使う必要があります。',
			'settings.station.amplifierPowerFailed' => 'ポートのDTR線を切り替えられませんでした。',
			'settings.station.amplifierPowerDisconnected' => '未接続のため、リニアアンプには何も送信されませんでした。',
			'settings.station.amplifierWarnings.amplifierAlarm' => 'リニアアンプのアラーム',
			'settings.station.amplifierWarnings.noAntenna' => 'アンテナが選択されていません',
			'settings.station.amplifierWarnings.antennaSwr' => 'アンテナのSWRが高い',
			'settings.station.amplifierWarnings.noBand' => '有効なバンドなし',
			'settings.station.amplifierWarnings.powerLimit' => '出力の上限を超過',
			'settings.station.amplifierWarnings.overheating' => '過熱',
			'settings.station.amplifierWarnings.tunerUnavailable' => 'アンテナチューナーを使用できません',
			'settings.station.amplifierWarnings.tuningWithoutPower' => '出力なしでチューニング中',
			'settings.station.amplifierWarnings.tunerBypassed' => 'アンテナチューナーをバイパス中',
			'settings.station.amplifierWarnings.heldByRemote' => 'リモートで電源オンを保持中',
			'settings.station.amplifierWarnings.combinerOverheating' => 'コンバイナーの過熱',
			'settings.station.amplifierWarnings.combinerFault' => 'コンバイナーの異常',
			'settings.station.amplifierWarnings.generic' => '警告',
			'settings.station.amplifierAlarms.swr' => 'SWRが上限を超過',
			'settings.station.amplifierAlarms.protection' => '保護回路が作動',
			'settings.station.amplifierAlarms.overdrive' => '入力オーバードライブ',
			'settings.station.amplifierAlarms.overheating' => '過熱',
			'settings.station.amplifierAlarms.combinerFault' => 'コンバイナーの異常',
			'settings.station.amplifierAlarms.generic' => '保護が作動',
			'settings.station.configUnreadable' => 'この無線機の保存済み設定を読み取れませんでした。設定を開いて再入力するか、削除して追加し直してください。',
			'settings.station.serialUnavailableHere' => 'iPhoneやiPadではシリアルポートを利用できません。この無線機にはBluetoothまたはネットワークで接続してください。',
			'settings.station.transportUnavailableHere' => 'この無線機の接続方法は、このデバイスでは利用できません。',
			'settings.station.autoConnectHeld' => '前回この無線機に接続したときにこのアプリが応答しなくなったため、今回は自動では接続しませんでした。もう一度試すには「接続」を押してください。',
			'settings.offlineData.title' => 'オフラインデータ',
			'settings.offlineData.noFiles' => 'データファイルなし',
			'settings.offlineData.noFilesDescription' => 'アクティビティや検索の拡張機能を有効にすると、ここでオフラインデータをダウンロードできます。',
			'settings.offlineData.refresh' => '更新',
			'settings.offlineData.refreshing' => '更新中…',
			'settings.offlineData.updateAll' => 'すべて更新',
			'settings.offlineData.updatingAll' => 'すべてのデータファイルを更新中…',
			'settings.offlineData.neverDownloaded' => '未ダウンロード',
			'settings.offlineData.updatedJustNow' => 'たった今更新',
			'settings.offlineData.updatedDaysAgo' => ({required Object days}) => '${days}日前に更新',
			'settings.offlineData.updatedDaysHoursAgo' => ({required Object days, required Object hours}) => '${days}日${hours}時間前に更新',
			'settings.offlineData.updatedHoursAgo' => ({required Object hours}) => '${hours}時間前に更新',
			'settings.offlineData.updatedHoursMinutesAgo' => ({required Object hours, required Object minutes}) => '${hours}時間${minutes}分前に更新',
			'settings.offlineData.updatedMinutesAgo' => ({required Object minutes}) => '${minutes}分前に更新',
			'settings.offlineData.lastDownloadRefused' => ({required Object existing, required Object imported}) => '前回のダウンロードは${existing}件中${imported}件のレコードしかなかったため、使用しませんでした。受け入れるには更新してください。',
			'settings.offlineData.extensionsSection' => '拡張機能',
			'settings.profiles.notSet' => '未設定',
			'settings.profiles.personalInfo' => '個人情報',
			'settings.profiles.personalInfoNote' => '提出に関係する場合、生成されるログに含まれることがあります',
			'settings.profiles.name' => '名前',
			'settings.profiles.email' => 'メールアドレス',
			'settings.profiles.club' => 'クラブ',
			'settings.profiles.arrlSection' => 'ARRLセクション',
			'settings.profiles.racSection' => 'RACセクション',
			'settings.profiles.section' => 'セクション',
			'settings.search.clear' => 'クリア',
			'settings.search.hint' => '設定を検索',
			'settings.developer.developerModeDescription' => '開発者向けの警告、デバッグログ、ツールを有効にします。',
			'settings.developer.experiments' => '実験',
			'settings.developer.showIdleMetrics' => 'アイドル指標を表示',
			'settings.developer.showIdleMetricsDescription' => '拡張機能エンジンが直近1秒間にどれだけアイドルだったかをステータスバーに表示します。タップすると10秒と60秒の平均が表示されます。',
			'settings.developer.idleMetricsReadout' => ({required Object percent}) => 'アイドル${percent}%',
			'settings.developer.idleMetricsAverages' => 'アイドル平均:',
			'settings.developer.idleMetricsWindow' => ({required Object seconds, required Object percent}) => '${seconds}秒 ${percent}%',
			'settings.developer.experimentsEnabled' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${count}件有効', ), 
			'settings.developer.patchTrack' => 'コードプッシュのトラック',
			'settings.developer.patchTrackDescription' => 'このデバイスがどのOTAコードプッシュのリングに従うかを選びます。冒険的なリングほど修正が早く届きますが、テストは少なくなります。コードプッシュは次回の再起動時に適用されます。',
			'settings.developer.trackStable' => '安定版',
			'settings.developer.trackUnstable' => '不安定版',
			'settings.developer.trackBleeding' => 'ブリーディングエッジ',
			'settings.developer.checkingTrack' => ({required Object track}) => '「${track}」のコードプッシュを確認中…',
			'settings.developer.patchDownloaded' => 'コードプッシュをダウンロードしました。適用するにはアプリを再起動してください。',
			'settings.developer.noNewPatch' => ({required Object track}) => '「${track}」に新しいコードプッシュはありません。',
			'settings.developer.noPatchInstalled' => 'コードプッシュはインストールされていません。リリースバイナリを実行中です。',
			'settings.developer.runningPatch' => ({required Object patch}) => 'コードプッシュ#${patch}を実行中です。',
			'settings.developer.deepLinks' => 'ディープリンク',
			'settings.developer.registerUrlSchemes' => 'URLスキームを登録',
			'settings.developer.registerUrlSchemesDescription' => 'com.ham2k://のリンクを、このアプリのこのコピーで開けるようにします',
			'settings.developer.registerUrlSchemesDone' => 'このコピーでcom.ham2k://のリンクが開くようになりました',
			'settings.developer.registerUrlSchemesFailed' => ({required Object error}) => '登録できませんでした: ${error}',
			'settings.developer.diagnostics' => '診断',
			'settings.developer.importExport' => 'インポート / エクスポート',
			'settings.developer.systemInformation' => 'システム情報',
			'settings.developer.appVersion' => 'アプリのバージョン',
			'settings.developer.dataFolder' => 'データフォルダー',
			'settings.developer.worktree' => 'ワークツリー',
			'settings.developer.launchedAt' => '起動日時',
			'settings.developer.loading' => '（読み込み中…）',
			'settings.developer.panelLoadFailed' => 'この設定パネルを読み込めませんでした。',
			'settings.developer.extDevServer' => '拡張機能開発サーバー',
			'settings.developer.extensionSettings' => '拡張機能の設定',
			'settings.developer.extDevServerDescription' => 'ネットワーク上の開発サーバーから拡張機能を読み込み、保存するたびに再読み込みします。',
			'settings.developer.extDevServerAddress' => 'サーバーアドレス',
			'settings.developer.extDevServerHint' => '192.168.1.20:8787',
			'settings.developer.extDevServerConnect' => '接続',
			'settings.developer.extDevServerDisconnect' => '切断',
			'settings.developer.extDevServerConnecting' => '接続中…',
			'settings.developer.extDevServerConnected' => ({required num count, required Object keys}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${count}件の拡張機能を提供中: ${keys}', ), 
			'settings.developer.extDevServerDisconnected' => '未接続',
			'settings.developer.extDevServerLastReload' => ({required Object key, required Object time}) => '最後の再読み込み: ${key}（${time}）',
			'settings.developer.extDevServerBuildErrors' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${count}件の拡張機能がビルドに失敗しています', ), 
			'settings.developer.extDevServerRefused' => ({required Object reasons}) => 'サーバーから読み込みませんでした: ${reasons}',
			'settings.developer.extDevLink' => 'このパソコンの開発ツール',
			'settings.developer.extDevLinkListening' => ({required Object port}) => '拡張機能のフォルダーでh2kext-devを実行すると、その拡張機能の読み込みがここに要求されます（ポート${port}）。',
			'settings.developer.extDevLinkStarting' => '開発ツールの待ち受けを準備中…',
			'settings.developer.extDevLinkUnavailable' => ({required Object ports}) => '開発ツールからこのアプリに接続できません: ポート${ports}がすべて使用中です。',
			'settings.developer.extDevLinkPortTaken' => ({required Object port}) => '開発ツールからこのアプリに接続できません: ポート${port}が使用中です。',
			'settings.developer.extDevLinkFailed' => ({required Object error}) => '開発ツールからこのアプリに接続できません: ${error}',
			'settings.developer.extDevLinkConnection' => ({required Object tool, required Object keys}) => '${tool}: ${keys}',
			'settings.developer.extDevLinkTitle' => ({required Object tool}) => '${tool}から拡張機能を実行しますか？',
			'settings.developer.extDevLinkBody' => ({required Object tool, required Object dir, required Object keys}) => '${tool}が、${dir}から${keys}を読み込み、保存するたびに再読み込みすることを求めています。',
			'settings.developer.extDevLinkWarning' => 'アプリを終了するまで実行され、インストール済みの拡張機能にできることはすべて実行できます。自分で起動した場合にのみ許可してください。',
			'settings.developer.extDevLinkAllow' => '許可',
			'settings.developer.extDevLinkDeny' => '許可しない',
			'settings.developer.catalog' => '拡張機能カタログ',
			'settings.developer.catalogSearchTracks' => 'カタログ検索のトラック',
			'settings.developer.catalogSearchStable' => '安定版のみ',
			'settings.developer.catalogSearchUnstable' => '不安定版以上',
			'settings.developer.catalogSearchBleeding' => 'ブリーディングエッジ以上',
			'settings.about.notices' => 'お知らせとメッセージ',
			'settings.about.noticesDescription' => 'アナウンスとステータスメッセージ',
			'settings.about.releaseNotes' => 'リリースノート',
			'settings.about.copiedVersion' => 'バージョン情報をクリップボードにコピーしました',
			'settings.about.credits' => 'クレジット',
			'settings.about.creditsDescription' => 'このアプリを作っている人たち',
			'settings.credits.title' => 'クレジット',
			'settings.credits.createdBy' => ({required Object callsign}) => '作成者: ${callsign}',
			'settings.credits.openSource' => ({required Object app}) => '${app}はオープンソースです',
			'settings.credits.checkOutCode' => 'GitHubでコードを確認して貢献してください！',
			'settings.credits.teamPoLo' => 'チームPoLo',
			'settings.credits.creator' => '作成者＆開発リーダー',
			'settings.credits.developer' => '開発者',
			'settings.credits.leadSupport' => 'リードサポート & ドキュメント',
			'settings.credits.moreContributors' => 'その他の貢献者',
			'settings.credits.codeContributor' => ({required Object contributions}) => 'コード貢献者: ${contributions}',
			'settings.credits.documentation' => 'ドキュメント',
			'settings.panels.settings' => 'アプリの設定',
			'settings.panels.settingsDescription' => 'アプリを自分好みに設定',
			'settings.panels.commonSettings' => '共通の設定',
			'settings.panels.syncDescription' => 'ログをバックアップし、デバイス間で同期',
			'settings.panels.accountsDescription' => 'サービスの認証情報、オフラインデータなど',
			'settings.panels.extensions' => '拡張機能とアプリ機能',
			'settings.panels.extensionsDescription' => 'アクティビティ、コンテスト、ダッシュボードパネルなどの機能',
			'settings.panels.profilesDescription' => 'オペレーターのコールサインとステーションプロファイル',
			'settings.panels.stationProfiles' => 'ステーションプロファイル',
			'settings.panels.developerSettings' => '開発者設定',
			'settings.panels.developerSettingsDescription' => 'デバッグと開発用ツール',
			'settings.panels.about' => 'アプリについて',
			'settings.panels.aboutDescription' => 'バージョン、クレジット、法的情報',
			'settings.panels.unavailableTitle' => '一部の設定を利用できません',
			'settings.panels.unavailableText' => '拡張機能ランタイムの起動に失敗したため、拡張機能が提供する設定は表示されません。',
			'settings.panels.station' => 'ステーション設定',
			'settings.panels.stationDescription' => 'CAT制御とその他のオプション',
			'settings.panels.peers' => '他のデバイス',
			'settings.panels.peersDescription' => '近くの他のデバイスに接続',
			'settings.showMoreSettings' => 'さらに多くの設定を表示',
			'settings.gridPrecision' => 'グリッドの精度',
			'settings.gridPrecisionOpts.six' => '6桁（FN31pr）',
			'settings.gridPrecisionOpts.eight' => '8桁（FN31pr55）',
			'settings.gridPrecisionDescription.six' => '6桁',
			'settings.gridPrecisionDescription.eight' => '8桁',
			'settings.systemLists.currentRadio' => '現在の無線機',
			'settings.systemLists.radioForPosition' => ({required Object position}) => 'ポジション${position}の無線機',
			'settings.systemLists.currentRadioPhrase' => '設定されているメインの無線機',
			'settings.systemLists.radioForPositionPhrase' => ({required Object position}) => 'ポジション${position}に選択されている無線機',
			'commands.enableSyncFirst' => '先に設定で同期を有効にしてください。',
			'commands.fullResyncStarted' => '完全な再同期を開始しました。ローカルデータは先にバックアップ済みです。',
			'commands.noDataFilesMatched' => ({required Object target}) => '「${target}」に一致するデータファイルはありません。',
			'commands.reloadFailed' => ({required Object error}) => '再読み込みに失敗しました: ${error}',
			'commands.reloadingAll' => 'すべてのデータファイルを再読み込み中…',
			'commands.reloadingTarget' => ({required Object target}) => '${target}のデータファイルを再読み込み中…',
			'commands.updatingAllDataFiles' => 'すべてのデータファイルの更新を確認中…',
			'commands.updatingDataFiles' => ({required Object names}) => '${names}の更新を確認中…',
			'commands.updateDataFilesFailed' => ({required Object error}) => '更新に失敗しました: ${error}',
			'commands.appUpdatesNotChecked' => 'このビルドはアップデートを確認しません',
			'commands.appUpToDate' => 'アプリは最新です',
			'commands.appUpdateCheckFailed' => 'アプリのアップデートを確認できませんでした',
			'commands.appUpdateNotOpened' => 'アップデートが利用可能ですが、ストアのページを開けませんでした',
			'commands.noCatalogExtensions' => 'カタログからインストールした拡張機能はありません',
			'commands.extensionCheckFailed' => '拡張機能カタログに接続できませんでした',
			'commands.extensionCheckUnderWay' => '拡張機能カタログをすでに確認中です。少ししてからもう一度お試しください',
			'commands.extensionsUpToDate' => '拡張機能は最新です',
			'commands.extensionsReplaced' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'インストール済みの拡張機能${count}件が置き換えられました。それぞれのお知らせをご覧ください', ), 
			'commands.extensionUpdatesFound' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '拡張機能のアップデートが${count}件見つかりました', ), 
			'commands.unknownExperiment' => ({required Object token}) => '不明な実験「${token}」',
			'commands.experimentEnabled' => ({required Object name}) => '${name}を有効にしました',
			'commands.experimentDisabled' => ({required Object name}) => '${name}を無効にしました',
			'commands.sentryTestSent' => 'テスト用のエラー報告をSentryに送信しました',
			'commands.idleMetricsEnabled' => 'ステータスバーのアイドル指標を有効にしました',
			'commands.idleMetricsDisabled' => 'アイドル指標を無効にしました',
			'commands.sentryTestLocalOnly' => 'このビルドではSentryが無効です。テストエラーはローカルにのみ記録されました',
			'commands.noOperationOpen' => 'このコマンドを使うには、オペレーションを開いている必要があります',
			'commands.notInChasing' => 'チェイスはどのオペレーションにも属さずにログするため、そのコマンドで変更できるものはありません',
			'commands.operatorNotInChasing' => 'チェイスはどのオペレーションにも属さずにログします：オペレーターはチェイス用ステーションで設定してください',
			'commands.unknownSegmentKind' => ({required Object kind}) => '「${kind}」をマークする方法が分かりません',
			'commands.goUnavailable' => ({required Object place}) => '${place}はこのアプリで有効になっていません',
			'commands.goUnknown' => ({required Object to}) => '「${to}」への移動方法が分かりません',
			'commands.goBlocked' => '先に開いているダイアログを閉じてください',
			'commands.operationAlreadyStarted' => 'このオペレーションにはすでに開始マーカーがあります',
			'commands.couldNotOpenLocation' => '休憩を追加しましたが、場所の画面を開けませんでした',
			'commands.noTestOperations' => '完全削除するテストオペレーションはありません',
			'commands.purgeTestsUnavailable' => 'PURGETESTSには確認ダイアログの表示が必要ですが、ここでは利用できません',
			'commands.syncAllUnavailable' => 'SYNCALLには確認ダイアログの表示が必要ですが、ここでは利用できません',
			'commands.testOperationsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${count}件のテストオペレーションを完全削除しました', ), 
			'commands.purgeTestsSomeFailed' => ({required Object total, required Object purged}) => '${total}件中${purged}件のテストオペレーションを完全削除しました。残りは失敗しました。もう一度PURGETESTSをお試しください',
			'commands.testContactsPurged' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'オペレーションに属さないテストコンタクト${count}件を完全削除しました', ), 
			'commands.purgeTestsContactsFailed' => 'テストオペレーションは完全削除しましたが、オペレーションに属さないテストコンタクトの完全削除に失敗しました。もう一度PURGETESTSをお試しください',
			'commands.purgeTestsNothingToDo' => '完全削除したものはありません',
			'commands.receivedPurgesSomeFailed' => ({required Object total, required Object removed}) => '${total}件中${removed}件のテストオペレーションを削除しました。残りは失敗しました。もう一度「確認」をお試しください',
			'commands.receivedPurgesFailed' => 'それらのテストオペレーションを削除できませんでした。もう一度「確認」をお試しください',
			'commands.receivedPurgesPending' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${count}件のテストオペレーションが別のデバイスで削除されました', ), 
			'commands.receivedPurgesReview' => '確認',
			'commands.settingOn' => 'オン',
			_ => null,
		} ?? switch (path) {
			'commands.settingOff' => 'オフ',
			'commands.settingEmpty' => '（空）',
			'commands.settingSecretSet' => '（設定済み）',
			'commands.settingSecretUnset' => '（未設定）',
			'commands.settingSelectedCount' => ({required Object count}) => '${count}件選択中',
			'commands.settingExpectsOnOff' => 'onまたはoff',
			'commands.settingExpectsOneOf' => ({required Object choices}) => '次のいずれか: ${choices}',
			'commands.settingExpectsNumber' => '数値',
			'commands.settingVanished' => ({required Object label}) => '「${label}」は利用できなくなりました',
			'commands.noCwKeyer' => 'CWをキーイングできる無線機が接続されていません',
			'commands.noKeyer' => 'CWのキーイングやボイスメモリーの再生ができる無線機が接続されていません',
			'commands.keyerNeedsOperation' => 'CWキーヤーを使うにはオペレーションを開いてください',
			'commands.esmExperimentOff' => '「Enterでメッセージ送信」はオフです。EXP ESMでオンにしてください',
			'commands.cwSending' => ({required Object text}) => 'CW送信中: ${text}',
			'commands.cwMessageError' => ({required Object n, required Object error}) => 'CWメッセージF${n}: ${error}',
			'commands.cwMessageNotRendered' => ({required Object n}) => 'CWメッセージF${n}は送信されませんでした: 拡張機能の準備ができていません',
			'commands.voiceMessageError' => ({required Object n, required Object error}) => '電話メッセージM${n}: ${error}',
			'commands.voiceMessageNotRendered' => '拡張機能の準備ができていません',
			'commands.so2rRadioCannotKey' => ({required Object radio}) => '送信されませんでした: 無線機${radio}はそれをキーイングできません',
			'commands.opStyleUnknown' => ({required Object opStyle}) => '運用スタイルではありません: ${opStyle}',
			'commands.opStyleTrackingOff' => 'Run/S&Pの追跡はオフです。設定 › ロギングでオンにしてください',
			'commands.opStyleNeedsOperation' => 'RunまたはS&Pを設定するには、オペレーションを開いてください',
			'commands.so2rNoRadioB' => '送信されませんでした: このセットからキーイングするには、ステーション設定で無線機Bを選択してください',
			'commands.swapExperimentOff' => 'SO2Rはオフです。EXP SO2Rでオンにしてください',
			'commands.swapNeedsOperation' => '無線機を入れ替えるには、オペレーションを開いてください',
			'commands.swapNoRadioB' => '入れ替えませんでした: ステーション設定で無線機Bを選択してください',
			'commands.swapEditing' => '入れ替えませんでした: 先にコンタクトの編集を終えてください',
			'commands.swapOnAir' => ({required Object radio}) => '入れ替えませんでした: 無線機${radio}が送信中です',
			'commands.swapKeyerBusy' => ({required Object radio}) => '入れ替えませんでした: 無線機${radio}に送信中または送信待ちのメッセージがあります',
			'commands.swapLocked' => '入れ替えませんでした: このオペレーションは現在変更できません',
			'commands.swapDone' => '無線機AとBを入れ替えました',
			'commands.swapNotConnected' => ({required Object radio}) => '入れ替えましたが、無線機${radio}は未接続のため切り替わりませんでした',
			'commands.swapNoneConnected' => '入れ替えましたが、どちらの無線機も未接続のため、どちらも切り替わりませんでした',
			'commands.swapSplitDone' => 'AとBを入れ替えました',
			'commands.swapSplitOnAir' => '入れ替えませんでした: 無線機が送信中です',
			'commands.swapNothing' => '入れ替えるものがありません: スプリットはオフです',
			'commands.settingNotStored' => ({required Object label}) => '「${label}」はその値を受け付けませんでした',
			'commandDialog.hint' => 'コールサインを検索、またはコマンドを入力',
			'commandDialog.noResults' => ({required Object text}) => '「${text}」に一致するものはありません',
			'commandDialog.sectionCommands' => 'コマンド',
			'commandDialog.sectionGoTo' => '移動',
			'commandDialog.sectionOperations' => 'オペレーション',
			'commandDialog.goHome' => 'ホーム',
			'commandDialog.goSettings' => '設定',
			'commandDialog.goNewOperation' => '新しいオペレーション',
			'commandDialog.sectionSuggestions' => '試してみる',
			'commandDialog.lookingUp' => 'コールサインを検索中…',
			'commandDialog.blockedByPane' => 'パネルやダイアログが開いている間はコマンドを使用できません',
			'sets.newFolder' => '新しいフォルダー',
			'sets.deleteFolder' => 'フォルダーを削除',
			'sets.deleteFolderConfirm' => ({required Object name}) => 'フォルダー「${name}」を削除しますか？中身は1つ上の階層に移動します。',
			'sets.rename' => '名前を変更',
			'sets.duplicate' => '複製',
			'sets.duplicateName' => ({required Object name}) => '${name}のコピー',
			'sets.duplicateFailed' => ({required Object name, required Object error}) => '${name}を複製できませんでした: ${error}',
			'sets.moveTo' => '移動先…',
			'sets.moveTitle' => ({required Object name}) => '${name}の移動先',
			'sets.topLevel' => '最上位',
			'sets.export' => 'エクスポート…',
			'sets.import' => 'インポート…',
			'sets.delete' => '削除…',
			'sets.deleteSet' => 'セットを削除',
			'sets.deleteConfirm' => ({required Object name}) => '${name}を削除しますか？この操作は元に戻せません。',
			'sets.deleteFailed' => ({required Object name, required Object error}) => '${name}を削除できませんでした: ${error}',
			'sets.inUse' => '使用中',
			'sets.actions' => ({required Object name}) => '${name}の操作',
			'sets.empty' => '空のフォルダー',
			'sets.exported' => ({required Object location}) => '${location}に保存しました',
			'sets.exportedNamed' => ({required Object names}) => '${names}を保存しました',
			'sets.exportFailed' => ({required Object error}) => 'エクスポートできませんでした: ${error}',
			'sets.importPickerFailed' => ({required Object error}) => 'ファイルを開けませんでした: ${error}',
			'sets.importFailed' => ({required Object filename, required Object error}) => '${filename}をインポートできませんでした: ${error}',
			'sets.imported' => ({required Object name}) => '${name}をインポートしました',
			'sets.importUnreadable' => ({required Object filename, required Object problem}) => '${filename}はこのアプリで読み込めるセットではありません: ${problem}',
			'sets.problemUnreadable' => 'セットファイルではありません',
			'sets.problemWrongKind' => '別の種類のセットが入っています',
			'sets.problemNewerVersion' => 'より新しいバージョンのアプリで作成されています',
			'sets.problemMalformed' => '一部が破損しています',
			'sets.extensionsFolder' => '拡張機能',
			'sets.offeredLocked' => ({required Object name, required Object extension, required Object manage}) => '${name}は拡張機能「${extension}」が提供しています。\n変更するには、「${manage}」で複製して、そのコピーを使ってください。',
			'sets.importedWithProblems' => ({required num count, required Object name, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${name}をインポートしましたが、${n}件の問題があります', ), 
			'sets.problems' => '問題…',
			'sets.problemsTitle' => ({required Object name}) => '${name}の問題',
			'sets.problemCount' => ({required num count, required Object n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${n}件の問題', ), 
			'themes.label' => 'カラーテーマ',
			'themes.title' => 'テーマ',
			'themes.manage' => 'テーマを管理…',
			'themes.builtIn' => 'Ham2K',
			'themes.starterName' => 'マイテーマ',
			'themes.fileLabel' => 'Ham2Kテーマ',
			'themes.fileStem' => 'テーマ',
			'themes.missing' => 'このテーマはこのデバイスにありません',
			'themes.modeFixed.light' => 'このテーマは常にライトモードです',
			'themes.modeFixed.dark' => 'このテーマは常にダークモードです',
			'themes.replaceTitle' => 'テーマを置き換える',
			'themes.replaceText' => ({required Object name}) => '${name}はすでにあります。このファイルで置き換えますか？それとも両方残しますか？',
			'themes.replace' => '置き換える',
			'themes.keepBoth' => '両方残す',
			'themes.allLayouts' => 'すべてのレイアウトのカラーテーマ',
			'themes.overrideOption' => '上書き…',
			'themes.overrideEdit' => '上書きを編集…',
			'themes.overrideTitle' => ({required Object name}) => '${name}のテーマ上書き',
			'themes.overrideColors' => '色',
			'themes.overrideColorsHelp' => '上で選択したテーマとモードに重ねて、テーマファイルと同じ書き方で色を設定、調整します。',
			'themes.overrideUnreadable' => 'このテキストは上書きとして読み取れません。',
			'keyboardShortcuts.title' => 'キーボードショートカット',
			'keyboardShortcuts.description' => 'キー割り当てをカスタマイズ',
			'keyboardShortcuts.search' => 'コマンドとキーを検索',
			'keyboardShortcuts.sets.label' => 'ショートカットセット',
			'keyboardShortcuts.sets.title' => 'キーボードショートカットセット',
			'keyboardShortcuts.sets.manage' => 'ショートカットセットを管理…',
			'keyboardShortcuts.sets.appDefaults' => 'アプリのデフォルト',
			'keyboardShortcuts.sets.carriedName' => 'マイショートカット',
			'keyboardShortcuts.sets.appDefaultsLocked' => '「アプリのデフォルト」はアプリ標準のキー割り当てです。変更するには、「ショートカットセットを管理…」で「アプリのデフォルト」を複製して、そのコピーを使ってください。',
			'keyboardShortcuts.sets.fileLabel' => 'Ham2Kキーボードショートカット',
			'keyboardShortcuts.sets.fileStem' => 'キーボードショートカット',
			'keyboardShortcuts.resetAll' => 'すべてリセット',
			'keyboardShortcuts.resetAllTitle' => 'すべてのショートカットをリセットしますか？',
			'keyboardShortcuts.resetAllBody' => 'すべてのコマンドがデフォルトのキーに戻り、入力したコマンドに割り当てたキーは削除されます。',
			'keyboardShortcuts.resetAllKeepsMidi' => 'コマンドに割り当てたMIDIコントロールはそのまま残ります。',
			'keyboardShortcuts.reset' => 'リセット',
			'keyboardShortcuts.noKey' => 'キーなし',
			'keyboardShortcuts.changed' => '変更済み',
			'keyboardShortcuts.conflict' => ({required Object keys, required Object commands}) => '${keys}は${commands}にも割り当てられています',
			'keyboardShortcuts.groupApp' => 'アプリ',
			'keyboardShortcuts.groupKeying' => 'キーイング',
			'keyboardShortcuts.groupStation' => 'ステーション',
			'keyboardShortcuts.groupLogging' => 'ロギング',
			'keyboardShortcuts.groupCommands' => 'コマンド',
			'keyboardShortcuts.groupFixed' => '固定キー',
			'keyboardShortcuts.contextApp' => 'どこでも',
			'keyboardShortcuts.contextLogView' => 'オペレーション、チェイス、ログの各ビュー',
			'keyboardShortcuts.contextOperation' => 'オペレーションビューでCAT無線機をキーイングするとき',
			'keyboardShortcuts.contextLogging' => 'ロギングパネル内',
			'keyboardShortcuts.contextStation' => 'オペレーションビューとチェイスビュー',
			'keyboardShortcuts.addCommand' => 'コマンドを追加…',
			'keyboardShortcuts.unknownCommand' => ({required Object command}) => '不明なコマンド: ${command}',
			'keyboardShortcuts.command.commandDialog' => 'コマンドダイアログを開く',
			'keyboardShortcuts.command.toggleTheme' => 'ライトとダークを切り替える',
			'keyboardShortcuts.command.toggleLanguage' => '英語とスペイン語を切り替える',
			'keyboardShortcuts.command.fontScaleUp' => '文字を大きく',
			'keyboardShortcuts.command.fontScaleDown' => '文字を小さく',
			'keyboardShortcuts.command.fontScaleReset' => '標準の文字サイズ',
			'keyboardShortcuts.command.densityLooser' => 'ゆったりしたレイアウト',
			'keyboardShortcuts.command.densityDenser' => '詰めたレイアウト',
			'keyboardShortcuts.command.densityAuto' => 'レイアウト密度を自動に',
			'keyboardShortcuts.command.find' => 'ログ内を検索',
			'keyboardShortcuts.command.keyerMessage' => ({required Object n}) => 'メッセージ${n}を送信',
			'keyboardShortcuts.command.keyboardMode' => 'キーボードモードのオン/オフ',
			'keyboardShortcuts.command.stopKeying' => '送信を停止',
			'keyboardShortcuts.command.toggleStyle' => 'RunとS&Pを切り替える',
			'keyboardShortcuts.command.ptt' => 'PTT（プッシュトゥトーク）',
			'keyboardShortcuts.command.so2rStereo' => 'SO2R: 両方の無線機を聞く、またはフォーカス中の無線機だけを聞く',
			'keyboardShortcuts.command.wipe' => '入力中のコンタクトをクリア',
			'keyboardShortcuts.command.nextSuggestion' => '次のコール候補',
			'keyboardShortcuts.command.previousSuggestion' => '前のコール候補',
			'keyboardShortcuts.command.vfoFineUp' => 'VFOを細かいステップで1つ上げる',
			'keyboardShortcuts.command.vfoFineDown' => 'VFOを細かいステップで1つ下げる',
			'keyboardShortcuts.command.vfoCoarseUp' => 'VFOを粗いステップで1つ上げる',
			'keyboardShortcuts.command.vfoCoarseDown' => 'VFOを粗いステップで1つ下げる',
			'keyboardShortcuts.command.spotsNext' => '上の周波数にある次のスポット',
			'keyboardShortcuts.command.spotsPrevious' => '下の周波数にある次のスポット',
			'keyboardShortcuts.command.spotsNextMult' => '上の周波数にある次の新しいマルチ',
			'keyboardShortcuts.command.spotsPreviousMult' => '下の周波数にある次の新しいマルチ',
			'keyboardShortcuts.fixed.callsign' => 'コールサインの入力',
			'keyboardShortcuts.fixed.escape' => '送信を停止、1つ戻る、または閉じる',
			'keyboardShortcuts.fixed.enter' => 'コンタクトを記録',
			'keyboardShortcuts.fixed.space' => '次のフィールド',
			'keyboardShortcuts.fixed.tab' => '次または前のフィールド',
			'keyboardShortcuts.fixed.arrows' => 'フィールド、操作、ログの間を移動',
			'keyboardShortcuts.fixed.walk' => 'ログをページ送り、または先頭や末尾へ移動',
			'keyboardShortcuts.fixed.undo' => '消去や削除を元に戻す',
			'keyboardShortcuts.editor.addShortcut' => 'ショートカットを追加',
			'keyboardShortcuts.editor.listening' => 'ショートカットにするキーを押してください…',
			'keyboardShortcuts.editor.listeningHint' => 'Escで中止',
			'keyboardShortcuts.editor.addMidi' => 'MIDIコントロールを追加',
			'keyboardShortcuts.editor.listeningMidi' => 'MIDIコントローラーのボタンを押してください…',
			'keyboardShortcuts.editor.midiNoController' => 'MIDIコントローラーが接続されていません。ステーション設定で追加してください。',
			'keyboardShortcuts.editor.midiMappedInController' => ({required Object controller}) => 'そのコントロールは${controller}自体の設定で割り当てられており、ショートカットよりそちらが優先されます。',
			'keyboardShortcuts.editor.midiAlready' => 'そのコントロールはすでにここにあります。',
			'keyboardShortcuts.editor.midiMoves' => ({required Object command}) => '現在は${command}に割り当てられています。保存するとここに移動します。',
			'keyboardShortcuts.editor.midiCap' => ({required Object control}) => 'MIDI ${control}',
			'keyboardShortcuts.editor.add' => '追加',
			'keyboardShortcuts.editor.refusedFixed' => ({required Object keys}) => '${keys}はロギングフィールドまたはダイアログ用のキーのため、変更できません。',
			'keyboardShortcuts.editor.refusedCallsign' => ({required Object keys}) => '${keys}はコールサインの入力に使われます。Cmd、Ctrl、Altのいずれかと一緒に押してください。',
			'keyboardShortcuts.editor.reserved' => ({required Object keys}) => '${keys}は、アプリに届く前にシステムに取られる可能性があります。',
			'keyboardShortcuts.editor.callField' => ({required Object keys}) => '${keys}は、時間コマンドやバンドタグのためにコールフィールドでも入力されます。割り当てると、そこではショートカットが優先されます。',
			'keyboardShortcuts.editor.already' => ({required Object keys}) => '${keys}はすでにこのコマンドのキーの1つです。',
			'keyboardShortcuts.editor.takeIt' => ({required Object keys, required Object command}) => '${keys}を「${command}」から移す',
			'keyboardShortcuts.editor.resetDefault' => 'デフォルトに戻す',
			'keyboardShortcuts.editor.remove' => '削除',
			'keyboardShortcuts.editor.commandLabel' => 'コマンド',
			'keyboardShortcuts.editor.commandHint' => '有効なコマンド、または「;」で区切った複数のコマンドを入力',
			'keyboardShortcuts.editor.removeCommand' => 'コマンドを削除',
			'keyboardShortcuts.editor.commandUnknown' => ({required Object text}) => '「${text}」というコマンドはありません',
			'keyboardShortcuts.editor.noShortcuts' => 'まだキーがありません',
			'keyboardShortcuts.file.importTitle' => 'ショートカットをインポート',
			'keyboardShortcuts.file.writtenOn' => ({required Object platform}) => '${platform}で書き出されました。',
			'keyboardShortcuts.file.writtenOnUnknown' => 'このファイルには、どのキーボードで書き出されたかの記載がありません。',
			'keyboardShortcuts.file.translate' => 'これらのキーは、このキーボードではそれぞれどのキーにしますか？',
			'keyboardShortcuts.file.leaveOut' => 'それらのショートカットを除外',
			'keyboardShortcuts.file.unknown' => ({required Object commands}) => 'このバージョンにはないコマンドのため除外: ${commands}',
			'keyboardShortcuts.file.unreadableChords' => ({required Object chords}) => 'ショートカットではないため除外: ${chords}',
			'keyboardShortcuts.file.refusedChords' => ({required Object chords}) => 'アプリ自体が使うキーのため除外: ${chords}',
			'keyboardShortcuts.file.conflicts' => ({required Object keys}) => 'インポート後、複数のコマンドに割り当てられます: ${keys}',
			'keyboardShortcuts.file.importAction' => 'インポート',
			'keyboardShortcuts.modifier.cmd' => '⌘ Command',
			'keyboardShortcuts.modifier.ctrl' => 'Ctrl',
			'keyboardShortcuts.modifier.meta' => 'Windows / Super',
			'keyboardShortcuts.platform.macos' => 'macOS',
			'keyboardShortcuts.platform.ios' => 'iPadOS',
			'keyboardShortcuts.platform.windows' => 'Windows',
			'keyboardShortcuts.platform.linux' => 'Linux',
			'keyboardShortcuts.platform.android' => 'Android',
			'expiredBuild.title' => 'このビルドは期限切れです',
			'expiredBuild.body' => 'ham2k.comにアクセスして、新しいバージョンを入手してください。',
			'expiredBuild.visit' => 'ham2k.comを開く',
			'expiredBuild.dismiss' => 'このまま続行',
			'staleness.codePushFloorTitle' => '重要なアップデートが適用待ちです',
			'staleness.codePushFloorBody' => 'このバージョンには、まだ適用されていない修正があります。',
			'staleness.restartToApply' => '適用するにはアプリを再起動してください。',
			'staleness.quitAndReopen' => '適用するには、アプリを終了してもう一度開いてください。',
			'staleness.reopenToApply' => '適用するには、アプリを閉じてもう一度開いてください。',
			'staleness.ignoreForNow' => '今は無視',
			'spotting.noQsoYet' => 'スポットするQSOがまだ記録されていません。',
			'spotting.setFrequencyFirst' => '最初に周波数を設定してください。',
			'spotting.nothingToSpot' => 'スポットするものがありません。ここでスポッティングできる拡張機能がありません。',
			'spotting.noSuchSource' => ({required Object source, required Object sources}) => '「${source}」に一致するスポットソースがありません。インストール済み: ${sources}。',
			'spotting.sourceNotOffered' => ({required Object source, required Object sources}) => '「${source}」はここではスポッティングできません。利用可能: ${sources}。',
			'spotting.selfSpotTo' => ({required Object sources}) => '${sources}にセルフスポットしますか？',
			'spotting.selfSpotToWithComment' => ({required Object comment, required Object sources}) => '「${comment}」を付けて${sources}にセルフスポットしますか？',
			'spotting.selfSpottingTo' => ({required Object sources}) => '${sources}にセルフスポット中…',
			'spotting.selfSpottingToComment' => ({required Object sources, required Object comment}) => '${sources}にセルフスポット中: ${comment}',
			'spotting.spotLastTo' => ({required Object sources}) => '最後に記録したQSOを${sources}にスポットしますか？',
			'spotting.spotLastToWithComment' => ({required Object comment, required Object sources}) => '「${comment}」を付けて、最後に記録したQSOを${sources}にスポットしますか？',
			'spotting.spottingLastTo' => ({required Object sources}) => '最後のQSOを${sources}にスポット中…',
			'spotting.spottingLastToComment' => ({required Object sources, required Object comment}) => '最後のQSOを${sources}にスポット中: ${comment}',
			'spotting.spotCallTo' => ({required Object call, required Object sources}) => '${call}を${sources}にスポットしますか？',
			'spotting.spotCallToWithComment' => ({required Object comment, required Object call, required Object sources}) => '「${comment}」を付けて${call}を${sources}にスポットしますか？',
			'spotting.spottingCallTo' => ({required Object call, required Object sources}) => '${call}を${sources}にスポット中…',
			'spotting.spottingCallToComment' => ({required Object call, required Object sources, required Object comment}) => '${call}を${sources}にスポット中: ${comment}',
			'spotting.incompleteCall' => '入力途中のコールはスポットできません。先にコールサインを最後まで入力してください。',
			'spotting.notACall' => ({required Object call}) => '${call}はコールサインではないため、スポットできません。',
			'spotting.needsLiveTime' => 'スポットできるのは、現在時刻のときだけです。',
			'spotting.spotFailed' => ({required Object source, required Object message}) => '${source}でのスポットに失敗しました: ${message}',
			'spotting.unknownError' => '不明なエラー',
			'spotting.notSent' => 'スポットは送信されませんでした。',
			'spotting.allSkipped' => 'スポットは送信されませんでした: すべてのスポットソースがスキップしました。',
			'spotting.notRefreshedOffline' => '接続がないため、スポットは更新されませんでした',
			'spotting.noDestination' => 'スポットは送信されませんでした: 受け付ける投稿先がありません。スポッティング設定の「投稿先」を確認してください。',
			'spotting.noAutoDestination' => '自動再スポットを受け付ける投稿先がありません。スポッティング設定の「投稿先」を確認してください。',
			'dataFiles.downloading' => 'ダウンロード中…',
			'dataFiles.upToDate' => 'すでに最新です',
			'dataFiles.downloadFailedTitle' => ({required Object name}) => '${name}をダウンロードできませんでした',
			'dataFiles.downloadFailedWebHint' => 'ネットワークの問題か、このリンクのホストがブラウザーからの直接ダウンロードに対応していない可能性があります。デスクトップ版またはモバイル版のアプリか、別のホスティング先をお試しください。',
			'dataFiles.downloadTimedOut' => 'サーバーの応答に時間がかかりすぎました。後でもう一度お試しください。',
			'dataFiles.downloadServerError' => ({required Object host, required Object status}) => '${host}がエラーを返しました（HTTP ${status}）。後でもう一度お試しください。',
			'dataFiles.downloadNotAvailable' => ({required Object host, required Object status}) => '${host}はこのファイルを提供できませんでした（HTTP ${status}）。アドレスが今も正しいか確認してください。',
			'dataFiles.downloadRefused' => ({required Object host}) => '${host}は、この拡張機能がダウンロードを許可されているアドレスではありません。',
			'dataFiles.downloadNotADatabase' => ({required Object host}) => '${host}はファイル以外のものを返しました。多くの場合、Wi-Fiネットワークのログインページです。オンラインになってからもう一度お試しください。',
			'dataFiles.n1mmHistoryNoMatch' => ({required Object stem}) => 'N1MMには${stem}のコールヒストリーファイルがありません。',
			'dataFiles.n1mmHistoryUnavailable' => ({required Object stem}) => 'N1MMから${stem}のコールヒストリーをダウンロードできませんでした。後でもう一度お試しください。',
			'dataFiles.processingFailedTitle' => ({required Object name}) => '${name}を処理できませんでした',
			'dataFiles.importTooSmall' => ({required Object existing, required Object imported}) => 'ダウンロードしたデータには、このデバイスにある${existing}件のレコードのうち${imported}件しか含まれていなかったため、含まれていないレコードはそのまま残しました。設定 › オフラインデータで更新すると、そのまま受け入れます。',
			'dataFiles.importedRecords' => ({required num count, required Object label}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${label}のレコードを${count}件インポートしました。', ), 
			'dataFiles.importedData' => ({required Object label}) => '${label}のデータをインポートしました。',
			'dataFiles.cleanedUpTitle' => '拡張機能のデータを整理しました',
			'dataFiles.removedData' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'インストールされなくなった拡張機能のデータファイル${count}件分のデータを削除しました。', ), 
			'dataFiles.recordsProgress' => ({required Object end, required Object total}) => '${end} / ${total}レコード',
			'dataFiles.recordsSoFar' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${count}レコード', ), 
			'dataFiles.definitionUnavailable' => 'ファイルの提供元から定義を取得できませんでした。拡張機能が再起動中か、設定に誤りがある可能性があります。しばらくしてからもう一度お試しください。',
			'updates.updateAvailable' => 'アップデートが利用可能',
			'updates.newVersionAvailable' => ({required Object version}) => '新しいバージョン（${version}）が利用可能です。',
			'updates.getIt' => '入手',
			'updates.ok' => 'OK',
			'updates.updateReady' => 'アップデートの準備完了',
			'updates.restartToApply' => 'アップデートをダウンロードしました。適用するには再起動してください。',
			'updates.appliesNextLaunch' => 'アップデートをダウンロードしました。次回アプリを開いたときに適用されます。',
			'updates.restartNow' => '今すぐ再起動',
			'updates.reloadToUpdate' => 'このページの新しいバージョンが利用可能です。再読み込みして入手してください。',
			'updates.reloadNow' => '今すぐ再読み込み',
			'updates.checkForUpdates' => 'アップデートを確認',
			'updates.checkingForUpdates' => 'アップデートをチェック中…',
			'updates.upToDate' => '最新です',
			'updates.checkFailed' => 'アップデートを確認できませんでした',
			'updates.automaticChecks' => '自動的に確認',
			'updates.automaticChecksDescription' => '次回アプリを起動したときから、バックグラウンドで新しいバージョンを確認します',
			'extensionService.runtimeNotReady' => '拡張機能ランタイムの準備ができていません。',
			'extensionService.testFailed' => ({required Object error}) => 'テストに失敗しました: ${error}',
			'extensionService.connectedAs' => ({required Object identity}) => '${identity}として接続済み',
			'extensionService.invalidFieldConfiguration' => '無効なフィールド設定',
			'extensionService.invalidValue' => '無効な値',
			'extensionService.validationError' => ({required Object error}) => '検証エラー: ${error}',
			'extensionService.actionFailed' => ({required Object error}) => '操作に失敗しました: ${error}',
			'extensionService.commandFailed' => 'コマンドの実行に失敗しました',
			'extensionService.commandMayNotChangeSettings' => ({required Object name}) => '${name}は設定を変更できません: インストール時にその権限を求めていません',
			'extensionService.commandMayNotControlRadio' => ({required Object name}) => '${name}は無線機を制御できません: インストール時にその権限を求めていません',
			'extensionService.commandDeveloperOnly' => ({required Object name}) => '${name}はそのコマンドを実行できません: アプリ自体の開発者コマンドです',
			'extensionService.changedSetting' => ({required Object name, required Object setting, required Object value}) => '${name}が${setting}を${value}に設定しました',
			'extensionService.switchedLayout' => ({required Object name, required Object layout}) => '${name}が${layout}レイアウトに切り替えました',
			'extensionService.addedLayout' => ({required Object name, required Object layout}) => '${name}が${layout}レイアウトを追加しました',
			'extensionService.changedLayout' => ({required Object name, required Object layout}) => '${name}が${layout}レイアウトを変更しました',
			'extensionService.removedLayout' => ({required Object name, required Object layout}) => '${name}が${layout}レイアウトを削除しました',
			'extensionService.changedTheme' => ({required Object name}) => '${name}が配色を変更しました',
			'extensionService.restoredTheme' => ({required Object name}) => '${name}が配色を元に戻しました',
			'extensionService.settingChangeFailed' => ({required Object name}) => '${name}は設定を変更できませんでした',
			'extensionService.layoutChangeFailed' => ({required Object name}) => '${name}はレイアウトを変更できませんでした',
			'extensionService.themeChangeFailed' => ({required Object name}) => '${name}は配色を変更できませんでした',
			'extensionService.commandDescribeBy' => ({required Object describe, required Object extension}) => '${describe} · ${extension}',
			'extensionService.reportUnavailable' => '現在、報告を送信できません',
			'extensionService.stashUnavailable' => '現在、Ham2K File Stashに接続できません',
			'extensionService.activitySearchSourcesFailed' => ({required Object names}) => '${names}がアクティビティ検索に応答しなかったため、一部の結果が欠けている可能性があります。',
			'extensionService.activitySearchSomeSourcesFailed' => '一部のアクティビティ拡張機能が検索に応答しなかったため、一部の結果が欠けている可能性があります。',
			'extensionService.timersSuspendedBudget' => ({required Object name}) => '${name}のタイマー処理に時間がかかりすぎました。拡張機能が再起動するまでタイマーは停止されます。',
			'extensionService.timersSuspendedFailures' => ({required Object name}) => '${name}のタイマーが失敗し続けました。拡張機能が再起動するまでタイマーは停止されます。',
			'extensionService.timersSuspendedInterrupted' => ({required Object name}) => '${name}がタイマーの処理中に止まりました。拡張機能が再起動するまで、そのタイマーは停止されます。',
			'gpsFollower.noPermissionTitle' => 'リアルタイムのGPS位置情報は一時停止中です',
			'gpsFollower.noPermission' => 'このデバイスの位置を特定できません。オペレーションの場所を最新に保つには、位置情報へのアクセスを許可してください。',
			'operationLocationScreen.title' => 'オペレーション場所',
			'operationLocationScreen.selectedLocation' => '選択された場所',
			'operationLocationScreen.gridSquare' => 'メイデンヘッド・グリッドスクエアロケーター',
			'operationLocationScreen.gridInvalid' => 'FN31prのように、4、6、8、10文字で入力してください',
			'operationLocationScreen.suggestedLocations' => '提案された場所',
			'operationLocationScreen.deviceGps' => 'デバイスGPS',
			'operationLocationScreen.peerGps' => ({required Object device}) => '${device}のGPS',
			'operationLocationScreen.receiverGps' => ({required Object receiver}) => '${receiver}のGPS',
			'operationLocationScreen.liveGps' => 'リアルタイムのGPS位置情報',
			'operationLocationScreen.liveGpsNow' => ({required Object grid}) => '現在は${grid}、5分ごとに更新',
			'operationLocationScreen.locating' => '検索中…',
			'operationLocationScreen.gpsUnavailable' => '位置情報を利用できません',
			'operationLocationScreen.permissionDenied' => '位置情報の権限が拒否されました',
			'operationLocationScreen.permissionBlocked' => '位置情報の権限がブロックされています',
			'operationLocationScreen.moreDetails' => '詳細',
			'operationLocationScreen.stateOrProvince' => '州または都道府県（任意）',
			'operationLocationScreen.controlsUnavailableTitle' => 'アクティビティの操作を利用できません',
			'operationLocationScreen.controlsUnavailableReason' => 'これらの参照コードは引き続き使用できます。アクティビティに接続できなかっただけです。',
			'operationLocationScreen.controlsUnavailableRetry' => '再試行',
			'operationLocationScreen.county' => '郡（任意）',
			'versionLabel.version' => ({required Object version}) => 'バージョン ${version}',
			'versionLabel.patch' => ({required Object patch}) => 'パッチ ${patch}',
			'versionLabel.build' => ({required Object build}) => 'ビルド ${build}',
			'notices.emptyHistory' => 'まだお知らせがありません',
			'notices.webStorageInMemory' => 'このブラウザーは永続ストレージを提供できませんでした。ログはメモリー上にしかなく、このタブを閉じると失われます。最新のChrome、Firefox、Safari、またはEdgeを使用してください。',
			'notices.webStorageUnreliable' => 'このブラウザーは、複数のタブでは安全でない代替ストレージを使用しています。タブは1つだけ開き、同期をオンのままにしてください。',
			'notices.logFromNewerBuildTitle' => 'このログには新しいバージョンが必要です',
			'notices.logFromNewerBuild' => ({required Object storage, required Object understood, required Object location}) => 'ログはこのアプリの新しいバージョンで書き込まれているため（ストレージバージョン${storage}、このバージョンが扱えるのは${understood}）、開くことができず、新しいコンタクトも保存されません。新しいバージョンをもう一度インストールするか、このビルドを使うつもりだった場合は別のデータフォルダーを指定してください。ログの場所: ${location}',
			'notices.logFromNewerBuildNoLocation' => ({required Object storage, required Object understood}) => 'ログはこのアプリの新しいバージョンで書き込まれているため（ストレージバージョン${storage}、このバージョンが扱えるのは${understood}）、開くことができず、新しいコンタクトも保存されません。代わりに、その新しいバージョンでこのログを開いてください。',
			'notices.uncleanQuit' => '前回、保存が完了する前にこのアプリが終了したため、直近の変更が失われている可能性があります。',
			'notices.unfinishedImportTitle' => '完了していないインポートがあります',
			'notices.unfinishedImport' => ({required Object filename, required Object total}) => '${filename}のインポートが完了する前にこのアプリが終了したため、${total}件のコンタクトの一部が欠けている可能性があります。残りを追加するには、このファイルをもう一度インポートしてください。すでにログにあるコンタクトは照合されるため、二重に追加されることはありません。',
			'notices.quitDuringImportTitle' => 'インポートがまだ実行中です',
			'notices.quitDuringImport' => ({required Object filename, required Object total, required Object written}) => '${filename}をまだインポート中です（コンタクト${total}件中${written}件）。今終了すると、インポートはそこで止まります。',
			'notices.quitDuringImportKeep' => 'インポートを続ける',
			'notices.quitDuringImportQuit' => 'それでも終了',
			'notices.preferencesRestoredTitle' => '設定をバックアップから復元しました',
			'notices.preferencesRestored' => '設定ファイルを読み取れなかったため、このアプリは最後の正常なコピーを復元しました。前回のセッションで変更した内容は、もう一度設定する必要があるかもしれません。読み取れなかったファイルは、shared_preferences.corrupt-….jsonという名前で同じ場所に保管されています。',
			'notices.preferencesResetTitle' => '設定をリセットしました',
			'notices.preferencesReset' => '設定ファイルを読み取れず、代わりに使えるバックアップもなかったため、このアプリはデフォルト設定で起動しました。読み取れなかったファイルは、shared_preferences.corrupt-….jsonという名前でアプリのデータフォルダーに保管されています。',
			'notices.autoConnectHeldTitle' => ({required Object name}) => '${name}は自動接続されませんでした',
			'notices.autoConnectHeld' => ({required Object name}) => '前回${name}への接続を開始したときにこのアプリが応答しなくなったため、再発を避けて今回は接続しませんでした。無線機の電源が入っていて、ケーブルが接続されていることを確認してから、設定でその無線機の「接続」を押してください。',
			'notices.keychainMoveTitle' => '一部のパスワードを移動できませんでした',
			'notices.keychainMove' => 'Ham2K Power Loggerは、パスワードとログイン情報を自身の名前でキーチェーンに保管するようになりましたが、一部はまだそこへ移動できていません。どちらかを選ぶまでは、現在の場所にあるものを使い続けます。「再試行」でもう一度試すか（macOSからログインキーチェーンのパスワードを求められることがあります）、移動せずに続行して、必要なところでもう一度入力してください。',
			'notices.keychainMoveRetry' => '再試行',
			'notices.keychainMoveContinue' => '移動せずに続行',
			'notices.syncAccountReplacedTitle' => 'このMacは新しいアカウントと同期しています',
			'notices.so2rSplit' => ({required Object radio}) => '無線機${radio}はSO2Rでスプリット運用中です。',
			'notices.so2rSplitEnd' => 'スプリットを終了',
			'notices.syncAccountReplaced' => ({required Object account, required Object previous}) => 'キーチェーン内のパスワードを移動した際に、このMacの同期用の識別情報を引き継げなかったため、同期サーバーがこのMacを新しいアカウント（#${account}）に割り当て、ログは現在そこに同期されています。以前のアカウント（#${previous}）と同期するには、同期設定でこのMacをそのアカウントにもう一度リンクしてください。',
			'syncAccount.anonymous' => ({required Object id}) => '匿名アカウント (#${id})',
			'syncAccount.pendingConfirmation' => ({required Object email}) => '${email}（確認待ち）',
			'syncAccount.pendingConfirmationWithId' => ({required Object email, required Object id}) => '${email}（確認待ち - #${id}）',
			'deepLink.needsAnOperation' => '先にオペレーションを開始してから、そのコンタクトをもう一度送信してください',
			'deepLink.waitingInOperation' => 'そのコンタクトは、この画面の後ろにあるオペレーションで待機しています',
			'deepLink.waitingInChasing' => 'そのコンタクトは、この画面の後ろのチェイスで待機しています',
			'deepLink.unknownActivities' => ({required Object refs}) => 'このデバイスには${refs}のアクティビティがないため、その参照コードは除外されました',
			'deepLink.activitiesUnavailable' => ({required Object refs}) => 'アクティビティに接続できなかったため、${refs}は除外されました。そのリンクをもう一度お試しください',
			'deepLink.askTitle' => ({required Object sender}) => '${sender}からのリンク',
			'deepLink.askTitleUnknown' => '他のアプリからのリンク',
			'deepLink.askTune' => ({required Object where}) => '無線機を${where}に合わせますか？',
			'deepLink.askQso' => ({required Object calls}) => '${calls}とのコンタクトを入力しますか？',
			'deepLink.askQsoTuned' => ({required Object calls, required Object where}) => '${calls}とのコンタクトを入力し、無線機を${where}に合わせますか？',
			'deepLink.askOperation' => ({required Object refs}) => '${refs}のオペレーションを開き、なければ新しく開始しますか？',
			'deepLink.askJoin' => 'このリンクの共有オペレーションへの参加をリクエストしますか？',
			'deepLink.askRemember' => ({required Object sender}) => '${sender}からのリンクでは次回から確認しない',
			'deepLink.askRememberUnknown' => '他のどのアプリからのリンクでも次回から確認しない',
			'deepLink.allow' => '許可',
			'deepLink.deny' => '拒否',
			'confirmDevice.title' => 'デバイスを確認',
			'confirmDevice.codePrompt' => 'このアカウントに参加しようとしているデバイスに表示されているコードを入力してください。',
			'confirmDevice.code' => 'コード',
			'confirmDevice.lookUp' => '検索',
			'confirmDevice.codeNotFound' => 'そのコードに一致するリクエストはありません。コードは10分で期限切れになります。他のデバイスで新しいコードを表示してください。',
			'confirmDevice.linkExpired' => 'そのリンクは期限切れです。他のデバイスで新しいQRコードを表示してください。',
			'confirmDevice.areYouSure' => ({required Object device}) => '${device}をこのアカウントにリンクしますか？',
			'confirmDevice.unnamedDevice' => '名前のないデバイス',
			'confirmDevice.grantWarning' => 'そのデバイスは、このアカウントのすべてのオペレーションとQSOを読み取り、変更できるようになります。',
			'confirmDevice.needsSyncTitle' => 'このデバイスはまだ同期していません',
			'confirmDevice.needsSyncText' => '別のデバイスを参加させるには、まずHam2K Log Filerの同期をオンにして、このデバイスをアカウントにリンクしてください。',
			'confirmDevice.malformedRequest' => '同期サーバーから、このアプリが読み取れないリクエストが送られてきました。他のデバイスでもう一度お試しください。',
			'confirmDevice.linkIt' => 'デバイスをリンク',
			'switchAccounts.noAccountDetails' => 'まだアカウントの詳細がありません',
			'switchAccounts.currentAccount' => '現在のアカウント',
			'switchAccounts.otherAccounts' => 'その他のアカウント',
			'switchAccounts.linkToAnother' => '別のアカウントにリンク',
			'switchAccounts.linkWithSibling' => '他のHam2Kアプリとリンク',
			'switchAccounts.linkWithPolo' => '旧バージョンのアカウントとリンク',
			'switchAccounts.linkWithSiblingDescription' => '別のHam2Kアプリがインストールされています。そこで使用中のアカウントとリンクします。',
			'switchAccounts.siblingPrompt' => ({required Object app}) => '${app}でリクエストを承認してから、ここに戻ってください。',
			'switchAccounts.openSiblingAgain' => ({required Object app}) => '${app}をもう一度開く',
			'switchAccounts.siblingNoGrant' => 'うまくいきませんか？もう一度開くか、戻って別の方法でリンクしてください。',
			'switchAccounts.siblingOpenFailed' => ({required Object app}) => '${app}を開けませんでした。',
			'switchAccounts.siblingLinkRenewed' => ({required Object app}) => 'リンクの期限が切れたため、新しいリンクを用意しました。${app}をもう一度開いてください。',
			'switchAccounts.tryAgain' => '再試行',
			'switchAccounts.linkWithQr' => 'QRコードでリンク',
			'switchAccounts.linkWithQrDescription' => 'そのアカウントをすでに使用しているデバイスからスキャン',
			'switchAccounts.linkWithEmail' => 'メールアドレスでリンク',
			'switchAccounts.linkWithEmailDescription' => 'コードまたはメールのリンクで確認',
			'switchAccounts.enterEmailPrompt' => 'このデバイスで使用するアカウントのメールアドレスを入力してください。',
			'switchAccounts.emailAddress' => 'メールアドレス',
			'switchAccounts.linkAccount' => 'アカウントをリンク',
			'switchAccounts.copiedCode' => 'コードをクリップボードにコピーしました',
			'switchAccounts.copyCode' => 'コードをコピー',
			'switchAccounts.codePrompt' => ({required Object email}) => '${email}ですでにリンクされているデバイスでHam2Kアプリを開き、このコードを入力してリクエストを承認してください:',
			'switchAccounts.waitingForConfirmation' => '確認を待っています…',
			'switchAccounts.sendEmailInstead' => '代わりに確認メールを送信',
			'switchAccounts.emailSent' => ({required Object email}) => '${email}にメールを送信しました。メールを開いてリクエストを確認し、このデバイスをリンクしてください。',
			'switchAccounts.resendEmail' => 'メールを再送信',
			'switchAccounts.qrPrompt' => '使用したいアカウントにすでにリンクされているデバイス（たとえばスマートフォンのHam2Kアプリ）で、このQRコードをスキャンしてください。',
			'switchAccounts.serverUnreachable' => '同期サーバーに接続できませんでした。後でもう一度お試しください。',
			'switchAccounts.emailRequired' => 'リンクするメールアドレスを入力してください。',
			'switchAccounts.noAccountForEmail' => ({required Object email}) => '${email}のアカウントが見つかりません。',
			'switchAccounts.serverRejected' => ({required Object error}) => '同期サーバーがリクエストを拒否しました: ${error}',
			'switchAccounts.noLinkCode' => '同期サーバーがリンクコードを返しませんでした。後でもう一度お試しください。',
			'switchAccounts.noConfirmationCode' => '同期サーバーが確認コードを送信しませんでした。後でもう一度お試しください。',
			'switchAccounts.switchNotAccepted' => 'そのアカウントは切り替えを受け付けませんでした。代わりにメールアドレスでリンクしてみてください。',
			'switchAccounts.requestFailed' => '同期サーバーとの通信で問題が発生しました。後でもう一度お試しください。',
			'switchAccounts.qsoCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${count} QSO', ), 
			'switchAccounts.operationCount' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${count}件のオペレーション', ), 
			'qsonImport.title' => 'QSONオペレーションをインポート',
			'qsonImport.description' => 'QSONファイルから新しいオペレーションを作成します。QSONファイルは、このアプリまたはPoLoの開発者モードでエクスポートしたものです。',
			'qsonImport.importing' => ({required Object filename}) => '${filename}をインポート中…',
			'qsonImport.failed' => ({required Object filename, required Object error}) => '${filename}をインポートできませんでした: ${error}',
			'qsonImport.pickerFailed' => ({required Object error}) => 'インポートするファイルを開けませんでした: ${error}',
			'qsonImport.notUtf8' => ({required Object filename}) => '${filename}はUTF-8テキストではないため、QSONファイルではありません',
			'qsonImport.notJson' => ({required Object filename}) => '${filename}はJSONファイルではないため、QSONファイルではありません',
			'qsonImport.notOperation' => ({required Object filename}) => '${filename}にはQSONオペレーションが含まれていません',
			'qsonImport.busy' => 'すでにインポートを実行中です。完了してから次のインポートを開始してください。',
			'adifImport.title' => 'ADIFからQSOをインポート',
			'adifImport.reading' => ({required Object filename}) => '${filename}を読み込み中…',
			'adifImport.comparing' => ({required Object filename}) => '${filename}を以前のインポートと比較中…',
			'adifImport.totalInFile' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${formatted}レコード', ), 
			'adifImport.totalInFileUnique' => ({required num count, required Object total, required Object unique}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${total}レコード、重複を除くと${unique} QSO', ), 
			'adifImport.alreadyLogged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${formatted}件はすでにログにあります', ), 
			'adifImport.importedBefore' => ({required Object date}) => 'このファイルは${date}にインポート済みです',
			'adifImport.downloadCopy' => 'ダウンロード',
			'adifImport.copyUnavailable' => ({required Object filename}) => '${filename}のコピーをダウンロードできませんでした。',
			'adifImport.noCopyKept' => ({required Object filename}) => '${filename}のコピーは保管されていません。',
			'adifImport.copySaved' => ({required Object location}) => '${location}に保存しました',
			'adifImport.copySavedNamed' => ({required Object names}) => '${names}を保存しました',
			'adifImport.deletedSkipped' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${formatted}件はログから削除済みのため、再インポートしません', ), 
			'adifImport.stationCallTitle' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${formatted}件のQSOには、どのコールを使用したかが記載されていません', ), 
			'adifImport.stationCallLabel' => 'このコールとしてインポート',
			'adifImport.stationCallConfirm' => '続行',
			'adifImport.willImport' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${formatted}件をインポートします', ), 
			'adifImport.newContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${formatted}件の新しいコンタクト', ), 
			'adifImport.merging' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${formatted}件は既存のコンタクトと統合されます', ), 
			'adifImport.showChanges' => '変更内容を表示',
			'adifImport.hideChanges' => '変更内容を非表示',
			'adifImport.replacedValue' => ({required Object field, required Object was, required Object now}) => '${field}: ${was} → ${now}',
			'adifImport.emptyValue' => '（空）',
			'adifImport.filledFields' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '空のフィールド${formatted}件を補完', ), 
			'adifImport.moreContacts' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'さらに${formatted}件のコンタクト', ), 
			'adifImport.noReplacements' => 'ログの内容は何も置き換えられません',
			'adifImport.unusable' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${formatted}件はインポートできません（コールサインなし）', ), 
			'adifImport.flagged' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${formatted}件は詳しい確認が必要です', ), 
			'adifImport.missingRefs' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${formatted}件のコンタクトの参照コードとコンファーム情報を読み取れませんでした', ), 
			'adifImport.partialRefs' => ({required num count, required Object formatted, required Object programs}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${formatted}件のコンタクトで、${programs}の参照コードまたはコンファーム情報が不完全な可能性があります', ), 
			'adifImport.stackingTypesUnknown' => '統合されたコンタクトで参照コードが失われる可能性があります。どの種類を重ねられるかを、アクティビティから取得できませんでした。これを避けるには、キャンセルして再試行してください。',
			'adifImport.nothingToImport' => 'このファイルにはインポートできるものがありません',
			'adifImport.confirm' => 'インポート',
			'adifImport.importing' => ({required Object filename}) => '${filename}をインポート中…',
			'adifImport.imported' => ({required num count, required Object filename, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${filename}から${formatted}件のコンタクトをインポートしました', ), 
			'adifImport.failed' => ({required Object filename, required Object error}) => '${filename}をインポートできませんでした: ${error}',
			'adifImport.notAdif' => ({required Object filename}) => '${filename}はADIFファイルではないようです',
			'adifImport.needsManage' => 'この共有オペレーションにファイルをインポートできるのは、所有者または管理者だけです',
			'adifImport.needsAccountManage' => 'このアカウントにファイルをインポートできるのは、所有者または管理者だけです',
			'adifImport.stationWarning' => ({required Object calls, required Object station}) => '警告: このADIFには${calls}のQSOが含まれていますが、続行すると${station}としてインポートされます。',
			'adifImport.stationCallJoin' => ' と ',
			'adifImport.noDate' => ({required num count, required Object formatted}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${formatted}件は日付がないためインポートできません', ), 
			'adifImport.activationFound' => ({required Object refs}) => 'このファイルには${refs}のアクティベーションが記録されています。',
			'adifImport.addActivation' => 'このオペレーションに追加',
			'adifImport.recordFailed' => ({required Object filename}) => '${filename}のインポート記録を保存できなかったため、もう一度インポートしてもインポート済みとは表示されません。',
			'adifImport.shortfall' => ({required Object planned, required Object written}) => '${planned}件中${written}件しか適用できませんでした。確認している間にログが変更されました。',
			'adifImport.busy' => 'すでにインポートを実行中です。完了してから次のインポートを開始してください。',
			'adifImport.tooMany' => ({required Object filename, required Object limit}) => '${filename}のQSOは${limit}件を超えています。これは1つのオペレーションで一度にインポートできる上限です。',
			'adifImport.tooManyDeveloper' => ({required Object filename, required Object limit}) => '${filename}のQSOは${limit}件を超えています。オペレーションへのADIFインポートは少数のQSOを追加するためのもので、大きなログを取り込むためのものではありません。それにはログビューを使ってください。それでも構わない場合は、開発者モードでそのままインポートできます。',
			'adifImport.importAnyway' => 'それでもインポート',
			'offline.statusOffline' => 'インターネット: オフライン',
			'offline.statusOnline' => 'インターネット: 接続済み',
			'offline.noRoute' => 'ネットワーク接続がまったくありません。',
			'offline.unreachable' => 'ネットワークには接続していますが、どのサーバーも応答していません。多くの場合、ブラウザーでログインページが待っています。',
			'offline.reachable' => 'すべてのサービスが正常に応答しています。',
			'offline.whatStops' => '検索、スポット、データファイルは一時停止中です。ロギングと近くのデバイスとの同期は停止していません。',
			'offline.servicesTitle' => 'サービス',
			'offline.noServices' => 'まだどのサービスからも報告がありません。',
			'offline.lastSuccess' => ({required Object when}) => '最後の応答は${when}前',
			'offline.neverSucceeded' => 'まだ応答していません',
			'offline.nextAttempt' => ({required Object when}) => '次の試行は${when}後',
			'offline.nextAttemptNow' => '次の試行はまもなく',
			'offline.retry' => '今すぐ再試行',
			'offline.retrying' => '試行中…',
			'offline.retryReached' => 'オンラインに復帰しました。',
			_ => null,
		} ?? switch (path) {
			'offline.retryUnreachable' => 'まだ応答がありません。',
			'offline.retryNotAttempted' => '現在送信するものはありません。',
			'offline.retryThrottled' => '試行したばかりです。少しお待ちください。',
			'offline.retryDisabled' => '同期がオフのため、確認に使えるものがありません。',
			'offline.syncService' => 'Ham2K LoFi 同期',
			'offline.retryInFlight' => 'すでに試行中です。しばらくお待ちください。',
			'exportSettings.defaultsDescription' => 'すべてのエクスポートの基本設定です。参照コードのあるアクティビティとその他のアクティビティで、ファイル名とタイトルのテンプレートが別々になっています。エクスポート種別ごとに、独自のデフォルトやカスタム設定を持たせることができます。',
			'exportSettings.referenceActivities' => '参照コードのあるアクティビティ',
			'exportSettings.otherActivities' => 'その他のアクティビティ',
			'exportSettings.adifFields' => 'ADIFフィールド',
			'exportSettings.loadFailed' => 'エクスポート設定を読み込めませんでした。',
			'exportSettings.retry' => '再試行',
			'exportSettings.compactFileNamesDescriptionOn' => 'コンパクトなファイル名を使用しています（例: N0CALL@US-1234-20260715.adi）。',
			'exportSettings.compactFileNamesDescriptionOff' => '説明的なファイル名を使用しています（例: 2026-07-15 N0CALL at US-1234.adi）。',
			'exportSettings.includePrivateDataDescriptionOn' => 'ADIFファイルに名前、住所、メールアドレス、ノート、正確な位置情報を含めています。',
			'exportSettings.includePrivateDataDescriptionOff' => '名前、住所、メールアドレス、ノートを除外し、位置情報を6桁のグリッドまでに制限しています。',
			'exportSettings.includeLookupDataDescriptionOn' => 'コールサイン検索サービスからの情報を含めています。',
			'exportSettings.includeLookupDataDescriptionOff' => 'コールサイン検索サービスからの情報を除外し、手動で入力した値は保持しています。',
			'exportSettings.customTemplatesDescriptionOn' => 'カスタムテンプレートが有効で、下で編集できます。',
			'exportSettings.customTemplatesDescriptionOff' => 'デフォルトテンプレートが有効です。カスタムテンプレートは後で使えるよう保持されています。',
			'exportSettings.type' => 'エクスポート種別',
			'exportSettings.defaults' => 'デフォルト',
			'exportSettings.includeLookupData' => '検索データを含める',
			'exportSettings.customTemplates' => 'カスタムテンプレート',
			'exportSettings.filenameTemplate' => 'ファイル名テンプレート',
			'exportSettings.compactFilenameTemplate' => 'コンパクトファイル名テンプレート',
			'exportSettings.titleTemplate' => 'タイトルテンプレート',
			'exportSettings.adifNotesTemplate' => 'ADIF QSOノート',
			'exportSettings.adifCommentTemplate' => 'ADIF QSOコメント',
			'exportSettings.adifQslMessageTemplate' => 'ADIF QSLメッセージ',
			'exportSettings.shared' => 'この設定は、このエクスポート種別を使用するすべての拡張機能に適用されます。',
			'templateEditor.previewLabel' => 'プレビュー:',
			'templateEditor.reset' => 'リセット',
			'templateEditor.docs' => 'テンプレートのドキュメント',
			'templateEditor.preview' => 'サンプルプレビュー',
			'templateEditor.reference' => 'テンプレートリファレンス',
			'templateEditor.attributes' => '利用可能な属性',
			'templateEditor.filters' => 'フィルター',
			'templateEditor.flowControl' => 'フロー制御',
			'templateEditor.unavailable' => '拡張機能の準備ができるまでプレビューは利用できません。',
			'templateEditor.empty' => '（空の出力）',
			'fileOpen.dropHint' => 'ここにファイルをドロップ',
			'fileOpen.chooseTitle' => ({required Object filename}) => '${filename}を開く',
			'fileOpen.cannotOpen' => ({required Object filename}) => '${filename}を開けません',
			'fileOpen.cannotOpenDetail' => 'このファイルの内容を認識できません',
			'fileOpen.installExtension' => '拡張機能をインストール',
			'fileOpen.importKeyboardShortcuts' => 'キーボードショートカットセットとしてインポート',
			'fileOpen.importCwMessages' => 'CWメッセージセットとしてインポート',
			'fileOpen.importVoiceMessages' => 'ボイスメッセージセットとしてインポート',
			'fileOpen.importTheme' => 'テーマとしてインポート',
			'fileOpen.importIntoLogs' => 'ログにインポート',
			'fileOpen.importInto' => ({required Object name}) => '${name}にインポート',
			'fileOpen.importAsOperation' => '新しいオペレーションとしてインポート',
			'fileOpen.importLayoutInto' => ({required Object view}) => '${view}のレイアウトとしてインポート',
			'fileOpen.importChaseClaims' => 'チェイスにインポート',
			'sharedOperations.joined' => '共有オペレーションに参加しました',
			'sharedOperations.joinedFor' => ({required Object owner}) => '${owner}の共有オペレーションに参加しました',
			'sharedOperations.asked' => '参加をリクエストしました。所有者または管理者が判断します',
			'sharedOperations.askedTo' => ({required Object title, required Object owner}) => '${title}への参加をリクエストしました。${owner}または管理者が判断します',
			'sharedOperations.unknownCode' => 'その参加コードの共有オペレーションはありません',
			'sharedOperations.removed' => 'このデバイスはそのオペレーションから削除されました',
			'sharedOperations.rateLimited' => '試行回数が多すぎます。後でもう一度お試しください',
			'sharedOperations.rateLimitedFor' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '試行回数が多すぎます。${count}分後にもう一度お試しください', ), 
			'sharedOperations.ownOperation' => 'それは自分のオペレーションです',
			'sharedOperations.unexpected' => '参加できませんでした: 応答を解釈できませんでした',
			'sharedOperations.noAccount' => '共有オペレーションに参加するには、設定で同期をオンにしてください',
			'sharedOperations.failed' => ({required Object error}) => '参加できませんでした: ${error}',
			'sharedOperations.unavailable' => '同期サーバーに接続できず、参加できませんでした',
			'sharedOperations.noNearby' => 'その参加コードを持つデバイスが近くになく、同期サーバーにも接続できません',
			'sharedOperations.request' => ({required Object call}) => '${call}が参加を希望しています',
			'sharedOperations.requestTo' => ({required Object call, required Object title}) => '${call}が${title}への参加を希望しています',
			'sharedOperations.requestOpen' => '開く',
			'sharedOperations.joinedTo' => ({required Object title}) => '${title}に参加しました',
			'sharedOperations.declinedFor' => ({required Object owner}) => '${owner}の共有オペレーションへの参加リクエストは拒否されました',
			'sharedOperations.declined' => '共有オペレーションへの参加リクエストは拒否されました',
			'sharedOperations.recoverFrom' => ({required Object device, required Object title}) => '${device}から${title}を復元しますか？',
			'sharedOperations.recoverAnyFrom' => ({required Object device}) => '${device}から共有オペレーションを復元しますか？',
			'sharedOperations.recover' => '復元',
			'sharedOperations.recoverLater' => '今はしない',
			'sharedOperations.proposed.kept' => ({required Object title}) => '自分のデバイスが不在の間、メンバーが${title}を保持していました',
			'sharedOperations.proposed.keptAny' => '自分のデバイスが不在の間、メンバーが共有オペレーションの1つを保持していました',
			'sharedOperations.proposed.review' => '確認',
			'sharedOperations.proposed.title' => 'メンバーが保持していた内容',
			'sharedOperations.proposed.body' => '自分のデバイスが不在の間、メンバーのデバイスがこの共有オペレーションを保持していました。承認すると、保持されていた内容がすべてログに追加されます。',
			'sharedOperations.proposed.station' => ({required Object call}) => 'ステーション: ${call}',
			'sharedOperations.proposed.qsos' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${count}件のコンタクト', ), 
			'sharedOperations.proposed.members' => ({required Object calls}) => '保持していたメンバー: ${calls}',
			'sharedOperations.proposed.accept' => '承認',
			'sharedOperations.proposed.unreadable' => 'メンバーが保持していた内容を読み取れませんでした。後でもう一度お試しください',
			'sharedOperations.proposed.gone' => 'このオペレーションで保留中のものはもうありません',
			'sharedOperations.proposed.notTaken' => 'このオペレーションをログに追加できませんでした',
			'sharedOperations.proposed.noRecord' => 'メンバーが保持していたのはコンタクトだけで、オペレーション自体はありませんでした。メンバーの同期後にもう一度お試しください',
			'sharedOperations.ended.offer' => ({required Object title}) => '${title}は終了しました。コピーをログに残しますか？',
			'sharedOperations.ended.offerAny' => '共有オペレーションが終了しました。コピーをログに残しますか？',
			'sharedOperations.ended.keep' => 'コピーを残す',
			'sharedOperations.ended.noThanks' => 'いいえ、結構です',
			'sharedOperations.ended.notKept' => ({required Object title}) => '${title}のコピーを残せませんでした。もう一度試しますか？',
			'sharedOperations.ended.untitled' => '共有オペレーション',
			'sharedOperations.ended.purgedEnded' => ({required Object title}) => '共有が終了したため、${title}をこのデバイスから削除しました',
			'sharedOperations.ended.purgedRemoved' => ({required Object title}) => 'メンバーから削除されたため、${title}をこのデバイスから削除しました',
			'sharedOperations.ended.purgedLeft' => ({required Object title}) => '退出したため、${title}をこのデバイスから削除しました',
			'sharedOperations.noAnswer' => 'その参加コードを持つ近くのデバイスが応答しませんでした。もう一度お試しください',
			'sharedOperations.refused.title' => '変更は保存されていません',
			'sharedOperations.refused.sharingEnded' => 'この共有オペレーションは終了しました。閲覧はできますが、変更はできません',
			'sharedOperations.refused.notAdmitted' => 'このデバイスは現在この共有オペレーションに参加していないため、変更できません',
			'sharedOperations.refused.noMaker' => 'この共有オペレーションに記録するには、同期をオンにしてアカウントに接続する必要があります',
			'sharedOperations.refused.viewOnly' => 'この共有オペレーションは閲覧できますが、記録はできません',
			'sharedOperations.refused.notOwnContact' => 'この共有オペレーションでは、このデバイスで記録したコンタクトだけを変更できます',
			'sharedOperations.refused.needsManage' => 'それを変更できるのは、この共有オペレーションの所有者または管理者だけです',
			'sharedOperations.refused.needsOwner' => 'それを変更できるのは、この共有オペレーションの所有者だけです',
			'diagInfo.title' => '診断情報',
			'diagInfo.gathering' => '診断情報を収集中…',
			'diagInfo.copy' => 'コピー',
			'diagInfo.copied' => '診断情報をクリップボードにコピーしました',
			'diagInfo.send' => 'サーバーに送信',
			'diagInfo.sent' => '送信しました。ありがとうございます！',
			'diagInfo.notSent' => 'このビルドでは報告を送信できません。代わりにテキストをコピーしてお送りください',
			'diagInfo.sendFailed' => '送信できませんでした。代わりにテキストをコピーしてお送りください',
			'diagInfo.offline' => 'オフラインです。代わりにテキストをコピーしてお送りください',
			'diagInfo.copyFailed' => 'コピーできませんでした。代わりにテキストを選択してコピーしてください',
			'wrapped.title' => ({required Object year}) => '${year} Wrapped',
			'wrapped.close' => 'Wrappedを閉じる',
			'wrapped.previous' => '前のスライド',
			'wrapped.next' => '次のスライド',
			'wrapped.shareMessage' => ({required Object year}) => 'Ham2K Power Loggerで振り返る、私の${year}年のオンエア #Ham2KWrapped',
			'wrapped.fileName' => ({required Object year, required Object slide}) => 'wrapped-${year}-${slide}',
			'wrapped.shareFailed' => 'スライドを共有できませんでした。もう一度お試しください。',
			'wrapped.saveFailed' => ({required Object error}) => 'スライドを保存できませんでした: ${error}',
			'wrapped.copyFailed' => 'クリップボードに画像をコピーできませんでした。もう一度お試しください。',
			'wrapped.footer.whose' => ({required Object call}) => '${call}の',
			'wrapped.intro.kicker' => 'あなたの',
			'wrapped.intro.onTheAir' => 'オンエアの1年',
			'wrapped.intro.counting' => ({required Object percent}) => 'チューニング中… ${percent}%',
			'wrapped.intro.error' => 'ログを読み取れませんでした',
			'wrapped.intro.notEnough' => ({required Object year, required Object count}) => 'Wrappedには${year}年のQSOが${count}件必要です',
			'wrapped.intro.swipe' => '上にスワイプして、この1年を振り返りましょう！',
			'wrapped.intro.swipeDesktop' => '下にスクロールして、この1年を振り返りましょう！',
			'wrapped.totals.kicker' => '今年記録したのは',
			'wrapped.totals.qsos' => 'QSO',
			'wrapped.totals.operations' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${fmtCount}件のオペレーションで', ), 
			'wrapped.totals.days' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${fmtCount}日にわたって', ), 
			'wrapped.totals.hours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'オンエア時間は${fmtCount}時間', ), 
			'wrapped.totals.minutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'オンエア時間は${fmtCount}分', ), 
			'wrapped.totals.everyMinutes' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${fmtCount}分', ), 
			'wrapped.totals.everyHours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${fmtCount}時間', ), 
			'wrapped.totals.every' => ({required Object every}) => '${every}ごとに1 QSOのペースを、',
			'wrapped.totals.allYear' => '1年間ずっと。',
			'wrapped.bandsModes.kicker' => '今年のホームグラウンドは',
			'wrapped.bandsModes.busiest' => ({required num count, required Object freq, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${freq} · ${fmtCount} QSO', ), 
			'wrapped.bandsModes.cwLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'CWで${fmtCount} QSOのあなたは', ), 
			'wrapped.bandsModes.phoneLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '電話で${fmtCount} QSOのあなたは', ), 
			'wrapped.bandsModes.dataLine' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'デジタルで${fmtCount} QSOのあなたは', ), 
			'wrapped.bandsModes.cwPersona' => 'CWの達人',
			'wrapped.bandsModes.phonePersona' => '電波に乗る声の主',
			'wrapped.bandsModes.dataPersona' => 'デジタルの使い手',
			'wrapped.activations.kicker' => '出かけてアクティベートしたのは',
			'wrapped.activations.countLine' => ({required num count, required Object program, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '成立した${program}アクティベーション${fmtCount}回で', ), 
			'wrapped.activations.favorite' => 'お気に入りの場所',
			'wrapped.activations.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'アクティベーション${fmtCount}回', ), 
			'wrapped.hunting.kicker' => '立場を変えて、ハンティングしたのは',
			'wrapped.hunting.countLine' => ({required num count, required Object program, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${program}の${fmtCount} QSOで', ), 
			'wrapped.hunting.favorite' => '何度も追いかけた場所',
			'wrapped.hunting.favoriteCount' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${fmtCount} QSO', ), 
			'wrapped.programRefs' => ({required Object program, required Object unit}) => '${program}の${unit}',
			'wrapped.programs.pota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '公園', ), 
			'wrapped.programs.sota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '山頂', ), 
			'wrapped.programs.wwff' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '自然保護区', ), 
			'wrapped.programs.gma' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '山頂', ), 
			'wrapped.programs.wwbota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '防空壕', ), 
			'wrapped.programs.blha' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '灯台', ), 
			'wrapped.programs.ela' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '灯台', ), 
			'wrapped.programs.bca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '城', ), 
			'wrapped.programs.eca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '城', ), 
			'wrapped.programs.wca' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '城', ), 
			'wrapped.programs.llota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '湖', ), 
			'wrapped.programs.siota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'サイロ', ), 
			'wrapped.programs.tota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '塔', ), 
			'wrapped.programs.mota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'ミル', ), 
			'wrapped.programs.zlota' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '場所', ), 
			'wrapped.programs.pga' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'グミナ', ), 
			'wrapped.programs.generic' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '参照コード', ), 
			'wrapped.people.kicker' => '交信したのは',
			'wrapped.people.stations' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '異なるステーション', ), 
			'wrapped.people.once' => ({required Object fmtCount}) => 'そのうち${fmtCount}局は1回だけ',
			'wrapped.people.bestie' => 'オンエアの大親友',
			'wrapped.people.together' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '一緒に${fmtCount} QSO', ), 
			'wrapped.people.regulars' => 'こちらも常連さん',
			'wrapped.people.qsos' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${fmtCount} QSO', ), 
			'wrapped.dxcc.kicker' => '電波が届いたのは',
			'wrapped.dxcc.entities' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'DXCCエンティティ', ), 
			'wrapped.dxcc.continents' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '${fmtCount}大陸で', ), 
			'wrapped.dxcc.newToLog' => ({required Object fmtCount}) => '${fmtCount}エンティティがログに初登場',
			'wrapped.dxcc.andMore' => ({required Object fmtCount}) => 'さらに${fmtCount}件',
			'wrapped.dxcc.mostWorked' => '最多交信',
			'wrapped.map.kicker' => 'QSOが届いた場所',
			'wrapped.map.gridSquares' => ({required num count}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'グリッドスクエア', ), 
			'wrapped.map.fields' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: 'メイデンヘッドの${fmtCount}フィールドにわたって', ), 
			'wrapped.map.ours' => ({required num count, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '運用した場所は${fmtCount}グリッドスクエア', ), 
			'wrapped.distance.kicker' => '電波が旅した距離は',
			'wrapped.distance.km' => 'キロメートル',
			'wrapped.distance.miles' => 'マイル',
			'wrapped.distance.moon' => ({required Object fmtCount}) => '月まで${fmtCount}回行ける距離',
			'wrapped.distance.laps' => ({required Object fmtCount}) => '地球${fmtCount}周分の距離',
			'wrapped.distance.partLap' => ({required Object percent}) => '地球1周の${percent}%にあたる距離',
			'wrapped.distance.longest' => '最長距離のQSOは',
			'wrapped.time.kicker' => '運用時間帯から見たあなたは',
			'wrapped.time.nightOwl' => '夜ふかしフクロウ',
			'wrapped.time.nightOwlLine' => 'バンドは日が暮れてからが本番',
			'wrapped.time.earlyBird' => '夜明けのパトロール隊',
			'wrapped.time.earlyBirdLine' => '朝食前からオンエア',
			'wrapped.time.lunchBreak' => '昼休みオペレーター',
			'wrapped.time.lunchBreakLine' => '片手にサンドイッチ、もう片手にマイク',
			'wrapped.time.weekendWarrior' => '週末の戦士',
			'wrapped.time.weekendWarriorLine' => '土曜と日曜は無線の日',
			'wrapped.time.anytime' => 'いつでもオペレーター',
			'wrapped.time.anytimeLine' => 'どの時間も無線日和',
			'wrapped.time.bestHour' => ({required num count, required Object date, required Object time, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '最高の1時間: ${date} ${time}に${fmtCount} QSO', ), 
			'wrapped.time.busiestDay' => ({required num count, required Object date, required Object fmtCount}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('ja'))(count, other: '最も忙しかった日: ${date}に${fmtCount} QSO', ), 
			'wrapped.endings.kicker' => '交信したコールの末尾は',
			'wrapped.endings.kickerAll' => 'あらゆる文字で終わるコールと交信、',
			'wrapped.endings.aToZ' => 'AからZまで',
			'wrapped.endings.ofLetters' => ({required Object total}) => '文字（全${total}文字中）',
			'wrapped.endings.all' => 'ひとつ残らず。',
			'wrapped.endings.missing' => ({required Object letters}) => 'まだない文字: ${letters}',
			'wrapped.endings.missingCount' => ({required Object fmtCount}) => '見つけていない文字はあと${fmtCount}文字',
			'wrapped.endings.nextYear' => '来年チェイスする楽しみ',
			'wrapped.support.weWantTo' => '心から',
			'wrapped.support.thankYou' => 'ありがとうございます',
			'wrapped.support.trusting' => 'これだけのQSOをHam2Kに任せてくださって！',
			'wrapped.support.isSupporter' => ({required Object year}) => 'そして、${year}年のサポーターでいてくださりありがとうございます！',
			'wrapped.support.moreHelp' => 'それでも、このプロジェクトを続けていくには、さらなるご支援がいつでも助けになります。',
			'wrapped.support.isSubscriber' => 'そして、サブスクリプションにご加入いただきありがとうございます！',
			'wrapped.support.badgeToo' => ({required Object year}) => '${year}年のバッジも欲しくありませんか？',
			'wrapped.support.lastChance' => ({required Object year}) => '${year}年のバッジを手に入れる最後のチャンスです',
			'wrapped.support.openSource' => 'このアプリは無料のオープンソースです。',
			'wrapped.support.relyOnYou' => 'このプロジェクトは、皆さんのようなユーザーのご支援に支えられて続いています！',
			'wrapped.support.sharingHelps' => '今日はやめておきますか？Wrappedを共有していただくだけでも助けになります。',
			'wrapped.support.become' => ({required Object year}) => '${year}年のサポーターになる',
			'wrapped.support.contributeMore' => 'さらに支援する',
			'wrapped.notice.title' => '振り返りの時間です',
			'wrapped.notice.text' => ({required Object year}) => '${year}年のあなたの記録',
			'wrapped.notice.go' => '始めましょう！',
			'wrapped.settingsRow.title' => ({required Object year}) => '${year} Wrapped',
			'wrapped.settingsRow.description' => 'アマチュア無線で過ごした1年！',
			_ => null,
		};
	}
}
